---
name: sync-docs
description: The "sync docs" procedure for the Keyguard Designer's published documents (User Manual, Quick Reference Card, IT Request Letter, Keyguard Data Form, Security Overview). Use whenever Ken says "sync docs", or a document on volksswitch.org has to catch up with the app.
---

# "sync docs": bring the documents in line with the app, and publish what changed

Ken, 27 Oct 2026. Moved here from the project's root CLAUDE.md on 30 Oct 2026 (Ken's
/doctor cleanup); the trigger-phrase table there still lists the phrase and points here.

The documents are the five in `scripts/wordpress/documents.json`: User Manual, Quick
Reference Card, IT Request Letter, Keyguard Data Form, and the Security Overview (for IT),
which is built from `SECURITY.md` and has been a standard step here since 30 Oct 2026 (Ken:
"update the documents, create PDFs as appropriate, and upload them (including the security
document)"). (The Product Overview came off the
documents page on 30 Oct 2026 at Ken's request; its .docx stays in `Documents/`, unpublished.) The data form and the IT
letter are published as PDFs you can type into (made by `scripts/doc-generators/fillable_form.py`),
each with its Word file linked beside it ("fillable" and "word" in the list; 30 Oct 2026).
Video 2.4 is made from the data form's pictures, so after changing the form run
`python scripts/doc-generators/data-form-pictures.py`, and "sync videos" re-makes 2.4.

⚠ **Never regenerate a document from `scripts/doc-generators/`:** Ken edits the Word files,
and the manual's contents are filled in by Word. Every change is a surgical edit to the
.docx (Conversant's `docx_safe`), mirrored in its generator so the two don't drift. Every
step backs a document up to `Documents/Doc Backups/` before changing it.

## The seven steps, in order

1. **Text:** read `CHANGELOG.md` since each document's "Last updated" date and correct what
   the app now does differently.
2. **The manual's pictures:** `node scripts/doc-generators/capture-manual-figures.mjs http://localhost:8077`,
   the same with `https://keyguard.volksswitch.org --only um-check.png` and again with
   `--only um-screen.png` (Figure 1's Console names the release, and this folder's copy is
   pre-bumped to one nobody has yet; 3 Dec 2026),
   `python scripts/doc-generators/label-manual-figures.py`,
   `python scripts/doc-generators/update-manual-figures.py --apply` (each picture found by
   its caption). The photo in the figure of Case opening from a photo is a drawing, made by
   `scripts/doc-generators/draw-case-photo.py`, so that nobody's own photo is published. The first needs the `kgweb-live` preview server running on port 8077.
3. **Video links:** `python scripts/video/add-manual-links.py --apply` (a new video needs its
   section in that script's list first).
4. Put today's date in the "Last updated" line of each document that changed (for the
   security overview, the `_Last updated:_` line of `SECURITY.md`, which should already
   have moved with the app change it describes), then
   `powershell -NoProfile -ExecutionPolicy Bypass -File scripts/doc-generators/update-toc.ps1 <each changed .docx>`.
5. `python scripts/wordpress/publish-documents.py --apply` - PDFs through Word, uploaded, for
   only the documents whose date changed. To do one or a few: `--only "<name>"`, repeated or
   comma-separated, matched against file names and titles (`--only manual --only security`);
   add `--force` for a second change the same day. For the security overview it builds
   `SECURITY.docx` and `SECURITY.pdf` from the markdown, puts the PDF at the address it has
   always had (it is in the IT letter and in IT departments' hands), and says **REPLACED, and
   confirmed live**. Nobody has to be signed in (Ken, 3 Dec 2026). It deletes the old file and
   uploads the new one into the same month's folder, seconds apart, after a rehearsal with a
   throwaway file; `replace_in_place` in `scripts/wordpress/wp.py` says how.
   - **"STOPPED, nothing replaced"**: the rehearsal failed and the live file is untouched. Ask Ken
     to sign in to WordPress in Chrome as "Claude" (Claude never types a password), then open that
     media item (`mediaId` in `documents.json`) → Replace Media (the **enable-media-replace** panel,
     not the Folders one) → attach `SECURITY.pdf` → **Just replace the file** → Replace, and run
     this step again to confirm.
   - **"IS EMPTY NOW"**: run this step again at once. It puts the file back.
6. `python scripts/wordpress/check-links.py`.
7. Tell Ken which documents went up, and which old copies step 5 deleted. **Old copies are
   deleted, not left for Ken (20 Nov 2026: "do the same for old document copies").** Every
   PDF or Word copy step 5 replaces is recorded in `documents.json`'s `oldCopies` and
   deleted at the end of the run, once the page points at the new files; each is checked
   first (the id still holds the recorded address, and the page isn't using it). Report any
   "NOT DELETED" line to Ken: that copy stays on the list and is tried again next run.

## ⚠ Give OneDrive a few minutes before Word opens a .docx you just saved (30 Oct 2026)

Twice that day a hidden Word, started to export or check a .docx saved only a moment before,
hung where nobody could see it, while OneDrive was still uploading the file; afterwards that
one file refused to open in Word ("Command failed") until it settled, while a renamed copy
opened at once. Measured: the Quick Reference Card opened ten minutes later; the IT letter
about an hour later, once the stuck Words were closed (Ken approved closing them). So after a
surgical edit, do the other steps first and export last, and run any Word check in a
time-limited background job. A stuck Word is one started with `/Automation`; ask Ken before
closing one.
