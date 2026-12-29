// Screenshots of the real app for the User Manual, captured at twice screen resolution.
//
// ⚠ THESE ARE PHOTOGRAPHS OF THE RUNNING APP, NOT DRAWINGS (the rule Conversant's manual
// figures follow). The app is loaded, driven into each state the manual describes, and
// captured, so a figure can't show a layout the app no longer has.
//
// The app is opened with the sample project by scripts/lib/sample-project.mjs, which the
// how-to videos use too.
//
// It writes figures/*.png and figures/regions.json (each labeled element's box, in image
// pixels); label-manual-figures.py draws the numbered labels from that.
//
// Run it against this folder's server (the "keyguard-web" preview on port 8077, or
// serve.bat) for the figures that should show unreleased work, and against the live
// address for Check my setup, whose results name the address and the release:
//
//   node scripts/doc-generators/capture-manual-figures.mjs http://localhost:8077
//   node scripts/doc-generators/capture-manual-figures.mjs https://keyguard.volksswitch.org --only um-check.png
import fs from 'fs';
import path from 'path';
import { execFileSync } from 'child_process';
import { fileURLToPath } from 'url';
import { launch, openSampleProject, settled as settledOn, sleep } from '../lib/sample-project.mjs';

const HERE = path.dirname(fileURLToPath(import.meta.url));
const BASE = process.argv[2] || 'http://localhost:8077';
const ONLY = process.argv.includes('--only') ? process.argv[process.argv.indexOf('--only') + 1] : null;
const want = name => !ONLY || ONLY === name;
const OUT = path.join(HERE, 'figures');
const SCALE = 2;
fs.mkdirSync(OUT, { recursive: true });

const regions = {};

const browser = await launch();
const page = await browser.newPage({ viewport: { width: 1280, height: 800 }, deviceScaleFactor: SCALE, colorScheme: 'light' });
page.on('pageerror', e => console.log('page error:', e.message));

const settled = (ms) => settledOn(page, ms);
async function box(sel) {
  return page.locator(sel).first().evaluate(e => {
    const r = e.getBoundingClientRect();
    return { x: r.x, y: r.y, w: r.width, h: r.height };
  });
}
async function shot(name, clip) {
  if (!want(name)) return;
  // Software 3D drawing is slow with the full-size screenshot under the keyguard, so a
  // frame can take many seconds to arrive.
  await page.screenshot({ path: path.join(OUT, name), timeout: 180000,
    clip: clip ? { x: clip.x, y: clip.y, width: clip.w, height: clip.h } : undefined });
  console.log('captured', name);
}
const pad = (b, p) => ({ x: Math.max(0, b.x - p), y: Math.max(0, b.y - p), w: b.w + 2 * p, h: b.h + 2 * p });

// ---- the sample project, on its WordPower 42 design, at Intermediate, which shows the
// screenshot setting the manual's walkthrough uses ----
await openSampleProject(page, BASE);
console.log('unsaved-changes marker showing:', await page.evaluate(() => {
  const m = document.getElementById('dirty-marker');
  return !!m && getComputedStyle(m).display !== 'none' && getComputedStyle(m).visibility !== 'hidden' && (m.textContent || '').trim() !== '';
}));

// ---- Figure 1: the whole window ----
await page.click('#view-fit');
await settled(800);
await shot('um-screen.png');
// The third item says where the badge sits: a corner, or a fraction of the way across a
// thin strip, chosen so it covers nothing a reader needs (the toolbar's gap after PNG).
regions['um-screen.png'] = [
  ['1', await box('#viewport'), 'tl'],
  ['2', await box('#viewport-toolbar'), 'at:0.72'],
  ['3', await box('#right'), 'bl'],
  ['4', await box('#console-wrap'), 'br'],
];

// ---- Figure 5: the top of the Customizer ----
await shot('um-presets.png', pad(await box('#cust-header'), 4));

// ---- Figure 8: the toolbar ----
// The strip is too long and thin to read at page width, so the label script joins its two
// ends and leaves out the empty middle. Record where the ends are.
// Taken at Advanced: from release 138 the ruler and Styles buttons show only there, and the
// table under this figure describes them (8 Dec 2026). Back to Intermediate afterwards for
// the figures that follow.
await page.selectOption('#skill-select', 'advanced');
await settled(800);
await shot('um-toolbar.png', await box('#viewport-toolbar'));
const tb = await box('#viewport-toolbar'), png = await box('#export-png'), undo = await box('#undo-btn');
regions.toolbarCut = { leftEnd: png.x + png.w + 10 - tb.x, rightStart: undo.x - 10 - tb.x };
await page.selectOption('#skill-select', 'intermediate');
await settled(800);

// ---- Figure 2: the keyguard over the screenshot, from the top ----
await page.click('#view-top');
await settled(1200);
await shot('um-underlay.png', await box('#viewport'));

// ---- Figure 3: Design on the picture, at its second step ----
await page.click('#picture-btn');
await sleep(1500);
await page.click('#pic [data-step="2"]');
await sleep(800);
await shot('um-picture.png', await box('#pic'));
await page.click('#pic-done');
await settled(1500);

// ---- Figures 6 and 7: Custom Shapes ----
await page.click('#openings-btn');
await sleep(1500);
await page.selectOption('#oge-shape', 'r');
await page.click('#oge-add');
// Add arms the shape; a click on the keyguard places it (release 147).
{ const vb = await page.locator('#viewport').boundingBox();
  await page.mouse.click(vb.x + vb.width / 2, vb.y + vb.height / 2); }
await settled(1500);
await shot('um-byeye.png', await box('#viewport'));
await page.click('#openings-tabs [data-tab="table"]');
await sleep(800);
await shot('um-table.png', pad(await box('#openings-panel'), 2));
await page.click('#openings-tabs [data-tab="eye"]');
await sleep(500);
await page.click('#openings-cancel');
await sleep(500);
const discard = page.locator('button', { hasText: 'Discard' });
if (await discard.count()) await discard.first().click();
await settled(1500);

// ---- Figure 9: the Help menu ----
await page.click('#help-btn');
await sleep(400);
await shot('um-help.png', pad(await box('#help-menu'), 6));
await page.keyboard.press('Escape');
await sleep(300);

// ---- Figure 4: Case opening from a photo, at its second step ----
// After the others, because it changes the design. The "photo" is a drawing, made by
// draw-case-photo.py, so that nobody's own picture is published.
if (want('um-photo.png')) {
  const PHOTO = path.join(OUT, 'case-photo.jpg');
  if (!fs.existsSync(PHOTO)) execFileSync('python', [path.join(HERE, 'draw-case-photo.py')], { stdio: 'inherit' });
  const ok = async () => { const b = page.locator('#pho-card [data-ok]'); await sleep(400); if (await b.count()) await b.click(); await sleep(400); };
  await page.click('#photo-btn');
  await page.setInputFiles('#pho-file', PHOTO);
  await page.click('#pho-card [data-v="photo"]');
  await ok();
  await page.click('#pho-tools [data-do="box"]');
  await page.click('#pho-tools [data-do="next"]');
  await ok();
  await page.click('#pho-pop button:has-text("Notch")');       // the camera, chosen to begin with
  await sleep(300);
  // The home button's cut-out, at the right-hand edge of the opening.
  const mark = await page.evaluate(() => { const r = [...document.querySelectorAll('#pho-svg path, #pho-svg polygon')].map(e => e.getBoundingClientRect()).filter(r => r.width > 5 && r.width < 60 && r.height < 160).sort((a, b) => b.x - a.x)[0]; return r && { x: r.x + r.width / 2, y: r.y + r.height / 2 }; });
  if (!mark) throw new Error('the cut-out for the home button is not marked on the photo');
  await page.mouse.click(mark.x, mark.y);
  await sleep(300);
  await page.click('#pho-pop button:has-text("Tab")');
  await sleep(500);
  await shot('um-photo.png', await box('#pho'));
  await page.click('#pho-done');
  await settled(1500);
}

// ---- Figure 10: Troubleshooting after Check my setup ----
await page.click('#settings-btn');
await sleep(400);
await page.click('.cat[data-cat="trouble"]');
await sleep(400);
await page.locator('button', { hasText: 'Check my setup' }).first().click();
await sleep(9000);
await shot('um-check.png', pad(await box('#settings-modal'), 2));

if (!ONLY) fs.writeFileSync(path.join(OUT, 'regions.json'), JSON.stringify({ scale: SCALE, regions }, null, 1));
await browser.close();
console.log('done:', OUT);
