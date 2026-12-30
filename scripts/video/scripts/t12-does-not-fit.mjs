// Training lesson T12 (Print and Fit, last stop): it doesn't fit, what to change. From what
// the test print shows to the setting that fixes it, drawn from the website's "Testing the Fit
// of Your Keyguard" (measurements slightly off; rails so wide they cover what a button means)
// and "Mounting with Slide-in Tabs", and from videos 5.2, 7.3, 7.5 and 7.6. The keyguard's
// outline is the case opening as measured, so a fit in the case is fixed there.
import { all, view, openSection, setParam, row, around, closeSections, scrollTo } from '../helpers.mjs';
import { RTP, showScreenshot } from './t3-open-ready-to-print.mjs';

export default {
  id: 't12-does-not-fit',
  project: RTP,
  trouble: [
    "Change one thing at a time, and test again, so you know what fixed it.",
    "Set first two layers only back to no before you print the real keyguard.",
  ],
  steps: [
    { before: all(showScreenshot('TouchChat WordPower 42.png'), view('top')), highlight: '#viewport',
      say: "A test print shows what's wrong. Here's where to go for each thing it can show." },
    { before: openSection('Tablet Case'), ringBox: around(row('height_of_opening_in_case'), row('width_of_opening_in_case')),
      page: "Won't go in, or rattles: the outline is the case opening you measured. Measure again, and change it.",
      say: "If it won't go into the case, or rattles in it: the keyguard's outline is the case opening you " +
           "measured. Measure again, and change the height or width in Tablet Case. A case opening test, from " +
           "Testing the Fit, checks the size with a quick print." },
    { before: scrollTo(row('left_edge_compensation_for_tight_cases')),
      ringBox: around(row('top_edge_compensation_for_tight_cases'), row('right_edge_compensation_for_tight_cases')),
      page: "Thin or breaking edges at a tight case: add plastic with the tight case settings.",
      say: "If an edge is thin, or breaks, because the case hugs the screen, the tight case settings add " +
           "plastic to it. There's No Free Lunch explains what that costs." },
    { before: openSection('Grid Info'), ringBox: around(row('number_of_rows'), row('cell_height_in_mm')),
      page: "Openings drift further off across the grid: check the rows, columns and cell sizes in Grid Info.",
      say: "If the openings drift further off their buttons across the grid, the rows, columns or button " +
           "sizes are off, in Grid Info. When the Cell Openings Are Off walks through it." },
    { highlight: row('cell_width_in_mm'),
      page: "Rails covering the words on the buttons: make the openings bigger.",
      say: "If the rails cover words or pictures a learner needs, make the openings a little bigger, so the " +
           "rails get thinner." },
    { before: openSection('Slide-in Tabs Info'), highlight: '.section[data-section="Slide-in Tabs Info"]',
      page: "Tabs loose, or won't go under the case: change their length and thickness.",
      say: "If the tabs are loose, or won't go under the edge of the case, change their length and thickness " +
           "in Slide-in Tabs Info." },
    { before: all(openSection('Special Actions and Settings'), setParam('first_two_layers_only', 'yes'), view('fit')),
      highlight: row('first_two_layers_only'),
      page: "Test again with first two layers only, then save the preset.",
      say: "Change one thing at a time, and test again with first two layers only. When it fits, set that " +
           "back to no, save the preset, and print the real keyguard." },
  ],
};
