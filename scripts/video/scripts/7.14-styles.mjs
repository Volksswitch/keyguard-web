// How-to video 7.14: styles (release 138). A style is a basket of settings saved by name, for
// a tablet and app or a tablet and case, and copied onto a design in one step; the app does
// no checking. The sample is Documents/video-samples/styles/: the advanced sample plus a
// keyguard-styles.json that the app itself saved (three tablet and case styles, one tablet and
// app style). The video applies the clip-on straps style, takes it back with Undo, saves a
// tablet and app style from the design, points out Refresh and Delete (icons since release 145), and shows Import Styles with the computer's Open box
// drawn as a stand-in. The Styles button shows only at the Advanced skill level.
import { all, click, view, closeSections, inDialog, onKeyguard, settled, sleep, wait } from '../helpers.mjs';

// One of the window's two lists, opened, and a style in it chosen.
const choose = (list, name) => async (page) => {
  const item = page.locator(`#st-${list}-list li`, { hasText: name }).first();
  if (!(await item.isVisible())) { await page.click(`#st-${list}-drop`); await sleep(300); }
  await item.click();
  await sleep(300);
};
const openStyles = () => async (page) => {
  if (!(await page.locator('#styles-panel.open').count())) await page.click('#styles-btn');
  await sleep(600);
};
const closeStyles = () => click('#styles-close');
const apply = (list) => async (page) => { await page.click(`#st-${list}-apply`); await settled(page, 1500); };
const newStyle = (kind, name) => async (page) => {
  await page.selectOption('#st-new-kind', kind);
  await page.fill('#st-new-name', name);
  await sleep(300);
};

const OTHER = [['keyguard.json', 'JSON file'], ['keyguard-styles.json', 'JSON file']];

export default {
  id: '7.14-styles',
  project: { dir: 'Documents/video-samples/styles', preset: 'WordPower 42', skill: 'advanced' },
  trouble: [
    "If you don't see the Styles button, set the skill level to Advanced.",
    "A style copies its settings exactly as they were saved; the app doesn't check them. If the " +
    "keyguard looks wrong after Apply, click Undo.",
    "Styles are kept in keyguard-styles.json in the project folder. Keep it with the folder.",
  ],
  steps: [
    { before: all(closeSections(), view('fit')), highlight: '#styles-btn',
      page: "Styles, beside the ruler at the Advanced level, has a list for each kind: tablet and app, tablet and case.",
      say: "A style is a group of settings, saved under a name, that you can copy onto any design in " +
           "one step. The Styles button is beside the ruler, at the Advanced skill level." },
    { before: openStyles(), highlight: '#styles-panel',
      say: "There are two kinds of style, each with its own list. Tablet and App Settings holds the " +
           "tablet and the app's bars and layout. Tablet and Case Settings holds the tablet, the case, " +
           "and how the keyguard is mounted." },
    { before: click('#st-case-drop'), highlight: '#st-case-list',
      say: "Click the arrow to see the styles saved in this project. They're listed in alphabetical order." },
    { before: choose('case', 'clip-on straps'), highlight: '#st-case-apply',
      page: "Choose a style, then click Apply, the paint can beside its list.",
      say: "Choose one, then click Apply, the paint can beside its list. Each list has its own." },
    { before: all(apply('case'), closeStyles()), ringBox: onKeyguard([0.78, 0.2, 0.24, 0.82]),
      say: "Its settings are copied onto the design, and the keyguard redraws, here with notches for clip-on straps. " +
           "The app copies them exactly as they were saved; it doesn't check them." },
    { highlight: '#undo-btn',
      page: "Undo takes a style back in one step. Save preset keeps it.",
      say: "If it isn't what you wanted, Undo takes the whole style back in one step. To keep it, click " +
           "Save preset, as with any change." },
    { before: all(click('#undo-btn'), settled, openStyles(), newStyle('tablet-app', 'WordPower on iPad 9')),
      highlight: '#st-save',
      page: "To save a style, choose its kind, type a name and click Save Style.",
      say: "To save the design's own settings as a style, choose which kind, type a name, and click " +
           "Save Style." },
    { before: all(click('#st-save'), wait(800)), highlight: '#st-app-input',
      page: "Rename a style in its box, then Enter. The circling arrows refresh it from the design; the trash can deletes it.",
      say: "It's added to its list. To rename a style, change its name in the box and press Enter." },
    { highlight: '#st-app-refresh',
      say: "If you improve a design later, Refresh, the circling arrows, puts its settings as they are " +
           "now into the style, in place of the old ones. It asks first." },
    { highlight: '#st-app-del',
      say: "The trash can deletes a style from the project." },
    { highlight: '#st-import',
      say: "Import Styles adds the styles saved in another project folder." },
    { dialog: { kind: 'open', path: ['Documents', 'another keyguard project'], items: OTHER,
        selected: 'keyguard-styles.json', type: 'Keyguard styles file (*.json)' },
      highlight: inDialog('selected'),
      page: "Choose that project's keyguard-styles.json. A name already used gets a number.",
      say: "In the Open box, choose that project's keyguard styles file, and click Open. A style with a " +
           "name you already use comes in with a number after it." },
    { before: closeStyles(), highlight: '#project-folder-label',
      say: "Styles are kept in their own file, keyguard styles dot json, in the project folder, so keep " +
           "it with the folder. {next}" },
  ],
};
