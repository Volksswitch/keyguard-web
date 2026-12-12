// Training lesson T7 (Tweak): ridges and touch cues for low vision. The collection's LWFL-VI
// design ("raised landmarks to help individuals who are blind or visually impaired", the iPad
// 7, 8, 9 page) is shown as the example, then the WordPower 42 design gets ridges of its own.
// On WordPower 42, "I" is the first cell of the second row from the top: (5 - 1) x 7 + 1 = 29.
import { around, all, click, view, openSection, setParam, row, preset, onKeyguard, openOpenings, closeOpenings,
  closeSections, zoom, atView } from '../helpers.mjs';
import { RTP, DESIGN, showScreenshot } from './t3-open-ready-to-print.mjs';

export default {
  id: 't7-touch-cues',
  project: RTP,
  answers: ['Fintie WordPower 42, ridges'],
  trouble: [
    "If ridge settings aren't in the list, set the skill level to Intermediate.",
    "Words and braille on the keyguard are at the Advanced skill level.",
  ],
  steps: [
    { before: all(preset('iPad 7,8,9 - Fintie - LWFL-VI'), closeSections(), view('fit')), ringBox: onKeyguard(),
      say: "For someone who can't see the keyguard well, its shape can carry the layout. The collection's " +
           "L W F L V I design, for LAMP Words for Life, has raised landmarks to find by touch." },
    // As in video 3.4: the screenshot shown and the view zoomed, so the ridge can be seen.
    { before: all(preset(DESIGN), showScreenshot('TouchChat WordPower 42.png'), openSection('Grid Special Settings'),
        setParam('add_a_ridge_around_these_cells', '29'), view('fit'), zoom(5)),
      highlight: row('add_a_ridge_around_these_cells'),
      page: "In Grid Special Settings, list the cells that get a raised ridge around them.",
      say: "Any design can have touch cues. In Grid Special Settings, list the cells that get a raised ridge " +
           "around them. Here, cell 29, the word I, a starting point for many sentences." },
    // The ring is on the ridge around cell 29, "I", where it lands in this zoomed view.
    { ringBox: atView(0.39, 0.36, 90, 55),
      page: "Height of ridge and thickness of ridge set its size.",
      say: "The ridge stands up around the opening. Height of ridge and thickness of ridge, in the same " +
           "section, set its size." },
    { before: all(view('top'), openOpenings('eye')), ringBox: around('#oge-shape', '#oge-add'),
      page: "In Custom Shapes, Ridge, in the list beside Add, puts a ridge anywhere: a line to follow between parts of the page.",
      say: "To put a ridge anywhere, such as a line between two parts of the page, use Ridge, in the list in Custom " +
           "Shapes. Ridges and Rounded Corners shows how." },
    { before: all(closeOpenings(), click('#add-preset-btn')), highlight: '#preset-input',
      page: "Click the plus and save it under a new name.",
      say: "Click the plus and save it under its own name. Words and braille can go on the keyguard too, at " +
           "the Advanced level: see Engraved Text and Braille. {next}" },
  ],
};
