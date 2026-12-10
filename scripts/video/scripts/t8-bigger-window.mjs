// Training lesson T8 (Tweak): a bigger message window, and opening a bar. TouchChat's large
// message window ("WP42 (font size 72)" on the website, "TC WordPower 42 - lg wnd" in the
// collection) moves the bars down: in the collection's own design the bottoms of the status,
// message and command bars are 36, 192 and 281 pixels, and the cells are 17 mm tall instead
// of 19 (checked 10 Dec 2026). The design's own openings at the ends of the command bar are
// written with the bars' names (ucbh, ucbb, umbb), so they follow on their own.
import { all, click, view, openSection, setParam, row, closeSections } from '../helpers.mjs';
import { RTP, screenshot, showScreenshot } from './t3-open-ready-to-print.mjs';

export default {
  id: 't8-bigger-window',
  project: RTP,
  answers: ['Fintie WordPower 42, large window'],
  trouble: [
    "Measure each bar where its bottom edge is, in the screenshot's own pixels.",
    "If a bar's opening covers buttons it shouldn't, check that the screenshot and the bar measurements come from the same screen.",
  ],
  steps: [
    { before: all(showScreenshot('TouchChat WordPower 42 large window.png'), view('top')), highlight: '#viewport',
      say: "TouchChat can show a bigger message window, for bigger text. That pushes everything below it " +
           "down, and the keyguard no longer fits." },
    { before: openSection('App Layout in px'), highlight: '.section[data-section="App Layout in px"]',
      page: "In App Layout in px, change where each bar's bottom edge is, measured on the new screenshot.",
      say: "This design measures the app's bars in pixels, on a screenshot: where each bar's bottom edge is. " +
           "Measure them again on the new screenshot." },
    { before: all(setParam('bottom_of_status_bar', 36), setParam('bottom_of_upper_message_bar', 192),
        setParam('bottom_of_upper_command_bar', 281)),
      highlight: '.section[data-section="App Layout in px"]',
      say: "Here, the message bar now ends at 192 pixels, and the command bar at 281." },
    { before: all(openSection('Grid Info'), setParam('cell_height_in_mm', 17)), highlight: row('cell_height_in_mm'),
      page: "The grid has less room, so shorten each opening in Grid Info: cell height.",
      say: "The grid has less room, so the buttons are shorter. Make cell height match, here 17 millimeters." },
    { before: all(closeSections(), view('top')), highlight: '#viewport',
      page: "Check against the screenshot. The design's own openings follow the bars.",
      say: "Everything lines up again. The openings at the ends of the command bar moved on their own, " +
           "because they're placed by the bars." },
    { before: openSection('Bar Info'), highlight: row('expose_upper_command_bar'),
      page: "To open up one of the app's bars, set it to yes in Bar Info.",
      say: "To open up a whole bar instead, choose it in Bar Info. Sloped Edges and Bars has more." },
    { before: all(closeSections(), click('#add-preset-btn')), highlight: '#preset-input',
      page: "Click the plus and save it under a new name.",
      say: "Click the plus, and save it under its own name. {next}" },
  ],
};
