// Training lesson T3 (Tweak): opening a ready-to-print design in the keyguard designer.
//
// The practice folder, Documents/training-samples/ready-to-print/, is a fixed copy of part of
// the ready-to-print collection as Ken converted it on 9 Dec 2026 (openings kept in each
// design's own settings, no openings files to copy around): the 52 iPad 7, 8, 9 designs for
// the Fintie and LTROP cases, the keyguard designer file the collection was converted with,
// and four of its screenshots, put beside the designs so the app finds them. A fixed copy, so
// the lessons stay true when the collection changes. Every Tweak lesson starts from the
// Fintie TouchChat WordPower 42 design, the one lesson T1 downloads.
import { all, click, ready, inDialog, openSection, setParam, row, view, closeSections, settled } from '../helpers.mjs';

export const PRACTICE = 'Documents/training-samples/ready-to-print';
export const DESIGN = 'iPad 7,8,9 - Fintie - TC WordPower 42';
export const FOLDER = 'ready_to_print_designs';
// The practice folder, opened on the Fintie WordPower 42 design: what every later lesson starts from.
export const RTP = { dir: PRACTICE, name: FOLDER, preset: DESIGN, skill: 'intermediate' };
const TWEAK_PAGE = 'https://volksswitch.org/index.php/volks-devices/customizable-3d-printable-keyguard-for-grid-based-free-form-and-hybrid-aac-apps-on-tablets/ready-to-print-keyguard-designs/tweaking-the-ready-to-print-keyguard-designs/';

// The screenshot shown under the keyguard, chosen from the list in the 3D view.
export const screenshot = (name) => async (page) => {
  await page.locator('#screenshot-picker').selectOption({ label: name });
  await settled(page, 1500);
};
// Include screenshot on, and the named one chosen.
export const showScreenshot = (name) => all(openSection('Special Actions and Settings'),
  setParam('include_screenshot', 'yes'), closeSections(), screenshot(name));

const FOLDERS = [['Forms', 'folder'], ['Photos', 'folder'], ['ready_to_print_designs', 'folder']];

export default {
  id: 't3-open-ready-to-print',
  project: { dir: PRACTICE, name: FOLDER, open: false },
  answers: ['Fintie WordPower 42 for Sam'],
  trouble: [
    "If the list of designs is short or empty, the folder you opened isn't the unzipped ready-to-print folder.",
    "If no screenshot appears, check that it's a PNG or JPEG file in the project folder itself, not in a folder inside it.",
  ],
  steps: [
    { web: TWEAK_PAGE, scroll: 'a[href$="ready_to_print_designs.zip"]', highlight: 'a[href$="ready_to_print_designs.zip"]',
      page: "On the Tweaking the Ready-to-Print Keyguard Designs page, download the zip file, and unzip it.",
      say: "To change a ready-to-print keyguard, start from the design that's already made. The Tweaking " +
           "page offers every design in one zip file. Download it, and unzip it." },
    { dialog: { kind: 'folder', path: ['Documents'], items: FOLDERS, selected: 'ready_to_print_designs' },
      highlight: inDialog('ok'),
      page: "In the keyguard designer, click Open Project, and choose the ready_to_print_designs folder.",
      say: "That makes a folder called ready to print designs. In the keyguard designer, click Open Project, " +
           "and choose that folder." },
    { before: all(click('#open-project-btn'), ready({ preset: null, skill: 'intermediate', name: FOLDER })),
      highlight: '#project-folder-label',
      say: "It opens like any other project. Every ready-to-print design is a saved design in it." },
    { before: click('#preset-dropdown-btn'), highlight: '#preset-list',
      page: "Click the arrow beside the preset box. Each design is named for its tablet, its case and its app.",
      say: "Click the arrow beside the preset box. Each design is named for its tablet, its case, and its " +
           "app and page layout, in that order." },
    { before: async (page) => {
        await page.locator('#preset-list li', { hasText: DESIGN }).first().click();
        await settled(page, 3000);
      },
      highlight: '#preset-input',
      say: "Choose yours. Here, the iPad 7, 8, 9 design for the Fintie case, with TouchChat's WordPower 42." },
    { before: all(showScreenshot('TouchChat WordPower 42.png'), view('top')), highlight: '#viewport',
      page: "Put a screenshot of the app in the folder, and set include screenshot to yes. It should line up.",
      say: "Put a screenshot of the person's own app in the folder, and turn on include screenshot. Before " +
           "you change anything, check that the design lines up with it." },
    { highlight: '#screenshot-picker',
      say: "With several screenshots in the folder, choose the one you want from this list." },
    { before: click('#add-preset-btn'), highlight: '#preset-input',
      page: "Before you change anything, click the plus and save a copy under a new name.",
      say: "Before you change anything, save a copy under a new name: click the plus, type a name, and press " +
           "Enter. The ready-to-print design stays as it was, to go back to." },
    { highlight: '#preset-input',
      say: "Now make the change the person needs. Each of the next lessons is one common change. {next}" },
  ],
};
