// Training lesson T1 (Download and Print): finding a ready-to-print keyguard on the website.
// Shown on the website's own pages, captured fresh at every render (render-video.mjs, `web`
// steps), so a page Ken changes shows up in "sync videos" like a changed app screen. The
// example is the TouchChat WordPower 42 design for an iPad 9th generation in a Fintie case,
// the same design the Tweak lessons open in the keyguard designer.
const SITE = 'https://volksswitch.org/index.php/volks-devices/customizable-3d-printable-keyguard-for-grid-based-free-form-and-hybrid-aac-apps-on-tablets/ready-to-print-keyguard-designs/';
const IPAD9 = `${SITE}ipad-7-8-9-ready-to-print-designs/`;
const FINTIE = `${IPAD9}fintie-case-keyguard-designs/`;

export default {
  id: 't1-find-ready-to-print',
  app: false,
  trouble: [
    "If your tablet isn't listed, there is no ready-to-print design for it yet: go to Foundations.",
    "If your case isn't listed, look for one that's a copy of it. The iPad 7, 8, 9 page names some.",
    "A keyguard with raised tabs should be printed with supports.",
  ],
  steps: [
    { web: SITE, highlight: 'h1, .entry-title',
      say: "Many people only need a keyguard someone has already designed. The Ready-to-Print Keyguard " +
           "Designs page has keyguards for the most popular AAC apps, on the most popular iPads, ready to " +
           "download and print." },
    { web: SITE, scroll: 'a:has-text("iPad 7, 8, 9 Ready-to-Print Designs")',
      highlight: 'a:has-text("iPad 7, 8, 9 Ready-to-Print Designs")',
      page: "On the Ready-to-Print Keyguard Designs page, click your tablet.",
      say: "Start with your tablet. There's a page for the iPad 7, 8 and 9; the iPad 10 and 11; and the " +
           "iPad mini 6 and 7. Our example is an iPad 9th generation." },
    { web: IPAD9, scroll: 'text=Designs are Organized by Case',
      highlight: ':text("Designs are Organized by Case")',
      page: "The designs are organized by case. Find yours, and click the link below it.",
      say: "The designs are organized by case, because the case decides the keyguard's outline and how " +
           "it's held on. Each case has its own page." },
    { web: IPAD9, scroll: 'text=Fintie Case:', highlight: `a[href="${FINTIE}"]`,
      say: "Find your case, check it against the picture, and click the link below it. Some cases are " +
           "copies of another, and the page names them." },
    { web: FINTIE, scroll: 'text=To choose and download your keyguard design',
      highlight: 'ol:has-text("Find your app in the first column")',
      say: "The case's page lists every design for it, one row for each app and page layout." },
    { web: FINTIE, scroll: 'td:text-is("TouchChat")', highlight: 'td:text-is("WP42")',
      page: "Find your app in the first column, and its page layout in the second.",
      say: "Find your app in the first column, and its page layout in the second. Here, TouchChat, with " +
           "the WordPower 42 layout." },
    { web: FINTIE, scroll: 'td:text-is("TouchChat")', highlight: 'a[href$="iPad-789-Fintie-TC-WordPower-42-slide-in-tabs.png"]',
      say: "Stay in that row. The last columns are the ways to hold the keyguard on this case. Click " +
           "image to see what it will look like." },
    { web: FINTIE, scroll: 'td:text-is("TouchChat")', highlight: 'a[href$="iPad-789-Fintie-TC-WordPower-42-slide-in-tabs.stl"]',
      page: "In the same row, under the mounting method you want, click image to see it, and STL to download it.",
      say: "Click S T L to download the design. That's the file a 3D printer's software opens." },
    { web: FINTIE, scroll: 'text=Mounting Your Keyguard', highlight: 'ul:has(a:text-is("micro-suction tape"))',
      page: "At the bottom of the page, each mounting method has a page about putting the keyguard on.",
      say: "At the bottom of the page, each mounting method links to a page about putting the keyguard on " +
           "the case." },
    { web: SITE, scroll: 'text=AdaptedCreations', highlight: 'p:has-text("AdaptedCreations")',
      page: "No 3D printer? The Ready-to-Print page names a service that prints them.",
      say: "No 3D printer? The Ready-to-Print page names a service that will print it for you." },
    { web: SITE, highlight: 'h1, .entry-title',
      say: "If there's no design for your tablet, case and app, or it doesn't meet the person's needs, " +
           "go on to Foundations. Otherwise, print it: Printing on Its Face, in Print and Fit." },
  ],
};
