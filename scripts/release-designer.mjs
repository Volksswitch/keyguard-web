#!/usr/bin/env node
// release-designer.mjs — ONE command that makes the dev keyguard.scad public and
// gets it into clinicians' hands. Trigger phrase: "bump keyguard designer".
//
// WHY THIS IS ONE COMMAND
// -----------------------
// Publishing a keyguard version used to be three separate acts across two
// repositories, and the middle one could be forgotten silently. Since release 102
// the web app serves the designer file from its own address (so school networks
// that block GitHub can still receive it), so a version pushed to GitHub and
// nowhere else has reached NOBODY. Ken, 1 Sep 2026: one command should take the
// latest dev .scad, make it public, and put it where clinicians actually fetch it.
//
// WHAT IT DOES, in order:
//   .scad repo   finalize CHANGELOG -> "## Version N", regenerate the manifest,
//                commit, PUSH, then pre-bump to N+1 locally (unpushed)
//   web app      publish keyguard_vN.scad + starter openings file + version list beside app.html,
//                commit JUST those files, PUSH that commit alone (the app's
//                unreleased APP_RELEASE pre-bump stays local)
//
// ⚠ NO WEB APP RELEASE. APP_RELEASE, CACHE_NAME, the app's changelog and
// latest_app_version.json are NOT touched. Publishing a keyguard file is not an
// app change and does not need one: both designer files are deliberately kept out
// of sw.js's SHELL precache, so a running app fetches them from the network on
// every check and picks up the new version without refreshing itself. Until
// 24 Sep 2026 this script also shipped a token app release on the belief that it
// had to; Ken's call to separate them. "bump keyguard web app" releases the app.
//
// Both rituals are transcribed from their own RELEASING.md files (the .scad repo's,
// and this repo's, which moved here from keyguard-designer-web 30 Oct 2026). Read those
// before changing anything here; this script must not invent process.
//
// ⚠ TWO PUSHES. Each reaches real clinicians. The trigger phrase is the single
// authorization, exactly as both RELEASING.md files specify for their own phrase —
// Ken issues it only after verifying the changelog.
//
// ⚠ IT MUST NEVER CARRY THE APP'S OWN WORK. Pushing keyguard-web's main deploys
// whatever is committed there, so this refuses to run when the app has unreleased
// clinician-facing changes, or unpushed commits touching anything but notes and tools
// (the notes files, scripts/, .claude/, Documents/; see HELD_BACK_OK) and the
// APP_RELEASE pre-bump,
// which it holds back.
// The app's work deserves its own considered release (Ken, 1 Sep 2026).
//
//   node scripts/release-designer.mjs            -> the real thing, two pushes
//   node scripts/release-designer.mjs --dry-run  -> prints the plan, changes nothing
//   node scripts/release-designer.mjs --deliver  -> Phase 2 alone, for a version whose
//        Phase 1 already pushed ("finish the keyguard delivery"). Never finish one by
//        hand with a plain push of this repo: that would carry the held-back work out.
//
// IF A PUSH FAILS (28 Dec 2026). Each half picks up where it stopped. If the .scad push
// failed, run "bump keyguard designer" again: it finds the release commit that never
// reached GitHub and resumes at that push. If the web app push failed, "finish the
// keyguard delivery" finds the designer commit already made here and resumes at that one.

import { readFileSync, writeFileSync, copyFileSync, unlinkSync } from 'node:fs';
import { execFileSync } from 'node:child_process';
import { join, dirname, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

const WEB_ROOT  = resolve(dirname(fileURLToPath(import.meta.url)), '..');
const SCAD_ROOT = process.env.KEYGUARD_DESIGNER_ROOT
  || resolve(WEB_ROOT, '..', 'My SCAD files', 'keyguard designer');

const DRY = process.argv.includes('--dry-run');
const DELIVER = process.argv.includes('--deliver');
const NL = '\n';
const UNRELEASED = '## Unreleased (next release)' + NL;
const PUBLISHED_SCAD_URL =
  'https://raw.githubusercontent.com/Volksswitch/keyguard/main/keyguard.scad';
// Where clinicians actually look. A release is not out until THIS reports N.
const LIVE_MANIFEST_URL =
  'https://keyguard.volksswitch.org/latest_scad_version.json';

const steps = [];
function say(msg)  { console.log(msg); }
function plan(msg) { steps.push(msg); console.log((DRY ? '  [would] ' : '  ') + msg); }
function die(msg)  { console.error(`${NL}release-designer: ${msg}`); process.exit(1); }

function git(cwd, ...args) {
  if (DRY && (args[0] === 'commit' || args[0] === 'push' || args[0] === 'add')) return '';
  return execFileSync('git', args, { cwd, encoding: 'utf8' }).trim();
}
function node(cwd, script, ...args) {
  if (DRY) return '';
  return execFileSync(process.execPath, [script, ...args], { cwd, encoding: 'utf8' });
}
function gitPush(cwd, ref, advice) {
  try { git(cwd, 'push', 'origin', ref); }
  catch (e) {
    const why = String(e.stderr || e.message).trim().split(NL).slice(-3).join(NL + '    ');
    die(`the push failed:${NL}    ${why}${NL}${NL}  ${advice}`);
  }
}
const read  = p => readFileSync(p, 'utf8');
const write = (p, s) => { if (!DRY) writeFileSync(p, s, 'utf8'); };

function versionOf(scadText) {
  const m = scadText.match(/keyguard_designer_version\s*=\s*(\d+)/);
  return m ? parseInt(m[1], 10) : null;
}
// Bullets directly under the topmost "## Unreleased" heading, up to the next "## ".
function unreleasedBullets(changelog) {
  const after = changelog.split(UNRELEASED)[1];
  if (after === undefined) return null;
  return after.split(/^## /m)[0].split(NL).filter(l => l.startsWith('- '));
}
// The bullet publish-designer-file.mjs writes; it does not count as app work.
const DESIGNER_BULLET = /^- \*\*Updated keyguard designer file \(v\d+\)\.\*\*/;

// ─── Preflight ─────────────────────────────────────────────────────────────
// Everything that could abort mid-flight is checked BEFORE the first push, so a
// failure never leaves one repository released and the other not.

say(DRY ? 'DRY RUN — nothing will be written or pushed.' + NL : '');

for (const [name, root] of [['.scad', SCAD_ROOT], ['web app', WEB_ROOT]]) {
  let branch;
  try { branch = git(root, 'rev-parse', '--abbrev-ref', 'HEAD'); }
  catch (e) { die(`${name} repo at ${root} is not a git checkout (${e.message}).`); }
  if (branch !== 'main') die(`${name} repo is on branch "${branch}", not main. Refusing.`);
}

// What GitHub really has, so an earlier run that stopped at a push is recognized.
for (const [name, root] of [['.scad', SCAD_ROOT], ['web app', WEB_ROOT]]) {
  try { git(root, 'fetch', '--quiet', 'origin', 'main:refs/remotes/origin/main'); }
  catch (e) {
    die(`could not reach GitHub for the ${name} repo, so nothing was changed.${NL}  `
      + String(e.stderr || e.message).trim().split(NL)[0]);
  }
}
const versionOnGitHub = root =>
  JSON.parse(git(root, 'show', 'origin/main:latest_scad_version.json')).version;

const scadPath      = join(SCAD_ROOT, 'keyguard.scad');
const scadChangelog = join(SCAD_ROOT, 'CHANGELOG.md');
const scadManifest  = join(SCAD_ROOT, 'latest_scad_version.json');
const webChangelog  = join(WEB_ROOT, 'CHANGELOG.md');

// Uncommitted edits to the files a release rewrites would be silently swept into
// the release commit. Untracked clutter elsewhere (logs, scratch files) is fine.
const dirty = (root, ...files) =>
  git(root, 'status', '--porcelain', '--', ...files).split(NL).filter(Boolean);
const scadDirty = dirty(SCAD_ROOT, 'keyguard.scad', 'CHANGELOG.md', 'latest_scad_version.json');
// keyguard_v*.scad too: the release stages that whole pattern (see the commit
// below), so a leftover change to one of them would ride along unannounced.
const webDirty  = dirty(WEB_ROOT, 'app.html', 'sw.js', 'CHANGELOG.md', 'latest_app_version.json',
                        'keyguard_v*.scad', 'openings_and_additions.txt');
if (scadDirty.length && !DELIVER) die(`.scad repo has uncommitted changes to release files:${NL}  ${scadDirty.join(NL + '  ')}`);
if (webDirty.length)  die(`web app repo has uncommitted changes to release files:${NL}  ${webDirty.join(NL + '  ')}`);

// The .scad side: is there anything to release at all? With --deliver it is the
// version Phase 1 already published, which the .scad repo's manifest records (its
// keyguard.scad has moved on to the next pre-bump).
const publishedNow = JSON.parse(read(scadManifest)).version;
const N = DELIVER ? publishedNow : versionOf(read(scadPath));
if (N == null) die(`no keyguard_designer_version found in ${scadPath}`);

// The .scad repo says vN is released, but its release commit never reached GitHub: an
// earlier run stopped at the first push. Nothing before that push needs doing again.
const onGitHub = versionOnGitHub(SCAD_ROOT);
const releaseWaiting = N === publishedNow && onGitHub < N
  && git(SCAD_ROOT, 'log', '--format=%s', 'origin/main..main').split(NL)
       .includes(`Release Keyguard Designer version ${N}`);
if (DELIVER && onGitHub < N) {
  die(`keyguard designer v${N} has not reached GitHub (it has v${onGitHub}), so there is nothing`
    + ` to deliver yet.${NL}  An earlier run stopped at its first push. Say "bump keyguard designer"`
    + ` again: it${NL}  carries on from that push.`);
}
const RESUME = !DELIVER && releaseWaiting;

if (!DELIVER && !RESUME && N <= publishedNow) {
  die(`keyguard.scad is at v${N} and v${publishedNow} is already published — nothing to release.${NL}`
    + `  The dev copy should lead the published one by one. If you meant to release app\n`
    + `  changes only, say "bump keyguard web app" instead.`);
}

const scadBullets = DELIVER ? []
  : RESUME ? [].concat(JSON.parse(read(scadManifest)).notes || [])     // already under "## Version N"
  : unreleasedBullets(read(scadChangelog));
if (scadBullets === null) die(`.scad CHANGELOG.md has no "${UNRELEASED.trim()}" heading.`);
if (!scadBullets.length && !DELIVER) {
  die(`.scad CHANGELOG.md has nothing under "${UNRELEASED.trim()}", so v${N} has no clinician`
    + ` notes.${NL}  Those bullets ARE the "What's new" list in the update dialog — a version`
    + ` must never be${NL}  advertised without them. Write them, then run this again.`);
}

// The web app side: this command may only carry a trivial release.
const webBullets = unreleasedBullets(read(webChangelog));
if (webBullets === null) die(`web app CHANGELOG.md has no "${UNRELEASED.trim()}" heading.`);
const appWork = webBullets.filter(b => !DESIGNER_BULLET.test(b));
if (appWork.length) {
  die(`the web app has ${appWork.length} unreleased change(s) of its own:${NL}`
    + appWork.map(b => '    - ' + (b.match(/^- \*\*(.+?)\*\*/)?.[1] ?? b.slice(2, 70))).join(NL)
    + `${NL}${NL}  This command only carries a trivial "here is a new keyguard file" release.`
    + `${NL}  Release that work first with "bump keyguard web app", then run this.`);
}

// Will the RETIRED app still cope with this keyguard? Stragglers on the old
// address are still offered every new keyguard version (Ken chose to leave that
// alone, 1 Sep 2026), and that address is never released again — so a version they
// cannot drive is a fault we could never send them a fix for. Checked here, before
// the first push, while it is still cheap. (--deliver: already checked by the run
// that published it.)
if (!DELIVER) {
  say(`${NL}Checking compatibility with the retired app (release 21):`);
  try {
    execFileSync(process.execPath, [join(WEB_ROOT, 'scripts', 'check-old-app-compat.mjs')],
      { cwd: WEB_ROOT, stdio: 'inherit' });
  } catch {
    die(`this keyguard version would break the retired app — nothing has been pushed.${NL}`
      + `  See the explanation above. Fix the .scad, or take the deliberate decision to`
      + `${NL}  break release 21 (which means stopping it offering keyguard updates first).`);
  }
}

// Pushing this repo deploys whatever is committed on its main, so nothing unreleased
// may ride out with the designer file. Phase 2 holds back every unpushed commit (it
// pushes the designer commit rebuilt on top of what is live), but only two kinds are
// allowed to wait there: the app's standing pre-bump (the APP_RELEASE line alone), and
// NOTES AND TOOLS — CLAUDE.md, TODO.md and scripts/, which clinicians never run (Ken,
// 27 Oct 2026: they were blocking an urgent keyguard fix while the app had nothing new
// to release). Joined 30 Oct 2026: HANDBOOK.md, README.md, RELEASING.md, .gitignore,
// .claude/ (Claude's procedures) and Documents/ (the samples the videos and manual are
// made from), after two "sync docs" commits had silently blocked every delivery.
// Anything else is the app's own work and goes out as its own release.
const NOTES = ['CLAUDE.md', 'TODO.md', 'HANDBOOK.md', 'README.md', 'RELEASING.md', '.gitignore'];
const TOOL_DIRS = ['scripts/', '.claude/', 'Documents/'];
const HELD_BACK_OK = f => NOTES.includes(f) || TOOL_DIRS.some(d => f.startsWith(d));
const DESIGNER_FILE = f => f === 'latest_scad_version.json' || f === 'openings_and_additions.txt'
  || /^keyguard_v\d+\.scad$/.test(f);
const deliverySubject = v => `Publish keyguard designer v${v} beside the app`;
const filesIn = c => git(WEB_ROOT, 'show', '--name-only', '--format=', c).split(NL).filter(Boolean);
const waiting = git(WEB_ROOT, 'log', '--reverse', '--format=%H%x09%s', 'origin/main..main')
  .split(NL).filter(Boolean).map(l => { const [sha, subject] = l.split('\t'); return { sha, subject }; });
// A delivery an earlier run committed here and could not push.
const stranded = waiting.find(c => /^Publish keyguard designer v\d+ beside the app$/.test(c.subject)
  && filesIn(c.sha).every(DESIGNER_FILE));
if (stranded && !(DELIVER && stranded.subject === deliverySubject(N))) {
  die(`an earlier delivery is committed here but was never pushed: "${stranded.subject}".${NL}`
    + `  Say "finish the keyguard delivery" first (node scripts/release-designer.mjs --deliver).`);
}
const liveHasIt = DELIVER && versionOnGitHub(WEB_ROOT) === N;     // pushed, but never confirmed
const heldBack = waiting.filter(c => c !== stranded);
if (heldBack.length) {
  const touched = [...new Set([
    ...git(WEB_ROOT, 'diff', '--name-only', 'origin/main..main').split(NL).filter(Boolean)
      .filter(f => !(stranded && DESIGNER_FILE(f))),
    ...heldBack.flatMap(c => filesIn(c.sha)).filter(DESIGNER_FILE),
  ])];
  const appChanges = git(WEB_ROOT, 'diff', '-U0', 'origin/main..main', '--', 'app.html')
    .split(NL).filter(l => /^[-+](?![-+])/.test(l) && !/^[-+]const APP_RELEASE = \d+;$/.test(l));
  const other = touched.filter(f => f !== 'app.html' && !HELD_BACK_OK(f));
  if (other.length || appChanges.length) {
    die(`the web app has unpushed work of its own, which needs its own release:${NL}`
      + heldBack.map(c => `    ${c.sha.slice(0, 7)} ${c.subject}`).join(NL)
      + `${NL}${NL}  Changed beyond notes, tools and the version number: `
      + [...other, ...(appChanges.length ? ['app.html'] : [])].join(', ')
      + `${NL}  Pushing that repo serves whatever is on its main. Release that work`
      + `${NL}  deliberately with "bump keyguard web app" first, then run this.`);
  }
  say(`Held back, staying on this computer: ${heldBack.length} unpushed web app commit(s) of`
    + ` notes, tools and the version number.`);
}

if (DELIVER) {
  say(`Delivering keyguard designer v${N}, already published to GitHub by an earlier run.`);
}
else if (RESUME) {
  say(`Keyguard designer v${N}: an earlier run stopped at its first push. Carrying on from there.`);
}
else {
  say(`Keyguard designer v${publishedNow} -> v${N}   (${scadBullets.length} clinician note(s))`);
}
say(`The web app is NOT released by this command and does not change.`);

// ─── Phase 1: release the .scad ────────────────────────────────────────────

if (!DELIVER) {
  say(`${NL}Phase 1 — publish the keyguard designer:`);

  if (!RESUME) {
    let cl = read(scadChangelog);
    plan(`CHANGELOG: "Unreleased" -> "## Version ${N}", open a fresh Unreleased`);
    write(scadChangelog, cl.replace(UNRELEASED, UNRELEASED + NL + `## Version ${N}` + NL, 1));

    plan('regenerate latest_scad_version.json from keyguard.scad + CHANGELOG');
    node(WEB_ROOT, join(WEB_ROOT, 'scripts', 'publish-scad-version.mjs'));
    if (!DRY) {
      const got = JSON.parse(read(scadManifest)).version;
      if (got !== N) die(`manifest says v${got} but keyguard.scad says v${N} — aborting before the push.`);
    }

    plan(`commit the v${N} release in the .scad repo`);
    git(SCAD_ROOT, 'add', 'keyguard.scad', 'CHANGELOG.md', 'latest_scad_version.json');
    git(SCAD_ROOT, 'commit', '-m', `Release Keyguard Designer version ${N}`);
  }

  plan('PUSH the .scad repo — keyguard.scad on main is what clinicians download');
  gitPush(SCAD_ROOT, 'main', `v${N} has not reached anyone. Once the cause is fixed, say "bump keyguard`
    + ` designer"${NL}  again: it carries on from this push.`);

  plan(`pre-bump keyguard_designer_version ${N} -> ${N + 1} (local only)`);
  write(scadPath, read(scadPath).replace(
    `keyguard_designer_version = ${N};`, `keyguard_designer_version = ${N + 1};`));
  git(SCAD_ROOT, 'add', 'keyguard.scad');
  git(SCAD_ROOT, 'commit', '-m', `Local version ${N + 1} pre-bump (dev leads public by one)`);
}

// ─── Phase 2: deliver it through the web app ───────────────────────────────

say(`${NL}Phase 2 — deliver it through the web app:`);

if (stranded || liveHasIt) {
  say(liveHasIt ? `  v${N} was already pushed by an earlier run.`
                : `  v${N} was already committed here by an earlier run; only its push is left.`);
} else {
// GitHub serves the new bytes some time after the push; publish-designer-file
// verifies what it fetched, so a stale read would abort it rather than ship the
// wrong file. Wait for the version we just pushed. raw.githubusercontent.com lets
// a copy be reused for up to five minutes (Cache-Control: max-age=300), so wait
// longer than that: a two-minute wait stopped v97 halfway on 29 Oct 2026.
plan(`wait for GitHub to serve keyguard.scad v${N}`);
if (!DRY) {
  let seen = null;
  for (let i = 0; i < 105; i++) {
    try {
      const resp = await fetch(PUBLISHED_SCAD_URL + '?t=' + Date.now(), { cache: 'no-store' });
      if (resp.ok) { seen = versionOf(await resp.text()); if (seen === N) break; }
    } catch { /* transient — keep waiting */ }
    await new Promise(r => setTimeout(r, 4000));
  }
  if (seen !== N) {
    die(`GitHub is still serving v${seen} seven minutes after the push.${NL}`
      + `  The file IS published; only the delivery half is unfinished, so clinicians are`
      + `${NL}  still on the old version. Once v${N} appears on GitHub, finish it with`
      + `${NL}  "finish the keyguard delivery" (node scripts/release-designer.mjs --deliver).`
      + `${NL}  Never with a plain push of this repo: that would carry the held-back work out.`);
  }
}

plan('publish the designer file beside app.html');
node(WEB_ROOT, join(WEB_ROOT, 'scripts', 'publish-designer-file.mjs'));

plan(`commit the v${N} designer file in the web app repo`);
git(WEB_ROOT, 'add', 'latest_scad_version.json');
// The starter openings file the app puts into an empty folder. Published in the
// same act as the keyguard file it belongs to, so a beginner can never be given
// an openings file from a different version of the designer.
git(WEB_ROOT, 'add', 'openings_and_additions.txt');
// The new keyguard file AND the removal of the one it supersedes, as a
// pattern. publish-designer-file.mjs deletes superseded copies from disk;
// staging only the new file by name left each deletion uncommitted, so every
// old copy stayed on the live site (v87 and v88 were found that way,
// 18 Sep 2026). -A on the pattern stages additions and removals, nothing else.
git(WEB_ROOT, 'add', '-A', '--', 'keyguard_v*.scad');
git(WEB_ROOT, 'commit', '-m',
  deliverySubject(N)
  + `${NL}${NL}Clinicians fetch the designer file and its version list from this app's own`
  + `${NL}address, not from GitHub, so this is the push that actually reaches them.`
  + `${NL}${NL}Not an app release: APP_RELEASE, CACHE_NAME, the changelog and`
  + `${NL}latest_app_version.json are untouched. Both files sit outside sw.js's SHELL`
  + `${NL}precache, so a running app fetches them from the network and needs no refresh.`);
}

// ⚠ PUSH ONLY THE DESIGNER COMMIT, never the app's standing pre-bump beneath it.
// Pushing local main as-is carried that pre-bump out with every keyguard version
// (v91, v92): the live app.html then claimed the NEXT release while running this
// one, so About showed a number that did not exist yet, and when that release
// really shipped the app's update check believed it was already current and did
// not refresh (Ken, 3 Oct 2026). So the commit that goes out is rebuilt on top of
// what is live, holding the designer files alone; local main is then re-stacked
// as live + pre-bump, with exactly the files on disk it had before.
plan('PUSH the web app repo — this is the push clinicians actually receive');
plan('  (the designer files alone; the app\'s unreleased pre-bump stays local)');
// The re-stack is built and checked BEFORE the push (28 Dec 2026): it used to come after,
// so a held-back commit it could not handle stopped the run with the version already out
// and the live address never checked. Until the push succeeds nothing here has moved.
if (!DRY) {
  const head  = git(WEB_ROOT, 'rev-parse', 'HEAD');
  const live  = git(WEB_ROOT, 'rev-parse', 'origin/main');
  const D     = liveHasIt ? null : stranded ? stranded.sha : head;
  const others = git(WEB_ROOT, 'rev-list', '--reverse', `${live}..${head}`)
    .split(NL).filter(c => c && c !== D && c !== stranded?.sha);
  const tmpIndex = join(WEB_ROOT, '.git', 'release-designer.index');
  const env = { ...process.env, GIT_INDEX_FILE: tmpIndex };
  // Node stops a command whose output passes 1 MB unless told otherwise, and one sample
  // screenshot in a held-back commit is more than that.
  const big = { cwd: WEB_ROOT, encoding: 'utf8', maxBuffer: 512 * 1024 * 1024 };
  const run = (args, input) => execFileSync('git', args, { ...big, env, input }).trim();
  // A commit's patch, byte for byte. Not through git(), which trims: a patch whose
  // last line is a blank context line (a lone space) loses it and git apply calls
  // it corrupt. That stopped the re-stack after v97 was pushed (29 Oct 2026).
  const patch = c => execFileSync('git', ['diff', '--binary', `${c}^`, c], big);
  // `c` again, on top of `parent`: parent's tree plus this commit's own change.
  const restack = (c, parent) => {
    const changes = patch(c);
    run(['read-tree', parent]);
    if (changes) run(['apply', '--cached', '--binary'], changes);
    return execFileSync('git', ['commit-tree', run(['write-tree']), '-p', parent, '-F', '-'],
      { ...big, input: git(WEB_ROOT, 'log', '-1', '--format=%B', c) }).trim();
  };
  const notPushed = liveHasIt ? '' : ' Nothing was pushed from this repo, so clinicians are still on the old version.';
  let P = live, top = head;
  try {
    if (D) P = restack(D, live);
    // Nothing to move when what is held back already sits on top of what is live.
    if (D || git(WEB_ROOT, 'merge-base', live, head) !== live) {
      top = P;
      for (const c of others) top = restack(c, top);
    }
  } catch (e) {
    die(`re-stacking the held-back commits failed (${String(e.stderr || e.message).trim().split(NL)[0]}).`
      + `${NL} ${notPushed} Local main was left as it was (${head.slice(0, 7)}); tell Ken.`);
  } finally {
    try { unlinkSync(tmpIndex); } catch { /* never created */ }
  }
  // The files on disk must not change, so the re-stacked commits must add up to exactly
  // what is committed here now.
  if (git(WEB_ROOT, 'rev-parse', `${top}^{tree}`) !== git(WEB_ROOT, 'rev-parse', `${head}^{tree}`)) {
    die(`re-stacking the held-back commits came out different from what is here now.`
      + `${NL} ${notPushed} Local main was left as it was (${head.slice(0, 7)}); tell Ken.`);
  }
  if (D) {
    gitPush(WEB_ROOT, `${P}:refs/heads/main`, `v${N} is on GitHub but has not reached clinicians. Once the`
      + ` cause is fixed, say${NL}  "finish the keyguard delivery": it carries on from this push. Never with a`
      + `${NL}  plain push of this repo: that would carry the held-back work out.`);
  }
  if (top !== head) git(WEB_ROOT, 'update-ref', 'refs/heads/main', top, head);
}

// Don't declare the release done on a push alone — that is precisely the mistake
// this command exists to prevent. GitHub Pages serves the new bytes within a few
// minutes; wait and confirm the live address really reports N.
plan(`confirm the live address reports v${N}`);
if (!DRY) {
  let live = null;
  for (let i = 0; i < 45; i++) {
    try {
      const resp = await fetch(LIVE_MANIFEST_URL + '?t=' + Date.now(), { cache: 'no-store' });
      if (resp.ok) { live = (await resp.json()).version; if (live === N) break; }
    } catch { /* transient — keep waiting */ }
    await new Promise(r => setTimeout(r, 20000));
  }
  if (live !== N) {
    die(`both pushes are done, but the live address still reports v${live} after 15 minutes.`
      + `${NL}  Nothing is necessarily broken — GitHub Pages can be slow — but do not tell Ken`
      + `${NL}  the release is out until ${LIVE_MANIFEST_URL} reports v${N}.`);
  }
}

say(`${NL}${DRY ? `Plan only — ${steps.length} steps, nothing changed.`
  : `Done. Keyguard designer v${N} is live and confirmed at that address.`}`);
if (!DRY) {
  say(`Clinicians are offered v${N} the next time they open a project.`);
  say(`The web app itself was not changed or re-released.`);
}
