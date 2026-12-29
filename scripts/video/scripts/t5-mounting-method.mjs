// Training lesson T5 (Tweak): a different mounting method. The website offers each Fintie
// design with slide-in tabs ("ST") or micro-suction tape ("NM", no mount); the design in the
// collection is saved with slide-in tabs, and "- none -" is the micro-suction tape version.
// Frames were dropped from the converted collection on purpose (Ken, 10 Dec 2026), so this
// lesson doesn't offer one.
import { all, click, view, openSection, setParam, row, onKeyguard, closeSections } from '../helpers.mjs';
import { RTP } from './t3-open-ready-to-print.mjs';

export default {
  id: 't5-mounting-method',
  project: RTP,
  answers: ['Fintie WordPower 42, suction tape'],
  trouble: [
    "Slide-in tabs don't suit a case with a rigid screen protector: they can pull its seal away.",
    "If you choose a method that needs measurements of the case, such as clip-on straps or posts, watch its video first.",
  ],
  steps: [
    { before: all(closeSections(), view('fit')), ringBox: onKeyguard(),
      say: "A ready-to-print design comes with one way of holding the keyguard on the case. This one uses " +
           "slide-in tabs, which slide under the edge of the case opening." },
    { before: openSection('Mounting Method'), highlight: row('mounting_method'),
      page: "In Mounting Method, choose another way to hold the keyguard on.",
      say: "For a different way, open Mounting Method. The website offers this design with micro-suction " +
           "tape, too." },
    { before: openSection('Slide-in Tabs Info'), highlight: '.section[data-section="Slide-in Tabs Info"] .section-header',
      page: "The method you choose has its own Info section, just below.",
      say: "The method you choose has its own section of settings, just below it. For this design, that's " +
           "Slide-in Tabs Info." },
    { before: all(openSection('Mounting Method'), setParam('mounting_method', '- none -'), view('fit')), ringBox: onKeyguard(),
      page: "None adds nothing to hold it: it's stuck in place with micro-suction tape. The tab settings are kept.",
      say: "Choose none. Nothing is added to hold it, because micro-suction tape does that. The tabs are gone, " +
           "and so is their section. The design keeps those settings, so switching back is one change." },
    { before: all(closeSections(), click('#add-preset-btn')), highlight: '#preset-input',
      page: "Click the plus and save it under a new name.",
      say: "Click the plus, and save it under its own name. Clip-on straps, posts and frames each have a " +
           "video of their own, because they need measurements of the case. {next}" },
  ],
};
