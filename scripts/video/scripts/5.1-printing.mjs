// How-to video 5.1: printing on its back, or on its face. From the website page "Printing Your
// Keyguard on Its Face", brought in line with print fins (keyguard version 110, 27 Dec 2026):
// back down is the usual way, a sloped edge included, because the designer adds its own
// supports. Face down is the choice for a smoother top, with add print fins set to "no", and
// only when the top is flat. The sample is the Advanced one with a sloped edge and version 110.
import { all, view, openSection, setParam, row, closeSections, pan, zoom, drag } from '../helpers.mjs';

// The screenshot is turned off first: seen from below, it would show through mirrored.
const noScreenshot = all(openSection('Special Actions and Settings'), setParam('include_screenshot', 'no'));

// A close look at the fins under one corner, tipped so they stand up from the page.
const underCorner = all(view('bottom'),
  pan([0.18, 0.88], [0.62, 0.52]), zoom(12), drag([0.5, 0.5], [0.44, 0.32]));

export default {
  id: '5.1-printing',
  project: { dir: 'Documents/video-samples/sloped', skill: 'advanced' },
  trouble: [
    "No add print fins setting? Accept the keyguard update the app offers when you open the project.",
    "If a face-down print comes loose from the plate, the rails may be too narrow to hold it. Print it back down instead.",
  ],
  steps: [
    { before: all(noScreenshot, closeSections(), view('top')), highlight: '#viewport',
      say: "Print most keyguards with their back on the printer's build plate, even one with a sloped " +
           "edge, like this one." },
    { before: view('bottom'), highlight: '#viewport',
      page: "Print with the back on the build plate. Built-in supports, called print fins, hold up the edge.",
      say: "Here it is from below. The outer edge hangs over the build plate, so the designer adds thin " +
           "supports under it, called print fins. Raised tabs and small shelves around the edge get " +
           "them too." },
    { before: underCorner, highlight: '#viewport',
      page: "Leave your slicer's own supports off. After printing, pull the fins away; pliers help.",
      say: "Leave your slicer's own supports turned off. After printing, pull the fins away. Pliers help." },
    { before: all(view('bottom'), openSection('Keyguard Basics'), setParam('add_print_fins', 'no')), highlight: row('add_print_fins'),
      page: "To print face down, for a smoother top, first set add print fins to no.",
      say: "You can print a keyguard face down instead, for a smoother top, especially on a smooth build " +
           "sheet. First set add print fins to no, because the fins only work with the back on the plate." },
    { highlight: row('screen_area_thickness'),
      page: "Face down only works if the top is flat: the screen area as thick as the keyguard.",
      say: "Face down only works if the top is flat. The screen area thickness has to match the " +
           "keyguard thickness." },
    { before: openSection('Special Actions and Settings'), highlight: row('cell_edge_chamfer'),
      page: "The rails between openings need to be wide, with chamfered edges, to hold to the plate.",
      say: "The rails between the openings need to be wide enough, with chamfered edges, to hold to " +
           "the plate." },
    { before: all(closeSections(), view('top')), highlight: '#viewport',
      page: "Nothing raised on top: no ridges, no raised tabs, no clip-on strap pedestals.",
      say: "And nothing can stand up from the top: no ridges, no raised tabs, and no clip-on strap " +
           "pedestals." },
    { say: "If your keyguard passes, turn it over in your slicer before you slice it. {next}" },
  ],
};
