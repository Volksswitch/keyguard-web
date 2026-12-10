// Training lesson T13 (Keyguards for a Caseload, the deep end): when to reach for the openings
// and additions file. Ken, 10 Dec 2026: the file stays, because it supports concepts more
// complex and less common than Custom Openings should hold; Custom Openings takes the
// high-runners. What the file has that Custom Openings doesn't comes from the file's own
// column notes (keyguard_v108): text, SVG shapes, bumps and more kinds of ridge, case additions
// (plastic added outside the case opening), tablet openings, and variables of your own.
import { all, view, openOpenings, closeOpenings, closeSections } from '../helpers.mjs';
import { RTP } from './t3-open-ready-to-print.mjs';

const FILE = [
  'screen_openings=[',
  '// ID, shape, height, width, corner,    x,    y, cut | build, anchor, surface, length, thickness, [edge_slopes], [special parms]',
  '[   0,   "r",      0,     0,      0,    0,    0,           0,    "L",     "T",      0,         0,            [],              [] ],',
  '];',
  '',
  'case_openings=[',
  '// ID, shape, height, width, corner,    x,    y, cut | build, anchor, surface, length, thickness, [edge_slopes], [special parms]',
  '[   0,   "r",      0,     0,      0,    0,    0,           0,    "L",     "T",      0,         0,            [],              [] ],',
  '];',
  '',
  'case_additions=[',
  '// ID, shape, height, width, corner,    x,    y, cut | build, [trim]',
  '[   0,   "r",      0,     0,      0,    0,    0,           0,     [] ],',
  '];',
  '',
  'tablet_openings=[',
  '// ID, shape, height, width, corner,    x,    y, cut | build, anchor, surface, length, thickness, [edge_slopes], [special parms]',
  '[   0,   "r",      0,     0,      0,    0,    0,           0,    "L",     "T",      0,         0,            [],              [] ],',
  '];',
];
const SHAPES = [
  '  Shape      height  width  corner  cut | build  anchor  surface  ...',
  '  r            x       x      x          x         x        x',
  '  c            x                         x                  x',
  '  hd           x       x                 x         x        x',
  '  oa1-4                       x          x',
  '  text         x                         x                  x',
  '  svg          x       x                 x',
  '  bump         x',
  '  ridge                                  x         x',
  '  hridge, vridge, cridge, rridge, aridge1-4 ...',
  '  support              x      x                    x',
];

export default {
  id: 't13-when-openings-file',
  project: { ...RTP, skill: 'advanced' },
  trouble: [
    "The file is shared by every design in the project folder. A design's own openings belong in its my boxes or in Custom Openings.",
    "Keep a copy of the file before you change it.",
  ],
  steps: [
    { before: all(closeSections(), view('top'), openOpenings('eye')), highlight: '#openings-panel',
      page: "Custom Openings holds the changes asked for most: rectangles, circles, ridges, supports, rounded corners.",
      say: "Custom Openings holds the changes people ask for most: rectangles, circles, ridges, supports and " +
           "rounded corners. It's kept simple on purpose." },
    { before: closeOpenings(), dialog: { kind: 'text', file: 'openings_and_additions.txt', lines: FILE },
      highlight: '#vid-dialog [data-part="text"]',
      page: "The openings and additions file, in the project folder, is the full-power tool.",
      say: "The openings and additions file, in the project folder, is the full-power tool, for designs that " +
           "are more complex, and less common. It's a text file you edit in any text editor." },
    { dialog: { kind: 'text', file: 'openings_and_additions.txt', lines: SHAPES, mark: [6, 7, 8, 9, 10] },
      highlight: '#vid-dialog [data-part="text"]',
      page: "It has shapes Custom Openings doesn't: words, drawings, bumps, and more kinds of ridge.",
      say: "It has shapes Custom Openings doesn't: words, drawings from an S V G file, bumps, and more kinds " +
           "of ridge. And any opening can cut part way, or build up instead of cutting." },
    { dialog: { kind: 'text', file: 'openings_and_additions.txt', lines: FILE, mark: [11, 12, 13, 14, 16, 17, 18, 19] },
      highlight: '#vid-dialog [data-part="text"]',
      page: "Case additions add plastic outside the case opening. Tablet openings follow the tablet itself.",
      say: "Case additions add plastic outside the case opening, such as a tab for a case with a lip. Tablet " +
           "openings are placed on the tablet itself. Neither is in Custom Openings." },
    { dialog: { kind: 'text', file: 'openings_and_additions.txt', lines: ['c1 = gw/nc;', 'mid = (gt+gb)/2;', '', ...FILE.slice(0, 4)], mark: [1, 2] },
      highlight: '#vid-dialog [data-part="text"]',
      page: "And you can make variables of your own, so openings follow the grid.",
      say: "And you can make variables of your own, so openings follow the grid when the layout changes. " +
           "Variables in the Openings and Additions File shows how." },
    { highlight: '#project-folder-label',
      page: "One file serves every design in the folder. Use it when Custom Openings can't make the change.",
      say: "One file serves every design in the project folder. So reach for it when Custom Openings can't " +
           "make the change, and keep a copy before you edit it. {next}" },
  ],
};
