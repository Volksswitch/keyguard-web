// Training lesson T2 (Foundations, last stop): how much of a ready-to-print design can you
// keep? The question that sends a learner onto Tweak, Model the App, Model the Case or Start
// Fresh. Ken, 10 Dec 2026: the halves are the Styles halves, tablet and app and tablet and
// case. Same tablet and app means a tweak, definitely; everything else is a harder call; the
// biggest reasons to start fresh are a new tablet or a very different case. Shown on the
// practice folder (see t3-open-ready-to-print.mjs), at the Advanced level so the Styles
// window, which names the two halves, can be shown.
import { all, click, view, closeSections, preset, around, onKeyguard, sleep } from '../helpers.mjs';
import { RTP } from './t3-open-ready-to-print.mjs';

const head = (name) => `.section[data-section="${name}"] .section-header`;
const APP = ['App Layout in px', 'App Layout in mm', 'Bar Info', 'Grid Info', 'Grid Special Settings'].map(head);
// The app shows only the chosen method's section, and this design has slide-in tabs.
const MOUNT = ['Mounting Method', 'Slide-in Tabs Info'].map(head);

export default {
  id: 't2-how-much-to-keep',
  project: { ...RTP, skill: 'advanced' },
  trouble: [
    "A case that is a copy of one in the collection counts as the same case. The website names some copies.",
    "Not sure? Start from the nearest design anyway. Checking it against a screenshot shows quickly how much fits.",
  ],
  steps: [
    { before: all(closeSections(), view('fit'), click('#preset-dropdown-btn')), highlight: '#preset-list',
      say: "No ready-to-print keyguard fits, so you'll design one. But you rarely start from nothing. Each " +
           "ready-to-print design is named for its tablet, its case, and its app and page layout." },
    { before: click('#preset-dropdown-btn'), ringBox: around(...APP),
      page: "Every design has two halves that share a tablet: the tablet and app, and the tablet and case.",
      say: "Every design has two halves that share a tablet. The tablet and app: the screen, the app's bars, " +
           "and the size and spacing of its buttons. These settings describe it." },
    { highlight: head('Tablet Case'),
      say: "And the tablet and case: the case opening, in Tablet Case," },
    { ringBox: around(...MOUNT),
      say: "and how the keyguard is held on, in Mounting Method and the section under it." },
    { before: async (page) => { await page.click('#styles-btn'); await sleep(600); }, highlight: '#styles-panel',
      say: "They're the same two halves the Styles window saves, at the Advanced skill level. The question is " +
           "which halves of the nearest design you can keep." },
    { before: all(click('#styles-close'), view('fit')), ringBox: onKeyguard(),
      page: "Same tablet, app and case: tweak the design. A different page layout of the same app is still a tweak.",
      say: "Same tablet, same app, same case? Keep both halves, and tweak the design: cover cells, add ridges, " +
           "change how it's mounted. A different page layout of the same app is still a tweak." },
    { before: preset('iPad 7,8,9 - Fintie - TD Snap 5 x 5'), highlight: '#preset-input',
      page: "Same tablet and case, another app: keep the case half, and model the app.",
      say: "Same tablet and case, but an app or layout the collection doesn't have? Keep the case half, and " +
           "describe only the app. That's Model the App." },
    { before: preset('iPad 7,8,9 - LTROP - TC WordPower 42'), highlight: '#preset-input',
      page: "Same tablet and app, another case: keep the app half, and model the case.",
      say: "Same tablet and app, but a different case? Keep the app half, which is the harder part to " +
           "measure, and describe only the case. That's Model the Case." },
    { highlight: '#preset-dropdown-btn',
      page: "A tablet the collection doesn't cover, or a very different case: start fresh.",
      say: "A tablet the collection doesn't cover means neither half carries over, because both start with " +
           "the tablet. Start fresh. A very different case can be reason enough, too." },
    { say: "Some calls are judgment. A case that's a copy of one in the collection counts as the same case. " +
           "When you can't tell, start from the nearest design, and check it against a screenshot. Then " +
           "pick your route: Tweak, Model the App, Model the Case, or Start Fresh." },
  ],
};
