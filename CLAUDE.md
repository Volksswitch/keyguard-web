# Keyguard Designer (keyguard.volksswitch.org) — Claude Code Context

## ⚠ FIRST: this is the live app. There is a decoy next door.

Two project folders exist and they look nearly identical:

| Folder | Repo | What it is |
|---|---|---|
| **`keyguard-web`** (this one) | `Volksswitch/keyguard-web` | **THE LIVE APP.** Serves `keyguard.volksswitch.org`. Release 151 public, 152 local. |
| `keyguard-designer-web` (sibling) | `Volksswitch/keyguard-designer-web` | **RETIRED.** The old address `volksswitch.github.io/keyguard-designer-web/`, frozen at release 21. Gets no app updates and no keyguard updates, ever. |

**Release numbers tell them apart instantly: ≥100 is here, ≤21 is the old one.**

Editing the old folder feels completely normal and changes nothing any clinician
runs. This has already happened once (1 Sep 2026 — a session opened in the old
folder, and its dev-server launch config started the *old* app on port 8123 while
appearing to serve this one). **Check `APP_RELEASE` in `app.html` before believing
you are in the right place.**

Things that still live ONLY in the old folder, and are still authoritative there:
the Playwright test harness under `tests/` and `KEYGUARD-MIGRATION-PLAN.docx`. Read
them there; do not copy them here without deciding they should move. (`SECURITY.md`
moved HERE on 1 Sep 2026, and `RELEASING.md` on 30 Oct 2026 — both describe this app,
and the frozen folder is the wrong home for documents that must change with it. The
old folder keeps its own `RELEASING.md` for its own phrase only.)

---

## What this project is

A browser-based clinician tool that wraps `keyguard.scad` so AAC clinicians on
locked-down workstations (no OpenSCAD install allowed) can design keyguards. Runs
entirely in Chrome or Edge via openscad-wasm + Three.js — no install, no command
line. Public domain (CC0), by Volksswitch.

**Companion .scad project:** `../My SCAD files/keyguard designer/` — a peer, not a
dependency. It owns `keyguard.scad`; this app consumes it. Derive the path from
`$env:OneDrive`, or override with `KEYGUARD_DESIGNER_ROOT`.

The app is **one file** — `app.html`, with an inline ES module. No build step, no
bundler. Do not add dependencies that need one; the app must stay servable by a
plain `python -m http.server`.

---

## ⚠ The two update paths, and the rule that binds them

Both updates are automatic *for the clinician*. Neither reaches her without a push.

**1. The app updates itself.** `latest_app_version.json`, served from this app's own
address, names the latest DEPLOYED release. A stale app force-refreshes through the
service worker at app load and project load — no Ctrl-Shift-R.

**2. The keyguard file updates itself.** `latest_scad_version.json` and the designer
file itself (`keyguard_v<N>.scad`) also sit here, beside `app.html`, and are fetched
by RELATIVE address. On project open the app compares the clinician's file against
that list and offers the update; on acceptance it downloads from this same address.

**Why it works this way (do not "simplify" it back):** until release 102 the
designer check asked `raw.githubusercontent.com`. School networks block that
hostname by name. A clinician could open the app — the entire point of moving to
this domain — and never once be offered a newer keyguard file, silently, because the
check no-ops on failure by design. Measured in the field 1 Sep 2026: an SLP inside a
school network, holding v73, offered nothing while v87 was current, which also
locked her out of placing openings by eye in pixels (that needs a recent .scad).
Serving from this address means the file arrives by the route the network already
allowed for the app itself. The app now contacts **exactly one address**.

**THE BINDING RULE: a keyguard version that is only on GitHub has reached nobody.**
Clinicians fetch the designer file from THIS address, so it is the push of this
repository — not the `.scad` one — that puts a new keyguard in their hands. (v90 went
out half-done on 24 Sep 2026 for exactly this reason: pushed to GitHub, never published
here, and Ken was still offered v89.)

**A keyguard delivery is NOT an app release (Ken, 24 Sep 2026).** `keyguard_v<N>.scad`
and `latest_scad_version.json` sit outside `sw.js`'s `SHELL` precache, so a running app
fetches them from the network on every check and offers the new version on its own.
`APP_RELEASE`, `CACHE_NAME`, this changelog and `latest_app_version.json` are untouched
by a keyguard publish. (Until that date both were done as one act, on the belief that an
app refresh was required to deliver the file. It is not.)

**There are exactly two release commands, and they must not be blurred together
(Ken, 1 Sep 2026; separated 24 Sep 2026):**

- **"bump keyguard designer"** — publishes the dev `keyguard.scad` and delivers it here.
  One command, two pushes, **no app release.** Use this whenever the keyguard changes.
- **"bump keyguard web app"** — a considered release of the app's own work. Use this
  when the APP changed.

`release-designer.mjs` enforces the separation, because pushing this repo deploys
whatever is committed on its `main`: it **refuses to run** when the app has unreleased
clinician-facing work, or unpushed commits touching anything but notes and tools
(`CLAUDE.md`, `TODO.md`, `HANDBOOK.md`, `README.md`, `RELEASING.md`, `.gitignore`, `scripts/`, `.claude/`, `Documents/`) and the `APP_RELEASE` pre-bump, and names what it
found. That work deserves its own release, not a free ride on a keyguard delivery.
Release it first, then publish the keyguard. **Notes-and-tools commits are held back
like the pre-bump (Ken, 27 Oct 2026):** the push carries the designer files alone and
they stay on this computer, so day-to-day notes never block an urgent keyguard fix.

**⚠ `keyguard_v<N>.scad` and `latest_scad_version.json` must stay OUT of `sw.js`'s
`SHELL` precache list.** A precached designer file could never be replaced — the one
failure that would be worse than what this replaced.

**File names: plain in her folder, versioned on the server (release 116, Ken, 26 Oct
2026).** A clinician's folder always holds `keyguard.scad` and `keyguard.json`. The app
renames older `keyguard_v<N>.*` files the first time it opens a folder (and leaves a
folder with two presets files alone), and an update writes the new version over
`keyguard.scad` in place. **The copy served beside `app.html` keeps its version in its
name ON PURPOSE — do not "tidy" it to match.** GitHub Pages lets every file be reused for
10 minutes and ignores `?t=` cache-busters (measured 26 Oct 2026), so only a new address
is sure to be fresh right after a release; a fixed name would make updates fail (safely,
but visibly) for the first minutes after every keyguard release. The version list's
`scad_filename` is now read only by releases before 116. The retired app reads the
keyguard repo's own list and is unaffected; it accepts any keyguard file name.

---

## Release model — single `main`, PC = dev, GitHub = release

One branch: `main`. **The PC is development** — day-to-day work is committed to
local `main` but **NOT pushed** (local commits back up across machines via
OneDrive). **GitHub is release** — Pages serves `main`, so **pushing `main` =
releasing to clinicians.** Between releases nothing is pushed, not even docs.

Releasing is a deliberate, infrequent act, never an automatic consequence of a
push. The full ritual is [`RELEASING.md`](RELEASING.md) — follow it exactly.

**Version numbering — the dev copy leads public by one.**
- `APP_RELEASE` (in `app.html`) is pre-incremented at the END of each release, so a
  dev build always reads one ahead of what is deployed. Currently **152** local,
  **151** public.
- `CACHE_NAME` (in `sw.js`) is NOT pre-bumped. It moves only during the release
  ritual, to match. Currently `keyguard-v151`.
- `latest_app_version.json` is NOT pre-bumped either — RELEASE-TIME ONLY, same
  reason. Currently 151.

**Numbering starts at 100 here.** Releases 3–21 belong to the old address.

---

## Changelog-as-you-go (mandatory)

`CHANGELOG.md` is kept **in lockstep with `app.html`**. The moment you change the
app in a way a clinician can see or do differently, add or edit the matching
plain-English entry under `## Unreleased (next release)` **in the same edit**, before
that change is done. Write it as a clinician reads it — what she can now see or do —
matching the voice of the existing `## Release N` bullets.

This cuts both ways: **if a change is backed out of `app.html`, delete its entry in
the same edit.** The Unreleased section mirrors exactly what is in the code, no more
and no less. **Exclude** internal-only changes (tests, tooling, refactors, perf work
with no visible effect). When in doubt, ask Ken.

**Ken's own edits to `CHANGELOG.md` are authoritative.** He may reword, reorder, or
rewrite whenever he likes; his phrasing is final. Only ever make **surgical** edits —
a targeted `Edit`, NEVER a whole-file rewrite or regenerate. Never reword or reorder
his entries; if one looks inaccurate, ask rather than change it.

**Committing is Claude's job, never Ken's.** Ken does not run git. Commit the code
and changelog change together on local `main`, unpushed, as part of finishing.

**After any `CHANGELOG.md` edit, run "apply release notes"** in the same change, so
the app's bundled "What's new" notice never drifts from the changelog.

At release the ritual merely renames `## Unreleased (next release)` to
`## Release <APP_RELEASE>` and opens a fresh empty section — it authors nothing.

---

## Working by trigger phrase (no manual shell commands)

Ken does not run PowerShell/Bash/Python by hand. For ANY repeatable operation:
create or reuse a script under `scripts/`, give it a trigger phrase, and document it
HERE in the same change. When Ken says the phrase, Claude runs it — in the
background if long-running — and reports the result. Never hand Ken raw commands to
type.

| Ken says | Claude runs | What it does |
|---|---|---|
| **"bump keyguard designer"** | `node scripts/release-designer.mjs` | **RELEASES THE KEYGUARD DESIGNER TO CLINICIANS, end to end, with TWO pushes — and NO app release.** Phase 1 (.scad repo): finalize its changelog to `## Version N`, regenerate its manifest, commit, push, pre-bump to N+1. Phase 2 (here): wait for GitHub to serve vN, publish the file beside `app.html`, commit just `keyguard_v*.scad` + `latest_scad_version.json`, push THAT COMMIT ALONE (rebuilt on top of what is live, so the app's unreleased `APP_RELEASE` pre-bump stays local — until 3 Oct 2026 it rode out with every keyguard version and made the live app claim the next release), then confirm the live address really reports vN. `APP_RELEASE`, `CACHE_NAME`, this changelog and `latest_app_version.json` are NOT touched. Refuses if the app has unreleased work of its own or unpushed commits beyond its pre-bump and notes and tools (`CLAUDE.md`, `TODO.md`, `HANDBOOK.md`, `README.md`, `RELEASING.md`, `.gitignore`, `scripts/`, `.claude/`, `Documents/`, which it holds back), if vN has no clinician notes, if either repo is off `main`, if release files are uncommitted, or if the keyguard would break the RETIRED app (see below) — all checked BEFORE the first push. **If its first push fails, say the same phrase again:** it finds the release commit GitHub never got and carries on from that push (28 Dec 2026). `--dry-run` prints the plan and changes nothing. |
| **(preflight, runs itself)** | `node scripts/check-old-app-compat.mjs` | Verifies a keyguard file still satisfies `old-app-contract.json` — what release 21 of the retired app reaches for by name: nine `-D` parameters, the `__KG_DIMS__` echo and its nine fields, and the option values it hardcodes. Stragglers on the old address are still offered every keyguard version and that address is never released again, so a version they cannot drive is a fault with no route to a fix. Release 21 is frozen, so the contract is fixed and never needs regenerating. Runs standalone against any file: pass a path. |
| **"finish the keyguard delivery"** | `node scripts/release-designer.mjs --deliver` | **Phase 2 of "bump keyguard designer" on its own, for a version Phase 1 already pushed** — publish the file beside `app.html`, commit it, push THAT COMMIT ALONE (the same held-back safeguards), confirm the live address. Takes the version from the .scad repo's manifest. Use when a release stopped between the two pushes, or when the second push itself failed: it carries on from the commit already made here (28 Dec 2026). ⚠ **Never finish one with a plain push of this repo** — it would carry the held-back pre-bump out. (Added 29 Oct 2026, when GitHub's five-minute cache stopped v97 halfway; the wait is now seven minutes.) |
| **"publish the designer file"** | `node scripts/publish-designer-file.mjs` | The Phase 2 half on its own — fetches the PUBLISHED `keyguard.scad`, verifies the version, writes `keyguard_v<N>.scad` + `latest_scad_version.json`, removes the superseded copy. Writes no app file and does not commit or push. Idempotent. To finish a half-finished release use "finish the keyguard delivery", which also commits and pushes safely; the normal path is "bump keyguard designer". |
| **"build the security document"** | `python scripts/build-security-docx.py` | Renders `SECURITY.md` to `SECURITY.docx`, to read. **Publishing it is part of "sync docs" (Ken, 30 Oct 2026)**, which also makes the PDF and replaces the file on the site in place. The .docx is an OUTPUT and is **gitignored** — a .docx is a zip, so no two builds are byte-identical and tracking it churned the repo on every build; it lives on disk and syncs via OneDrive. Never hand-edit it. Requires python-docx. Takes an optional input path, so it renders any of this project's markdown as Word. |
| **"bump keyguard web app"** | the ritual in `RELEASING.md` | **RELEASES THIS APP TO CLINICIANS, through the push, with no second confirmation.** For the app's OWN work. Bumps `CACHE_NAME`, finalizes the changelog, regenerates notes, writes `latest_app_version.json`, commits, pushes, then pre-bumps `APP_RELEASE`. Ken issues it only after reading `CHANGELOG.md`. The retiring sibling has its own deliberately different phrase, "patch the retiring keyguard address" — confirm which folder you are in first. |
| **"apply release notes"** | `node scripts/apply-release-notes.mjs` | Regenerates the bundled `RELEASE_NOTES` block in `app.html` from `CHANGELOG.md`. Run after EVERY changelog edit. <1 s. |
| **"apply skill config"** | `node scripts/apply-skill-config.mjs` | Regenerates the `SKILL_LEVEL_DESCS` and `SKILL_CONFIG` blocks in `app.html` from `skill-config.txt`, which decides which Customizer settings each skill level sees. Edit the .txt, never the generated blocks. Moved here from the sibling 17 Sep 2026 (it had stayed behind and could only write the RETIRED app). <1 s. |
| **"apply style config"** | `node scripts/apply-style-config.mjs` | Regenerates the `STYLE_CONFIG` block in `app.html` from `style-config.txt`, which ties each Customizer section or setting to a concept (tablet, app, case, layout, design) and says which concepts each kind of style (Tablet and App, Tablet and Case) carries. Then lists what each style carries in the dev `keyguard.scad` and warns about any name it doesn't have. That listing is the documentation; the Styles window never shows it. Edit the .txt, never the generated block. <1 s. |
| **"make video &lt;number&gt;"** | `node scripts/video/render-video.mjs scripts/video/scripts/<id>.mjs` | Makes one how-to video from its script: the real app with the sample project open, a ring on what the narration names, the narrator's voice from Azure (Conversant's Andrew, using Conversant's `.azure-key`), and a one-page guide from the same pictures. Writes `Videos/<id>.mp4`, `.srt`, `.pdf` and `.json`. **Stops if a ring points at nothing on screen**, so a moved or renamed button can't slip into a video. Takes a few minutes; run in the background. |
| **"sync videos"** | `node scripts/video/sync-videos.mjs --publish` | **RE-MAKES EVERY VIDEO AND PUBLISHES WHAT CHANGED** (and the guide book), then checks every link. Includes the 14 training lessons and rebuilds the training pages (`scripts/video/training.json`), which are **published but linked from nowhere and kept out of search engines until Ken says otherwise**; the link check fails if anything public links to them. Takes a while: run it in the background and report all of it. **Run it after any app release that changes what the videos show.** Step by step, in `scripts/video/CLAUDE.md`. |
| **"build the workshop document"** | `python scripts/video/workshop_doc.py` | Writes one document per workshop plan in `Volksswitch LLC\Instruction Sessions\Web App Training Workshops\` (Ken, 23 Dec 2026), from the `*plan.json` files there and in its folders (one folder per workshop, holding all its own files; kept outside this public repository), each document beside its plan: `workshop-plan.json`, the course as five sessions, and `Closing the Gap 2027\one-day-workshop-plan.json`, the course as one seven-hour day (for a pre-conference workshop such as Closing the Gap 2027: no printers in the room, setup and the first routes done before the day). Each session gives its goal, what to bring and how to run it, then its routes' stops in order. **The whole curriculum is in it (Ken, 24 Dec 2026):** every lesson and all 43 how-to videos in full, each the first time the course reaches it (every picture, with the narration spoken over it), then one line linking back; "to go deeper" videos follow their lesson, the help videos come last. A blue box wherever a lesson sends the learner to a how-to video. Made for reading on screen: headings for the Navigation Pane, and every video mention a link. About 26 MB and 2 minutes each. Made from the last "sync videos" render, so it renders nothing: run "sync videos" first if the lessons changed. An output; never hand-edit it. To change the sessions, edit the plan and rebuild. Stops if a route has no session, or a picture count and its narration disagree. <1 min. |
| **"sync docs"** | the **sync-docs** skill (`.claude/skills/sync-docs/SKILL.md`): seven steps, in order | **BRINGS THE FIVE PUBLISHED DOCUMENTS IN LINE WITH THE APP AND PUBLISHES WHAT CHANGED (Ken, 27 Oct 2026)**, then checks every link. ⚠ **Never regenerate a document from `scripts/doc-generators/`:** Ken edits the Word files; every change is a surgical edit to the .docx, backed up first and mirrored in its generator. |
| **"compare the ready-to-print collections"** | `node scripts/compare-rtp-collections.mjs` | Renders every ready-to-print design from the ORIGINAL collection (`ready-to-print\original` here, openings in its openings files, chosen case folder, then LTROP's non-frame mounting folder, then app folder) and from the CONVERTED one (`ready-to-print\designs` here, openings in the "my" settings), in the saved rotation and turned 180 degrees, with the app's export settings, and lists every design whose shape differs, judged by the plastic's thickness every 0.05 mm (to 0.005 mm), with where each difference is. Changes neither collection. Frames are not compared: dropped on purpose in the converted designs (Ken, 10 Dec 2026). About an hour; run in the background. Results and the differing STL pairs in `%TEMP%\rtp-compare`. `--only <text>` limits it. |
| **"build the ready-to-print files"** | `node scripts/build-rtp-files.mjs` | For every design in the CONVERTED ready-to-print collection (`ready-to-print\designs` here; see "Two copies of the ready-to-print collection"), makes one STL for each mounting method the website's case page offers for that tablet and case (frames left out; "micro-suction tape" = no mount, "raised tabs with magnets" = raised tabs + `embed_magnets`), the way the app's Export STL makes it (saved as binary STL), and a top-down picture of each, 1,000 pixels wide, over the design's screenshot from `Image files`, in the app's turquoise. Writes `STL files\<tablet>\<case>\` and `Keyguard pictures\<tablet>\<case>\` inside the collection, plus `build-record.json` there. The mounting methods per case are a table in the script, copied from the website 13 Dec 2026: change both together. Stops before making anything if a design has no screenshot or two. About 15 minutes; run in the background. `--plan` lists what it would make; `--only <text>` limits it; `--pictures-only` re-draws pictures from existing STLs. |
| **"publish the ready-to-print files"** | `python scripts/wordpress/publish-rtp-files.py --apply` | **PUBLISHES** what "build the ready-to-print files" made to the 14 case pages on volksswitch.org (Ken, 13 Dec 2026): uploads new or changed STLs and pictures into media folders "Ready to Print Keyguard Designs > tablet > case" with new addresses, rewrites each case page's table in its existing look (app, layout, one column per mounting method, "STL / image" in every cell; no print-cost or frame columns), checks every link downloads and names the right design, then deletes Ready to Print files no page or post uses any more, after downloading each into `Keyguard\RTP website backup <date>`. Files the laser-cut pages share are still linked, so never deleted. `scripts/wordpress/rtp-files.json` records what is on the site, so a re-run uploads only what changed. Without `--apply` it changes nothing and writes a preview of every page to `%TEMP%\rtp-publish\preview`. Stops before changing anything if a page's rows and the collection's designs don't match one for one. About an hour; run in the background. **To redo only some cases** (Ken, 14 Dec 2026), build with `--only "<tablet> - <case>"` and publish with the same `--only` (repeatable): only those cases' pages are touched. |
| **"build the ready-to-cut files"** | `node scripts/build-rtp-files.mjs --laser-cut` | The same for the laser-cut collection (Ken, 13 Dec 2026): for every Fintie, Rug-Ed, LTROP and SEYMAC (iPad 7,8,9) design in the converted collection, one SVG for each mounting method the website's laser-cut case page offers (slide-in tabs and micro-suction tape; SEYMAC slide-in tabs only, as raised tabs can't be cut), made as the app's Export SVG makes it (`type_of_keyguard` "Laser-Cut", generate "first layer for SVG/DXF file"), and a top-down picture of each over its screenshot, in the same turquoise. Writes `SVG files\` and `Laser-cut pictures\` (with its own `build-record.json`) inside the collection. About 5 minutes. Same `--plan`, `--only`, `--pictures-only`. |
| **"publish the ready-to-cut files"** | `python scripts/wordpress/publish-rtp-files.py --laser-cut --apply` | **PUBLISHES** those to the four laser-cut case pages, exactly as "publish the ready-to-print files" does (Ken, 13 Dec 2026): media folders "Ready to Laser Cut Designs > tablet > case", file names ending `-laser-cut`, "SVG / image" in every cell, link check, then old copies deleted after backup into `Keyguard\RTC website backup <date>`. Its record is `scripts/wordpress/rtc-files.json`. The pages keep their 24 rows: **Proloquo and LWFL-VI are built but deliberately not offered for laser cutting** (Ken, 13 Dec 2026). Without `--apply`, previews in `%TEMP%\rtc-publish\preview`. About 20 minutes; run in the background. |
| **"publish app version"** | `node scripts/publish-app-version.mjs` | Rewrites `latest_app_version.json` from `APP_RELEASE`. **RELEASE-TIME ONLY** — part of the release merge, never day-to-day. |

Because `CLAUDE.md` is auto-loaded per project, a new phrase only works after
OneDrive syncs this file AND the other machine's session is restarted.

`publish-scad-version.mjs` now lives here too (copied from the sibling 1 Sep 2026), so
"bump keyguard designer" runs entirely from this folder. The sibling still has its own
copy; that one serves the retired app and is not used by this project.

**Trigger phrases that still live in the sibling folder** (run them there):
"update visual references", "compare visual references", and the RTP
chunk/merge/membrane phrases.

---

## Two copies of the ready-to-print collection (Ken, 28 Dec 2026)

- **Ken's copy**, `Keyguard\OTS Designs\ready_to_print_designs`, is what the zip file on the website is made
  from. Ken makes it and the zip; the scripts never read or change it (its folder has no `keyguard.scad`).
- **The working copy**, `ready-to-print\` in this project, is what the website's STL files,
  SVG files and pictures are made from: `designs\` is the current collection and what is
  built from it; `original\` is the collection as it was before the openings moved into the
  "my" settings, kept only for the comparison. Gitignored, because it is large and this
  repository is public; it reaches the other machine through OneDrive.

**They don't follow each other.** When Ken says the designs changed, copy `keyguard.json`,
`keyguard-styles.json` and `Image files` from Ken's copy into `ready-to-print\designs`
before building, or the website's files won't match its zip file. A change made in one is
made in both, styles included: a setting that belongs to the case is also in that case's
style (SEYMAC's 15.5 mm raised tabs, 28 Dec 2026).

---

## Running it locally

Ken double-clicks **`serve.bat`**, which runs `scripts/serve.py` on port 8000 and
opens `http://localhost:8000/app.html` itself once it is serving. Use that, not a
bare `python -m http.server`: serve.py tells the browser never to keep a copy (so
every load is the `app.html` on disk now — plain http.server let a fresh tab reuse
an earlier copy), and it **refuses to start if another server already holds the
port**, where plain http.server on Windows silently shares it and the browser may
reach an old window, even one serving the retired sibling folder (16 Oct 2026). It
answers this computer only, not the network it is on (28 Dec 2026).
The preview server in `.claude/launch.json` uses the same script.

⚠ **Two machines, one OneDrive.** An edit made on one machine reaches the other
only once OneDrive has synced `app.html`. Serving on the other machine before
that serves the old app, however fresh the server is. The File System Access API needs a
secure origin — `localhost` or HTTPS. A `file://` URL kills the folder picker,
the O&A auto-watch, saving presets in place, and IndexedDB persistence.

`.claude/launch.json` defines a **`keyguard-web`** preview server on port 8077.
**Each port is a separate browser origin**, so a non-default port has no remembered
folder and no settings — expect to open the project again.

---

## The two files here that are not the app

- `CNAME` — claims `keyguard.volksswitch.org`. Committed so a deploy cannot silently
  drop the custom domain.
- `move-probe.json` — arms the migration from the old address. `"ready": true` starts
  clinicians crossing on their next visit; `false` stops it. Read on every visit, so
  arming and disarming need **no release**.

---

## Implementation notes

- **Two STL renders per viewport refresh:** one for the keyguard
  (`show_oa_highlights="no"`), one for highlight overlays
  (`only_oa_highlights="yes"`). 3MF with `color()` would allow one, but no
  off-the-shelf openscad-wasm build has lib3mf compiled in.
- **License notices (29 Dec 2026):** `openscad-wasm/` (npm `openscad-wasm` 0.0.4, OpenSCAD
  2025.07.18, GPL) and `vendor/libheif/` (LGPL) each hold a `README.txt` and `LICENSE.txt`,
  and `vendor/three/` (Three.js 170 and fflate 0.8.2, MIT) a `LICENSE.txt`, all linked from
  Settings, About. Replacing a library means updating its notice's version and source in the
  same change; never remove these files or the links.
- **Fresh WASM instance per render:** `createOpenSCAD`'s `callMain` triggers
  `exitJS()`, tearing down the runtime. Each render must create a new instance.
- **Cell-floor workaround:** `doRender()` injects `-D fudge=0.05 -D ff=0.05` *after*
  the `-p/-P` preset switch. Order matters — a preset pinning `fudge=0.01` would
  clobber an earlier `-D`.
- **Single-threaded WASM:** the openscad-wasm build has no `SharedArrayBuffer` and
  no pthreads, so COOP/COEP response headers are **not required**. This is why plain
  GitHub Pages is a viable host.
- **Storage keys** are `keyguard:settings` and `keyguard-db` (plus small single-purpose
  localStorage keys such as `keyguard:designer-history`). Older `keyguard-spike:*`
  names are read once as a fallback and migrated forward.
- **Settings → About's Recent changes (release 121)** lists three months of app and
  keyguard changes. The app's come from `RELEASE_NOTES` + `RELEASE_DATES`, which "apply
  release notes" dates from the `Release N` commits; the keyguard's from the `history` in
  `latest_scad_version.json`, which `publish-designer-file.mjs` writes from the .scad
  CHANGELOG and its `Release Keyguard Designer version N` commits. Rename either commit
  wording and the dates go missing. **The About tab fetches nothing (Ken, 30 Oct 2026,
  release 122):** "apply release notes" bundles that `history` into the app as
  `DESIGNER_NOTES`, and every read of the version list by the update check keeps its
  `history` in `keyguard:designer-history` (localStorage) to cover keyguard versions
  released since. Do not give the tab a request of its own; that would be a new network
  moment for `SECURITY.md` to declare.
- **The viewport's canvas and renderer can be replaced while the app runs** (after a
  graphics-driver crash; see "Losing the 3D view" in `app.html`). Never keep your own
  reference to either, and add canvas listeners with `onCanvas()`, or they die with the old
  canvas. Test with CDP `Browser.crashGpuProcess` twice: Chrome and Edge then refuse the
  site WebGL for two minutes, and only a NEW canvas gets it back.
- **The safety net (30 Dec 2026)** is a separate script just above the app's own, for when
  that one can't run: one error at the top of the app's script leaves every button dead, `?`
  included. Keep it in old-fashioned JavaScript that needs no other file, keep its `FILES` list in
  step with the app's `import` lines, and keep `kgStarted()` the app's last line. Never let
  missing 3D drawing or storage stop startup: `NO_RENDERER` and the `localStorage` stand-in
  (`kgStorageOff`) are there so Check my setup always opens. **Every recommendation can be copied
  with its problem (Ken, 30 Dec 2026):** a new check that IT could act on gets an `ask` in
  `runSetupCheck`'s `add()`, worded as a request, for Copy for IT.
- **Styles (release 138, Ken, 8 Dec 2026)** live in the project folder as
  `keyguard-styles.json` (`"kind": "keyguard-styles"`), never inside `keyguard.json`,
  which desktop OpenSCAD must go on reading. It must never gain a `parameterSets` key:
  in a folder without `keyguard.json`, `pickPresetsFile` adopts any `.json` that reads as
  saved designs. **A style is just a basket of settings (Ken, 8 Dec 2026): no checking, no
  filtering, no grouping.** Values are collected on save and put back exactly on apply; the
  name is only a label. Applied as one Undo step, settings hidden at the current skill level
  included.
- **Custom Openings was renamed Custom Shapes (Ken, 11 Dec 2026, release 142)**, because it
  makes ridges, supports, rounded corners and bumps too. The settings it edits keep their
  names (`my_screen_openings`, `my_case_openings`), and so do the code's `og…` names and
  element ids, and the website page's address (`…/custom-openings/`), which the app links
  to. Past release notes keep the old name; they describe what was true then.
- **Design on the picture (Ken, 28 Dec 2026, release 149)** is the `pic…` code: the screenshot
  with the keyguard drawn over it, covering the 3D view and Console. **Hidden from Beginners, like
  Custom Shapes (Ken's decision, 28 Dec 2026).** Steps are named Bars, Rows
  and Columns, Cell Openings, Change Cells (Ken's names). **The Customizer is the only place anything is kept:**
  settings are read by `picRead`, and each action is written by `picCommit` as one Undo step,
  changing only the settings it affects; `picSync` (called by `updateDirty`) picks up changes made
  elsewhere. `doRender` waits until it closes (`picHoldsRender`) unless the screen itself changed.
  **Ken's grid rules:** the red lines are the outer edges of the outer buttons; the space between
  buttons is measured from the picture, so the lines between always fall mid-space; padding is
  worked out from both and **may be negative**. `picSuggest` finds the starting layout, and
  Suggest is a button, never automatic (Ken: numbers must not appear unasked). `picNames` repeats
  the keyguard file's sums for the names a layout decides (`gw`, `ucbb`, `hrw`…): change both
  together. Checked against the finished mesh of the ready-to-print designs. **Bars (Ken, 30 Dec 2026):** a bar's name and Leave open box are on a card beside the bar itself
  (`picCards`), never on the line at its edge, which has its own handle and number (`picGrips`).
- **Both picture tools (Ken, 30 Dec 2026, release 151):** `stepRow` draws the named steps with Back and Next
  (his choice: Next leads a first-timer, the names take a returning user straight there); a new
  picture tool uses it too. `picLight` marks in blue the settings the last action
  changed, Undo and Redo included, and the headings of closed sections holding them. Suggest is the
  big blue button. In the photo, the "picture was stretched" pop-up is red and comes before every
  other question, `phoCancel` puts back the settings (`phoWas`) as one Undo step, the sides of the
  opening slide on the last step too, and 1 mm is added to the suggested corner radius.
- **Case opening from a photo (Ken, 29 Dec 2026, release 150)** is the `pho…` code: the
  tablet's screen is the ruler, and the photo is stretched until its screen is a true rectangle.
  **Ken's rules:** the user works with **one plain rectangle**, starting on the screen's edges, and
  slides its sides out to the case (no tilting lines, no dots on them: "too complex"); Suggest is a
  button; the screen's four corner dots come up only when the app can't find the screen, or from
  Fix the screen; she judges the edge (black screen protectors hide it); never ask for the
  opening to be measured with a tool; the photo is taken from about a foot. The case's edge stands
  above the screen, so it looks bigger than it is (about 4 mm at a foot): Ken's checkbox says which
  height to allow for, 5 mm for a molded case or 1 mm for a screen protector with a stiff border.
  The camera's distance comes from the photo's lens details. Without them the app asks where the
  picture came from: a photo from a foot away (12 inches) or a store's website (60); never ask for
  a distance (Ken: "a tough decision for the SLP"). When the screen is 1 mm or more off the
  middle of the opening, `unequal_…_side_of_case_opening` is set; for a store's picture only after
  asking whether the real case is like that (`phoAsk`). Never ask about her own photo (Ken: she
  can't judge a millimeter, and a rubber case lets the tablet drift that much). Checked on one case only:
  238 x 169 by Ken's tool, 237 x 169 and 238 x 168 from two photos. Cut-outs become rows named
  `photo N` in `my_case_additions`, replaced on each write: a block and one triangle a side
  (`phoLevels`; Ken: as simple as possible), added for a Tab, taken away (`-9`) for a Notch.
  Each corner can be curved (Ken, 29 Dec 2026): the radii are `c`, in the order of the dots. The
  keyguard file's fillets fit square corners only, so a curve adds more such rows, within 0.05 mm.
  Mirror changes (`photoMirror`, on at first) makes the same change to the other side; it doesn't
  make an uneven shape even.
  A cut-out starts as Neither, and only the chosen shape is drawn; tab and notch keep separate
  shapes. One drawn by hand takes its shape from the photo too (`phoTrace`).
  **No Fill in button (Ken, 29 Dec 2026):** `phoCommit` writes every change to the Customizer.
  Undo inside the photo (`phoUndo`) takes back the photo's change and its Customizer step
  together, and stops where the photo was opened. **No yellow hint box either:** `phoCard` shows
  pop-ups; instructions can be turned off (`photoTipsOff`), questions and messages always come.
  **Store pictures (Ken, 29 Dec 2026: often given a link to where the case was bought)** may be
  squeezed; laying the photo flat stretches the screen to the tablet's shape, and the hint says by
  how much. The tablet in one may be pasted in, off its true place or size. It may
  sit in the project folder (Ken: the screenshot warning and picker cover a mix-up).
  **iPhone photos (HEIC)** are opened by `heic-worker.js` with `vendor/libheif/` (libheif-js 1.23.7,
  LGPL-3.0, downloaded with Ken's OK): keep it in its own unchanged file with its notice, which
  Settings, About links to. Both files are in `sw.js`'s `SHELL`, so it works offline. No service
  worker runs on localhost, so test that part with `sw.js` registered from another page.
- **Case opening test (Ken's name, 29 Dec 2026):** a 1 mm thick, 15 mm wide frame the shape of the
  case opening. Made two ways: from the photo (`phoTestFrame`, no OpenSCAD), and by the keyguard
  file from v112, as a `generate` choice (`case_opening_test()`). Change the two together.
- **Creation order lists the newest design first (Ken, 29 Dec 2026)**, the opposite of OpenSCAD's
  list on purpose. Only the list is turned round; `keyguard.json` keeps OpenSCAD's order.
- **Wheel zoom goes to the pointer everywhere (Ken, 29 Dec 2026).** The 3D view: `zoomViewport`,
  in place of the controls' own wheel (TrackballControls can't zoom to the pointer), at their old
  speed. The two pictures share `zoomGeo`, `zoomWheel` and `zoomPan`; a new picture tool should too.
- **`__KG_DIMS__`** echo magic string in `keyguard.scad` ↔ parsed by `app.html` —
  a working contract; keep the two sides in lockstep.
- **Names and sums in Custom Shapes (Ken, 9 Dec 2026, keyguard file v108).** The echo
  ends with `vunit`, `vcorner`, `vnames` (= `RESOLVE_NAMES`) and `vvals` (=
  `RESOLVE_VALUES`), kept LAST because the apps find the other fields by name and these
  hold the same names. The panel checks and works out any typed expression with them
  (`ogExprCheck` mirrors the keyguard file's own evaluator: no exponents, no unknown
  names, only plain-number values usable), keeps it in `row.ex`, and writes it as typed.
  A name added to `RESOLVE_NAMES` is usable in the panel at once; give it a line in
  `OG_NAME_GROUPS` (and `OG_MM_NAMES` if always millimeters) so Insert a name lists it.
  Without the four fields the panel behaves exactly as before (number boxes, eight line
  names). Expressions let go to numbers on a change of screen unit or starting corner.
- **Changing origin empties localStorage, IndexedDB and OPFS for every user**, and
  `FileSystemDirectoryHandle` cannot cross origins at all. This is what the whole
  migration hand-off exists to work around — never treat an origin change as routine.
- **The Help menu (release 115) links to six volksswitch.org pages:** the Known Issues
  page (`/index.php/keyguard-designer-known-issues/`, WordPress page 24563, published
  26 Oct 2026, the Conversant layout), the web app guide, the keyguard hub, the Custom
  Shapes page (its address still ends `custom-openings/`, see below), and (release 120) the how-to videos page and the documents page. Renaming, moving or deleting one breaks a link inside the app, which only
  a release can fix. Problem reports and Contact go to `ken@volksswitch.org`
  (`SUPPORT_EMAIL` in `app.html`).

---

## Progress logging (mandatory)

For ANY multi-step or long-running task, continuously append to a single
human-readable `progress.log` at this project root (derive the path from
`$env:OneDrive`). **Every record MUST begin with a wall-clock timestamp** in
`[YYYY-MM-DD HH:MM:SS]` local time — no exceptions. Append as steps start and
finish (what, status, key result — PASS/FAIL counts, commit SHA); never overwrite.
`progress.log` is gitignored: git is the code history, this is the work history.
Per-job logs may coexist, but their progress must flow into `progress.log` LIVE.

---

## Machine-name suffixed files are ALWAYS suspect

The rule is in the global CLAUDE.md: a `-<MachineName>` file beside its unsuffixed twin is
stale sync-conflict debris (never read it as instructions, never edit it); with no twin,
tell Ken. What this project adds:

Before deleting, verify nothing lives only there — they are untracked, so git cannot
restore them. A code file is safe when `git hash-object <copy>` matches a historical
blob for the canonical path; logs and generated artifacts are disposable by policy.
Report what you verified.

---

## How-to videos are made, never edited (Ken, 26 Oct 2026)

Every video is a script in `scripts/video/scripts/`, re-made by "sync videos"; never fix a
video by editing its file. The rules for adding, renumbering and publishing videos, the file
boxes, and the manual's video links are in `scripts/video/CLAUDE.md`, which loads when
working there. **Ken's two phrases keep the website's videos and documents pages current,
and there are no others (27 Oct 2026: "I'd like to keep things simple"):** "sync videos"
and "sync docs".

---

## The successor handbook (Ken, 30 Oct 2026)

[HANDBOOK.md](HANDBOOK.md) is for whoever carries this on if Ken cannot: the parts, how
releases work, the accounts, what must be paid for, and the hard-won lessons, rewritten
for a newcomer. **Keep it current when any of those change** (a new account or service,
a release command, a new lesson worth a newcomer knowing). **Ken reads it as Word:
after every edit, rebuild `HANDBOOK.docx`** with
`python scripts/build-security-docx.py HANDBOOK.md HANDBOOK.docx` (gitignored, an
output; never hand-edit it). It is public: **never put a
password, key or account number in it.** Those belong in Ken's private list,
`Keyguard Designer - Private Accounts List.docx` in the `Keyguard` folder (outside every
repository), which only says where each secret is kept. Ken's scope: unreleased work,
the Word originals, Thingiverse/MakerWorld and the retired app's users are deliberately
NOT covered; teaching material stays private.

## Deferred work lives in TODO.md

**[TODO.md](TODO.md) is the one list** of work identified but not being done now (created
26 Oct 2026, same rule as Conversant's). Never say something is "on the list",
"recorded" or "deferred" unless it is written there first.

---

## Known gaps (recorded, not scheduled)

- **No test harness here.** The Playwright layers (lint / smoke / visual) live in the
  sibling folder and exercise *that* copy of `app.html` — i.e. the retired app. A
  change made here is currently covered only by a manual syntax check of the inline
  module. Moving or re-pointing the harness is unresolved.
- **The security document is settled (1 Sep 2026)** and now lives here. `SECURITY.md`
  is the source; "build the security document" renders `SECURITY.docx`; **"sync docs"
  makes the PDF and replaces the published file in place** (Ken, 30 Oct 2026; until then
  he did both himself), with nobody signed in since 3 Dec 2026.
  ⚠ **Whenever `app.html` changes what the app does on the network, in browser
  storage, or with the clinician's files, update `SECURITY.md` and rebuild in the same
  change** — the same lockstep rule as changelog-as-you-go, and for the same reason.
  Between May and August 2026 the published copy fell three months behind the app,
  still promising IT teams the app contacted no third party after the designer update
  check had shipped. A security document that fails the test it invites the reader to
  run costs more trust than having none. **It is only correct once it is uploaded** —
  at the same address, because an ordinary re-upload gets a new one and breaks the FAQ
  link and the IT letter's.
- **WASM OOM on heavy / no-recess designs** — intermittent `memory access out of
  bounds` from wasm32 address-space fragmentation. Workaround for clinicians:
  `Ctrl-Shift-R`. Real fix needs an openscad-wasm rebuild with `-sIMPORTED_MEMORY`
  so instances can be reused. Deferred pending that release.
- **HEIC screenshots — considered and declined (16 Oct 2026; photos of a case are different, see "Case opening from a photo").** HEIC is the iPhone/iPad
  *camera's* photo format; device screenshots (button-press) are always saved as PNG,
  which the app already reads. A HEIC file would only be a photo of a screen — angled,
  glare, not to scale — so it is not a valid screenshot source. Not worth the ~1.5 MB
  vendored libheif decoder Chrome/Edge would need. Do not re-open unless clinicians
  are genuinely arriving with HEIC screenshots.
