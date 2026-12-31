# Changelog — Keyguard Designer (web)

Clinician-facing notes of what changed in each release. Internal test,
build, and quality-tooling changes are intentionally left out — this list
covers only what you can see or do differently in the app.

The release number shown here matches the one on **Settings → About**.

**Numbering starts at 101.** Releases 3–21 belong to this app's previous address
(`volksswitch.github.io/keyguard-designer-web`), which is frozen and keeps its own
changelog. Release 100 was the first at `keyguard.volksswitch.org` and carried no
notes, because nothing at this address could have been missed yet.

## Unreleased (next release)

## Release 152

- **The app tells you why it can't start.** If a network, a browser setting or an old browser stops the app, it used to look normal while every button did nothing. Now a message says what is wrong, what to try, and what to ask your IT department for, with a Try again button.
- **Check my setup opens even when 3D drawing or site storage is turned off.** The app starts without them, tells you what is missing, and points you to Check my setup for what to do. You can still open a project and export the STL.
- **Copy for IT.** One click copies what's wrong together with what to ask for, ready to paste into an email to your IT department. The button is under the results of Check my setup, and on the messages about the app not starting.

## Release 151

- **The same steps row in both picture tools.** Every step is named across the top of Design on the picture and Case opening from a photo. Choose Next to be led through them the first time, or click a step's name to go straight to it when you come back to change something. Change Cells is now the fourth step of Design on the picture.
- **Each bar has its own card in Design on the picture.** The card sits beside the bar, with its name and a Leave open box to tick, in place of the row of boxes at the top. The lines on the bars' edges now have their own handles, on the right, with their numbers.
- **The Customizer shows what you just changed, in blue.** In Design on the picture and Case opening from a photo, the settings your last change touched are marked in blue, Undo and Redo included. If a setting is in a closed section, the section's heading turns blue. The photo opens the case's section for you at your first change.
- **Suggest is easier to find.** It's now the big blue button in both picture tools, and the photo's first instructions offer it too.
- **Cancel on the photo of a case.** It closes the photo and puts every setting back as it was before you opened it.
- **Move the sides of the case opening at any time.** You can slide them on the last step too, while you work on tabs and notches. The cut-outs you've set stay where they are on the case.
- **A warning you can't miss when the picture doesn't match your tablet.** The message that the picture was stretched now has a red border and comes first, because the right tablet matters to every measurement.
- **The suggested corner radius is 1 mm larger.** The app's suggestions were coming out too small.
- **The camera button now comes before Design on the picture** on the toolbar, in the order you make those decisions.

## Release 150

- **Case opening from a photo: measure the opening in the case without a ruler.** Put a light page on the tablet, in its case, and take a photo from about a foot above it. Its button is on the toolbar under the 3D view, beside Custom Shapes, at the Intermediate and Advanced skill levels. The app knows the size of the tablet's screen, so it can measure everything around it. It straightens the photo and puts a rectangle on the edges of the screen. You slide the four sides out to the edges of the case opening, or choose Suggest and check them. Photos from an iPhone or iPad (HEIC) open as they are, with nothing to convert. A picture from a store's website works too: if it was squeezed or widened, the app stretches it until the screen has the right shape for your tablet, and tells you by how much. If a store's picture shows more of the tablet on one side of the opening than on the other, the app asks whether the real case is like that, and sets the unequal side of the case opening only if you say yes.
- **The photo gives the corners and cut-outs too.** The app suggests the corner radius and finds the cut-outs in the case for a camera or home button. For each one, choose a Tab, to fill it with part of the keyguard, a Notch, to cut the keyguard back so a camera or light sensor can see out, or Neither. Drag its lines or dots to change it, and click a dot to curve that corner. Both sides change together unless you untick Mirror changes.
- **The Customizer is filled in as you go.** Each change on the photo goes straight into the settings, and Undo (Ctrl+Z) takes it back. Pop-ups tell you what to do at each step, and you can turn them off once you know the way.
- **Print a case opening test first.** From the photo, save a thin frame, 1 mm thick and 15 mm wide, and try it in the case before you print the whole keyguard.
- **Creation order now puts your newest designs first.** If Preset List Order, in Settings, is set to Creation order, the design you added last is at the top of the list, and it is the one that opens with the project.
- **The mouse wheel zooms in on what you point at.** Roll forward to zoom in and back to zoom out, and the spot under the pointer stays where it is. It works in the 3D view, with Custom Shapes too, in Design on the picture, and on the photo of a case. Zoomed in on a picture, drag with the right mouse button to move around it. The 3D view also no longer cuts the keyguard away when you zoom in close.

## Release 149

- **Design on the picture: a new way to lay out your keyguard, with the mouse.** Its button is on the toolbar under the 3D view, beside Custom Shapes, at the Intermediate and Advanced skill levels. Your screenshot fills the window with the keyguard drawn over it, and what you do on the picture fills in the Customizer for you, with no pixels to measure. Undo takes back each step, and Done shows the result in 3D.
- **Suggest a layout.** On the picture, one click reads your screenshot and fills in a starting layout: the bars, the rows and columns, merged buttons, padding, and openings for buttons outside the grid. Check it against the picture and change anything that isn't right. If it finds no clear grid of buttons, it says so and changes nothing.
- **Set the layout in three steps.** In Bars, drag lines onto the edges of your app's bars, and tick the ones to leave open. In Rows and Columns, choose how many, then drag the red lines onto the outside edges of the outer buttons; the padding is worked out for you. In Cell Openings, drag the edge of one opening to size them all, or drag across a button outside the grid to give it an opening of its own.
- **Change cells by clicking on them.** On the picture, click a cell or drag across several, then choose Cover, Merge or Add ridge. There are no cell numbers to work out.
- **The app tells you when the bar heights can't be right.** In App Layout in px, a number still at 0, such as the two lower bars before you get to them, could make every opening disappear and leave a solid plate, with nothing to say why. A message in the 3D view now names the numbers and offers to fill them in: the height of the screen for bars your app doesn't have at the bottom. It also tells you when a number is smaller than the one before it, and when App Layout in px and App Layout in mm are both filled in.
- **Only the chosen mounting method's settings are shown.** The Customizer used to list the details of every method your skill level offers, such as Shelf Info and Slide-in Tabs Info, even with no mounting method chosen. Now you see only the section that goes with your choice. The others keep their settings, so switching back is one change. Clip-on Straps Info is also there while you make the clips, and Posts Info when posts hold a keyguard in its frame.

## Release 148

- **Switching designs with Custom Shapes open no longer carries the shapes along.** The next design used to be drawn with the first one's openings, and saving them put them into the wrong design. The app now asks about unsaved changes in Custom Shapes before you switch designs, reset a design, open another JSON file or open another project, and then puts the panel away.
- **Saving can't wipe out designs the app couldn't read.** If the file of saved designs was busy for a moment, for example while OneDrive was syncing it, saving could remove designs added in another window or on another computer. Now nothing is written, and the app asks you to try again.
- **The app tells you on screen when a design wasn't saved.** If the browser or another program stopped the app from saving, adding, renaming, deleting or importing a design, only the Console said so. Now a message does, and your changes stay on screen.
- **A busy openings file is no longer taken for a deleted one.** If openings_and_additions.txt couldn't be read for a moment, the keyguard was redrawn, and could be exported, without its openings. The app now keeps the openings it has and looks again.
- **Undo now takes everything back.** Undoing a change of the screen's unit or starting corner while Custom Shapes was open could turn pixels into millimeters. Undoing a Reset left out the settings your skill level doesn't show. Both now go back exactly as they were.
- **A number box can't be left empty.** An empty box stopped the keyguard from being drawn, and a design saved that way later opened with a different number, such as 3 rows instead of 6. The box now goes back to its last number. If a design was already saved with an empty box, the Console names the setting so you can check it.
- **A failed export says so and leaves no empty file.** Until now it could leave an STL or SVG with nothing in it, and only the Console said that anything had gone wrong.
- **Text with a backslash (\) in it no longer stops the keyguard from being drawn or exported.**
- **Opening a good JSON file after a damaged one now works.** The designs used to be listed with the wrong settings, and saving was refused.
- **Changing your mind about switching projects no longer stops the app from noticing changes to your files.** After you picked a folder that wasn't a project, later changes to the openings file or the screenshot of the project still on screen were missed.
- **One file that can't be read no longer keeps a project from opening.** A video or document that is online only, or in use by another program, is left out and named in the Console. The keyguard, saved designs and openings files are still needed.
- **"Got it" on the "Your settings have been restored" message no longer opens the folder picker too.**
- **The app keeps working offline after an update on a slow connection.** An update that took longer than eight seconds to download could leave the app unable to open without the internet. Now it finishes downloading while you work and is used the next time you open the app, and a missing offline copy is put back by itself.
- **You're asked about unsaved changes before a keyguard update is installed, not after.** Choosing Cancel then leaves everything as it was.
- **The app tells you when the split line misses the keyguard.** A split line location beyond the edge of the keyguard leaves one half empty and makes the other half the whole keyguard. The empty half used to say only that the render had failed, and the other gave no hint that nothing had been split. Now you see the whole keyguard in gray with the split line beside it, even when “show split line” is off, and a message says which has happened and gives the range of locations that will split it. Exporting the empty half shows the same message. The halves of a keyguard frame work the same way; for a frame in portrait, you need version 111 of the keyguard file.

## Release 147

- **Every shape is now placed with a click on the keyguard.** On the “by eye” tab of Custom Shapes, a rectangle, circle or bump no longer appears in the middle of the screen for you to drag into place. Choose it in the list, press **Add**, then click on the keyguard: it appears at its usual size (a rectangle or circle 10 mm across, a bump 4 mm across) with its middle where you clicked, ready to be sized by its handles. Ridges, supports and rounded corners are added just as before: a ridge or support starts where you press, and a drag draws it out.
- **Snap now works before you click.** With Snap ticked and a shape chosen with **Add**, the point under the pointer lines up as you move it around the keyguard, and a dashed line shows and names the line it is on, so you can place a shape's middle, or start a ridge or support, exactly on the middle or edge of the screen, the grid, an opening or the lines between the grid's columns and rows. Hold Alt to place it freely. A shape placed on the screen's or the grid's lines stays on them, as it does when you drag it there.
- **A ridge drawn at 45° now snaps too.** Its end lines up with the lines at right angles to the one it started on: start it on the top edge of a cell and its end stops on an up-and-down line, such as the cell's side. Until now only ridges drawn across or up and down lined up by their ends.
- **The pointer shows what you are about to add.** After you press **Add**, the pointer carries a small picture of the shape: a rectangle, circle, ridge, support, bump or rounded corner.

## Release 146

- **Snap now lines shapes up with the lines between the grid's columns and rows.** With Snap ticked on the “by eye” tab, a shape you draw, move or size lines up with each line that divides the grid: up and down between its columns (1/4, 2/4 and 3/4 of the way across a grid of four columns), and across between its rows (1/3 and 2/3 of the way down a grid of three rows). Its outside edges are not among them, because Snap already lines shapes up with the edges of the grid. The dashed line says which one, such as “1/4 of the way across the grid”. A shape lined up with one stays on it if you later change the tablet, the padding or the bars: it is saved as a share of the grid, such as gl+gw/4, which you can see on the **pixels or millimeters** tab. If you change the number of columns or rows, it keeps the same share of the grid.

## Release 145

- **You can now refresh a style from the design you have open.** Choose a style in the **Styles** window and click the new circling-arrows button beside its list: the style's settings are replaced with the design's, as they are now, and the style keeps its name. It asks first, because the style's old settings can't be brought back. Designs the style was applied to before keep their settings. It's the quick way to correct a style after you've improved a design made from it, without deleting the style and saving it again.
- **The Styles window's buttons beside each list are now icons:** a paint can, like the fill tool in a paint program, to **Apply** a style, the circling arrows to **Refresh** it, and a trash can to **Delete** it. Point at one to see what it does.

## Release 144

- **The STL\* button is gone.** It made the same 3D file the slow way, for a slicer that reported problems with the ordinary one. Nobody reported needing it, and it could leave a paper-thin skin where a cut ends exactly on the keyguard's edge, which the ordinary **STL** button never does. If your slicer ever reports a problem with a file, click **?**, then **Report a problem**.
- **Custom Shapes now shows rounded corners in case openings.** A rounded corner typed into **my case openings** was set aside with a note that the panel couldn’t show it, though the keyguard always made it. It now has its own row on the **pixels or millimeters** tab, under the case openings, where you can change its size and position like any other.

## Release 143

- **The “by eye” tab of Custom Shapes is narrower: the shapes are now in a list beside one Add button.** Its row of buttons, one for every shape, had grown too wide. Choose Rectangle, Circle, Ridge, Support, Bump or Rounded corner in the list, then press **Add**. A rectangle, circle or bump appears in the middle of the screen, as before. For a ridge, a support or a rounded corner, Add stays lit while you click or drag on the keyguard, just as the shape's own button did; press Add again, or Esc, to change your mind. Everything else on the tab works as it did.

## Release 142

- **Custom Openings is now called Custom Shapes.** It has long made more than openings: ridges, supports, rounded corners and now bumps. The button in the toolbar, the window's title and the Help menu's **Custom Shapes moves** card all use the new name. Nothing else about it has changed, and it still edits the same two settings, **my screen openings** and **my case openings**.
- **You can now add and change bumps in Custom Shapes.** A bump is a small raised half-ball on the keyguard, the kind some designs place between rows of cells as a guide for the finger. The “by eye” tab has a new **+ Bump** button: press it and a bump 4 mm across appears in the middle of the screen. Drag it into place, and drag one of its corner handles to make it bigger or smaller; it always stays round. On the “pixels or millimeters” tab a bump is listed with its diameter under **height**. Bumps already in your “my screen openings” or “my case openings” settings now appear in Custom Shapes too, where you can move, resize or delete them, instead of being kept aside as something it couldn't show.

## Release 141

- **A rounded corner added by eye against a sloped edge no longer leaves a thin sliver of plastic under it.** Where an opening's edge slopes, such as the camera's, **+ Rounded corner** placed the corner a little short of where the slope meets the bottom of the keyguard, and the slope's thin bottom edge was left standing below the rounded corner. It now finds the corner right at the bottom. A rounded corner added before this keeps its old place: delete it and add it again to clear the sliver.

## Release 140

- **You can work in two Keyguard Designer windows or tabs at once without losing saved designs.** Open a different project in each and work side by side. If you open a project that is already open in another window, the app tells you and lets you **Go back** or **Open anyway**, and the window that already had it says so too. Saving, adding, renaming, deleting or importing a design in one window now keeps every design saved in the other; until now, the last window to save quietly wiped out what the other had saved since. The other window's list of designs keeps up on its own, and a design it is showing but you haven't changed there switches to the newly saved version. If both windows change the same design, the app asks before replacing one with the other. This also protects designs saved to the same project by desktop OpenSCAD, or from another computer.

## Release 139

- **Snap on the "by eye" tab now lines up any part of a shape with any line.** When you move a shape, its middle, each of its edges, and the ends of a ridge or a support can each line up with the middle or the edges of the screen, the grid or another opening, and with the edges of a keyguard frame's opening for the keyguard and the outside of a keyguard made for a frame. Until now edges lined up only with edges, and middles only with middles. So you can now put the side of a ridge on the middle of the grid, or an opening's center exactly on the right edge of the screen. Whichever line is nearest wins, the dashed line says which it is, and the box on the pixels or millimeters tab shows its name, such as `sw`, as it does for the other lines. Sizes and positions Snap builds from two lines are written as simply as they can be: an opening from the middle of the screen to its right edge is `sw/2` wide, not `sw-(sw/2)`. One written the long way by an earlier release is shown the short way when you open Custom Openings, and saved that way when you next save there; any other sum of your own, such as `cw*2`, is left exactly as you typed it. And the note under that width now says "middle of screen to right edge of screen" instead of wrongly calling it the width of the screen. **When you size a shape by one of its handles, or drag the end of a ridge or a support, only the edge or end you are dragging lines up**, with whichever line is nearest; the middle of the shape does not.
- **Custom Openings now takes any name the keyguard designer knows, and sums made with them, on the pixels or millimeters tab.** Type `cw*2` as a width, `gl+gw/2` as a position or `sbb+5` as a height, and the opening is drawn on both tabs where it works out to, with that number shown faintly under the box, in pixels or millimeters. A name that **Snap** writes on the "by eye" tab now shows the same way: the box shows it as it is saved, such as `sw` or `gb`, instead of a number, and the line underneath gives the number and says which line it is, such as "= 207.79 mm, right edge of screen". It is saved as you typed it, so the opening keeps up when the screen, grid, bars or cells change. **Insert a name**, beside **+ Add opening**, lists every name you can use, grouped and explained as in `openings_and_additions.txt`, with what each one is in your design: the screen's names for screen openings and the case's for case openings. Each box is checked as you type: a name the keyguard designer doesn't know turns the box red and says why, and **Save** waits until it's fixed, because one unknown name stops the whole keyguard from being made. A screen opening in pixels that uses a name always in millimeters, such as `hbd` or `cw`, gets a reminder to multiply it by `ppm`. Openings already written this way in the "my … openings" settings can now be seen and changed here, instead of being kept aside. Dragging or nudging an opening on the "by eye" tab writes a plain number in the box it moved, and **Undo** brings the name back. Changing the screen's unit of measure or starting corner turns names and sums in the screen openings into numbers, without moving the openings. This needs keyguard designer version 108 or later; with an older one, Custom Openings works as it did.

## Release 138

- **New: Styles, to start a design from settings you've already worked out.** The new **Styles** button, to the right of the Measure button at the **Advanced** skill level, opens a window you can leave open while you work. A **Tablet and App** style holds what is the same for one AAC app on one tablet (such as TouchChat on an iPad 10): the tablet, its orientation, the app's bars, inset, cell shape and slopes, padding, split line and your screen openings. A **Tablet and Case** style holds what is the same for one case on one tablet: the keyguard thickness, the case, how the keyguard mounts, the frame, the sloped edge and your case openings. Choose a style from either list and click the **Apply** beside it to copy its settings onto the design you have open; each list is applied on its own. The settings are put back exactly as they were saved. One **Undo** takes it all back, and **Save preset** keeps it. To make a style, open a design that's right, give the style a name, and click **Save Style**. The lists are in alphabetical order, and you rename a style the way you rename a preset: type the new name in its box and press Enter. Styles are kept in your project folder in a file called `keyguard-styles.json`, so every design in the folder can use them, and **Import Styles…** adds the styles from another project folder. If one you're importing has the same name as a different style you already have, it gets a number, as an imported preset does. Styles don't include the grid (rows, columns, cell sizes, merged and covered cells), because that belongs to one page layout of the app, nor anything written in `openings_and_additions.txt`.
- **The Measure button now appears only at the Advanced skill level, and Custom Openings at the Intermediate and Advanced levels.** At Beginner, the toolbar shows neither, nor the new Styles button. Change the skill level in the Customizer, or in **Settings → General**, to see them.

## Release 137

- **You can now design for a tablet you don't have, using a screenshot from one that's nearly the same.** Suppose the keyguard is for an iPad Pro 11-inch and all you have is an iPad 11th generation. Choose the Pro as the tablet, turn on **include screenshot**, and the app sees that the screenshot came from another tablet and asks what you want. Click **Yes, make a copy that fits** and it saves a copy, resized to the Pro's screen, in your project folder and leaves your original alone. The copy's name says it's a stand-in, and the app shows it again the next time you open the project. The AAC app may be laid out a little differently on the real tablet, so check your design against a real screenshot from it before you print; the app reminds you when you export.
- **The app now tells you when your screenshot isn't the size of the selected tablet's screen.** It has always stretched the picture to fit, often by too little to see. A note in the 3D view now says whether the screenshot came from a different tablet, was probably cropped or made smaller on its way to you, or is landscape when the design is portrait.
- **With several screenshots in the folder, the app now starts with one that fits the selected tablet.** It used to start with whichever came first by name. You can still choose another from the list in the 3D view.

## Release 136

- **The 3D view now comes back by itself if the computer's graphics are interrupted.** When a graphics driver crashed or restarted, the model could vanish and leave an empty view with a tiny face in the corner, and only reloading the app brought it back. The app now says what happened and restores the view on its own, with your design, your angle and any unsaved custom openings as they were. It usually takes a few seconds, or two to three minutes if it has just happened before, because the browser makes the app wait. The Troubleshooting tab lists it under recent problems.
- **Long sessions are easier on the computer's graphics.** Each time the keyguard was redrawn, the app held on to the graphics memory of the previous one. It now lets it go.

## Release 135

- **A ruler for measuring the keyguard.** The new ruler button, to the right of **Custom Openings**, lets you measure the model on screen. Point at a face, an edge or a curve and it lights up; click it to keep it. After a face, only faces parallel to it light up; after an edge, only parallel edges. Click a second one and a pop-up shows the distance between them in millimeters and in the tablet's screen pixels, with both items still lit; drag the pop-up by its title to move it out of the way. Click a curve, such as the rounded corner of an opening, the round end of a slot, or the rim or wall of a round opening (slanted walls and the funnel of an ambient light sensor opening included), and the pop-up shows its radius and diameter. Each measurement is also written to the Console. You can still drag to turn and move the model between clicks, and clicking the kept item again lets it go. Dismissing the pop-up clears your picks so you can measure again; click the ruler button again, or press Esc, to stop. Pixels need a recent keyguard designer file, and are left out for a distance that runs straight through the keyguard's thickness. Two edges at different heights, such as the top of one side of an opening and the bottom of the other on a sloped wall, show the whole distance and also its two parts: across the screen (with pixels) and through the thickness.

## Release 134

- **Snap now lines shapes up with the real top and bottom of a keyguard frame's opening when the keyguard is on posts.** On posts, the frame has a notch along the top of the keyguard's opening for the post, and often a matching one along the bottom. They make the opening taller than the keyguard, so a shape lined up with the opening's top or bottom used to stop short of the frame's edge. Now its top and bottom are where the frame is really cut. This needs version 106 or later of the keyguard designer file. With an older one, a frame for a keyguard on posts offers only the left and right edges of the opening.

## Release 133

- **Snap now finds the opening for the keyguard in every keyguard frame.** Release 131 missed it when the keyguard was much shorter or narrower than the frame, such as a short keyguard slid to the top of a tall case opening, and offered its edges only as “edge of an opening”, with a middle besides. And where the frame has notches for a keyguard's posts, the top or bottom edge it offered was the notch's, a few millimeters out. Now the edges are always exactly where your **keyguard width**, **keyguard height**, **slide keyguard horizontally** and **slide keyguard vertically** put the opening.
- **Snap now lines shapes up with the true outside edges of a keyguard made for a keyguard frame.** Its left and right edges are where your **keyguard width**, **keyguard horizontal tightness of fit** and **slide keyguard horizontally** put them. Its top and bottom edges now come from the keyguard designer file, exactly as it builds the keyguard. That matters for a keyguard on posts, which the file trims back to the post line at the top and lengthens at the bottom to fill the frame's notch. This needs version 105 or later of the keyguard designer file. With an older one, a keyguard on posts offers only its left and right edges, and any other keyguard offers all four from its settings.

## Release 132

- **Snap now lines shapes up with the outside edges of a keyguard made to sit in a keyguard frame.** When you design the keyguard for a frame, a shape you draw, move or size on the “by eye” tab lines its left, right, top or bottom edge up with the matching edge of the keyguard, and the dashed line says so: “left edge of the keyguard”. The keyguard's latches and posts don't count as its edge. These lines follow the keyguard itself, so with a tightness of fit other than 0 they sit a little inside the edges of the frame's opening, which you line up with when you design the frame.

## Release 131

- **Snap now lines shapes up with the edges of a keyguard frame's opening for the keyguard.** When you design a keyguard frame, a shape you draw, move or size on the “by eye” tab lines its left, right, top or bottom edge up with the matching edge of the opening the keyguard sits in, and the dashed line says so: “left edge of the keyguard’s opening”. Its middle is not offered, because it is the middle of the keyguard, which is not a line Snap uses.

## Release 130

- **The app no longer sits on "Loading project…" with nothing to say when the browser stops letting it use your folder.** A browser can stop answering about folders altogether, for every folder you choose, and until now the app simply waited. After ten seconds it now tells you what is happening, at the top of the 3D view and in the Console, with a link to the Known issues page, which says how to clear it. It goes on waiting, so a folder that is only slow (a OneDrive file still downloading, say) still opens.

## Release 129

- **The keyguard shown inside its keyguard frame is now a deeper pink.** With a screenshot behind the frame, the lighter pink was hard to make out. Pink highlights on the frame's own openings take the same deeper pink while the keyguard is shown, and highlights on a keyguard by itself are unchanged.

## Release 128

- **Open Project… no longer does nothing when the browser stops answering about your folder.** Release 127 made the app say so when the browser couldn't open the folder it remembered for you. But the browser can also go quiet without saying anything, and then clicking **Open Project…** or your folder in **Recent projects** still did nothing at all. Now the app shows “Opening” and your folder's name as soon as you click. If the browser hasn't answered within a few seconds, the app tells you it couldn't open the folder and offers **Pick a different folder…** so you can choose it again. And if, after several seconds, the browser still hasn't let the app use your folder, a message says what to do if the browser isn't asking you anything, with a **Pick a different folder…** link of its own. Your designs are safe in the folder the whole time.

## Release 127

- **If the app can't open the folder it remembered for you, it now says so and helps you pick it again.** The browser keeps its own memory of your project folder, and once in a while that memory goes bad, most often after a browser update. Until now, clicking **Open Project…** or your folder in **Recent projects** then did nothing at all, and the only cure was to clear the site's data in the browser's settings. Now a message tells you the folder couldn't be opened, the app forgets it, and the message's **Pick a different folder…** button opens the folder picker so you can choose the same folder again. Your designs are safe the whole time: they live in the folder, not in the browser.
- **Recent projects now ends with Pick a different folder….** With no project open, the **Recent projects** list under **Open Project…** has the same **Pick a different folder…** choice that **Change Project…** has. It always goes straight to the folder picker, skipping the folder the app remembers.
- **Snap's dashed lines now say what they are.** On the “by eye” tab of Custom Openings, each dashed line that appears as a shape lines up carries a label, such as “middle of the screen”, “middle of the grid”, “edge of an opening” or “middle of a support”, so you know exactly what your shape has lined up with. Where two lines fall in the same place, both are named: “middle of the screen and the grid”. The label stays in view however you turn or zoom the keyguard, and moves along its line rather than hide behind the Custom Openings window.
- **Snap now lines shapes up with the edges of the screen and the grid.** As you move or size a shape on the “by eye” tab, its left, right, top or bottom edge lines up with the matching edge of the screen or of the grid, and a ridge or support lines up by its ends, so you can, for example, stop a support exactly at the top of the grid. The label names the edge: “top edge of the grid”, or “left edge of the screen and the grid” where they fall together. Lining up with the grid's edges needs version 100 or later of the keyguard designer file; with an older one, shapes line up with the screen's edges and the grid's middle.
- **A shape you line up with the screen or the grid now stays lined up.** On the “by eye” tab, when **Snap** lines a shape up with the middle or an edge of the screen or of the grid, the app remembers the line, not just the number. If you later change the tablet, the padding or the bars, the shape moves with its line instead of staying a fixed distance from the screen's corner. A support drawn from the grid's left edge to its right edge stays exactly as long as the grid is wide. On the “pixels or millimeters” tab, a number that is lined up says so underneath, for example “= middle of grid” or “starts on left edge of grid”. Dragging the shape off its line, nudging it with the arrow keys or typing a number in its place lets go of the line. Lining up with the middle or edges of something else, such as another opening, still saves a plain number. This needs version 100 or later of the keyguard designer file for the grid; with an older one, only the screen's lines are remembered.
- **Snap no longer lines shapes up with the middle of the keyguard.** Everything on the “by eye” tab is measured from the screen, so a shape lined up with the middle of the keyguard was really placed at a distance from the screen's corner, and changing the case opening could leave it off center. When the sides of your case opening are unequal, the two middles are close enough to mistake for each other. Line shapes up with the middle of the screen or the grid instead.
- **A ridge or support you draw now snaps where it starts.** With **Snap** ticked, the spot where you press to draw a ridge or support lines up with a nearby middle or edge, across and up and down, so a support drawn up from the middle of the screen really sits on that middle. Until now only its length lined up as you drew it, and the bar itself stayed wherever you pressed.

## Release 126

- **You can now add a support by eye.** A support is a flat bar that stiffens the keyguard across an opening without standing above it. The “by eye” tab of Custom Openings has a new **+ Support** button. Press it, then click on the keyguard for a 10 mm support starting where you clicked, or press and drag to draw one across an opening, either across or up and down. A support starts 2 mm wide. Where it meets the keyguard it gets fillets that round off the corners it makes, and they start with the corner radius of the opening you drew it across: a cell's corner radius, or the corner radius of the custom opening it lies in. On the “pixels or millimeters” tab you can change a support's width (under **height / width**), its length and its fillet radius (under **corner radius**), and turn it between 0° and 90°. Supports need version 99 or later of the keyguard designer file; until you have it, the **+ Support** button is greyed out.
- **Shapes can now snap into line on the “by eye” tab.** Tick the new **Snap** box and, as you move or size an opening, ridge or support, its middle lines up with the middle of the keyguard, the middle of the screen, the middle of the grid or the middle of another opening, across and up and down, once it comes close; a dashed line shows what it lined up with. Other openings means your other custom openings, ridges and supports, and every opening the keyguard already has: its cells, its bars and the openings in your openings-and-additions file. A support laid across a cell lines up with the middle of that cell, even though it divides it in two. The middle of the keyguard is the middle of the keyguard itself, so if your case opening's sides are unequal it is not the same line as the middle of the screen. Edges line up too: the left, right, top or bottom edge of the shape you are moving lines up with an edge of another opening, and when you size a shape by a handle, the edge you are dragging does. Whichever line is nearest wins, middle or edge. A ridge or support lines up by its ends as well as its middle, so you can stop a support exactly at the wall of the opening it crosses. Hold **Alt** while you drag to place a shape freely. Nudging with the arrow keys never snaps, and the box stays as you left it. Lining up with the grid needs version 99 or later of the keyguard designer file; with an older one, shapes snap to the keyguard and the screen.

## Release 125

- **Changing the starting corner no longer moves your custom openings.** Switching **starting corner for screen measurements** between upper-left and lower-left used to leave the numbers as they were and measure them from the other corner, so every opening you placed with Custom Openings jumped to the opposite end of the keyguard, top to bottom. Now each opening is re-measured from the new corner, so it stays exactly where it was, just as it does when you change the unit of measure. One Undo takes back the corner and the conversion together. Screen openings typed into your openings-and-additions file are still yours to change.

## Release 124

- **When a file isn't saved, the app no longer says you canceled.** If the Save As window closes without saving an STL, SVG, picture, console or problem report, the console says the file wasn't saved. It explains that Chrome may have refused the folder you chose. Chrome reports this the same way as choosing Cancel, so before this release the app said "export canceled" even when you had clicked Save. Try another folder, such as Downloads. If Chrome refuses every folder, your organization may block saving files from websites, and your IT department can tell you.

## Release 123

- **A project or presets file with saved designs now opens on a saved design.** It shows the first design in the preset list, in your chosen sort order, so a file someone sends you opens on their design instead of the design default values. **design default values** is still first in the list whenever you want it, and it's what you see when nothing has been saved yet. Before you change settings and click **+** to make a new design, check that the preset box shows the design you want to begin from.
- **Importing designs no longer moves you off the design you're working on.** The imported designs are added to the preset list, a message tells you they're there, and your design stays on screen with any unsaved changes intact.

## Release 122

- The **Recent changes** box in Settings → About now shows the keyguard designer file's changes even when you're offline. It no longer has to reach the internet when you open the About tab.

## Release 121

- **You can look back at what's new whenever you like.** Settings → About now has a **Recent changes** box listing every change to the app and to the keyguard designer file over the last three months, newest first, each with its release or version number and the day it came out. It scrolls, and its **Copy** button copies the whole list so you can paste it into a document or an email and print it. The app's own changes are there even offline; the keyguard designer file's need a connection.

## Release 120

- The **?** Help menu has two new links: **How-to videos**, which opens the list of how-to videos on volksswitch.org, and **Documents**, which opens the User Manual, the Quick Reference Card, the Keyguard Data Form and the other documents. "Keyguard how-to pages" is now called **How-to pages**, and **Custom Openings moves** has moved to the bottom of the menu's first section.

## Release 119

- **Changing the screen's unit of measure no longer moves your custom openings.** Openings you placed with Custom Openings were converted to the new unit only if the Custom Openings panel happened to be open. With it closed, a 253-pixel opening became 253 mm and vanished off the screen. Now they are converted whenever you change between pixels and millimeters, so they stay exactly where they were, and one Undo takes back the unit and the conversion together. Screen openings typed into your openings-and-additions file are still yours to change.
- **Undo and Redo in Custom Openings.** The Undo button has moved to the bottom of the Custom Openings panel, and a Redo button now sits beside it. Both work on either tab and remember your changes when you switch between tabs. On the “pixels or millimeters” tab, every change can now be undone: a number you change, a shape or angle you pick, a highlight, and an opening you add or delete. You can also press Ctrl+Z to undo, and Ctrl+Y or Ctrl+Shift+Z to redo.

## Release 118

- On the “by eye” tab of Custom Openings, the Shift and Ctrl keys now work on a shape's handles the way they do in PowerPoint. Hold Shift while dragging a corner handle to keep a rectangle's proportions; hold Ctrl while dragging any handle to grow or shrink the shape around its center instead of from the opposite side; hold both to do both at once. Ctrl on either end of a ridge stretches both ends together, keeping its middle still. You can press or let go of a key in the middle of a drag and the shape changes straight away. The yellow dot that rounds the corners ignores both keys, as in PowerPoint.
- There is a new opening shape: the hot dog, a long opening with fully rounded ends. On the “by eye” tab, drag one of a circle's side handles to stretch it into a hot dog; drag the sides back to equal and it becomes a circle again. A circle's corner handles still keep it a circle. A hot dog has no yellow dot, because its ends are always fully rounded. On the “pixels or millimeters” tab, hot dog is in the shape list and takes only a height and a width. Your openings-and-additions file stores a hot dog as a rectangle with fully rounded corners, so it cuts the same with any keyguard.scad.

## Release 117

- "Include screenshot" no longer tells you to set it to "no" before rendering your design. That advice is for the desktop OpenSCAD program; the app shows your screenshot over the keyguard and always leaves it out of the files you export, so you can leave it on.

## Release 116

- **Your keyguard files no longer have a version number in their names.** The keyguard designer file is now always called `keyguard.scad`, and your saved designs `keyguard.json`, instead of names like `keyguard_v92.scad` and `keyguard_v92.json`. The files in each project folder are renamed the first time you open it with this release. Nothing inside the files changes, and your designs are all still there. The version you have is shown beside the file name at the top of the Customizer, and in Settings → About. Updating the keyguard designer file now simply replaces it, so your saved designs keep the same file for good.
- **Saved designs are no longer missed when their file's name doesn't match the keyguard designer file.** A folder holding, for example, `keyguard_v92.scad` beside `keyguard.json` used to open with only the design default values, as though you had no saved designs, and saving a design then started a second file holding just that one. The app now finds your saved designs whatever their file is called, and gives it the standard name.
- Changing the skill level no longer makes the red * appear beside the preset name. A skill level only changes which settings you can see, so switching it on a design you haven't changed no longer looks like an unsaved change, and closing the tab no longer asks “Leave site?” because of it.

- Settings and Custom Openings now spell color, center, behavior, millimeters and canceled the American way.

## Release 115

- There is a new **?** button beside the Settings button. It opens a short Help menu: a card listing every Custom Openings move, links to the web app guide, the keyguard how-to pages and the known issues on volksswitch.org, Check my setup, Report a problem, and an email to Volksswitch. The menu and the moves card are built into the app, so they work offline and on networks that block volksswitch.org.

- Settings has a new Troubleshooting tab. **Check my setup** looks at your browser, your project folder, whether the app can reach its own address, whether your keyguard file is the newest, and whether the 3D drawing works. It says what to do about anything that's wrong, including when it's one for your IT department.

- **Report a problem**, on the same tab, writes a report you can read in full before it goes anywhere: your note, the app's release, your keyguard file's version, your browser and your design's settings. It leaves out folder, file and design names, and any text engraved on the keyguard is replaced with X's. The app sends nothing itself: you copy the report, open it in an email, or save it as a file.

- The Troubleshooting tab also lists the errors since the app was opened, without the Console's routine messages, and explains the common ones. The Reload the app button is there too, as well as on the About tab.

## Release 114

- If you have unsaved changes — the red * is showing next to the preset name, or Custom Openings is open with changes you haven't saved — and you close the tab or the browser, refresh the page, or go to another address, your browser now asks “Leave site?” first. Choose Cancel to stay and keep your changes.

## Release 113

- You can now round off a 90-degree corner of the keyguard by eye. The “by eye” tab of Custom Openings has a new + Rounded corner button. Press it and every square corner that points outward is ringed — on the keyguard's outside edge, or where openings meet inside it. Move the pointer near one and it lights up; click it to round that corner by 2 mm, or press and drag from it along an edge to choose how much.

- To change a rounded corner afterwards, click it and drag its yellow dot outward to round it more, or inward to round it less. Delete, Ctrl+Z and the arrow keys work as they do for openings. Rounded corners are also listed on the “pixels or millimeters” tab, where their size is in the corner radius column.

- On the “pixels or millimeters” tab, the shape list now offers only rectangle and circle. An opening can no longer be turned into a ridge there, or a ridge into an opening — draw ridges with + Ridge on the “by eye” tab.

- If you have changed anything in Custom Openings — added, moved, resized or deleted an opening, ridge or rounded corner — and then press Cancel (or the ✕, or Escape) without saving, the app now asks before throwing your changes away. Choose Keep editing to go back to them.

## Release 112

- You can now add ridges to the keyguard by eye. The “by eye” tab of Custom Openings has a new + Ridge button. Press it, then click on the keyguard for a 10 mm horizontal ridge starting where you clicked, or press and drag to draw one from that point in the direction you drag, in steps of 45°. Every ridge is 2 mm thick and 2 mm tall, and is built the same way as a ridge instruction written in your openings-and-additions file.

- Working with a ridge works the way it does for rectangular and circular openings. Click a ridge to select it — you don't have to hit it exactly — and a handle appears at each end. Drag a handle to lengthen, shorten or swing that end, again in steps of 45°, or drag the middle to move it. Copying with Ctrl, deleting, Shift-click, the arrow keys and Ctrl+Z all work as they do for rectangular and circular openings. To make several ridges alike, copy one. Press the Shift key while you drag the copy to keep them aligned.

- Ridges are on the “pixels or millimeters” tab too. They are listed with your screen openings, with a new angle column. A ridge's x and y are its left end, or its bottom end if it stands upright — the same rule the openings-and-additions file uses.

## Release 111

- **Saved designs are no longer lost when you set up a folder that has a presets file but no keyguard designer file.** If that file was named anything other than the app's own pattern — for example `keyguard.json` — setting up the folder left it with its old name, and the project then opened with only the design default values, as though you had no saved designs at all. The app now renames whatever presets file it finds to go with the new keyguard designer file, so your designs are there when the project opens. In the rare case of a folder holding more than one, the first one found is used.

## Release 110

- **A project folder without an openings-and-additions file is now given one.** Opening a folder that holds a keyguard designer file but no `openings_and_additions.txt` used to leave the folder as it was and carry on as though the file were there but empty — so there was nothing on disk to edit, and nothing to read about how to write an opening by hand. The app now puts a blank one into the folder as it opens the project. It is an empty starter file: it cuts nothing and changes no keyguard, and it carries the notes explaining what each column means. A file you have already written is never touched, and if the app cannot fetch or write the file it says so in the Console and opens the project exactly as before.

## Release 109

- **You can now start a project with nothing but an empty folder.** Until now you had to go and find the keyguard designer file, and usually an openings-and-additions file, and put them somewhere before the app was any use. Make a new empty folder, point the app at it with **Open Project…**, and the app tells you the folder has no keyguard designer file and offers to set it up with the current one. Accept, and it puts that file — and an openings-and-additions file to start from, if there isn't one already — straight into your folder and opens the project.

- Nothing already in the folder is ever replaced, so an openings-and-additions file you have already written is left exactly as it is. If the folder happens to hold saved designs from an earlier keyguard version, they are renamed to go with the new file, the same way they are when you accept a keyguard update. And because the app names the folder in the question, a folder chosen by mistake can be caught before anything is written to it.

## Release 108

- **Openings placed by eye now show their real shape.** The pink marker on each of your Custom Openings used to be a flat patch lying on the keyguard's face, which told you where the opening was but nothing about how it was formed. It is now the opening's actual shape, so chamfers, slopes and rounded corners are all visible as you work. While you are dragging an opening it goes back to a flat patch — that is what lets it keep up with your hand — and it settles into the real shape the moment you let go.

- **You can now see the screenshot through a highlighted opening.** Highlighting an opening on the openings-and-additions list marked it with a solid pink shape, which hid the very part of the screenshot you were trying to check it against. The pink is now see-through, matching the shapes shown when you place openings by eye, so you can tell at a glance whether an opening sits where it should.

## Release 107

- **A damaged file of saved designs is now named as damaged, instead of quietly appearing empty.** If the file holding your saved designs has been broken — most often by opening it in a text editor and leaving a stray line behind — the app used to open the project as normal with none of your designs listed, giving no hint that anything was wrong. It now tells you the file is damaged and what is wrong with it, and you can carry on designing from the standard settings in the meantime.

- **And in that state the app will not write to that file, so your designs cannot be lost.** Saving, renaming, deleting or importing a design rewrites the whole file, so saving into a file the app had failed to read would have replaced every design in it with the one design you had open. Those actions are now refused with an explanation, and the file is left exactly as it is until you repair or replace it.

## Release 106

- **The Keyguard update window no longer runs off the screen.** When a new version had a lot to say, the window grew so long and thin that its top was cut off and the **Update now**, **Remind me in a week** and **Skip** buttons were pushed out of reach, so it could not be answered at all. It is now wider, never taller than your screen, and when the notes are long they scroll inside it — the buttons always stay in view. The **What’s new** notice you see after the app updates works the same way.

- Words meant to stand out in the update notes now show in **bold**, in both the Keyguard update window and the What’s new notice. They used to appear with asterisks around them.

- The Keyguard update window no longer says the new file comes from GitHub. It has come from the app’s own address since release 102, which is what lets it work on school networks that block GitHub.

## Release 105

## Release 104

- **The app now understands keyguard inset mode.** If your design uses the new **keyguard inset mode** in the keyguard designer — where the app on the tablet has been shrunk to leave a white border around it — the **by eye** tab now places openings against the app rather than against the whole screen whenever your screen measurements are in millimeters, so an opening you place by eye lands in exactly the same spot as the same opening typed on the **pixels or millimeters** tab. Measurements in pixels still start at the corner of your screenshot, because that is where a graphics program measures from, and switching between the two units now carries your openings across correctly instead of leaving them out by the width of the border. The heading above the list of screen openings says which corner you are measuring from.

## Release 103

## Release 102

- **Keyguard file updates now work on school networks.** The offer to update your keyguard.scad used to come from GitHub, an address many school and hospital networks block by name. On those networks the app opened perfectly but never once offered you a newer keyguard file — and said nothing about it, so there was no way to tell. The keyguard file now comes from the same address as the app itself, which your network has already allowed if the app loaded at all. This matters most if you want to place openings **by eye** in pixels, which needs a recent keyguard file.

- **The Console now says what the update check found.** It reports “either your keyguard file is up to date”, or that a newer one is available, or that it could not check — instead of staying silent in every case. Silence used to look identical whether you were current or simply could not reach the check.

## Release 101

- **Place screen openings by eye, on the keyguard itself.** The Custom Openings panel now has two tabs and opens on the new **by eye** tab; the panel you already know is on **pixels or millimeters** beside it, unchanged. On the by eye tab your screen openings appear as translucent pink shapes lying on the keyguard in the viewport, and that is where you work on them. The panel shrinks to a small row of buttons so it keeps out of the way. Both tabs show the same openings, so anything you do on one appears on the other, and Save and Cancel work exactly as before.

- **Adding and shaping an opening.** Choose **+ Rectangle** or **+ Circle** and one arrives in the middle of the screen, 10 mm across with a 2 mm corner. Drag it to move it, drag its handles to resize it, and drag the yellow dot to round a rectangle’s corners — the way you would in PowerPoint. The shape follows your mouse as you drag, and the hole itself is re-cut the moment you let go.

- **Working on several openings at once.** Shift-click adds an opening to the selection so they move together. Hold Ctrl while dragging to leave a copy behind, and Shift while dragging to keep to a straight line. Ctrl+Z takes back a whole drag.

- **Nudging with the arrow keys.** The arrow keys move whatever is selected a millimetre at a time, or ten millimetres with Shift held. Hold an arrow down and the openings slide along; Ctrl+Z afterwards puts them back where they started, rather than undoing one tap at a time.

- **Turning the keyguard while you work.** Dragging anywhere other than an opening still turns the keyguard as it always did, and **Face on** squares the view up again when you want it. An opening can be dragged clear of the screen, which is how you reach the area around it.

- **What stays on the other tab.** Case openings are measured from the case rather than the screen, so there is nothing for the keyguard to show them against — they stay on the pixels-or-millimeters tab. Working by eye in **pixels** also needs an up-to-date keyguard.scad; in millimetres it works with any.
