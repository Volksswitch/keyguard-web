"""Builds Documents/Keyguard Designer User Manual.docx.

One manual for Chrome and Edge on Windows, Chromebook and Mac. It follows a clinician's
path from opening the app to a printed keyguard, then covers each part of the app.
Every control it names was read from app.html (release 115) and the running app; the
figures are screenshots of the real app, captured by capture-manual-figures.mjs and
labeled by label-manual-figures.py.

⚠ A generator rewrites the whole document. Once Ken has edited the .docx by hand, the
.docx is the newer copy: edit it directly, or fold his changes back in here first.

    python scripts/doc-generators/generate-user-manual.py [output.docx]
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from kg_docstyle import DOCUMENTS, HERE, KgDoc, GREY  # noqa: E402

OUT = sys.argv[1] if len(sys.argv) > 1 else os.path.join(
    DOCUMENTS, 'Keyguard Designer User Manual.docx')
FIG = os.path.join(HERE, 'figures')
UPDATED = 'December 29, 2026'
O_A_PAGE = ('https://volksswitch.org/index.php/volks-devices/customizable-3d-printable-keyguard-for-'
            'grid-based-free-form-and-hybrid-aac-apps-on-tablets/specifying-a-keyguard-for-a-free-form-'
            'or-hybrid-aac-app/putting-instructions-in-the-o_a-file/')



def fig(name, caption, width=6.0):
    path = os.path.join(FIG, name)
    if os.path.exists(path):
        d.figure(path, caption, width)
    else:                                   # a figure not captured yet still shows where it goes
        d.callout(f'Figure to come: {caption}', label='Figure')


d = KgDoc(footer='Keyguard Designer User Manual')
d.title_block('Keyguard Designer', 'User Manual',
              f'For Chrome and Edge on Windows, Chromebook and Mac  |  Volksswitch.org  |  '
              f'Last updated {UPDATED}')
d.contents('1-2')

# =====================================================================
d.h1('1.  Introduction').paragraph_format.page_break_before = True
d.p("The Keyguard Designer is a free web app for designing keyguards: plastic plates that sit "
    "over a tablet's screen, with an opening over each button of an AAC app. You design the "
    "keyguard in Chrome or Edge, then print it on a 3D printer or cut it on a laser cutter.")
d.p("This manual takes you from opening the app to a printed keyguard. Section 4 walks through "
    "a first keyguard from start to finish. The sections after it cover each part of the app, "
    "and you can read them as you need them.")
d.p("Measuring the tablet, printing and mounting are covered in more depth on the Keyguard "
    "Designer pages at volksswitch.org. This manual points to them where they help.")

# =====================================================================
d.h1('2.  What You Need')
d.h2('2.1  A computer and a browser')
d.p("You need a Windows PC, a Chromebook or a Mac with **Google Chrome** or **Microsoft Edge**.")
d.p("The app doesn't work in Safari or Firefox, or on an iPad or Android tablet. It reads and "
    "saves your files in a folder you choose, and only Chrome and Edge let a web page do that. "
    "On a Mac, Safari is the browser that opens links by default, so open Chrome or Edge "
    "yourself and type the address there.")
d.h2('2.2  A way to make the keyguard')
d.p("The app designs the keyguard. To make it you need one of these:")
d.b("**A 3D printer** and its slicing program, such as PrusaSlicer, Bambu Studio, Orca Slicer "
    "or Cura.")
d.b("**A laser cutter**, for a keyguard cut from a flat sheet of acrylic.")
d.b("**Someone who has one.** A colleague, a school's STEM program or a library makerspace can "
    "print from the file you export.")
d.h2("2.3  The tablet's details")
d.p("Every keyguard starts from four things. The keyguard data form on volksswitch.org helps "
    "you collect them.")
d.b("**The tablet's model,** such as iPad 9th generation.")
d.b("**The case, if there is one,** and the height, width and corner radius of its opening, "
    "in millimeters. The app can measure the opening from a photo of the tablet in its case "
    "(Section 5.6).")
d.b("**A screenshot of the AAC app,** taken on the tablet itself with the app showing the page "
    "the keyguard is for. Save it as a PNG or JPEG file.")
d.b("**How the keyguard will attach:** inside the case opening, with microsuction tape, with "
    "slide-in tabs, with posts, and so on.")
d.h2('2.4  On a school or hospital computer')
d.p("You don't need administrator rights, because nothing is installed. If your network blocks "
    "the app, your IT department needs to allow one address: keyguard.volksswitch.org.")
d.p("Volksswitch provides a one-page letter you can forward to IT, and a security overview for "
    "IT reviewers. If the app opens but something doesn't work, **Check my setup** (Section 13.2) "
    "says what's blocked and what to ask IT for.")

# =====================================================================
d.h1('3.  Getting Started')
d.h2('3.1  Opening the app')
d.p("Go to **keyguard.volksswitch.org** in Chrome or Edge. There's no account to create and "
    "nothing to sign in to. The first time, the app takes a few seconds to load.")
d.h2('3.2  Installing it as an app')
d.p("You can keep using the app in a browser tab, but it's easier to use if you install it. It then opens in "
    "its own window, without tabs or an address bar, and has its own icon in the Start menu, "
    "the Dock or the shelf.")
d.p("To install it, look for the install icon at the right end of the address bar. If it isn't "
    "there, open the browser's menu and look for **Install**. Installing doesn't need "
    "administrator rights, and the installed app is the same app with the same web address.")
d.h2('3.3  Starting a project')
d.p("A **project folder** is a folder on your computer that holds your keyguard work: the "
    "keyguard designer file, your saved designs, the openings-and-additions file and your "
    "screenshots. One project folder can hold the designs for all of your students, so you "
    "don't need a new folder for each keyguard.")
d.n("**Make a new, empty folder** somewhere you'll find it again, such as Documents. Call it "
    "something like *keyguard design*.  If you've already been designing keyguards with "
    "OpenSCAD, you can use the same folder for the web app along with all the designs you've "
    "already created.")
d.n("In the app, click **Open Project…** at the top right of the Customizer. Your browser's "
    "folder picker opens.")
d.n("Choose the new folder and click **Select Folder**. The label varies a little between "
    "browsers.")
d.n("The browser asks whether the site may view and edit files in the folder. Allow it. The "
    "wording varies: **Edit files**, **Allow** or **Allow on every visit**. Choose **Allow on "
    "every visit** when it's offered, and the browser stops asking after that.  The app only adds "
    "files; it never replaces one that's already in the folder. The folder name appears in the "
    "question, so you can catch a folder chosen by mistake and click **Cancel**.")
d.n("If this is a new folder, the app says **This folder has no keyguard designer file** and offers to set it up. Click "
    "**Set it up**. The app puts the current keyguard designer file and a starter "
    "openings-and-additions file into the folder, and opens the project.")
d.n("Copy your screenshot into the folder. The app notices it within a few seconds.")
d.callout("Keep a copy of your project folder somewhere safe, such as a cloud drive or a USB "
          "stick. Your designs live only in that folder.")
d.h2('3.4  Opening a project you already have')
d.p("The app remembers the last folder you opened. When you come back, the Customizer says "
    "*last folder: keyguard design* (or the name of the folder you created). Click **Open "
    "Project…**, allow access if the browser asks, and the project opens without first showing "
    "the folder picker.")
d.p("The app remembers your last eight project folders. Most people will only have one.  With no project open, the box below "
    "**Open Project…** lists them; click one to open it. To open a folder that isn’t listed, or "
    "one the app can’t open, click **Pick a different folder…** at the bottom of the list. "
    "With a project open, the button reads "
    "**Change Project…** and lists your other folders, plus an option to pick a different one.")
d.p("A folder you made for OpenSCAD works too. The app reads and writes the same files, so your "
    "saved designs appear in the preset list.")
d.h2('3.5  The screen')
d.p("The app's window has four parts.")
fig('um-screen-labeled.png', 'Figure 1. The app with a project open. 1 the 3D view, 2 the toolbar, '
    '3 the Customizer, 4 the Console.', 6.5)
d.n("**The 3D view** shows the keyguard. Drag to turn it, scroll to zoom in on what you point at and right-drag to slide "
    "it. It redraws about half a second after you change a setting in the Customizer.")
d.n("**The toolbar** runs along the bottom of the 3D view. Section 9.2 lists its buttons.")
d.n("**The Customizer** on the right lists the settings that make up the design, with the "
    "project and preset controls above them.")
d.n("**The Console** below the 3D view keeps a running record of what the app is doing. You don't "
    "need to watch it, but it explains what went wrong when something does.")

# =====================================================================
d.h1('4.  Your First Keyguard')
d.p("This section builds a keyguard for a grid app from start to finish. It uses an iPad in a "
    "case, with a 6-row, 7-column page of an AAC app. Your numbers will differ; the steps are "
    "the same.")
d.h2('4.1  Start from the design default values')
d.p("When a new project opens, the preset box at the top of the Customizer shows **design default "
    "values**: a 3 by 4 grid keyguard for an iPad 9th generation. These are just a set of defaults, "
    "not a blank slate. A project with saved designs opens on the first design in the preset list instead; "
    "choose design default values from the preset list to start from them.")
d.p("Set the **Skill level** below the preset box to **Intermediate**. *Beginner shows fewer "
    "settings, but it also hides the screenshot and the pixel measurements, which this walkthrough uses.*")
d.h2('4.2  Choose the tablet and the case')
d.p("Click a section's name to open it. In **Tablet**, choose the tablet model and the "
    "orientation the student uses, portrait or landscape.")
d.p("In **Tablet Case**, enter the height and width of the case opening and the radius of its "
    "corners, in millimeters. If the tablet has no case, set **have a case** to *no*. The app can "
    "also fill these in from a photo of the tablet in its case (Section 5.6).")
d.h2("4.3  Describe the app's layout")
d.p("An AAC app usually has bars across the top of the screen: a status bar, a message bar that "
    "shows what has been said, and a command bar of controls. The keyguard designer needs to know how "
    "tall each one is, so the grid starts below or above them.")
d.p("The quickest way to describe the layout is on your screenshot: **Design on the picture** "
    "(Section 5.5) fills in the bars, the rows and columns, the size of the openings and the padding "
    "for you. To type the numbers yourself:")
d.n("In **App Layout in px** or **App Layout in mm**, enter the height of each bar. Fill in one "
    "and leave the other at 0: if any number in App Layout in px is above 0, the millimeter "
    "numbers are ignored.")
d.n("In **Bar Info**, choose which bars get an opening. A message bar usually does, so the "
    "student can tap it to speak the message.")
d.n("In **Grid Info**, enter the number of rows and columns. If you give the openings' size in "
    "pixels, set their size in millimeters to 0, or the millimeter size is used instead.")
d.p("The 3D view redraws after each change.")
d.p("If the bar heights can't be right, a message in the 3D view says which numbers to look at. In "
    "App Layout in px, a number still at 0, such as a lower bar you haven't come to yet, can make "
    "every opening disappear, and the message offers to fill it in.")
d.p("None of this depends on the unit of measure for the screen. That setting is only for "
    "openings placed by number in the Custom Shapes window or the openings_and_additions.txt "
    "file (Section 7.2).")
d.h2('4.4  Check it against the screenshot')
d.p("In Special Actions and Settings, set **include screenshot** to *yes*. The screenshot "
    "appears beneath the keyguard, so you "
    "can see whether each opening sits over its button. Click the **Top** view button in the "
    "toolbar to look straight down at it.")
fig('um-underlay.png', 'Figure 2. The keyguard over the screenshot, seen from the top.', 5.5)
d.p("If the openings drift away from the buttons across the screen, check the bar heights, and "
    "that only one of App Layout in px and App Layout in mm is filled in. If the whole grid is shifted, check the case opening. If you have "
    "more than one screenshot in the folder, the app shows one that fits the selected tablet, and "
    "a picker in the 3D view lets you choose another.")
d.h2('4.5  Save the design')
d.p("A red asterisk beside the preset box means you have changes that aren't saved. To keep the "
    "design under its own name:")
d.n("Click **+** beside the preset box.")
d.n("Type a name, such as the app and page the keyguard is for, and press Enter.")
d.p("The new preset holds every setting you've made. Section 6 covers presets in full.")
d.h2('4.6  Export and print')
d.n("Click **STL** in the toolbar. A Save As box opens in the project folder, with the preset's "
    "name filled in. Click **Save**.")
d.n("Open the STL file in your slicer and print it with the back of the keyguard on the build "
    "plate. Where the outer edge hangs over the plate, as it does with a sloped edge, raised tabs "
    "or a small shelf, the designer adds its own thin supports, called print fins, so leave your "
    "slicer's supports turned off. When the print is done, pull the fins away; pliers help. To "
    "print face down instead, for a smoother top, first set add print fins, in Keyguard Basics, "
    "to no. The page Printing Your Keyguard on Its Face, on volksswitch.org, says when that works. "
    "Print fins need version 110 or later of the keyguard designer file.")
d.n("Try the keyguard on the tablet. Note what to change, change those settings, save the "
    "preset and export again. Most keyguards take a couple of tries.")
d.h2("4.7  Designing for a tablet you don't have")
d.p("The best way to design for a tablet you can't get hold of is to ask someone who has it for a "
    "screenshot of each page that needs a keyguard. Until you have one, a screenshot from another "
    "tablet can stand in for it, as long as the two screens are nearly the same size and shape. A "
    "screenshot from an iPad 11th generation, for example, can stand in for one from an iPad Pro "
    "11-inch.")
d.n("On the tablet you have, set the AAC app up as the student has it: the same page set, the same "
    "number of buttons, the same settings and the same orientation. Take the screenshot.")
d.n("In the Customizer, choose the tablet the keyguard will sit on, not the one you have. Use the "
    "measurements of the student's own case. If someone can send you a photo of the tablet in its case, "
    "the app can measure the case opening from that (Section 5.6).")
d.n("Copy the screenshot into your project folder and set **include screenshot** to *yes*. The app sees "
    "that it came from another tablet and asks whether you're designing for a tablet you don't have. "
    "Click **Yes, make a copy that fits**.")
d.n("Design as usual. If you read positions in pixels, read them from the copy, not from the original.")
d.n("Before you print, get a real screenshot from the student's tablet, copy it into the folder, choose "
    "it in the picker in the 3D view, and check every opening against it.")
d.p("The copy is saved in your project folder. Its name says *stand-in for* and the tablet, and your "
    "original isn't changed. The next time you open the project, the app shows the copy again, or a real "
    "screenshot from the student's tablet once the folder has one.")
d.p("A stand-in can mislead you in two ways, which is why the last step matters:")
d.b("**The AAC app may not stretch the way the picture did.** A grid of buttons usually grows to fill a "
    "larger screen, but toolbars, icons and the gaps between them often stay the same size. A button "
    "in a toolbar can be a millimeter or more from where the stretched picture shows it.")
d.b("**The AAC app may be laid out differently on the other tablet.** A developer can move, add or remove "
    "buttons on a larger screen, and nothing on the tablet you have will show it.")
d.p("The app offers a copy only when the two screens are nearly the same size and shape. An iPad 9th "
    "generation is a different shape from an iPad Pro 11-inch, so its screenshot can't stand in for one.")
d.p("If the keyguard will sit on the tablet you have, click **No, I'll change the tablet** and choose that "
    "one. With a slightly larger tablet selected, the openings near the edges of the screen end up a "
    "millimeter or more out of place.")

# =====================================================================
d.h1('5.  The Customizer')
d.h2('5.1  Sections and settings')
d.p("The Customizer groups the settings into sections. Click a section's name to open or close "
    "it. Each setting has a name, a box, list, or slider, and sometimes a short gray note.")
d.p("The settings come from the keyguard designer file, so a newer version of that file can "
    "add settings not listed here. At the Advanced skill level the Customizer shows these sections:")
d.table(['Section', 'What it covers'], [
    ['Keyguard Basics', '3D-printed or laser-cut, thickness, built-in print supports, and what to make: '
     'the keyguard, half of a split keyguard, a clip, or a case opening test'],
    ['Tablet', 'The tablet model, its orientation, and openings for the home button and camera'],
    ['Tablet Case', 'Whether there is a case, and the size and corners of its opening'],
    ['App Layout in px, App Layout in mm', "The heights of the app's bars, in pixels or millimeters"],
    ['Keyguard Inset Info', 'For an app that has been shrunk to leave a border around it on the screen'],
    ['Bar Info', 'Which bars get an opening, and the slope and corners of those openings'],
    ['Grid Info', 'Rows and columns, cell size and shape, covered and merged cells, ridges and '
     'slopes'],
    ['Grid Special Settings', 'Padding around the grid, and other adjustments to it'],
    ['Mounting Method', 'How the keyguard attaches, with a section of details for the method you '
     'choose'],
    ['Keyguard Frame Info', 'A frame that stays on the case while keyguards snap in and out'],
    ['Split Keyguard Info', 'Splitting a keyguard that is too big for the printer'],
    ['Sloped Keyguard Edge Info', 'A sloped outer edge'],
    ['Engraved/Embossed Text', 'Text and braille on the keyguard'],
    ['Cell Inserts', 'Inserts that fit into cell openings'],
    ['Free-form and Hybrid Keyguard Openings', 'The unit of measure and starting corner for '
     'openings placed by number in the Custom Shapes window or the openings_and_additions.txt '
     'file'],
    ['Special Actions and Settings', 'The screenshot, edge chamfers, sizes for tablets not on '
     'the list, test prints of the first two layers, and the Custom Shapes data'],
], [2.2, 4.3], size=10)
d.h2('5.2  Skill levels')
d.p("The skill level decides how many settings the Customizer shows. Change it with the "
    "**Skill level** list below the preset box, or in Settings > General.")
d.b("**Beginner:** the settings for a basic grid keyguard.")
d.b("**Intermediate:** adds pixel measurements, more grid settings, mounting and split "
    "keyguards, and the Design on the picture, Case opening from a photo and Custom Shapes buttons.")
d.b("**Advanced:** every setting, including frames, cell inserts and engraved text, and the "
    "ruler and Styles buttons.")
d.p("A lower level hides settings without changing them, so a design made at Advanced keeps all "
    "its values when you switch to Beginner. At Beginner the screenshot and "
    "the pixel measurements are hidden, which is why Section 4 uses Intermediate.  You decide what "
    "your skill level is and set the value for yourself.")
d.h2('5.3  Undo and redo')
d.p("The curved arrows near the right end of the toolbar undo and redo changes to the settings. "
    "They work until you choose another preset or close the app.")
d.h2('5.4  Styles')
d.p("A style is a set of settings saved by name, so you can copy them onto another design in one "
    "step. At the Advanced skill level, the Styles button in the toolbar opens the Styles window, "
    "which you can leave open while you work. There are two kinds of style:")
d.b("**Tablet and App:** what is the same for one AAC app on one tablet, such as TouchChat on an "
    "iPad 10.")
d.b("**Tablet and Case:** what is the same for one case on one tablet.")
d.b("**To apply a style,** choose it in its list and click Apply, the paint can beside it. Each list is "
    "applied on its own. The settings are copied exactly as they were saved, and Undo takes them "
    "back. Click Save preset to keep them.")
d.b("**To make a style,** open a design whose settings are right, choose the kind, type a name, "
    "and click Save Style.")
d.b("**To rename a style,** type the new name in its box and press Enter, as you rename a "
    "preset. Delete, the trash can, removes the style.")
d.b("**To refresh a style,** open a design whose settings are right, choose the style, and click "
    "Refresh, the circling arrows. The style's settings are replaced with the design's, as they "
    "are now, and it keeps its name. It asks first, and designs the style was applied to before "
    "keep their settings.")
d.b("**Import Styles…** adds the styles saved in another project folder. A style with the same "
    "name as a different one you already have gets a number, such as EVA case (1).")
d.p("Styles are kept in the project folder, in a file named keyguard-styles.json, so every design "
    "in the folder can use them. Saving, renaming, applying, refreshing and deleting a style are each "
    "recorded in the Console.")
# The two lists below are what "apply style config" prints from style-config.txt.
d.p("A Tablet and App style holds these settings:")
d.b("**Tablet:** type of tablet and orientation.")
d.b("**App Layout in px, App Layout in mm and Bar Info:** all their settings.")
d.b("**Keyguard Inset Info:** all but hide app region.")
d.b("**Grid Info:** cell shape.")
d.b("**Grid Special Settings:** cell edge slope, height of ridge, thickness of ridge, cell top "
    "edge slope, cell bottom edge slope, and the top, bottom, left and right padding.")
d.b("**Split Keyguard Info:** all but show split line.")
d.b("**Free-form and Hybrid Keyguard Openings:** unit of measure for screen and starting corner "
    "for screen measurements.")
d.b("**Special Actions and Settings:** other tablet general sizes, other tablet pixel sizes and "
    "my screen openings.")
d.p("A Tablet and Case style holds these:")
d.b("**Keyguard Basics:** keyguard thickness and screen area thickness.")
d.b("**Tablet:** type of tablet, expose home button, home button edge slope, expose camera, "
    "rotate tablet 180 degrees, add symmetric openings and expose ambient light sensors.")
d.b("**Tablet Case, Mounting Method, Velcro Info, Clip-on Straps Info, Posts Info, Shelf Info, "
    "Slide-in Tabs Info, Raised Tabs Info and Sloped Keyguard Edge Info:** all their settings.")
d.b("**Keyguard Frame Info:** all but show keyguard with frame and rotate keyguard on posts.")
d.b("**Special Actions and Settings:** the four unequal side settings, other tablet general "
    "sizes, other tablet pixel sizes, my case openings, my case additions and my tablet openings.")
d.p("Neither kind holds the grid's rows, columns and cell sizes, covered or merged cells, or "
    "anything written in openings_and_additions.txt, because those belong to one layout of the app.")
d.h2('5.5  Design on the picture')
d.p("Design on the picture is a quick way to fill in the app's layout. Your screenshot fills the "
    "window with the keyguard drawn over it, and what you do there with the mouse fills in the "
    "Customizer for you, with no pixels to measure. It needs a screenshot in the project folder, "
    "and your type of tablet chosen in the Customizer.")
d.p("At the Intermediate and Advanced skill levels, click the **Design on the picture** "
    "button in the toolbar, just right of the camera button. The picture covers the 3D view "
    "and the Console, and the Customizer stays beside it. Click **Done** to close the picture "
    "and see the keyguard in 3D. Roll the mouse wheel to zoom in on what you point at, and "
    "drag with the right mouse button to move around.")
d.p("Each time you do something on the picture, the settings it changed turn **blue** in the "
    "Customizer, so you can see where your work went. They stay blue until your next change; "
    "Undo and Redo mark what they changed in the same way. If a setting is in a closed "
    "section, the section's heading turns blue instead: click it to see the setting.")
d.h3('Suggesting a layout')
d.p("Click **Suggest a layout**, the big blue button. It's the best place to start. The app "
    "reads your screenshot and fills in a starting layout: the bars, the rows and columns, "
    "merged buttons, padding, and openings for buttons outside the grid. Check it against the "
    "picture and change anything that isn't right. If it finds no clear grid of buttons, it "
    "says so and changes nothing.")
d.p("Two things are left to you. It opens the whole of a command bar, even if you want only the "
    "buttons at its ends, and it never suggests covering a cell.")
d.h3('Setting the layout by hand')
d.p("There are four steps: Bars, Rows and Columns, Cell Openings, and Change Cells. The first "
    "three set the layout. Use them to correct a suggested layout or to start your own.")
d.p("The steps are named across the top. The first time, click **Next** to go through them in "
    "order; **Back** goes back one. When you return to change something, click the name of "
    "its step to go straight there.")
fig('um-picture.png', 'Figure 3. Design on the picture, at its second step. The red lines sit on '
    'the outside edges of the outer buttons.', 5.5)
d.n("**Bars.** Drag the lines onto the edges of your app's bars, starting at the top; each "
    "line has a handle on the right, with its number. Leave a line where it is if your app "
    "doesn't have that bar. On the left, each bar has a card with its name, level with the "
    "bar. Tick **Leave open** on the card of each bar that should have an opening.")
d.n("**Rows and Columns.** Choose how many of each. Then drag the red lines onto the outside "
    "edges of the outer buttons, leaving out any buttons that aren't part of the grid. The blue "
    "lines should run down the middle of the spaces between the buttons; if they don't, check the "
    "number of rows and columns, or drag one. The app works out the padding for you. Padding can "
    "be a negative number, when the spaces between the buttons are wide.")
d.n("**Cell Openings.** Drag the edge of any opening to size them all. For a button outside the "
    "grid, drag across it to give it an opening of its own. Click one of those to change or "
    "remove it.")
d.h3('Changing cells')
d.p("Go to the fourth step, **Change Cells**. Then click a cell, or drag across several; "
    "Shift-click adds a cell to the ones you've chosen. There are no cell numbers to work "
    "out. Choose what to do with them:")
d.b("**Cover** leaves the cell with no opening. **Uncover** brings it back.")
d.b("**Merge** turns cells that make a rectangle into one opening. **Unmerge** separates them "
    "again.")
d.b("**Add ridge** puts a raised ridge around the cell, to find by touch. **Remove ridge** takes "
    "it away.")
d.p("**Undo** takes back one step at a time, and **Start over** clears what you've set so you can "
    "begin again. The design isn't saved until you click Save preset.")
d.p("The picture doesn't show everything. Ridges, supports, bumps and rounded corners made in "
    "Custom Shapes, engraved text, and anything in the openings_and_additions.txt file appear "
    "only in the 3D view.")
d.h2('5.6  Case opening from a photo')
d.p("The app can measure the opening in the case, with its corners and cut-outs, from a photo"
    " of the tablet in its case. It knows the size of the tablet's screen, so the screen is "
    "its ruler. Choose your type of tablet in the Customizer first.")
d.p("At the Intermediate and Advanced skill levels, click the **Case opening from a photo** "
    "button in the toolbar, the camera just left of Design on the picture. Each change you "
    "make on the photo goes straight into the Customizer. Click **Done** to close the photo "
    "and see the keyguard in 3D. **Cancel** closes it too, but puts every setting back as it "
    "was before you opened the photo.")
d.p("Each time you do something on the photo, the settings it changed turn **blue** in the "
    "Customizer, so you can see where your work went. They stay blue until your next change; "
    "Undo and Redo mark what they changed in the same way. If a setting is in a closed "
    "section, the section's heading turns blue instead: click it to see the setting. A tab or "
    "a notch goes into my case additions, which only the Advanced skill level shows.")
d.h3('Taking the photo')
d.n("Put the tablet in its case, and show a bright, light page on it.")
d.n("Hold your phone flat, about a foot above the middle of the screen. Leave the flash off, "
    "and take a photo with the whole case opening in it.")
d.n("Bring the photo to this computer. Photos from an iPhone or iPad (HEIC) open as they are.")
d.p("The photo is read on your computer. It isn't sent anywhere, and the app doesn't keep it.")
d.p("A picture of the case from a store's website works too. If it was squeezed or widened, "
    "the app stretches it until the screen has the right shape for your tablet, and tells you "
    "by how much in a message with a red border. Stop and check your type of tablet when you "
    "see it, because a wrong tablet makes every measurement wrong. A store's picture may not "
    "match the real case exactly, so print a case opening test before you print the keyguard.")
d.h3('Marking the case opening')
d.p("Click **Choose a photo…** and pick the photo. If the app asks where the picture came "
    "from, click the answer that fits. The app straightens the photo and puts a yellow "
    "rectangle on the edges of the screen. There are two steps, Case Opening and Corners, "
    "Tabs and Notches, named across the top. **Next** and **Back** go through them in order, "
    "and clicking a step's name goes straight to it.")
d.n("Click **Suggest the case opening**, then check all four sides. Or slide each side of the "
    "rectangle out yourself, to the edge of the case opening, where you stop seeing the "
    "tablet and start seeing the case. Leave out any cut-outs.")
d.n("If the case has a built-in screen protector with a stiff plastic border, tick the box "
    "that says so. That border is thinner than the edge of a molded case, and the app allows "
    "for the difference.")
d.n("Click **Next**. It turns on once the case opening is set.")
d.p("If the rectangle didn't start on the edges of the screen, click **Fix the screen…** and "
    "drag the red dots to the screen's corners. Zoom in to place a side closely: roll the "
    "mouse wheel to zoom in on what you point at, and drag with the right mouse button to "
    "move around.")
d.p("If a store's picture shows more of the tablet on one side of the opening than on the "
    "other, the app asks whether the real case is like that. It sets the unequal side of the "
    "case opening only if you say yes.")
d.h3('Corners, tabs and notches')
fig('um-photo.png', "Figure 4. Case opening from a photo, at its second step. The camera's cut-out has a "
    "notch and the home button's has a tab. The photo here is a drawing.", 4.5)
d.p("The app suggests the corner radius; **−** and **+** change it. It also marks the "
    "cut-outs it finds in the case, for a camera or a home button. Click one and choose what "
    "the keyguard has there:")
d.b("**Tab:** part of the keyguard fills the cut-out. If the app says the cut-out is for the "
    "camera or the home button, it also turns off the keyguard's own opening for it.")
d.b("**Notch:** the keyguard's edge is cut back, so a camera or light sensor can see out.")
d.b("**Neither:** the keyguard's edge stays straight.")
d.p("Drag its lines or white dots to change its shape, and click a dot to curve that corner. "
    "Both sides change together unless you untick **Mirror changes**. If a cut-out isn't "
    "marked, drag across it, starting just outside the yellow line. You can still slide the "
    "sides of the case opening here; the cut-outs you've set stay where they are on the case.")
d.p("**Undo** takes back one change at a time, in the photo and in the Customizer. The design"
    " isn't saved until you click Save preset.")
d.h3('Trying the size in the case')
d.p("Before you print the whole keyguard, click **Save a case opening test…**. You get an STL"
    " file of a thin frame, 1 mm thick and 15 mm wide, the shape of the case opening. Print "
    "it and lay it in the case. It should drop in without bending and leave no gap. If it "
    "doesn't fit, move the lines and save it again.")
d.p("You can make the same frame without a photo. With version 112 or later of the keyguard "
    "designer file, set generate in Keyguard Basics to **case opening test** and have a case "
    "to yes, then click STL. Set generate back to keyguard afterwards.")

# =====================================================================
d.h1('6.  Saving Designs as Presets')
d.p("A **preset** is a design saved by name, with all its settings. The presets live in one file "
    "in the project folder, named keyguard.json.")
fig('um-presets.png', 'Figure 5. The top of the Customizer: the project, the preset box and its '
    'buttons, and the skill level.', 4.5)
d.table(['Control', 'What it does'], [
    ['Preset box and ▾', 'Shows the current preset. Click ▾ for the list, or use the Up and Down '
     'arrow keys to step through it. The first entry, called "design default values", is the keyguard '
     "designer's own starting point. A project opens on the first saved design in the list, or on "
     "this entry if none is saved."],
    ['Renaming', 'Edit the name in the box and press Enter.'],
    ['+', 'Saves the current settings as a new preset. Type its name and press Enter.'],
    ['−', 'Deletes the current preset.'],
    ['Save preset', 'Saves your changes to the current preset.'],
    ['Reset', 'Throws away unsaved changes and goes back to the preset as it was last saved.'],
    ['📂', 'Opens a different preset file, such as one a colleague sent, and shows its first design. '
     'Saving updates that file.'],
    ['📂+', 'Adds the presets from another file to this project\'s preset file. The design you\'re '
     'on stays on screen.'],
    ['📥', 'Saves the current preset as a file of its own, to share or keep as a backup.'],
], [1.6, 4.9], size=10)
d.p("A red asterisk to the right of the preset box means the settings differ from the saved preset. If "
    "you close the tab, refresh the page or leave while it shows, the browser asks **Leave "
    "site?** first. Choose **Cancel** to stay and save your changes.")
d.p("You can list the presets alphabetically or in the order you made them, newest first, in Settings > "
    "General.")
d.p("You can have the app open in two windows or tabs at once, each with its own project. If you "
    "open a project that's already open in another window, the app says so: choose **Go back** to "
    "work in the other window, or **Open anyway**. Working on one project in two windows is safe. "
    "Saving in one window keeps every design saved in the other, and if both change the same "
    "design, the app asks before replacing one with the other.")
d.callout("The preset file holds every design in the project. Copy it somewhere safe from time "
          "to time, along with the rest of the folder.")

# =====================================================================
d.h1('7.  Custom Shapes')
d.p("Custom Shapes is for openings other than bars and the grid: a button outside the grid, a free-form "
    "app's scene, a ridge or a bump to find by touch, a rounded corner. Click the **Custom Shapes** "
    "button in the toolbar to open it; the button is there at the Intermediate and Advanced skill "
    "levels. It has two tabs that show the same openings, so a change "
    "on one appears on the other.")
d.h2('7.1  The by eye tab')
d.p("On the **by eye** tab you work on the keyguard itself. Your screen openings appear as "
    "see-through pink shapes, and the 3D view turns to look straight down. To add a shape, "
    "choose it in the list at the top of the tab, then click Add. The pointer then shows a small "
    "picture of the shape, and a click on the keyguard places it. Click Add again, or press Esc, to stop.")
fig('um-byeye.png', 'Figure 6. Custom Shapes, by eye tab, with a rectangle selected. Drag the '
    'white handles to resize it and the yellow dot to round its corners.', 6.0)
d.h3('Adding Shapes')
d.b("**Rectangle** and **Circle**: after Add, click the keyguard for an opening 10 mm across with its "
    "middle where you click, then drag its handles to size it.")
d.b("**Ridge**: after Add, click the keyguard for a 10 mm ridge starting there, or press and drag "
    "to draw one, in steps of 45°. Ridges are 2 mm thick and 2 mm tall.")
d.b("**Support**: after Add, click the keyguard for a 10 mm support starting there, or press and drag "
    "to draw one across an opening, across or up and down. A support is a flat bar that stiffens "
    "the keyguard across an opening without standing above it. It starts 2 mm wide, and its "
    "fillets, the rounded corners where it meets the keyguard, take the corner radius of the "
    "opening you drew it across. Supports need version 99 or later of the keyguard designer file.")
d.b("**Bump**: after Add, click the keyguard for a bump 4 mm across with its middle where you click. "
    "A bump is a small raised "
    "half-ball, something to find by touch. Drag one of its corner handles to make it bigger or "
    "smaller; it always stays round.")
d.b("**Rounded corner** puts a ring around every 90-degree corner. Click one to round it "
    "by 2 mm, or drag the yellow circle to choose how much.")
d.h3('Selecting, moving and shaping')
d.table(['Move', 'What it does'], [
    ['Click', 'Selects an opening, ridge, support, bump or rounded corner.'],
    ['Shift-click', 'Adds another to the selection, so they move together.'],
    ['Esc', 'Lets go of the selection. With nothing selected, it closes Custom Shapes.'],
    ['Drag', 'Moves what you drag. Dragging anywhere else turns the keyguard.'],
    ['Shift + drag', 'Keeps to a straight line.'],
    ['Ctrl + drag', 'Leaves a copy behind and drags the copy.'],
    ['Shift + Ctrl + drag', 'Makes a copy and moves the copy in a straight line'],
    ['Snap', "Tick Snap and, as you place, draw, move or size a shape, it lines up with the middle or the "
     "edges of the screen, the grid or another opening, with the lines between the grid’s columns "
     "and rows, and with the edges of a keyguard frame’s "
     "opening for the keyguard and the outside of a keyguard made for a frame. When you move a "
     "shape, any part of it can line up with any of those lines: its middle, any edge, or a "
     "ridge’s or support’s ends. When you size it by a handle, only the edge or end you are "
     "dragging lines up, so a support can stop exactly at an opening's wall. A dashed line shows "
     "what it lined up with, and its label says what that line is; the nearest line wins. Before you "
     "click to place a shape, or to start a ridge or support, the point under the pointer lines up "
     "the same way, and a small ring shows where the click will put it. A ridge drawn at 45° ends on "
     "a line at right angles to the one it started on. A shape "
     "lined up with the screen or the grid stays on that line if you later change the tablet, the "
     "padding or the bars. One lined up with a line between the grid’s columns or rows keeps its "
     "share of the grid, such as 1/4 of the way across, even if you change the number of columns or "
     "rows. Dragging it off the line, nudging it or typing a number lets go. Lining "
     "up with the grid needs version 99 or later of the keyguard designer file, and with its "
     "edges and the lines between its columns and rows version 100."],
    ['Alt + drag', 'Places the shape freely, without snapping.'],
    ['Arrow keys', 'Nudge the selection 1 mm. Hold Shift for 10 mm.'],
    ['Handles', "Drag one to resize an opening or a bump, or drag a ridge's or support's end to lengthen, shorten or "
     "swing it. Hold Shift on a corner handle to keep a rectangle's proportions, and Ctrl to "
     "grow or shrink it around its center; Ctrl on a ridge's end moves both ends. Drag a "
     "circle's side handle to stretch it into a hot dog, a long opening with fully rounded "
     'ends.'],
    ['Yellow dot', "Drag it to round a rectangle's corners, or to change a rounded corner."],
    ['Delete', 'Removes the selection.'],
    ['Ctrl+Z or Undo', 'Takes back the last change: a whole drag, or a whole run of arrow-key '
     'nudges.'],
    ['Ctrl+Y or Redo', 'Puts back a change you took back. Undo and Redo are at the bottom of the '
     'Custom Shapes window, and work on both tabs.'],
], [1.6, 4.9], size=10)
d.p("On a Mac, use the Command key where this manual says Ctrl. To look at the keyguard from "
    "the top again after turning it, click the **Top** view button in the toolbar.")
d.p("An opening can be dragged past the edge of the screen, which is how you reach the area "
    "around it.")
d.h2('7.2  The pixels or millimeters tab')
d.p("This tab lists the same openings as numbers. Use it to type an exact position, or to check "
    "one you placed by eye.")
fig('um-table.png', 'Figure 7. Custom Shapes, pixels or millimeters tab.', 6.0)
d.b("**Screen openings** are measured in the unit of measure for the screen, pixels or "
    "millimeters, from its starting corner. Both are set in Free-form and Hybrid Keyguard "
    "Openings, and the heading says which. Set them before you type: changing either one later "
    "converts the measurements so they stay put.  Note that the numbers in the openings and "
    "additions file aren't converted.")
d.b("**Case openings** are measured in millimeters from the lower-left corner of the case "
    "opening. They're for openings outside the screen, and they exist only on this tab.")
d.b("Each opening is positioned by its center. For a circle, the height is the diameter. A hot "
    "dog takes only a height and a width. Every change on this tab can be undone.")
d.b("A box lined up by eye with the screen or the grid moves with that line when the tablet, "
    "the padding or the bars change. With version 108 or later of the keyguard designer file, "
    "the box shows the line’s name, such as sw or gl+gw/2, and underneath gives its number "
    "and says which line it is, for example “= 207.79 mm, right edge of screen”. With an "
    "older file it shows the number, and underneath says which line, for example “= middle "
    "of grid”. Typing a number in its place lets go of the line.")
d.b("With version 108 or later of the keyguard designer file, any box can also take a name the "
    "keyguard designer knows, or a sum made with names and numbers: cw*2 as a width, gl+gw/2 as "
    "a position, sbb+5 as a height. The number it works out to is shown faintly underneath, and "
    "it is saved as you typed it, so the opening keeps up when the screen, grid, bars or cells "
    "change. Insert a name, beside + Add opening, lists every name you can use and what each one "
    "is in your design. A name the keyguard designer doesn’t know turns the box red and says "
    "why, and Save waits until it’s fixed. In a design measured in pixels, a name that is "
    "always in millimeters, such as cw, gets a reminder to multiply it by ppm.")
d.b("A tinted box holds a number you've changed but not applied. Press Enter, or click another "
    "box, to update the keyguard.")
d.b("**+ Add opening** adds a row. Ridges are listed here too, with their angle; a ridge's x and "
    "y are its left end, or its bottom end if it stands upright. Supports are listed too: a "
    "support's width is under height / width, its length under width / length, and the radius "
    "of its fillets under corner radius.")
d.h2('7.3  Saving your openings')
d.p("**Save** puts your openings into the design, and **Cancel** or **✕** closes without them. If "
    "you've changed anything, the app asks before throwing it away.")
d.p("Saving in Custom Shapes changes the design but doesn't save the preset. The red asterisk "
    "appears beside the preset box: click **Save preset** to keep the openings.")
d.callout("The **?** button's Help menu has a list of every Custom Shapes move, so you can "
          "find one without leaving the app.")

# =====================================================================
d.h1('8.  The Openings-and-Additions File')
d.p("The file called \"openings_and_additions.txt\" in the project folder is another place to describe "
    "openings and additions, written as lines of text. It can do things Custom Shapes "
    "can't, such as adding shapes to the keyguard perimeter or engraving text in more than one spot.")
d.p("Open it in any text editor, such as Notepad, TextEdit or Notepad++. While a project is "
    "open, the app checks the file about every second and a half, and redraws the keyguard when "
    "you save a change. The line under the project name says *watching project folder*.")
p = d.p("The file explains its own columns at the bottom. The page ")
d.link(p, 'Putting Instructions in the O&A File', O_A_PAGE)
d.runs(p, ", on volksswitch.org, covers it in full.")
d.p("The app watches the screenshot the same way, so a new screenshot saved over the old one "
    "shows up on its own.")

# =====================================================================
d.h1('9.  Looking at the Keyguard')
d.h2('9.1  Turning, zooming and sliding')
d.b("**Drag** to turn the keyguard.")
d.b("**Scroll** to zoom in and out. The view zooms in on what you point at.")
d.b("**Right-drag** to slide it across the view.")
d.p("Settings > Viewport sets how dragging turns it. **Free tumble** rolls it in any direction "
    "and is the default. **Guided tumble** adds a ring guide, and double-clicking a point centers "
    "the view on it. **Turntable** spins it around an upright line. The same tab sets how fast it "
    "turns and zooms.")
d.h2('9.2  The toolbar')
fig('um-toolbar-compact.png', 'Figure 8. The toolbar. The empty middle of the strip is left out.', 6.5)
d.table(['Button', 'What it does'], [
    ['Render (circular arrow)', 'Redraws the keyguard now. The app redraws on its own after each '
     'change, so you rarely need it.'],
    ['View All (four corners)', 'Fits the whole keyguard in the view.'],
    ['Six cube buttons', 'Look from the top, bottom, front, back, left or right.'],
    ['Show Axes', 'Shows a small marker of the x, y and z directions in the lower-left corner.'],
    ['Show grid', "Shows a grid the size of your printer's build plate beneath the keyguard. Set "
     'its size in Settings > Grid.'],
    ['Case opening from a photo (camera)', 'Measures the opening in the case from a picture of it '
     '(Section 5.6). Shown at Intermediate and Advanced.'],
    ['Design on the picture', 'Sets the bars, the grid and the cells on your screenshot (Section '
     '5.5). Shown at Intermediate and Advanced.'],
    ['Custom Shapes', 'Opens Custom Shapes (Section 7). Shown at Intermediate and Advanced.'],
    ['Ruler', 'Measures distances and radii on the keyguard (Section 9.3). Shown at Advanced.'],
    ['Styles', 'Applies a saved style to the design (Section 5.4). Shown at Advanced.'],
    ['STL, SVG, PNG', 'Export the design (Section 10).'],
    ['Undo, Redo', 'Undo and redo changes to the settings.'],
    ['?', 'Opens the Help menu (Section 13.1).'],
    ['Settings (gear)', 'Opens Settings (Section 12).'],
], [2.0, 4.5], size=10)

d.h2('9.3  Measuring the keyguard')
d.p("At the Advanced skill level, the **ruler** button, to the right of Custom Shapes, measures the keyguard on screen, in "
    "millimeters and in the tablet's screen pixels.")
d.b("**Point** at a face, an edge or a curve and it lights up. Click it to keep it.")
d.b("**A distance:** click a second face or edge. After a face, only faces parallel to it light "
    "up; after an edge, only parallel edges. Clicking the kept one again lets it go.")
d.b("**A radius:** click a curve, such as the rounded corner of an opening, the round end of a "
    "slot, or the rim or wall of a round opening. You get its radius and diameter.")
d.p("Each measurement appears in a pop-up, which you can drag by its title, and is written to the "
    "Console. Dismissing the pop-up clears your picks so you can measure again. You can still drag "
    "to turn the keyguard between clicks. Click the ruler button again, or press Esc, to stop.")
d.p("Pointing within a few pixels of an edge picks the edge, so zoom in to pick a narrow face. A "
    "distance straight through the keyguard's thickness has no size in pixels, and pixels need a "
    "recent keyguard designer file. For two edges at different heights, such as the top of one "
    "side of a sloped opening and the bottom of the other, you also get the distance split into "
    "its part across the screen and its part through the thickness.")

# =====================================================================
d.h1('10.  Exporting')
d.p("Each export button opens a Save As box. The first time, it opens in the project folder, "
    "with the preset's name, followed by the item being generated, filled in; after that, it opens wherever you last saved.")
d.table(['Button', 'What you get', 'Use it for'], [
    ['STL', 'A 3D file, made in seconds', 'Printing. Open it in your slicer.'],
    ['SVG', 'A flat drawing of the keyguard', 'Laser cutting. Set the type of keyguard to '
     "Laser-Cut first. Clips, cell inserts, split keyguards, frames and keyguards that snap into a "
     "frame can't be laser-cut."],
    ['PNG', 'A picture of the 3D view as it looks now', 'Showing a design to a colleague or a '
     'family.'],
], [0.9, 2.7, 2.9], size=10)
d.p("For a split keyguard, "
    "export each half: set **generate** in Keyguard Basics to the first half, export, then to "
    "the second half and export again. If the keyguard turns gray, the split line is outside it, so "
    "nothing would be split: change split line location to a number in the range the message gives, "
    "or to 0.")
d.p("To check your case measurements before you print a keyguard, set generate to **case opening "
    "test** and click STL. You get a thin frame the shape of the case opening, to print and try in "
    "the case (Section 5.6).")

# =====================================================================
d.h1('11.  Sharing a Design')
d.p("To send a design to a colleague or a maker:")
d.n("Choose the design in the preset box and click **📥** to save it as a file of its own.")
d.n("Send that file with the screenshot, and with the openings-and-additions file if the design "
    "uses it.")
d.p("They put the files in a project folder of their own, open it in the app, and click **📂+** "
    "to add your design to their presets. If they only need to print, send the STL file "
    "instead.")
d.p("Many clinicians name designs after students. Check the names before you share a file "
    "outside your team.")

# =====================================================================
d.h1('12.  Settings')
d.p("Click the gear at the right end of the toolbar. Settings apply to the app on this "
    "computer, not to a design.")
d.table(['Tab', "What's on it"], [
    ['General', 'Skill level, the order of the preset list, and how far the Customizer scrolls '
     'each step.'],
    ['Viewport', 'How dragging turns the keyguard, how fast it turns and zooms, and the lighting.'],
    ['Grid', "The size of the reference grid. Set it to your printer's build plate to see "
     'whether a design fits.'],
    ['Text', "Text size and style in the Customizer, for reading at a distance or on a "
     'high-resolution screen.'],
    ['Colors', 'Light or dark panels, the keyguard\'s color, and the 3D view\'s background.'],
    ['Troubleshooting', 'Check my setup, Report a problem, recent problems and Reload the app '
     '(Section 13).'],
    ['About', "The app's release number, your keyguard designer file's version, recent changes, the "
     'licenses and Reload the app.'],
], [1.6, 4.9], size=10)

# =====================================================================
d.h1('13.  Getting Help')
d.h2('13.1  The Help menu')
d.p("The **?** button beside the gear opens the Help menu.")
fig('um-help.png', 'Figure 9. The Help menu.', 3.0)
d.b("**Web app guide, How-to pages, How-to videos, Documents** and **Known issues** open "
    "pages on volksswitch.org in a new tab.")
d.b("**Custom Shapes moves:** a list of every move, built into the app.")
d.b("**Check my setup** opens Settings > Troubleshooting and runs the check. **Report a "
    "problem** opens the same tab at the report.")
d.b("**Contact Volksswitch** starts an email to Volksswitch.")
d.h2('13.2  Check my setup')
d.p("In Settings > Troubleshooting, **Check my setup** checks what the app needs from this "
    "computer, browser and network. It looks at the browser and the project folder, whether the "
    "app can reach its own address, whether your keyguard designer file is the newest, and "
    "whether the 3D view works. "
    "Each result says what to do about anything that's wrong, including when it's one for your "
    "IT department.")
fig('um-check.png', 'Figure 10. The Troubleshooting tab after Check my setup.', 5.5)
d.h2('13.3  Report a problem')
d.p("Write a line about what happened. The app adds what Volksswitch needs to see the problem: "
    "the app's release, your keyguard designer file's version, your browser and your design's "
    "settings. The whole report is shown, so you can read it before it goes anywhere.")
d.p("The report leaves out folder, file and design names, and any text engraved on the keyguard "
    "becomes X's. The app sends nothing itself:")
d.b("**Copy report** puts it on the clipboard.")
d.b("**Email report…** copies it and opens a new message in your own email, addressed to "
    "Volksswitch.")
d.b("**Save report…** saves it as a text file.")
d.h2('13.4  Recent problems and reloading')
d.p("**Recent problems** lists the errors since the app was opened, without the Console's routine "
    "messages, and explains the common ones.")
d.p("**Reload the app** starts the app fresh and picks up its newest version. Use it any time the "
    "app looks wrong or seems stuck; you'll need to open your project again. It's on the About "
    "tab too.")

# =====================================================================
d.h1('14.  Keeping Up to Date')
d.h2('14.1  The app')
d.p("The app updates itself. When a new release is out, the app loads it the next time you open "
    "it or open a project, and a **What's new** notice lists the changes. The release number is "
    "on Settings > About.")
d.h2('14.2  The keyguard designer file')
d.p("When a newer keyguard designer file is published, the app offers it as you open a project. "
    "The **Keyguard update available** box shows your version, the new one and what changed.")
d.b("**Update now** downloads the new file, puts it in place of the old one in your folder and "
    "opens the project again.")
d.b("**Remind me in a week** keeps your current file and asks again in a week.")
d.b("**Skip** keeps your current file for now.")
d.p("Your designs come through an update unchanged. Some features need a recent keyguard designer "
    "file, such as placing openings by eye in pixels.")

# =====================================================================
d.h1('15.  Troubleshooting')
d.table(['What you see', 'What to do'], [
    ['The Open Project button does nothing, or the app asks you to use Chrome or Edge',
     'Use Chrome or Edge. Safari and Firefox can\'t open a project folder.'],
    ['The browser asks again for access to the folder', 'Choose Allow, or Allow on every visit '
     'to stop the question.'],
    ['The app says it couldn’t open your project folder', 'The browser’s memory of the folder '
     'has gone bad, most often after a browser update. Click Pick a different folder… and choose '
     'the same folder again. Your designs are safe in the folder.'],
    ['The app says the browser hasn’t let it use your project folder', 'If the browser isn’t '
     'asking you anything, it may have stopped letting the app use folders. Try the same folder in '
     'a Chrome Guest window or in Microsoft Edge. If it opens there, Known issues, in the ? menu, '
     'says how to clear it from your own browser. Your designs are safe in the folder.'],
    ['The keyguard stops updating, and the Console says memory access out of bounds',
     'A large design used up the 3D engine\'s working memory. Click Reload the app on the '
     'Troubleshooting or About tab, then open the project again. Your design is safe.'],
    ["The app says the 3D view stopped because the computer's graphics were interrupted", 'Wait. The app '
     'brings the view back by itself, usually in a few seconds but sometimes in two or three minutes. Your '
     "design isn't affected, and you can still save it. If it keeps happening, restart the computer and "
     'install any waiting updates.'],
    ['The keyguard looks wrong', 'Read the Console. It usually names a setting that is out of '
     'range, or a line in the openings-and-additions file the designer couldn\'t read.'],
    ["The keyguard doesn't fit the case opening", 'Print a case opening test and try it in the case '
     '(Section 5.6). Correct the height, width and corner radius in Tablet Case until it drops in '
     'without bending and leaves no gap.'],
    ['The keyguard is a solid plate, with no openings', 'A bar height is probably wrong: in App Layout '
     'in px, a number left at 0 can make every opening disappear. A message in the 3D view names the '
     'numbers and offers to fill them in.'],
    ['The keyguard or its frame is gray, and the app says the split line is outside it', 'One half would be '
     'empty, and the other would be the whole thing. In Split Keyguard Info, set split line location to a '
     'number in the range the message gives, or to 0 to split it near the middle.'],
    ['The openings don\'t line up with the screenshot', 'Check the bar heights, that only one of '
     'App Layout in px and App Layout in mm is filled in, and the case opening. A screenshot from '
     'a different tablet or orientation won\'t line up.'],
    ['The app says your screenshot has been stretched to fit', 'The screenshot isn\'t the size of the '
     'selected tablet\'s screen, and the app says why. If the wrong tablet is selected, change it. If '
     'you\'re designing for a tablet you don\'t have, see Section 4.7. If the screenshot was cropped or '
     'made smaller before it reached you, ask for the original.'],
    ['An opening\'s size in pixels makes no difference', 'Set its size in millimeters, in Grid '
     'Info, to 0. The millimeter size is used whenever it isn\'t 0.'],
    ['The by eye tab won\'t place openings in pixels', 'Accept the keyguard designer update when '
     'it\'s offered, or switch the unit of measure to mm.'],
    ['Your slicer reports problems with the STL', 'Click ?, then Report a problem.'],
    ['Your presets are missing, or the app says the preset file is damaged', 'The file was '
     'probably edited in a text editor. The app won\'t write to a damaged file, so your designs '
     'aren\'t lost; restore the file from your backup copy.'],
    ['The app never offers updates', 'Run Check my setup. Your network may be blocking the app\'s '
     'address.'],
    ['The app says a design was not saved', 'Your changes are still on screen. The preset file may be in '
     'use by another program, or OneDrive may still be syncing it. Wait a moment, then click Save preset '
     'again. If the browser asks to change files in the folder, allow it.'],
], [2.6, 3.9], size=10)
d.p("The Known Issues page on volksswitch.org lists the problems already known. If yours isn't "
    "there, use **Report a problem**.")

# =====================================================================
d.h1('16.  Designing a Keyguard for Conversant AAC')
d.p("Conversant AAC, also from Volksswitch, can write out where each of its buttons sits on the "
    "screen. The keyguard designer reads that list directly, so you don't measure the buttons.")
d.n("In Conversant, open **Settings** > **Keyguard Design**. Enter the title bar height and click "
    "**Generate Screen Openings**. Conversant saves a file named Screen Openings.txt in its data "
    "folder, and says what size of screenshot it expects.")
d.n("Take a screenshot of Conversant at that size and copy it into your keyguard project folder.")
d.n("In the Keyguard Designer, set **unit of measure for screen** to *px* and **starting corner "
    "for screen measurements** to *upper-left*.")
d.n("Open openings_and_additions.txt in a text editor. Paste the lines from Screen Openings.txt "
    "between the line screen_openings=[ and the line ]; and save the file.")
d.n("Set **include screenshot** to *yes* and check that each opening sits over its button.")
d.p("Conversant's Keyguard Design tab also sets the spacing between its controls. A change there "
    "moves the buttons, so it needs a new Screen Openings file and a new keyguard.")

# =====================================================================
d.h1('17.  Glossary')
for term, text in (
    ('AAC', 'Augmentative and alternative communication: ways to communicate other than speech, '
            'such as an app that speaks the button a person presses.'),
    ('Bar', "A strip across the top or bottom of an AAC app: the status bar, a message bar that "
            "shows what has been said, or a command bar of controls."),
    ('Case opening', 'The window in a tablet case that the screen shows through.'),
    ('Case opening test', 'A thin frame the shape of the case opening, printed to check the case '
     'measurements.'),
    ('Cell', 'One opening in a keyguard, over one button of the app.'),
    ('Console', 'The record of what the app is doing, below the 3D view.'),
    ('Custom Shapes', "Openings a grid can't make, placed by eye or by typing their positions."),
    ('Customizer', 'The list of settings on the right of the app.'),
    ('Free-form app', 'An AAC app whose buttons can sit anywhere, such as a scene.'),
    ('Hybrid app', 'An AAC app with a grid and buttons outside it.'),
    ('Keyguard designer file', 'keyguard.scad: the program that turns the settings '
                               'into a keyguard. The app runs it; OpenSCAD can run it too.'),
    ('OpenSCAD', 'A free design program you install on a computer. It runs the same keyguard '
                 'designer file and reads the same presets.'),
    ('Openings-and-additions file', 'openings_and_additions.txt, a text file in the project '
                                    'folder that describes extra openings and additions.'),
    ('Preset', 'A design saved by name, with all its settings.'),
    ('Project folder', 'The folder on your computer where the app reads and saves your work.'),
    ('Skill level', 'Beginner, Intermediate or Advanced: how many settings the Customizer shows.'),
    ('Style', 'A set of settings saved by name, for a tablet and app or a tablet and case, copied '
              'onto a design in one step.'),
    ('Slicer', 'The program that prepares a 3D file for a 3D printer.'),
    ('STL', 'The 3D file a slicer reads.'),
    ('SVG', 'The flat drawing a laser cutter reads.'),
):
    d.p(f'**{term}.** {text}')

# =====================================================================
d.h1('18.  More Information')
d.b('**The app:** keyguard.volksswitch.org')
d.b('**Keyguard Designer pages,** on measuring, printing, mounting and the openings-and-additions '
    'file: volksswitch.org, under Volks-Devices')
d.b('**Known issues:** volksswitch.org/index.php/keyguard-designer-known-issues/')
d.b('**How-to videos:** volksswitch.org/index.php/keyguard-designer-videos/')
d.b('**Documents:** volksswitch.org/index.php/keyguard-designer-documents/')
d.b('**Questions:** ken@volksswitch.org')

d.save(OUT)
print('saved', OUT)
