// Companion pages: a one-page PDF guide for each video, and the course map. Adapted from
// Conversant AAC's scripts/video/companion.mjs.
//
// A companion page is made from the same script as its video, in the same run, from the
// same pictures, so the two can't disagree. Its steps are the script steps that carry
// `page:` wording, each shown with the picture from that step.
//
// One page is a promise to the reader, so a page that runs onto a second sheet stops the
// render rather than quietly becoming two pages.
import fs from 'node:fs';
import path from 'node:path';
import { spawnSync } from 'node:child_process';
import { PROJECT } from '../lib/sample-project.mjs';

export const MAX_PAGE_STEPS = 6;
const VIDEOS = path.join(PROJECT, 'Videos');

export function readCourse() {
  return JSON.parse(fs.readFileSync(path.join(PROJECT, 'scripts', 'video', 'course.json'), 'utf8'));
}

const scriptFor = (item) => item.id && fs.existsSync(path.join(PROJECT, 'scripts', 'video', 'scripts', `${item.id}.mjs`));
const made = (item) => item.id && fs.existsSync(path.join(VIDEOS, `${item.id}.mp4`));

// The training course (training.json): routes of stops, each an existing how-to video or a
// training lesson of its own. Its lessons are made like every video, but published only on
// the training pages (publish-training.py), never on the videos page or in the guide book.
export function readTraining() {
  return JSON.parse(fs.readFileSync(path.join(PROJECT, 'scripts', 'video', 'training.json'), 'utf8'));
}

// Every training lesson, as a course entry ({ id, num, title, learn, route }), in route order.
export function trainingLessons() {
  return readTraining().routes.flatMap((r) => r.stops.filter((s) => s.lesson)
    .map((s) => ({ id: s.lesson, num: s.num, title: s.title, learn: s.learn, route: r.key, training: true })));
}

// A lesson's entry, and the next stop on its route that is made or has a script. Its
// closing "{next}" names that stop, whether a lesson or an existing video.
function placeInTraining(id) {
  const videos = Object.fromEntries(readCourse().groups.flatMap((g) => g.items).map((x) => [x.id, x]));
  for (const r of readTraining().routes) {
    const i = r.stops.findIndex((s) => s.lesson === id);
    if (i < 0) continue;
    const s = r.stops[i];
    const entry = { id, num: s.num, title: s.title, learn: s.learn, route: r.key, training: true };
    const next = r.stops.slice(i + 1).map((n) => n.video ? videos[n.video]
      : n.lesson ? { id: n.lesson, num: n.num, title: n.title, learn: n.learn } : null)
      .find((x) => x && (made(x) || scriptFor(x)));
    return { entry, next };
  }
  return null;
}

// The course entry for a video, and the next video that has a script. "Next" only names
// a video that exists, so a closing line never promises one that isn't made.
export function placeInCourse(id) {
  const all = readCourse().groups.flatMap((g) => g.items);
  const i = all.findIndex((x) => x.id === id);
  if (i < 0) {
    const t = placeInTraining(id);
    if (t) return t;
    throw new Error(`STOPPING - ${id} is not in scripts/video/course.json or training.json`);
  }
  const next = all.slice(i + 1).find((x) => x.num !== all[i].num && (made(x) || scriptFor(x)));
  return { entry: all[i], next };
}

export const fullTitle = (x) => x.version ? `${x.title} (${x.version})` : x.title;

const esc = (s) => String(s).replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
const today = () => new Date().toLocaleDateString('en-US', { month: 'long', day: 'numeric', year: 'numeric' });

const STYLE = `
  * { box-sizing: border-box; }
  body { font-family: Arial, Helvetica, sans-serif; color: #1f2933; margin: 0; font-size: 11pt; line-height: 1.35; }
  .kicker { font-size: 9.5pt; color: #52606d; letter-spacing: 0.02em; }
  h1 { font-size: 20pt; margin: 2pt 0 4pt; color: #1F3864; }
  .learn { font-size: 12pt; margin: 0 0 4pt; }
  .meta { font-size: 9.5pt; color: #52606d; margin-bottom: 12pt; }
  h2 { font-size: 12.5pt; color: #2E74B5; margin: 10pt 0 6pt; border-bottom: 1.5px solid #9fb3c8; padding-bottom: 2pt; font-weight: normal; }
  ol.steps { list-style: none; padding: 0; margin: 0; display: grid; grid-template-columns: 1fr 1fr; gap: 8pt 16pt; }
  ol.steps li { break-inside: avoid; }
  ol.steps img { width: 3.1in; max-width: 100%; height: auto; margin: 0 auto; border: 1px solid #9fb3c8; border-radius: 3px; display: block; }
  .num { display: inline-block; width: 18pt; height: 18pt; line-height: 18pt; text-align: center; border-radius: 50%;
         background: #1F3864; color: #fff; font-weight: bold; font-size: 10pt; margin-right: 5pt; flex: none; }
  .stext { margin-top: 4pt; display: flex; align-items: flex-start; }
  .stext span:last-child { flex: 1; }
  ul.trouble { margin: 0; padding-left: 16pt; }
  ul.trouble li { margin-bottom: 3pt; }
  .next { margin-top: 10pt; font-size: 11pt; }
  table.map { width: 100%; border-collapse: collapse; margin-bottom: 8pt; }
  table.map td { padding: 4pt 6pt; border-bottom: 1px solid #d9e2ec; vertical-align: top; }
  table.map td.n { width: 34pt; font-weight: bold; color: #1F3864; }
  table.map td.t { width: 45%; font-weight: bold; }
  .note { font-size: 10pt; color: #52606d; }
`;

const FOOTER = `<div style="font-family: Arial, sans-serif; font-size: 8pt; color: #52606d; width: 100%; padding: 0 0.6in; display: flex; justify-content: space-between;">
  <span>Volksswitch.org | Keyguard Designer how-to videos</span>
  <span>Page <span class="pageNumber"></span> of <span class="totalPages"></span></span></div>`;

const countPages = (pdf) => (pdf.toString('latin1').match(/\/Type\s*\/Page(?!s)/g) || []).length;

async function printPdf(browser, html, outPath, { onePage }) {
  const page = await browser.newPage();
  try {
    await page.setContent(html, { waitUntil: 'load' });
    const pdf = Buffer.from(await page.pdf({
      format: 'Letter', printBackground: true, displayHeaderFooter: true,
      headerTemplate: '<div></div>', footerTemplate: FOOTER,
      margin: { top: '0.55in', right: '0.6in', bottom: '0.6in', left: '0.6in' },
    }));
    const pages = countPages(pdf);
    if (onePage && pages !== 1) {
      throw new Error(`STOPPING - the companion page came out ${pages} pages long; shorten its steps or wording`);
    }
    fs.writeFileSync(outPath, pdf);
    return pages;
  } finally {
    await page.close();
  }
}

// A picture for the page: zoomed in on what the step points at, so it can be read on
// paper, and compressed, so the PDF stays small. The zoom never goes tighter than half the
// screen, so the reader can still tell where on the screen it is.
function thumbnail(ffmpeg, frame) {
  const { file, box, view } = frame;
  const k = view.deviceScaleFactor;
  const W = view.width, H = view.height;
  let filter = 'scale=900:-1';
  if (box) {
    const aspect = W / H;
    let w = Math.max((box.right - box.left) * 1.5, W / 2);
    let h = Math.max((box.bottom - box.top) * 1.5, H / 2);
    if (w / h > aspect) h = w / aspect; else w = h * aspect;
    w = Math.min(w, W); h = Math.min(h, H);
    const cx = (box.left + box.right) / 2, cy = (box.top + box.bottom) / 2;
    const x = Math.min(Math.max(cx - w / 2, 0), W - w);
    const y = Math.min(Math.max(cy - h / 2, 0), H - h);
    const px = (v) => Math.round(v * k / 2) * 2;
    filter = `crop=${px(w)}:${px(h)}:${px(x)}:${px(y)},scale=900:-2`;
  }
  const jpg = file.replace(/\.png$/, '.page.jpg');
  const r = spawnSync(ffmpeg, ['-y', '-v', 'error', '-i', file, '-vf', filter, '-q:v', '5', jpg]);
  if (r.status !== 0) throw new Error(`Could not shrink ${file}: ${r.stderr}`);
  return `data:image/jpeg;base64,${fs.readFileSync(jpg).toString('base64')}`;
}

export async function makeCompanion({ browser, script, frames, seconds, ffmpeg }) {
  const { entry, next } = placeInCourse(script.id);
  const steps = script.steps.map((s, i) => ({ s, i })).filter(({ s }) => s.page);
  if (!steps.length) throw new Error(`STOPPING - ${script.id} has no steps marked for its page`);
  if (steps.length > MAX_PAGE_STEPS) {
    throw new Error(`STOPPING - ${script.id} marks ${steps.length} steps for its page; ${MAX_PAGE_STEPS} fit on one page`);
  }
  const items = steps.map(({ s, i }, n) => `<li>
      <img src="${thumbnail(ffmpeg, frames[i])}" alt="">
      <div class="stext"><span class="num">${n + 1}</span><span>${esc(s.page)}</span></div></li>`).join('');
  const trouble = (script.trouble || []).map((t) => `<li>${esc(t)}</li>`).join('');
  const nextLine = next
    ? `<p class="next"><b>Watch next:</b> ${esc(next.num)} ${esc(next.title)}${/[.?!]$/.test(next.title) ? '' : '.'}</p>`
    : '';
  const html = `<!doctype html><html><head><meta charset="utf-8"><style>${STYLE}</style></head><body>
    <div class="kicker">Keyguard Designer ${entry.training ? 'training lesson' : 'how-to video'} ${esc(entry.num)}</div>
    <h1>${esc(fullTitle(entry))}</h1>
    <p class="learn">${esc(entry.learn)}</p>
    <div class="meta">The video is ${Math.round(seconds)} seconds long. Updated ${today()}.</div>
    <h2>Steps</h2><ol class="steps">${items}</ol>
    ${trouble ? `<h2>If something goes wrong</h2><ul class="trouble">${trouble}</ul>` : ''}
    ${nextLine}
  </body></html>`;
  const out = path.join(VIDEOS, `${script.id}.pdf`);
  // If the wording runs long, the pictures get smaller until the page fits on one sheet;
  // past the smallest size, the render stops and says so.
  const sizes = ['3.1in', '2.75in', '2.4in'];
  for (const [n, w] of sizes.entries()) {
    try {
      await printPdf(browser, html.replace('ol.steps img { width: 3.1in;', `ol.steps img { width: ${w};`), out, { onePage: true });
      return out;
    } catch (e) {
      if (n === sizes.length - 1 || !/pages long/.test(e.message)) throw e;
    }
  }
  return out;
}

// The course map: every group, listing only the videos made so far.
export async function makeCourseMap(browser) {
  let body = '';
  for (const g of readCourse().groups) {
    const ready = g.items.filter(made);
    if (!ready.length) continue;
    const rows = ready.map((x) => `<tr><td class="n">${esc(x.num)}</td><td class="t">${esc(fullTitle(x))}</td><td>${esc(x.learn)}</td></tr>`).join('');
    body += `<h2>${esc(g.name)}${g.path ? ' <span class="note">(watch these in order)</span>' : ''}</h2><table class="map">${rows}</table>`;
  }
  const html = `<!doctype html><html><head><meta charset="utf-8"><style>${STYLE}</style></head><body>
    <div class="kicker">Keyguard Designer how-to videos</div>
    <h1>Learning the Keyguard Designer</h1>
    <p class="learn">Short videos, a minute or two each, that show you how to design a keyguard. Each one has a one-page guide with the same steps.</p>
    <div class="meta">Start with "Getting started" and "Measuring", and watch those in order. After that, pick the ones you need. Updated ${today()}.</div>
    ${body}
  </body></html>`;
  const out = path.join(VIDEOS, 'Learning the Keyguard Designer.pdf');
  await printPdf(browser, html, out, { onePage: false });
  return out;
}
