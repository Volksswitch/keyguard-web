// Training lesson T14 (Keyguards for a Caseload, the deep end): reading and writing the
// openings and additions file. On the Fintie WordPower 42 design, which measures the screen in
// millimeters from its upper-left corner, the command bar runs from about 9.3 to 17.9 mm down
// (97 and 186 pixels at 0.0962 mm a pixel), so an opening 6 mm tall centered 13.6 mm down, in
// the middle of the 207.8 mm screen, opens the middle of the bar. The row is written with plain
// numbers; lesson T13 and video 7.11 show variables. Saved the way a clinician saves from a
// text editor (writeProjectFile); the app sees the change and redraws.
import { all, view, closeSections, writeProjectFile, atView } from '../helpers.mjs';
import { RTP, FOLDER, showScreenshot } from './t3-open-ready-to-print.mjs';

const HEAD = '// ID, shape, height, width, corner,    x,    y, cut | build, anchor, surface, length, thickness, [edge_slopes], [special parms]';
const EMPTY = '[   0,   "r",      0,     0,      0,    0,    0,           0,    "L",     "T",      0,         0,            [],              [] ],';
const MINE = '[   1,   "r",      6,    40,      2,  104,  13.6,         0,    "L",     "T",      0,         0,            [],              [] ],';
const REST = [
  '', 'case_openings=[', HEAD, EMPTY, '];',
  '', 'case_additions=[', '// ID, shape, height, width, corner,    x,    y, cut | build, [trim]',
  '[   0,   "r",      0,     0,      0,    0,    0,           0,     [] ],', '];',
  '', 'tablet_openings=[', HEAD, EMPTY, '];', '',
];
const BEFORE = ['screen_openings=[', HEAD, EMPTY, '];'];
const AFTER = ['screen_openings=[', HEAD, MINE, '];'];

export default {
  id: 't14-openings-file-rows',
  project: RTP,
  trouble: [
    "Every row ends with a comma, and every section ends with ]; on a line of its own.",
    "If the keyguard stops drawing after you save, read the Console: it names the line it couldn't read.",
    "A row whose ID is 0 is ignored, so the file's example rows change nothing.",
  ],
  steps: [
    { before: all(showScreenshot('TouchChat WordPower 42.png'), closeSections(), view('top')),
      dialog: { kind: 'text', file: 'openings_and_additions.txt', lines: [...BEFORE, ...REST] },
      highlight: '#vid-dialog [data-part="text"]',
      page: "Open openings_and_additions.txt from the project folder in a text editor.",
      say: "Open the openings and additions file, from the project folder, in a text editor such as Notepad. " +
           "It has four sections: screen openings, case openings, case additions, and tablet openings." },
    { dialog: { kind: 'text', file: 'openings_and_additions.txt', lines: [...BEFORE, ...REST], mark: [2] },
      highlight: '#vid-dialog [data-part="line-2"]',
      page: "Each section starts with a line naming its columns.",
      say: "Each section starts with a line naming its columns. Each row below it is one opening: an I D, " +
           "its shape, its height, width and corner, then where its center is, x and y." },
    { dialog: { kind: 'text', file: 'openings_and_additions.txt', lines: [...BEFORE, ...REST], mark: [3] },
      highlight: '#vid-dialog [data-part="line-3"]',
      page: "A row with ID 0 is ignored. Give your rows 1, 2 and so on.",
      say: "A row whose I D is zero is ignored, so this example row changes nothing. Give your own rows 1, 2, " +
           "and so on." },
    { dialog: { kind: 'text', file: 'openings_and_additions.txt', lines: [...AFTER, ...REST], mark: [3] },
      highlight: '#vid-dialog [data-part="line-3"]',
      page: "Write a row: shape, height, width, corner, then x and y, in the screen's unit, from its starting corner.",
      say: "Here's a row: a rectangle, 6 millimeters tall and 40 wide, with 2 millimeter corners, its center " +
           "104 millimeters across and 13.6 down. Screen openings use the screen's unit of measure, from its " +
           "starting corner: here, millimeters, from the upper left." },
    { before: writeProjectFile('openings_and_additions.txt', [...AFTER, ...REST].join('\n'), FOLDER),
      ringBox: atView(0.5, 0.115, 140, 40),
      page: "Save the file. The app sees the change and redraws.",
      say: "Save the file. The app sees the change and redraws, with the middle of the command bar open." },
    { highlight: '#viewport',
      say: "The file is shared by every design in this folder, so this opening is now in all of them. To give " +
           "one design its own openings, use its my boxes, in The My Openings and Additions Boxes. {next}" },
  ],
};
