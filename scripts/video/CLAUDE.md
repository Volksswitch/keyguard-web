# How-to videos: the rules for working here

Moved out of the project's root CLAUDE.md on 30 Oct 2026 (Ken's /doctor cleanup), so it
loads only when working on the videos. The root file keeps the one-line rule: videos are
made from scripts, never edited by hand.

## Made, never edited (Ken, 26 Oct 2026)

Ken: *"the videos should be generated so they can be modified automatically just like the
Conversant videos."* Every video is a script in `scripts/video/scripts/`, rendered by
`render-video.mjs` from the running app, and kept current by **"sync videos"**. Never fix a
video by editing its file: change the script (or the app) and re-make it. The course order
and titles live in `scripts/video/course.json`; a video's number doesn't change once it's
published unless Ken decides otherwise, because its watch page's address comes from it (see
"Renumbering" below). Outputs go in `Videos/`, which is git-ignored. The figures and the videos open
the app the same way, through `scripts/lib/sample-project.mjs`.

**File boxes are drawn, not described (Ken, 30 Oct 2026):** the computer's folder, Save As
and Open boxes, and the browser's "edit files?" question, can't be captured, so a step shows
a generic stand-in with `dialog:` (`scripts/video/file-dialog.mjs`) and rings its buttons.
The openings and additions file is shown the same way, in a stand-in text editor (`dialog:`
kind `text`), and a video saves a change to it with `writeProjectFile` (helpers.mjs), as a
clinician saving from Notepad would; the app sees it and redraws (video 7.11).

**The Advanced videos (7.x, added 11 Nov 2026) use their own sample folders:**
`Documents/video-samples/advanced/` is the manual sample with the current keyguard designer
file (the others keep version 92, and these videos teach behavior from 94 on), and
`video-samples/inset/` is the WordPower screenshot shrunk inside a white border, a stand-in
so no client's design is shown. `video-samples/case/` is the manual sample with keyguard file
112 (videos 2.7 and 5.2: the case opening test needs it), and 2.7's photo of a tablet in its
case, `Documents/video-pictures/tablet-in-case.jpg`, is a drawing to scale made by
`scripts/doc-generators/draw-case-photo.py`, so nobody's own photo is published. Where Ken's website and the keyguard designer disagree,
the videos teach what the designer does (Ken, 11 Nov 2026; the pages are in TODO.md).

**The unit of measure for the screen is not a normal step:** it matters only for openings
typed as numbers (Custom Shapes, the openings and additions file), so videos mention it
only there; video 2.5 explains which numbers count when pixels and millimeters are both filled in.

## What "sync videos" does

`node scripts/video/sync-videos.mjs --publish` (Ken, 27 Oct 2026: "keep things simple").
Re-makes each video from its script and reports which changed since it was published (words,
voice, or a clearly changed picture) and which couldn't be made, with the control each was
looking for; speech is cached, so only changed wording costs anything. Then uploads exactly
those changed or new videos and their guides to volksswitch.org
(`scripts/wordpress/publish-videos.py`), gives a new video its watch page and its row on the
videos page, updates the Next button on the video before it, and records each as published.
It also re-makes the guide book (`scripts/video/guide_book.py`, Ken 30 Oct 2026): every guide
in one PDF in viewing order, after a contents page, every page numbered, for a printout by
the computer; linked on the videos page and uploaded again whenever a video or the list
changes. A video that couldn't be made keeps its published copy. Then checks every link on
the pages and in the published PDFs as a visitor (`check-links.py`), and names any video the
User Manual doesn't link yet, for "sync docs". **Old copies of replaced files are deleted
(Ken, 20 Nov 2026: "delete all old videos after an update")** — every video, guide, guide
book and course map a run replaces is recorded in `videos.json`'s `oldCopies` as it is
replaced and deleted at the end of a successful publish, once the videos' pages AND the
training pages point at the new files (the training pages play the same videos, so nothing
is deleted if either half fails; 28 Dec 2026). Each is checked first (its address matches the record; the site
isn't using it);
one that fails stays on the list and is tried next run, so report any "NOT DELETED" line to
Ken. Report what was deleted. (Until that date they were only listed, for Ken to delete by
hand.) "sync docs" does the same for replaced documents, through the same check
(`delete_old_copies` in `scripts/wordpress/wp.py`). `--only 1.` limits it
to a group; without `--publish` it only re-makes and reports.

## The training course (Ken, 10 Dec 2026)

The free Keyguard Designer training course, from the curriculum Ken reviewed ("Keyguard
training course", worked out in another session). `scripts/video/training.json` is its whole
shape: routes (What Do You Have?, Download and Print, Foundations, Tweak, Model the App, Model
the Case, Start Fresh, Print and Fit, Keyguards for a Caseload), each a list of stops in
viewing order. A stop is an existing how-to video (by id; it keeps its own number and watch
page), a **training lesson** of its own (T1 to T14, a script here like any video, with its
title and "what you will learn" line in training.json, NOT in course.json), or a signpost.

- **Lessons are made by "sync videos" like every video**, compared the same way, and
  published by `scripts/wordpress/publish-training.py`: the lessons into the media folder
  Web App > Training, and the course page `/index.php/keyguard-designer-training/` with one
  page per route beneath it, where each stop plays in order. They are never on the videos
  page, in the guide book or in the User Manual. A lesson's "{next}" is the next stop on its
  route. Its guide says "training lesson".
- **The training pages are rebuilt on EVERY publish**, after the videos', because they play
  the how-to videos from their uploaded addresses, which change whenever a video goes up again.
- **⚠ NOT PUBLIC YET (Ken: "Don't make it public yet by pointing to it by any public page").**
  The pages are published, so anyone with the address can open them, but nothing links to
  them, and each is marked noindex in All in One SEO (made as a draft, marked, checked, then
  published), which also keeps it out of the sitemap search engines read. `check-links.py`
  crawls them and FAILS any link to them from a public page or PDF. Going public is Ken's
  call: link the course page, and switch off the noindex.
- **The practice folder** is `Documents/training-samples/ready-to-print/`: the iPad 7, 8, 9
  Fintie and LTROP designs (52) from the CONVERTED ready-to-print collection (openings in the
  "my" settings, keyguard v108), its starter openings file, and four screenshots (TouchChat
  WordPower 42, 60 and 42 with the large message window, TD Snap 5x5). Lessons open it as a
  folder named `ready_to_print_designs` (the `name` in a script's `project`; T3 exports the
  settings every later lesson starts from).
- **The workshop document** ("build the workshop document", `workshop_doc.py`, Ken 23 Dec
  2026) is the course as workshops: every route's stops in order, grouped into sessions, and
  the WHOLE curriculum in full (Ken, 24 Dec 2026): every lesson and every how-to video with
  all its pictures and narration, once each, then linked; each how-to video a lesson points
  to marked. A how-to video the course never reaches (not a stop, not "deeper", not "stuck")
  stops the builder, so a new video must be given a place in training.json. The sessions (what each is for, what to bring, how to run it) are in the
  `*plan.json` files in `Volksswitch LLC\Instruction Sessions\Web App Training Workshops\`
  and its folders (one folder per workshop, with all its own files), one document per plan,
  beside it, kept OUT of this public repository because they are
  Ken's workshop material: `workshop-plan.json` (five sessions) and
  `Closing the Gap 2027\one-day-workshop-plan.json` (one seven-hour day, with timed parts and
  breaks). A route
  added to training.json must be given a session in EVERY plan, or the builder stops.
  A narration line that speaks of a video WITHOUT its title must be in the builder's
  `DESCRIBED` table; when you write such a line in a lesson, add it there (the builder stops
  if a listed phrase is no longer said).
- **Pictures of the website**: a step with `web: <address>` (and `scroll: <selector>`) shows
  that page instead of the app, in a second browser tab; a ring or a file box works there
  too. A script with `app: false` never opens the app (T1). The site changes under the
  lessons, so a selector that no longer matches stops the render like a moved button.

## The User Manual's video links (Ken, 27 Oct 2026)

The same layout as Conversant's manuals: a "Video:" line at the end of each section a video
covers, and the whole list in the Introduction. `scripts/video/add-manual-links.py` holds
which section gets which video ("sync docs" runs it); never edit those links by hand. Each
links its video's watch page at `volksswitch.org/index.php/keyguard-designer-videos/video-<n>-<n>/`,
which `publish-videos.py` makes at exactly that address and refuses to make anywhere else.

## On volksswitch.org (27 Oct 2026, Ken: "follow the template of the AI-driven AAC project")

The videos page `/index.php/keyguard-designer-videos/` (a watch page for each video beneath
it) and the documents page `/index.php/keyguard-designer-documents/` are public. "sync
videos" re-makes and publishes the videos, "sync docs" updates and publishes the documents,
and each ends by checking every link. The scripts those phrases run (`scripts/wordpress/`,
`add-manual-links.py`, `update-manual-figures.py`, `update-toc.ps1`) can be run alone only to
repair a half-finished sync. Their media is in Customizable, 3D Printable Keyguard > Web App >
Videos and Documents. **Nothing on the site linked to either page when they were made** — the
site's menus don't add new pages by themselves; Ken links them where he wants them (the app's
Help menu is in TODO.md). The scripts use Conversant's WordPress credentials file, not a copy.

## Adding a video (Ken, 27 Oct 2026: more will be added)

Write its script in `scripts/video/scripts/`; add it to `course.json` at the END of its
group, with the next number in that group (published numbers stay put, because the manual
and any email link their addresses); give it a section in `add-manual-links.py`'s list. Then
"sync videos" makes and publishes it — its watch page, its row on the videos page, and the
Next button on the video before it — and "sync docs" puts its link in the manual. A new
group goes after the existing ones.

## Renumbering is Ken's call, and has been done once

30 Oct 2026, Ken: "Renumber as 1.5". Saving Designs as Presets moved from 4.1 to 1.5, right
after Your First Grid Keyguard, and five others moved with it (1.5→1.6, 1.6→1.7, 4.2→4.1,
4.3→4.2, 4.4→4.3). The reason it isn't routine: a link anyone saved to an old number then
opens a different video. To do it: change the numbers in `course.json`, rename each script
and its `id` to match (and its keys in `published.json` and `wordpress/videos.json`), point
the manual's existing video links at the new addresses, then "sync videos":
`publish-videos.py` moves each renumbered video's watch page to its new address before
updating it.
