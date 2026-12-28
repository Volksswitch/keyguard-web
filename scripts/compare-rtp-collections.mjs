// "compare the ready-to-print collections"
//
// Renders every ready-to-print design twice, once from the ORIGINAL collection (its
// openings in the openings_and_additions.txt files under "Cases and App Specifics") and
// once from the CONVERTED collection (openings moved into the "my ..." settings, no
// openings files), and reports every design whose printed shape differs.
//
// Both sides use the same keyguard designer file and the same render path as the app's
// export (openscad-wasm, Manifold, fudge/ff 0.05, extend_through_cuts). Each design is
// rendered in its saved rotation and, separately, turned 180 degrees.
//
// Changes nothing in either collection. Keyguard frames are not compared: frame support
// was dropped on purpose in the converted designs (Ken, 10 Dec 2026), and no design is
// saved generating a frame.
//
// Two renders count as the same shape only when their THICKNESS MAPS agree: the material's
// thickness seen from above, every 0.05 mm, to 0.005 mm. A difference in how the surface is
// cut into triangles changes nothing there; a sliver of a hundredth of a square millimeter
// does. (Until 10 Dec 2026 volume and surface totals alone decided, and on a large keyguard
// a 0.04 mm³ sliver fell inside their tolerance.) Every region where the maps differ is
// listed in comparison.json, in millimeters, for the pictures in a write-up.
//
// Usage: node scripts/compare-rtp-collections.mjs [--only <text>] [--workers N] [--saved-only]
//   --only <text>  compare only designs whose name contains <text>
//   --out <dir>    where results go (default: %TEMP%\rtp-compare)
// Paths come from $env:OneDrive; override with RTP_OLD, RTP_NEW, RTP_SCAD.
import fs from 'fs';
import os from 'os';
import path from 'path';
import crypto from 'crypto';
import { Worker, isMainThread, parentPort, workerData } from 'worker_threads';
import { fileURLToPath, pathToFileURL } from 'url';

const HERE = path.dirname(fileURLToPath(import.meta.url));
const APP = path.resolve(HERE, '..');
const MAP_CELL = 0.05, MAP_X0 = -300.0123457, MAP_TOL = 0.005;   // mm

if (!isMainThread) {
  // ---------------- worker: render jobs one at a time, a fresh instance each ----------------
  const { createOpenSCAD } = await import(pathToFileURL(path.join(APP, 'openscad-wasm', 'openscad.js')).href);
  const { addFonts } = await import(pathToFileURL(path.join(APP, 'openscad-wasm', 'openscad.fonts.js')).href);
  const cache = {};
  const read = p => (cache[p] ??= fs.readFileSync(p));
  parentPort.on('message', async job => {
    const log = [];
    try {
      const oscad = await createOpenSCAD({ print: t => log.push(t), printErr: t => log.push(t) });
      const inst = oscad.getInstance();
      addFonts(inst);
      inst.FS.writeFile('/keyguard.scad', read(job.scad));
      inst.FS.writeFile('/keyguard.json', read(job.json));
      inst.FS.writeFile('/openings_and_additions.txt', read(job.oa));
      const args = ['/keyguard.scad', '-o', '/out.stl', '--backend=Manifold',
        '-p', '/keyguard.json', '-P', job.preset,
        '-D', 'fudge=0.05', '-D', 'ff=0.05', '-D', 'extend_through_cuts="yes"',
        '-D', 'include_screenshot="no"', '-D', `rotate_tablet_180_degrees="${job.rot}"`];
      const t0 = Date.now();
      const rc = inst.callMain(args);
      if (rc !== 0) throw new Error('OpenSCAD exited with code ' + rc);
      const stl = inst.FS.readFile('/out.stl');
      const { stats, tris } = stlStats(stl);
      if (job.keep) fs.writeFileSync(job.keep, stl);
      let map = null;
      if (job.map) { map = thicknessMap(tris, stats); fs.writeFileSync(job.map, Buffer.from(map.data.buffer)); delete map.data; }
      parentPort.postMessage({ id: job.id, ok: true, stats, map, secs: (Date.now() - t0) / 1000,
        warnings: log.filter(l => /WARNING|ERROR/.test(l)).slice(0, 20) });
    } catch (e) {
      parentPort.postMessage({ id: job.id, ok: false, error: String(e && e.message || e),
        warnings: log.filter(l => /WARNING|ERROR/.test(l)).slice(0, 20) });
    }
  });

  // Volume, area, bounding box, triangle count, and a hash of the triangles with their
  // corners rounded to 0.001 mm, so the same shape cut into the same triangles hashes alike.
  function stlStats(buf) {
    const tris = [];
    const head = Buffer.from(buf.slice(0, 5)).toString();
    if (head === 'solid' && Buffer.from(buf.slice(0, 400)).toString().includes('facet')) {
      const txt = Buffer.from(buf).toString();
      const re = /vertex\s+(\S+)\s+(\S+)\s+(\S+)/g; let m, v = [];
      while ((m = re.exec(txt))) { v.push([+m[1], +m[2], +m[3]]); if (v.length === 3) { tris.push(v); v = []; } }
    } else {
      const dv = new DataView(buf.buffer, buf.byteOffset, buf.byteLength);
      const n = dv.getUint32(80, true);
      for (let i = 0; i < n; i++) {
        const o = 84 + i * 50 + 12, t = [];
        for (let k = 0; k < 3; k++) t.push([dv.getFloat32(o + k * 12, true), dv.getFloat32(o + k * 12 + 4, true), dv.getFloat32(o + k * 12 + 8, true)]);
        tris.push(t);
      }
    }
    let vol = 0, area = 0; const lo = [Infinity, Infinity, Infinity], hi = [-Infinity, -Infinity, -Infinity];
    const keys = [];
    for (const [a, b, c] of tris) {
      vol += (a[0] * (b[1] * c[2] - b[2] * c[1]) - a[1] * (b[0] * c[2] - b[2] * c[0]) + a[2] * (b[0] * c[1] - b[1] * c[0])) / 6;
      const u = [b[0] - a[0], b[1] - a[1], b[2] - a[2]], w = [c[0] - a[0], c[1] - a[1], c[2] - a[2]];
      area += Math.hypot(u[1] * w[2] - u[2] * w[1], u[2] * w[0] - u[0] * w[2], u[0] * w[1] - u[1] * w[0]) / 2;
      for (const p of [a, b, c]) for (let k = 0; k < 3; k++) { lo[k] = Math.min(lo[k], p[k]); hi[k] = Math.max(hi[k], p[k]); }
      keys.push([a, b, c].map(p => p.map(x => (Math.round(x * 1000) / 1000).toFixed(3)).join(',')).sort().join(';'));
    }
    keys.sort();
    const hash = crypto.createHash('sha1').update(keys.join('|')).digest('hex');
    return { stats: { tris: tris.length, vol, area, lo, hi, hash }, tris };
  }

  // Thickness of material above each point of a fixed lattice (MAP_CELL apart, offset so no
  // point falls on a round coordinate): every triangle over the point adds its height if it
  // faces up and subtracts it if it faces down. The lattice is the same for every render, so
  // two maps line up by their integer origin.
  function thicknessMap(tris, stats) {
    const i0 = Math.floor((stats.lo[0] - MAP_X0) / MAP_CELL) - 2, j0 = Math.floor((stats.lo[1] - MAP_X0) / MAP_CELL) - 2;
    const nx = Math.ceil((stats.hi[0] - MAP_X0) / MAP_CELL) + 2 - i0, ny = Math.ceil((stats.hi[1] - MAP_X0) / MAP_CELL) + 2 - j0;
    const data = new Float32Array(nx * ny);
    for (const [a, b, c] of tris) {
      const d = (b[1] - c[1]) * (a[0] - c[0]) + (c[0] - b[0]) * (a[1] - c[1]);
      if (Math.abs(d) < 1e-12) continue;
      const sgn = d > 0 ? 1 : -1;
      const xs = [a[0], b[0], c[0]], ys = [a[1], b[1], c[1]];
      const ia = Math.max(0, Math.ceil((Math.min(...xs) - MAP_X0) / MAP_CELL - 0.5) - i0), ib = Math.min(nx - 1, Math.floor((Math.max(...xs) - MAP_X0) / MAP_CELL - 0.5) - i0);
      const ja = Math.max(0, Math.ceil((Math.min(...ys) - MAP_X0) / MAP_CELL - 0.5) - j0), jb = Math.min(ny - 1, Math.floor((Math.max(...ys) - MAP_X0) / MAP_CELL - 0.5) - j0);
      for (let j = ja; j <= jb; j++) {
        const y = MAP_X0 + (j + j0 + 0.5) * MAP_CELL;
        for (let i = ia; i <= ib; i++) {
          const x = MAP_X0 + (i + i0 + 0.5) * MAP_CELL;
          const l1 = ((b[1] - c[1]) * (x - c[0]) + (c[0] - b[0]) * (y - c[1])) / d;
          const l2 = ((c[1] - a[1]) * (x - c[0]) + (a[0] - c[0]) * (y - c[1])) / d;
          const l3 = 1 - l1 - l2;
          if (l1 < 0 || l2 < 0 || l3 < 0) continue;
          data[j * nx + i] += sgn * (l1 * a[2] + l2 * b[2] + l3 * c[2]);
        }
      }
    }
    return { i0, j0, nx, ny, data };
  }
} else {
  // ---------------- main: build the job list, farm it out, compare, report ----------------
  const argv = process.argv.slice(2);
  const opt = n => { const i = argv.indexOf(n); return i >= 0 ? argv[i + 1] : null; };
  const OD = process.env.OneDrive;
  if (!OD && !(process.env.RTP_OLD && process.env.RTP_NEW)) { console.error('OneDrive is not set; set RTP_OLD and RTP_NEW.'); process.exit(1); }
  const OLD = process.env.RTP_OLD || path.join(OD, '4 T-Z', 'Volksswitch', 'Keyguard', 'OTS Designs', 'ready_to_print_designs');
  const NEW = process.env.RTP_NEW || path.join(OD, '4 T-Z', 'Volksswitch', 'Keyguard', 'Keyguard Designer Web App', 'ready_to_print_designs');
  const SCAD = process.env.RTP_SCAD || path.join(NEW, 'keyguard.scad');
  const OUT = opt('--out') || path.join(os.tmpdir(), 'rtp-compare');
  const WORKERS = +(opt('--workers') || 3);
  const ONLY = opt('--only');
  const SAVED_ONLY = argv.includes('--saved-only');
  fs.mkdirSync(path.join(OUT, 'differ'), { recursive: true });
  fs.mkdirSync(path.join(OUT, 'maps'), { recursive: true });
  const stamp = () => new Date().toLocaleString('sv-SE').replace('T', ' ');

  // Which openings file each original design used, following the published procedure
  // ("Tweaking the Ready-to-Print Keyguard Designs"): the case folder's file, overridden by
  // the mounting folder's, overridden by the app folder's. LTROP keeps its non-frame
  // mounting folder (frames are not compared). With no file at all, the empty starter.
  const CASES = path.join(OLD, 'Cases and App Specifics');
  const STARTER = path.join(NEW, 'openings_and_additions.txt');
  const APP_FOLDERS = [   // folder name -> does this design's app layout belong to it?
    ['LWFL-VI', a => /^LWFL-VI/.test(a)],
    ['LWFL', a => /^LWFL(?!-VI)/.test(a)],
    ['Grid Voco Chat', a => /Voco ?Chat/i.test(a)],
    ['Grid VocoChat', a => /Voco ?Chat/i.test(a)],
    ['VocoChat', a => /Voco ?Chat/i.test(a)],
    ['Grid for iPad', a => /^Grid/.test(a) && !/Voco/i.test(a)],
    ['Grid', a => /^Grid/.test(a) && !/Voco/i.test(a)],
    ['P2G', a => /^P2G/.test(a)],
    ['Proloquo', a => /^Proloquo/.test(a)],
    ['TouchChat', a => /^(TC |TouchChat)/.test(a)],
    ['CoughDrop', a => /^Cough ?Drop/i.test(a)],
    ['S4Y', a => /^S4Y/.test(a)],
    ['TD Snap', a => /^TD Snap/.test(a)],
  ];
  const exists = p => fs.existsSync(p);
  function oaFor(name) {
    const [tablet, kase, ...rest] = name.split(' - ');
    const app = rest.join(' - ');
    const tdir = path.join(CASES, tablet);
    const cdirName = fs.readdirSync(tdir).find(d => d.replace(/\s+/g, ' ').startsWith(kase + '-equivalent'));
    if (!cdirName) return { file: STARTER, how: 'no case folder' };
    let dir = path.join(tdir, cdirName), file = STARTER, how = 'starter';
    if (exists(path.join(dir, 'openings_and_additions.txt'))) { file = path.join(dir, 'openings_and_additions.txt'); how = 'case'; }
    const mount = path.join(dir, 'No Mount and Slide-in or Raised Tabs');
    if (exists(mount)) { dir = mount; if (exists(path.join(dir, 'openings_and_additions.txt'))) { file = path.join(dir, 'openings_and_additions.txt'); how = 'mounting'; } }
    for (const [folder, fits] of APP_FOLDERS) {
      const f = path.join(dir, folder, 'openings_and_additions.txt');
      if (fits(app) && exists(f)) { file = f; how = 'app:' + folder; break; }
    }
    return { file, how };
  }

  const oldSets = JSON.parse(fs.readFileSync(path.join(OLD, 'keyguard.json'), 'utf8')).parameterSets;
  const names = Object.keys(oldSets).filter(n => !ONLY || n.includes(ONLY));
  const jobs = [], pairs = [];
  const mapping = [];
  for (const n of names) {
    const { file, how } = oaFor(n);
    mapping.push({ design: n, openings: path.relative(OLD, file).startsWith('..') ? '(empty starter)' : path.relative(OLD, file), how });
    const saved = String(oldSets[n].rotate_tablet_180_degrees ?? 'no').replace(/"/g, '');
    const rots = SAVED_ONLY ? [saved] : [saved, saved === 'yes' ? 'no' : 'yes'];
    for (const rot of rots) {
      const p = { design: n, rot, saved: rot === saved };
      p.old = jobs.push({ id: jobs.length, preset: n, rot, scad: SCAD, json: path.join(OLD, 'keyguard.json'), oa: file }) - 1;
      p.new = jobs.push({ id: jobs.length, preset: n, rot, scad: SCAD, json: path.join(NEW, 'keyguard.json'), oa: STARTER }) - 1;
      jobs[p.old].map = path.join(OUT, 'maps', p.old + '.bin'); jobs[p.new].map = path.join(OUT, 'maps', p.new + '.bin');
      jobs[p.old].pair = jobs[p.new].pair = pairs.length;
      pairs.push(p);
    }
  }
  fs.writeFileSync(path.join(OUT, 'openings-mapping.json'), JSON.stringify(mapping, null, 1));
  console.log(`[${stamp()}] ${names.length} designs, ${pairs.length} comparisons, ${jobs.length} renders, ${WORKERS} at a time. Results in ${OUT}`);

  const results = new Array(jobs.length);
  const mapDiffs = new Array(pairs.length);
  // Lay the two maps over each other; group the points that differ by more than MAP_TOL into
  // regions (points within about 1 mm of each other join), then throw the maps away.
  function compareMaps(p) {
    const A = results[p.old], B = results[p.new];
    const load = (r, id) => r.ok ? { ...r.map, data: new Float32Array(fs.readFileSync(jobs[id].map).buffer.slice(0)) } : null;
    const a = load(A, p.old), b = load(B, p.new);
    for (const id of [p.old, p.new]) fs.rmSync(jobs[id].map, { force: true });
    if (!a || !b) return null;
    const I0 = Math.min(a.i0, b.i0), J0 = Math.min(a.j0, b.j0);
    const I1 = Math.max(a.i0 + a.nx, b.i0 + b.nx), J1 = Math.max(a.j0 + a.ny, b.j0 + b.ny);
    const at = (m, i, j) => { const x = i - m.i0, y = j - m.j0; return x >= 0 && y >= 0 && x < m.nx && y < m.ny ? m.data[y * m.nx + x] : 0; };
    // Regions are found on a 1 mm block grid (G x G points per block): a block with any
    // differing point is "on", and touching blocks (diagonals too) join. So points within
    // 1 mm of each other always share a region, and points up to 2 mm apart may. Linear in
    // the map's size, so a keyguard that differs everywhere costs no more than one that
    // differs nowhere (the point-by-point search this replaced, 10 Dec 2026, stalled for
    // hours on large differences).
    const G = Math.round(1 / MAP_CELL), W = I1 - I0, H = J1 - J0;
    const BW = Math.ceil(W / G), BH = Math.ceil(H / G);
    const diff = new Float32Array(W * H), block = new Int32Array(BW * BH).fill(-1);
    for (let j = 0; j < H; j++) for (let i = 0; i < W; i++) {
      const d = at(b, i + I0, j + J0) - at(a, i + I0, j + J0);
      if (Math.abs(d) > MAP_TOL) { diff[j * W + i] = d; block[((j / G) | 0) * BW + ((i / G) | 0)] = 0; }
    }
    let label = 0;
    for (let s = 0; s < block.length; s++) {
      if (block[s] !== 0) continue;
      label++; block[s] = label; const q = [s];
      while (q.length) {
        const c = q.pop(), cx = c % BW, cy = (c / BW) | 0;
        for (let dy = -1; dy <= 1; dy++) for (let dx = -1; dx <= 1; dx++) {
          const x = cx + dx, y = cy + dy;
          if (x < 0 || y < 0 || x >= BW || y >= BH) continue;
          const n = y * BW + x; if (block[n] === 0) { block[n] = label; q.push(n); }
        }
      }
    }
    const regions = Array.from({ length: label }, () => ({ n: 0, i0: Infinity, i1: -Infinity, j0: Infinity, j1: -Infinity, vol: 0, more: 0, less: 0 }));
    for (let j = 0; j < H; j++) for (let i = 0; i < W; i++) {
      const d = diff[j * W + i]; if (!d) continue;
      const r = regions[block[((j / G) | 0) * BW + ((i / G) | 0)] - 1], ci = i + I0, cj = j + J0;
      r.n++; r.vol += d; r.more = Math.max(r.more, d); r.less = Math.min(r.less, d);
      r.i0 = Math.min(r.i0, ci); r.i1 = Math.max(r.i1, ci); r.j0 = Math.min(r.j0, cj); r.j1 = Math.max(r.j1, cj);
    }
    const mm = i => +(MAP_X0 + i * MAP_CELL).toFixed(2);
    return regions.sort((x, y) => y.n - x.n).map(r => ({
      x: [mm(r.i0), mm(r.i1 + 1)], y: [mm(r.j0), mm(r.j1 + 1)],
      area_mm2: +(r.n * MAP_CELL * MAP_CELL).toFixed(3), volume_mm3: +(r.vol * MAP_CELL * MAP_CELL).toFixed(3),
      thicker_mm: +r.more.toFixed(3), thinner_mm: +(-r.less).toFixed(3) }));
  }
  const resultsFile = path.join(OUT, 'renders.jsonl');
  fs.writeFileSync(resultsFile, '');
  let next = 0, done = 0; const t0 = Date.now();
  await new Promise(resolve => {
    let live = 0;
    const start = () => {
      const w = new Worker(fileURLToPath(import.meta.url)); live++;
      const feed = () => { if (next < jobs.length) w.postMessage(jobs[next++]); else { w.terminate(); if (--live === 0) resolve(); } };
      w.on('message', r => {
        results[r.id] = r; done++;
        { const p = pairs[jobs[r.id].pair]; if (results[p.old] && results[p.new]) mapDiffs[jobs[r.id].pair] = compareMaps(p); }
        fs.appendFileSync(resultsFile, JSON.stringify({ ...r, preset: jobs[r.id].preset, rot: jobs[r.id].rot, side: jobs[r.id].oa === STARTER && jobs[r.id].json.startsWith(NEW) ? 'new' : 'old' }) + '\n');
        if (done % 20 === 0 || done === jobs.length) {
          const per = (Date.now() - t0) / done / 1000;
          console.log(`[${stamp()}] ${done}/${jobs.length} renders, about ${Math.round(per * (jobs.length - done) / 60)} min left`);
        }
        feed();
      });
      w.on('error', e => { console.error('worker failed:', e.message); live--; start(); });
      feed();
    };
    for (let i = 0; i < Math.min(WORKERS, jobs.length); i++) start();
  });

  // Compare each pair.
  const rel = (a, b) => Math.abs(a - b) / Math.max(1, Math.abs(a), Math.abs(b));
  const rows = [];
  for (const [k, p] of pairs.entries()) {
    const a = results[p.old], b = results[p.new], regions = mapDiffs[k] || [];
    let verdict, detail = '';
    if (!a?.ok || !b?.ok) { verdict = 'could not render'; detail = `original: ${a?.ok ? 'ok' : a?.error}; converted: ${b?.ok ? 'ok' : b?.error}`; }
    else if (a.stats.hash === b.stats.hash) verdict = 'identical';
    else {
      const bb = Math.max(...[0, 1, 2].flatMap(k => [Math.abs(a.stats.lo[k] - b.stats.lo[k]), Math.abs(a.stats.hi[k] - b.stats.hi[k])]));
      const dv = b.stats.vol - a.stats.vol, da = b.stats.area - a.stats.area;
      if (!regions.length && rel(a.stats.vol, b.stats.vol) < 1e-6 && rel(a.stats.area, b.stats.area) < 1e-5 && bb < 0.001) verdict = 'same shape';
      else {
        verdict = 'DIFFERENT';
        const big = regions[0];
        detail = `volume ${dv >= 0 ? '+' : ''}${dv.toFixed(2)} mm³, outline moved up to ${bb.toFixed(3)} mm, ${regions.length} place${regions.length === 1 ? '' : 's'}` +
          (big ? `; largest ${big.area_mm2} mm² at x ${big.x.join('..')}, y ${big.y.join('..')}` : ' (none on the 0.05 mm map)');
      }
    }
    rows.push({ ...p, verdict, detail, regions: regions.slice(0, 50), oldWarn: a?.warnings?.length || 0, newWarn: b?.warnings?.length || 0 });
  }
  fs.writeFileSync(path.join(OUT, 'comparison.json'), JSON.stringify(rows, null, 1));

  // Keep both STLs of each differing pair for a look in a slicer or the app.
  const diff = rows.filter(r => r.verdict === 'DIFFERENT');
  if (diff.length) {
    console.log(`[${stamp()}] re-rendering ${diff.length} differing pairs to keep their STL files`);
    const keepJobs = diff.flatMap(r => [r.old, r.new].map((id, k) => ({ ...jobs[id], map: undefined, keep: path.join(OUT, 'differ', `${r.design} - ${r.saved ? 'saved' : 'turned'} - ${k ? 'converted' : 'original'}.stl`) })));
    await new Promise(resolve => {
      let i = 0, live = 0;
      const start = () => { const w = new Worker(fileURLToPath(import.meta.url)); live++;
        const feed = () => { if (i < keepJobs.length) w.postMessage({ ...keepJobs[i++], id: 0 }); else { w.terminate(); if (--live === 0) resolve(); } };
        w.on('message', feed); feed(); };
      for (let k = 0; k < Math.min(WORKERS, keepJobs.length); k++) start();
    });
  }

  const count = (list, v) => list.filter(r => r.verdict === v).length;
  const lines = [];
  for (const [label, list] of [['Saved rotation', rows.filter(r => r.saved)], ['Turned 180 degrees', rows.filter(r => !r.saved)]]) {
    if (!list.length) continue;
    lines.push(`${label}: ${list.length} designs. Identical ${count(list, 'identical')}, same shape ${count(list, 'same shape')}, DIFFERENT ${count(list, 'DIFFERENT')}, could not render ${count(list, 'could not render')}.`);
    for (const r of list.filter(r => r.verdict !== 'identical' && r.verdict !== 'same shape')) lines.push(`  ${r.verdict}: ${r.design}  ${r.detail}`);
  }
  const warnMismatch = rows.filter(r => r.oldWarn !== r.newWarn);
  if (warnMismatch.length) lines.push(`Warnings differ between the two renders for ${warnMismatch.length} comparisons (see renders.jsonl).`);
  const report = `Ready-to-print collections compared ${stamp()}\nOriginal: ${OLD}\nConverted: ${NEW}\nKeyguard file: ${SCAD}\n\n` + lines.join('\n') + '\n';
  fs.writeFileSync(path.join(OUT, 'report.txt'), report);
  console.log('\n' + report);
}
