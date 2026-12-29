"""Builds Documents/Keyguard Designer Quick Reference Card.docx.

One sheet, printed on both sides, to keep beside the computer: the path from measuring
to printing, the presets, the Custom Shapes moves, the exports and where to get help.
Each fact repeats the User Manual, which says more; the two are checked against the same
release of the app (115).

⚠ A generator rewrites the whole document. Once Ken has edited the .docx by hand, the
.docx is the newer copy.

    python scripts/doc-generators/generate-quick-reference.py [output.docx]
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from kg_docstyle import DOCUMENTS, KgDoc, NAVY, GREY  # noqa: E402

OUT = sys.argv[1] if len(sys.argv) > 1 else os.path.join(
    DOCUMENTS, 'Keyguard Designer Quick Reference Card.docx')
UPDATED = 'December 29, 2026'
W = [1.6, 5.7]          # two-column tables across the 7.3-inch measure

d = KgDoc(footer='Keyguard Designer Quick Reference', body_pt=10, margin=0.6)
d.centered('Keyguard Designer Quick Reference', 20, NAVY, bold=True, after=2)
d.centered(f'keyguard.volksswitch.org  |  Chrome or Edge on Windows, Chromebook and Mac  |  '
           f'Last updated {UPDATED}', 9, GREY, after=6)

# ============================== side 1 ==============================
d.h1('From measuring to printing')
d.n("**Measure.** Note the tablet model and the case opening's height, width and corner "
    "radius in mm, or take a photo of the tablet in its case. Take a screenshot of the AAC "
    "app on the tablet, as PNG or JPEG.")
d.n("**Open a project folder.** Click **Open Project…**, choose a folder and allow access. An "
    "empty folder is set up for you when you click **Set it up**. Copy the screenshot into it.")
d.n("**Set up the design.** Set **Skill level** to Intermediate, and fill in Tablet and "
    "Tablet Case; the camera button measures the case from a photo. Click **Design on the "
    "picture**, then **Suggest a layout**, and correct it on your screenshot. **Change "
    "cells** covers, merges or ridges cells. Or type the numbers in App Layout, Bar Info and "
    "Grid Info.")
d.n("**Check it.** In Special Actions and Settings, set **include screenshot** to *yes*, then "
    "click the **Top** view button. Each opening should sit over its button.")
d.n("**Save it.** Click **+** beside the preset box, type a name and press Enter. After that, "
    "**Save preset** keeps your changes. A red * means changes aren't saved yet.")
d.n("**Export and print.** Click **STL**, open the file in your slicer and print it. Try it on "
    "the tablet, adjust and export again.")

d.h1('Presets')
d.table(['Control', 'What it does'], [
    ['Preset box', '▾ lists your designs; Up and Down step through them. Edit the name and press '
     'Enter to rename.'],
    ['+  and  −', 'Save the current settings as a new preset; delete the current preset.'],
    ['Save preset, Reset', 'Save your changes; throw them away and go back to the saved preset.'],
    ['📂  📂+  📥', 'Open another preset file; add the presets from one; save this preset as '
     'its own file, to share.'],
], W, size=9)

d.h1('Looking at the keyguard')
d.table(['Do this', 'To'], [
    ['Drag, scroll, right-drag', 'Turn the keyguard, zoom in on what you point at, slide it across the view.'],
    ['View All, cube buttons', 'Fit it in the view; look from the top, bottom, front, back, left '
     'or right.'],
    ['Show Axes, Show grid', "Show the x, y and z directions; show your printer's build plate "
     '(size: Settings > Grid).'],
    ['Ruler', "Measure between parallel faces or edges, or a curve's radius, in mm and pixels. "
     'Esc stops.'],
    ['Undo, Redo', 'Take back or redo a change to the settings.'],
], W, size=9)

d.h1('Skill levels')
d.table(['Level', 'Shows'], [
    ['Beginner', 'The settings for a basic grid keyguard.'],
    ['Intermediate', 'Adds the screenshot, pixel measurements, more grid settings, mounting and '
     'split keyguards.'],
    # Both sides of the card are full (8 Dec 2026): the ruler and Styles are named here, in
    # one line, rather than in rows of their own, which pushed Help onto a third page.
    ['Advanced', 'Every setting, including frames, cell inserts and engraved text, and the ruler '
     'and Styles.'],
], W, size=9)

d.h1('Help')
d.p("The **?** button has the how-to pages, how-to videos, documents, known issues, the Custom "
    "Shapes moves, Check my setup and Report a problem. The User Manual covers each step in full. Questions go to "
    "ken@volksswitch.org.")

# ============================== side 2 ==============================
d.h1('Custom Shapes, by eye').paragraph_format.page_break_before = True
d.p("Click **Custom Shapes** in the toolbar. On the **by eye** tab, choose a shape, then click "
    "Add. On a Mac, use Command for Ctrl.")
d.table(['Move', 'What it does'], [
    ['Rectangle, Circle, Bump', 'Then click the keyguard: an opening 10 mm across, or a bump 4 mm '
     'across, centered there.'],
    ['Ridge', 'Then click the keyguard for a 10 mm ridge, or drag to draw one, in steps of 45°.'],
    ['Support', 'Then click the keyguard for a 10 mm support, or drag one across an opening, '
     'across or up and down.'],
    ['Rounded corner', 'Square corners are ringed. Click one to round it by 2 mm, or drag from '
     'it along an edge.'],
    ['Click, Shift-click', 'Select one; add another to the selection.'],
    ['Drag', 'Move what you drag. Dragging anywhere else turns the keyguard.'],
    ['Shift + drag', 'Keep to a straight line.'],
    ['Ctrl + drag', 'Leave a copy behind and drag the copy.'],
    ['Snap, Alt + drag', 'Tick Snap to line shapes up, even before you click, with the screen, grid, lines between cells, other openings and the edges '
     'where a keyguard meets its frame; '
     'a label names the line. Alt places one freely.'],
    ['Arrow keys', 'Nudge 1 mm. Hold Shift for 10 mm.'],
    ['Handles, yellow dot', "Resize (Shift keeps the shape, Ctrl the center; a circle's side "
     'handle makes a hot dog); round corners.'],
    ['Delete, Ctrl+Z', 'Remove the selection; take back the last change; Ctrl+Y puts it back.'],
    ['Esc', 'Let go of the selection, or close Custom Shapes.'],
    ['Save, then Save preset', 'Save puts the openings in the design. Save preset keeps the '
     'design.'],
], W, size=9)
d.p("The **pixels or millimeters** tab lists the same openings as numbers, plus case openings, "
    "which are measured in millimeters from the lower-left corner of the case opening.")

d.h1('Exports')
d.table(['Button', 'Gives you'], [
    ['STL', 'A 3D file for your slicer. To check the case size first, set generate to case '
     'opening test.'],
    ['SVG', 'A flat drawing for a laser cutter. Set the type of keyguard to Laser-Cut first.'],
    ['PNG', 'A picture of the 3D view.'],
], W, size=9)

d.h1('When something goes wrong')
d.table(['If', 'Then'], [
    ['The keyguard stops updating', 'Settings > Troubleshooting, **Reload the app**, then open '
     'the project again. Your design is safe.'],
    ['It looks wrong', 'Read the Console below the 3D view. It usually names the setting.'],
    ["The openings don't line up", 'Check the bar heights, that only one App Layout section is '
     'filled in, and the case opening.'],
    ['Something is blocked', 'Click **?**, then **Check my setup**. It says what to ask IT for.'],
    ["It isn't a known issue", 'Click **?**, then **Report a problem**. You read the report '
     'before you send it.'],
], W, size=9)

# Word keeps an empty paragraph after the last table. Make it 1 pt so that, when the card
# fills page 2 exactly, it cannot spill onto a blank third page (20 Nov 2026, release 126).
from docx.shared import Pt  # noqa: E402
from docx.enum.text import WD_LINE_SPACING  # noqa: E402
_tail = d.doc.add_paragraph()
_tail.paragraph_format.space_before = Pt(0)
_tail.paragraph_format.space_after = Pt(0)
_tail.paragraph_format.line_spacing_rule = WD_LINE_SPACING.EXACTLY
_tail.paragraph_format.line_spacing = Pt(1)
_tail.add_run().font.size = Pt(1)

d.save(OUT)
print('saved', OUT)
