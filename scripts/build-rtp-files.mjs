// "build the ready-to-print files"
//
// Makes the downloadable files for the ready-to-print collection: for every design in the
// collection's keyguard.json, one STL for each mounting method the website offers for that
// tablet and case, and one top-down picture of each, drawn over the design's screenshot.
//
//   <collection>\STL files\<tablet>\<case>\<design> - <mounting method>.stl
//   <collection>\Keyguard pictures\<tablet>\<case>\<design> - <mounting method>.png
//
// The STL is made exactly as the app's Export STL makes it (openscad-wasm, Manifold,
// fudge/ff 0.05, extend_through_cuts, no screenshot), from the design's own settings with
// only the mounting method changed, and saved as a binary STL. The picture is the keyguard seen from straight above in
// the app's turquoise, with the screenshot under it where the app puts it: centered on the
// screen, stretched to the screen's size as the keyguard file reports it.
//
// Mounting methods are those of the website's case pages (13 Dec 2026), frames left out.
// "micro-suction tape" is the keyguard with no mount; "raised tabs with magnets" is raised
// tabs with embed_magnets on.
//
// Screenshots come from <collection>\Image files\<tablet>\<app>\, matched to the design by
// app and layout ("max rails", "(merged)" and LWFL-VI use their plain layout's picture).
// A design with no screenshot, or two, stops the run before anything is made.
//
// LASER-CUT (--laser-cut, Ken, 13 Dec 2026): the same for the website's ready-to-cut pages.
// One SVG for each mounting method the laser-cut case page offers, made as the app's Export
// SVG makes it (type_of_keyguard "Laser-Cut", generate "first layer for SVG/DXF file"), and
// a picture of each, drawn the same way:
//   <collection>\SVG files\<tablet>\<case>\<design> - <mounting method>.svg
//   <collection>\Laser-cut pictures\<tablet>\<case>\<design> - <mounting method>.png
//
// Usage: node scripts/build-rtp-files.mjs [--laser-cut] [--only <text>] [--workers N] [--pictures-only] [--plan]
//   --plan           list what would be made and from which screenshot; makes nothing
//   --only <text>    only designs whose name contains <text>
//   --pictures-only  re-draw the pictures from STL files already made
// The collection defaults to Keyguard\Keyguard Designer Web App\ready_to_print_designs in OneDrive;
// override with RTP_NEW.
import fs from 'fs';
import os from 'os';
import path from 'path';
import { spawnSync } from 'child_process';
import { Worker, isMainThread, parentPort } from 'worker_threads';
import { fileURLToPath, pathToFileURL } from 'url';

const HERE = path.dirname(fileURLToPath(import.meta.url));
const APP = path.resolve(HERE, '..');
const CELL = 0.15;   // mm per picture pixel

if (!isMainThread) {
  // ---------------- worker: one render per job, a fresh instance each ----------------
  const { createOpenSCAD } = await import(pathToFileURL(path.join(APP, 'openscad-wasm', 'openscad.js')).href);
  const { addFonts } = await import(pathToFileURL(path.join(APP, 'openscad-wasm', 'openscad.fonts.js')).href);
  const cache = {};
  const read = p => (cache[p] ??= fs.readFileSync(p));
  parentPort.on('message', async job => {
    const log = [];
    try {
      let stl;
      if (job.laser) {
        let svg;
        if (job.reuse) svg = fs.readFileSync(job.file, 'utf8');
        else {
          const oscad = await createOpenSCAD({ print: t => log.push(t), printErr: t => log.push(t) });
          const inst = oscad.getInstance();
          addFonts(inst);
          inst.FS.writeFile('/keyguard.scad', read(job.scad));
          inst.FS.writeFile('/keyguard.json', read(job.json));
          inst.FS.writeFile('/openings_and_additions.txt', read(job.oa));
          const rc = inst.callMain(['/keyguard.scad', '-o', '/out.svg', '--backend=Manifold',
            '-p', '/keyguard.json', '-P', job.preset,
            '-D', 'fudge=0.05', '-D', 'ff=0.05', '-D', 'extend_through_cuts="yes"',
            '-D', 'include_screenshot="no"', '-D', 'echo_dims="yes"',
            '-D', `mounting_method="${job.mounting}"`, '-D', `embed_magnets="${job.magnets}"`,
            '-D', 'type_of_keyguard="Laser-Cut"', '-D', 'generate="first layer for SVG/DXF file"']);
          if (rc !== 0) throw new Error('OpenSCAD exited with code ' + rc);
          svg = Buffer.from(inst.FS.readFile('/out.svg')).toString('utf8');
          fs.mkdirSync(path.dirname(job.file), { recursive: true });
          fs.writeFileSync(job.file, svg);
        }
        const dimsLine = log.find(l => l.includes('__KG_DIMS__')) || (job.dimsLine ?? '');
        const num = k => { const m = dimsLine.match(new RegExp(`(?:^|[\\s,(])${k}\\s*=\\s*(-?\\d+(?:\\.\\d+)?(?:e-?\\d+)?)`)); return m ? +m[1] : null; };
        const meta = outlineMap(svg, job.map);
        meta.swm = num('swm'); meta.shm = num('shm'); meta.dimsLine = dimsLine;
        parentPort.postMessage({ id: job.id, ok: true, meta,
          warnings: log.filter(l => /WARNING|ERROR|\*{6}/.test(l) && !/__KG_DIMS__|Viewall and autocenter disabled/.test(l)).slice(0, 20) });
        return;
      }
      if (job.reuse) stl = new Uint8Array(fs.readFileSync(job.file));
      else {
        const oscad = await createOpenSCAD({ print: t => log.push(t), printErr: t => log.push(t) });
        const inst = oscad.getInstance();
        addFonts(inst);
        inst.FS.writeFile('/keyguard.scad', read(job.scad));
        inst.FS.writeFile('/keyguard.json', read(job.json));
        inst.FS.writeFile('/openings_and_additions.txt', read(job.oa));
        const args = ['/keyguard.scad', '-o', '/out.stl', '--backend=Manifold',
          '-p', '/keyguard.json', '-P', job.preset,
          '-D', 'fudge=0.05', '-D', 'ff=0.05', '-D', 'extend_through_cuts="yes"',
          '-D', 'include_screenshot="no"', '-D', 'echo_dims="yes"',
          '-D', `mounting_method="${job.mounting}"`, '-D', `embed_magnets="${job.magnets}"`];
        const rc = inst.callMain(args);
        if (rc !== 0) throw new Error('OpenSCAD exited with code ' + rc);
        stl = binarySTL(parseSTL(inst.FS.readFile('/out.stl')));
        fs.mkdirSync(path.dirname(job.file), { recursive: true });
        fs.writeFileSync(job.file, stl);
      }
      const dimsLine = log.find(l => l.includes('__KG_DIMS__')) || (job.dimsLine ?? '');
      const num = k => { const m = dimsLine.match(new RegExp(`(?:^|[\\s,(])${k}\\s*=\\s*(-?\\d+(?:\\.\\d+)?(?:e-?\\d+)?)`)); return m ? +m[1] : null; };
      const meta = heightMap(parseSTL(stl), job.map);
      meta.swm = num('swm'); meta.shm = num('shm'); meta.dimsLine = dimsLine;
      parentPort.postMessage({ id: job.id, ok: true, meta,
        warnings: log.filter(l => /WARNING|ERROR/.test(l) && !/__KG_DIMS__|Viewall and autocenter disabled/.test(l)).slice(0, 20) });
    } catch (e) {
      parentPort.postMessage({ id: job.id, ok: false, error: String(e && e.message || e),
        warnings: log.filter(l => /WARNING|ERROR/.test(l)).slice(0, 20) });
    }
  });

  // The compact (binary) STL every slicer reads: the same triangles as OpenSCAD's text
  // STL at about a fifth of the size (Ken, 13 Dec 2026, for the website).
  function binarySTL(tris) {
    const out = Buffer.alloc(84 + tris.length * 50);
    out.write('Volksswitch ready-to-print keyguard', 0, 'ascii');
    out.writeUInt32LE(tris.length, 80);
    tris.forEach(([a, b, c], i) => {
      const u = [b[0] - a[0], b[1] - a[1], b[2] - a[2]], w = [c[0] - a[0], c[1] - a[1], c[2] - a[2]];
      const n = [u[1] * w[2] - u[2] * w[1], u[2] * w[0] - u[0] * w[2], u[0] * w[1] - u[1] * w[0]];
      const len = Math.hypot(...n) || 1, o = 84 + i * 50;
      [...n.map(x => x / len), ...a, ...b, ...c].forEach((x, k) => out.writeFloatLE(x, o + k * 4));
    });
    return new Uint8Array(out.buffer, out.byteOffset, out.length);
  }

  function parseSTL(buf) {
    const tris = [];
    const head = Buffer.from(buf.slice(0, 400)).toString();
    if (head.startsWith('solid') && head.includes('facet')) {
      const re = /vertex\s+(\S+)\s+(\S+)\s+(\S+)/g, txt = Buffer.from(buf).toString(); let m, v = [];
      while ((m = re.exec(txt))) { v.push([+m[1], +m[2], +m[3]]); if (v.length === 3) { tris.push(v); v = []; } }
    } else {
      const dv = new DataView(buf.buffer, buf.byteOffset, buf.byteLength), n = dv.getUint32(80, true);
      for (let i = 0; i < n; i++) {
        const o = 84 + i * 50 + 12, t = [];
        for (let k = 0; k < 3; k++) t.push([dv.getFloat32(o + k * 12, true), dv.getFloat32(o + k * 12 + 4, true), dv.getFloat32(o + k * 12 + 8, true)]);
        tris.push(t);
      }
    }
    return tris;
  }

  // A laser-cut keyguard is a flat sheet: its outline, filled even-odd (the openings are
  // holes), is the picture's plastic, at the acrylic's 3.175 mm. OpenSCAD writes SVG with
  // y pointing down, so y is turned back to the model's way up here.
  function outlineMap(svg, file) {
    const loops = [];
    for (const d of svg.matchAll(/\sd="([^"]*)"/g)) {
      let cur = null;
      for (const m of d[1].matchAll(/([MLZz])\s*(?:(-?[\d.e+-]+)[ ,]+(-?[\d.e+-]+))?/g)) {
        if (m[1] === 'M') { cur = [[+m[2], -m[3]]]; loops.push(cur); }
        else if (m[1] === 'L') cur.push([+m[2], -m[3]]);
      }
    }
    const pts = loops.flat();
    const x0 = Math.min(...pts.map(p => p[0])) - 2, y0 = Math.min(...pts.map(p => p[1])) - 2;
    const nx = Math.ceil((Math.max(...pts.map(p => p[0])) + 2 - x0) / CELL), ny = Math.ceil((Math.max(...pts.map(p => p[1])) + 2 - y0) / CELL);
    const top = new Float32Array(nx * ny).fill(0), thick = new Float32Array(nx * ny);
    for (let j = 0; j < ny; j++) {
      const y = y0 + (j + 0.5) * CELL, xs = [];
      for (const L of loops) for (let k = 0; k < L.length; k++) {
        const a = L[k], b = L[(k + 1) % L.length];
        if ((a[1] <= y) !== (b[1] <= y)) xs.push(a[0] + (y - a[1]) * (b[0] - a[0]) / (b[1] - a[1]));
      }
      xs.sort((p, q) => p - q);
      for (let k = 0; k + 1 < xs.length; k += 2) {
        const ia = Math.max(0, Math.ceil((xs[k] - x0) / CELL - 0.5)), ib = Math.min(nx - 1, Math.floor((xs[k + 1] - x0) / CELL - 0.5));
        for (let i = ia; i <= ib; i++) { top[j * nx + i] = 3.175; thick[j * nx + i] = 3.175; }
      }
    }
    const out = Buffer.alloc(nx * ny * 8);
    Buffer.from(top.buffer).copy(out, 0); Buffer.from(thick.buffer).copy(out, nx * ny * 4);
    fs.mkdirSync(path.dirname(file), { recursive: true });
    fs.writeFileSync(file, out);
    return { nx, ny, x0, y0, cell: CELL, zlo: 0, zhi: 3.175 };
  }

  // Seen from straight above: the height of the top surface at each pixel (the highest
  // up-facing triangle over it) and the material's thickness there (up-facing heights minus
  // down-facing ones), which says whether there is plastic at all. Written as two float32
  // layers for the picture-drawing step.
  function heightMap(tris, file) {
    const lo = [Infinity, Infinity, Infinity], hi = [-Infinity, -Infinity, -Infinity];
    for (const t of tris) for (const p of t) for (let k = 0; k < 3; k++) { lo[k] = Math.min(lo[k], p[k]); hi[k] = Math.max(hi[k], p[k]); }
    const x0 = lo[0] - 2, y0 = lo[1] - 2;
    const nx = Math.ceil((hi[0] + 2 - x0) / CELL), ny = Math.ceil((hi[1] + 2 - y0) / CELL);
    const top = new Float32Array(nx * ny).fill(-1e9), thick = new Float32Array(nx * ny);
    for (const [a, b, c] of tris) {
      const d = (b[1] - c[1]) * (a[0] - c[0]) + (c[0] - b[0]) * (a[1] - c[1]);
      if (Math.abs(d) < 1e-12) continue;
      const up = d > 0;
      const xs = [a[0], b[0], c[0]], ys = [a[1], b[1], c[1]];
      const ia = Math.max(0, Math.ceil((Math.min(...xs) - x0) / CELL - 0.5)), ib = Math.min(nx - 1, Math.floor((Math.max(...xs) - x0) / CELL - 0.5));
      const ja = Math.max(0, Math.ceil((Math.min(...ys) - y0) / CELL - 0.5)), jb = Math.min(ny - 1, Math.floor((Math.max(...ys) - y0) / CELL - 0.5));
      for (let j = ja; j <= jb; j++) {
        const y = y0 + (j + 0.5) * CELL;
        for (let i = ia; i <= ib; i++) {
          const x = x0 + (i + 0.5) * CELL;
          const l1 = ((b[1] - c[1]) * (x - c[0]) + (c[0] - b[0]) * (y - c[1])) / d;
          const l2 = ((c[1] - a[1]) * (x - c[0]) + (a[0] - c[0]) * (y - c[1])) / d;
          const l3 = 1 - l1 - l2;
          if (l1 < 0 || l2 < 0 || l3 < 0) continue;
          const z = l1 * a[2] + l2 * b[2] + l3 * c[2], k = j * nx + i;
          if (up) { thick[k] += z; if (z > top[k]) top[k] = z; } else thick[k] -= z;
        }
      }
    }
    const out = Buffer.alloc(nx * ny * 8);
    Buffer.from(top.buffer).copy(out, 0); Buffer.from(thick.buffer).copy(out, nx * ny * 4);
    fs.mkdirSync(path.dirname(file), { recursive: true });
    fs.writeFileSync(file, out);
    return { nx, ny, x0, y0, cell: CELL, zlo: lo[2], zhi: hi[2] };
  }
} else {
  // ---------------- main: plan the jobs, farm them out, draw the pictures ----------------
  const argv = process.argv.slice(2);
  const opt = n => { const i = argv.indexOf(n); return i >= 0 ? argv[i + 1] : null; };
  const OD = process.env.OneDrive;
  const NEW = process.env.RTP_NEW || path.join(OD, '4 T-Z', 'Volksswitch', 'Keyguard', 'Keyguard Designer Web App', 'ready_to_print_designs');
  const SCAD = path.join(NEW, 'keyguard.scad'), JSONF = path.join(NEW, 'keyguard.json');
  const OA = path.join(NEW, 'openings_and_additions.txt');
  const IMAGES = path.join(NEW, 'Image files');
  const LASER = argv.includes('--laser-cut');
  const STL_DIR = path.join(NEW, LASER ? 'SVG files' : 'STL files'), PIC_DIR = path.join(NEW, LASER ? 'Laser-cut pictures' : 'Keyguard pictures');
  const EXT = LASER ? '.svg' : '.stl', WHAT = LASER ? 'SVG files' : 'STL files';
  // The record names each file from the collection's own folder, so moving the collection loses
  // nothing. Records written before 28 Dec 2026 hold whole addresses, wherever it was then.
  const inCollection = p => p.replace(/^.*[\\/](?=(?:STL files|SVG files|Keyguard pictures|Laser-cut pictures)[\\/])/, '');
  const WORK = path.join(os.tmpdir(), 'rtp-files');
  const WORKERS = +(opt('--workers') || 3);
  const ONLY = opt('--only');
  const PICTURES_ONLY = argv.includes('--pictures-only');
  const LOG = path.join(APP, 'progress.log');
  const stamp = () => new Date().toLocaleString('sv-SE').replace('T', ' ');
  const say = s => { const l = `[${stamp()}] ${s}`; console.log(l); fs.appendFileSync(LOG, `${l}\n`); };

  // The website's mounting methods for each tablet and case, frames left out.
  const SIT = 'slide-in tabs', MST = 'micro-suction tape', SHELF = 'shelf', RT = 'raised tabs', RTM = 'raised tabs with magnets';
  const METHODS = {
    'iPad 7,8,9': { 'Fintie': [SIT, MST], 'Rug-Ed': [SIT, MST], 'LTROP': [SIT, MST], 'SP LTROP': [SHELF],
                    'SUPCASE': [RT, RTM], 'SEYMAC': [SIT, RT, RTM] },
    'iPad 10,11': { 'ProCase': [SIT], 'AVAWO': [SHELF], 'SUPCASE': [SHELF], 'Andnary': [SHELF] },
    'iPad mini 6,7': { 'Fintie': [SIT], 'AVAWO': [SHELF], 'SUPCASE': [SHELF], 'Andnary': [SHELF] },
  };
  // The laser-cut case pages (13 Dec 2026). Raised tabs can't be cut, so SEYMAC is slide-in tabs.
  const METHODS_LC = { 'iPad 7,8,9': { 'Fintie': [SIT, MST], 'Rug-Ed': [SIT, MST], 'LTROP': [SIT, MST], 'SEYMAC': [SIT] } };
  const SETTING = { [SIT]: ['Slide-in Tabs', 'no'], [MST]: ['- none -', 'no'], [SHELF]: ['Shelf', 'no'],
                    [RT]: ['Raised Tabs', 'no'], [RTM]: ['Raised Tabs', 'yes'] };

  // A design's app and layout, reduced to a key its screenshot's folder and file name share.
  function appOf(s) {
    s = s.toLowerCase();
    if (/cough ?drop/.test(s)) return 'cd'; if (/^grid/.test(s)) return 'grid'; if (/lwfl/.test(s)) return 'lwfl';
    if (/p2g/.test(s)) return 'p2g'; if (/proloquo/.test(s)) return 'proloquo'; if (/s4y/.test(s)) return 's4y';
    if (/td snap/.test(s)) return 'tds'; if (/^(tc |tc$|touchchat)/.test(s)) return 'tc';
    return null;
  }
  function layoutOf(s) {
    s = s.toLowerCase().replace(/max rails|\(merged\)|-vi\b/g, '').replace(/lg wnd/, ' lg ')
      .replace(/wordpower|wp/g, ' wp ').replace(/super core/, 'sc')
      .replace(/cough ?drop|touchchat|\btc\b|td snap|\bgrid( for ipad)?\b|p2g|\bqc\b|\bmp\b|\bwp\b/g, ' ');
    return s.replace(/[^a-z0-9]/g, '');
  }
  const images = {};   // tablet -> key -> [files]
  for (const tablet of fs.readdirSync(IMAGES)) for (const app of fs.readdirSync(path.join(IMAGES, tablet))) {
    for (const f of fs.readdirSync(path.join(IMAGES, tablet, app))) {
      if (!/\.(png|jpe?g)$/i.test(f)) continue;
      const key = appOf(app) + ':' + layoutOf(f.replace(/\.[^.]+$/, ''));
      ((images[tablet] ??= {})[key] ??= []).push(path.join(IMAGES, tablet, app, f));
    }
  }

  const sets = JSON.parse(fs.readFileSync(JSONF, 'utf8')).parameterSets;
  const TABLE = LASER ? METHODS_LC : METHODS;
  const names = Object.keys(sets).filter(n => (!ONLY || n.includes(ONLY)) && (!LASER || TABLE[n.split(' - ')[0]]?.[n.split(' - ')[1]]));
  const problems = [], jobs = [];
  const clean = s => s.replace(/[\\/:*?"<>|]/g, '').replace(/\s+/g, ' ').trim();
  for (const n of names) {
    const [tablet, kase, ...rest] = n.split(' - ');
    const layout = rest.join(' - ');
    const methods = TABLE[tablet]?.[kase];
    if (!methods) { problems.push(`${n}: no mounting methods known for ${tablet} / ${kase}`); continue; }
    const key = appOf(layout) + ':' + layoutOf(layout);
    const shots = images[tablet]?.[key] || [];
    if (shots.length !== 1) { problems.push(`${n}: ${shots.length ? 'more than one screenshot (' + shots.map(s => path.basename(s)).join(', ') + ')' : 'no screenshot'} for "${key}"`); continue; }
    for (const m of methods) {
      const base = clean(`${n} - ${m}`), id = jobs.length;
      jobs.push({ id, preset: n, method: m, mounting: SETTING[m][0], magnets: SETTING[m][1], shot: shots[0],
        scad: SCAD, json: JSONF, oa: OA, reuse: PICTURES_ONLY, laser: LASER,
        file: path.join(STL_DIR, tablet, kase, base + EXT), png: path.join(PIC_DIR, tablet, kase, base + '.png'),
        map: path.join(WORK, id + '.bin') });
    }
  }
  if (problems.length) { console.error('STOPPING - nothing made:\n  ' + problems.join('\n  ')); process.exit(1); }
  if (argv.includes('--plan')) {   // what would be made, and from which screenshot; makes nothing
    const used = new Set(jobs.map(j => j.shot));
    for (const j of jobs) console.log(`${path.relative(NEW, j.file)}  <-  ${path.relative(IMAGES, j.shot)}`);
    console.log(`${jobs.length} ${WHAT} and pictures from ${names.length} designs.`);
    const unused = Object.values(images).flatMap(t => Object.values(t).flat()).filter(f => !used.has(f));
    if (unused.length && !ONLY) console.log('Screenshots no design uses:\n  ' + unused.map(f => path.relative(IMAGES, f)).join('\n  '));
    process.exit(0);
  }
  if (PICTURES_ONLY) {   // the screen's size comes from a render, so take it from the last run's record
    const prev = JSON.parse(fs.readFileSync(path.join(PIC_DIR, 'build-record.json'), 'utf8'));
    const dl = Object.fromEntries(prev.map(r => [inCollection(r.file ?? r.stl), r.dimsLine]));
    for (const j of jobs) { if (!fs.existsSync(j.file)) { console.error('STOPPING - not made yet: ' + j.file); process.exit(1); } j.dimsLine = dl[inCollection(j.file)]; }
  }
  fs.mkdirSync(WORK, { recursive: true });
  say(`build the ready-to-${LASER ? 'cut' : 'print'} files: ${names.length} designs, ${jobs.length} ${PICTURES_ONLY ? 'pictures' : WHAT + ' and pictures'}, ${WORKERS} at a time`);

  const results = new Array(jobs.length);
  let next = 0, done = 0; const t0 = Date.now();
  await new Promise(resolve => {
    let live = 0;
    const start = () => {
      const w = new Worker(fileURLToPath(import.meta.url)); live++;
      const feed = () => { if (next < jobs.length) w.postMessage(jobs[next++]); else { w.terminate(); if (--live === 0) resolve(); } };
      w.on('message', r => {
        results[r.id] = r; done++;
        if (!r.ok) say(`FAILED ${jobs[r.id].preset} - ${jobs[r.id].method}: ${r.error}`);
        if (done % 20 === 0 || done === jobs.length) {
          const per = (Date.now() - t0) / done / 1000;
          say(`${done}/${jobs.length} rendered, about ${Math.round(per * (jobs.length - done) / 60)} min left`);
        }
        feed();
      });
      w.on('error', e => { console.error('worker failed:', e.message); live--; start(); });
      feed();
    };
    for (let i = 0; i < Math.min(WORKERS, jobs.length); i++) start();
  });

  // Draw the pictures, all in one go.
  const drawList = jobs.filter(j => results[j.id]?.ok).map(j => ({ map: j.map, png: j.png, shot: j.shot, ...results[j.id].meta }));
  const listFile = path.join(WORK, 'pictures.json');
  fs.writeFileSync(listFile, JSON.stringify(drawList));
  const py = spawnSync('python', [path.join(HERE, 'lib', 'rtp-picture.py'), listFile], { stdio: ['ignore', 'pipe', 'pipe'], encoding: 'utf8' });
  if (py.status !== 0) { say('picture drawing FAILED: ' + (py.stderr || '').slice(-2000)); process.exit(1); }
  const drawn = JSON.parse(py.stdout);
  for (const j of jobs) fs.rmSync(j.map, { force: true });

  const record = jobs.map(j => ({ design: j.preset, method: j.method, file: inCollection(j.file), [LASER ? 'svg' : 'stl']: inCollection(j.file), png: inCollection(j.png), screenshot: path.relative(NEW, j.shot),
    ok: !!results[j.id]?.ok, error: results[j.id]?.error, warnings: results[j.id]?.warnings || [],
    dimsLine: results[j.id]?.meta?.dimsLine, picture: drawn[j.png] || null }));
  // The record of every file made, kept beside the pictures. A full run writes it afresh; a
  // partial run (--only) updates its own entries and keeps the rest, except designs renamed or
  // taken out of the collection since: the publisher expects a website row for every design here.
  const recFile = path.join(PIC_DIR, 'build-record.json');
  const kept = ONLY && fs.existsSync(recFile) ? JSON.parse(fs.readFileSync(recFile, 'utf8')).filter(r => r.design in sets) : [];
  const merged = {};
  for (const r of kept) {
    const file = inCollection(r.file ?? r.stl);
    merged[file] = { ...r, file, [LASER ? 'svg' : 'stl']: file, png: inCollection(r.png) };
  }
  for (const r of record) merged[r.file] = r;
  fs.mkdirSync(PIC_DIR, { recursive: true });
  fs.writeFileSync(recFile, JSON.stringify(Object.values(merged), null, 1));
  const failed = record.filter(r => !r.ok), warned = record.filter(r => r.ok && r.warnings.length);
  const stretched = record.filter(r => r.picture?.stretch && Math.abs(r.picture.stretch - 1) > 0.03);
  say(`done: ${record.length - failed.length} of ${record.length} made, ${failed.length} failed, ${warned.length} with keyguard-file warnings, ` +
      `${stretched.length} screenshots stretched more than 3% to fit the screen`);
  for (const r of failed) console.log(`  FAILED ${r.design} - ${r.method}: ${r.error}`);
  for (const r of warned) console.log(`  warnings ${r.design} - ${r.method}: ${r.warnings[0]}`);
}
