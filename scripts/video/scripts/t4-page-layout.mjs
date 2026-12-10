// Training lesson T4 (Tweak): a different page layout of the same app. The Fintie WordPower
// 42 design becomes WordPower 60: the same app, its bars unmoved, ten columns instead of
// seven, each 17 mm wide instead of 26 (the values of the collection's own WordPower 60
// design, checked 10 Dec 2026).
import { all, click, view, openSection, setParam, row, closeSections } from '../helpers.mjs';
import { RTP, screenshot, showScreenshot } from './t3-open-ready-to-print.mjs';

export default {
  id: 't4-page-layout',
  project: RTP,
  answers: ['Fintie WordPower 60 for Sam'],
  trouble: [
    "If the openings drift further off the buttons across the grid, count the columns again.",
    "If the whole grid is shifted, line it up with the padding: see Setting the Padding by Hiding the Grid.",
  ],
  steps: [
    { before: all(showScreenshot('TouchChat WordPower 42.png'), view('top')), highlight: '#viewport',
      say: "This ready-to-print design is for TouchChat's WordPower 42 page. Suppose the person uses " +
           "WordPower 60 instead: the same app, with more buttons on the page." },
    { before: all(screenshot('TouchChat WordPower 60.png'), view('top')), highlight: '#screenshot-picker',
      page: "Put a screenshot of the new layout in the project folder, and choose it from the list.",
      say: "Put a screenshot of the new layout in the project folder, and choose it from the list. The " +
           "openings no longer match the buttons." },
    { before: all(openSection('Grid Info'), setParam('number_of_columns', 10)), highlight: row('number_of_columns'),
      page: "The app's bars haven't moved, so only the grid changes. In Grid Info, change the rows and columns.",
      say: "The app's bars haven't moved, so only the grid changes. In Grid Info, change the number of " +
           "columns, here from seven to ten. The rows stay at six." },
    { before: setParam('cell_width_in_mm', 17), highlight: row('cell_width_in_mm'),
      page: "Then make each opening fit its button: cell width and cell height.",
      say: "The buttons are narrower now, so the openings must be too. Change cell width, here to 17 " +
           "millimeters." },
    { before: all(closeSections(), view('top')), highlight: '#viewport',
      page: "Check every opening against the screenshot.",
      say: "Check every opening against the screenshot. Each one sits over its button again." },
    { before: click('#add-preset-btn'), highlight: '#preset-input',
      page: "Click the plus and save it under a new name.",
      say: "Click the plus and save it under its own name. If the whole grid were shifted, the padding " +
           "would line it up: that's in Setting the Padding by Hiding the Grid. {next}" },
  ],
};
