// How-to video 2.7: Case opening from a photo (release 150). The "photo" is a drawing to
// scale (scripts/doc-generators/draw-case-photo.py), so nobody's own picture is published:
// the sample's iPad 9th generation in a case whose opening is 239 by 163 mm, with cut-outs
// for the camera and the home button. The app measures it as a clinician's photo.
//
// The sample folder has keyguard designer file 112, as video 5.2's case opening test needs.
import path from 'node:path';
import { all, around, click, closeSections, openSection, row, settled, sleep, view } from '../helpers.mjs';
import { PROJECT } from '../../lib/sample-project.mjs';

export const PHOTO = path.join(PROJECT, 'Documents', 'video-pictures', 'tablet-in-case.jpg');
// Closes a step's pop-up instructions.
const ok = async (page) => { await page.click('#pho-card [data-ok]'); await sleep(400); };
const tool = (name) => `#pho-tools [data-do="${name}"]`;
// The yellow rectangle, from the four lines the app draws it with.
const rectangle = async (page) => {
  const r = await page.evaluate(() => {
    const b = [...document.querySelectorAll('#pho-svg line')].map((e) => e.getBoundingClientRect());
    if (b.length < 4) return null;
    const x = Math.min(...b.map((r) => r.left)), y = Math.min(...b.map((r) => r.top));
    return { x, y, w: Math.max(...b.map((r) => r.right)) - x, h: Math.max(...b.map((r) => r.bottom)) - y };
  });
  if (!r) throw new Error('STOPPING - no rectangle is drawn on the photo');
  return r;
};
// The home button's cut-out: the one furthest right.
const homeCutOut = async (page) => {
  const r = await page.evaluate(() => [...document.querySelectorAll('#pho-svg path')].map((e) => e.getBoundingClientRect())
    .map((r) => ({ x: r.x, y: r.y, w: r.width, h: r.height })).sort((a, b) => b.x - a.x)[0]);
  if (!r) throw new Error('STOPPING - the cut-out for the home button is not marked on the photo');
  return r;
};
const chooseHomeCutOut = async (page) => {
  const r = await homeCutOut(page);
  await page.mouse.click(r.x + r.w / 2, r.y + r.h / 2);
  await sleep(300);
};

export default {
  id: '2.7-case-from-a-photo',
  project: { dir: 'Documents/video-samples/case', preset: 'design default values' },
  trouble: [
    "If a message with a red border says the picture was stretched, check your type of tablet in the Customizer before " +
    "you go on. A wrong tablet makes every measurement wrong.",
    "If you don't see the camera button, set the skill level to Intermediate.",
    "If the rectangle doesn't start on the edges of the screen, click Fix the screen, and drag the red dots to the " +
    "screen's corners.",
    "If a cut-out isn't marked, drag across it, starting just outside the yellow line.",
  ],
  steps: [
    { before: all(closeSections(), openSection('Tablet Case'), view('fit')), highlight: '#photo-btn',
      say: "The opening in a case is hard to measure with a ruler. The app can measure it from a photo of the tablet " +
           "in its case. Choose your tablet in the Customizer, then click Case opening from a photo." },
    { before: click('#photo-btn'), highlight: '#pho-why',
      page: "Put a light page on the tablet, in its case. Take a photo from about a foot above it, with the flash off.",
      say: "First, take the photo. Put a bright, light page on the tablet. Hold your phone flat, about a foot above " +
           "the middle of the screen, with the flash off, and get the whole case opening in the picture." },
    { highlight: '#pho-first',
      page: "Click Case opening from a photo, the camera in the toolbar. Then click Choose a photo.",
      say: "Bring the photo to this computer, and click Choose a photo. Photos from an iPhone open as they are. A " +
           "picture of the case from a store's website works too." },
    { before: async (page) => { await page.setInputFiles('#pho-file', PHOTO); await page.waitForSelector('#pho-card [data-v="photo"]'); await sleep(500); },
      highlight: '#pho-card',
      say: "If the app can't tell how far away the camera was, it asks where the picture came from. Click the answer " +
           "that fits." },
    { before: click('#pho-card [data-v="photo"]'), highlight: '#pho-card',
      say: "At each step, a pop-up tells you what to do. Once you know the way, you can turn it off." },
    { before: ok, ringBox: rectangle,
      say: "The app knows the size of your tablet's screen, so the screen is its ruler. The yellow rectangle starts on " +
           "the edges of the screen. Slide each side out to the edge of the case opening, where the case begins." },
    { highlight: tool('box'),
      say: "The quickest way is to click Suggest the case opening, and the app moves the sides for you." },
    { before: click(tool('box')), ringBox: rectangle,
      say: "Check all four. Roll the mouse wheel to zoom in on what you point at. If a side isn't right, slide it." },
    { ringBox: around(row('height_of_opening_in_case'), row('width_of_opening_in_case')),
      page: "Click Suggest the case opening, and check all four sides, or slide them yourself. The settings that change turn blue.",
      say: "The Customizer is filled in as you go, and the settings your last change touched are marked in blue. Here, the opening is 163 millimeters high, and 239 wide." },
    { before: all(click('#pho-nav [data-go="next"]'), ok), ringBox: around('#pho-tools [data-f="r-"]', '#pho-tools [data-f="r+"]'),
      say: "Click Next. The app suggests how round the corners are, and marks any cut-outs in the case, for a camera or " +
           "a home button. To go back and change something later, click the name of its step." },
    { before: all(chooseHomeCutOut, click('#pho-pop [data-act="tab"]')), highlight: '#pho-pop',
      page: "Click Next. For each cut-out, choose Tab, Notch or Neither.",
      say: "Click a cut-out, and choose. A tab fills it with part of the keyguard. A notch cuts the keyguard back, so a " +
           "camera can see out. Neither leaves the edge straight." },
    { highlight: tool('test'),
      page: "Save a case opening test, print it, and try it in the case before you print the whole keyguard.",
      say: "Before you print the whole keyguard, save a case opening test. It's a thin frame that prints quickly. If it " +
           "drops into the case without bending, and leaves no gap, the size is right." },
    { before: async (page) => { await page.click('#pho-done'); await sleep(500); await settled(page, 2500); }, highlight: '#viewport',
      page: "Click Done, and save the design as a preset. Cancel puts the settings back as they were.",
      say: "If you change your mind, Cancel puts every setting back as it was. Otherwise, click Done to see the keyguard in 3D, and save the design as a preset. {next}" },
  ],
};
