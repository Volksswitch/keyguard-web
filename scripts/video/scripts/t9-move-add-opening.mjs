// Training lesson T9 (Tweak): moving or adding an opening with Custom Shapes. The Fintie
// WordPower 42 design already has openings of its own at the ends of the covered command bar,
// over TouchChat's Menu and close buttons. Custom Shapes lists them as items it can't show,
// kept as they are (checked 10 Dec 2026), and shows only their rounded corners, which are
// written with the bars' names so they follow the app. The lesson adds one more opening, over
// the middle of the command bar, by eye. That warning makes the window tall enough to cover
// the middle of the keyguard, so the lesson drags it down by its title first, as a clinician
// would, and back up before the table tab, which is taller still.
import { addShape, all, click, view, openOpenings, closeOpenings, drag, atView, sleep } from '../helpers.mjs';
import { RTP, showScreenshot } from './t3-open-ready-to-print.mjs';

// Drags the Custom Shapes window by its title so its top edge is at `top` (a share of the
// browser window's height); the app keeps it on screen.
const movePanel = (top) => async (page) => {
  const t = await page.locator('#openings-title').boundingBox();
  const h = page.viewportSize().height;
  await page.mouse.move(t.x + 60, t.y + t.height / 2);
  await page.mouse.down();
  await page.mouse.move(t.x + 60, top * h + t.height / 2, { steps: 12 });
  await page.mouse.up();
  await sleep(400);
};

// Where the new opening is dragged to: over the middle of the command bar, in the top view.
const TO = [0.5, 0.115];

export default {
  id: 't9-move-add-opening',
  project: RTP,
  trouble: [
    "If dragging turns the keyguard instead of moving the opening, start the drag on the opening itself.",
    "If Custom Shapes isn't in the toolbar, set the skill level to Intermediate.",
  ],
  steps: [
    { before: all(showScreenshot('TouchChat WordPower 42.png'), view('top'), openOpenings('eye')),
      highlight: '#openings-panel',
      page: "Click Custom Shapes, in the toolbar.",
      say: "For a one-off change, like one more opening, use Custom Shapes, in the toolbar." },
    { highlight: '#openings-warn',
      say: "This design already has openings of its own, at the ends of the app's command bar. They use " +
           "more than this window draws, so it says so here, and keeps them exactly as they are." },
    { before: movePanel(0.9), highlight: '#openings-title',
      page: "If the window is in the way, drag it by its title.",
      say: "The window is in the way, so drag it by its title, down out of the way." },
    { before: addShape('r'), ringBox: atView(0.5, 0.5, 70, 70),
      page: "Choose Rectangle in the list, then click Add. A new opening appears in the middle.",
      say: "Say the learner needs the middle of the command bar too. Choose Rectangle in the list, then click Add. A new opening " +
           "appears in the middle of the screen." },
    { before: drag([0.5, 0.5], TO), ringBox: atView(...TO, 90, 50),
      page: "Drag it over the button, then drag its white handles to fit it.",
      say: "Drag it over the button, and the keyguard is re-cut when you let go. Drag its white handles to " +
           "fit it to the button. An opening the design already has moves the same way." },
    { before: all(movePanel(0.06), click('#openings-tabs [data-tab="table"]')), highlight: '#og-screen',
      page: "On the pixels or millimeters tab, check it or type it exactly.",
      say: "On the pixels or millimeters tab, each opening is a row of numbers, to check it or type it " +
           "exactly. Yours is the last row. The rounded corners above it are written with the app's bar " +
           "names, so they follow the app." },
    { highlight: '#openings-save',
      page: "Click Save, then save the design under a new name.",
      say: "Click Save to put it in the design. Then save the design under its own name." },
    { before: closeOpenings({ save: true }), highlight: '#add-preset-btn',
      say: "Custom Shapes holds the changes people ask for most. For anything it can't make, there's the " +
           "openings and additions file, on Keyguards for a Caseload. Then go on to Print and Fit." },
  ],
};
