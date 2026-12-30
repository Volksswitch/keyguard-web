// Training lesson T11 (Model the Case): keeping the tablet and app, replacing the case. The
// Fintie WordPower 42 design moves to an LTROP case, using the values of the collection's own
// LTROP WordPower 42 design (checked 10 Dec 2026): a case opening 165 by 241 mm with 6 mm
// corners, and slide-in tabs 3 mm long. Its other differences (an off-center opening, which
// is Advanced, and an opening for the case's handle beside the screen) are named, not typed.
import { all, click, view, openSection, setParam, row, around, closeSections, openOpenings, closeOpenings,
  onKeyguard } from '../helpers.mjs';
import { RTP } from './t3-open-ready-to-print.mjs';

const head = (name) => `.section[data-section="${name}"] .section-header`;

export default {
  id: 't11-model-the-case',
  project: RTP,
  answers: ['LTROP WordPower 42'],
  trouble: [
    "Leave App Layout, Bar Info and the grid settings alone: they're the half you're keeping.",
    "Print a two-layer test before the real keyguard. A case is easy to measure a little wrong.",
  ],
  steps: [
    { before: all(closeSections(), view('fit')), ringBox: onKeyguard(),
      say: "When the tablet and app match a ready-to-print design but the case doesn't, keep the app work, " +
           "which is the harder part to measure, and replace only the case. Here, the Fintie design, moved " +
           "to an LTROP case." },
    { before: click('#add-preset-btn'), highlight: '#preset-input',
      page: "Open the ready-to-print design for your tablet and app, and save a copy under a new name.",
      say: "Open the design for your tablet and app, and save a copy under a new name first." },
    { highlight: head('Tablet Case'),
      page: "The case's settings are Tablet Case, Mounting Method and its Info section. Change only those.",
      say: "The case is described in Tablet Case," },
    { ringBox: around(...['Mounting Method', 'Slide-in Tabs Info'].map(head)),
      say: "in Mounting Method and the mounting method's own section, and by any openings beside the " +
           "screen. Change only those." },
    { before: all(openSection('Tablet Case'), setParam('height_of_opening_in_case', 165),
        setParam('width_of_opening_in_case', 241), setParam('case_opening_corner_radius', 6)),
      ringBox: around(row('height_of_opening_in_case'), row('case_opening_corner_radius')),
      page: "In Tablet Case, enter the new case opening: its height, width and corner radius.",
      say: "Measure the new case's opening, and enter its height, width and corner radius in Tablet Case. " +
           "Here, 165 by 241 millimeters, with 6 millimeter corners. Case Opening from a Photo shows how the app " +
           "can measure it for you." },
    { before: all(openSection('Slide-in Tabs Info'), setParam('vertical_slide_in_tab_length', 3)),
      highlight: '.section[data-section="Slide-in Tabs Info"]',
      page: "Choose how it mounts on this case, and set that method's Info section.",
      say: "Choose how the keyguard mounts on this case. This one also takes slide-in tabs, a little shorter, " +
           "in Slide-in Tabs Info." },
    { before: all(closeSections(), view('top'), openOpenings('table')), highlight: '.og-add[data-grid="case"]',
      page: "Openings beside the screen, for the case's own features, are case openings in Custom Shapes.",
      say: "If the case has features beside the screen that need room, add them as case openings, in Custom " +
           "Shapes. They're measured in millimeters from the case opening's lower-left corner." },
    { before: all(closeOpenings(), view('fit')), highlight: '#save-preset-btn',
      page: "Click Save preset, and print a two-layer test before the real keyguard.",
      say: "Click Save preset. Then print a two-layer test, from Testing the Fit, before the real keyguard. " +
           "A case that isn't centered on the screen, or hugs it tightly, has a video of its own. {next}" },
  ],
};
