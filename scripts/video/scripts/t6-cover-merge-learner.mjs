// Training lesson T6 (Tweak): covering or merging cells for one learner. The WordPower 42
// page is 6 rows by 7 columns; cells count from the bottom-left corner along each row, then up
// (video 3.1), so the top row, the folders that leave the page, is 36 to 42, and the "your"
// and "don't" buttons at the bottom left are 1 and 2.
import { all, click, view, openSection, setParam, row, closeSections } from '../helpers.mjs';
import { RTP, showScreenshot } from './t3-open-ready-to-print.mjs';

export default {
  id: 't6-cover-merge-learner',
  project: RTP,
  answers: ['Fintie WordPower 42, top row covered'],
  trouble: [
    "If the wrong cell closes, count again from the bottom-left corner, along the bottom row first.",
    "Merge cells only where the app's own button covers both cells.",
  ],
  steps: [
    { before: all(showScreenshot('TouchChat WordPower 42.png'), view('top')), highlight: '#viewport',
      say: "A keyguard can be made for one learner. Say this learner keeps leaving the page by tapping the " +
           "folders along the top. Covering them keeps the learner on the page." },
    { before: openSection('Grid Special Settings'), highlight: row('cover_these_cells'),
      page: "In Grid Special Settings, list the cells to cover, counting from the bottom-left corner.",
      say: "In Grid Special Settings, list the cells to cover. Cells are counted from the bottom-left corner, " +
           "along each row, then up. On this page, the top row is 36 to 42." },
    { before: all(setParam('cover_these_cells', '36,37,38,39,40,41,42'), closeSections(), view('top')),
      highlight: '#viewport',
      page: "Covered cells stay closed. Take a number out of the list to open its cell again.",
      say: "Those buttons are covered. As the learner grows, take a number out of the list and print it " +
           "again. The rest of the keyguard doesn't change." },
    { before: all(openSection('Grid Special Settings'), setParam('merge_cells_horizontally_starting_at', '1')),
      highlight: row('merge_cells_horizontally_starting_at'),
      page: "If you've made a button in the app twice as wide, merge its two cells into one opening.",
      say: "For a bigger target, first make the button bigger in the app. If it now covers two cells, " +
           "merge them: here, cell 1 joins the cell to its right." },
    { before: all(closeSections(), view('top')), highlight: '#viewport',
      say: "Merge cells vertically joins a cell with the one above it." },
    { before: click('#add-preset-btn'), highlight: '#preset-input',
      page: "Click the plus and save it under the learner's name.",
      say: "Click the plus, and save it under a name that says who it's for. {next}" },
  ],
};
