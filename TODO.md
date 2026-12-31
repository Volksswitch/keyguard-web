# Deferred work — the list

The Keyguard Designer's one list of work that has been identified, is not being done now,
and would otherwise live only in a sentence somebody has to remember. Same rule as
Conversant's `TODO.md` (Ken, September 8 2026): **a deferral is not recorded until it is
written here**, and it is not reported as recorded until it is.

- **Never say "recorded", "on the list", "tracked", "noted" or "deferred" without naming
  where.** If it is not in a file, it has not been recorded.
- **Write the entry BEFORE reporting it.**
- **Deleting an entry is a decision**, so say which one and why: done, dropped, or
  superseded.

Things that already have a home stay there: a settled decision or a known limitation in
`CLAUDE.md`, a released change in `CHANGELOG.md`.

Each entry carries the date it was raised, where it came from, what is wanted, and **why
it is not being done now** — an item with no stated reason for waiting is the one that
quietly waits forever.

---

## Open

### When the app can't start: the documents and the videos
- **Raised:** 2026-12-30 - Ken asked what could keep someone from reaching Check my setup. The app
  now says why it can't start (unreleased at the time of writing); the material doesn't mention it.
- **What's wanted:** in the manual (2.4, 13.2 and troubleshooting), the Quick Reference Card
  ("Something is blocked" sends her only to Check my setup), the IT Request Letter, and the
  narration of video 6.3: if the app won't open, or shows "The Keyguard Designer can't start", send IT
  the letter with that message; the check's results aren't needed. Say too that volksswitch.org,
  where the letter and videos are, may be blocked on the same network, so get them at home.
- **Two more causes to cover (Ken, 2026-12-30: "Add both"),** which happen before the app arrives,
  so only the documents can help: a **certificate warning** from the browser (don't click past it;
  send IT a picture of it with the letter), and **no internet on the first visit** (connect and open
  the app once; after that it opens without internet).
- **Easy to copy (Ken, the same message):** the app's own messages have a Copy for IT button. For the
  causes only the documents can cover, give the problem and the request as short text ready to
  copy, in the manual and beside video 6.3. Say in the letter and the manual that Copy for IT, in Check my
  setup, fills the letter's results box.
- **Also:** where IT stops websites from using folders, Check my setup probably still says "The
  browser can open a project folder", because it looks for the feature without trying it. Read in
  the app, not tested. It belongs with "Explain a folder refusal" below.
- **Why not now:** Ken, the same day: "documents wait". Do them after the release that carries the
  fix, with "sync docs" and "sync videos".

### Show both picture tools to Beginners
- **Raised:** 2026-12-30. **DECIDED (Ken, 2026-12-30): "Show both picture tools for beginners."**
  Design on the picture and Case opening from a photo are hidden from Beginners today. This
  replaces his decision of 2026-12-28 to keep Design on the picture hidden.
- **Settle when it is built:** both tools write settings that Beginner hides. After Suggest a
  layout, a Beginner would see App Layout in mm and the cell size in mm at 0, and not the pixel
  numbers in use; the padding and merged cells are hidden too, and so are the unequal sides of
  the case opening and the photo's cut-outs (`my_case_additions`). Suggested rule: at any level,
  show a setting once it holds something other than its starting value.
- **Changes with it:** the changelog, the note in `CLAUDE.md` that says it is hidden, and the
  manual, card and videos 1.3, 2.6 and 2.7 wherever they name the skill levels.
- **Why not now:** Ken, the same message: "No updates to the app at this time."

### A new way to set a keyguard's properties: two approaches, planning only
- **Raised:** 2026-12-30 - Ken: an enhanced Customizer (more levels, more kinds of setting,
  settings that depend on each other), and one that replaces the pane, with a better idea of
  beginner to advanced that could follow the training course. `keyguard.json` must go on working.
- **Proposal:** `outputs/try-it/two-approaches.html` (not in git; sketches, nothing in the app).
  Ken asked to see more of the second (2026-12-30): `outputs/try-it/the-keyguard-itself.html`, with
  the photo step and edges to drag. Its source and builder are in `outputs/try-it/source/`.
- **Why not now:** Ken: "we're just planning here." It waits for his choice.

### Case opening from a photo: what it doesn't do yet
- **Raised:** 2026-12-29. Released the same day in release 150; how it works is in `CLAUDE.md`.
- **iPhone photos (HEIC):** they open (29 Dec 2026), but were tested with files made to be laid out
  like an iPhone's, not with one from a real iPhone.
- **Black cases and screen protectors:** when the edge can't be told from the tablet, the app says
  which sides to slide. Tried only on a darkened copy of a photo, not a real one.
- **Store pictures:** one tried (Amazon, 483 x 488 pixels), and its size never checked against the
  real case. One squeezed to be taller than wide is taken for a photo on its side: Fix the screen,
  Turn the photo, Straighten puts it right.
- **Only one case tried.** It needs more cases, and a case opening test printed and tried in a case.
- **Why not now:** it needs real cases, photos and prints. The manual (Section 5.6), the Quick
  Reference Card and how-to video 2.7 cover the tool since 29 Dec 2026.

### Design on the picture: what it doesn't do yet
- **Raised:** 2026-12-28. The tool itself went out in release 149 (Set the
  layout, Change cells, Suggest a layout; how it works is in `CLAUDE.md`). Its manual section,
  Quick Reference Card entry and how-to video (2.6) are published.
- **Where the suggestion differs from Ken's designs:** it opens the whole command bar where Ken
  opens only the buttons at its ends (TouchChat, LAMP), it never suggests covering a cell
  (Proloquo), and it tells a message bar from a command bar only by where it is and whether it
  holds an empty box (Speak for Yourself's two get each other's names).
- **Not drawn on the picture:** ridges, supports, bumps and rounded corners from Custom Shapes, text, and openings that
  are in the openings file (it says so when there are some); and the edge compensation for tight
  cases, which trims the ends of an open bar. They are in the 3D view as always.
- **Why not now:** it waits for Ken to use it.

### A copy of OpenSCAD's source
- **Raised:** 2026-12-29, while adding the license notices (done: Settings, About, and the files
  beside each library).
- **Wanted:** a copy of the source kept by Volksswitch. The notice points to OpenSCAD's own pages. The license keeps Volksswitch
  responsible for the source being available as long as the app includes OpenSCAD, so keeping a
  copy of the matching source is safer than relying on those pages.
- **Why not now:** it needs Ken's go-ahead and a download.

### Redo and reorganize the website's keyguard design pages
- **Raised:** 2026-12-12 - Ken: "I will be having you redo and reorganize the keyguard
  design pages of the website." Claude does the work (text and screenshots) once Ken hands
  the website over; until then the pages stay his.
- **What's wanted:**
  1. **Reorganize and rewrite the keyguard design pages** (the hub and its children under
     `.../customizable-3d-printable-keyguard-for-grid-based-free-form-and-hybrid-aac-apps-on-tablets/`,
     and the pages the app's Help menu links to) so they describe the web app as it is now.
     - **Break up the keyguard home page.** It is far too long; turn it into a tree of
       shorter pages, deeper than the one it already has.
     - **Organize the tree around the keyguard design curriculum** (Ken's vision), the
       same shape as the training course in `scripts/video/training.json`: its routes
       (What Do You Have?, Download and Print, Foundations, Tweak, Model the App, Model the
       Case, Start Fresh, Print and Fit, Keyguards for a Caseload) and their stops. Where a
       page and a lesson or video teach the same thing, link them to each other.
     - Moved addresses are a small worry (Ken, 12 Dec 2026): do it during a lull, since few
       people keep detailed page addresses. Still check the app's Help menu links
       (CLAUDE.md, "The Help menu links to six volksswitch.org pages"), the videos' and
       documents' links, and run the link check afterward.
     - **Two training lessons show the website itself** (Ken, 23 Dec 2026, confirming the
       reorganization "in the near future"): T1 walks the Ready-to-Print pages, and T3's
       first picture is the tweaking page. They are pictured from the live pages at every
       render, so once those pages move, "sync videos" stops on them until their scripts
       point at the new pages and say the new way there. Re-make them in the same piece of
       work, then "build the workshop document" so the workshop copy matches.
  2. **Home button and camera now covered by default** (keyguard designer version 109,
     12 Dec 2026): "expose home button" and "expose camera" start at "no". Update every
     page that describes these settings or their defaults. The ambient light sensors have
     their own setting and stay exposed.
  3. **Make the case for covering them**, in the pages' own words:
     - A keyguard fits one layout in one app. Swiping up from the home bar (already hard
       for many AAC users) or pressing the home button takes the user to a screen the
       keyguard doesn't fit, so neither has a use for the person the keyguard is for, and
       an accidental one does harm. Covering them prevents that.
     - The people who need to leave the app (caregivers, clinicians: charging, updates,
       settings, other apps) can take the keyguard off. Guided Access, the usual way to
       keep a user in one app, blocks the home swipe anyway.
     - Leaving room for the home-bar swipe made the ready-to-print designs and their
       styles much more complicated (a channel of openings, rounded corners and merged
       cells up from the bottom edge); those runways were removed on 12 Dec 2026.
     - Be honest about the costs, so a clinician isn't surprised: on an iPad with a home
       button, leaving Guided Access is a triple-press of that button, so it means taking
       the keyguard off; on an iPad with Face ID, a covered camera means unlocking with the
       passcode. Anyone who needs either can set the setting back to "yes".
- **Fold in when this starts:** "Website pages that disagree with the Advanced videos"
  and "Website changes from Phase 1 that wait on Ken", below.
- **Why not now:** waits for Ken to hand over the website and start the work.

### Variables in the "my … openings" settings
- **Raised:** 2026-12-08 - Ken, while specifying Styles. He wants to explore using
  variables in the `my_screen_openings`, `my_case_openings`, `my_case_additions` and
  `my_tablet_openings` settings on their own.
- **What's wanted:** not yet specified; an exploration first.
- **Why not now:** Ken asked for it to be explored separately from the Styles feature.
- **Explored 2026-12-09 (from the Conversant session):** the keyguard file already
  resolves the notes' variables, with + - * / and brackets, inside those four settings.
  What is missing is in the Custom Shapes panel (Custom Openings until release 142): it can work out only the eight names
  the dims echo gives it values for (sw, sh, gl, gr, gw, gt, gb, gh), so a row typed with
  any other name is kept but can't be edited or seen on the "by eye" tab.
- **DECIDED (Ken, 2026-12-09): the keyguard file reports every variable's value in the
  dims echo**, so the panel can work out any expression the keyguard file accepts, draw
  it and keep the name when saving. Needs a keyguard release; older keyguard files keep
  today's behavior. (Rejected: keeping expressions as unevaluated text, which can't be
  shown on the "by eye" tab.)
- **Also DECIDED (Ken, 2026-12-09, "use your leans"):** names may be typed in the
  "pixels or millimeters" boxes only; the "by eye" tab keeps writing names through Snap,
  and dragging off a line writes a plain number (Undo brings the name back). An "insert a
  name" list beside the boxes, grouped as the notes group them, each name described in
  words (screen names for screen openings, case names for case openings). The worked-out
  number shown faintly beside an expression. Each expression checked as it is typed, the
  box marked red with a plain reason, and Save refused until it is fixed, since an unknown
  name stops the keyguard rendering. A warning when a camera or home-button name (always
  mm) is used in a pixel design. Clinicians' own variables (`c1 = gw/nc`) left out at first.
- **`rh` DECIDED (Ken, 2026-12-09): "we don't have to provide a 'rail height' variable at
  all. sat can be provided but it should be described as screen area thickness."** `rh` is
  gone from openings_and_additions.txt; `sat` is resolvable in the settings and described
  only as "screen area thickness" (notes, Insert a name). No rail-height variable of any
  name; `kt` was not asked for.
- **BUILT 2026-12-09, unreleased:** keyguard file v108 (local commit eec16f7 in its own
  repo) reports every name in the dims echo and adds `sat`; the panel takes names and
  sums in the grid tab's boxes, with Insert a name, the worked-out number, red boxes that
  stop Save, and the millimeters-in-pixels warning (local commit in this repo). Release
  order: "bump keyguard web app" (139) first, since "bump keyguard designer" refuses while
  the app has unreleased work; then "bump keyguard designer" (v108). Release 139 with v107
  works as before, and names switch on when v108 arrives. Then "sync videos" and "sync
  docs": with v108 the grid tab's boxes have no spinner arrows and there is a new button.
  Delete this entry once both are released, keeping the deferral below.
- **Still deferred:** clinicians' own variables (`c1 = gw/nc`), which the settings can't
  define. Why not now: Ken left them out of the first version (2026-12-09).

### Styles: ready-to-print styles, and openings kept in openings_and_additions.txt
- **Raised:** 2026-12-08 - while designing Styles. The ready-to-print collection
  (`OTS Designs/ready_to_print_designs`, 292 presets named "tablet - case - app layout")
  could be the source of a published set of styles. But its case and app openings live in
  `openings_and_additions.txt` files under `Cases and App Specifics`, not in the
  "my … openings" settings, and a style copies only settings, so the openings would have to
  be converted into those settings first.
- **Also:** saving a style from a design whose openings are in the folder's
  `openings_and_additions.txt` silently leaves those openings out. A warning when saving
  was suggested.
- **Why not now:** Ken, 8 Dec 2026: "skip trying to produce styles from the ready to print
  designs for now".
- **Now wanted (Ken, 10 Dec 2026):** "I also want to have a keyguard-styles.json file
  included in the ready to print designs standard files." It underpins the planned free
  training course, whose middle routes keep one half of a ready-to-print design (tablet and
  app, or tablet and case) and model the other.
- **What a survey of the 292 presets found (10 Dec 2026, against keyguard v108):** they do
  not split cleanly into the two halves. 28 of 62 tablet-and-app groups and all 14
  tablet-and-case groups have settings that differ depending on the other half. Some look
  deliberate (SEYMAC designs leave the upper command bar covered; "max rails" designs are
  5 mm thick, not 4; tight-case compensation only where an app's buttons reach the edge;
  one AVAWO design uses slide-in tabs, the rest a shelf). Some look like drift (Fintie case
  opening 163 mm in most designs, 164 in the TouchChat and S4Y ones; keyguard height 150
  or 160). That survey read the collection in `OTS Designs`, where no preset uses the
  "my … openings" settings.
- **The converted collection (found 10 Dec 2026):** a session on 9 Dec (not in this
  computer's session list) built `Desktop\ready_to_print_designs (no openings files)` (now
  `ready-to-print\designs` in this project), with
  the openings moved into the "my" settings (142 presets with screen openings, 188 with case
  openings). Its progress.log entries record "584/584 runs match (both rotations)" without
  saying what was compared, STL renders compared for three sample patterns only, and 26
  presets fixed and re-verified. **No full old-versus-new STL comparison of all 292 is on
  record.** Surveyed again, the converted presets show openings that cross the halves: in 10
  of 14 cases the case openings differ by app (e.g. iPad 10 LWFL's case openings are a grid
  column carried off the screen, placed by the app's grid and bars), and in 29 of 62 app
  layouts the screen openings differ by case (e.g. iPad 7,8,9 SEYMAC designs alone have two
  openings splitting the upper message bar). AVAWO checked 10 Dec at Ken's request: all 16
  are iPad 10th generation, same 170 x 240 opening; only P2G 6x10 has slide-in tabs selected.
  **Full comparison run 10 Dec 2026** ("compare the ready-to-print collections", judged by
  0.05 mm thickness maps): in the saved rotation 279 of 292 match. 13 differ by hair-thin
  slivers (iPad mini Grid VocoChat, P2G 6x10, P2G 7x11 on all four cases; SEYMAC LWFL-VI):
  a "my" setting rounds each named measurement to 6 significant digits before the sum
  (the keyguard file substitutes names as text), moving openings ~0.0004 mm off edges they
  were meant to share; read from an openings file, the same rows match exactly. Possible
  fix in keyguard.scad: evaluate sums without rounding the names. Turned 180 degrees, the
  26 Rug-Ed designs also lose their mounting tab (127.5 mm³, 3.85 mm, hole left open): the
  9 Dec decision fixed the tab shape (cm2/cm4) to the saved rotation. Ken has the report
  (Desktop\Ready-to-print comparison 2026-12-10, with the STL pairs) to judge both. **Waiting on Ken:** which of the halves'
  differences above are deliberate.
- **Ken's rulings on the halves (10 Dec 2026):**
  - **SEYMAC (iPad 7,8,9):** put the upper-bar support (bar covered, split by openings) in
    EVERY SEYMAC design, not just the ones with extra plastic along the top edge, so the
    tablet-and-app styles stop disagreeing with SEYMAC.
  - **Thinner screen area and tight-case allowances** that only some layouts use: give those
    layouts their own "special" tablet-and-app styles, named for the layout.
  - **Keyguard size 210 x 160 rounded vs 200 x 150 square: NOT a deviation (Ken, 11 Dec
    2026).** They are Keyguard Frame settings (the size of a keyguard that sits in a
    frame), so they change no keyguard printed without one, and frames were dropped from
    the converted designs. Left out of the styles comparison; don't raise them again.
  - **Mounting-method settings (Ken, 11 Dec 2026, "JSON updates" comments):** "A case can
    support multiple mounting methods. The goal would be for the parameter values for each
    mounting method (the 'Info' sections) to be the same across all keyguards for that
    case/tablet combo." Applied 11 Dec to the converted collection (majority value per
    tablet and case, except ProCase iPad 10,11 slide-in tabs 40 wide/80 apart and iPad mini
    Fintie 25 wide/60 apart, as he set), with his one-off fixes: 225 changes in 78 designs;
    the previous file is in Desktop\Ready-to-print comparison 2026-12-10. **Ken asked not
    to forget (11 Dec):** before that, the iPad 10,11 tab settings split by app (LWFL,
    LWFL-VI, P2G 6x10, P2G 7x11, TD Snap 8x10, MP 30, MP 66 vs the rest) as if those designs
    came from another template; on the shelf cases (Andnary, AVAWO, SUPCASE) they changed
    nothing printed, on ProCase (slide-in tabs) they changed the tabs by 0.4 mm.
  - **P2G bars (Ken, 11 Dec 2026):** "update all the P2G designs to replace the cuts with
    simply exposing the bars." Applied 11 Dec to the 10 iPad 7,8,9 P2G designs that cut
    them (Fintie, LTROP, Rug-Ed, SP LTROP, SUPCASE); SEYMAC, iPad 10,11 and mini already
    exposed them. Rendered: the bar opening now stops at the right edge of the screen (the
    cut ran 3 mm past it), stops about 1 mm sooner at the top, has a straight edge toward
    the grid (was 70 degrees) and rounded corners. Previous file: Desktop\Ready-to-print
    comparison 2026-12-10\keyguard before P2G bars exposed 2026-12-11.json. Then "SEYMAC
    matches others" (Ken, same day): SEYMAC P2G top padding 1 -> 0, 7x11 left padding
    2 -> 1, slots' slope 90 -> 50, so its screen openings are now identical to Fintie,
    LTROP, Rug-Ed and SP LTROP (previous file: keyguard before SEYMAC P2G match
    2026-12-11.json, same folder). Then (Ken, same day) the five slots in the lower
    command bar lost their slopes in every P2G design: slope list emptied, so all four
    edges are straight (they were straight on top, 50 degrees bottom/left/right, SUPCASE
    60 at the bottom). Only the 12 iPad 7,8,9 P2G designs have the slots. Previous file:
    keyguard before P2G slot slopes cleared 2026-12-11.json, same folder.
  - **Openings measured from their center (Ken, 11 Dec 2026):** so Custom Openings stops
    offering to convert them, every opening it would convert was converted in bulk by its
    own rule (465 screen and 183 case openings in 256 designs; sums kept as sums). All 292
    designs rendered to the same shape before and after. Previous file: keyguard before
    openings centered 2026-12-11.json, same folder.
  - **Ridges Custom Openings can edit (Ken, 11 Dec 2026):** the 134 older ridges in the 13
    LWFL-VI designs (52 across, 82 up and down) were already 2 mm tall and thick; only their
    older shape name kept them out of the panel. Rewritten as its ridge at 0 and 90 degrees,
    placed from the same point; rendered the same shape in both rotations. Previous file:
    keyguard before ridges converted 2026-12-11.json, same folder. Bumps (14, SEYMAC
    LWFL-VI) and Proloquo's sloped openings stay as they are: not supported yet.
  - **One-off designs** are to be called out by name. A list of every design that a
    tablet-and-app style plus a tablet-and-case style would NOT reproduce, checked by
    rendering, was being made for him the same day.

### Print fins: what is left now that they are released (v110, 27 Dec 2026)
- **Raised:** 2026-12-27 - from building print fins (built-in supports for the sloped edge)
  into the keyguard designer. Sizes and reasons: the notes above `print_fins()` in `keyguard.scad`.
- **What's wanted:**
  1. **One real keyguard printed with a wide lip** (extend lip to edge of case):
     the test pieces' flat shelves were 10 mm wide, and a lip can be wider. **And one with raised
     tabs or shelves** (TD I-13): their fins have the tested sizes but have not been printed.
  2. **Openings files in the original (version 1) column order** get no fins under shelves made
     by cutting the bottom away from an addition. Raised tabs and sloped edges do.
- **Why not now:** 1 needs Ken's printer;
  2 matters only if such a design turns up.

### Raised tab magnets: 20 x 8 x 1.5 mm can't be found for sale
- **Raised:** 2026-12-28 - Ken could not find a 20 x 8 x 1.5 mm magnet on Amazon, and neither
  of the website's two links led to one. Both links were removed the same day.
- **What it affects:**
  - "magnet size" in `keyguard.scad`: it is the standard choice (the other is 40 x 10 x 2).
  - The ready-to-print "raised tabs with magnets" files for the iPad 7,8,9 SEYMAC and
    SUPCASE cases: 52 designs, made for that size.
  - The **Mounting with Raised Tabs** page (399): names the size, corrected from 20x18x1.5.
  - The **iPad 7,8,9 SEYMAC** page (9692): tells people to buy eight of them.
- **What's wanted:** a magnet people can buy. Either find a seller for this size and link it
  from both pages, or choose another size, add it to "magnet size", rebuild and republish
  the 52 designs for it, and change the size on both pages.
- **Why not now:** Ken, 2026-12-28: "add the issue with that magnet size to the to do list".
  It waits on Ken finding a seller or picking a size.

### Ruler: spacing between round openings
- **Raised:** 2026-11-28 - while designing the ruler (measure) button. The ruler measures
  between two parallel faces, between two parallel edges, and the radius of a curve. It
  cannot measure from the center of one circle to the center of another, or from a circle's
  center to an edge.
- **What's wanted:** center-to-center spacing between round openings (and probably
  center-to-edge), in millimeters and pixels, in the same pop-up and Console line.
- **Why not now:** Ken, 2026-11-28: "put on the to do list". The first version covers the
  three measurements he asked for; this waits until he has used it.

### Explain a folder refusal that Chrome gives without asking
- **Raised:** 2026-11-23 - while answering a clinician whose Open Project did nothing on
  release 127. If Chrome refuses folder access without asking her (its **File editing**
  setting blocked for the site, say), `requestPermission` answers `'denied'` at once and the
  app treats it as her own "Don't allow": it returns to the start screen, or drops the folder
  from Recent projects, and says nothing.
- **What's wanted:** when a refusal comes back too fast to be a person's answer, say that the
  browser refused without asking and where to look (**App info** > **File editing**), with
  "ask your IT department" last, if at all (Ken, 2026-11-23).
- **Why not now:** not seen in the field. The 20 Nov case was a browser that never answered,
  which release 128 handles. The 23 Nov clinician's answer may show whether this happens,
  and whether **Pick a different folder…** works on a real broken memory (the Known Issues
  entry, posted 2026-11-23, offers it first and deleting the site's data second).

### After release 116: pictures that still show versioned file names
- **Raised:** 2026-10-26 - the plain file names change (`keyguard.scad`, `keyguard.json`),
  unreleased at the time of writing.
- **What's wanted:** every how-to video, and the User Manual's figures, show the project
  line at the top of the Customizer, which read `keyguard_v92.scad` and now reads
  `keyguard.scad (version 92)`. **Videos: done 2026-10-26** — "sync videos" re-made all
  27 after release 116, none failed. **Manual: done 2026-10-27** — "update the manual's
  pictures" re-took all eight figures and put the five that changed into the .docx in
  place, keeping Ken's filled-in table of contents. What's left is the website and decks.
- **Website pages and images that show the old names** (searched 2026-10-26: all 227
  published pages' text, and every image on the 88 keyguard pages; Ken edits these
  himself). Web app pages, which describe the new behaviour wrongly:
  1. **Keyguard Designer Web App** (page 22444): the sentence saying the file name helps
     tell designer versions apart; the "Update now" sentence saying the presets file is
     renamed to match; screenshots `web-app-r11.png` (project line and Console read
     `keyguard_v79`) and `keyguard-designer-update-available.png` (the old update dialog
     wording). Its Settings → About description mentions only the app's release number.
  2. **Using Presets** (page 1736): "same name (including version number)" and "will
     automatically update the name of the JSON file"; images `json-and-scad-files.png`
     (`keyguard_v38` files) and `preset-management-buttons.png` (`keyguard_v82.scad`).
  3. **Tweaking the Ready-to-Print Keyguard Designs** (page 8594): the "-vXX will be
     added" and "number after the _v" sentences; image `latest-files-added.png`
     (`keyguard_v92` files).
  4. **Managing Multiple Keyguard Designs** (page 1716): image `keyguard-design-folder.png`
     (`keyguard_v62` files). Its text is still true.
  Older pages about desktop OpenSCAD, MakerWorld or Thingiverse, which show versioned
  names as history, Ken's call whether to touch: Upgrading from Version 67 to Version 68
  (18593, text and two images), Strange Slicer Artifacts (2308, two images of exported
  STLs), Designing on Maker World (20382), Using the Thingiverse Customizer (492), and
  MAKING Assistive Technology (15884, a deliberate before-and-after). Not checked: 45
  embedded videos on 19 keyguard pages, and anything visible only when logged in.
- **Also:** any workshop decks that show the old names.
- **Why not now:** the pictures should show what clinicians are given, so they are made
  from the released app, after Ken releases 116.

### Help menu: the Custom Shapes moves card is missing releases 118 and 119
- **Raised:** 2026-10-30, found during "sync docs", which brought the User Manual and the
  Quick Reference Card up to date on the same moves.
- **What's wanted:** the **?** → Custom Shapes moves card (built into the app, so it works
  offline) to say what the manual now says: Shift on a corner handle keeps a rectangle's
  proportions, Ctrl grows or shrinks it around its center (and on a ridge's end moves both
  ends), a circle's side handle stretches it into a hot dog, and Ctrl+Y (or Ctrl+Shift+Z)
  and the Redo button put back what Undo took back, on either tab. A What's new note with it.
- **Why not now:** Ken, 2026-10-30: "Not now". It is an app change, so it goes out with the
  next app release rather than on its own.

### Help menu: the manual and videos still show the old menu
- **Raised:** 2026-10-30. The app's ? menu now reads Web app guide, How-to pages, How-to
  videos, Documents, Known issues, Custom Openings moves (Ken, 2026-10-30; in the app,
  unreleased, for release 120). Done with it: changelog, CLAUDE.md, `SECURITY.md` (rebuilt
  `SECURITY.docx` for Ken to convert and upload).
- **What's left:** the User Manual's Help menu section and its Figure 7, then "sync docs";
  any video that shows the menu, then "sync videos". Both only after release 120 is out,
  since they picture the live app.

### Customizer setting descriptions, shown when pointing at a setting
- **Raised:** 2026-10-26, Phase 4 of the support assets proposal ("What's this? and the
  setting descriptions"); Ken asked when on 2026-10-27.
- **What it is:** a description for every Customizer setting, appearing when the clinician
  points at its name, with a More link to that setting's entry in the Design Settings
  Reference (also Phase 4). Today 41 of the 188 settings have a short gray note under the
  name, most of them warnings, and they stay; nothing appears on pointing. Each description
  is written once, in the keyguard designer file beside its setting, so OpenSCAD users get
  it too and the reference is built from the same words. The proposal pairs it with
  **What's this?**: choose it, click any button or setting, and see what it does with a
  link to the manual section and video.
- **Decided 2026-10-27 (Ken): all at once**, together with the Design Settings Reference,
  rather than Beginner settings first. Nothing reaches clinicians until all of it is ready:
  a keyguard designer version carrying every description, an app release that shows them,
  and the reference published, on the same day.
- **Drafted 2026-10-27:** all 188 descriptions, from the designer's code and the how-to
  pages, in `scripts/doc-generators/setting-descriptions.json`, and laid out for Ken in
  `Documents/Keyguard Designer Setting Descriptions - Draft for Review.docx` (built by
  `generate-setting-descriptions-review.py`), with 13 questions for him.
- **The plan once Ken has reviewed it:** read his edits back from the .docx (it is then
  the newer copy); write each description into `keyguard.scad` as the one comment line
  directly above its setting (all OpenSCAD's Customizer shows), with any warning after
  "Note:" on the same line, which the app shows as the gray note; the app shows the rest
  when pointing at the setting's name, with a More link to its reference entry; build the
  reference from the same words, with a picture per setting drawn by the app (the
  drafts suggest the two values for each).
- **Decisions waiting on Ken** (in the review document): where More opens (Claude leans
  toward a page on volksswitch.org, plus a PDF for printing); whether What's this? joins
  it; accepting that the retired address shows the descriptions as gray text.
- **What it touches:** the keyguard designer file, released by "bump keyguard designer";
  the app, in an app release (changelog, What's new, `SECURITY.md` if More opens a new
  page); the documents page and "sync docs" for the reference.
- **Why not now:** waiting on Ken's review of the draft.

### Faults found in the keyguard designer file (2026-10-27)
- **Raised:** 2026-10-27, while drafting the setting descriptions. 13 faults, each
  confirmed by drawing keyguards with OpenSCAD, not only by reading the code. Listed with
  what a clinician sees in the review document's "Found along the way" (and in
  `setting-descriptions.json`, `faults`).
- **The serious one: light-sensor openings in the wrong place** for the iPad Pro 13-inch
  (M4, M5), iPad Air 11-inch (M2 to M4) and iPad Air 13-inch (M2 to M4), since version 78
  (April 28 2026): a mistyped comment in the light-sensor table hides one entry. Also no
  sensor openings for the Tobii-Dynavox I-16 (its name is spelled differently in the
  lookup). Light-sensor openings are on by default, so every keyguard for those tablets
  since April is affected. **Fixed and released 2026-10-27 as keyguard designer
  version 93**, on its own at Ken's request; its notes tell clinicians to export those
  keyguards again.
- **The other twelve** (mounting holes missing in portrait, an empty laser-cutting file
  with Velcro or Suction Cups, no slide-in tabs with a frame, a portrait frame split on
  the wrong side (**fixed 28 Dec 2026**, released in keyguard designer version 111), sloped edge with a frame or without a case, raised text in the tablet
  region, an upside-down vertical mini clip, loose Braille dots on a recessed insert, add
  symmetric openings without a case, trim to rectangle at 0,0, App Layout in px with the
  lower command bar at 0, and the Console's move-screenshot advice): Ken's call whether
  they go into the same keyguard designer version as the descriptions.
- **Also found:** 11 how-to pages on volksswitch.org that describe a setting differently
  from the designer (Ken edits pages himself), and a correction to the User Manual's
  section 4.3 (step 1 says unit of measure for screen sets the unit for the bar heights;
  it doesn't), for "sync docs" once Ken agrees. Both lists are in the review document.
- **Where the fixes happen:** the keyguard designer folder (`../My SCAD files/keyguard
  designer/`), under its own rules, released by "bump keyguard designer".
- **Why not now:** each fix changes what clinicians print; Ken decides which and when.

### Website pages that disagree with the Advanced videos (7.1 to 7.13)
- **Raised:** 2026-11-11, while writing the Advanced how-to videos from the website's own
  pages. Ken's decision (11 Nov 2026): the videos teach what the keyguard designer does
  now, and the pages are corrected to match. Ken edits pages himself.
- **What's wanted** (all under `.../customizable-3d-printable-keyguard-for-grid-based-free-form-and-hybrid-aac-apps-on-tablets/`):
  1. **Changing the Slope of a Message/Command Bar Edge:** says a command bar's top edge
     can be sloped too. The designer slopes only an open message bar's edge beside a
     covered command bar (video 7.4). The old video "sloped message or command bar edge"
     says the same.
  2. **Handling Tight Fitting Cases** (and the hub's Tablet Case paragraph): says the
     plastic is added "from the edge of the screen inward". The designer measures it in
     from the keyguard's edge, and only the part past the existing gap reaches the screen
     (video 7.6).
  3. **Splitting your keyguard into two pieces:** says to turn show split line off before
     rendering; not needed since keyguard designer version 94 (video 3.7 corrected the
     same day).
  4. **Keyguard Frame:** tightness of fit "10 = 1 mm"; it is now the millimeters
     themselves, -1 to 1 (video 7.8). It also says posts always trim at the upper command bar.
  5. **A broken link:** `.../comparing-an-image-of-your-keyguard-to-a-screenshot-of-the-aac-app/`
     is not found, and is linked twice from the hub and once from the openings and
     additions page.
- **Already listed elsewhere:** the Console's move-screenshot advice naming a setting that
  doesn't exist, and the portrait frame split on the wrong side, are in "Faults found in the
  keyguard designer file" above.
- **Why not now:** the pages are Ken's to edit.

### Folders with two files of saved designs
- **Raised:** 2026-10-26 - the plain file names change. Before it, a folder holding
  `keyguard_v92.scad` beside a presets file with another name (say `keyguard.json`) opened
  with no designs, and saving one then started `keyguard_v92.json` with just that design.
  Such a folder now holds two files of designs.
- **What happens now:** the app leaves that folder's names alone, keeps using the file
  named after the keyguard file, as before, and says so in the Console on every open.
  Nothing is lost, but the other file's designs stay out of sight.
- **What could be done:** offer to bring the other file's designs in (Import already
  exists), or merge the two with a question when names clash.
- **Why not now:** which designs she wants is her call, and how often this happened in the
  field is unknown. Claude flagged it to Ken on 2026-10-26 as a bigger question than the
  rename; he has not decided it.

### Welcome screen and sample keyguard
- **Raised:** 2026-10-26 - Phase 2 of the support assets proposal
  (`Documents/Keyguard Designer Support Assets Proposal.docx`). Ken: "Put the welcome
  screen on the to do list for future consideration and continue with the rest of
  phase 2."
- **What it is:** the viewing area that today says only "Click Open Project… to begin"
  offers three ways in. **Try a sample keyguard** opens a finished design from the app's
  own address with no folder; a strip says changes aren't kept, **Keep it…** copies the
  sample into a folder the clinician picks (nothing already there is replaced, as in
  release 109), **Close sample** goes back. **Start a new keyguard** is the release 109
  empty-folder setup. **Read the getting-started guide** opens the User Manual, and
  becomes **Watch the introduction** once the Phase 3 videos exist (the proposal listed
  the video in Phase 2, but the videos come a phase later). A returning clinician whose
  last folder is remembered sees **Reopen <folder>** as the main choice, with the rest as
  a line of links. The sketch was shown in the session of 2026-10-26.
- **Open decisions for Ken:** which design is the sample (the grid app, iPad and case
  clinicians ask about most), and whether returning clinicians see the welcome screen at
  all (Claude leans yes, with Reopen first).
- **What it touches when it is built:**
  - `SECURITY.md` must change in the same release: a new download from the app's own
    address, and the app writing files the clinician didn't make. Ken re-uploads the PDF.
  - The Intro and Hands-on instruction-session demos were to switch to the web app
    "once the sample keyguard exists"; without it they use a prepared project folder.
  - The User Manual's "Starting a project" chapter gains a section on the sample.
- **Why not now:** Ken deferred it for future consideration on 2026-10-26.

### How-to videos: what's left after the first full set
- **Raised:** 2026-10-26 - Phase 3. Ken: "Go ahead and develop the remaining videos." All 27
  in `scripts/video/course.json` have scripts and are made by "sync videos".
- **Pictures only Ken can take**, to replace narration over app screens with the real thing.
  Each video works without them; a picture goes in `Documents/video-pictures/` and the
  script gets an `image:` step:
  1. 2.1 - the back of an iPad with its model number, and the Easy Measurement Tool spanning a
     case opening.
  2. 2.3 - a ruler on the tablet's screen, measuring a bar.
  3. 5.1 - a keyguard in a slicer, back down and face down.
  4. 5.2 - a two-layer test mask in the case, over the app.
- **Mounting videos** (the proposal's "one per mounting method") are Ken's existing
  recordings. They aren't in the course list yet: which ones, and where they live, is his call.
- **Publishing: done 2026-10-27.** All 27 are on volksswitch.org with their guides, at the
  addresses the User Manual links. From now on "sync videos" publishes whatever changed and
  checks every link. **Ken is reviewing the set (and the documents) before he next says
  "sync videos" or "sync docs"** (2026-10-27).
- **More videos to come (Ken, 2026-10-27):** which ones is his call. CLAUDE.md, "How-to
  videos", says how a new one joins the set without moving any published number.
- **Why not now:** the pictures and recordings are Ken's.

### Training course: what waits before it goes public
- **Raised:** 2026-12-10 - Ken: "create the missing videos in the curriculum. create a keyguard
  designer training webpage on the website. Don't make it public yet by pointing to it by any
  public page." The 14 lessons (T1 to T14) are made by "sync videos", and the course is at
  `volksswitch.org/index.php/keyguard-designer-training/`, linked from nowhere and marked
  noindex (see `scripts/video/CLAUDE.md`, "The training course").
- **The download is still the old collection.** Lessons T3 to T14 practice on the CONVERTED
  ready-to-print designs (openings in the "my" settings, no `Cases and App Specifics`), but
  the zip the website offers, and the tweaking page that explains it, are still the
  openings-file version. T3's first picture shows that page as it is. Before the course goes
  public, the zip (and that page's instructions) should be the converted collection, or the
  lessons changed to match the old one. Waits on the open questions in "Styles:
  ready-to-print styles" above.
- **The mounting recordings.** The curriculum has a stop for Ken's own mounting recordings,
  which are not in the video set (see "How-to videos: what's left"). Left out of the course
  until he says which and where.
- **The how-to videos announce the wrong next stop inside the course** (found 24 Dec 2026,
  building the workshop document). Each how-to video ends "Next: ..." naming the next video
  on the public videos page. On the training pages, 25 of the 49 places a video plays, the
  page then plays something else: Testing the Fit says "Next: When the App Looks Wrong", and
  Print and Fit goes on to lesson T12. A learner hears one thing and gets another. Lessons
  don't have the problem (their "{next}" is the next stop on the route). Ways out, Ken's call:
  drop the last sentence from the videos when they play in the course (a second, shorter
  copy of each), or have the training pages say "the video names what's next on the videos
  page; here, go on to ..." under each video, or end every video without a "Next".
- **Going public is Ken's:** link the course page where he wants it, and switch off the
  noindex each training page carries (All in One SEO); then tell this project, so the
  publisher stops setting it and the link check stops failing links to it.
- **Settled (Ken, 10 Dec 2026): the free course and the paid workshops don't compete.** An
  organization that wants a presenter for the whole group, with questions answered on the
  spot, books a workshop. That answers the curriculum's open question on how the two sit
  side by side.
- **Why not now:** each of these is Ken's decision.

### Training course: a way for a learner to ask a question
- **Raised:** 2026-12-10 - Ken, on the free course beside his paid workshops: the course
  "doesn't support the ability for the user to ask a question - at least not yet." Asked
  for this entry the same day.
- **Wanted:** a learner working through the course (volksswitch.org, the training pages)
  can ask a question and get an answer. The form it takes is open: nothing has been
  designed.
- **Related:** the email entry below would answer questions that arrive by email from the
  course's own videos.
- **Why not now:** Ken's words were "not yet"; it waits until he decides it is wanted and
  how. Workshops already cover groups that want questions answered on the spot.

### Answering emailed questions from the videos, and finding what the course doesn't cover
- **Raised:** 2026-12-10 - Ken: "review my email, analyze the nature of a request and where
  the person has a question that is best answered by watching a video or videos, ... draft a
  response email that directed the individual to that video or videos. You'd also identify
  questions that are asked for which there is no support in the curriculum and you would
  notify me to that effect."
- **Wanted:**
  1. Read the email people send Ken about keyguards and the Keyguard Designer, and sort each
     request by what it needs.
  2. Where a video, or a few, answers the question, draft a reply that points the person to
     them by their watch pages (and the training route, once the course is public).
     **Drafts only: Ken reads, changes and sends every reply himself.**
  3. Where nothing in the course answers it, tell Ken: the question, who asked, and the
     nearest thing the course has. Kept as a running list, so a gap asked about often can
     become a new video or lesson.
- **To decide with Ken before building:** which mailbox (the app's problem reports and
  Contact go to `ken@volksswitch.org`) and how it is reached; whether it runs when he asks
  or on a schedule; where the list of gaps lives; and what is left alone (anything personal,
  orders, workshop bookings). People's names and messages are private: none of it goes into
  this public repository.
- **Why not now:** Ken asked for it to be listed, not built, and the answers above shape it.
  Pointing people at the training pages also waits on the course going public (entry
  above).

### Phase 2 documents, pages and demos that wait on Ken
- **Raised:** 2026-10-26 - Phase 2 of the support assets proposal, drafted the same day.
- **Published 2026-10-27 at Ken's request** ("publish documents"), on the documents page
  `volksswitch.org/index.php/keyguard-designer-documents/`: Product Overview, User Manual,
  Quick Reference Card and the IT Request Letter, as PDFs Claude exported through Word.
  The page also lists the security overview, which "sync docs" now publishes too (30 Oct).
- **Linking the new pages from the website: Ken's call.** When they were made, nothing on
  the site linked the videos page or the documents page. Candidates: the keyguard hub page,
  the Keyguard Designer Web App page, the site menu and the home page below. The app's Help
  menu is decided: its own entry below.
- From now on **"sync docs"** keeps the documents and their page current (Ken, 2026-10-27).
- **Waiting on Ken's answer**, all set out in `Documents/Keyguard Designer Website and Demo
  Drafts - Phase 2.docx`:
  1. **The home page** (`/index.php/keyguard-designer/` proposed): its wording and address.
     The documents page is done.
  2. **The Keyguard Designer Web App page** overlaps the manual and is out of date in places
     (six Settings tabs where there are seven; says an update restarts the app; no Help
     menu; names Opera, which the app doesn't claim). Claude suggests trimming it to point
     at the manual.
  3. **Whether the app's "Web app guide" link should open the new home page** - an app
     change for the next release.
  4. **The Intro and Hands-on deck changes,** slide by slide. The decks are Ken's and were
     not edited; `Documents/manual-sample/` is a ready demo project folder.
  5. **Check one assumption in the manual's Conversant section:** that the lines in
     Conversant's Screen Openings.txt are pasted into the screen_openings list of
     openings_and_additions.txt. Read from Conversant's code, not tried end to end.
- **Why not now:** each needs Ken's review or decision; publishing needs his OK per page.

### Website changes from Phase 1 that wait on Ken
- **Raised:** 2026-10-26 - Phase 1 of the support assets proposal. The words for all of
  these are in `Documents/Keyguard Designer Website Drafts - Phase 1.docx`.
- **Done:** the Known Issues page is published (WordPress page 24563); "Comparing an
  Image of Your Keyguard to a Screenshot of the AAC App" (page 775) is in the WordPress
  trash at Ken's request.
- **Waiting on Ken's answer:**
  1. **Delete "Using the Thingiverse Customizer" (page 492) and "Designing on Maker
     World" (page 20382)?** Asked 2026-10-26 and not yet answered; the conversation moved
     to page 775 instead. Moving them to the trash is reversible for 30 days.
  2. **The Custom Openings page additions** (drafted) and **the notice for older pages**
     (drafted, four pages) — Ken reviews, then either pastes them or has Claude publish
     each with his OK.
- **Ken is doing himself:**
  3. **The three links to "Converting Graphic Images to SVG files"** on Putting
     Instructions in the O&A File, Older Version O&A File Instructions, and Project Core
     3D-Symbols "Remix". Broken since page 775 was trashed (its child page's address
     changed and WordPress does not forward it). Ken said 2026-10-26 he'd fix them.
  4. **The nine links to the deleted page 775**, on eight pages, listed in the drafts.
  5. **The link on Customizable Universal Cuff Capacitive Stylus** to the Thingiverse
     Customizer page, once that page is deleted.
  6. **A new home for the two finished keyboard keyguards** that "Keyguards for iPad
     Keyboards" downloads from Thingiverse, before those links go.
- **Why not now:** each is Ken's decision or Ken's own edit.
