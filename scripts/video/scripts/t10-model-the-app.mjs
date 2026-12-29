// Training lesson T10 (Model the App): keeping the tablet and case, replacing the app. The
// Fintie WordPower 42 design becomes a TD Snap 5 x 5 design. The values typed are those of the
// collection's own Fintie TD Snap 5 x 5 design (checked 10 Dec 2026): the top bar ends 99
// pixels down with no message bar of its own, six columns of 32 by 21 mm with 3 mm corners,
// and the two right-hand cells of the top row merged. The collection does have that design;
// it stands in here for an app it doesn't have, so the values are known to be right.
import { all, click, view, openSection, setParam, row, around, closeSections } from '../helpers.mjs';
import { RTP, showScreenshot } from './t3-open-ready-to-print.mjs';

const head = (name) => `.section[data-section="${name}"] .section-header`;

export default {
  id: 't10-model-the-app',
  project: RTP,
  answers: ['Fintie TD Snap 5x5'],
  trouble: [
    "Leave Tablet, Tablet Case and the mounting settings alone: they're the half you're keeping.",
    "If the old app's openings are still there, empty my screen openings in Special Actions and Settings.",
  ],
  steps: [
    { before: all(closeSections(), view('fit')), highlight: '#preset-input',
      say: "When the tablet and case match a ready-to-print design but the app doesn't, keep the design's " +
           "case work, and replace only the app. Here, the Fintie case design, for TD Snap instead of TouchChat." },
    { before: click('#add-preset-btn'), highlight: '#preset-input',
      page: "Open the ready-to-print design for your tablet and case, and save a copy under a new name.",
      say: "Open the design for your tablet and case, and save a copy under a new name first." },
    { ringBox: around(...['App Layout in px', 'App Layout in mm', 'Bar Info', 'Grid Info', 'Grid Special Settings'].map(head)),
      page: "The app's settings are App Layout, Bar Info, Grid Info and Grid Special Settings. Change only those.",
      say: "The app is described in App Layout, Bar Info, Grid Info and Grid Special Settings, and by any " +
           "openings of its own. Change only those. The tablet, the case and the mounting stay." },
    { before: all(showScreenshot('TD Snap 5x5.png'), view('top')), highlight: '#viewport',
      say: "Put a screenshot of the new app in the folder, and show it. Nothing lines up yet." },
    { highlight: '#picture-btn',
      say: "The quickest way to fix that is the button Design on the picture. It has a video of the same name, on " +
           "this route. This lesson changes the numbers one by one, so you can see what each does." },
    { before: all(openSection('App Layout in px'), setParam('bottom_of_status_bar', 0),
        setParam('bottom_of_upper_message_bar', 0), setParam('bottom_of_upper_command_bar', 99)),
      highlight: '.section[data-section="App Layout in px"]',
      page: "Measure the new app's bars on its screenshot, and enter them.",
      say: "Measure the new app's bars on its screenshot. TD Snap has one bar across the top, holding the " +
           "message, so it has no message bar of its own. Its top bar ends 99 pixels down." },
    { before: all(openSection('Bar Info'), setParam('expose_upper_message_bar', 'no'), setParam('expose_upper_command_bar', 'yes')),
      highlight: '.section[data-section="Bar Info"]',
      say: "In Bar Info, open that bar, so the message can be tapped." },
    { before: all(openSection('Grid Info'), setParam('number_of_columns', 6), setParam('cell_width_in_mm', 32),
        setParam('cell_height_in_mm', 21), setParam('cell_corner_radius', 3)),
      highlight: '.section[data-section="Grid Info"]',
      page: "In Grid Info, enter the new app's rows, columns and button sizes.",
      say: "In Grid Info, enter its rows and columns, and the size of its buttons: six columns, each opening " +
           "32 by 21 millimeters." },
    { before: all(openSection('Grid Special Settings'), setParam('merge_cells_horizontally_starting_at', '32, 33')),
      highlight: row('merge_cells_horizontally_starting_at'),
      say: "Where a button spans two cells, merge them in Grid Special Settings." },
    { before: all(openSection('Special Actions and Settings'), setParam('my_screen_openings', '')),
      highlight: row('my_screen_openings'),
      page: "Clear the old app's own openings: empty my screen openings.",
      say: "The old app's own openings, at the ends of TouchChat's bar, don't belong here. Clear them: empty " +
           "my screen openings, in Special Actions and Settings." },
    { before: all(closeSections(), view('top')), highlight: '#save-preset-btn',
      page: "Check against the screenshot, and click Save preset.",
      say: "Check every opening against the screenshot, and click Save preset. The case work came with it, " +
           "untouched. The next lessons show how to measure an app. {next}" },
  ],
};
