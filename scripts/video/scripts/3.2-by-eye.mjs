// How-to video 3.2: placing openings by eye, in Custom Shapes.
// Add arms the shape and a click on the keyguard places it (release 147): here the middle
// of the 3D view, which is the middle of the screen when it looks straight down. It is
// 10 mm across.
import { addShape, clickAt, all, click, view, openOpenings, closeOpenings, drag, atView, key } from '../helpers.mjs';

export default {
  id: '3.2-by-eye',
  trouble: [
    "If dragging turns the keyguard instead of moving the opening, start the drag on the opening itself.",
    "If the by eye tab won't place openings in pixels, accept the keyguard designer update when " +
    "it's offered, or set the unit of measure to millimeters.",
  ],
  steps: [
    { before: all(view('top'), openOpenings('eye')), highlight: '#openings-panel',
      page: "Click Custom Shapes in the toolbar. The by eye tab lets you draw on the keyguard.",
      say: "Custom Shapes adds openings the grid can't make. Click its button in the toolbar. On " +
           "the by eye tab, you draw them right on the keyguard." },
    { before: all(addShape('r'), clickAt([0.5, 0.5])), ringBox: atView(0.5, 0.5, 70, 70),
      page: "Choose Rectangle or Circle in the list, click Add, then click on the keyguard. A new opening, 10 millimeters across, appears where you click.",
      say: "Choose Rectangle or Circle in the list, and click Add. Then click on the keyguard. A new opening, 10 millimeters " +
           "across, appears with its middle where you click." },
    { before: drag([0.5, 0.5], [0.66, 0.36]), ringBox: atView(0.66, 0.36, 70, 70),
      page: "Drag it where you want it. The keyguard is re-cut when you let go.",
      say: "Drag it where you want it. The opening follows the pointer, and the keyguard is re-cut " +
           "when you let go." },
    { ringBox: atView(0.66, 0.36, 70, 70),
      say: "Drag the white handles to make it bigger or smaller, and the yellow dot to round its corners." },
    { before: key('ArrowLeft', 3), ringBox: atView(0.645, 0.36, 70, 70),
      say: "The arrow keys nudge it one millimeter at a time, or ten with Shift held. Control Z " +
           "takes back the last change." },
    { before: all(click('#help-btn'), click('#help-menu [data-help="moves"]')), highlight: '#moves-modal',
      page: "The Help menu's Custom Shapes moves card lists every move: Shift-click, Ctrl-drag to copy, and more.",
      say: "More moves, like Shift-click to move several at once, or Control and drag to make a copy, " +
           "are on the moves card in the Help menu." },
    { before: async (page) => { await page.keyboard.press('Escape'); }, highlight: '#openings-save',
      page: "Click Save to put the openings in the design, then Save preset to keep it.",
      say: "Click Save to put the openings in the design. Then click Save preset, to keep them." },
    { before: closeOpenings({ save: true }), highlight: '#save-preset-btn',
      say: "Until you do, the red star beside the design's name says there's a change to save. {next}" },
  ],
};
