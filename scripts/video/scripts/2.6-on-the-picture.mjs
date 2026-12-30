// How-to video 2.6: Design on the picture (release 149), on the manual sample's TouchChat
// WordPower 42 screenshot. It starts from the design default values, whose tablet is the
// sample's iPad 9th generation, so the 3 by 4 grid it opens on is plainly not this app's.
// Suggest a layout finds 6 rows by 7 columns; the steps then show how to check and
// change each part, and Change Cells covers one cell and merges two.
//
// Nothing here is a typed position on the screen: `spot` turns a point on the screenshot, in
// its own pixels, into a place in the window from the drawing the app itself made.
import { all, around, click, closeSections, openSection, row, settled, sleep, view, wait } from '../helpers.mjs';

// Where a point on the screenshot (in its pixels) is in the window.
const spot = (page, x, y) => page.evaluate(([x, y]) => {
  const m = document.querySelector('#pic-svg > g').getScreenCTM();
  return { x: m.a * x + m.e, y: m.d * y + m.f };
}, [x, y]);
// A press-and-drag from one point on the screenshot to another.
const dragOn = (from, to) => async (page) => {
  const a = await spot(page, ...from), b = await spot(page, ...to);
  await page.mouse.move(a.x, a.y);
  await page.mouse.down();
  await page.mouse.move(b.x, b.y, { steps: 10 });
  await page.mouse.up();
  await sleep(400);
};
// A box around part of the screenshot, for a ring.
const onPicture = (x0, y0, x1, y1) => async (page) => {
  const a = await spot(page, x0, y0), b = await spot(page, x1, y1);
  return { x: a.x, y: a.y, w: b.x - a.x, h: b.y - a.y };
};
// The right edge of an opening in the first column, dragged in by `by` screenshot pixels. The
// edge is found from the size the app put in the Customizer, and the grid is seven columns.
const narrower = (by) => async (page) => {
  const w = Number(await page.locator('[data-param-name="cell_width_in_px"] input').first().inputValue());
  if (!(w > 100)) throw new Error('STOPPING - Suggest a layout gave the cell openings no width');
  const edge = 2160 / 14 + w / 2;
  await dragOn([edge, 800], [edge - by, 800])(page);
  const now = Number(await page.locator('[data-param-name="cell_width_in_px"] input').first().inputValue());
  if (!(now < w)) throw new Error('STOPPING - dragging the edge of an opening did not make it narrower');
};
const step = (n) => click(`#pic [data-step="${n}"]`);

export default {
  id: '2.6-on-the-picture',
  project: { preset: 'design default values' },
  trouble: [
    "If you don't see the Design on the picture button, set the skill level to Intermediate.",
    "If it says there's no clear grid of buttons, check that the screenshot shows the app's main page, " +
    "with nothing open on top of it.",
    "The picture doesn't show everything. Ridges and supports made in Custom Shapes, engraved text, and anything " +
    "in the openings file appear only in the 3D view.",
  ],
  steps: [
    { before: all(closeSections(), view('fit')), highlight: '#picture-btn',
      page: "With your screenshot in the project folder and your tablet chosen, click Design on the picture.",
      say: "The quickest way to describe your app's layout is on a picture of it. Put your screenshot in " +
           "the project folder, choose your tablet, and click Design on the picture." },
    { before: all(click('#picture-btn'), wait(1200)), highlight: '#pic-view',
      say: "Your screenshot fills the window, with the keyguard drawn over it. What you do here fills in " +
           "the Customizer for you, so there are no pixels to measure." },
    { highlight: '#pic-sug',
      say: "Start with Suggest a layout. The app looks for the bars, and for the rows and columns of buttons." },
    { before: async (page) => {
        await page.click('#pic-sug');
        await page.waitForFunction(() => /starting layout/.test(document.getElementById('pic-hint').textContent), null, { timeout: 60000 });
        await sleep(400);
      }, highlight: '#pic-hint',
      say: "Here, it found six rows and seven columns. It's a starting point, so check it against the " +
           "picture. Four steps let you change it." },
    { before: openSection('App Layout in px'), ringBox: around(row('bottom_of_status_bar'), row('bottom_of_upper_command_bar')),
      page: "Click Suggest a layout, and check it against the picture. The settings it changed turn blue in the Customizer.",
      say: "Look at the Customizer, too. The settings you just changed are marked in blue, so you can see where your work " +
           "went. When they're in a closed section, its heading turns blue." },
    { ringBox: around('#pic-chip0', '#pic-chip2'),
      say: "In Bars, each line sits on the edge of one of the app's bars. Drag a line, or the handle with its number, " +
           "to move it." },
    { before: click('#pic [data-bar="2"]'), ringBox: around('#pic-bar0', '#pic-bar2'),
      page: "In Bars, drag each line onto the edge of its bar, and tick Leave open on the cards of the bars to leave open.",
      say: "Each bar has a card, with its name. Tick Leave open on the bars that should have an opening. Here, the message " +
           "bar stays open, so it can be tapped, and the command bar is closed. If your app doesn't have a bar, its card " +
           "says none." },
    { before: step(1), highlight: '#pic-nav',
      say: "The first time, click Next to go through the steps in order. When you come back to change something, click the " +
           "name of its step." },
    { before: step(2), ringBox: onPicture(-45, 135, 2205, 1665),
      page: "In Rows and Columns, put the red lines on the outside edges of the outer buttons.",
      say: "In Rows and Columns, set how many there are. The red lines belong on the outside edges of the outer " +
           "buttons, and the blue lines in the middle of the spaces between them. The app works out the padding." },
    { before: all(step(3), narrower(14)), ringBox: onPicture(0, 186, 2160, 1620),
      page: "In Cell Openings, drag the edge of one opening to size them all.",
      say: "In Cell Openings, drag the edge of one opening, and they all change together. For a button outside " +
           "the grid, drag across it, to give it an opening of its own." },
    { before: all(step(4), dragOn([770, 1500], [1080, 1500])), highlight: '#pic-pop',
      page: "In Change Cells, click a cell or drag across several. Cover, merge or add a ridge. Then click Done.",
      say: "To change single cells, use Change Cells. Click a cell, or drag across several, and choose to cover " +
           "them, merge them into one opening, or put a ridge around them." },
    { before: click('#pic-pop [data-act="merge"]'), ringBox: around('#pic-undo', '#pic-over'),
      say: "Undo takes back one step at a time, and Start over clears what you've set." },
    { before: async (page) => { await page.click('#pic-done'); await sleep(500); await settled(page, 2500); }, highlight: '#viewport',
      say: "Click Done to see the keyguard in 3D. When it looks right, save the design as a preset. {next}" },
  ],
};
