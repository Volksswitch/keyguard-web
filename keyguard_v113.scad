// Written by Volksswitch <www.volksswitch.org>
//
// To the extent possible under law, the author(s) have dedicated all
// copyright and related and neighboring rights to this software to the
// public domain worldwide. This software is distributed without any
// warranty.
//
// You should have received a copy of the CC0 Public Domain Dedication along with this software.
// If not, see <http://creativecommons.org/publicdomain/zero/1.0/>.
//
// keyguard.scad would not have been possible without the generous help of the following therapists and makers:
//	Justus Reynolds, Angela Albrigo, Kerri Hindinger, Sarah Winn, Matthew Provost, Jamie Cain Nimtz, Ron VanArsdale, 
//  Michael O Daly, Duane Dominick (JDD Printing), Joanne Roybal, Melissa Hoffmann, Annette M. A. Cooprider, 
//  Ashley Larisey, Janel Comerford, Joy Hyzny
//
//
// Version History: see CHANGELOG.md in the same directory as this file.
//
//------------------------------------------------------------------
// Module Index
// Search for "module name(" to jump to any entry.
//------------------------------------------------------------------
//
// TOP-LEVEL GENERATORS
//   keyguard()                          2013  Main 3D-printed keyguard
//   lc_keyguard()                       2295  Laser-cut keyguard
//   keyguard_frame()                    2407  Keyguard frame
//
// SPLITTING
//   split_cut()                               Split the keyguard, or its frame, into halves
//   split_cut_2d()                            Dovetail joint geometry
//   dt_fit()                                  Dovetails fitted to the strips of plastic along the split
//   show_line_split_location()                Visualise the split line
//   echo_dovetails()                          Tell the Console what the dovetails are
//
// FRAME & SNAP-IN MOUNTING
//   add_keyguard_frame_post_slots()     2540  Slots in frame for post mounting
//   add_keyguard_frame_posts()          2554  Posts that attach keyguard to frame
//   add_mounting_posts()                2582  Mounting posts (Via Pro etc.)
//   snap_in_tab_grooves()               7391  Grooves for snap-in tabs in frames
//   add_snap_ins()                      7427  Add snap-in tabs
//   make_snap_ins()                     7466  Single snap-in tab geometry
//
// MOUNTING METHODS
//   case_mounts()                       2902  Dispatch mounting method geometry
//   add_2d_slide_in_tabs()              2924  Slide-in tabs (2D layout)
//   create_2D_slide_in_tab()            2979  Single slide-in tab geometry
//   add_clip_on_strap_pedestals()       3030  Pedestals for clip-on straps
//   add_raised_tabs()                   3076  Raised tabs
//   raised_tab()                        3136  Single raised tab geometry
//   mounting_points()                   3359  Suction-cup / screw mounting points
//   suction_cups()                      3384  Suction cup geometry
//   velcro()                            3416  Velcro slot geometry
//   screw_on_straps()                   3435  Screw-on strap geometry
//   clip_on_straps_groove()             3465  Groove for clip-on straps
//   add_manual_mount_pedestals()        7125  Manually placed strap pedestals (V1 format)
//   add_manual_mount_pedestals_v2()     5126  Manually placed strap pedestals (V2 format)
//   cut_manual_mount_pedestal_slots()   7170  Slots for manually placed pedestals (V1 format)
//   cut_manual_mount_pedestal_slots_v2() 5162 Slots for manually placed pedestals (V2 format)
//
// CLIPS
//   create_clip()                       6194  Standard clip geometry
//   create_mini_clip1()                 6285  Mini clip geometry (variant 1)
//   create_mini_clip2()                 6356  Mini clip geometry (variant 2)
//
// GRID & CELLS
//   trim_keyguard_to_bar()              2569  Trim keyguard height to bar region
//   bars()                              3526  Message / command / status bars
//   bounded_cells()                     3595  Cell openings (bounded by bars)
//   cells()                             3615  Individual cell openings
//   cell_ridges()                       3717  Ridges around cell openings
//   create_cell_insert()                4134  Cell insert / Braille insert
//
// RIDGES & WALLS
//   hridge()                            6089  Horizontal ridge
//   vridge()                            6117  Vertical ridge
//   ridge()                             6147  Ridge at arbitrary angle
//   aridge()                            6175  Arc-shaped ridge
//   circular_wall()                     3777  Circular wall
//   rounded_rectangle_wall()            3789  Rounded-rectangle wall
//   rr_wall1()                          3814  Rounded-rectangle wall (variant 1)
//   rr_wall2()                          3828  Rounded-rectangle wall (variant 2)
//   rr_corner_wall()                    3842  Rounded-rectangle corner wall
//
// OPENINGS & CUTS (high-level)
//   cut_screen_openings()               4280  Apply screen_openings vector (V1 format)
//   cut_screen_openings_v2()            4509  Apply screen_openings vector (V2 format)
//   cut_case_openings()                 5205  Apply case_openings vector (V1 format)
//   cut_case_openings_v2()              4642  Apply case_openings vector (V2 format)
//   cut_tablet_openings()               5256  Apply tablet_openings vector (V1 format)
//   cut_tablet_openings_v2()            4736  Apply tablet_openings vector (V2 format)
//   cut_als_openings()                  5297  Apply ALS openings
//   home_camera()                       3316  Home button and camera openings
//   trim_to_the_screen()                7338  Trim keyguard to screen boundary
//   trim_to_rectangle()                 7347  Trim keyguard to arbitrary rectangle
//   cut_screen()                        7375  Cut out entire screen area
//   cut_app()                           7382  Cut out entire app area
//   cut_grid()                          7382  Cut out grid area
//
// OPENINGS & CUTS (primitives)
//   cut_hole()                          5340  Flip-aware hole cut helper (used by cut_opening)
//   cut_opening()                       5376  Shape-dispatching opening cutter (V1 format)
//   cut_opening_v2()                    5454  Shape-dispatching opening cutter (V2 format)
//   cut_opening_2d()                    5650  2D version of cut_opening (V1 format)
//   cut_opening_2d_v2()                 5671  2D version of cut_opening (V2 format)
//   screen_through_cut_extender()       5437  Prism extender for Manifold through-cuts
//   cut()                               4085  Core 3D cut primitive (chamfered box)
//   cut_2d()                            4126  Core 2D cut primitive
//   hole_cutter()                       3861  Sloped-edge hole (primary)
//   hole_cutter2()                      3964  Sloped-edge hole (variant)
//   hole_cutter_3()                     3948  Sloped-edge hole (variant)
//   hole_cutter_2d()                    4051  2D hole outline
//   create_cutting_tool()               3283  Rotary cutting tool shape
//   create_cutting_tool_2d()            3303  2D rotary cutting tool shape
//
// CASE ADDITIONS
//   adding_plastic()                    5735  Add plastic to case (dispatch, V1 format)
//   adding_plastic_v2()                 4887  Add plastic to case (dispatch, V2 format)
//   place_addition()                    5791  Place a single addition shape (V1 format)
//   place_addition_v2()                 5951  Place a single addition shape (V2 format)
//   add_case_full_height_shapes()       6596  Full-height case addition shapes (V1 format)
//   add_case_full_height_shapes_v2()    5074  Full-height case addition shapes (V2 format)
//   apply_flex_height_shapes()          6967  Add or subtract flexible-height shapes (V1 format)
//   apply_flex_height_shapes_v2()       5037  Add or subtract flexible-height shapes (V2 format)
//   build_addition()                    6658  Build a single addition solid
//   build_trimmed_addition()            7009  Addition solid with edge trimming
//   add_case_cylinders()                7040  Cylindrical mounting posts
//   half_rounded_rectangle()            7093  Half rounded-rectangle primitive
//
// BASE GEOMETRY
//   base_keyguard()                     6427  Outer keyguard body
//   print_fins()                              Built-in supports for the sloped edge
//   edge_fins()                               Built-in supports for shelves and raised tabs
//   chamfer_slice()                     6503  Chamfer layer for keyguard edge
//   case_opening_blank()                6525  Solid fill of case opening area
//   case_opening_blank_2d()             6542  2D version of case opening fill
//
// SCREENSHOT & VISUALISATION
//   show_screenshot()                   7476  Display SVG screenshot layer
//   engrave_emboss_instruction()        7499  Engrave/emboss an opening shape
//   render_oa_highlights()              7226  O&A highlight overlays (web app + preview)
//
// TEXT & BRAILLE
//   add_engraved_text()                 8170  Engrave or emboss text
//   add_braille()                       8099  Add Braille dots from a word
//   word_flat()                         8108  Lay out a word in Braille cells
//   braille_by_row()                    8118  Braille dot pattern by row
//   dots_letter()                       8138  Individual Braille character dots
//
// GEOMETRY HELPERS
//   chamfered_cuboid()                  8029  Cuboid with chamfered top edge
//   chamfered_shape()                   8058  Rounded-rectangle with chamfer
//   rounded_rect()                      4061  Simple rounded rectangle (2D)
//
// DIAGNOSTICS & SETTINGS OUTPUT
//   echo_settings()                     7638  Echo all Customizer settings to console
//   issues()                            7912  Echo known issues / warnings
//   key_settings()                      7955  Echo key parameter summary
//
//------------------------------------------------------------------
// User Inputs
//------------------------------------------------------------------

/*[Keyguard Basics]*/
type_of_keyguard = "3D-Printed"; // [3D-Printed,Laser-Cut]
//not for use with Laser-Cut keyguards
keyguard_thickness = 4.0; // .1
//cannot exceed the keyguard thickness
screen_area_thickness = 4.0; // .1
generate = "keyguard"; //[keyguard,first half of keyguard,second half of keyguard,horizontal clip,vertical clip,horizontal mini clip,vertical mini clip,horizontal micro clip,vertical micro clip,keyguard frame,first half of keyguard frame,second half of keyguard frame,cell insert,case opening test,first layer for SVG/DXF file,Customizer settings]
//not for use with Laser-Cut keyguards
add_print_fins = "yes"; //[yes,no]


/*[Tablet]*/
type_of_tablet = "iPad 9th generation"; //[iPad, iPad2, iPad 3rd generation, iPad 4th generation, iPad 5th generation,iPad 6th generation, iPad 7th generation, iPad 8th generation, iPad 9th generation, iPad 10th generation, iPad 11th generation A16, iPad Pro 9.7-inch, iPad Pro 10.5-inch, iPad Pro 11-inch 1st Generation, iPad Pro 11-inch 2nd Generation, iPad Pro 11-inch 3rd Generation, iPad Pro 11-inch 4th Generation, iPad Pro 11-inch M4, iPad Pro 11-inch M5, iPad Pro 12.9-inch 1st Generation, iPad Pro 12.9-inch 2nd Generation, iPad Pro 12.9-inch 3rd Generation, iPad Pro 12.9-inch 4th Generation, iPad Pro 12.9-inch 5th Generation, iPad Pro 12.9-inch 6th Generation, iPad Pro 13-inch M4, iPad Pro 13-inch M5, iPad mini, iPad mini 2, iPad mini 3, iPad mini 4, iPad mini 5, iPad mini 6, iPad mini 7 A17 Pro, iPad Air, iPad Air 2, iPad Air 3, iPad Air 4, iPad Air 5, iPad Air 11-inch M2, iPad Air 11-inch M3, iPad Air 11-inch M4, iPad Air 13-inch M2, iPad Air 13-inch M3, iPad Air 13-inch M4, Dynavox I-12+, Dynavox Indi, Tobii-Dynavox I-110, Tobii-Dynavox T-15+, Tobii-Dynavox I-13, Tobii-Dynavox I-16, NovaChat 5, NovaChat 5.3, NovaChat 5.4, NovaChat 8.5, NovaChat 12, Chat Fusion 10, Surface 2, Surface 3, Surface Pro 3, Surface Pro 4, Surface Pro 5, Surface Pro 6, Surface Pro 7, Surface Pro 8, Surface Pro 9, Surface Pro X, Surface Go, Surface Go 3, Accent 800-30, Accent 800-40, Accent 1000-20, Accent 1000-30, Accent 1000-40, Accent 1400-20, Accent 1400-30a, Accent 1400-30b, Via Nano, Via Mini, Via Pro, GridPad 10s, GridPad 11, GridPad 12, GridPad 13, GridPad 15, Samsung Galaxy Tab A 8.4, Samsung Galaxy Tab A7 10.4, Samsung Galaxy Tab A7 Lite, Samsung Galaxy Tab A8, Samsung Galaxy Tab A9, Samsung Galaxy Tab A9+, Samsung Galaxy Tab Active 2, Samsung Galaxy Tab Active 3, Samsung Galaxy Tab Active 5, Samsung Galaxy Tab Active 4 Pro, Samsung Galaxy Tab S3, Samsung Galaxy Tab S6, Samsung Galaxy Tab S6 Lite, Samsung Galaxy Tab S7, Samsung Galaxy Tab S7 FE, Samsung Galaxy Tab S7+, Samsung Galaxy Tab S8, Samsung Galaxy Tab S8 Ultra, Samsung Galaxy Tab S8+, Samsung Galaxy Tab S9, Samsung Galaxy Tab S9 FE, Samsung Galaxy Tab S9 FE+, Samsung Galaxy Tab S9 Ultra, Samsung Galaxy Tab S9+, Samsung Galaxy Tab Pro 12.2, Amazon Fire HD 7, Amazon Fire HD 8, Amazon Fire HD 8 Plus, Amazon Fire HD 10, Amazon Fire HD 10 Plus, Amazon Fire Max 11, blank, other tablet]
orientation = "landscape"; //[portrait,landscape]
expose_home_button = "no"; //[yes,no]
home_button_edge_slope = 30;
expose_camera = "no"; //[yes,no]
rotate_tablet_180_degrees = "no"; //[yes,no]
//cannot be used with unequal case opening sides or with keyguard frames
add_symmetric_openings = "no"; //[yes,no]
expose_ambient_light_sensors = "yes"; //[yes,no]


/*[Tablet Case]*/
have_a_case = "yes"; //[yes,no]
height_of_opening_in_case = 170;
width_of_opening_in_case = 245;
case_opening_corner_radius = 5;
case_height = 220;
case_width = 275;
case_thickness = 15;
case_corner_radius = 20;
case_to_screen_depth = 5.0; //.1
top_edge_compensation_for_tight_cases = 0.0; // .1
bottom_edge_compensation_for_tight_cases = 0.0; // .1
left_edge_compensation_for_tight_cases = 0.0; // .1
right_edge_compensation_for_tight_cases = 0.0; // .1


/*[App Layout in px]*/
bottom_of_status_bar = 0; //[0:10000]
bottom_of_upper_message_bar = 0; //[0:10000]
bottom_of_upper_command_bar = 0; //[0:10000]
top_of_lower_message_bar = 0; //[0:10000]
top_of_lower_command_bar = 0; //[0:10000]


/*[App Layout in mm]*/
status_bar_height = 0.0; // .1
upper_message_bar_height = 0.0; // .1
upper_command_bar_height = 0.0; // .1
lower_message_bar_height = 0.0; // .1
lower_command_bar_height = 0.0; // .1


/*[Keyguard Inset Info]*/
//the app has been shrunk to leave an equal border on the left/right and an equal border on the top/bottom of the screen
keyguard_inset_mode = "no"; //[yes,no]
left_inset_size_in_px = 0; //[0:10000]
bottom_inset_size_in_px = 0; //[0:10000]
left_inset_size_in_mm = 0.0; // .1
bottom_inset_size_in_mm = 0.0; // .1
hide_app_region = "no"; //[yes,no]


/*[Bar Info]*/
expose_status_bar = "no"; //[yes,no]
expose_upper_message_bar = "no"; //[yes,no]
expose_upper_command_bar = "no"; //[yes,no]
expose_lower_message_bar = "no"; //[yes,no]
expose_lower_command_bar = "no"; //[yes,no]
bar_edge_slope = 90; 
bar_corner_radius = 2; // .1


/*[Grid Info]*/
number_of_rows = 3;
number_of_columns = 4;
cell_shape = "rectangular"; // [rectangular,circular]
cell_height_in_px = 0;
cell_width_in_px = 0;
cell_height_in_mm = 25;
cell_width_in_mm = 25;
cell_corner_radius = 3;
cell_diameter = 15;


/*[Grid Special Settings]*/
cell_edge_slope = 90;
// example: 3,6,12
cover_these_cells = "";
// example: 5,8 merges cells 5&6 and 8&9
merge_cells_horizontally_starting_at = "";
// example: 3,4 merges cell 3 and the cell above and cell 4 and the cell above
merge_cells_vertically_starting_at = "";
// example: 3,6,12
add_a_ridge_around_these_cells = "";
height_of_ridge = 2.0; // .1
thickness_of_ridge = 2.0; // .1
cell_top_edge_slope = 90;
cell_bottom_edge_slope = 90;
top_padding = 0.0; // .1
bottom_padding = 0.0; // .1
left_padding = 0.0; // .1
right_padding = 0.0; // .1
hide_grid_region = "no"; //[yes,no]


/*[Mounting Method]*/
mounting_method = "- none -"; // [- none -,Suction Cups,Velcro,Screw-on Straps,Clip-on Straps,Posts,Shelf,Slide-in Tabs,Raised Tabs]


/*[Velcro Info]*/
velcro_size = 1; // [1:10mm -3/8 in- Dots, 2:16mm -5/8 in- Dots, 3:20mm -3/4 in- Dots, 4:3/8 in Squares, 5:5/8 in Squares, 6:3/4 in Squares]


/*[Clip-on Straps Info]*/
clip_locations="horizontal only"; //[horizontal only, vertical only, horizontal and vertical]
horizontal_clip_width=20;
vertical_clip_width=20;
distance_between_horizontal_clips=60;
distance_between_vertical_clips=40;
clip_bottom_length = 35;


/*[Posts Info]*/
post_diameter = 4.0; // .1
post_length = 5;
mount_to_top_of_opening_distance = 5; // .1
notch_in_post = "yes"; // [yes,no]
add_mini_tabs = "no"; // [yes,no]
mini_tab_width = 10;
mini_tab_length = 2.0; // .1
mini_tab_inset_distance = 20;
mini_tab_height = 1.0; // .1
rotate_mini_tab = 0;


/*[Shelf Info]*/
shelf_thickness = 2.0; // .1
shelf_depth = 3; // .1
shelf_corner_radius = 5;


/*[Slide-in Tabs Info]*/
slide_in_tab_locations="horizontal only"; //[horizontal only, vertical only, horizontal and vertical]
preferred_slide_in_tab_thickness = 2.0; // .1
horizontal_slide_in_tab_length = 4;
vertical_slide_in_tab_length = 4;
horizontal_slide_in_tab_width=20;
vertical_slide_in_tab_width=20;
distance_between_horizontal_slide_in_tabs=60;
distance_between_vertical_slide_in_tabs=60;


/*[Raised Tabs Info]*/
raised_tab_locations = "horizontal only"; //[horizontal only, vertical only, horizontal and vertical]
raised_tab_height=6;
horizontal_raised_tab_length=8;
horizontal_raised_tab_width=20;
distance_between_horizontal_raised_tabs=60;
vertical_raised_tab_length=8;
vertical_raised_tab_width=20;
distance_between_vertical_raised_tabs=60;
//thickness of each raised tab in mm; the tab is built exactly this thick (a tab with embedded magnets is made thick enough to enclose them)
preferred_raised_tab_thickness=2; // .1
raised_tabs_starting_height = 0.0; // .1
ramp_angle = 30;
embed_magnets = "no"; // [yes, no]
magnet_size = "20 x 8 x 1.5"; // [20 x 8 x 1.5, 40 x 10 x 2]


/*[Keyguard Frame Info]*/
have_a_keyguard_frame = "no"; //[yes,no]
keyguard_frame_thickness = 5.0; // .1
keyguard_height = 160;
keyguard_width = 210;
//slides the contained keyguard left/right within the frame, in mm (+ = right); openings stay registered to the screen
slide_keyguard_horizontally = 0; // .5
//slides the contained keyguard up/down within the frame, in mm (+ = up); openings stay registered to the screen
slide_keyguard_vertically = 0; // .5
keyguard_corner_radius = 2;
mount_keyguard_with = "snap-in tabs"; //[snap-in tabs, posts]
snap_in_tab_on_top_edge_of_keyguard = "yes"; // [yes,no]
snap_in_tab_on_bottom_edge_of_keyguard = "yes"; // [yes,no]
snap_in_tabs_on_left_and_right_edges_of_keyguard = "yes"; // [yes,no]
//the larger the number the tighter the fit, affects only the keyguard frame
post_tightness_of_fit = 0; //[-10:10]
post_extension_distance = 4; // [1:5]
show_keyguard_with_frame = "no"; //[yes,no]
//swings the keyguard shown with the frame up on its posts, in degrees, to see it go in and out (posts only)
rotate_keyguard_on_posts = 0; // [0:15:120]
//adjusts the keyguard height, the larger the number the tighter the fit
keyguard_vertical_tightness_of_fit = 0; // [-1:.1:1]
//adjusts the keyguard width, the larger the number the tighter the fit
keyguard_horizontal_tightness_of_fit = 0; // [-1:.1:1]
//cut the grid cell openings and exposed bars through the frame (wherever the frame overlaps the screen)
cut_cell_openings_and_bars_through_frame = "yes"; //[yes,no]


/*[Split Keyguard Info]*/
split_line_location = 0; // [-300:.1:300]
show_split_line = "no"; //[yes,no]
//the "automatic" types choose the width and location of the dovetails, or trapezoids, for you
split_line_type = "flat"; //[flat,dovetails,automatic dovetails,automatic trapezoids]
//used when split line type is "dovetails"
dovetail_width = 4.0; //[3:.1:8]
//used when split line type is "dovetails"
slide_dovetails = 0; // [-7:.1:7]
//the larger the number the tighter the fit, affects only the second half of the keyguard
tightness_of_dovetail_joint = 0; // [-1:.1:1]


/*[Sloped Keyguard Edge Info]*/
//can only be applied to 3D-printed, rounded-rectangular keyguards
add_sloped_keyguard_edge = "no"; //[yes,no]
sloped_edge_starting_height = 1.0; //.1
horizontal_sloped_edge_width = 10.0; //.1
vertical_sloped_edge_width = 10.0; //.1
case_to_slope_depth = 0.0; //.1
slope_gap = 0.0; //.1
extend_lip_to_edge_of_case = "no"; //[yes,no]


/*[Engraved/Embossed Text]*/
text = "";
//measured in millimeters
text_height = 5.0; //.1
font_style = "normal"; //[normal,bold,italic,bold italic]
keyguard_location = "top surface"; //[top surface,bottom surface]
show_back_of_keyguard = "no"; // [yes,no]
keyguard_region = "screen region"; //[screen region,case region,tablet region]
//positive numbers for embossed text, only on top surface
text_depth = -2.0; // .1
text_horizontal_alignment = "center"; //[left,center,right]
text_vertical_alignment = "center"; //[bottom,baseline,center,top]
text_angle = "horizontal"; // [vertical downward,horizontal,vertical upward,horizontal inverted]
//% of screen, case opening, or tablet width
slide_horizontally = 0; //[0:100]
//% of screen, case opening, or tablet height
slide_vertically = 0; //[0:100]


/*[Cell Inserts]*/
Braille_location = "above opening"; //[above opening, below opening, above and below opening, left of opening, right of opening, left and right of opening]
//separate Braille elements with a comma and no space
Braille_text = "";
// 10 = standard size Braille
Braille_size_multiplier = 10; //[1:30]
add_circular_opening = "yes"; //[yes,no]
diameter_of_opening = 10; // .1
Braille_to_opening_distance = 5.0; // .1
engraved_text = "";
//the larger the number the tighter the fit
insert_tightness_of_fit = 0; //[-1:.1:1]
insert_recess = 0.0; // .1


/*[Free-form and Hybrid Keyguard Openings]*/
//px = pixels, mm = millimeters
unit_of_measure_for_screen = "px"; //[px,mm]
//which corner is (0,0)?
starting_corner_for_screen_measurements = "upper-left"; //[upper-left, lower-left]


/*[Special Actions and Settings]*/
// set this option to "no" before rendering your design
include_screenshot = "no"; //[yes,no]
//screenshot SVG file name
screenshot_filename = "screenshot.svg";
keyguard_display_angle = 0; // [0,30,45,60,75,90]
unequal_left_side_of_case_opening = 0.0; // .1
unequal_bottom_side_of_case_opening = 0.0; // .1
unequal_left_side_of_case = 0;
unequal_bottom_side_of_case = 0;
//see instructions in Console pane
move_screenshot_horizontally = 0.0; // [-50:.1:50]
//see instructions in Console pane
move_screenshot_vertically = 0.0; // [-50:.1:50]
//not for use with laser-cut keyguards
keyguard_edge_chamfer = 1.0; // .1
//not for use with laser-cut keyguards
cell_edge_chamfer = 1.0; // .1
hide_screen_region = "no"; //[yes,no]
//assuming 0.2 mm layers for a total of 0.4 mm
first_two_layers_only = "no"; //[yes,no]
//specify the lower left coordinate (example: 10,50)
trim_to_rectangle_lower_left = "";
//specify the upper right coordinate (example: 80,125)
trim_to_rectangle_upper_right = "";
use_Laser_Cutting_best_practices = "yes"; // [yes,no]
//21 entries e.g., 190,140,10,150,100,20,20,20,20,5,5,5,2,10,4,4,4,10,10,10,10
other_tablet_general_sizes = "";
//3 entries e.g., 1000,1500,0.100
other_tablet_pixel_sizes = "";
//O&A file alternative
my_screen_openings = "";
//O&A file alternative
my_case_openings = "";
//O&A file alternative
my_case_additions = "";
//O&A file alternative
my_tablet_openings = "";




/*[Hidden]*/

// Force-on switch for the translucent pink O&A highlight overlays. The
// overlays auto-show in F5 preview via $preview; they're hidden in F6
// render so STL/3MF exports stay clean. The web app renders in F6
// to produce STLs for the viewport — there $preview is false, so the
// web app passes `-D 'show_oa_highlights="yes"'` to override this default
// and force the overlays into the export. Hidden-section variable so it
// doesn't clutter the Customizer UI but is still -D-settable.
show_oa_highlights = "no";

// Two-render mode for the web app. When "yes", the keyguard itself is
// SKIPPED and only the O&A highlight overlay geometry is emitted, so the
// web app can render keyguard + highlights as two separate STLs and apply a
// pink translucent material to the highlight mesh in Three.js (this wasm
// build has no lib3mf, so the original 3MF-with-color() plan didn't pan out).
only_oa_highlights = "no";

// Off by default so native OpenSCAD users never see the dims echo. The web
// app passes -D echo_dims="yes" to opt in (it parses the line to size the
// screenshot-under-keyguard plane); native OpenSCAD leaves it "no" and the
// echo is silent.
echo_dims = "no";

// Manifold (web app) workaround. When "yes", every screen cell and tablet
// opening gets an extra straight prism (screen_through_cut_extender) that
// pushes the cut clean through the part, removing the near-coincident floor
// sliver that Manifold renders as a membrane/ghost (the TC57 bug). Native
// CGAL handles that sliver fine and does NOT need this; the extra per-opening
// prisms roughly double the boolean cost (2-3x slower renders, no geometric
// difference), so it is OFF by default and native/Customizer renders stay
// fast. The web app passes -D extend_through_cuts="yes" alongside its
// fudge=0.05 Manifold bump (the two are kept independent on purpose).
extend_through_cuts = "no";

// Extra mm the cell/bar through-cuts extend past the screen-area floor and
// below the keyguard bottom (used by screen_through_cut_extender). Larger
// values help Manifold (browser) merge cleanly; CGAL (native) is unaffected.
// Bump up if Manifold leaves a thin floor or wedge. Hidden because it's an
// internal tuning knob, not a design choice — still -D-settable. NOTE: the
// extender (and thus this value) is active natively for SLOPED through-cuts
// too, not only in the web app, so the variable must remain defined.
screen_through_cut_overlap = 2.0; // [0.5:0.1:5]

// Echo the screen-area dimensions and overall thickness so the web app
// can size and position the screenshot-under-keyguard plane in Three.js
// without needing a second metadata render. Also echo the resolved viewport
// camera ($vpt/$vpr/$vpd) so the web app can match OpenSCAD's display angle
// (keyguard_display_angle moves only the camera, not the geometry — there is
// no tilt baked into the exported solid). OpenSCAD evaluates assignments at
// parse time regardless of source order, so this echo can reference globals
// and the $vp* special vars even though they are assigned later in the file.
//
// vrw/hrw (the ACTUAL vertical and horizontal rail widths, after cw/ch have been
// clamped to fit) ride along on the same line so the web app can tell the user
// what the rails came out to. It reports them only when they CHANGE, which needs
// memory of the previous render — something OpenSCAD does not have, so the
// change-detection lives in the web app and the .scad just states the current
// values. They go out as undef when the design has no grid at all (no rows or
// columns, or nothing to put them in), which the web app reads as "nothing to
// report". Native OpenSCAD leaves echo_dims "no" and sees none of this; its
// rail-width report is still key_settings(), for laser-cut SVG/DXF output.
// swp/shp (the screen width and height in PIXELS) ride along too. The web app's
// "by eye" openings editor has to draw the screen area in whatever unit the
// clinician is typing coordinates in, and has to convert those coordinates when
// they switch unit_of_measure_for_screen so the openings stay where they are.
// Both need the pixel size and the millimetre size AT THE SAME TIME, which is why
// these are echoed as the raw pixel figures rather than as the currently-selected
// unit — swm/shm alone cannot say how many pixels wide the screen is, and a
// unit-dependent pair cannot say both at once.
//
// awm/ahm (the APP's width and height in millimetres) ride along for the same
// editor. They equal swm/shm unless keyguard inset mode is on, in which case the
// app has been shrunk inside a border and millimetre coordinates are measured
// from the app, not the screen — so the editor has to draw and record against
// the app to agree with the pixels/millimetres tab. Pixel coordinates still come
// off the full screenshot, which is why the screen pair is still reported too.
//
// grid_is_hidden covers the other way to end up with no rails: the grid is still
// generated, but one of the hide settings cuts it away again. The web app prints
// these rail widths to the clinician's console and reads undef as "no grid", so
// reporting the rails of a grid that has been cut away would simply be untrue.
//
// The no-grid test is written inline rather than hoisted into a variable on
// purpose: a variable's expression IS evaluated in file order (see the
// declaration-order note below), so it would read column_count as undef here,
// whereas an echo statement sees every global's final value.
grid_is_hidden = (hide_screen_region=="yes" || hide_app_region=="yes" || hide_grid_region=="yes");
if (echo_dims=="yes") echo("__KG_DIMS__", swm=swm, shm=shm, awm=awm, ahm=ahm, sat=sat, kt=kt, swp=swp, shp=shp, vpt=$vpt, vpr=$vpr, vpd=$vpd,
                           vrw=(column_count>0 && row_count>0 && grid_width>0 && grid_height>0 && !grid_is_hidden) ? vrw : undef,
                           hrw=(column_count>0 && row_count>0 && grid_width>0 && grid_height>0 && !grid_is_hidden) ? hrw : undef,
                           // the grid's middle, in millimeters on the model, for the
                           // web app's by-eye snapping (Ken, 20 Nov 2026)
                           gcx=(column_count>0 && row_count>0 && grid_width>0 && grid_height>0 && !grid_is_hidden) ? grid_x0 + grid_width/2 : undef,
                           gcy=(column_count>0 && row_count>0 && grid_width>0 && grid_height>0 && !grid_is_hidden) ? grid_y0 + grid_height/2 : undef,
                           // and its edges — left, right, bottom, top — so Snap can line
                           // openings up with them too (Ken, 20 Nov 2026)
                           gx0=(column_count>0 && row_count>0 && grid_width>0 && grid_height>0 && !grid_is_hidden) ? grid_x0 : undef,
                           gx1=(column_count>0 && row_count>0 && grid_width>0 && grid_height>0 && !grid_is_hidden) ? grid_x0 + grid_width : undef,
                           gy0=(column_count>0 && row_count>0 && grid_width>0 && grid_height>0 && !grid_is_hidden) ? grid_y0 : undef,
                           gy1=(column_count>0 && row_count>0 && grid_width>0 && grid_height>0 && !grid_is_hidden) ? grid_y0 + grid_height : undef,
                           // and where the lines that gt and gb name lie: the bottom of the
                           // upper command bar and the top of the lower message bar. They are
                           // the grid's top and bottom only when there is no top or bottom
                           // padding, so the web app checks before it writes gt or gb into an
                           // opening it has lined up (Ken, 20 Nov 2026)
                           gty=(column_count>0 && row_count>0 && grid_width>0 && grid_height>0 && !grid_is_hidden) ? app_y0 + ahm - sbhm - umbhm - ucbhm : undef,
                           gby=(column_count>0 && row_count>0 && grid_width>0 && grid_height>0 && !grid_is_hidden) ? app_y0 + lcbhm + lmbhm : undef,
                           // the outline of a keyguard made for a keyguard frame — left,
                           // right, bottom, top, in millimeters on the model — as
                           // keyguard() builds it: kw by kh, slid by kg_slide, grown by
                           // post_overhang along its bottom edge when it is on posts, and on
                           // posts trimmed to the post line at the top
                           // (trim_keyguard_to_bar) and to the highest exposed bottom bar
                           // (trim_keyguard_to_lower_bar, in screen coordinates). The web
                           // app's Snap lines shapes up with these edges; it cannot work out
                           // the trims itself (Ken, 27 Nov 2026)
                           kgx0=has_frame ? kg_slide[0] - kw/2 : undef,
                           kgx1=has_frame ? kg_slide[0] + kw/2 : undef,
                           kgy0=has_frame ? (posts_lower_bars ? max(kg_slide[1] - kh/2 - post_overhang, kg_lower_cl)
                                                              : kg_slide[1] - kh/2 - post_overhang) : undef,
                           kgy1=has_frame ? (on_frame_posts ? min(kg_slide[1] + kh/2, kg_slide[1] + kg_post_cl)
                                                            : kg_slide[1] + kh/2) : undef,
                           // and the opening the frame houses that keyguard in, as
                           // keyguard_frame() cuts it: keyguard_width by keyguard_height at
                           // kg_slide, widened on posts by the notch along the post line
                           // (add_keyguard_frame_post_relief, hole_dia tall) and, when the
                           // keyguard is grown to fill it, by the same notch along the
                           // bottom — the extents _swing_hits uses. So Snap lines openings
                           // up with the plastic as it really is (Ken, 27 Nov 2026)
                           kox0=has_frame ? kg_slide[0] - keyguard_width/2 : undef,
                           kox1=has_frame ? kg_slide[0] + keyguard_width/2 : undef,
                           koy0=has_frame ? kg_slide[1] - ((mount_keyguard_with=="posts" && post_overhang > 0)
                                                           ? kg_post_cl + post_hole_dia/2 : keyguard_height/2) : undef,
                           koy1=has_frame ? kg_slide[1] + ((mount_keyguard_with=="posts")
                                                           ? max(keyguard_height/2, kg_post_cl + post_hole_dia/2) : keyguard_height/2) : undef,
                           // and every name the "my ... openings" settings accept, with the
                           // value this render gives it, in the unit and from the corner
                           // named alongside. The web app's Custom Openings panel works out
                           // any expression a clinician types with these, exactly as this
                           // file will, so it can draw the opening and check the names
                           // (Ken, 9 Dec 2026). Keep these last on the line: the apps read
                           // the fields above by name, and these hold the same names.
                           vunit=unit_of_measure_for_screen, vcorner=starting_corner_for_screen_measurements,
                           vnames=RESOLVE_NAMES, vvals=RESOLVE_VALUES);

// IMPORTANT — DECLARATION ORDER IN THIS SECTION
// ----------------------------------------------
// OpenSCAD variables are constants evaluated at parse time. In practice this means
// a variable's value is determined by the *last* assignment in the file, but a
// variable used inside another variable's expression must have already appeared
// earlier in the file or the reference will resolve to 0 / undef.
//
// All variables below depend on the User Input parameters above, and many depend
// on other variables earlier in this Hidden section. When adding a new variable:
//   1. Place it AFTER all variables it references.
//   2. Place it BEFORE any variables that reference it.
//   3. Do not insert variables between unrelated groups without checking dependencies.
//
// The rough dependency order is:
//   version / flags → fudge constants → laser-cut variables → tablet data →
//   tablet selection → screen/case geometry → grid geometry → bar geometry →
//   cell geometry → opening/addition helpers → mounting geometry → text/SVG helpers

keyguard_designer_version = 113; //*****************************


// Boolean shorthands for the most-used string comparisons.
// Use these in conditionals instead of comparing against string literals
// directly: a typo in a constant name causes an immediate parse error,
// while a typo in a string literal fails silently.
is_3d_printed     = (type_of_keyguard == "3D-Printed");
is_laser_cut      = (type_of_keyguard == "Laser-Cut");
has_case          = (have_a_case == "yes");
has_frame         = (have_a_keyguard_frame == "yes");
is_landscape      = (orientation == "landscape");
using_px          = (unit_of_measure_for_screen == "px");
lc_best_practices = (use_Laser_Cutting_best_practices == "yes");
screenshotcolor = "magenta";

// the "true" outcome of the following line of code is for controling keyguard frame mounting options
// orientation = (generate=="keyguard frame") ? "landscape" : orientation;

fudge = 0.01;
ff = fudge; // i.e. fudge factor
camera_cut_angle = 50;

//laser-cut variables
acrylic_thickness = 3.175;
acrylic_slide_in_tab_thickness = (lc_best_practices) ?  1 : preferred_slide_in_tab_thickness;
horizontal_acrylic_slide_in_tab_length = (lc_best_practices) ?  acrylic_thickness : horizontal_slide_in_tab_length;
vertical_acrylic_slide_in_tab_length = (lc_best_practices) ?  acrylic_thickness : vertical_slide_in_tab_length;
acrylic_case_corner_radius = (lc_best_practices) ?  2 : case_opening_corner_radius;
sat_incl_acrylic = (is_laser_cut) ? acrylic_thickness : screen_area_thickness;
camera_offset_acrylic = (is_laser_cut) ? sat_incl_acrylic/tan(camera_cut_angle) : 0;


rs_inc_acrylic = (is_3d_printed) ? cell_edge_slope : 90;

bar_edge_slope_inc_acrylic = (is_3d_printed) ? bar_edge_slope : 90;
m_m = (is_3d_printed)  ? mounting_method :
	(is_laser_cut && mounting_method=="Slide-in Tabs") ? "Slide-in Tabs" :
	"- none -";
hbes = (is_3d_printed) ? home_button_edge_slope : 90;


//Tablet Parameters -- 0:Tablet Width, 1:Tablet Height, 2:Tablet Thickness, 3:Screen Width, 4:Screen Height, 
//                     5:Right Border Width, 6:Left Border Width, 7:Bottom Border Height, 8:Top Border Height, 
//                     9:Distance from edge of screen to Home Button, 10:Home Button Height, 11:Home Button Width, 12:Home Button Location,
//                     13:Distance from edge of screen to Camera, 14:Camera Height, 15:Camera Width, 16:Camera Location,
//                     17:Conversion Factors (# vertical pixels, # horizontal pixels, pixel size (mm)), 
//                     18:Tablet Top Left Corner Radius, 19:Tablet Top Right Corner Radius, 20:Tablet Bottom Left Corner Radius, 21:Tablet Bottom Right Corner Radius
iPad_data=[242.9,189.7,13.4,197.0176,147.7632,22.929,22.929,20.959,20.959,11.329,11.2,11.2,2,12.529,4.5,4.5,4,[768,1024,0.1924],10,10,10,10];
iPad2_data=[241.3,185.8,8.8,197.0176,147.7632,22.129,22.129,19.009,19.009,11.329,11.3,11.3,2,11.029,4.5,4.5,4,[768,1024,0.1924],10,10,10,10];
iPad3rdgeneration_data=[241.3,185.8,9.41,197.0176,147.7632,22.129,22.129,19.009,19.009,11.329,11.3,11.3,2,11.029,4.5,4.5,4,[1536,2048,0.0962],10,10,10,10];
iPad4thgeneration_data=iPad3rdgeneration_data;
iPad5thgeneration_data=[240.0,169.47,6.1,197.0176,147.7632,21.479,21.479,10.844,10.844,11.379,14.6,14.6,2,10.409,12.5,4.5,4,[1536,2048,0.0962],10,10,10,10];
iPad6thgeneration_data=iPad5thgeneration_data;
iPad7thgeneration_data=[250.59,174.08,7.5,207.792,155.844,21.386,21.386,9.108,9.108,11.326,12.6,12.6,2,10.316,12.5,4.5,4,[1620,2160,0.0962],10,10,10,10];
iPad8thgeneration_data=iPad7thgeneration_data;
iPad9thgeneration_data=iPad7thgeneration_data;
iPad10thgeneration_data=[248.63,179.51,7.03,227.032,157.768,10.784,10.784,10.861,10.861,0,0,0,0,5.621,5.621,30,1,[1640,2360,0.0962],10,10,10,10];
iPad11thgeneration_A16_data=iPad10thgeneration_data;
iPadPro97inch_data=[240.0,169.47,6.1,197.0176,147.7632,21.479,21.479,10.844,10.844,11.379,14.6,14.6,2,10.379,4.5,4.5,4,[1536,2048,0.0962],10,10,10,10];
iPadPro105inch_data=[250.59,174.08,6.1,213.9488,160.4616,18.307,18.307,6.799,6.799,9.347,14.6,14.6,2,9.107,4.5,4.5,4,[1668,2224,0.0962],10,10,10,10];
iPadPro11inch1stGeneration_data=[247.64,178.52,5.953,229.7256,160.4616,8.943,8.943,9.019,9.019,0,0.0,0.0,2,4.573,4.5,4.5,4,[1668,2388,0.0962],10,10,10,10];
iPadPro11inch2ndGeneration_data=iPadPro11inch1stGeneration_data;
iPadPro11inch3rdGeneration_data=iPadPro11inch1stGeneration_data;
iPadPro11inch4thGeneration_data=iPadPro11inch1stGeneration_data;
iPadPro11inch_M4_data=[249.7,177.51,5.3,232.804,160.4616,8.4333,8.4333,8.5141,8.5141,0,0.0,0.0,2,3.8041,3.5,42.5,1,[1668,2420,0.0962],10,10,10,10];
iPadPro11inch_M5_data=iPadPro11inch_M4_data;
iPadPro129inch1stGeneration_data=[305.69,220.58,6.9,262.8184,197.0176,21.419,21.419,11.769,11.769,11.319,14.6,14.6,2,10.319,4.5,4.5,4,[2048,2732,0.0962],10,10,10,10];
iPadPro129inch2ndGeneration_data=iPadPro129inch1stGeneration_data;
iPadPro129inch3rdGeneration_data=[280.66,214.99,5.908,262.8184,197.0176,9.2,9.2,9.18,9.18,0,0,0,0,4.534,33,4.5,4,[2048,2732,0.0962],10,10,10,10];
iPadPro129inch4thGeneration_data=iPadPro129inch3rdGeneration_data;
iPadPro129inch5thGeneration_data=[280.66,214.99,6.44,262.8184,197.0176,9.2,9.2,9.18,9.18,0,0,0,0,4.534,33,4.5,4,[2048,2732,0.0962],10,10,10,10];
iPadPro129inch6thGeneration_data=iPadPro129inch5thGeneration_data;
iPadPro13inch_M4_data=[281.58,215.53,5.3,264.7424,198.5568,8.4021,8.4021,8.4741,8.4741,0,0,0,0,3.7641,3.5,42,1,[2064,2752,0.0962],10,10,10,10];
iPadPro13inch_M5_data=iPadPro13inch_M4_data;
iPadmini_data=[200.1,134.7,7.2,159.5392,119.6544,20.266,20.266,7.512,7.512,11,10.0,10.0,2,10,12.5,4.5,4,[768,1024,0.1558],10,10,10,10];
iPadmini2_data=[200.1,134.7,7.5,159.5392,119.6544,20.266,20.266,7.512,7.512,11,10.0,10.0,2,10,4.5,4.5,4,[1536,2048,0.0779],10,10,10,10];
iPadmini3_data=iPadmini2_data;
iPadmini4_data=[203.16,134.75,6.1,159.5392,119.6544,21.796,21.796,7.537,7.537,12.286,10.6,10.6,2,11.296,4.5,4.5,4,[1536,2048,0.0779],10,10,10,10];
iPadmini5_data=iPadmini4_data;
iPadmini6_data=[195.43,134.75,6.32,176.5214,115.9152,9.438313,9.438313,9.406902,9.406902,0,0,0,0,5.058313,6,6,4,[1488,2266,0.0779],12,12,12,12];
iPadmini7_A17Pro_data=iPadmini6_data;
iPadAir_data=[240.0,169.5,7.5,197.0176,147.7632,21.479,21.479,10.859,10.859,11.379,10.7,10.7,2,10.379,4.5,4.5,4,[1536,2048,0.0962],10,10,10,10];
iPadAir2_data=[240.0,169.5,6.1,197.0176,147.7632,21.479,21.479,10.844,10.844,11.379,14.6,14.6,2,10.409,4,4,4,[1536,2048,0.0962],10,10,10,10];
iPadAir3_data=[250.59,174.08,6.1,213.9488,160.4616,18.307,18.307,6.799,6.799,9.347,14.6,14.6,2,8.687,4,4,4,[1668,2224,0.0962],10,10,10,10];
iPadAir4_data=[247.64,178.51,6.123,227.032,157.768,10.2697,10.2697,10.3561,10.3561,0,0,0,0,5.03,4.5,4.5,4,[1640,2360,0.0962],12,12,12,12];
iPadAir5_data=iPadAir4_data;
iPadAir11inch_M2_data=[247.64,178.52,6.123,227.032,157.768,10.2897,10.2897,10.3661,10.3661,0,0,0,0,5.8761,4.5,34,1,[1640,2360,0.0962],12,12,12,12];
iPadAir11inch_M3_data=iPadAir11inch_M2_data;
iPadAir11inch_M4_data=iPadAir11inch_M2_data;
iPadAir13inch_M2_data=[280.66,215.0,6.1,262.8184,197.0176,8.9042,8.9042,8.9788,8.9788,0,0,0,0,4.7588,3.5,35,1,[2048,2732,0.0962],12,12,12,12];
iPadAir13inch_M3_data=iPadAir13inch_M2_data;
iPadAir13inch_M4_data=iPadAir13inch_M2_data;
surface_2_data=[275.0,173,8.9,234.432,131.868,20.269,20.269,20.558,20.558,0,0.0,0.0,0,6.24,5.0,50.0,1,[1080,1920,0.1221],5,5,5,5];
surface_3_data=[267.0,187,8.6,227.904,151.936,19.556,19.556,17.537,17.537,0,0.0,0.0,6.24,0,5.0,50.0,1,[1280,1920,0.1187],5,5,5,5];
surface_pro_3_data=[290.0,201,9.1,254.016,169.344,18,18,15.833,15.833,0,0.0,0.0,0,6.24,5.0,50.0,1,[1440,2160,0.1176],5,5,5,5];
surface_pro_4_data=[292.1,201.42,8.45,260.1936,173.4624,15.911,15.911,13.95,13.95,0,0.0,0.0,0,6.24,5.0,50.0,1,[1824,2736,0.0951],5,5,5,5];
surface_pro_5_data=[292.0,201,8.5,260.1936,173.4624,15.861,15.861,13.74,13.74,0,0.0,0.0,0,6.24,5.0,50.0,1,[1824,2736,0.0951],5,5,5,5];
surface_pro_6_data=[292.0,201,8.5,260.1936,173.4624,15.861,15.861,13.74,13.74,0,0.0,0.0,0,6.24,5.0,50.0,1,[1824,2736,0.0951],5,5,5,5];
surface_pro_7_data=[292.0,201,8.5,260.1936,173.4624,15.861,15.861,13.74,13.74,0,0.0,0.0,0,6.24,5.0,50.0,1,[1824,2736,0.0951],5,5,5,5];
surface_pro_8_data=[287,208,9.3,273.888,182.592,6.556,6.556,12.704,12.704,0,0.0,0.0,0,6.24,5.0,50.0,1,[1920,2880,0.0951],5,5,5,5];
surface_pro_9_data=[287,209,9.3,273.888,182.592,6.556,6.556,13.204,13.204,0,0.0,0.0,0,6.24,5.0,50.0,1,[1920,2880,0.0951],5,5,5,5];
surface_pro_x_data=[287,208,7.3,273.888,182.592,6.556,6.556,12.704,12.704,0,0.0,0.0,0,6.24,5.0,50.0,1,[1920,2880,0.0951],5,5,5,5];
surface_go_data=[245,175,8.3,210.78,140.52,17.154,17.154,17.27,17.27,0,0.0,0.0,0,0,0.0,0.0,0,[1200,1800,0.1171],5,5,5,5];
surface_go_2_data=[245,175,8.3,221.76,147.84,11.6635,11.6635,13.58,13.58,0,0.0,0.0,0,0,0.0,0.0,0,[1280,1920,0.1155],5,5,5,5];
surface_go_3_data=[245,175,8.3,221.76,147.84,11.6635,11.6635,13.58,13.58,0,0.0,0.0,0,0,0.0,0.0,0,[1280,1920,0.1155],5,5,5,5];
surface_go_4_data=[245,175,8.3,221.76,147.84,11.6635,11.6635,13.58,13.58,0,0.0,0.0,0,0,0.0,0.0,0,[1280,1920,0.1155],5,5,5,5];
accent_800_30_data=[0,0,0,173,108,0,0,0,0,8,10,10,3,8.5,4.5,4.5,1,[1200,1920,0.090],0,0,0,0];
accent_800_40_data=[0,0,0,173,108,0,0,0,0,8,10,10,3,8.5,4.5,4.5,1,[1200,1920,0.090],0,0,0,0];
accent_1000_20_data=[0,0,0,216.7552,135.472,0,0,0,0,10,10,10,3,11,6,6,1,[800,1280,0.16934],0,0,0,0];
accent_1000_30_data=[0,0,0,216.768,135.48,0,0,0,0,10,10,10,3,10,4,4,1,[1200,1920,0.1129],0,0,0,0];
accent_1000_40_data=[0,0,0,216.768,135.48,0,0,0,0,10,10,10,3,10,4,4,1,[1200,1920,0.1129],0,0,0,0];
accent_1400_20_data=[0,0,0,308.736,173.664,0,0,0,0,0,0.0,0.0,0,0,0.0,0.0,0,[1080,1920,0.1608],0,0,0,0];
accent_1400_30a_data=[0,0,0,310.784,174.816,0,0,0,0,0,0.0,0.0,0,0,0.0,0.0,0,[1440,2560,0.1214],0,0,0,0];
accent_1400_30b_data=[0,0,0,305.664,171.936,0,0,0,0,0,0.0,0.0,0,0,0.0,0.0,0,[2160,3840,0.0796],0,0,0,0];
Via_Pro_data=iPadPro11inch2ndGeneration_data;
Via_Mini_data=iPadmini6_data;
Via_Nano_data=[147.64,71.63,7.81,141.0912,65.0808,3.275,3.275,3.275,3.275,0,0,0,0,0,0,0,0,[1179,2556,0.0552],10,10,10,10];
amazon_fire_hd_7_data=[192,115,9.6,152.064,89.1,19.949,19.949,12.939,12.939,0,0.0,0.0,0,7,4.5,4.5,1,[600,1024,0.1485],10,10,10,10];
amazon_fire_hd_8_data=[202,137,9.7,172.032,107.52,14.989,14.989,14.743,14.743,0,0.0,0.0,0,7,4.5,4.5,1,[800,1280,0.1344],10,10,10,10];
amazon_fire_hd_8_plus_data=[202,137,9.7,172.032,107.52,14.989,14.989,14.743,14.743,0,0.0,0.0,0,7,4.5,4.5,1,[800,1280,0.1344],10,10,10,10];
amazon_fire_hd_10_data=[262,157,9.8,217.728,136.08,22.135,22.135,10.46,10.46,0,0.0,0.0,0,7,4.5,4.5,1,[1200,1920,0.1134],10,10,10,10];
amazon_fire_hd_10_plus_data=[247,166,9.2,217.728,136.08,14.635,14.635,14.96,14.96,0,0.0,0.0,0,7,4.5,4.5,1,[1200,1920,0.1134],10,10,10,10];
amazon_fire_max_11_data=[259.1,163.7,7.5,238.4,143.04,10.3,10.3,10.3,10.3,0,0.0,0.0,0,7,4.5,4.5,1,[1200,2000,0.1192],10,10,10,10];
dynavox_i_12_plus_data=[288,222.5,23,246.3744,184.7808,21,21,13,24,0,0.0,0.0,0,14.5,5,5,1,[768,1024,0.2406],10,10,10,10];
dynavox_indi_data=[239,165,20,216.576,135.36,11.6,11.6,14,16,7,8,8,3,10,3.5,3.5,1,[1200,1920,0.1128],10,10,10,10];
tobii_t_15Plus_data=[352,276,0,307.5,230.5,23,21.5,17,31,0,0,0,0,17,6,6,1,[768,1024,0.3001],17,17,5,5];
tobii_i_110_data=[0,0,0,216.576,135.36,0,0,0,0,10,10,10,3,10,6,35,1,[1200,1920,0.1128],0,0,0,0];
tobii_i_13_data=[322.5,210,0,293.5,165,14.5,14.5,26,16,0,0,0,0,10,5,5,1,[1080,1920,0.1528],10,10,2,2];
tobii_i_16_data=[376,236,0,344.352,193.698,15.5,15.5,25,17,0,0,0,0,10,8.5,8.5,1,[1080,1920,0.17935],10,10,2,2];
gridpad_10s_data=[0,0,0,216.96,135.6,0,0,0,0,0,0.0,0.0,0,0,0.0,0.0,0,[1200,1920,0.113],0,10,10,10];
gridpad_11_data=[0,0,0,257.088,144.612,0,0,0,0,0,0.0,0.0,0,0,0.0,0.0,0,[1080,1920,0.1339],5,5,5,5];
gridpad_12_data=[0,0,0,276.1,155.306,0,0,0,0,0,0.0,0.0,0,0,0.0,0.0,0,[1080,1920,0.1438],5,5,5,5];
gridpad_13_data=[333,228,17,294.912,165.888,19,19,44,19,0,0,0,0,0,0,0,0,[1080,1920,0.1536],15,15,15,15];
gridpad_15_data=[0,0,0,343,193,0,0,0,0,0,0,0,0,0,0,0,0,[1080,1920,0.1787],4,4,4,4];
SamsungGalaxyTabS3_data=[237.3,169,6,197.0424,147.7818,20.129,20.129,10.609,10.609,0,0.0,0.0,0,0,0.0,0.0,0,[1536,2048,0.0962],5,5,5,5];
SamsungGalaxyTabA84_data=[202,125.2,7.1,180.6222,112.8889,10.689,10.689,6.156,6.156,0,0,0,0,0,0,0,0,[1200,1920,0.094074074],10,10,10,10];
SamsungGalaxyTabA7104_data=[247.6,157.4,7,226.7857,136.0714,10.407,10.407,10.664,10.664,0,0,0,0,0,0,0,0,[1200,2000,0.113392857],10,10,10,10];
SamsungGalaxyTabA7Lite_data=[212.5,124.7,8,190.1453,113.5196,11.177,11.177,5.59,5.59,0,0,0,0,0,0,0,0,[800,1340,0.141899441],10,10,10,10];
SamsungGalaxyTabA8_data=[246.8,161.9,6.9,225.7778,141.1111,10.511,10.511,10.394,10.394,0,0,0,0,0,0,0,0,[1200,1920,0.117592593],10,10,10,10];
SamsungGalaxyTabA9_data=[211,124.7,8,190.1453,113.5196,10.427,10.427,5.59,5.59,0,0,0,0,0,0,0,0,[800,1340,0.141899441],10,10,10,10];
SamsungGalaxyTabA9Plus_data=[257.1,168.7,6.9,236.7379,147.9612,10.181,10.181,10.369,10.369,0,0,0,0,0,0,0,0,[1200,1920,0.123300971],10,10,10,10];
SamsungGalaxyTabActive5_data=[213.8,126.8,10.1,172.3251,107.7032,20.737,20.737,9.548,9.548,0,0,0,0,0,0,0,0,[1200,1920,0.08975265],10,10,10,10];
SamsungGalaxyTabActive3_data=[213.8,126.8,9.9,172.3251,107.7032,20.737,20.737,9.548,9.548,0,0,0,0,0,0,0,0,[1200,1920,0.08975265],10,10,10,10];
SamsungGalaxyTabActive2_data=[214.7,127.6,9.9,172.0212,107.5132,21.3394,21.3394,10.0434,10.0434,0,0,0,0,0,0,0,0,[800,1280,0.1344],10,10,10,10];
SamsungGalaxyTabActive4Pro_data=[242.9,170.2,10.2,217.7143,136.0714,12.593,12.593,17.064,17.064,0,0,0,0,0,0,0,0,[1200,1920,0.113392857],10,10,10,10];
SamsungGalaxyTabS6_data=[244.5,159.5,5.7,226.5645,141.6028,8.968,8.968,8.949,8.949,0,0,0,0,0,0,0,0,[1600,2560,0.088501742],10,10,10,10];
SamsungGalaxyTabS6Lite_data=[244.5,154.3,7,226.7857,136.0714,8.857,8.857,9.114,9.114,0,0,0,0,0,0,0,0,[1200,2000,0.113392857],10,10,10,10];
SamsungGalaxyTabS7_data=[253.8,165.3,6.3,237.3139,148.3212,8.243,8.243,8.489,8.489,0,0,0,0,0,0,0,0,[1600,2560,0.09270073],10,10,10,10];
SamsungGalaxyTabS7FE_data=[284.8,185,6.3,267.5885,167.2428,8.606,8.606,8.879,8.879,0,0,0,0,0,0,0,0,[1600,2560,0.104526749],10,10,10,10];
SamsungGalaxyTabS7Plus_data=[285,185,5.7,267.3684,167.2962,8.816,8.816,8.852,8.852,0,0,0,0,0,0,0,0,[1752,2800,0.095488722],10,10,10,10];
SamsungGalaxyTabS8_data=[253.8,165.3,6.3,237.3139,148.3212,8.243,8.243,8.489,8.489,0,0,0,0,0,0,0,0,[1600,2560,0.09270073],10,10,10,10];
SamsungGalaxyTabS8Ultra_data=[326.4,208.6,5.5,313.2667,195.58,6.567,6.567,6.51,6.51,0,0,0,0,0,0,0,0,[1848,2960,0.105833333],10,10,10,10];
SamsungGalaxyTabS8Plus_data=[285,185,5.7,267.3684,167.2962,8.816,8.816,8.852,8.852,0,0,0,0,0,0,0,0,[1752,2800,0.095488722],10,10,10,10];
SamsungGalaxyTabS9_data=[254.3,165.8,5.9,237.3139,148.3212,8.493,8.493,8.739,8.739,0,0,0,0,0,0,0,0,[1600,2560,0.09270073],10,10,10,10];
SamsungGalaxyTabS9FE_data=[254.3,165.8,6.5,235.0265,146.8916,9.637,9.637,9.454,9.454,0,0,0,0,0,0,0,0,[1440,2304,0.102008032],10,10,10,10];
SamsungGalaxyTabS9FEPlus_data=[285.4,185.4,6.5,267.5885,167.2428,8.906,8.906,9.079,9.079,0,0,0,0,0,0,0,0,[1600,2560,0.104526749],10,10,10,10];
SamsungGalaxyTabS9Ultra_data=[326.4,208.6,5.5,314.5774,196.3983,5.911,5.911,6.101,6.101,0,0,0,0,0,0,0,0,[1848,2960,0.106276151],10,10,10,10];
SamsungGalaxyTabS9Plus_data=[285.4,185.4,5.7,267.3684,167.2962,9.016,9.016,9.052,9.052,0,0,0,0,0,0,0,0,[1752,2800,0.095488722],10,10,10,10];
SamsungGalaxyTabPro12_2_data=[295.6,204,8,263.168,164.48,16.172,16.172,19.733,19.733,0,0.0,0.0,0,0,0.0,0.0,0,[1600,2560,0.1028],5,5,5,5];
novachat_5_data=[156.2,76.2,5,121.536,68.364,17.292,17.292,3.896,3.896,0,0.0,0.0,0,0,0.0,0.0,0,[1080,1920,0.0633],5,5,5,5];
novachat_5_3_data=[0,0,0,125.952,70.848,0,0,0,0,0,0,0,0,0,0,0,0,[1440,2560,0.0492],0,0,0,0];
novachat_5_4_data=[0,0,0,121.6128,68.4072,0,0,0,0,0,0,0,0,0,0,0,0,[1080,1920,0.06334],0,0,0,0];
novachat_8_5_data=[0,0,0,172.416,107.76,0,0,0,0,0,0,0,0,0,0,0,0,[1200,1920,0.0898],0,0,0,0];
novachat12_data=[295.6,204,8,263.168,164.48,16.172,16.172,19.733,19.733,0,0.0,0.0,0,0,0.0,0.0,0,[1600,2560,0.1028],5,5,5,5];
chatfusion10_data=[0,0,0,218.496,136.56,0,0,0,0,0,0.0,0.0,0,0,0.0,0.0,0,[1200,1920,0.1138],0,0,0,0];
blank_data=[200,60,3,200,60,0,0,0,0,0,0,0,0,0,0,0,0,[60,200,1],0,0,0,0];
catch_all_data=[400,100,20,216.576,135.36,11.6,11.6,14,16,7,8,8,3,10,3.5,3.5,1,[1200,1920,0.1128],10,10,10,10];


// Tablet dimension lookup: each row is [name, data]. Adding a new tablet
// means adding one row (plus the underlying *_data constant) — no more
// editing a 100+ line chained-ternary expression. Order is preserved purely
// for readability; lookup is by name, not position.
tablet_table = [
    ["iPad",                                          iPad_data],
    ["iPad2",                                         iPad2_data],
    ["iPad 3rd generation",                           iPad3rdgeneration_data],
    ["iPad 4th generation",                           iPad4thgeneration_data],
    ["iPad 5th generation",                           iPad5thgeneration_data],
    ["iPad 6th generation",                           iPad6thgeneration_data],
    ["iPad 7th generation",                           iPad7thgeneration_data],
    ["iPad 8th generation",                           iPad8thgeneration_data],
    ["iPad 9th generation",                           iPad9thgeneration_data],
    ["iPad 11th generation A16",                      iPad11thgeneration_A16_data],
    ["iPad 10th generation",                          iPad10thgeneration_data],
    ["iPad Pro 9.7-inch",                             iPadPro97inch_data],
    ["iPad Pro 10.5-inch",                            iPadPro105inch_data],
    ["iPad Pro 11-inch 1st Generation",               iPadPro11inch1stGeneration_data],
    ["iPad Pro 11-inch 2nd Generation",               iPadPro11inch2ndGeneration_data],
    ["iPad Pro 11-inch 3rd Generation",               iPadPro11inch3rdGeneration_data],
    ["iPad Pro 11-inch 4th Generation",               iPadPro11inch4thGeneration_data],
    ["iPad Pro 11-inch M4",                           iPadPro11inch_M4_data],
    ["iPad Pro 11-inch M5",                           iPadPro11inch_M5_data],
    ["iPad Pro 12.9-inch 1st Generation",             iPadPro129inch1stGeneration_data],
    ["iPad Pro 12.9-inch 2nd Generation",             iPadPro129inch2ndGeneration_data],
    ["iPad Pro 12.9-inch 3rd Generation",             iPadPro129inch3rdGeneration_data],
    ["iPad Pro 12.9-inch 4th Generation",             iPadPro129inch4thGeneration_data],
    ["iPad Pro 12.9-inch 5th Generation",             iPadPro129inch5thGeneration_data],
    ["iPad Pro 12.9-inch 6th Generation",             iPadPro129inch6thGeneration_data],
    ["iPad Pro 13-inch M4",                           iPadPro13inch_M4_data],
    ["iPad Pro 13-inch M5",                           iPadPro13inch_M5_data],
    ["iPad mini",                                     iPadmini_data],
    ["iPad mini 2",                                   iPadmini2_data],
    ["iPad mini 3",                                   iPadmini3_data],
    ["iPad mini 4",                                   iPadmini4_data],
    ["iPad mini 5",                                   iPadmini5_data],
    ["iPad mini 6",                                   iPadmini6_data],
    ["iPad mini 7 A17 Pro",                           iPadmini7_A17Pro_data],
    ["iPad Air",                                      iPadAir_data],
    ["iPad Air 2",                                    iPadAir2_data],
    ["iPad Air 3",                                    iPadAir3_data],
    ["iPad Air 4",                                    iPadAir4_data],
    ["iPad Air 5",                                    iPadAir5_data],
    ["iPad Air 11-inch M2",                           iPadAir11inch_M2_data],
    ["iPad Air 11-inch M3",                           iPadAir11inch_M3_data],
    ["iPad Air 11-inch M4",                           iPadAir11inch_M4_data],
    ["iPad Air 13-inch M2",                           iPadAir13inch_M2_data],
    ["iPad Air 13-inch M3",                           iPadAir13inch_M3_data],
    ["iPad Air 13-inch M4",                           iPadAir13inch_M4_data],
    ["NovaChat 5",                                    novachat_5_data],
    ["NovaChat 5.3",                                  novachat_5_3_data],
    ["NovaChat 5.4",                                  novachat_5_4_data],
    ["NovaChat 8.5",                                  novachat_8_5_data],
    ["NovaChat 12",                                   novachat12_data],
    ["Chat Fusion 10",                                chatfusion10_data],
    ["Surface 2",                                     surface_2_data],
    ["Surface 3",                                     surface_3_data],
    ["Surface Pro 3",                                 surface_pro_3_data],
    ["Surface Pro 4",                                 surface_pro_4_data],
    ["Surface Pro 5",                                 surface_pro_5_data],
    ["Surface Pro 6",                                 surface_pro_6_data],
    ["Surface Pro 7",                                 surface_pro_7_data],
    ["Surface Pro 8",                                 surface_pro_8_data],
    ["Surface Pro 9",                                 surface_pro_9_data],
    ["Surface Pro X",                                 surface_pro_x_data],
    ["Surface Go",                                    surface_go_data],
    ["Surface Go 2",                                  surface_go_2_data],
    ["Surface Go 3",                                  surface_go_3_data],
    ["Surface Go 4",                                  surface_go_4_data],
    ["Accent 800-30",                                 accent_800_30_data],
    ["Accent 800-40",                                 accent_800_40_data],
    ["Accent 1000-20",                                accent_1000_20_data],
    ["Accent 1000-30",                                accent_1000_30_data],
    ["Accent 1000-40",                                accent_1000_40_data],
    ["Accent 1400-20",                                accent_1400_20_data],
    ["Accent 1400-30a",                               accent_1400_30a_data],
    ["Accent 1400-30b",                               accent_1400_30b_data],
    ["Via Nano",                                      Via_Nano_data],
    ["Via Mini",                                      Via_Mini_data],
    ["Via Pro",                                       Via_Pro_data],
    ["Amazon Fire HD 7",                              amazon_fire_hd_7_data],
    ["Amazon Fire HD 8",                              amazon_fire_hd_8_data],
    ["Amazon Fire HD 8 Plus",                         amazon_fire_hd_8_plus_data],
    ["Amazon Fire HD 10",                             amazon_fire_hd_10_data],
    ["Amazon Fire HD 10 Plus",                        amazon_fire_hd_10_plus_data],
    ["Amazon Fire Max 11",                            amazon_fire_max_11_data],
    ["Dynavox I-12+",                                 dynavox_i_12_plus_data],
    ["Tobii-Dynavox T-15+",                           tobii_t_15Plus_data],
    ["Tobii-Dynavox I-110",                           tobii_i_110_data],
    ["Tobii-Dynavox I-13",                            tobii_i_13_data],
    ["Tobii-Dynavox I-16",                            tobii_i_16_data],
    ["Dynavox Indi",                                  dynavox_indi_data],
    ["GridPad 10s",                                   gridpad_10s_data],
    ["GridPad 11",                                    gridpad_11_data],
    ["GridPad 12",                                    gridpad_12_data],
    ["GridPad 13",                                    gridpad_13_data],
    ["GridPad 15",                                    gridpad_15_data],
    ["Samsung Galaxy Tab A 8.4",                      SamsungGalaxyTabA84_data],
    ["Samsung Galaxy Tab A7 10.4",                    SamsungGalaxyTabA7104_data],
    ["Samsung Galaxy Tab A7 Lite",                    SamsungGalaxyTabA7Lite_data],
    ["Samsung Galaxy Tab A8",                         SamsungGalaxyTabA8_data],
    ["Samsung Galaxy Tab A9",                         SamsungGalaxyTabA9_data],
    ["Samsung Galaxy Tab A9+",                        SamsungGalaxyTabA9Plus_data],
    ["Samsung Galaxy Tab Active 5",                   SamsungGalaxyTabActive5_data],
    ["Samsung Galaxy Tab Active 3",                   SamsungGalaxyTabActive3_data],
    ["Samsung Galaxy Tab Active 2",                   SamsungGalaxyTabActive2_data],
    ["Samsung Galaxy Tab Active 4 Pro",               SamsungGalaxyTabActive4Pro_data],
    ["Samsung Galaxy Tab S3",                         SamsungGalaxyTabS3_data],
    ["Samsung Galaxy Tab S6",                         SamsungGalaxyTabS6_data],
    ["Samsung Galaxy Tab S6 Lite",                    SamsungGalaxyTabS6Lite_data],
    ["Samsung Galaxy Tab S7",                         SamsungGalaxyTabS7_data],
    ["Samsung Galaxy Tab S7 FE",                      SamsungGalaxyTabS7FE_data],
    ["Samsung Galaxy Tab S7+",                        SamsungGalaxyTabS7Plus_data],
    ["Samsung Galaxy Tab S8",                         SamsungGalaxyTabS8_data],
    ["Samsung Galaxy Tab S8 Ultra",                   SamsungGalaxyTabS8Ultra_data],
    ["Samsung Galaxy Tab S8+",                        SamsungGalaxyTabS8Plus_data],
    ["Samsung Galaxy Tab S9",                         SamsungGalaxyTabS9_data],
    ["Samsung Galaxy Tab S9 FE",                      SamsungGalaxyTabS9FE_data],
    ["Samsung Galaxy Tab S9 FE+",                     SamsungGalaxyTabS9FEPlus_data],
    ["Samsung Galaxy Tab S9 Ultra",                   SamsungGalaxyTabS9Ultra_data],
    ["Samsung Galaxy Tab S9+",                        SamsungGalaxyTabS9Plus_data],
    ["Samsung Galaxy Tab Pro 12.2",                   SamsungGalaxyTabPro12_2_data],
    ["blank",                                         blank_data],
];

// Look up the row by name. OpenSCAD's built-in search() has fiddly semantics
// when matching whole strings against a 2D table column, so a small recursive
// helper is clearer (and is the same O(N) anyway).
function _lookup_tablet(name, table, i=0) =
    i >= len(table) ? undef :
    (table[i][0] == name) ? table[i][1] :
    _lookup_tablet(name, table, i + 1);

_tablet_hit = _lookup_tablet(type_of_tablet, tablet_table);
tablet_params = (_tablet_hit == undef) ? catch_all_data : _tablet_hit;

if (tablet_params == catch_all_data && type_of_tablet != "blank" && type_of_tablet != "other tablet") {
    echo(str("WARNING: '", type_of_tablet, "' is not a recognised tablet name. ",
             "Check the spelling or select 'other tablet' to enter custom dimensions. ",
             "Using catch-all defaults."));
}


//logic to handle strings/vectors as input
c_t_c = parse_csv_mixed_top(cover_these_cells); // same call handles plain CSV
m_cell_h = parse_csv_mixed_top(merge_cells_horizontally_starting_at); // same call handles plain CSV
m_c_v = parse_csv_mixed_top(merge_cells_vertically_starting_at); // same call handles plain CSV
a_r_a = parse_csv_mixed_top(add_a_ridge_around_these_cells); // same call handles plain CSV

t_t_r_ll = parse_csv_mixed_top(trim_to_rectangle_lower_left); // same call handles plain CSV
t_t_r_ur = parse_csv_mixed_top(trim_to_rectangle_upper_right); // same call handles plain CSV
o_t_g_s = parse_csv_mixed_top(other_tablet_general_sizes); // same call handles plain CSV
o_t_p_s = parse_csv_mixed_top(other_tablet_pixel_sizes); // same call handles plain CSV
	
	
// Tablet variables
ot_test = (type_of_tablet=="other tablet" && len(o_t_g_s)==21) && (len(o_t_p_s)==3);

st_tablet_width = (is_landscape) ? tablet_params[0] : tablet_params[1];
ot_tablet_width = (is_landscape) ? o_t_g_s[0] : o_t_g_s[1];
tablet_width = (ot_test) ? ot_tablet_width : st_tablet_width;
tablet_width_l = (ot_test) ? o_t_g_s[0] : tablet_params[0]; //in landscape mode

st_tablet_height = (is_landscape) ? tablet_params[1] : tablet_params[0];
ot_tablet_height = (is_landscape) ? o_t_g_s[1] : o_t_g_s[0];
tablet_height = (ot_test) ? ot_tablet_height : st_tablet_height;
tablet_height_l = (ot_test) ? o_t_g_s[1] : tablet_params[1]; //in landscape mode

th = tablet_height;	// height of tablet in millimeters
tw = tablet_width;	// width of tablet in millimeters

st_tablet_tl_corner_radius = tablet_params[18];
ot_tablet_tl_corner_radius = o_t_g_s[17]; //this vector is one value shorter than the standard tablet data vector
tablet_tl_corner_radius = (ot_test) ? ot_tablet_tl_corner_radius : st_tablet_tl_corner_radius;

st_tablet_tr_corner_radius = tablet_params[19];
ot_tablet_tr_corner_radius = o_t_g_s[18]; //this vector is one value shorter than the standard tablet data vector
tablet_tr_corner_radius = (ot_test) ? ot_tablet_tr_corner_radius : st_tablet_tr_corner_radius;

st_tablet_bl_corner_radius = tablet_params[20];
ot_tablet_bl_corner_radius = o_t_g_s[19]; //this vector is one value shorter than the standard tablet data vector
tablet_bl_corner_radius = (ot_test) ? ot_tablet_bl_corner_radius : st_tablet_bl_corner_radius;

st_tablet_br_corner_radius = tablet_params[21];
ot_tablet_br_corner_radius = o_t_g_s[20]; //this vector is one value shorter than the standard tablet data vector
tablet_br_corner_radius = (ot_test) ? ot_tablet_br_corner_radius : st_tablet_br_corner_radius;

st_tablet_thickness = tablet_params[2];
ot_tablet_thickness = o_t_g_s[2];
tablet_thickness = (ot_test) ? ot_tablet_thickness : st_tablet_thickness;

st_right_border_width = (is_landscape) ? tablet_params[5] : tablet_params[8];
ot_right_border_width = (is_landscape) ? o_t_g_s[5] : o_t_g_s[8];
pre_right_border_width = (ot_test) ? ot_right_border_width : st_right_border_width;

st_left_border_width = (is_landscape) ? tablet_params[6] : tablet_params[7];
ot_left_border_width = (is_landscape) ? o_t_g_s[6] : o_t_g_s[7];
pre_left_border_width = (ot_test) ? ot_left_border_width : st_left_border_width;

st_top_border_height = (is_landscape) ? tablet_params[8] : tablet_params[6];
ot_top_border_height = (is_landscape) ? o_t_g_s[8] : o_t_g_s[6];
pre_top_border_height = (ot_test) ? ot_top_border_height : st_top_border_height;

st_bottom_border_height = (is_landscape) ? tablet_params[7] : tablet_params[5];
ot_bottom_border_height = (is_landscape) ? o_t_g_s[7] : o_t_g_s[5];
pre_bottom_border_height = (ot_test) ? ot_bottom_border_height : st_bottom_border_height;

right_border_width = (rotate_tablet_180_degrees=="no") ? pre_right_border_width : pre_left_border_width;
left_border_width = (rotate_tablet_180_degrees=="no") ? pre_left_border_width : pre_right_border_width;
top_border_height = (rotate_tablet_180_degrees=="no") ? pre_top_border_height : pre_bottom_border_height;
bottom_border_height = (rotate_tablet_180_degrees=="no") ? pre_bottom_border_height : pre_top_border_height;

st_distance_from_screen_to_home_button = tablet_params[9];
ot_distance_from_screen_to_home_button = o_t_g_s[9];
distance_from_screen_to_home_button = (ot_test) ? ot_distance_from_screen_to_home_button : st_distance_from_screen_to_home_button;

st_home_button_height = (is_landscape) ? tablet_params[10] : tablet_params[11];
ot_home_button_height = (is_landscape) ? o_t_g_s[10] : o_t_g_s[11];
home_button_height = (ot_test) ? ot_home_button_height : st_home_button_height;

st_home_button_width = (is_landscape) ? tablet_params[11] : tablet_params[10];
ot_home_button_width = (is_landscape) ? o_t_g_s[11] : o_t_g_s[10];
home_button_width = (ot_test) ? ot_home_button_width : st_home_button_width;

st_hb_loc = tablet_params[12];
ot_hb_loc = o_t_g_s[12];
st_home_loc = (is_landscape) ? st_hb_loc : search(st_hb_loc,[0,4,1,2,3])[0];
ot_home_loc = (is_landscape) ? ot_hb_loc : search(ot_hb_loc,[0,4,1,2,3])[0];
home_loc = (ot_test) ? ot_home_loc : st_home_loc;

st_distance_from_screen_to_camera = tablet_params[13];
ot_distance_from_screen_to_camera = o_t_g_s[13];
distance_from_screen_to_camera = (ot_test) ? ot_distance_from_screen_to_camera : st_distance_from_screen_to_camera;

st_camera_height = (is_landscape) ? tablet_params[14] : tablet_params[15];
ot_camera_height = (is_landscape) ? o_t_g_s[14] : o_t_g_s[15];
camera_height = (ot_test) ? ot_camera_height : st_camera_height;

st_camera_width = (is_landscape) ? tablet_params[15] : tablet_params[14];
ot_camera_width = (is_landscape) ? o_t_g_s[15] : o_t_g_s[14];
camera_width = (ot_test) ? ot_camera_width : st_camera_width;

st_c_loc = tablet_params[16];
ot_c_loc = o_t_g_s[16];
st_cam_loc = (is_landscape) ? st_c_loc : search(st_c_loc,[0,4,1,2,3])[0];
ot_cam_loc = (is_landscape) ? ot_c_loc : search(ot_c_loc,[0,4,1,2,3])[0];
cam_loc = (ot_test) ? ot_cam_loc : st_cam_loc;

swap=[0,3,4,1,2];
home_button_location = (rotate_tablet_180_degrees=="no") ? home_loc : swap[home_loc];
camera_location = (rotate_tablet_180_degrees=="no") ? cam_loc : swap[cam_loc];

case_opening_corner_radius_incl_acrylic = (is_3d_printed) ? case_opening_corner_radius : max(case_opening_corner_radius,acrylic_case_corner_radius);


// Case and Screen variables
coh = (has_case) ? height_of_opening_in_case : 0;
cow = (has_case) ? width_of_opening_in_case : 0;
cocr = case_opening_corner_radius_incl_acrylic;

c_h = case_height;
c_w = case_width;
c_cr = case_corner_radius;
ctsd = case_to_screen_depth;

vtf = keyguard_vertical_tightness_of_fit;
htf = keyguard_horizontal_tightness_of_fit;

//overall keyguard measurements - not, necessarily, the size of the keyguard opening in a keyguard frame
kw = (!has_case && !has_frame) ? tablet_width : 
	 (has_case && !has_frame) ? cow :
															 keyguard_width+htf;
kh = (!has_case && !has_frame) ? tablet_height : 
	 (has_case && !has_frame) ? coh :
															 keyguard_height+vtf;
tt1cr = tablet_tl_corner_radius;
ttrcr = tablet_tr_corner_radius;
tb1cr = tablet_bl_corner_radius;
tbrcr = tablet_br_corner_radius;

r180 = rotate_tablet_180_degrees; // boolean, is camera on right and home button on left
tcr	= (r180=="no") ? [tt1cr,ttrcr,tb1cr,tbrcr] : [tbrcr,tb1cr,ttrcr,tt1cr];

cocria = case_opening_corner_radius_incl_acrylic;

kcrf = keyguard_corner_radius;  // the keyguard corner radius when in a frame

// kcr order is [top-left, top-right, bottom-left, bottom-right]. When mounted with posts
// the user's keyguard_corner_radius is ignored: the post end (top) is square so it clears
// the post reliefs, and the non-post end (bottom) gets a 2 mm radius so the keyguard is
// less likely to catch in the corners of the frame opening.
kcr = (!has_case && !has_frame) ? tcr :
	 (has_case && !has_frame) ? [cocria,cocria,cocria,cocria] :
	 (mount_keyguard_with == "posts") ? [0,0,2,2] :
															 [kcrf,kcrf,kcrf,kcrf];

fw = (has_case && has_frame) ? cow : 
      (!has_case && has_frame) ? tw :
	  0;
fh = (has_case && has_frame) ? coh : 
      (!has_case && has_frame) ? th :
	  0;
fcr = (has_case && has_frame) ? [cocria,cocria,cocria,cocria] : 
      (!has_case && has_frame) ? tcr :
	  [0,0,0,0];

// offset that slides the contained keyguard (its slab + snap-in tabs/posts) and the
// frame's matching hole/grooves/post-slots within the frame. In mm,
// + = right/up. No-op without a frame. Screen/cell openings stay registered to the
// screen (0,0), so sliding moves which portion of the screen the keyguard covers.
kg_slide = (has_frame) ? [slide_keyguard_horizontally, slide_keyguard_vertically, 0] : [0,0,0];

st_screen_width = (is_landscape) ? tablet_params[3] : tablet_params[4];
ot_screen_width = (is_landscape) ? o_t_g_s[3] : o_t_g_s[4];
screen_width = (ot_test) ? ot_screen_width : st_screen_width;
swm = screen_width;

st_screen_height = (is_landscape) ? tablet_params[4] : tablet_params[3];
ot_screen_height = (is_landscape) ? o_t_g_s[4] : o_t_g_s[3];
screen_height = (ot_test) ? ot_screen_height : st_screen_height;
shm = screen_height;

st_ps = tablet_params[17]; //pixel settings
ot_ps = (ot_test) ? o_t_p_s : [0,0,0]; //pixel settings

ps = (type_of_tablet=="other tablet") ? ot_ps : st_ps; //pixel settings
shp = (is_landscape) ? ps[0] : ps[1]; // screen height in pixels
swp = (is_landscape) ? ps[1] : ps[0]; // screen width in pixels
mpp =  ps[2]; // millimeters per pixel
ppm = 1/mpp; // pixels per millimeter

lec = left_edge_compensation_for_tight_cases;  // applies with or without a frame: with a frame it narrows the openings in the framed keyguard
rec = right_edge_compensation_for_tight_cases;
bec = bottom_edge_compensation_for_tight_cases;
tec = top_edge_compensation_for_tight_cases;

equal_tablet_border_left = (tablet_width-swm)/2;
equal_tablet_border_bottom = (tablet_height-shm)/2;
equal_co_border_left = (cow-swm)/2;
equal_co_border_bottom = (coh-shm)/2;

unequal_tablet_left_side_offset = left_border_width-equal_tablet_border_left;
unequal_tablet_bottom_side_offset = bottom_border_height-equal_tablet_border_bottom;

unequal_co_left_side_offset = (unequal_left_side_of_case_opening>0) ? unequal_left_side_of_case_opening-equal_co_border_left : 0;
unequal_co_bottom_side_offset = (unequal_bottom_side_of_case_opening>0) ? unequal_bottom_side_of_case_opening-equal_co_border_bottom : 0;
						
unequal_left_side_offset = (!has_case) ? unequal_tablet_left_side_offset : unequal_co_left_side_offset;
unequal_bottom_side_offset = (!has_case) ? unequal_tablet_bottom_side_offset : unequal_co_bottom_side_offset;
							
// the size of the case borders accounting for edge compensation							
adj_case_border_left = (unequal_left_side_of_case_opening>0) ? unequal_left_side_of_case_opening : equal_co_border_left;
adj_case_border_right = cow-swm-adj_case_border_left;	

adj_case_border_bottom = (unequal_bottom_side_of_case_opening>0) ? unequal_bottom_side_of_case_opening : equal_co_border_bottom;
adj_case_border_top = coh-shm-adj_case_border_bottom;	
		
msh = move_screenshot_horizontally;
if (msh != 0){
	slide_h = round((equal_co_border_left + msh)*10)/10;
	echo();
	echo(str("Set 'unequal left side of case opening' to ", slide_h, " then set 'move screen horizontally' to 0"));
	echo();
}
msv = move_screenshot_vertically;
if (msv != 0){
	slide_v = round((equal_co_border_bottom + msv)*10)/10;
	echo();
	echo(str("Set 'unequal bottom side of case opening' to ", slide_v, " then set 'move screen vertically' to 0"));
	echo();
}

//for calculating split line location from edge of keygaurd with mounting options
horiz_sit = (slide_in_tab_locations=="horizontal only" ||  slide_in_tab_locations=="horizontal and vertical");
vert_sit = (slide_in_tab_locations=="vertical only" ||  slide_in_tab_locations=="horizontal and vertical");
horiz_rt = (raised_tab_locations=="horizontal only" || raised_tab_locations=="horizontal and vertical");
vert_rt  = (raised_tab_locations=="vertical only"   || raised_tab_locations=="horizontal and vertical");

split_add = (mounting_method=="Slide-in Tabs" && horiz_sit && is_landscape)  ? horizontal_slide_in_tab_length :
            (mounting_method=="Slide-in Tabs" && vert_sit  && !is_landscape) ? vertical_slide_in_tab_length :
            (mounting_method=="Raised Tabs"   && horiz_rt  && is_landscape)  ? horizontal_raised_tab_length :
            (mounting_method=="Raised Tabs"   && vert_rt   && !is_landscape) ? vertical_raised_tab_length :
            (mounting_method=="Shelf")   ? shelf_depth :
            (mounting_method=="Posts")   ? post_length :
            0;
				
							
// origin location variables
tablet_x0 = -tablet_width/2;
tablet_y0 = -tablet_height/2;

case_x0 = -cow/2;
case_y0 = -coh/2;

screen_x0 = -swm/2;
screen_y0 = -shm/2;

// The app rectangle. Identical to the screen unless keyguard inset mode is on, in which
// case the app has been shrunk to leave an equal border on the left and right of the
// screen and an equal border on the top and bottom, so the app stays centered on the
// screen. Millimeter measurements of the app are taken against THIS rectangle; pixel
// measurements come off a full-screen screenshot and stay screen-relative.
// The inset sizes may be given in either unit - millimeters if supplied, otherwise pixels.
// The right inset matches the left, and the top inset matches the bottom.
inset_left = (left_inset_size_in_mm != 0) ? left_inset_size_in_mm : left_inset_size_in_px*mpp;
inset_bottom = (bottom_inset_size_in_mm != 0) ? bottom_inset_size_in_mm : bottom_inset_size_in_px*mpp;
inset_mode = (keyguard_inset_mode=="yes" && (inset_left > 0 || inset_bottom > 0));
if (keyguard_inset_mode=="yes" && !inset_mode)
	echo("WARNING: keyguard inset mode is on but the left and bottom inset sizes are 0 - the full screen is being used.");

awm = (inset_mode) ? swm - inset_left*2 : swm; // app width in millimeters
ahm = (inset_mode) ? shm - inset_bottom*2 : shm; // app height in millimeters

app_x0 = -awm/2;
app_y0 = -ahm/2;

// the border between the screen and the app, in screenshot pixels, used to convert a
// pixel measurement taken from the screenshot into a distance from the app's edge
vbp = (inset_mode && mpp > 0) ? inset_bottom/mpp : 0;
vb_u = (using_px) ? vbp : 0; // the same border expressed in the working unit

keyguard_x0 = (!has_case) ? tablet_x0 : -kw/2;
keyguard_y0 = (!has_case) ? tablet_y0 : -kh/2;

generate_keyguard = generate=="keyguard" || generate=="first half of keyguard" || generate=="second half of keyguard" || generate=="first layer for SVG/DXF file";


// origin location abbreviations
tx0 = tablet_x0-unequal_tablet_left_side_offset;
ty0 = tablet_y0-unequal_tablet_bottom_side_offset;

cox0 = case_x0;
coy0 = case_y0;

kx0 = keyguard_x0;
ky0 = keyguard_y0;

// kfx0 = keyguard_frame_x0;
// kfy0 = keyguard_frame_y0;

sx0 = screen_x0;
sy0 = screen_y0;

// Origin for openings and additions placed against the screen: millimeter measurements
// are taken from the app's corner, pixel measurements from the screenshot's corner.
osx0 = (using_px) ? sx0 : app_x0;
osy0 = (using_px) ? sy0 : app_y0;


//** Variables for use in txt files and here
//tablet and case variables
	sxo = (r180=="no") ? 1 : -1; // sign of x offset
	syo = (r180=="no") ? 1 : -1; // sign of y offset
	
	xtls = (r180=="no") ? 0: tablet_width_l; // x location of the left side of the tablet adjusted for swapping camera and home button
	xtrs = (r180=="no") ? tablet_width_l: 0; // x location of the right side of the tablet adjusted for swapping camera and home button
	ytbs = (r180=="no") ? 0: tablet_height_l; // y location of the bottom side of the tablet adjusted for swapping the camera and home button
	ytts = (r180=="no") ? tablet_height_l: 0; // y location of the top side of the tablet adjusted for swapping the camera and home button
	
	xols = (r180=="no") ? 0 : cow+keyguard_horizontal_tightness_of_fit/10-ff; // x location of the left side of the case opening adjusted for swapping camera and home button
	xors = (r180=="no") ? cow+keyguard_horizontal_tightness_of_fit/10-ff : 0; // x location of the right side of the case opening adjusted for swapping camera and home button
	yobs = (r180=="no") ? 0 : coh+keyguard_vertical_tightness_of_fit/10-ff; // y location of the bottom side of the case opening adjusted for swapping the camera and home button
	yots = (r180=="no") ? coh+keyguard_vertical_tightness_of_fit/10-ff : 0; // y location of the top side of the case opening adjusted for swapping the camera and home button
	
	lcow = (cow-swm)/2; // the default width of the left side of case opening when in landscape mode
	bcoh = (coh-shm)/2; // the default height of the bottom side of case opening when in landscape mode

//screen variables
	//test whether the app measurements have been provided in pixels based on a screenshot
	// px_measurements = ((bottom_of_status_bar>0 || bottom_of_upper_message_bar>0 || bottom_of_upper_command_bar>0 || top_of_lower_message_bar>0 ||
		// top_of_lower_command_bar>0) && ((bottom_of_status_bar>=bottom_of_upper_message_bar && bottom_of_upper_message_bar>=bottom_of_upper_command_bar && bottom_of_upper_command_bar>=top_of_lower_message_bar && top_of_lower_message_bar>=top_of_lower_command_bar) || (bottom_of_status_bar<=bottom_of_upper_message_bar && bottom_of_upper_message_bar<=bottom_of_upper_command_bar && bottom_of_upper_command_bar<=top_of_lower_message_bar && top_of_lower_message_bar<=top_of_lower_command_bar))); 
	px_measurements = ((bottom_of_status_bar>0 || bottom_of_upper_message_bar>0 || bottom_of_upper_command_bar>0 || top_of_lower_message_bar>0 || top_of_lower_command_bar>0));

	px_complete = px_measurements
		&& bottom_of_status_bar<=bottom_of_upper_message_bar && bottom_of_upper_message_bar<=bottom_of_upper_command_bar && bottom_of_upper_command_bar<=top_of_lower_message_bar && top_of_lower_message_bar<=top_of_lower_command_bar;

	//if app measurements been provided in pixels have they been taken from the top or bottom of the screenshot?
	px_measurements_start = (bottom_of_status_bar < top_of_lower_command_bar) ? "top" : "bottom";
	
	nc = number_of_columns;
	nr = number_of_rows;
	
	//the following values depend on the setting in the Freeform and hybrid Openings section
	sh = (using_px) ? shp : ahm;
	sw = (using_px) ? swp : awm;
	
// app variables - used in opentings_and_additions.txt file

	sbbp = bottom_of_status_bar; //status bar bottom in pixels
	umbbp = bottom_of_upper_message_bar; //upper message bar bottom in pixels
	ucbbp = bottom_of_upper_command_bar; //upper command bar bottom in pixels
	lmbtp = top_of_lower_message_bar; //top of lower message bar in pixels
	lcbtp = top_of_lower_command_bar; //top of lower command bar in pixels
	// lmbbp = top_of_lower_command_bar; //lower message bar bottom in pixels
	// lcbbp = (px_measurements_start=="top") ?  shp : 0; //lower command bar bottom in pixels
	

	// In keyguard inset mode the screenshot shows a white border around the app, and a
	// bar edge can be entered inside it - the screenshot's own edge for a bar with no
	// height, or 0 for a bar left unset. Either way that edge IS the app's edge as far as
	// the bars are concerned, so a position in the border is pulled in to the app's edge
	// before bar heights are taken as differences. Left raw, the border was counted as
	// part of the neighbouring bar and the grid came out one border short. The border is
	// the same size top and bottom, so the app spans vbp..shp-vbp whichever edge the
	// measurements start from. No-op without an inset.
	function app_px(p) = (vbp > 0) ? min(max(p, vbp), shp - vbp) : p;

	sbhp = (sbbp==0) ? 0 : max(0, (px_measurements_start=="top") ? app_px(sbbp) - vbp : shp - vbp - app_px(sbbp)); // height of status bar in pixels
	umbhp = (umbbp==0) ? 0 : max(0, (px_measurements_start=="top") ? app_px(umbbp) - app_px(sbbp) : app_px(sbbp) - app_px(umbbp)); // height of upper message bar in pixels
	ucbhp = (ucbbp==0) ? 0 : max(0, (px_measurements_start=="top") ? app_px(ucbbp) - app_px(umbbp) : app_px(umbbp) - app_px(ucbbp)); // height of upper command bar in pixels
	lmbhp = (lmbtp==0) ? 0 : max(0, (px_measurements_start=="top") ? app_px(lcbtp) - app_px(lmbtp) : app_px(lmbtp) - app_px(lcbtp)); // height of lower message bar in pixels
	lcbhp = (lcbtp==0) ? 0 : max(0, (px_measurements_start=="top") ? shp - vbp - app_px(lcbtp) : app_px(lcbtp) - vbp); // height of lower command bar in pixels
	
// Convert a bar measurement to the working unit (mm or px depending on using_px).
// px_val: the bar height derived from pixel input; mm_val: the bar height parameter in mm.
function bar_height(px_val, mm_val) =
	(px_measurements && using_px)   ? px_val :
	(px_measurements && !using_px)  ? px_val * mpp :
	(!px_measurements && !using_px) ? mm_val :
	mm_val * ppm;

	sbh  = bar_height(sbhp,  status_bar_height);        // status bar height
	umbh = bar_height(umbhp, upper_message_bar_height); // upper message bar height
	ucbh = bar_height(ucbhp, upper_command_bar_height); // upper command bar height
	lmbh = bar_height(lmbhp, lower_message_bar_height); // lower message bar height
	lcbh = bar_height(lcbhp, lower_command_bar_height); // lower command bar height


	sbb = (starting_corner_for_screen_measurements=="upper-left") ? vb_u + sbh : sh - vb_u - (sbh); //status bar bottom
	umbb = (starting_corner_for_screen_measurements=="upper-left") ?  vb_u + sbh + umbh : sh - vb_u - (sbh + umbh); // upper message bar bottom
	ucbb = (starting_corner_for_screen_measurements=="upper-left") ? vb_u + sbh + umbh + ucbh : sh - vb_u - (sbh + umbh + ucbh); // upper command bar bottom
	lmbt = (starting_corner_for_screen_measurements=="upper-left") ? sh - vb_u - lcbh - lmbh : vb_u + lcbh + lmbh; // lower message bar top
	lmbb = (starting_corner_for_screen_measurements=="upper-left") ? sh - vb_u - lcbh : vb_u + lcbh; // lower message bar bottom
	lcbb = (starting_corner_for_screen_measurements=="upper-left") ? sh - vb_u : vb_u; // lower command bar bottom

	hloc = home_loc;  // home button location: 1,2,3,4 (adjusted for orientation)
	hbd = distance_from_screen_to_home_button;
	hbh = home_button_height;
	hbw = home_button_width;
	cloc = cam_loc;  // camera location: 1,2,3,4 (adjusted for orientation)
	cmd = distance_from_screen_to_camera;
	cmh = camera_height;
	cmw = camera_width;
	
// variables for laying out the bars and the grid - all in millimeters
sbhm = (px_measurements) ? sbhp * mpp : status_bar_height; // status bar height
umbhm = (px_measurements) ? umbhp * mpp : upper_message_bar_height; // upper message bar height
ucbhm = (px_measurements) ? ucbhp * mpp : upper_command_bar_height; // upper command bar height
lmbhm = (px_measurements) ? lmbhp * mpp : lower_message_bar_height; /// lower message bar height
lcbhm = (px_measurements) ? lcbhp * mpp : lower_command_bar_height; /// lower command bar height

// if keyguard will go in a case, determine if edge compensation will affect bar width and by how much
adj_lec = (has_case) ? max(lec-adj_case_border_left,0) : 0;  // positive if lec is larger than the left border
adj_rec = (has_case) ? max(rec-adj_case_border_right,0) : 0;  // positive if rec is larger than the right border

bar_width = awm - adj_lec - adj_rec;

// if keyguard will go in a case, determine if edge compensation will affect bar height and by how much
adj_tec =(has_case) ?  max(tec-adj_case_border_top,0) : 0;  // positive if tec is larger than the top border
adj_bec = (has_case) ? max(bec-adj_case_border_bottom,0) : 0;  // positive if tec is larger than the bottom border

sbh_adjust = (adj_tec>0) ? sbhm - adj_tec : sbhm;
umbh_adjust = (adj_tec>sbhm) ? umbhm-(adj_tec-sbhm)  : umbhm;
ucbh_adjust = (adj_tec>sbhm+umbhm) ? ucbhm - (adj_tec - sbhm - umbhm) : ucbhm;
lmbh_adjust = (adj_bec>lcbhm) ? lmbhm - (adj_bec - lcbhm) : lmbhm;
lcbh_adjust = (adj_bec>0) ? lcbhm - adj_bec : lcbhm;

bcr = bar_corner_radius;

//Grid variables in millimeters
grid_width = awm - left_padding - right_padding;
grid_height = ahm - sbhm - umbhm - ucbhm - top_padding - bottom_padding - lmbhm - lcbhm;

grid_x0 = app_x0 + left_padding;
grid_y0 = app_y0 + bottom_padding + lmbhm + lcbhm;

	gw = (!using_px) ? grid_width : grid_width * ppm;
	gh = (!using_px) ? grid_height : grid_height * ppm;
	// bar width (Ken, 20 Nov 2026): the width the bars are actually cut at — the
	// app's width less whatever left and right edge compensation (lec/rec) takes
	// past the case border, as bar_width — in the working unit like gw
	bw = (!using_px) ? bar_width : bar_width * ppm;
	gt = ucbb;  // grid top
	gb = lmbt;  // grid bottom
	// grid left and right (Ken, 20 Nov 2026): x positions of the grid's own edges,
	// measured exactly as a screen opening's x is (from osx0, in the working unit),
	// so gr - gl == gw
	gl = (!using_px) ? grid_x0 - osx0 : (grid_x0 - osx0) * ppm;  // grid left
	gr = gl + gw;  // grid right

	// The app's own edges, for txt files, in the same working unit as the grid
	// variables above. Without keyguard inset mode the app fills the screen and
	// these are simply the screen's width, height and edges. With it on, the app
	// sits inside a border: aw/ah shrink to the app, and at/ab move in from the
	// screen's edges by that border whenever the working unit is px (a px
	// coordinate is measured from the screenshot, which shows the whole screen).
	// In mm the coordinates are already measured from the app, so at/ab are simply
	// its own top and bottom. vb_u carries whichever of the two applies.
	aw = (!using_px) ? awm : awm * ppm;  // app width
	ah = (!using_px) ? ahm : ahm * ppm;  // app height
	at = (starting_corner_for_screen_measurements=="upper-left") ? vb_u : sh - vb_u;  // app top
	ab = (starting_corner_for_screen_measurements=="upper-left") ? sh - vb_u : vb_u;  // app bottom
	
	gwm = grid_width;  // grid width in millimeters
	ghm = grid_height;  // grid height in millimeters
	
	tp = (px_measurements) ? top_padding * ppm : top_padding; // top padding for txt files
	bp = (px_measurements) ? bottom_padding * ppm : bottom_padding; // bottom padding for txt files
	lp = (px_measurements) ? left_padding * ppm : left_padding; // left padding for txt files
	rp = (px_measurements) ? right_padding * ppm : right_padding; // right padding for txt files
		
chamfer_angle_stop = 45;

//next instruction doesn't allow for acrylic sheets that are other than 3.15 mm thick - but only impacts display of keyguard since laser cutting uses
//   only the first layer for SVG/DXF file export
kt = (is_laser_cut) ? 3.175: 
     (has_frame && keyguard_thickness > keyguard_frame_thickness) ? keyguard_frame_thickness :
	 keyguard_thickness;
	 
//misc variables
kec = (keyguard_thickness > keyguard_edge_chamfer) ? keyguard_edge_chamfer : keyguard_thickness -.1;
chamfer_slices = keyguard_edge_chamfer/.2;
chamfer_slice_size = .2;

$fn=64;


//handle the instance where a system like an Accent
system_with_no_case = ((tablet_width==0) || (tablet_height == 0)) && (!has_case);

//cell variables
column_count = (system_with_no_case) ? 0 : number_of_columns;
row_count = (system_with_no_case) ? 0 : number_of_rows;

max_cell_width = grid_width/column_count;
max_cell_height = grid_height/row_count;
minimum__acrylic_rail_width = (!lc_best_practices) ?  1 : 2;

cell_w = (cell_width_in_mm==0) ? cell_width_in_px*mpp : cell_width_in_mm;
cell_h = (cell_height_in_mm==0) ? cell_height_in_px*mpp : cell_height_in_mm;
cw = (cell_w*number_of_columns>gwm) ? floor(gwm/number_of_columns)-1 : cell_w;
ch = (cell_h*number_of_rows>ghm) ? floor(ghm/number_of_rows)-1 : cell_h;

if(((cw!=cell_w) || (ch!=cell_h)) && (column_count!=0 && row_count!=0 && cell_shape!="circular") && (!px_measurements || px_complete) && grid_height>0 && grid_width>0){
	echo();
	if(ch!=cell_h) echo(str("The cell height has been adjusted to ", ch, " mm (or ", round(ch*ppm), " px) in order to fit properly."));
	if(cw!=cell_w) echo(str("The cell width has been adjusted to ", cw, " mm (or ", round(cw*ppm), " px) in order to fit properly."));
	echo();
}

vrw = grid_width/number_of_columns - cw;
hrw = grid_height/number_of_rows - ch;

// // this module should go away after "n" releases or "m" months when people have had a chance to move beyond 66- versions
// echo_upgrade_recommendations(cw,ch,cell_edge_slope,screen_area_thickness);

	ccr = cell_corner_radius;
	
	hor = (using_px) ? height_of_ridge * ppm : height_of_ridge;
	tor = (using_px) ? thickness_of_ridge * ppm : thickness_of_ridge;

min_actual_cell_dim = min(cw,ch);
acrylic_cell_corner_radius = max(min_actual_cell_dim/10,cell_corner_radius);
first_ocr = (is_laser_cut && lc_best_practices) ? acrylic_cell_corner_radius : cell_corner_radius;
ocr = min(first_ocr, min_actual_cell_dim/2);

sata = sat_incl_acrylic;
sat = min(kt,sata); // thiness of the grid and bar region of the keyguard which can't exceed the overall keyguard Thickness

horizontal_slide_in_tab_length_incl_acrylic = (is_3d_printed) ? horizontal_slide_in_tab_length : horizontal_acrylic_slide_in_tab_length;
vertical_slide_in_tab_length_incl_acrylic = (is_3d_printed) ? vertical_slide_in_tab_length : vertical_acrylic_slide_in_tab_length;
slide_in_tab_thickness = (is_3d_printed) ? min(kt-0.65, preferred_slide_in_tab_thickness) : acrylic_slide_in_tab_thickness;

col_first_trim = (lec>left_padding+vrw/2+adj_case_border_left && has_case) ? lec-left_padding-vrw/2-adj_case_border_left : 0;
col_last_trim = (rec>right_padding+vrw/2+adj_case_border_right && has_case) ? rec-right_padding-vrw/2-adj_case_border_right: 0;
row_first_trim = (bec>bottom_padding+lmbhm+lcbhm+hrw/2+adj_case_border_bottom && has_case) ? bec - bottom_padding - lmbhm - lcbhm - hrw/2 -adj_case_border_bottom: 0;
row_last_trim = (tec>top_padding+sbhm+umbhm+ucbhm+hrw/2+adj_case_border_top && has_case) ? tec-top_padding-sbhm-umbhm-ucbhm-hrw/2-adj_case_border_top : 0;


cts = (is_laser_cut) ? 90 :
		(is_3d_printed && cell_top_edge_slope == 90) ? cell_edge_slope : cell_top_edge_slope;  
cbs = (is_laser_cut) ? 90 :
		(is_3d_printed && cell_bottom_edge_slope == 90) ? cell_edge_slope : cell_bottom_edge_slope;  
		
cell_top_offset = screen_area_thickness*cos(cell_edge_slope); //this is actually the maximum value since edge compensation can override
		
cec = cell_edge_chamfer;


//home button and camera location variables
home_x_loc = (home_button_location==1) ? screen_x0+swm/2 
	: (home_button_location==2) ? screen_x0+swm+distance_from_screen_to_home_button 
	: (home_button_location==3) ? screen_x0+swm/2 
	: screen_x0-distance_from_screen_to_home_button;

home_y_loc = (home_button_location==1) ? screen_y0+shm+distance_from_screen_to_home_button 
	: (home_button_location==2) ? screen_y0+shm/2
	: (home_button_location==3) ? screen_y0-distance_from_screen_to_home_button 
	: screen_y0+shm/2 ;
	
cam_x_loc = (camera_location==1) ? screen_x0+swm/2 
	: (camera_location==2) ? screen_x0+swm+distance_from_screen_to_camera 
	: (camera_location==3) ? screen_x0+swm/2 
	: screen_x0-distance_from_screen_to_camera ;
	
cam_y_loc = (camera_location==1) ? screen_y0+shm+distance_from_screen_to_camera 
	: (camera_location==2) ? screen_y0+shm/2 
	: (camera_location==3) ? screen_y0-distance_from_screen_to_camera 
	: screen_y0+shm/2;

//velcro variables
velcro_diameter = 
    (velcro_size==1)? 10
  : (velcro_size==2)? 16
  : (velcro_size==3)? 20
  : (velcro_size==4)? 10
  : (velcro_size==5)? 16
  : 20;
  
strap_cut_to_depth = 9.25 - 3.1 - 3.5; // length of bolt - thickness of acrylic mount - height of nut

//sloped keyguard edge variables
hsew = horizontal_sloped_edge_width;
vsew = vertical_sloped_edge_width;
sew = min(hsew, vsew); // backward-compatible alias used in openings_and_additions.txt
sg = max(slope_gap, 0); // vertical lift of the sloped face to open a tape gap (non-negative)


// general case mount veriables
ulos = unequal_left_side_offset;
ulbs = unequal_bottom_side_offset;


//clip-on strap variables
horizontal_pedestal_width = horizontal_clip_width + 10;
vertical_pedestal_width = vertical_clip_width + 10;

horizontal_slot_width = horizontal_clip_width+2;
vertical_slot_width = vertical_clip_width+2;

// Clip-on strap groove cross-section (wedge profile that clip hooks snap into)
groove_depth = 3;          // depth of each wedge groove in mm
groove_slot_width = 3;     // width of groove at base in mm
groove_slant = 1;          // horizontal lean of groove walls over groove_depth in mm
groove_setback = 2;        // distance from case edge to the start of the groove in mm

// Clip-on strap pedestal geometry
pedestal_base_size = 7;    // side length of the pedestal base square in mm
pedestal_taper = 0.8;      // linear_extrude scale: top face shrinks to this fraction of the base
pedestal_edge_inset = 4.3; // distance from case-opening edge to pedestal centre in mm
pedestal_corner_inset = 4; // inward offset from pedestal width boundary toward clip centre in mm

// Manually placed strap pedestal geometry (ped1–ped4 in case_additions)
manual_pedestal_edge_inset = 4.3;   // inset from keyguard-opening edge to pedestal centre in mm (matches pedestal_edge_inset so add_clip_on_strap_pedestals can share the ped1-4 V2 placer)
manual_pedestal_slot_inset = 1.25;  // offset from keyguard edge to groove-slot centre in mm

// Clip viewport layout (positions paired clips side-by-side when rendered individually)
clip_display_separation = 35; // x-offset to visually separate the two clips in mm
clip_display_gap = 10;        // extra y-clearance between paired clips beyond case_thickness/2 in mm

// Shared clip body geometry (used by create_clip, create_mini_clip1, create_mini_clip2)
clip_chamfer_depth = 2;    // edge chamfer depth on all clip variants (mm)
clip_chamfer_leg   = 2.1;  // chamfer triangle leg — slightly overcuts depth for a clean boolean difference
clip_spur_profile  = [[0,0],[1,-3],[3,-3],[2,0]]; // grip spur cross-section polygon

pedestal_height = (!has_case)? 0 :
				  (!has_frame) ? max(case_to_screen_depth - kt,0) :
				  max(case_to_screen_depth - keyguard_frame_thickness,0);
vertical_offset = (!has_frame) ? kt/2 + pedestal_height-groove_depth+ff : // bottom of cut for clip-on strap
												  keyguard_frame_thickness/2 + pedestal_height-groove_depth+ff;
h_clip_reach = (!has_case)? 6 :
			 (add_sloped_keyguard_edge=="no")? (case_width-kw)/2+5 :
			 (extend_lip_to_edge_of_case=="no")? (case_width-cow)/2-hsew+6 :
			 7;
v_clip_reach = (!has_case)? 6 :
			 (add_sloped_keyguard_edge=="no")? (case_height-kh)/2+5 :
			 (extend_lip_to_edge_of_case=="no")? (case_height-coh)/2-vsew+6 :
			 7;
no_clips = (add_sloped_keyguard_edge=="yes" && keyguard_thickness<case_to_screen_depth); //the keyguard has to reach to the top of the case edge if using sloped edges

// slide-in tab variables

// raised-tab variables

//shelf variables
shelf_t = (!has_frame) ? min(shelf_thickness,keyguard_thickness) : min(shelf_thickness,keyguard_frame_thickness);
scr = shelf_corner_radius;


// bar variables

// keyguard frame variables
groove_size = 1.2;
groove_width = 30;
snap_in_size = .8;
snap_in_width = 25;
post_len = post_extension_distance;

// A keyguard on posts in a keyguard frame, turned 180 degrees (Ken, 24 Nov 2026). Cases
// that mount the tablet either way up need the keyguard to go into the frame either way
// round. The frame's top edge has a notch for the post (add_keyguard_frame_post_relief,
// hole_dia tall, centred on the post line). When nothing is exposed along the top, the
// post line IS the keyguard's top edge, so the notch reaches post_overhang past the
// opening. The frame cuts the same notch along its bottom edge, and the keyguard grows by
// post_overhang along its bottom edge to fill it, so its latch still reaches the frame
// and the keyguard is the same height whichever way round it goes. post_overhang is 0
// when an exposed top bar puts the post line at least hole_dia/2 inside the opening: those
// keyguards turn 180 degrees already, with their post ends in the frame's bottom pockets,
// and nothing about them changes. The opening becomes taller than keyguard_height by
// post_overhang at each end; clinicians size these openings by eye.
kg_post_cl = min(keyguard_height/2,
                 (expose_upper_command_bar == "yes" && ucbhm > 0) ? ahm/2-sbhm-umbhm-ucbhm :
                 (expose_upper_message_bar == "yes" && umbhm > 0) ? ahm/2-sbhm-umbhm :
                 (expose_status_bar == "yes"        && sbhm  > 0) ? ahm/2-sbhm :
                                                                     keyguard_height/2);
post_hole_dia = kt - post_tightness_of_fit/10;
on_frame_posts = has_case && has_frame && mount_keyguard_with=="posts";
post_overhang = (on_frame_posts) ? max(0, kg_post_cl + post_hole_dia/2 - keyguard_height/2) : 0;

// Exposing a bottom bar cuts a window down through the keyguard's bottom edge, which can
// leave nothing to carry the bottom latch: with a top bar also exposed it came out as a
// loose sliver of plastic, attached to nothing (measured 24 Nov 2026). A keyguard on posts
// then gets no bottom latch (Ken, 24 Nov 2026).
//
// Side latches follow their own setting alone, whatever the keyguard is mounted with
// (Ken, 27 Nov 2026; until then a keyguard on posts got them only with a bottom bar
// exposed). They sit on the opening's centre line, so they line up whichever way round
// the keyguard goes. Posts sit on the top edge, so there is never a top latch on posts.
//
// The frame has a groove on an edge exactly when a latch meets that edge (Ken, 27 Nov
// 2026; until then the top and bottom grooves were cut always, and the side grooves for
// every snap-in-tab keyguard). A keyguard on posts goes into its frame either way round,
// so its bottom latch can meet either edge and gets a groove at both — the top one only
// while "snap in tab on top edge of keyguard" is "yes" (Ken, 27 Nov 2026).
posts_lower_bars = on_frame_posts && ((expose_lower_message_bar=="yes" && lmbhm>0) ||
                                      (expose_lower_command_bar=="yes" && lcbhm>0));
side_latches = snap_in_tabs_on_left_and_right_edges_of_keyguard=="yes";
bottom_latch = snap_in_tab_on_bottom_edge_of_keyguard=="yes" && !posts_lower_bars;
top_latch    = snap_in_tab_on_top_edge_of_keyguard=="yes" && mount_keyguard_with=="snap-in tabs";
top_groove    = top_latch    || (mount_keyguard_with=="posts" && bottom_latch &&
                                  snap_in_tab_on_top_edge_of_keyguard=="yes");
bottom_groove = bottom_latch;

// The bottom counterpart of the top bar trim (Ken, 24 Nov 2026). Exposing a bottom bar
// uncovers everything below it, as exposing a top bar uncovers everything above it, so a
// keyguard on posts is cut off along the top of its highest exposed bottom bar. Without
// that, the plastic beside the bar's window was left hanging below the grid as two thin
// prongs. In screen coordinates, like the bar windows themselves; clamped to the keyguard's
// own bottom edge. The side latches sit on the centre line, well above it.
kg_lower_cl = max(-keyguard_height/2,
                  (expose_lower_message_bar == "yes" && lmbhm > 0) ? -ahm/2+lcbhm+lmbhm :
                  (expose_lower_command_bar == "yes" && lcbhm > 0) ? -ahm/2+lcbhm :
                                                                      -keyguard_height/2);

//Braille and cell insert variables
bsm = Braille_size_multiplier/10; //Braille size multiplier
braille_a = " abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ";
braille_d = [0,32,40,48,52,36,56,60,44,24,28,34,42,50,54,38,58,62,46,26,30,35,43,29,51,55,39,32,40,48,52,36,56,60,44,24,28,34,42,50,54,38,58,62,46,26,30,35,43,29,51,55,39];
insert_thickness = sat-insert_recess;
e_t = engraved_text;

// // // //Blissymbol parameter from customizer
// // // //concept must match STL filename (without the .stl)
// // // Bliss_concept = "";

// // // //Blissymbol variables
// // // apos2 = search("'", Bliss_concept)[0];
// // // bycw = apos2 == undef ? Bliss_concept :
	 // // // apos2 > 0 ?
		// // // strcat(concat(substr(Bliss_concept,0,apos2),substr(Bliss_concept,apos2 + 1))):
		// // // "";
// // // path = (Bliss_concept !="") ? "Bliss concepts/" : "";
// // // filename = (Bliss_concept !="") ? bycw : "";
// // // path_and_filename = (path != "" && filename != "") ? str(path,filename,".stl") : "";

///**** these next two lines should be derivable or replaced by values above
case_thick = (!has_case)? tablet_thickness+kt : case_thickness+max(kt-case_to_screen_depth,0);

//currently only openings for ambient light sensors - may need to become specific to ALS if other types of openings are added - especially if they don't map to tablet models in the same way that ALS openings do
// V2 format: [ID, shape, height, width, corner, x, y, cb, anchor, surface, length, thickness, [es], [sp]]
als_openings=[
	/* iPad 1st generation */
	[[ "1ALS1",         "c",   2.5,   0,   0,   xtls+sxo*10.4,            ytbs+syo*94.9,    0,   "",   "",   0,   0,   [60],   [] ]],

	/* iPad 2nd, 3rd, & 4th generation */
	[[ "23ALS1",        "c",   2.0,   0,   0,   xtls+sxo*6.7,             ytbs+syo*92.9,    0,   "",   "",   0,   0,   [60],   [] ]],

	/* iPad 5th & 6th generation */
	[[ "56ALS1",        "c",   3.5,   0,   0,   xtls+sxo*11.07,           ytbs+syo*80.34,   0,   "",   "",   0,   0,   [60],   [] ]],

	/* iPad 7th & 8th generation */
	[[ "78ALS1",        "c",   3.5,   0,   0,   xtls+sxo*11.03,           ytbs+syo*82.64,   0,   "",   "",   0,   0,   [60],   [] ]],

	/* iPad 9th generation */
	// the first entry copied for consistency with ready-made-designs
	[[ "78ALS1",        "c",   3.5,   0,   0,   xtls+sxo*11.03,           ytbs+syo*82.64,   0,   "",   "",   0,   0,   [60],   [] ],
	[  "9ALS1",         "c",   3.5,   0,   0,   xtls+sxo*11.03,           ytbs+syo*21.83,   0,   "",   "",   0,   0,   [60],   [] ],
	[  "9ALS2",         "c",   3.5,   0,   0,   xtls+sxo*11.03,           ytts-syo*21.53,   0,   "",   "",   0,   0,   [60],   [] ]],

	/* iPad 10th & 11th generation */
	[[ "10ALS1",        "c",   3.5,   0,   0,   xtls+sxo*35.02,           ytts-syo*4.53,    0,   "",   "",   0,   0,   [60],   [] ],
	[  "10ALS2",        "c",   3.5,   0,   0,   xtls+sxo*(tw-111.15),     ytts-syo*5.24,    0,   "",   "",   0,   0,   [60],   [] ]],

	/* iPad Pro 9.7-inch */
	[[ "9.7ALS1",       "c",   3.0,   0,   0,   xtls+sxo*13.55,           ytbs+syo*18.86,   0,   "",   "",   0,   0,   [60],   [] ],
	[  "9.7ALS2",       "c",   3.0,   0,   0,   xtls+sxo*13.55,           ytts-syo*18.86,   0,   "",   "",   0,   0,   [60],   [] ]],

	/* iPad Pro 10.5-inch */
	[[ "10.5ALS1",      "c",   2.5,   0,   0,   xtls+sxo*9.62,            ytbs+syo*18.72,   0,   "",   "",   0,   0,   [60],   [] ],
	[  "10.5ALS2",      "c",   2.5,   0,   0,   xtls+sxo*9.62,            ytts-syo*18.72,   0,   "",   "",   0,   0,   [60],   [] ]],

	/* iPad Pro 11, 1st & 2nd generation  & Via Pro*/
	[[ "11-12ALS1",     "c",   3.5,   0,   0,   xtls+sxo*4.37,            ytbs+syo*30.73,   0,   "",   "",   0,   0,   [60],   [] ],
	[  "11-12ALS2",     "c",   3.5,   0,   0,   xtls+sxo*4.37,            ytts-syo*30.73,   0,   "",   "",   0,   0,   [60],   [] ]],

	/* iPad Pro 11, 3rd & 4th generation */
	[[ "11-34ALS1",     "c",   4.0,   0,   0,   xtls+sxo*3.60,            ytbs+syo*43.49,   0,   "",   "",   0,   0,   [60],   [] ],
	[  "11-34ALS2",     "c",   4.0,   0,   0,   xtls+sxo*3.60,            ytts-syo*43.49,   0,   "",   "",   0,   0,   [60],   [] ]],

	/* iPad Pro 12.9, 1st generation */
	[[ "12.9-1ALS1",    "c",   2.5,   0,   0,   xtls+sxo*13.41,           ytbs+syo*18.48,   0,   "",   "",   0,   0,   [60],   [] ],
	[  "12.9-1ALS2",    "c",   2.5,   0,   0,   xtls+sxo*13.41,           ytts-syo*18.48,   0,   "",   "",   0,   0,   [60],   [] ]],

	/* iPad Pro 12.9, 2nd generation */
	[[ "12.9-2ALS1",    "c",   2.5,   0,   0,   xtls+sxo*11.07,           ytbs+syo*22.38,   0,   "",   "",   0,   0,   [60],   [] ],
	[  "12.9-2ALS2",    "c",   2.5,   0,   0,   xtls+sxo*11.07,           ytts-syo*22.38,   0,   "",   "",   0,   0,   [60],   [] ]],

	/* iPad Pro 12.9, 3rd generation */
	[[ "12.9-3ALS1",    "c",   3.8,   0,   0,   xtls+sxo*4.37,            ytbs+syo*30.73,   0,   "",   "",   0,   0,   [60],   [] ],
	[  "12.9-3ALS2",    "c",   3.8,   0,   0,   xtls+sxo*4.37,            ytts-syo*30.73,   0,   "",   "",   0,   0,   [60],   [] ]],

	/* iPad Pro 12.9, 4th generation */
	[[ "12.9-4ALS1",    "c",   3.8,   0,   0,   xtls+sxo*3.5,             ytbs+syo*30.72,   0,   "",   "",   0,   0,   [60],   [] ],
	[  "12.9-4ALS2",    "c",   3.8,   0,   0,   xtls+sxo*3.5,             ytts-syo*30.72,   0,   "",   "",   0,   0,   [60],   [] ]],

	/* iPad Pro 12.9, 5th & 6th generation */
	[[ "12.9-56ALS1",   "c",   3.8,   0,   0,   xtls+sxo*4.13,            ytbs+syo*43.49,   0,   "",   "",   0,   0,   [60],   [] ],
	[  "12.9-56ALS2",   "c",   3.8,   0,   0,   xtls+sxo*4.13,            ytts-syo*43.49,   0,   "",   "",   0,   0,   [60],   [] ]],

	/* iPad Mini */
	[[ "MiniALS1",      "c",   2.0,   0,   0,   xtls+sxo*10.7,            ytts-syo*71.8,    0,   "",   "",   0,   0,   [60],   [] ]],

	/* iPad Mini, 2nd & 3rd generation */
	[[ "Mini-23ALS1",   "c",   2.0,   0,   0,   xtls+sxo*10.7,            ytts-syo*71.7,    0,   "",   "",   0,   0,   [60],   [] ]],

	/* iPad Mini, 4th generation */
	[[ "Mini-4ALS1",    "c",   4.0,   0,   0,   xtls+sxo*5.14,            ytbs+syo*16.46,   0,   "",   "",   0,   0,   [60],   [] ],
	[  "Mini-4ALS2",    "c",   4.0,   0,   0,   xtls+sxo*5.14,            ytts-syo*16.46,   0,   "",   "",   0,   0,   [60],   [] ]],

	/* iPad Mini, 5th generation */
	[[ "Mini-5ALS1",    "c",   4.0,   0,   0,   xtls+sxo*13.57,           ytbs+syo*18.60,   0,   "",   "",   0,   0,   [60],   [] ],
	[  "Mini-5ALS2",    "c",   4.0,   0,   0,   xtls+sxo*13.57,           ytts-syo*18.60,   0,   "",   "",   0,   0,   [60],   [] ]],

	/* iPad Mini, 6th, 7th A17 generation & Via Mini*/
	[[ "Mini-67ALS1",   "c",   3.0,   0,   0,   xtls+sxo*4.38,            ytts-syo*23.99,   0,   "",   "",   0,   0,   [60],   [] ],
	[  "Mini-67ALS2",   "c",   3.0,   0,   0,   xtls+sxo*16.61,           ytts-syo*3.34,    0,   "",   "",   0,   0,   [60],   [] ],
	[  "Mini-67ALS3",   "c",   3.0,   0,   0,   xtrs-sxo*40.24,           ytts-syo*3.34,    0,   "",   "",   0,   0,   [60],   [] ]],

	/* iPad Air */
	[[ "AirALS1",       "c",   2.0,   0,   0,   xtls+sxo*11.1,            ytts-syo*89.1,    0,   "",   "",   0,   0,   [60],   [] ]],

	/* iPad Air, 2nd generation */
	[[ "Air-2ALS1",     "c",   2.5,   0,   0,   xtls+sxo*5.14,            ytbs+syo*16.44,   0,   "",   "",   0,   0,   [60],   [] ],
	[  "Air-2ALS2",     "c",   2.5,   0,   0,   xtls+sxo*5.14,            ytts-syo*16.44,   0,   "",   "",   0,   0,   [60],   [] ]],

	/* iPad Air, 3rd generation */
	[[ "Air-3ALS1",     "c",   3.0,   0,   0,   xtls+sxo*9.62,            ytbs+syo*18.72,   0,   "",   "",   0,   0,   [60],   [] ],
	[  "Air-3ALS2",     "c",   3.0,   0,   0,   xtls+sxo*9.62,            ytts-syo*18.72,   0,   "",   "",   0,   0,   [60],   [] ]],

	/* iPad Air, 4th & 5th generation */
	[[ "Air-45ALS1",    "c",   3.0,   0,   0,   xtls+sxo*4.62,            ytbs+syo*22.13,   0,   "",   "",   0,   0,   [60],   [] ],
	[  "Air-45ALS2",    "c",   3.0,   0,   0,   xtls+sxo*4.62,            ytbs+syo*51.40,   0,   "",   "",   0,   0,   [60],   [] ],
	[  "Air-45ALS3",    "c",   3.0,   0,   0,   xtls+sxo*4.62,            ytts-syo*26.47,   0,   "",   "",   0,   0,   [60],   [] ]],

	/* iPad Pro 11-inch M4 & M5*/
	[[ "Pro-11M4ALS1",  "c",   3.0,   0,   0,   xtls+sxo*4.71,            ytbs+syo*88.76,   0,   "",   "",   0,   0,   [60],   [] ],
	[  "Pro-11M4ALS2",  "c",   3.0,   0,   0,   xtls+sxo*124.85,          ytts-syo*4.71,    0,   "",   "",   0,   0,   [60],   [] ]],

	/* iPad Pro 13-inch M4 & M5 */
	[[ "Pro-13M4ALS1",  "c",   3.0,   0,   0,   xtls+sxo*4.71,            ytbs+syo*107.76,  0,   "",   "",   0,   0,   [60],   [] ],
	[  "Pro-13M4ALS2",  "c",   3.0,   0,   0,   xtls+sxo*140.79,          ytts-syo*4.71,    0,   "",   "",   0,   0,   [60],   [] ]],

	/* iPad Air 11-inch M2 & M3 & M4*/
	[[ "Air-11M23ALS1", "c",   3.0,   0,   0,   xtls+sxo*4.62,            ytbs+syo*22.13,   0,   "",   "",   0,   0,   [60],   [] ],
	[  "Air-11M23ALS2", "c",   3.0,   0,   0,   xtls+sxo*4.62,            ytbs+syo*51.40,   0,   "",   "",   0,   0,   [60],   [] ],
	[  "Air-11M23ALS3", "c",   3.7,   0,   0,   xtls+sxo*138.92,          ytts-syo*4.49,    0,   "",   "",   0,   0,   [60],   [] ]],

	/* iPad Air 13-inch M2 & M3 & M4*/
	[[ "Air-13M23ALS1", "c",   3.0,   0,   0,   xtls+tw/2-sxo*94.66,      ytts-syo*4.22,    0,   "",   "",   0,   0,   [60],   [] ],
	[  "Air-13M23ALS2", "c",   3.0,   0,   0,   xtls+tw/2+sxo*15.56,      ytts-syo*4.22,    0,   "",   "",   0,   0,   [60],   [] ]],

	/* Tobii I-16 */
	[[ "Tobii-I16ALS1", "c",   5.0,   0,   0,   xtls+sxo*63,              ytts-syo*10.75,   0,   "",   "",   0,   0,   [50],   [] ],
	[  "Tobii-I16ALS2", "c",   3.0,   0,   0,   xtls+sxo*81,              ytts-syo*10.75,   0,   "",   "",   0,   0,   [50],   [] ],
	[  "Tobii-I16ALS3", "c",   3.0,   0,   0,   xtls+sxo*91,              ytts-syo*10.75,   0,   "",   "",   0,   0,   [50],   [] ]],
];

//this tablet's abient light sensor openings
ttao = 
    (type_of_tablet=="iPad")? als_openings[0]
  : (type_of_tablet=="iPad2")? als_openings[1]
  : (type_of_tablet=="iPad 3rd generation")? als_openings[1]
  : (type_of_tablet=="iPad 4th generation")? als_openings[1]
  : (type_of_tablet=="iPad 5th generation")? als_openings[2]  
  : (type_of_tablet=="iPad 6th generation")? als_openings[2]  
  : (type_of_tablet=="iPad 7th generation")? als_openings[3]
  : (type_of_tablet=="iPad 8th generation")? als_openings[3]
  : (type_of_tablet=="iPad 9th generation")? als_openings[4]
  : (type_of_tablet=="iPad 10th generation")? als_openings[5]
  : (type_of_tablet=="iPad 11th generation A16")? als_openings[5]
  : (type_of_tablet=="iPad Pro 9.7-inch")? als_openings[6]
  : (type_of_tablet=="iPad Pro 10.5-inch")? als_openings[7]
  : (type_of_tablet=="iPad Pro 11-inch 1st Generation")? als_openings[8]
  : (type_of_tablet=="iPad Pro 11-inch 2nd Generation")? als_openings[8]
  : (type_of_tablet=="iPad Pro 11-inch 3rd Generation")? als_openings[9]
  : (type_of_tablet=="iPad Pro 11-inch 4th Generation")? als_openings[9]
  : (type_of_tablet=="iPad Pro 12.9-inch 1st Generation")? als_openings[10]
  : (type_of_tablet=="iPad Pro 12.9-inch 2nd Generation")? als_openings[11]
  : (type_of_tablet=="iPad Pro 12.9-inch 3rd Generation")? als_openings[12]
  : (type_of_tablet=="iPad Pro 12.9-inch 4th Generation")? als_openings[13]
  : (type_of_tablet=="iPad Pro 12.9-inch 5th Generation")? als_openings[14]
  : (type_of_tablet=="iPad Pro 12.9-inch 6th Generation")? als_openings[14]
  : (type_of_tablet=="iPad mini")? als_openings[15]
  : (type_of_tablet=="iPad mini 2")? als_openings[16]
  : (type_of_tablet=="iPad mini 3")? als_openings[16]
  : (type_of_tablet=="iPad mini 4")? als_openings[17]
  : (type_of_tablet=="iPad mini 5")? als_openings[18]
  : (type_of_tablet=="iPad mini 6")? als_openings[19]  
  : (type_of_tablet=="iPad mini 7 A17 Pro")? als_openings[19] 
  : (type_of_tablet=="iPad Air")? als_openings[20]
  : (type_of_tablet=="iPad Air 2")? als_openings[21]
  : (type_of_tablet=="iPad Air 3")? als_openings[22]
  : (type_of_tablet=="iPad Air 4")? als_openings[23]
  : (type_of_tablet=="iPad Air 5")? als_openings[23] 
  : (type_of_tablet=="iPad Pro 11-inch M4")? als_openings[24] 
  : (type_of_tablet=="iPad Pro 11-inch M5")? als_openings[24] 
  : (type_of_tablet=="iPad Pro 13-inch M4")? als_openings[25] 
  : (type_of_tablet=="iPad Pro 13-inch M5")? als_openings[25] 
  : (type_of_tablet=="iPad Air 11-inch M2")? als_openings[26] 
  : (type_of_tablet=="iPad Air 11-inch M3")? als_openings[26] 
  : (type_of_tablet=="iPad Air 11-inch M4")? als_openings[26] 
  : (type_of_tablet=="iPad Air 13-inch M2")? als_openings[27] 
  : (type_of_tablet=="iPad Air 13-inch M3")? als_openings[27] 
  : (type_of_tablet=="iPad Air 13-inch M4")? als_openings[27] 
  : (type_of_tablet=="Via Mini")? als_openings[19]  
  : (type_of_tablet=="Via Pro")? als_openings[8]
  : (type_of_tablet=="Tobii-Dynavox I-16")? als_openings[28] 
  : []; // all other tablets
  
// All variables that can be used in the openings an additions file called out here for Customizer parameters
// Put this *above* where you parse user input.
// Add every variable name you want resolvable.
RESOLVE_NAMES  = ["ab","ah","at","aw","bcoh","bp","bw","c_cr","c_h","c_w","ccr","ch","cloc","cmd","cmh","cmw","cocr","coh","cow","ctsd","cw","gb","gh","gl","gr","gt","gw","hbd","hbh","hbw","hloc","hor","hrw","kcr","kh","kw","lcbb","lcbh","lcow","lmbb","lmbh","lmbt","lp","mpp","nc","nr","ppm","r180","rp","sat","sbb","sbh","sew","sh","shp","sw","swm","swp","sxo","syo","tcr","th","tor","tp","tw","ucbb","ucbh","umbb","umbh","vrw","xols","xors","yobs","yots"];
RESOLVE_VALUES = [ab,ah,at,aw,bcoh,bp,bw,c_cr,c_h,c_w,ccr,ch,cloc,cmd,cmh,cmw,cocr,coh,cow,ctsd,cw,gb,gh,gl,gr,gt,gw,hbd,hbh,hbw,hloc,hor,hrw,kcr,kh,kw,lcbb,lcbh,lcow,lmbb,lmbh,lmbt,lp,mpp,nc,nr,ppm,r180,rp,sat,sbb,sbh,sew,sh,shp,sw,awm,swp,sxo,syo,tcr,th,tor,tp,tw,ucbb,ucbh,umbb,umbh,vrw,xols,xors,yobs,yots]; 

m_s_o = parse_user_vector(my_screen_openings, /*strict=*/true);
m_c_o = parse_user_vector(my_case_openings, /*strict=*/true);
m_c_a = parse_user_vector(my_case_additions, /*strict=*/true);
m_t_o = parse_user_vector(my_tablet_openings, /*strict=*/true);


//**********************************************************************

	include <openings_and_additions.txt>

// Format is auto-detected per vector: V2 rows have a string at [1]; V1 rows have a number.
// The O&A and my_* vectors are processed independently — template placeholder rows
// (e.g. "r" with h=0 and w=0) are silently skipped by each shape's own validation code.
function is_v2(v) = len(v) > 0 && is_string(v[0][1]);

//**********************************************************************


// ----------------------Main-----------------------------
$vpd = (keyguard_display_angle>0 && is_landscape) ? 500 : 
	   (keyguard_display_angle>0 && !is_landscape) ? 620 :
	   $vpd;
$vpt = (keyguard_display_angle>0) ? [1,1,1] : 
	   $vpt;
$vpr = (show_back_of_keyguard=="no" && keyguard_display_angle > 0) ? [90-keyguard_display_angle,0,0] :
       (show_back_of_keyguard=="yes") ? [0,180,0] : 
	   $vpr;
	   
if (system_with_no_case){
	echo();
	echo();
	text_string1 = str("The ",type_of_tablet," system requires case-opening measurements.");
	text_string2 = "Set 'have a case' to 'yes' in the Tablet Case section,";
	text_string3 = "and provide measurements for the case-opening.";
	echo("**************************************************************************************************");
	echo(text_string1);
	echo(text_string2);
	echo(text_string3);
	echo("**************************************************************************************************");
	echo();
	echo();
}
else if (type_of_tablet=="other tablet" && (len(o_t_g_s)!=21 || len(o_t_p_s)!=3)){
	echo();
	echo();
	echo("**************************************************************************************************");
	echo("The 'other tablet' option requires:");
	if (len(o_t_g_s)!=21) echo("21 entries in the 'other tablet general sizes' input box");
	if (len(o_t_p_s)!=3) echo("3 entries in the 'other tablet pixel sizes' input box");
	echo("**************************************************************************************************");
	echo();
	echo();
}
else if (add_sloped_keyguard_edge=="yes" && is_laser_cut){
	echo();
	echo();
	echo("************ Laser-cut keyguards cannot have a sloped edge ************");
	echo();
	echo();
}
else if (is_3d_printed && (generate=="keyguard" || generate=="first half of keyguard" || generate=="second half of keyguard")){
	if (only_oa_highlights != "yes") {
		color("Turquoise")
		keyguard("no");

		color("Turquoise")
		keyguard_print_fins();
	}

	// O&A highlight overlays — sibling to keyguard(), NOT unioned with it,
	// so the colour stays as a translucent ghost marking where each ID == "#"
	// cut/addition rather than getting absorbed into the keyguard's solid
	// colour. Gated by $preview so STL exports stay clean (overlays are real
	// geometry — color() paints, it doesn't filter geometry out of the mesh).
	// The web app's two-render mode forces overlays on via
	// -D 'only_oa_highlights="yes"' (and skips keyguard() above).
	if ($preview || show_oa_highlights == "yes" || only_oa_highlights == "yes")
		render_oa_highlights(kt, sat, "no");

	if (only_oa_highlights != "yes") {
		if (include_screenshot=="yes"){
			show_screenshot(kt);
		}
	}

	// Split-line guide — treated like an O&A "#" highlight: emitted as a
	// non-unioned sibling under the SAME gate as render_oa_highlights so it
	// shows as a pink overlay (the web app paints the highlights pass
	// pink) and is never baked into the solid keyguard or its STL export.
	if (($preview || show_oa_highlights == "yes" || only_oa_highlights == "yes") && show_split_line=="yes")
		show_line_split_location();
}
else if (is_laser_cut && generate=="keyguard" && !has_frame && (m_m=="- none -" || m_m=="Slide-in Tabs")){
	if (only_oa_highlights != "yes") {
		color("Turquoise")
		keyguard("no");
	}

	// O&A highlight overlays — see comment in 3D-printed branch above.
	if ($preview || show_oa_highlights == "yes" || only_oa_highlights == "yes")
		render_oa_highlights(kt, sat, "no");

	if (only_oa_highlights != "yes") {
		issues();

		if (include_screenshot=="yes"){
			show_screenshot(acrylic_thickness);
		}
	}
}
else if (is_laser_cut && generate=="first layer for SVG/DXF file" && has_frame){
	echo();
	echo();
	echo("************ Laser-cut keyguard frames are not supported ************");
	echo();
	echo();
}
else if (is_laser_cut && generate=="first layer for SVG/DXF file" && !has_frame && (mounting_method=="- none -" || mounting_method=="Slide-in Tabs")){
	if (only_oa_highlights != "yes") {
		color("DarkSeaGreen")
		render()
		lc_keyguard();
	}

	// O&A highlight overlays — see comment in 3D-printed branch above. Laser-cut
	// uses depth=0 for all cuts so the overlay shapes are flat 2D footprints.
	if ($preview || show_oa_highlights == "yes" || only_oa_highlights == "yes")
		render_oa_highlights(0, 0, "no");

	if (only_oa_highlights != "yes") {
		issues();
		key_settings();

		if (include_screenshot=="yes"){
			show_screenshot(acrylic_thickness);
		}
	}
}
else if (generate=="horizontal clip"){
	// Clips and cell inserts have no O&A highlights — suppress the geometry in
	// the web app's highlights-only pass so the pink overlay doesn't wash out
	// the Turquoise body and make it appear grey.
	if (only_oa_highlights != "yes") {
		color("Turquoise")
		if (unequal_left_side_of_case == 0){
			create_clip(h_clip_reach,horizontal_clip_width);
		}
		else{  //if unequal_left_side_of_case>0 then assume that there is a case
			clip_reach_left = unequal_left_side_of_case + 5;

			clip_reach_right = case_width-kw-unequal_left_side_of_case+5;

			//left side clip
			translate([-clip_display_separation,0,horizontal_clip_width])
			rotate([0,180,0])
			translate([0,case_thickness/2+clip_display_gap,0])
			create_clip(clip_reach_left,horizontal_clip_width);

			//right side clip
			translate([0,-case_thickness/2-clip_display_gap,0])
			create_clip(clip_reach_right,horizontal_clip_width);
		}
	}
}
else if (generate=="vertical clip"){
	if (only_oa_highlights != "yes") {
		color("Turquoise")
		if (unequal_bottom_side_of_case == 0){
			create_clip(v_clip_reach,vertical_clip_width);
		}
		else{  //if unequal_bottom_side_of_case>0 then assume that there is a case
			clip_reach_bottom = unequal_bottom_side_of_case + 5;

			clip_reach_top = case_height-kh-unequal_bottom_side_of_case+5;

			//top side clip
			translate([-clip_display_separation,0,vertical_clip_width])
			rotate([0,180,0])
			translate([0,case_thickness/2+clip_display_gap,0])
			create_clip(clip_reach_bottom,vertical_clip_width);

			//bottom side clip
			translate([0,-case_thickness/2-clip_display_gap,0])
			create_clip(clip_reach_top,vertical_clip_width);
		}
	}
}
else if (generate=="horizontal mini clip"){
	if (only_oa_highlights != "yes") {
		color("Turquoise")
		if (unequal_left_side_of_case == 0){
			create_mini_clip1(h_clip_reach,horizontal_clip_width);
		}
		else{  //if unequal_left_side_of_case>0 then assume that there is a case
			clip_reach_left = unequal_left_side_of_case + 5;

			clip_reach_right = case_width-kw-unequal_left_side_of_case+5;

			//left side clip
			translate([-clip_display_separation,0,horizontal_clip_width])
			rotate([0,180,0])
			translate([0,case_thickness/2+clip_display_gap,0])
			create_mini_clip1(clip_reach_left,horizontal_clip_width);

			//right side clip
			translate([0,-case_thickness/2-clip_display_gap,0])
			create_mini_clip1(clip_reach_right,horizontal_clip_width);
		}
	}
}
else if (generate=="vertical mini clip"){
	if (only_oa_highlights != "yes") {
		color("Turquoise")
		if (unequal_bottom_side_of_case == 0){
			create_mini_clip1(v_clip_reach,vertical_clip_width);
		}
		else{  //if unequal_bottom_side_of_case>0 then assume that there is a case
			clip_reach_bottom = unequal_bottom_side_of_case + 5;

			clip_reach_top = case_height-kh-unequal_bottom_side_of_case+5;

			//left side clip
			translate([-clip_display_separation,0,vertical_clip_width,vertical_clip_width])
			rotate([0,180,0])
			translate([0,case_thickness/2+clip_display_gap,0])
			create_mini_clip1(clip_reach_bottom,vertical_clip_width);

			//right side clip
			translate([0,-case_thickness/2-clip_display_gap,0])
			create_mini_clip1(clip_reach_top,vertical_clip_width);
		}
	}
}
else if (generate=="horizontal micro clip"){
	if (only_oa_highlights != "yes") {
		color("Turquoise")
		if (unequal_left_side_of_case == 0){
			create_mini_clip2(h_clip_reach,horizontal_clip_width);
		}
		else{  //if unequal_left_side_of_case>0 then assume that there is a case
			clip_reach_left = unequal_left_side_of_case + 5;

			clip_reach_right = case_width-kw-unequal_left_side_of_case+5;

			//left side clip
			translate([-clip_display_separation,0,horizontal_clip_width])
			rotate([0,180,0])
			translate([0,case_thickness/2+clip_display_gap,0])
			create_mini_clip2(clip_reach_left,horizontal_clip_width);

			//right side clip
			translate([0,-case_thickness/2-clip_display_gap,0])
			create_mini_clip2(clip_reach_right,horizontal_clip_width);
		}
	}
}
else if (generate=="vertical micro clip"){
	if (only_oa_highlights != "yes") {
		color("Turquoise")
		if (unequal_bottom_side_of_case == 0){
			create_mini_clip2(v_clip_reach,vertical_clip_width);
		}
		else{  //if unequal_bottom_side_of_case>0 then assume that there is a case
			clip_reach_bottom = unequal_bottom_side_of_case + 5;

			clip_reach_top = case_height-kh-unequal_bottom_side_of_case+5;

			//left side clip
			translate([-clip_display_separation,0,vertical_clip_width,vertical_clip_width])
			rotate([0,180,0])
			translate([0,case_thickness/2+clip_display_gap,0])
			create_mini_clip2(clip_reach_bottom,vertical_clip_width);

			//right side clip
			translate([0,-case_thickness/2-clip_display_gap,0])
			create_mini_clip2(clip_reach_top,vertical_clip_width);
		}
	}
}
else if (generate=="keyguard frame" && has_frame && !is_laser_cut){
	// Solid frame — emitted only in the non-highlight pass so the web app's
	// pink highlights render doesn't re-draw (and wash out) the whole frame.
	if (only_oa_highlights != "yes") {
		color("Turquoise")
		keyguard_frame("no");

		color("Turquoise")
		frame_print_fins();
	}

	// O&A highlight overlays for the frame's own openings. Same gate as the
	// keyguard branch; on_frame=true because the frame cuts everything at
	// keyguard_frame_thickness (see render_oa_highlights). Without this a "#"
	// row was simply invisible whenever a frame was being generated.
	if ($preview || show_oa_highlights == "yes" || only_oa_highlights == "yes")
		render_oa_highlights(keyguard_frame_thickness, keyguard_frame_thickness, "no", on_frame=true);

	// The keyguard shown inside the frame is a preview aid (the .scad uses
	// the # debug modifier for a translucent ghost). Treat it like an O&A
	// "#" highlight: emit it under the same gate as render_oa_highlights so
	// the web app paints it the same pink (matching native OpenSCAD's #),
	// and it never gets baked into the solid frame or its STL export.
	if (($preview || show_oa_highlights == "yes" || only_oa_highlights == "yes") && show_keyguard_with_frame == "yes")
		translate([0,0,-(keyguard_frame_thickness/2-kt/2)])
		swing_on_posts(rotate_keyguard_on_posts)
		#keyguard("yes");

	// says so in the Console when the keyguard, swung that far, would run into the frame
	if (only_oa_highlights != "yes" && show_keyguard_with_frame == "yes")
		warn_if_swing_hits_frame(rotate_keyguard_on_posts);

	if (only_oa_highlights != "yes") {
		if (include_screenshot=="yes"){
			show_screenshot(keyguard_frame_thickness);
		}
	}

	if (($preview || show_oa_highlights == "yes" || only_oa_highlights == "yes") && show_split_line=="yes")
		show_line_split_location();
}
else if (generate=="case opening test" && has_case){
	if (only_oa_highlights != "yes") {
		color("Turquoise")
		case_opening_test();
	}
}
else if (generate=="case opening test"){
	echo();
	echo();
	echo("************ A case opening test needs 'have a case' set to 'yes' ************");
	echo();
	echo();
}
else if (generate=="keyguard frame" && !has_frame){
	echo();
	echo();
	echo("************ 'have a keyguard frame' is set to 'no' ************");
	echo();
	echo();
}
else if (generate=="first half of keyguard frame" && !is_laser_cut){
	if (only_oa_highlights != "yes") {
		color("Turquoise")
		difference(){
			keyguard_frame("no");
			split_cut("first",true);
		}

		color("Turquoise")
		frame_print_fins();
	}
	if (($preview || show_oa_highlights == "yes" || only_oa_highlights == "yes") && show_split_line=="yes")
		show_line_split_location();
}
else if (generate=="second half of keyguard frame" && !is_laser_cut){
	if (only_oa_highlights != "yes") {
		color("Turquoise")
		difference(){
			keyguard_frame("no");
			split_cut("second",true);
		}

		color("Turquoise")
		frame_print_fins();
	}
	if (($preview || show_oa_highlights == "yes" || only_oa_highlights == "yes") && show_split_line=="yes")
		show_line_split_location();
}
else if ((generate=="first half of keyguard" || generate=="second half of keyguard") && is_laser_cut){
	echo();
	echo();
	echo("************ Laser-cut keyguards cannot be split ************");
	echo();
	echo();
}
else if ((generate=="keyguard frame" || generate=="first half of keyguard frame" || generate=="second half of keyguard frame") && is_laser_cut){
	echo();
	echo();
	echo("************ Laser-cut keyguard frames are not supported ************");
	echo();
	echo();
}
else if (generate=="keyguard" && is_laser_cut && has_frame){
	echo();
	echo();
	echo("************ Laser-cut keyguards, going in a keyguard frame, are not supported ************");
	echo();
	echo();
}
else if (is_3d_printed && generate=="first layer for SVG/DXF file"){
	echo();
	echo();
	echo("************ First layer for SVG/DXF filee is not supported for a 3D-Printed keyguard ************");
	echo();
	echo();
}
else if (generate=="cell insert" && is_laser_cut){
	echo();
	echo();
	echo("************ Cell inserts are not supported for laser-cut keyguards ************");
	echo();
	echo();
}
else if (generate=="cell insert" && !is_laser_cut){ //cell inserts
	if (only_oa_highlights != "yes") {
		rotation = (Braille_text=="") ? -90 : 0;
		color("Turquoise")
		rotate([rotation,0,0])
		create_cell_insert();
	}
}
else if (is_laser_cut && mounting_method=="Raised Tabs"){
	echo();
	echo();
	echo("************ Raised Tabs are not supported for laser-cut keyguards ************");
	echo();
	echo();
}
else if (is_laser_cut && mounting_method=="Clip-on Straps"){
	echo();
	echo();
	echo("************ Clip-on Straps are not supported for laser-cut keyguards ************");
	echo();
	echo();
}
else { //Customizer settings
	echo_settings();
}

  

// what the dovetails are, for the halves, and for the whole part when the split line is shown
if (split_line_type!="flat" && is_3d_printed && only_oa_highlights!="yes" && (!splitting_frame || has_frame) &&
    (generate=="first half of keyguard" || generate=="second half of keyguard" ||
	 generate=="first half of keyguard frame" || generate=="second half of keyguard frame" ||
	 (show_split_line=="yes" && (generate=="keyguard" || generate=="keyguard frame"))))
	echo_dovetails(splitting_frame);

// ---------------------Modules----------------------------

// A thin frame the size and shape of the case opening, to print quickly and try in the case
// before printing the keyguard: the opening with its rounded corners, plus the full-height
// case additions (tabs, and notches cut from the edge). Shorter additions are left out,
// because some of them, like slide-in tabs, go under the case. The inside is a plain rectangle.
module case_opening_test(){
	test_thickness = 1;
	test_width = 15;

	translate([-unequal_left_side_offset,-unequal_bottom_side_offset,-kt/2])
	linear_extrude(height=test_thickness)
	difference(){
		case_opening_test_2d();
		square([cow-2*test_width,coh-2*test_width],center=true);
	}
}

module case_opening_test_2d(){
	additions = add_symmetric_openings=="no";
	difference(){
		union(){
			build_addition(cow, coh, "r", cocr);
			if (additions && !is_undef(case_additions) && len(case_additions)>0){
				if(is_v2(case_additions)) add_case_full_height_shapes_v2(case_additions,"add"); else add_case_full_height_shapes(case_additions,"add");
			}
			if (additions && len(m_c_a)>0){
				if(is_v2(m_c_a)) add_case_full_height_shapes_v2(m_c_a,"add"); else add_case_full_height_shapes(m_c_a,"add");
			}
		}
		if (additions && !is_undef(case_additions) && len(case_additions)>0){
			if(is_v2(case_additions)) add_case_full_height_shapes_v2(case_additions,"sub"); else add_case_full_height_shapes(case_additions,"sub");
		}
		if (additions && len(m_c_a)>0){
			if(is_v2(m_c_a)) add_case_full_height_shapes_v2(m_c_a,"sub"); else add_case_full_height_shapes(m_c_a,"sub");
		}
	}
}

// Generates the complete 3D-printed keyguard solid, including all cutouts, case mounts,
// additions, snap-in tabs, and optional text engraving/embossing.
// @param cheat  Pass "yes" to suppress case additions that conflict with the keyguard frame
module keyguard(cheat){
	unequal_opening = (!has_frame) ? [-unequal_left_side_offset,-unequal_bottom_side_offset,0] : [0,0,0];
	difference(){
		union(){
			difference(){
				union(){
					// supports are built from the keyguard as cut, so they wrap it
					keyguard_supports(cheat)
					difference(){
						//slide case opening plastic based on unequal case opening settings
						translate(unequal_opening)
						//base keyguard with  manual  and customizer mounting points and some added plastic in case region, no grid
						difference(){
							union(){
								//base object: tablet body slab or case opening along with case additions if any that can be chamfered
								// grown by post_overhang along its bottom edge only (see post_overhang)
								translate(kg_slide) translate([0,-post_overhang/2,0])
								base_keyguard(kw,kh+post_overhang,kcr,kt,cheat);
													
								//add slide-in & raised tabs
								if (has_case && !has_frame && (m_m=="Slide-in Tabs" || m_m=="Raised Tabs")){
									case_mounts(kt);
								}
								
								//add shelf as a mounting method
								if (has_case && !has_frame && m_m=="Shelf" && cheat=="no") {
									shelf_height = coh+2*shelf_depth;
									shelf_width = cow+2*shelf_depth;
					
									translate([0 ,0,-kt/2])
									linear_extrude(height=shelf_t)
									build_addition(shelf_width, shelf_height, "r", scr);
								}
								
								// adding manual slide-in tabs, other shapes not full keyguard height, and pedestals for clip-on straps
								if(!is_undef(case_additions) && len(case_additions)>0 && has_case && (!has_frame ||
										(has_frame && generate=="keyguard frame" && cheat=="no"))){
									if(is_v2(case_additions)) apply_flex_height_shapes_v2(case_additions, false); else apply_flex_height_shapes(case_additions, false);

									if(!is_laser_cut){
										if(is_v2(case_additions)) add_manual_mount_pedestals_v2(case_additions); else add_manual_mount_pedestals(case_additions);
									}
								}
								if(len(m_c_a)>0 && has_case && (!has_frame ||
										(has_frame && generate=="keyguard frame" && cheat=="no"))){
									if(is_v2(m_c_a)) apply_flex_height_shapes_v2(m_c_a, false); else apply_flex_height_shapes(m_c_a, false);

									if(!is_laser_cut){
										if(is_v2(m_c_a)) add_manual_mount_pedestals_v2(m_c_a); else add_manual_mount_pedestals(m_c_a);
									}
								}

								
								//add embossed text to case region
								if (text!="" && keyguard_region=="case region" && text_depth>0){
									engrave_emboss_instruction();
								}
								
								//add pedestals for clip-on straps and ensure pedestals don't extend into screen area
								if (has_case && m_m=="Clip-on Straps" && 
								    !(generate=="keyguard" && has_frame) &&
									!(generate=="keyguard frame" && has_frame) &&
									!no_clips){
									case_mounts(kt);
								}
							
								// add mounting posts and small tabs
								if(has_case && m_m=="Posts"){
									add_mounting_posts();
								}
							
							}
							
							
							//*** cut away from keyguard blank those things that will be moved when the case opening is unequal
							
							// cut case openings
							if(!is_undef(case_openings) && len(case_openings)>0 && has_case && !(has_frame && generate=="keyguard") && cheat=="no"){
								if(is_v2(case_openings)) cut_case_openings_v2(case_openings,kt); else cut_case_openings(case_openings,kt);
							}
							if(len(m_c_o)>0 && has_case && !(has_frame && generate=="keyguard") && cheat=="no"){
								if(is_v2(m_c_o)) cut_case_openings_v2(m_c_o,kt); else cut_case_openings(m_c_o,kt);
							}
						
							//add engraved text to case region
							if (text!="" && keyguard_region=="case region" && text_depth<0){
								engrave_emboss_instruction();
							}

							//add cuts for suction cups, velcro, clip-on straps and screw-on straps
							if (!has_case && hide_screen_region=="no" && is_3d_printed){
								mounting_points();
							}
									
							//cut out slots for customizer added clip-on straps
							if (has_case && m_m=="Clip-on Straps" && 
								    !(generate=="keyguard" && has_frame) &&
									!(generate=="keyguard frame" && has_frame) &&
									!no_clips){
								clip_on_straps_groove();
							}							

							// "-" shapes not full keyguard height
							if(!is_undef(case_additions) && len(case_additions)>0 && has_case && (!has_frame ||
									(has_frame && generate=="keyguard frame" && cheat=="no"))){
								if(is_v2(case_additions)) apply_flex_height_shapes_v2(case_additions, true); else apply_flex_height_shapes(case_additions, true);
							}
							if(len(m_c_a)>0 && has_case && (!has_frame ||
									(has_frame && generate=="keyguard frame" && cheat=="no"))){
								if(is_v2(m_c_a)) apply_flex_height_shapes_v2(m_c_a, true); else apply_flex_height_shapes(m_c_a, true);
							}

							// add slots to manually added clip-on strap pedestals. Same frame gate
							// as the pedestals themselves (above): with a frame, the case additions
							// — pedestals included — are built on the FRAME, so slotting the
							// keyguard for pedestals it never receives would cut it for nothing.
							if(!is_undef(case_additions) && len(case_additions)>0 && has_case && !is_laser_cut && cheat=="no" && !has_frame){
								if(is_v2(case_additions)) cut_manual_mount_pedestal_slots_v2(case_additions); else cut_manual_mount_pedestal_slots(case_additions);
							}
							if(len(m_c_a)>0 && has_case && !is_laser_cut && cheat=="no" && !has_frame){
								if(is_v2(m_c_a)) cut_manual_mount_pedestal_slots_v2(m_c_a); else cut_manual_mount_pedestal_slots(m_c_a);
							}
						}
						
						//*** cut things/areas that are part of the screen area and unaffected by unequal case opening
						
						// remove the screen area of the keyguard if it is thinner than the rest of the keyguard
						//    and cut out all things that enter into the screen area - can be overwritten later by things like bumps and ridges
						al = max(adj_lec,0);
						ar = max(adj_rec,0);
						at = max(adj_tec,0);
						ab = max(adj_bec,0);
						translate([al/2-ar/2,ab/2-at/2,kt/2+ff])
						hole_cutter2(screen_width+cec*2-al-ar+cell_top_offset*2, screen_height+cec*2-at-ab+cell_top_offset*2, 90,90,90,90,bcr+cec/2,kt-sat);


						//cut bars and grid cells - which don't move with unequal case opening
						if (column_count>0 && row_count>0){
							bars(sat);
						}
						
						//cut openings for cells
						if (column_count>0 && row_count>0){
							translate([0,0,-ff])
							bounded_cells(sat);
						}
						
						//home button and camera are cut for both case and no_case configurations
						home_camera(kt);
						
						// symmetric openings are not supported for unequal openings or keyguard frames
						if(add_symmetric_openings=="yes" && !has_frame && unequal_left_side_offset==0 && unequal_bottom_side_offset==0){
							rotate([0,0,180])
							home_camera(kt);
							
							if (expose_ambient_light_sensors=="yes" && len(ttao)>0){
								rotate([0,0,180])
								cut_als_openings(ttao,sat);
							}
						}

						// make cuts associated with the tablet like ALS openings and symmetric camera/home button slots that are as deep as the keyguard
						//    - can affect slide-in tabs and raised tabs (in particular)

						// cut tablet openings — the keyguard's, only when there is NO frame.
						// Tablet openings belong to whatever spans the tablet: with a frame
						// that is the frame (keyguard_frame cuts them at frame thickness).
						// Cutting them here too would put a second hole, with its own chamfer
						// at the keyguard's height, through a design the frame already opens.
						if(!is_undef(tablet_openings) && len(tablet_openings)>0 && tablet_height>0 && tablet_width>0 && cheat=="no" && !has_frame){
							if(is_v2(tablet_openings)) cut_tablet_openings_v2(tablet_openings,kt); else cut_tablet_openings(tablet_openings,kt);
						}
						if(len(m_t_o)>0 && tablet_height>0 && tablet_width>0 && cheat=="no" && !has_frame){
							if(is_v2(m_t_o)) cut_tablet_openings_v2(m_t_o,kt); else cut_tablet_openings(m_t_o,kt);
						}

						// ambient light sensors
						if (expose_ambient_light_sensors=="yes" && len(ttao)>0){
							cut_als_openings(ttao,kt);
						}

						//add embossed text to tablet region
						if (text!="" && keyguard_region=="tablet region" && text_depth<0){
							engrave_emboss_instruction();
						}

						//cut screen openings
						if(!is_undef(screen_openings) && len(screen_openings)>0 && type_of_tablet!="blank"){
							screen_openings_cut(screen_openings,sat);
						}
						if(len(m_s_o)>0 && type_of_tablet!="blank"){
							screen_openings_cut(m_s_o,sat);
						}

						// add engraved text in the screen region
						if (text!="" && keyguard_region=="screen region" && text_depth < 0){
							engrave_emboss_instruction();
						}
						 						
						// add engraved text in the tablet region
						if (text!="" && keyguard_region=="tablet region" && text_depth < 0){
							engrave_emboss_instruction();
						}

						//if the keyguard will be trimmed to a specific pair of x,y locations
						if (len(t_t_r_ll)==2 && len(t_t_r_ur)==2 && hide_screen_region=="no"){
							trim_to_rectangle();
						}
					}

					//*** add items screen elements  and case elements that will override screen cutouts
					
					// cut by the underside's own cuts too, so nothing raised hangs out underneath
					keyguard_underside_trim(cheat){
						//add cell ridges	
						if (column_count>0 && row_count>0 && is_3d_printed){
							cell_ridges();
						}

						//add bumps and ridges
						if(!is_undef(screen_openings) && len(screen_openings)>0 && is_3d_printed){
							screen_openings_build(screen_openings);
						}
						if(len(m_s_o)>0 && is_3d_printed){
							screen_openings_build(m_s_o);
						}

						//add bumps and ridges from case_openings file and adjust for unequal case opening
						if(!is_undef(case_openings) && len(case_openings)>0){
							translate(unequal_opening)
							if(is_3d_printed && has_case && !has_frame && cheat=="no"){
								if(is_v2(case_openings)) adding_plastic_v2(case_openings,"case"); else adding_plastic(case_openings,"case");
							}
						}
						if(len(m_c_o)>0){
							translate(unequal_opening)
							if(is_3d_printed && has_case && !has_frame && cheat=="no"){
								if(is_v2(m_c_o)) adding_plastic_v2(m_c_o,"case"); else adding_plastic(m_c_o,"case");
							}
						}

						// add embossed text
						if (text!="" && keyguard_region=="screen region" && text_depth > 0){
							engrave_emboss_instruction();
						}
					}
				}
				
				//*** add cuts that should override anything added to the screen

				// nothing may stand above the posts, or the keyguard cannot swing on them
				// (Ken, 18 Nov 2026). The outline is trimmed there already; this also takes
				// raised and part-height additions, ridges and text. The posts themselves
				// are spared, so their upper half still stands above the line.
				if(has_case && m_m=="Posts"){
					translate(unequal_opening)
					difference(){
						translate([0,0,-500])
						linear_extrude(height=1000)
						above_posts_2d();

						add_mounting_posts();
					}
				}

				// remove parts of keyguard frame above posts (tracks the slid keyguard)
				if(has_case && has_frame && mount_keyguard_with=="posts"){
					translate(kg_slide)
					trim_keyguard_to_bar();
				}

				// and below the highest exposed bottom bar (see kg_lower_cl)
				if(posts_lower_bars){
					trim_keyguard_to_lower_bar();
				}
										
				//cut away the screen region
				if (hide_screen_region == "yes"){
					cut_screen();
				}
				//cut away the app region
				if (hide_app_region == "yes"){
					cut_app();
				}
				//cut away the grid region
				if (hide_grid_region == "yes"){
					cut_grid();
				}
			}
			
			//*** add specialized elements for special configurations - like a snap-in keyguard to a keyguard frame
			
			// add snap-in tabs (track the slid slab)
			if (has_frame && hide_screen_region == "no"){
				translate(kg_slide)
				add_snap_ins();
			}

			//add the posts themselves (track the slid slab)
			if(has_case && has_frame && mount_keyguard_with=="posts"){
				translate(kg_slide)
				add_keyguard_frame_posts();
			}
		}
		//*** last minute cuts
		
		//splitting the keyguard
		if (generate=="first half of keyguard" || generate=="second half of keyguard"){
			split_cut((generate=="first half of keyguard") ? "first" : "second",false);
		}
		
		//trim down to the first two layers
		if (first_two_layers_only=="yes"){
			translate([0,0,50-kt/2+0.4])
			cube([1000,1000,100],center=true);
		}
	}
}


// Generates the 2D laser-cut keyguard outline including all cutouts and slide-in tabs.
// Produces a flat 2D profile (zero thickness) suitable for laser cutting workflows.
// create 2D image of keyguard for laser cutting
module lc_keyguard(){
	unequal_opening = [-unequal_left_side_offset,-unequal_bottom_side_offset,0];
	difference(){
		union(){
			difference(){
				union(){
					// supports are built from the keyguard as cut, so they wrap it
					keyguard_supports_2d()
					difference(){
						//slide case opening plastic based on unequal case opening settings
						translate(unequal_opening)
						//base keyguard with  manual  and customizer mounting points and some added plastic in case region, no grid
						difference(){ // here only for consistency with keyguard()
							union(){
								//base object: tablet body slab or case opening along with case additions if any that can be chamfered
								base_keyguard(kw,kh,kcr,0,"no");
													
								//add slide-in & raised tabs
								if (has_case && !has_frame && m_m=="Slide-in Tabs"){
									case_mounts(0);
								}
							}
							//*** cut away from keyguard blank those things that will be moved when the case opening is unequal

							// cut case openings
							if(!is_undef(case_openings) && len(case_openings)>0 && has_case && !(has_frame && generate=="keyguard")){
								if(is_v2(case_openings)) cut_case_openings_v2(case_openings,0); else cut_case_openings(case_openings,0);
							}
							if(len(m_c_o)>0 && has_case && !(has_frame && generate=="keyguard")){
								if(is_v2(m_c_o)) cut_case_openings_v2(m_c_o,0); else cut_case_openings(m_c_o,0);
							}

							//*** cut away from keyguard blank those things that will be moved when the case opening is unequal
							
							// nothing of this type to delete for a laser-cut keyguard
							
						} // here only for consistency with keyguard()
						
						//*** cut things/areas that are part of the screen area and unaffected by unequal case opening
						
						//cut bars and grid cells - which doesn't move with unequal case opening
						if (column_count>0 && row_count>0){
							bars(0);
						}
						
						if (column_count>0 && row_count>0){
							translate([0,0,0])
							cells(0);
						}
						
						//home button and camera are cut for both case and no_case configurations
						home_camera(0);
						
						// symmetric openings are not supported for unequal sides
						if(add_symmetric_openings=="yes" && unequal_left_side_offset==0 && unequal_bottom_side_offset==0){
							rotate([0,0,180])
							home_camera(0);
							
							rotate([0,0,180])
							cut_als_openings(ttao,0);
						}
					
						// make cuts associated with the tablet like ALS openings and symmetric camera/home button slots that are as deep as the keyguard - can affect slide-in tabs and raised tabs (in particular)
						
						// ambient light sensors
						if (expose_ambient_light_sensors=="yes" && len(ttao)>0){
							cut_als_openings(ttao,0);
						}
											
						// cut tablet openings — as above, the keyguard's own only when it has
						// no frame (a frame can't be laser-cut, so this 2D layer would be the
						// keyguard of a design whose frame already carries them).
						if(!is_undef(tablet_openings) && len(tablet_openings)>0 && tablet_height>0 && tablet_width>0 && !has_frame){
							if(is_v2(tablet_openings)) cut_tablet_openings_v2(tablet_openings,0); else cut_tablet_openings(tablet_openings,0);
						}
						if(len(m_t_o)>0 && tablet_height>0 && tablet_width>0 && !has_frame){
							if(is_v2(m_t_o)) cut_tablet_openings_v2(m_t_o,0); else cut_tablet_openings(m_t_o,0);
						}

						//cut screen openings
						if(!is_undef(screen_openings) && len(screen_openings)>0 && type_of_tablet!="blank"){
							if(is_v2(screen_openings)) cut_screen_openings_v2(screen_openings,0); else cut_screen_openings(screen_openings,0);
						}
						if(len(m_s_o)>0 && type_of_tablet!="blank"){
							if(is_v2(m_s_o)) cut_screen_openings_v2(m_s_o,0); else cut_screen_openings(m_s_o,0);
						}

						//if the keyguard will be trimmed to a specific pair of x,y locations
						if (len(t_t_r_ll)==2 && len(t_t_r_ur)==2 && hide_screen_region=="no"){
							trim_to_rectangle(0);
						}
					}
					
					//*** add items screen elements and case elements that will override screen cutouts
					
					// nothing of this type to add for a laser-cut keyguard
					
				}
				//*** add cuts that should override anything added to the screen
				
				// nothing of this type to delete for a laser-cut keyguard
				
			}
			
			//*** add specialized elements for special configurations - like a snap-in keyguard to a keyguard frame
			
			// nothing of this type to add for a laser-cut keyguard

		}
		//*** last minute cuts

		//cut away the screen region — laser-cut output is 2D, so these are the flat
		//(t=0) branches of the same cutters the 3D keyguard uses. Without them the
		//three "hide" settings could not remove anything here: a laser-cut design came
		//out a solid slab with only the grid missing.
		if (hide_screen_region == "yes"){
			cut_screen(0);
		}
		//cut away the app region
		if (hide_app_region == "yes"){
			cut_app(0);
		}
		//cut away the grid region
		if (hide_grid_region == "yes"){
			cut_grid(0);
		}
	}
}

// Generates the keyguard frame — the outer border piece that a snap-in or posts
// mounted keyguard fits into. Includes case mounts, case additions, and relevant cutouts.
// @param cheat  Pass "yes" to suppress additions that conflict with the inner keyguard
module keyguard_frame(cheat){
	unequal_border = [-unequal_tablet_left_side_offset,-unequal_tablet_bottom_side_offset,0];

	trans = (has_case) ? [-unequal_left_side_offset,-unequal_bottom_side_offset,0] : unequal_border;
	difference(){
		translate(trans)
		difference(){
			union(){
				if (m_m=="Shelf") {
					shelf_height = coh+2*shelf_depth;
					shelf_width = cow+2*shelf_depth;
	
					translate([0 ,0,-keyguard_frame_thickness/2])
					linear_extrude(height=shelf_t)
					build_addition(shelf_width, shelf_height, "r", scr);
				}
				base_keyguard(fw,fh,fcr,keyguard_frame_thickness,"no");

				case_mounts(keyguard_frame_thickness);
											
				//add bumps and ridges from case_openings file
				if(!is_undef(case_openings) && len(case_openings)>0){
					if(is_v2(case_openings)) adding_plastic_v2(case_openings,"case"); else adding_plastic(case_openings,"case");
				}
				if(len(m_c_o)>0){
					if(is_v2(m_c_o)) adding_plastic_v2(m_c_o,"case"); else adding_plastic(m_c_o,"case");
				}

				//add bumps and ridges from screen_openings onto the frame (frame covers
				//part of the screen when the keyguard is slid within the frame).
				//translate(-trans) undoes the enclosing unequal-case-opening shift: screen
				//features register to the screen (which does NOT move for an unequal case
				//opening), unlike the case-opening-shaped frame body that trans slides.
				translate(-trans){
					if(!is_undef(screen_openings) && len(screen_openings)>0 && type_of_tablet!="blank"){
						if(is_v2(screen_openings)) adding_plastic_v2(screen_openings,"screen",on_frame=true); else adding_plastic(screen_openings,"screen",on_frame=true);
					}
					if(len(m_s_o)>0 && type_of_tablet!="blank"){
						if(is_v2(m_s_o)) adding_plastic_v2(m_s_o,"screen",on_frame=true); else adding_plastic(m_s_o,"screen",on_frame=true);
					}
				}

				// adding manual slide-in tabs and pedestals for clip-on straps
				if(!is_undef(case_additions) && len(case_additions)>0 && (!has_frame ||
				   (has_frame && generate=="keyguard frame" && cheat=="no"))){
					if(is_v2(case_additions)) apply_flex_height_shapes_v2(case_additions, false); else apply_flex_height_shapes(case_additions, false);

					if(is_v2(case_additions)) add_manual_mount_pedestals_v2(case_additions, keyguard_frame_thickness); else add_manual_mount_pedestals(case_additions);
				}
				if(len(m_c_a)>0 && (!has_frame ||
				   (has_frame && generate=="keyguard frame" && cheat=="no"))){
					if(is_v2(m_c_a)) apply_flex_height_shapes_v2(m_c_a, false); else apply_flex_height_shapes(m_c_a, false);

					if(is_v2(m_c_a)) add_manual_mount_pedestals_v2(m_c_a, keyguard_frame_thickness); else add_manual_mount_pedestals(m_c_a);
				}

				//add engraved text
				// not supported?? What if I put text in the case region of the openings and additions file?
			}
			
			//cut case openings
			if(!is_undef(case_openings) && len(case_openings)>0){
				if(is_v2(case_openings)) cut_case_openings_v2(case_openings,keyguard_frame_thickness); else cut_case_openings(case_openings,keyguard_frame_thickness);
			}
			if(len(m_c_o)>0){
				if(is_v2(m_c_o)) cut_case_openings_v2(m_c_o,keyguard_frame_thickness); else cut_case_openings(m_c_o,keyguard_frame_thickness);
			}

			//cut screen openings through the frame (frame thickness as the material
			//depth); a value of 0 in the cut/build column cuts fully through the frame.
			//translate(-trans) anchors them to the screen (see the additions above): the
			//screen area does not move for an unequal case opening, only the frame does.
			//They are cell and bar openings as far as the frame is concerned (Ken, 27 Nov
			//2026): cut with the cell edge chamfer, and only when cells and bars are.
			translate(-trans)
			if(cut_cell_openings_and_bars_through_frame=="yes"){
				if(!is_undef(screen_openings) && len(screen_openings)>0 && type_of_tablet!="blank"){
					if(is_v2(screen_openings)) cut_screen_openings_v2(screen_openings,keyguard_frame_thickness,on_frame=true); else cut_screen_openings(screen_openings,keyguard_frame_thickness,on_frame=true);
				}
				if(len(m_s_o)>0 && type_of_tablet!="blank"){
					if(is_v2(m_s_o)) cut_screen_openings_v2(m_s_o,keyguard_frame_thickness,on_frame=true); else cut_screen_openings(m_s_o,keyguard_frame_thickness,on_frame=true);
				}
			}

			//cut grid cells and exposed bars through the frame, the same way screen
			//openings are cut on the frame (cut region "keyguard", frame thickness as depth).
			//translate(-trans) anchors them to the screen: cells/bars "don't move with
			//unequal case opening" (matching keyguard(), where they sit outside translate(unequal_opening)).
			translate(-trans)
			if(cut_cell_openings_and_bars_through_frame=="yes" && column_count>0 && row_count>0 && type_of_tablet!="blank"){
				bars(keyguard_frame_thickness, "keyguard_cell");
				bounded_cells(keyguard_frame_thickness, "keyguard_cell");
			}

			if (m_m=="Clip-on Straps" && !no_clips){
				clip_on_straps_groove();
			}

			// add slots to manually added clip-on strap pedestals
			if(!is_undef(case_additions) && len(case_additions)>0 && !is_laser_cut && cheat=="no"){
				if(is_v2(case_additions)) cut_manual_mount_pedestal_slots_v2(case_additions); else cut_manual_mount_pedestal_slots(case_additions);
			}
			if(len(m_c_a)>0 && !is_laser_cut && cheat=="no"){
				if(is_v2(m_c_a)) cut_manual_mount_pedestal_slots_v2(m_c_a); else cut_manual_mount_pedestal_slots(m_c_a);
			}

		}

		// cut_out_opening for keyguard (kg_slide repositions the keyguard window within the frame)
		translate(kg_slide)
		hole_cutter(keyguard_width,keyguard_height,90,90,90,90,kcr[0],keyguard_frame_thickness);

		//cut clip-on strap pedestals (manual or otherwise) if they extend into the space for the keyguard
		// translate([0,0,keyguard_frame_thickness/2+pedestal_height/2-ff])
		translate(kg_slide)
		translate([0,0,keyguard_frame_thickness/2])
		linear_extrude(height=pedestal_height+10)
		offset(r=kcr[0])
		square([keyguard_width+cec*2-kcr[0]*2,keyguard_height+cec*2-kcr[0]*2], center=true);

		// cut slots for snap-in tabs on keyguard edges (track the slid keyguard window)
		translate(kg_slide)
		snap_in_tab_grooves();
		
		//camera and home button openings
		home_camera(keyguard_frame_thickness);
		
		// cut tablet openings — through the FRAME's thickness, not the keyguard's
		// (as home_camera and the ALS openings above already do). With kt they cut
		// only keyguard-deep into a thicker frame, leaving a blind pocket instead of
		// an opening.
		if(!is_undef(tablet_openings) && len(tablet_openings)>0 && tablet_height>0 && tablet_width>0 && cheat=="no"){
			if(is_v2(tablet_openings)) cut_tablet_openings_v2(tablet_openings,keyguard_frame_thickness); else cut_tablet_openings(tablet_openings,keyguard_frame_thickness);
		}
		if(len(m_t_o)>0 && tablet_height>0 && tablet_width>0 && cheat=="no"){
			if(is_v2(m_t_o)) cut_tablet_openings_v2(m_t_o,keyguard_frame_thickness); else cut_tablet_openings(m_t_o,keyguard_frame_thickness);
		}

		// remove non-full height "-" shapes
		if(!is_undef(case_additions) && len(case_additions)>0 && (!has_frame ||
		   (has_frame && generate=="keyguard frame" && cheat=="no"))){
			if(is_v2(case_additions)) apply_flex_height_shapes_v2(case_additions, true); else apply_flex_height_shapes(case_additions, true);
		}
		if(len(m_c_a)>0 && (!has_frame ||
		   (has_frame && generate=="keyguard frame" && cheat=="no"))){
			if(is_v2(m_c_a)) apply_flex_height_shapes_v2(m_c_a, true); else apply_flex_height_shapes(m_c_a, true);
		}


		//tablet openings for ALS
		if(expose_ambient_light_sensors=="yes" && len(ttao)>0){
			cut_als_openings(ttao,keyguard_frame_thickness);
		}
			
		// symmetric openings are not supported for keyguard frames
		
		if (mount_keyguard_with=="posts"){
			// Post cross-location = the keyguard's top edge; the post midline sits ON that edge
			// (upper half protrudes into the frame relief). The edge drops to just below the
			// LOWEST exposed top-side bar that actually has height — status, upper-message, or
			// upper-command — since exposing a bar uncovers everything above it (e.g. exposing
			// the 20 mm status bar drops the post to the top of the grid). Only bars with height
			// count, so a zero-height bar's exposure does NOT move the post, and all three behave
			// consistently. The lower message/command bars are NOT considered (they can't affect
			// a top-edge post). With nothing exposed the edge is keyguard_height/2 — the
			// keyguard's own edge, NOT the screen (a keyguard taller than the screen still gets
			// its post at its own edge, e.g. STL 161 for keyguard_height 160). The outer min()
			// clamps to keyguard_height/2 so the midline can never float ABOVE the edge.
			post_cl = min(keyguard_height/2,
			              (expose_upper_command_bar == "yes" && ucbhm > 0) ? ahm/2-sbhm-umbhm-ucbhm :
			              (expose_upper_message_bar == "yes" && umbhm > 0) ? ahm/2-sbhm-umbhm :
			              (expose_status_bar == "yes"        && sbhm  > 0) ? ahm/2-sbhm :
			                                                                  keyguard_height/2);

			// Square (90-degree), full-thickness relief along the keyguard's top edge of the
			// opening, spanning ONLY the keyguard width (it stops short of the side post
			// pockets, which remain pockets). It clears the post's protrusion above the
			// keyguard edge along the keyguard width, opening the frame by hole_dia/2 past the
			// top edge.
			translate(kg_slide)
			translate([0,post_cl,0])
			add_keyguard_frame_post_relief(keyguard_width);

			// The same notch along the bottom edge, so a keyguard turned 180 degrees has room
			// for its post there (Ken, 24 Nov 2026). Cut only when the top notch reaches past
			// the opening (post_overhang > 0); the keyguard then grows by the same amount along
			// its bottom edge, which fills this notch and keeps its latch against the frame.
			// (A bottom notch without that growth left a gap below the keyguard that the latch
			// could not reach, which is why it was removed on 3 Jul 2026.) Otherwise the post
			// line lies at least hole_dia/2 inside the opening and a turned keyguard's post
			// ends simply seat in the bottom pockets below.
			if (post_overhang > 0){
				translate(kg_slide)
				translate([0,-post_cl,0])
				add_keyguard_frame_post_relief(keyguard_width);
			}

			// Side post pockets that receive the post's protruding ends: both sides at the
			// keyguard's top edge, and the same pair mirrored to the bottom (-post_cl), so the
			// keyguard can go in turned 180 degrees (Ken, 23 Nov 2026 — his original design
			// had all four; the bottom pair was dropped with the bottom relief on 3 Jul 2026).
			// These are distinct pockets — the square edge relief above stops at the keyguard
			// width and does not open them up.
			translate(kg_slide)
			translate([keyguard_width/2+post_len/2-5,post_cl,-keyguard_frame_thickness/2-ff])
			add_keyguard_frame_post_slots();

			translate(kg_slide)
			translate([keyguard_width/2+post_len/2-5,-post_cl,-keyguard_frame_thickness/2-ff])
			add_keyguard_frame_post_slots();

			translate(kg_slide)
			translate([-keyguard_width/2-post_len/2+5,post_cl,-keyguard_frame_thickness/2-ff])
			add_keyguard_frame_post_slots();

			translate(kg_slide)
			translate([-keyguard_width/2-post_len/2+5,-post_cl,-keyguard_frame_thickness/2-ff])
			add_keyguard_frame_post_slots();
		}

		//cut away the screen region — same treatment the keyguard gets, so the two
		//parts of a framed design agree about what is hidden. Outside translate(trans)
		//because the screen/grid regions are anchored to the screen, which does not
		//move for an unequal case opening (only the frame body does).
		if (hide_screen_region == "yes"){
			cut_screen(keyguard_frame_thickness);
		}
		//cut away the app region
		if (hide_app_region == "yes"){
			cut_app(keyguard_frame_thickness);
		}
		//cut away the grid region
		if (hide_grid_region == "yes"){
			cut_grid(keyguard_frame_thickness);
		}

		//trim down to the first two layers — the keyguard's own last-minute cut,
		//measured off the FRAME's bottom face (-keyguard_frame_thickness/2) since
		//the frame is the taller part. Inside keyguard_frame() so it reaches the
		//split halves too, which difference() this module at their call sites.
		if (first_two_layers_only=="yes"){
			translate([0,0,50-keyguard_frame_thickness/2+0.4])
			cube([1000,1000,100],center=true);
		}
	}
}


// Cuts the square (90-degree), full-thickness relief along the opening's top edge
// that clears the post's protrusion above the keyguard edge as it tilts into place.
// relief_len is the span along the edge (X) — the keyguard width, so it stops short of the
// side post pockets. hole_dia (the post diameter, adjusted by post_tightness_of_fit) is the
// relief's height (Y): centred on the post line, it opens the frame by hole_dia/2 past the
// keyguard edge. Built with hole_cutter (radius 0 = square corners) so the new top edge gets
// the same edge chamfer as the opening's left/right edges, which hole_cutter also cuts.
module add_keyguard_frame_post_relief(relief_len){
	hole_dia = kt - post_tightness_of_fit/10;

	hole_cutter(relief_len, hole_dia, 90, 90, 90, 90, 0, keyguard_frame_thickness);
}


// Cuts a side pocket (open channel + cylindrical bore) that receives a keyguard frame
// post's protruding end. One pocket per post end; they stay pockets in the side of the
// opening (the square edge relief does not extend into them).
module add_keyguard_frame_post_slots(){
	hole_dia = kt - post_tightness_of_fit/10;

	translate([0,0,(hole_dia/2)/2])
	cube([post_len+10,hole_dia,hole_dia/2],center=true);

	translate([0,0,(hole_dia)/2])
	rotate([0,90,0])
	cylinder(d=hole_dia,h=post_len+10,center=true);
}


// Adds the cylindrical posts that protrude from the keyguard frame and insert into
// the corresponding post slots of the inner keyguard.
module add_keyguard_frame_posts(){
	post_dia = kt;
	// post midline rides the keyguard's actual top edge (upper half protrudes into the frame
	// groove). Matches the slot cross-location: bar-trim line when bars are exposed, clamped
	// to keyguard_height/2. The +kt/2 here cancels the translate's -kt/2 below so the post
	// CENTRE lands on the top edge.
	post_cl = min(keyguard_height/2,
	              (expose_upper_command_bar == "yes" && ucbhm > 0) ? ahm/2-sbhm-umbhm-ucbhm :
	              (expose_upper_message_bar == "yes" && umbhm > 0) ? ahm/2-sbhm-umbhm :
	              (expose_status_bar == "yes"        && sbhm  > 0) ? ahm/2-sbhm :
	                                                                  keyguard_height/2) + kt/2;
	post_l = kw+post_len*2;
	translate([0,post_cl-kt/2,0])
	rotate([0,90,0])
	cylinder(d=post_dia,h=post_l,center=true);
}


// Cuts away the top portion of the keyguard above the exposed status/message/command bar,
// so the bar opening is flush with the top edge of the remaining keyguard body.
module trim_keyguard_to_bar(){
	// trim the keyguard to its actual top edge: the bar-trim line when bars are exposed
	// (exposed bars shrink the keyguard), clamped to keyguard_height/2 so it can never chop
	// into the keyguard when it is shorter than the screen or slid (the TC65 defect). Caller
	// wraps this in translate(kg_slide) so it tracks the slid slab.
	post_cl = min(keyguard_height/2,
	              (expose_upper_command_bar == "yes" && ucbhm > 0) ? ahm/2-sbhm-umbhm-ucbhm :
	              (expose_upper_message_bar == "yes" && umbhm > 0) ? ahm/2-sbhm-umbhm :
	              (expose_status_bar == "yes"        && sbhm  > 0) ? ahm/2-sbhm :
	                                                                  keyguard_height/2);

	//remove top portion of keyguard
	translate([0,50+post_cl,0])
	cube([keyguard_width+10,100,kt+10],center=true);
}


// Turns its children (the keyguard shown in its frame) up about the posts' axis by angle
// degrees, front face rising, the way a keyguard on posts swings in and out of its frame
// (Ken, 24 Nov 2026). Only for a keyguard on posts; anything else is left where it is.
// Called in keyguard coordinates, where the posts' axis runs along x at
// y = kg_slide[1] + kg_post_cl, z = 0.
module swing_on_posts(angle){
	axis_y = kg_slide[1] + kg_post_cl;
	if (on_frame_posts && angle != 0){
		translate([0,axis_y,0])
		rotate([-angle,0,0])
		translate([0,-axis_y,0])
		children();
	}
	else children();
}

// Would the keyguard, swung angle degrees on its posts, run into the keyguard frame?
// A side-on estimate, in the plane across the posts: the keyguard's cross-section (from the
// posts' axis to its bottom edge, its full thickness) is turned about the axis and tested
// against the frame's border above and below the opening. Chamfers are ignored, so the
// answer errs towards warning. The latches are left out: they are meant to snap past the
// frame. Values are relative to the axis, which sits kft/2 - kt/2 below the frame's centre.
function _swing_hits(angle) =
	let(
		axis_y = kg_slide[1] + kg_post_cl,
		bottom_y = kg_slide[1] - kh/2 - post_overhang,
		low_y = (posts_lower_bars) ? max(kg_lower_cl, bottom_y) : bottom_y,
		len_kg = axis_y - low_y,
		top_open = max(keyguard_height/2, kg_post_cl + post_hole_dia/2),
		bot_open = (post_overhang > 0) ? kg_post_cl + post_hole_dia/2 : keyguard_height/2,
		y_top0 = kg_slide[1] + top_open - axis_y,      // frame's top border, from here...
		y_top1 = fh/2 - axis_y,                        // ...to here
		y_bot0 = kg_slide[1] - bot_open - axis_y,      // frame's bottom border, from here...
		y_bot1 = -fh/2 - axis_y,                       // ...to here
		z_top = keyguard_frame_thickness - kt/2,       // frame's front face
		z_bot = -kt/2,                                 // frame's back face
		c = cos(angle), s = sin(angle),
		tol = 0.1
	)
	len([for (a = [0:0.5:len_kg], dz = [-kt/2:kt/4:kt/2])
		let(y = -a*c + dz*s, z = a*s + dz*c)
		if (z > z_bot + tol && z < z_top - tol &&
		    ((y > y_top0 + tol && y < y_top1) || (y < y_bot0 - tol && y > y_bot1))) 1]) > 0;

// The largest whole angle, up to 180, at which the swung keyguard still clears the frame.
function _swing_clear_to(angle=0) =
	(angle >= 180) ? 180 :
	_swing_hits(angle + 1) ? angle : _swing_clear_to(angle + 1);

module warn_if_swing_hits_frame(angle){
	if (on_frame_posts && angle != 0 && _swing_hits(angle)){
		echo(str("WARNING: swung ", angle, " degrees on its posts, the keyguard runs into the keyguard frame. ",
		         "It clears the frame up to about ", _swing_clear_to(), " degrees."));
	}
}

// Cuts away the bottom portion of the keyguard below the top of its highest exposed bottom
// bar, so the bar's window opens onto the bottom edge of the remaining keyguard body,
// as trim_keyguard_to_bar() does at the top. The cut reaches post_overhang and more below
// the keyguard, so it also takes the strip that fills the frame's bottom post notch.
module trim_keyguard_to_lower_bar(){
	translate([0,kg_lower_cl-50,0])
	cube([keyguard_width+10,100,kt+10],center=true);
}


// The region above the posts' centre line, in case-opening coordinates: everything
// there is removed, so the keyguard can swing on its posts. It is far wider than the
// case opening on purpose. It used to be only 1 mm wider, so a case addition reaching
// more than 0.5 mm past the side of the opening kept its part above the posts.
module above_posts_2d(){
	translate([0,coh/2-mount_to_top_of_opening_distance+500])
	square([1000,1000],center=true);
}


// Generates the horizontal cylindrical mounting posts (and optional mini tabs) used when
// the mounting method is "Posts". Posts extend out from the sides of the case opening.
module add_mounting_posts(){
	pd = (has_frame) ? kt : post_diameter;
	p_l = (expose_status_bar=="yes" || expose_upper_message_bar=="yes") ? post_length : width_of_opening_in_case+post_length*2;

	bdr = (cow-swm)/2;

	post_height = coh/2 - mount_to_top_of_opening_distance;
	prec = (has_frame) ? 0 : rec;  // with a frame the posts sit on the frame, which compensation doesn't narrow
	plec = (has_frame) ? 0 : lec;
	post_len_r = p_l + bdr + prec;
	post_len_l = p_l + bdr + plec;
	
	post_r0 = cow/2 + post_len_r/2 -bdr - prec;
	post_l0 = -cow/2 - post_len_l/2 + bdr + plec;
	
	cut_angle = 17;
	offset_angle = 38;
	ofset = pd/2 * sin(offset_angle);

	difference(){
		if (p_l > 0){
			if (expose_status_bar=="yes" || expose_upper_message_bar=="yes"){
				translate([post_l0,post_height,(pd-kt)/2])
				rotate([-cut_angle,0,0])
				difference(){
					rotate([0,90,0])
					cylinder(d=pd,h=post_len_l,center=true);
				
					if (notch_in_post=="yes"){
						translate([cow/2,10+ofset,0])
						cube([cow+100,20,20],center=true);
					}
				}

				translate([post_r0,post_height,(pd-kt)/2])
				rotate([-cut_angle,0,0])
				difference(){
					rotate([0,90,0])
					cylinder(d=pd,h=post_len_r,center=true);
				
					if (notch_in_post=="yes"){
						translate([cow/2,10+ofset,0])
						cube([cow+100,20,20],center=true);
					}
				}
			}
			else{
				translate([0,post_height,(pd-kt)/2])
				difference(){
					rotate([0,90,0])
					cylinder(d=post_diameter,h=p_l,center=true);

					if (notch_in_post=="yes"){
						rotate([-cut_angle,0,0])
						translate([0,10+ofset,0])
						cube([cow+100,20,20],center=true);
					}
				}
			}
		}
	}
	
	if(add_mini_tabs == "yes"){
		// V2 case_additions row: [ID, shape, height, width, corner, x, y, cb, [trim]]
		// "r3" is V2's rotated-rectangle shape (V1 "rr3" with the corner column carrying the radius).
		tab = [
			[1, "r3", mini_tab_length, mini_tab_width, 1, cow/2, coh/2, 1, [-999, -999, -999, -999]],
		];

		translate([-cow/2+mini_tab_inset_distance+mini_tab_width/2,-coh/2,min(mini_tab_height,keyguard_thickness-2)])
		rotate([0,0,-rotate_mini_tab])
		apply_flex_height_shapes_v2(tab, false);

		translate([cow/2-mini_tab_inset_distance-mini_tab_width/2,-coh/2,min(mini_tab_height,keyguard_thickness-2)])
		rotate([0,0,rotate_mini_tab])
		apply_flex_height_shapes_v2(tab, false);
	}
}

// =============================================================================
// SPLITTING THE KEYGUARD OR THE KEYGUARD FRAME IN TWO
//
// Both halves of both parts are cut by split_cut(), in one set of coordinates: v runs across
// the split, from the first half (left in landscape, top in portrait) into the second, with 0
// on the split line, and t runs along it (y in landscape, x in portrait).
//
// "automatic dovetails" (Ken, 31 Dec 2026) works out where the bars, cells and other
// openings cross the split line, which leaves strips of plastic between them, and gives each
// strip its own whole teeth: at least one wherever one fits, and none cut through by an
// opening, so no slivers. Between the rows of the grid the teeth are spaced evenly, with one
// on every horizontal rail, where there is most plastic behind it.
//
// "automatic trapezoids" (Ken, 31 Dec 2026) lays its teeth out the same way, but they
// narrow towards their tips, so the halves push straight together. They don't lock, and need
// glue. They have no narrow neck, so they can be shallower and go on thinner rails.
// =============================================================================

dt_wall = 0.8;       // the least plastic between a fitted tooth and an opening beside it
dt_max_w = 8;        // the widest fitted tooth
dt_min_strip = 3.4;  // the shortest strip of plastic that gets a tooth
dt_min_gain = 10;    // how much more plastic a rail beside the middle one needs to be split on instead
dt_max_half = 170;   // the longest half that choosing such a rail may make, so it fits a 180 mm printer
dt_blunt = 0.3;      // radius of the teeth's outer corners
dt_chamfer = 0.4;    // chamfer along the bottom edges of the joint

dt_trapezoids = split_line_type=="automatic trapezoids";
dt_fitted = split_line_type=="automatic dovetails" || dt_trapezoids;
dt_min_u = (dt_trapezoids) ? 0.35 : 0.5;    // the least a tooth widens or narrows on each side; it is twice as deep as this
splitting_frame = generate=="keyguard frame" || generate=="first half of keyguard frame" || generate=="second half of keyguard frame";

// The part being split, as [x0,x1,y0,y1], and all the openings through it, the same way.
// Shapes other than rectangles are taken as the rectangle around them.
function dt_part(frame) =
	(frame) ? [-fw/2-unequal_left_side_offset, fw/2-unequal_left_side_offset,
	           -fh/2-unequal_bottom_side_offset, fh/2-unequal_bottom_side_offset] :
	let(cx = (has_frame) ? kg_slide[0] : -unequal_left_side_offset,
	    cy = (has_frame) ? kg_slide[1] : -unequal_bottom_side_offset,
	    trim = len(t_t_r_ll)==2 && len(t_t_r_ur)==2 && hide_screen_region=="no",
	    y0 = max(cy-kh/2-post_overhang, (posts_lower_bars) ? cy+kg_lower_cl : -9999),
	    y1 = min(cy+kh/2, (on_frame_posts) ? cy+kg_post_cl : 9999))
	(!trim) ? [cx-kw/2,cx+kw/2,y0,y1] :
	          [max(cx-kw/2,kx0+t_t_r_ll[0]), min(cx+kw/2,kx0+t_t_r_ur[0]), max(y0,ky0+t_t_r_ll[1]), min(y1,ky0+t_t_r_ur[1])];

// How much wider an opening with a sloped side is halfway up the screen area, on that side.
// The openings are measured there, so a tooth isn't shaved thin above a sloped cell.
function dt_slope(angle) = (is_num(angle) && angle>0 && angle<90) ? sat/2/tan(angle) : 0;

function dt_centered(x,y,w,h) = [x-w/2,x+w/2,y-h/2,y+h/2];

function dt_bar(show,top,height,slope=90) = (show && height>0) ?
	[dt_centered(adj_lec/2-adj_rec/2, top-(height+dt_slope(slope))/2, bar_width, height+dt_slope(slope))] : [];
function dt_bars() = (column_count==0 || row_count==0) ? [] : concat(
	dt_bar(expose_status_bar=="yes", ahm/2-adj_tec, sbh_adjust),
	dt_bar(expose_upper_message_bar=="yes", ahm/2-max(sbhm,adj_tec), umbh_adjust, bar_edge_slope_inc_acrylic),
	dt_bar(expose_upper_command_bar=="yes", ahm/2-max(sbhm+umbhm,adj_tec), ucbh_adjust),
	dt_bar(expose_lower_message_bar=="yes", -ahm/2+lcbhm+lmbhm, lmbh_adjust, bar_edge_slope_inc_acrylic),
	dt_bar(expose_lower_command_bar=="yes", -ahm/2+lcbhm, lcbh_adjust));

function dt_cells(sloped=true) = (column_count==0 || row_count==0) ? [] :
	let(pw = grid_width/column_count, ph = grid_height/row_count,
	    w = (cell_shape=="rectangular") ? cw : cell_diameter,
	    h = (cell_shape=="rectangular") ? ch : cell_diameter,
	    gx0 = grid_x0+col_first_trim+vrw/2, gx1 = grid_x0+grid_width-col_last_trim-vrw/2,
	    gy0 = grid_y0+row_first_trim+hrw/2, gy1 = grid_y0+grid_height-row_last_trim-hrw/2,
	    sx = (sloped) ? dt_slope(rs_inc_acrylic) : 0, st = (sloped) ? dt_slope(cts) : 0, sb = (sloped) ? dt_slope(cbs) : 0)
	[for (i=[0:row_count-1], j=[0:column_count-1])
		let(n = j+1+i*column_count)
		if (!search(n,c_t_c))
		let(across = search(n,m_cell_h) && j!=column_count-1,
		    up = search(n,m_c_v) && i!=row_count-1,
		    x = grid_x0+(j+0.5)*pw, y = grid_y0+(i+0.5)*ph)
		each concat(
			[[max(x-w/2,gx0)-sx, min(x+w/2+((across) ? pw : 0),gx1)+sx, max(y-h/2,gy0)-sb, min(y+h/2,gy1)+st]],
			(up) ? [[max(x-w/2,gx0)-sx, min(x+w/2,gx1)+sx, max(y-h/2,gy0)-sb, min(y+h/2+ph,gy1)+st]] : [])];

// one row of an openings vector, in either column order; x0,y0 is the corner it is measured
// from. Ridges, bumps, text, pictures and anything raised aren't openings.
dt_flat = ["r","rr","cr","crr","c","hd","r1","r2","r3","r4","oa1","oa2","oa3","oa4"];
function dt_opening(r,v2,x0,y0,k,screen) =
	let(shape = (v2) ? r[1] : r[5],
	    known = is_string(shape) && len([for (s=dt_flat) if (s==shape) 1])>0)
	(!known || (v2 && r[7]>0)) ? [] :
	let(c = (v2) ? r[4] : r[10],
	    arc = shape=="oa1" || shape=="oa2" || shape=="oa3" || shape=="oa4",
	    corner = shape=="r1" || shape=="r2" || shape=="r3" || shape=="r4",
	    h = k*((arc) ? c : (v2) ? r[2] : r[4]),
	    w = (shape=="c") ? h : k*((arc) ? c : (v2) ? r[3] : r[3]),
	    y = (v2) ? r[6] : r[2],
	    px = x0+k*((v2) ? r[5] : r[1]),
	    py = y0+((!screen || starting_corner_for_screen_measurements!="upper-left") ? k*y : (using_px) ? (shp-y)*k : ahm-y),
	    centered = shape=="c" || shape=="cr" || shape=="crr" || (v2 && (r[8]=="C" || r[8]=="c")),
	    rot = (v2 && len(r[13])>0 && is_num(r[13][0])) ? r[13][0] : 0,
	    slope = max([for (i=[0:3]) dt_slope((v2) ? v2_slope(r[12],i,shape) : r[6+i])]),
	    lx = (centered) ? -w/2 : 0, ly = (centered) ? -h/2 : 0,
	    ends = [for (a=[lx,lx+w], b=[ly,ly+h]) [a*cos(rot)-b*sin(rot),a*sin(rot)+b*cos(rot)]])
	(arc || corner) ? [[px-w-slope,px+w+slope,py-h-slope,py+h+slope]] :
	[[px+min([for (e=ends) e[0]])-slope, px+max([for (e=ends) e[0]])+slope, py+min([for (e=ends) e[1]])-slope, py+max([for (e=ends) e[1]])+slope]];
function dt_openings(v,x0,y0,k=1,screen=false) = (is_undef(v) || len(v)==0) ? [] :
	let(v2 = is_v2(v)) [for (r=v) each dt_opening(r,v2,x0,y0,k,screen)];
// tablet openings are measured in landscape and turn with the tablet
function dt_turned(rects) = (is_landscape) ? rects : [for (r=rects) [tx0+r[2],tx0+r[3],-ty0-r[1],-ty0-r[0]]];
function dt_tablet_openings(v) = dt_turned(dt_openings(v,(is_landscape) ? tx0 : 0,(is_landscape) ? ty0 : 0));
// notches cut from the edge of the case opening, all the way through
function dt_notches(v) = (is_undef(v) || len(v)==0 || !is_v2(v)) ? [] :
	[for (r=v) let(p=v2_parse_addition(r))
		if (p[12] && p[7]==0 && is_num(p[2]) && is_num(p[3])) [cox0+p[5]-p[3],cox0+p[5]+p[3],coy0+p[6]-p[2],coy0+p[6]+p[2]]];
function dt_moved(rects,dx,dy) = [for (r=rects) [r[0]+dx,r[1]+dx,r[2]+dy,r[3]+dy]];

function dt_cuts(frame,sloped=true) =
	let(ux = -unequal_left_side_offset, uy = -unequal_bottom_side_offset,
	    screen_too = !frame || cut_cell_openings_and_bars_through_frame=="yes",
	    k = (using_px) ? mpp : 1,
	    home = concat(
			(home_button_location!=0 && expose_home_button=="yes" && home_button_height>0 && home_button_width>0) ?
				[dt_centered(home_x_loc,home_y_loc,home_button_width+2,home_button_height+2)] : [],
			(camera_location!=0 && expose_camera=="yes" && camera_height>0 && camera_width>0) ?
				[dt_centered(cam_x_loc,cam_y_loc,camera_width+4,camera_height+4)] : [],
			(expose_ambient_light_sensors=="yes") ? dt_tablet_openings(ttao) : []),
	    // the frame's opening for the keyguard, and the grooves in it for the keyguard's latches
	    top = max(keyguard_height/2, (on_frame_posts) ? kg_post_cl+post_hole_dia/2 : 0),
	    bottom = max(keyguard_height/2, (post_overhang>0) ? kg_post_cl+post_hole_dia/2 : 0),
	    side = keyguard_width/2,
	    groove = groove_width/2+dt_wall,
	    opening = [[-side,side,-bottom,top],
	               [-groove,groove,-bottom-((bottom_groove) ? groove_size : 0),top+((top_groove) ? groove_size : 0)],
	               [-side-((side_latches) ? groove_size : 0),side+((side_latches) ? groove_size : 0),-groove,groove]])
	concat(
		(screen_too) ? dt_bars() : [],
		(screen_too) ? dt_cells(sloped) : [],
		(screen_too && type_of_tablet!="blank") ? concat(dt_openings(screen_openings,osx0,osy0,k,true),dt_openings(m_s_o,osx0,osy0,k,true)) : [],
		(has_case && (frame || !has_frame)) ? dt_moved(concat(dt_openings(case_openings,cox0,coy0),dt_openings(m_c_o,cox0,coy0),
		                                                      dt_notches(case_additions),dt_notches(m_c_a)),ux,uy) : [],
		(frame || !has_frame) ? concat(dt_tablet_openings(tablet_openings),dt_tablet_openings(m_t_o)) : [],
		home,
		(add_symmetric_openings=="yes" && !has_frame) ? [for (r=home) [-r[1],-r[0],-r[3],-r[2]]] : [],
		(hide_screen_region=="yes") ? [[screen_x0,screen_x0+swm,screen_y0,screen_y0+shm]] : [],
		(hide_app_region=="yes") ? [[app_x0,app_x0+awm,app_y0,app_y0+ahm]] : [],
		(hide_grid_region=="yes" && column_count>0 && row_count>0) ? [[grid_x0,grid_x0+grid_width,grid_y0,grid_y0+grid_height]] : [],
		(frame) ? dt_moved(opening,kg_slide[0],kg_slide[1]) : []);

// The same rectangles as [v0,v1,t0,t1], measured from a split at x or y = at.
function dt_vt(r,at) = (is_landscape) ? [r[0]-at,r[1]-at,r[2],r[3]] : [at-r[3],at-r[2],r[0],r[1]];

// Where the split is, in x (landscape) or y (portrait). At 0 a keyguard with a grid is split on
// a rail: the middle one, or the one just right of or above the middle. The automatic types choose
// the rail with split_choice().
function split_at(frame) =
	(frame || split_line_location!=0 || row_count==0 || column_count==0) ? split_line_location :
	let(n = (is_landscape) ? column_count : row_count,
	    g0 = (is_landscape) ? grid_x0 : grid_y0,
	    p = ((is_landscape) ? grid_width : grid_height)/n)
	(!dt_fitted || n<3) ? g0+ceil(n/2)*p : split_choice()[0];

// The rail the automatic types split on (Ken, 31 Dec 2026): the one nearest the middle of the
// keyguard, or the one on either side of it if that has at least dt_min_gain more solid plastic
// along it and neither half would be longer than dt_max_half, tabs included. Of two as near the middle, the one with more plastic is the middle one.
// [where, where the middle rail is, how much more plastic, -1 or 1 when moved left/down or right/up]
function split_choice() =
	let(n = (is_landscape) ? column_count : row_count,
	    g0 = (is_landscape) ? grid_x0 : grid_y0,
	    p = ((is_landscape) ? grid_width : grid_height)/n,
	    part = dt_part(false),
	    middle = (is_landscape) ? (part[0]+part[1])/2 : (part[2]+part[3])/2,
	    t0 = (is_landscape) ? part[2] : part[0],
	    t1 = (is_landscape) ? part[3] : part[1],
	    // (cells without their slopes, which can meet over a thin rail and hide the plastic in it)
	    cuts = dt_cuts(false,false),
	    solid = [for (j=[1:n-1]) dt_solid(dt_strips(t0,t1,dt_in_band([for (r=cuts) dt_vt(r,g0+j*p)],0,0)))],
	    far = [for (j=[1:n-1]) round(2*abs(g0+j*p-middle))],
	    near = [for (j=[1:n-1]) if (far[j-1]==min(far)) j],
	    m = dt_most(near,solid),
	    // (a half already too long at the middle rail may stay as long as it is)
	    add = (has_frame) ? 0 : split_add,
	    half = [for (j=[1:n-1]) abs(g0+j*p-middle)+((is_landscape) ? part[1]-part[0] : part[3]-part[2])/2+add],
	    beside = [for (j=[m-1,m+1]) if (j>=1 && j<=n-1 && half[j-1]<=max(dt_max_half,half[m-1])+0.01) j],
	    k = (len(beside)==0) ? m : dt_most(beside,solid),
	    gain = solid[k-1]-solid[m-1],
	    best = (gain>=dt_min_gain-0.01) ? k : m)
	[g0+best*p, g0+m*p, gain, best-m];

function dt_solid(strips,i=0) = (i>=len(strips)) ? 0 : strips[i][1]-strips[i][0]+dt_solid(strips,i+1);
// of the rails given, the one with the most plastic; of equals, the last
function dt_most(rails,solid) =
	let(most = max([for (j=rails) solid[j-1]]), as_good = [for (j=rails) if (solid[j-1]>most-0.05) j])
	as_good[len(as_good)-1];

// The strips left of t0 to t1 once the cuts, [from,to], are taken out.
function dt_strips(t0,t1,cuts) =
	[for (s=concat([t0],[for (i=[0:1:len(cuts)-1]) if (len([for (j=[0:1:i-1]) if (cuts[j][1]==cuts[i][1]) 1])==0) cuts[i][1]]))
		if (s>=t0 && s<t1 && len([for (c=cuts) if (c[0]<=s && c[1]>s) 1])==0)
		let(e = min(concat([t1],[for (c=cuts) if (c[0]>s) c[0]])))
		if (e-s>0.01) [s,e]];

// Teeth, [middle, width, u], evenly spaced in a strip, with half a tooth's width of plastic
// left at each end. A strip shorter than 8 mm gets one smaller tooth.
function dt_fill(s,u) =
	let(len_s = s[1]-s[0], k = min(u,max(dt_min_u,len_s/8)))
	(len_s<dt_min_strip) ? [] :
	let(n = max(1,ceil((len_s-2*k)/(2*(dt_max_w-k)))),
	    w = (n==1) ? min(dt_max_w,max(len_s/2,4*dt_min_u)) : (len_s-2*k)/(2*n)+k,
	    pitch = 2*w-2*k,
	    first = (s[0]+s[1])/2-(n-1)*pitch/2)
	[for (i=[0:n-1]) [first+i*pitch,w,k]];

function dt_in_band(rects,v0,v1) = [for (r=rects) if (r[1]>v0+0.01 && r[0]<v1-0.01) [r[2],r[3]]];

// The automatic dovetails: [base, teeth, u beside the cells, strips without a tooth]. The halves meet
// in a straight line at v = base, and the first half's teeth reach 2*u past it.
function dt_fit(frame,at) =
	let(part = dt_vt(dt_part(frame),at),
	    cuts = [for (r=dt_cuts(frame)) dt_vt(r,at)],
	    in_grid = !frame && row_count>0 && column_count>0,
	    n = (is_landscape) ? row_count : column_count,
	    g0 = (is_landscape) ? grid_y0 : grid_x0,
	    g1 = g0+((is_landscape) ? grid_height : grid_width),
	    p = (g1-g0)/n,
	    // (sloped sides can meet over a thin rail, so a cell can reach a little past the split)
	    lean = max(dt_slope(rs_inc_acrylic),dt_slope(cts),dt_slope(cbs)),
	    beside = [for (c=(in_grid) ? dt_cells() : []) let(q=dt_vt(c,at)) if (q[0]>=-lean || q[1]<=lean) (q[0]>=-lean) ? q[0] : -q[1]],
	    room = (len(beside)==0) ? 0 : min(beside)-dt_wall,
	    u = (room<dt_min_u-0.001) ? 0 : min(1,room),
	    base = (u==0) ? 0 : -u,
	    // clear of the grid, with full size teeth
	    outside = dt_strips(part[2],part[3],concat(dt_in_band(cuts,base-dt_wall,base+2+dt_wall),(u>0) ? [[g0,g1]] : [])),
	    // on the rail between two columns of cells
	    inside = (u==0) ? [] : dt_strips(max(g0,part[2]),min(g1,part[3]),dt_in_band(cuts,base-dt_wall,base+2*u+dt_wall)),
	    m = (p>0) ? ceil(p/(2*(dt_max_w-u))) : 1,
	    w = p/(2*m)+u,
	    teeth_inside = [for (s=inside)
			let(rows = [for (i=[1:1:n*m-1]) let(c=g0+i*p/m) if (c-w/2-1>=s[0] && c+w/2+1<=s[1]) [c,w,u]])
			(len(rows)>0) ? rows : dt_fill(s,u)],
	    teeth_outside = [for (s=outside) dt_fill(s,1)],
	    all = concat(teeth_inside,teeth_outside))
	[base, [for (a=all) each a], u, len([for (a=all) if (len(a)==0) 1])];

// The dovetails of one fixed width, all the way along: [base, teeth].
function dt_regular() =
	let(cut_len = ((!has_case) ? tablet_height : kh)*2+ff*2)
	[-1, [for (i=[-cut_len/2+dovetail_width/2-1:dovetail_width*2-2:cut_len/2]) [i+dovetail_width/2+slide_dovetails,dovetail_width,1]]];

// What the half given loses, seen from above. The first half has the teeth and the second the
// sockets, which "tightness of dovetail joint" makes narrower or wider, never so narrow that
// less than half of a socket's mouth is left.
module split_cut_2d(half,joint){
	far = 1000;
	module teeth(tightness)
		for (d=joint[1]){
			g = min(tightness/2,(d[1]-2*d[2])/4);
			root = d[1]/2-g-((dt_trapezoids) ? 0 : d[2]);    // half its width where it starts, and at its tip
			tip = d[1]/2-g-((dt_trapezoids) ? d[2] : 0);
			translate([joint[0],d[0]])
			polygon([[-ff,-root],[0,-root],[2*d[2],-tip],[2*d[2],tip],[0,root],[-ff,root]]);
		}

	// (filling the cut's inner corners rounds the teeth's outer ones)
	offset(r=-dt_blunt,$fn=16) offset(r=dt_blunt,$fn=16)
	if (half=="first")
		difference(){
			translate([joint[0],-far]) square([far,2*far]);
			teeth(0);
		}
	else
		union(){
			translate([joint[0]-far,-far]) square([far,2*far]);
			teeth(tightness_of_dovetail_joint);
		}
}

// The cutting tool that leaves one half of the keyguard, or of the keyguard frame.
// @param half   "first" or "second", the half to keep
// @param frame  true for the keyguard frame
module split_cut(half,frame){
	at = split_at(frame);
	far = 1000;
	bottom = -((frame) ? keyguard_frame_thickness : kt)/2;
	
	translate((is_landscape) ? [at,0,0] : [0,at,0])
	rotate((is_landscape) ? 0 : -90)
	if (split_line_type=="flat"){
		translate([(half=="first") ? far/2 : -far/2,0,0]) cube([far,far*2,100],center=true);
	}
	else{
		joint = (dt_fitted) ? dt_fit(frame,at) : dt_regular();
		// a chamfer along the bottom edges, in two steps, guides the halves together and leaves
		// room for a first layer that spreads (Ken, 31 Dec 2026)
		c = min(concat([dt_chamfer],[for (d=joint[1]) (d[1]-2*d[2])/5]));

		linear_extrude(height=100,center=true) split_cut_2d(half,joint);
		for (i=[1,2])
			translate([0,0,bottom-50])
			linear_extrude(height=50+i*c/2) offset(delta=c*(3-i)/2) split_cut_2d(half,joint);
	}
}

// Renders a highlighted 1 mm slab at the split-line position for visual inspection,
// and echoes the distance from each edge to the console.
module show_line_split_location(){
	frame = splitting_frame;
	name = (frame) ? "frame" : "keyguard";
	at = split_at(frame);
	cx = (!frame && has_frame) ? kg_slide[0] : -unequal_left_side_offset;
	cy = (!frame && has_frame) ? kg_slide[1] : -unequal_bottom_side_offset;
	w = (frame) ? fw : kw;
	h = (frame) ? fh : kh;
	add = (!frame && has_frame) ? 0 : split_add;    // with a frame, the tabs are on the frame

	translate((is_landscape) ? [at,cy,0] : [cx,at,0])
	#cube((is_landscape) ? [1,h+10,10] : [w+10,1,10],center=true);

	echo();
	if (is_landscape)
		echo(str("split is located ", w/2+at-cx+add, " mm from left side of ", name, " and ", w/2-at+cx+add, " mm from right side of ", name));
	else
		echo(str("split is located ", h/2-at+cy+add, " mm from top side of ", name, " and ", h/2+at-cy+add, " mm from bottom side of ", name));
	echo();
}

// Tells the Console what the dovetails are, and when the plastic is too thin for them.
module echo_dovetails(frame){
	at = split_at(frame);
	lean = (is_landscape) ? 2*dt_slope(rs_inc_acrylic) : dt_slope(cts)+dt_slope(cbs);
	rail = max(0,((is_landscape) ? vrw : hrw)-lean);    // halfway up, if the cells have sloped sides
	where = (lean>0) ? " mm wide halfway up their sloped sides" : " mm wide";
	name = (is_landscape) ? "vertical" : "horizontal";
	tooth = (dt_trapezoids) ? "trapezoid" : "dovetail";
	
	if (dt_fitted){
		fit = dt_fit(frame,at);
		widths = [for (d=fit[1]) d[1]];
		echo();
		if (len(widths)==0) echo(str("!!!!!!! ISSUE !!!!!!! -- There is no room for ",tooth,"s along this split line, so it is a straight cut. Try a different split line location."));
		else echo(str("The split has ", len(widths), " ", tooth, (len(widths)==1) ? ", " : "s, ", round(min(widths)*10)/10,
		              (max(widths)-min(widths)<0.1) ? "" : str(" to ", round(max(widths)*10)/10), " mm wide.", (dt_trapezoids) ? " Trapezoids don't lock together, so glue the joint." : ""));
		if (!frame && row_count>0 && column_count>0 && split_line_location==0 && ((is_landscape) ? column_count : row_count)>2){
			choice = split_choice();
			back = round(choice[1]*10)/10;
			if (choice[3]!=0)
				echo(str("The split is one rail ", (is_landscape) ? ((choice[3]>0) ? "right of" : "left of") : ((choice[3]>0) ? "above" : "below"),
				         " the middle one, because that rail has ", round(choice[2]), " mm more solid plastic to join. This makes one half bigger. If it won't fit your printer, set split line location to ",
				         (back==0) ? 0.1 : back, " to split on the middle rail."));
		}
		if (!frame && row_count>0 && column_count>0 && split_line_location==0 && fit[2]==0 && len(widths)>0)
			echo(str("The ", name, " rails are ", round(rail*10)/10, where, ", too thin for ", tooth, "s, so between the cells the split is a straight cut. They need rails at least ",
			         2*(dt_min_u+dt_wall), " mm wide, and are strongest at 4 mm or more.", (dt_trapezoids) ? "" : " Glue the joint."));
		echo();
	}
	else if (split_line_type!="flat" && !frame && row_count>0 && column_count>0 && split_line_location==0 && rail<4){
		echo();
		echo(str("The ", name, " rails are ", round(rail*10)/10, where, ". Dovetails work best on rails at least 4 mm wide.",
		         (rail<2) ? " Dovetails are 2 mm deep, so pieces of these rails will come loose. Choose automatic trapezoids or automatic dovetails." : ""));
		echo();
	}
}

// Dispatches to the appropriate mounting geometry (slide-in tabs, raised tabs, or
// clip-on strap pedestals) based on the current mounting method parameter.
// @param depth  Keyguard thickness in mm; pass 0 for laser-cut (2D) output
module case_mounts(depth) {
	//add mounting points for cases
	if (m_m=="Slide-in Tabs"){
		if (depth>0){
			translate([0,0,-depth/2])
			linear_extrude(height = slide_in_tab_thickness)
			add_2d_slide_in_tabs();
		}
		else{
			add_2d_slide_in_tabs();
		}
	}
	else if (m_m=="Raised Tabs" && is_3d_printed && depth > 0){
		add_raised_tabs(depth);
	}
	else if (m_m=="Clip-on Straps" && is_3d_printed && depth > 0 && !no_clips){
		add_clip_on_strap_pedestals(depth);
	}
}

// Places the 2D slide-in tab profiles on the horizontal and/or vertical edges of
// the case opening, ready to be extruded to the slide-in tab thickness. That edge
// is the keyguard's outline, or the frame's when there is a keyguard frame.
module add_2d_slide_in_tabs() {
	h_sitlen = horizontal_slide_in_tab_length_incl_acrylic;
	v_sitlen = vertical_slide_in_tab_length_incl_acrylic;
	h_sitwid = horizontal_slide_in_tab_width;
	v_sitwid = vertical_slide_in_tab_width;
	// if the length of tabs = 2 and the distance between them is 0 then the render step fails separateh them by ff
	h_sitdist = (h_sitlen == 2 && distance_between_horizontal_slide_in_tabs == 0) ? distance_between_horizontal_slide_in_tabs + ff : distance_between_horizontal_slide_in_tabs;
	v_sitdist = (v_sitlen == 2 && distance_between_vertical_slide_in_tabs == 0) ? distance_between_vertical_slide_in_tabs + ff : distance_between_vertical_slide_in_tabs;
	// the tabs stand on the case opening's edge, as raised tabs do. Without a frame kw/kh
	// IS the case opening; with one it is only the keyguard inside the frame, which put
	// the frame's tabs inside its own border, where they vanished (Ken, 23 Nov 2026)
	edge_w = (has_case) ? cow : kw;
	edge_h = (has_case) ? coh : kh;

	if(slide_in_tab_locations == "horizontal only" || slide_in_tab_locations == "horizontal and vertical"){
		left_slide_in_tab_offset = -edge_w/2+ff;
		
		translate([left_slide_in_tab_offset,-h_sitdist/2-h_sitwid/2+ulbs])
		mirror([1,0,0])
		create_2D_slide_in_tab(h_sitlen,h_sitwid);
		
		translate([left_slide_in_tab_offset,h_sitdist/2+h_sitwid/2+ulbs])
		mirror([1,0,0])
		create_2D_slide_in_tab(h_sitlen,h_sitwid);
		
		right_slide_in_tab_offset = edge_w/2-ff;
		
		translate([right_slide_in_tab_offset,-h_sitdist/2-h_sitwid/2+ulbs])
		create_2D_slide_in_tab(h_sitlen,h_sitwid);

		translate([right_slide_in_tab_offset,h_sitdist/2+h_sitwid/2+ulbs])
		create_2D_slide_in_tab(h_sitlen,h_sitwid);
	}
	if(slide_in_tab_locations == "vertical only" || slide_in_tab_locations == "horizontal and vertical"){
		bottom_slide_in_tab_offset = -edge_h/2+ff;
		
		translate([-v_sitdist/2-v_sitwid/2+ulos, bottom_slide_in_tab_offset])
		rotate([0,0,-90])
		create_2D_slide_in_tab(v_sitlen,v_sitwid);

		translate([v_sitdist/2+v_sitwid/2+ulos,bottom_slide_in_tab_offset])
		rotate([0,0,-90])
		create_2D_slide_in_tab(v_sitlen,v_sitwid);

		top_slide_in_tab_offset = edge_h/2-ff;

		translate([-v_sitdist/2-v_sitwid/2+ulos, top_slide_in_tab_offset])
		rotate([0,0,90])
		create_2D_slide_in_tab(v_sitlen,v_sitwid);

		translate([v_sitdist/2+v_sitwid/2+ulos, top_slide_in_tab_offset])
		rotate([0,0,90])
		create_2D_slide_in_tab(v_sitlen,v_sitwid);
	}
}

// Builds the 2D profile for a single slide-in tab, including the rounded hook
// geometry that grips the edge of the tablet case.
// @param tab_length  Length of the tab in mm (parallel to the keyguard edge)
// @param tab_width   Width of the tab in mm (perpendicular to the keyguard edge)
module create_2D_slide_in_tab(tab_length,tab_width){
	x1_offset = -tab_length/2;
	x2_offset = tab_length/2-2;
	
	translate([x2_offset,0,0])
	difference(){
		offset(r=2)
		square([tab_length,tab_width-4],center=true);
		
		translate([x1_offset,0,0])
		square([4,tab_width+2],center=true);
	}
	
	if (tab_length>=3){
		translate([1.5,tab_width/2+1.44,0])
		difference(){
			square(3,center=true);
			circle(d=3);
			
			translate([.75,0,0])
			square([1.51,3.01],center=true);
			
			translate([0,.75,0])
			square([3.01,1.51],center=true);
		}
		
		translate([1.5,-tab_width/2-1.44,0])
		difference(){
			square(3,center=true);
			circle(d=3);
			
			translate([.75,0,0])
			square([1.51,3.01],center=true);
			
			translate([0,-.75,0])
			square([3.01,1.51],center=true);
		}
	}
}

// Places the four (or eight) tapered pedestals on the case-opening border that
// clip-on straps snap onto to secure the keyguard. Routes through the V2
// case_additions placer add_manual_mount_pedestals_v2 with synthetic ped1-4 rows,
// so this built-in feature shares geometry with user-supplied manual mount
// pedestals (their insets were unified). We call the V2 placer directly rather
// than emitting these as real case_additions, so that cut_manual_mount_pedestal_slots_v2
// — which would cut wedge grooves AT each pedestal — does not run on these rows;
// the wedge grooves for the built-in straps are cut separately by clip_on_straps_groove().
// @param depth  Surface-z thickness in mm — forwarded to add_manual_mount_pedestals_v2
//               so pedestals sit on top of the slab at z = depth/2 (kt for the
//               standard keyguard call site, keyguard_frame_thickness for the frame).
module add_clip_on_strap_pedestals(depth){
	// V2 row: [ID, shape, height, width, corner, x, y, cb, [trim]]
	// addition x/y in rows are in CASE-OPENING-RELATIVE coords (0,0 = case bottom-left).
	// The V2 dispatcher uses kx0/ky0 (keyguard origin) when generate_keyguard, but
	// case_x0/case_y0 (case origin) when generating the frame; an outer translate
	// compensates so the rows can be written case-relative regardless of mode.
	shift_x = generate_keyguard ? (kw - cow)/2 : 0;
	shift_y = generate_keyguard ? (kh - coh)/2 : 0;
	hy_lo = coh/2 - distance_between_horizontal_clips/2 - horizontal_pedestal_width/2 + pedestal_corner_inset + ulbs;
	hy_hi = coh/2 + distance_between_horizontal_clips/2 + horizontal_pedestal_width/2 - pedestal_corner_inset + ulbs;
	vx_lo = cow/2 - distance_between_vertical_clips/2 - vertical_pedestal_width/2 + pedestal_corner_inset + ulos;
	vx_hi = cow/2 + distance_between_vertical_clips/2 + vertical_pedestal_width/2 - pedestal_corner_inset + ulos;

	if(clip_locations=="horizontal only" || clip_locations=="horizontal and vertical"){
		// ped4 = left-edge horizontal pedestals (anchor at case left, offset right by inset);
		// ped2 = right-edge pedestals (anchor at case right via addition_x=cow, offset left).
		h_rows = [
			[1, "ped4", 0, 0, 0, 0,   hy_lo, 0, []],
			[2, "ped4", 0, 0, 0, 0,   hy_hi, 0, []],
			[3, "ped2", 0, 0, 0, cow, hy_lo, 0, []],
			[4, "ped2", 0, 0, 0, cow, hy_hi, 0, []],
		];
		translate([shift_x, shift_y, 0])
		add_manual_mount_pedestals_v2(h_rows, depth);
	}
	if(clip_locations=="vertical only" || clip_locations=="horizontal and vertical"){
		// ped3 = bottom-edge vertical pedestals (anchor at case bottom, offset up);
		// ped1 = top-edge pedestals (anchor at case top via addition_y=coh, offset down).
		v_rows = [
			[5, "ped3", 0, 0, 0, vx_lo, 0,   0, []],
			[6, "ped3", 0, 0, 0, vx_hi, 0,   0, []],
			[7, "ped1", 0, 0, 0, vx_lo, coh, 0, []],
			[8, "ped1", 0, 0, 0, vx_hi, coh, 0, []],
		];
		translate([shift_x, shift_y, 0])
		add_manual_mount_pedestals_v2(v_rows, depth);
	}
}



// Places raised tab assemblies on the left/right edges (horizontal), top/bottom
// edges (vertical), or all four edges, according to raised_tab_locations.
// "Horizontal" always means left and right edges; "vertical" always means top
// and bottom edges, regardless of keyguard orientation.
// @param depth  Keyguard thickness in mm; determines the tab starting height and ramp geometry
module add_raised_tabs(depth) {
	s = (raised_tabs_starting_height < depth - 1) ? raised_tabs_starting_height : depth - 1;
	z = -depth/2+s;

	h_w   = horizontal_raised_tab_width;
	h_len = horizontal_raised_tab_length;
	h_d   = distance_between_horizontal_raised_tabs;

	v_w   = vertical_raised_tab_width;
	v_len = vertical_raised_tab_length;
	v_d   = distance_between_vertical_raised_tabs;

	if (horiz_rt) {
		// Left edge — tab extends in -X; width spans along Y
		translate([-cow/2, -h_w-h_d/2+ulbs, z])
		mirror([1,0,0])
		raised_tab(depth, h_w, h_len);

		translate([-cow/2, h_d/2+ulbs, z])
		mirror([1,0,0])
		raised_tab(depth, h_w, h_len);

		// Right edge — tab extends in +X; width spans along Y
		translate([cow/2, -h_w-h_d/2+ulbs, z])
		raised_tab(depth, h_w, h_len);

		translate([cow/2, h_d/2+ulbs, z])
		raised_tab(depth, h_w, h_len);
	}

	if (vert_rt) {
		// Bottom edge — tab extends in -Y; width spans along X
		// rotate([0,0,-90]) maps +X→-Y so the ramp faces outward
		translate([-v_d/2-v_w+ulos, -coh/2, z])
		rotate([0,0,-90])
		raised_tab(depth, v_w, v_len);

		translate([v_d/2+ulos, -coh/2, z])
		rotate([0,0,-90])
		raised_tab(depth, v_w, v_len);

		// Top edge — tab extends in +Y; width spans along X
		// rotate([0,0,90]) maps +X→+Y so the ramp faces outward
		translate([-v_d/2-v_w+ulos, coh/2, z])
		rotate([0,0,90])
		mirror([0,1,0])
		raised_tab(depth, v_w, v_len);

		translate([v_d/2+ulos, coh/2, z])
		rotate([0,0,90])
		mirror([0,1,0])
		raised_tab(depth, v_w, v_len);
	}
}

// Builds a single raised tab with a ramped approach and flat gripping tread that
// hooks over the case edge. Optionally includes a magnet recess.
// @param depth      Keyguard thickness in mm; controls available ramp height
// @param tab_width  Width of the tab in mm (dimension along the case edge)
// @param tab_length Length of the tab in mm (dimension projecting from the case edge)
module raised_tab(depth, tab_width, tab_length){
	a = tab_length;
	b = raised_tab_height;
	s = (raised_tabs_starting_height < depth - 1) ? raised_tabs_starting_height : depth - 1;
	angle = ramp_angle;
	e = preferred_raised_tab_thickness;  // honored exactly; only the starting height (s) is limited
	r_h = a * tan(angle);
		
	// magnet variables
	ml = (magnet_size=="20 x 8 x 1.5") ? 20 : 
		 (magnet_size=="40 x 10 x 2") ? 40 : 
		 0;
		 
	mw = (magnet_size=="20 x 8 x 1.5") ? 8 : 
		 (magnet_size=="40 x 10 x 2") ? 10 : 
		 0;

	mh = (magnet_size=="20 x 8 x 1.5") ? 1.5 : 
		 (magnet_size=="40 x 10 x 2") ? 2 : 
		 0;
		 
	th1 = (embed_magnets=="no") ? e : max(e, mh+1);
	th2 = (embed_magnets=="no") ? e : max(e, mh+2);  // ramp-only tab: its magnet pocket sits higher

	if (r_h > b){  //tread exists
		f = (sin(angle)!=0) ? (b-s)/sin(angle) : a;
		h1 = (b-s)/tan(angle);

		tangle = 90-(180-angle)/2;
		x = sin(tangle)*e;
		g = a - h1 + x + 50*ff;    // (starts 50*ff early, to overlap the ramp, and ends at a)
		r = f + x;
		
		difference(){
			union(){
				difference(){
					rotate([0,-angle,0])
					translate([-2,0,0])
					cube([r+2,tab_width,e]);
				
					translate([-5,-ff,-5])
					cube([5,tab_width+2*ff,5]);
				}
					
				translate([h1-x-50*ff,0,b-s])
				difference(){
					union(){
						cube([g-2.5,tab_width,th1]);
						
						translate([g-2.5,2.5,0])
						cube([2.5,tab_width-5,th1]);
						
						translate([g-2.5,0,0])
						difference(){
							union(){
								translate([0,2.5,0])
								cylinder(h=th1,r=2.5);
								
								translate([0,tab_width-2.5,0])
								cylinder(h=th1,r=2.5);
							}
							translate([-6,-ff,-ff])
							cube([6,tab_width+2*ff,th1+2*ff]);
						}
					}
			
					translate([g+ff,0,th1/2])
					rotate([0,-45,0])
					cube([th1,tab_width,th1]);
				}
			}
			
			if(embed_magnets=="yes"){
				translate([h1-x+2,(tab_width-ml)/2,b-s+.4])
				union(){
					cube([mw,ml+(tab_width-ml)/2+1,mh]);
					#cube([mw,ml,mh]);
				}
			}
			
			translate([-6,-ff,depth-s])
			cube([5,tab_width+2*ff,5]);
			
			translate([0,-ff,e])
			rotate([0,-ramp_angle,0])
			translate([-5,0,0])
			cube([r+10,tab_width+2*ff,3]);
		}
	}
	else{ // tread doesn't exist
		h1 = a;
		f = h1/cos(angle);
		
		difference(){
			rotate([0,-angle,0])
			difference(){
				union(){
					translate([-2,0,0])
					cube([f+2-2.5,tab_width,th2]);

					translate([f-2.5,2.5,0])
					cube([2.5,tab_width-5,th2]);

					translate([f-2.5,2.5,0])
					cylinder(h=th2,r=2.5);

					translate([f-2.5,tab_width-2.5,0])
					cylinder(h=th2,r=2.5);
				}

				translate([f+ff,0,th2/2])
				rotate([0,-45,0])
				cube([th2,tab_width,th2]);

				translate([-th2+2-ff,-ff,depth/2])
				rotate([0,-45,0])
				cube([th2,tab_width+2*ff,th2]);
				

				if(embed_magnets=="yes"){
					translate([2,(tab_width-ml)/2,.6])
					union(){
						cube([mw+.5,ml+(tab_width-ml)/2-.5,mh+.5]);
						#cube([mw+.5,ml,mh+.5]);
						translate([(mw-1)/2,0,0])
						cube([1,ml+(tab_width-ml)/2+1,mh+.5]);
					}
				}
			}
			
			translate([-5,-ff,-5])
			cube([5,tab_width+2*ff,5]);
			
			translate([-5-1.25,-ff,depth/2-.5])
			cube([5,tab_width+2*ff,5]);
		}
	}
}

// Creates a quarter-cylinder wedge used to cut outer-arc (oa) corners in keyguard
// openings, with optional chamfering on the outer edge for 3D-printed keyguards.
// @param rotation     Z-axis rotation in degrees to position the wedge at the correct corner
// @param diameter     Diameter of the arc in mm
// @param thickness    Keyguard thickness in mm
// @param slope        Slope angle in degrees for the chamfer/taper
// @param type         "oa" applies outer-arc chamfer; any other value omits it
// @param edge_chamfer Chamfer depth in mm — pass cec for screen-region arcs,
//                     kec for case-region arcs (default 0.6 preserves legacy behaviour)
module create_cutting_tool(rotation,diameter,thickness,slope,type,edge_chamfer=0.6){
	rotate([0,0,rotation])
	difference(){
		translate([0,0,-thickness/2-ff/2])
		cube(size=[diameter/2+ff*2,diameter/2+ff*2,thickness+ff]);
		intersection(){
			cylinder(h=thickness+ff*4,r1=diameter/2,r2=diameter/2-(thickness/tan(slope)),center=true);
			if (type=="oa" && is_3d_printed){ //outer arcs are chamfered
				chamfer_circle_radius1 = diameter/2+(tan(45)*(thickness-edge_chamfer)); // bottom radius
				chamfer_circle_radius2 = diameter/2 - edge_chamfer;                    // top radius
				cylinder(h=thickness+ff*2,r1=chamfer_circle_radius1,r2=chamfer_circle_radius2,center=true);
			}
		}
	}
}

// Creates the 2D quarter-circle wedge profile used for outer-arc corner cuts in
// laser-cut keyguard outlines.
// @param rotation  Z-axis rotation in degrees to position the wedge at the correct corner
// @param diameter  Diameter of the arc in mm
module create_cutting_tool_2d(rotation,diameter){
	rotate([0,0,rotation])
	difference(){
		translate([0,0])
		square([diameter/2+ff*2,diameter/2+ff*2]);

		circle(r=diameter/2);
	}
}

// Cuts the home button and camera openings from the keyguard at the positions
// defined by the selected tablet's built-in dimension data.
// @param depth  Cutting depth in mm; pass 0 for laser-cut (2D) output
module home_camera(depth){
	// Home button: square -> "c" (circle); rectangular -> "hd" (pill).
	// Anchor "c" centres the shape at the translate origin. Locations 2 and 4 slope
	// the top and bottom edges; locations 1 and 3 slope the left and right edges.
	// type="tablet" selects keyguard_edge_chamfer (kec) at the cut face, matching
	// cut_als_openings and the rest of the tablet-body cuts.
	if (home_button_location!=0 && expose_home_button=="yes" && home_button_height > 0 && home_button_width > 0){
		hb_square = (home_button_height == home_button_width);
		hb_tb = (home_button_location==2 || home_button_location==4) ? hbes : 90;
		hb_lr = (home_button_location==2 || home_button_location==4) ? 90   : hbes;

		translate([home_x_loc, home_y_loc, 0])
		cut_opening_v2(home_button_width, home_button_height,
			hb_square ? "c" : "hd", "c", "T",
			hb_tb, hb_tb, hb_lr, hb_lr, 0, undef, depth, "tablet");
	}
	// Camera: square -> "c" (cut_opening's "c" laser-cut branch already inflates by
	// sat_incl_acrylic/tan(top_slope), which equals camera_offset_acrylic when
	// top_slope==camera_cut_angle). Rectangular -> "hd"; cut_opening's "hd" laser-cut
	// branch does not inflate, so pre-inflate the dimensions here to preserve the
	// original camera_offset_acrylic clearance for the camera lens cone of vision.
	if (camera_location!=0 && expose_camera=="yes" && camera_height > 0 && camera_width > 0){
		cm_square = (camera_height == camera_width);
		coa = camera_offset_acrylic; // 0 in 3D mode; sat_incl_acrylic/tan(camera_cut_angle) for laser-cut
		rect_laser = !is_3d_printed && !cm_square;
		cw = rect_laser ? camera_width  + coa*2 : camera_width;
		ch = rect_laser ? camera_height + coa*2 : camera_height;
		sl = (is_3d_printed) ? camera_cut_angle : 90;

		// Top slope: the square "c" laser-cut branch consumes top_slope only as
		// the tangent for its size inflation (then cuts vertically), so it must
		// stay camera_cut_angle. The rectangular "hd" branch applies the slope
		// literally, so it must follow sl (90 in laser-cut) like the other three
		// faces — otherwise the laser-cut camera keeps a sloped top edge.
		translate([cam_x_loc, cam_y_loc, 0])
		cut_opening_v2(cw, ch, cm_square ? "c" : "hd", "c", "T",
			cm_square ? camera_cut_angle : sl, sl, sl, sl, 0, undef, depth, "tablet");
	}
}

// Dispatches to the appropriate mounting-point cutting module (suction cups, velcro
// recesses, screw-on strap slots, or clip-on strap grooves) based on the current
// mounting method parameter.
module mounting_points(){
	if (m_m=="Suction Cups"){
		suction_cups();
	}
	else if (m_m=="Velcro"){
		velcro();
	}
	else if (m_m=="Screw-on Straps"){
		screw_on_straps();
	}
	else if (m_m=="Clip-on Straps" && !no_clips){
		clip_on_straps_groove();
	}
	else {
		//No Mount option
	}
}

// Cuts four pairs of suction-cup mounting holes (outer recess and inner bore)
// into the border region of the keyguard, plus four retainer-clip slots cut
// partway into the top surface. Routes through cut_opening_v2 — circles are
// shape "c" anchored at centre; the retainer slots are shape "r" anchored at
// centre with the "other" parameter giving the cut depth from the top face.
// Refactor side-effect: the kec edge chamfer (1mm default) now applies to
// every cut here. Previously these were raw cylinder()/cube() with sharp edges.
module suction_cups(){
	major_dim = max(tablet_width,tablet_height);
	x_l = -major_dim/2 + left_border_width/2;
	x_r =  major_dim/2 - right_border_width/2;
	slot_dep = kt - 2; // retainer slot cuts kt-2 mm from the top face, preserving a 2 mm floor

	for (xp = [x_l, x_r]) {
		// Outer suction-cup recess + inner bore at each of the four border positions.
		for (yc = [40, -40]) {
			translate([xp, yc, 0])
			cut_opening_v2(7.5, 7.5, "c", "c", "t", 90,90,90,90, 0, undef, kt, "keyguard");

			// Inner bore is offset toward the keyguard interior — +5 (toward 0) on the
			// upper position, -5 (toward 0) on the lower one.
			y_inner = (yc > 0) ? yc - 5 : yc + 5;
			translate([xp, y_inner, 0])
			cut_opening_v2(4.5, 4.5, "c", "c", "t", 90,90,90,90, 0, undef, kt, "keyguard");
		}
		// Retainer-clip slots: 10×15 partial-depth pockets straddling each border position.
		// y centres at 38 (upper) and -38 (lower) match the original 30.5+15/2 / -45.5+15/2 math.
		for (yc = [38, -38])
			translate([xp, yc, 0])
			cut_opening_v2(10, 15, "r", "c", "t", 90,90,90,90, 0, slot_dep, kt, "keyguard");
	}
}

// Cuts four shallow recesses on the bottom surface of the keyguard border to
// accept round or square velcro pads for mounting. Routes through cut_opening_v2
// with a negative "other" value (1.75 mm cut from the bottom face — matches the
// original cube/cylinder geometry which extended 0.75 mm below the keyguard but
// only 1.75 mm into the keyguard material).
// Refactor side-effect: adds the kec edge chamfer at the cut face.
module velcro(){
	major_dim = max(tablet_width,tablet_height);
	if (m_m=="Velcro"){
		shape = (velcro_size<=3) ? "c" : "r";
		x_l = -major_dim/2 + velcro_diameter/2 + 2;
		x_r =  major_dim/2 - velcro_diameter/2 - 2;
		for (xp = [x_l, x_r])
			for (yp = [30, -30])
				translate([xp, yp, 0])
				cut_opening_v2(velcro_diameter, velcro_diameter, shape, "c", "t", 90,90,90,90, 0, -1.75, kt, "keyguard");
	}
}

// Cuts the slots and flange bores for Keyguard AT-style screw-on acrylic strap tabs
// into the keyguard border, supporting both full-depth and partial-depth cuts.
// Screw holes and rectangular slots route through cut_opening_v2; the triangular
// flange bores ($fn=3 cylinders) stay as direct primitives — they accommodate
// specific hardware geometry with no V2 shape equivalent.
// Refactor side-effect: kec edge chamfer now applies to the screw holes and slots.
module screw_on_straps(){
	major_dim = max(tablet_width,tablet_height);
	slot_dep = kt - strap_cut_to_depth; // partial-depth slot cut from top

	if (strap_cut_to_depth<kt) {  // slot + flange bores for Keyguard AT's acrylic tabs
		// Slot rectangle centres: x at (major_dim/2 - 5), y at ±40. Slot is 12 wide × 11 tall.
		for (xp = [-major_dim/2 + 5, major_dim/2 - 5])
			for (yp = [40, -40])
				translate([xp, yp, 0])
				cut_opening_v2(12, 11, "r", "c", "t", 90,90,90,90, 0, slot_dep, kt, "keyguard");

		// Triangular flange bores ($fn=3) — kept as raw primitives. Inner-edge cylinders
		// at x = -major_dim/2-1 (left) and x = major_dim/2 (right, rotated 180°);
		// each pair sits 11 mm apart in y, straddling y = ±40.
		for (yp = [34.5, 45.5]) {
			translate([-major_dim/2-1, yp,    -kt/2+strap_cut_to_depth]) cylinder(h=kt, d=7, $fn=3);
			translate([-major_dim/2-1,-yp,    -kt/2+strap_cut_to_depth]) cylinder(h=kt, d=7, $fn=3);
			translate([ major_dim/2,   yp,    -kt/2+strap_cut_to_depth]) rotate([0,0,180]) cylinder(h=kt, d=7, $fn=3);
			translate([ major_dim/2,  -yp,    -kt/2+strap_cut_to_depth]) rotate([0,0,180]) cylinder(h=kt, d=7, $fn=3);
		}
	}
	// Screw through-holes at the four corners of the border.
	for (xp = [-major_dim/2 + 5.5, major_dim/2 - 5.5])
		for (yp = [40, -40])
			translate([xp, yp, 0])
			cut_opening_v2(6, 6, "c", "c", "t", 90,90,90,90, 0, undef, kt, "keyguard");
}

// Cuts the wedge-shaped grooves on the edges of the keyguard that clip-on strap
// clips hook into, for horizontal and/or vertical clip locations.
module clip_on_straps_groove(){
	xloc = (add_sloped_keyguard_edge=="no") ? cow :
	       (extend_lip_to_edge_of_case=="no") ? cow + hsew*2-2 : case_width-2;
	yloc = (add_sloped_keyguard_edge=="no") ? coh :
	       (extend_lip_to_edge_of_case=="no") ? coh + vsew*2-2 : case_height-2;
	
	w1 = (!has_case) ? tablet_width :xloc;
	h1 = (!has_case) ? tablet_height : yloc;
	x0 = -w1/2;
	y0 = -h1/2;
	
	if(clip_locations=="horizontal only" || clip_locations =="horizontal and vertical"){
		translate([x0+groove_setback, -distance_between_horizontal_clips/2+ulbs, vertical_offset])
		rotate([90,0,0])
		linear_extrude(height = horizontal_slot_width)
		polygon(points=[[0,0],[groove_slot_width,0],[groove_slot_width+groove_slant,groove_depth],[groove_slant,groove_depth]]);

		translate([x0+groove_setback, distance_between_horizontal_clips/2+horizontal_slot_width+ulbs, vertical_offset])
		rotate([90,0,0])
		linear_extrude(height = horizontal_slot_width)
		polygon(points=[[0,0],[groove_slot_width,0],[groove_slot_width+groove_slant,groove_depth],[groove_slant,groove_depth]]);

		translate([-x0-(groove_setback+groove_slot_width), -distance_between_horizontal_clips/2+ulbs, vertical_offset])
		rotate([90,0,0])
		linear_extrude(height = horizontal_slot_width)
		polygon(points=[[0,0],[groove_slot_width,0],[groove_slot_width-groove_slant,groove_depth],[-groove_slant,groove_depth]]);

		translate([-x0-(groove_setback+groove_slot_width), distance_between_horizontal_clips/2+horizontal_slot_width+ulbs, vertical_offset])
		rotate([90,0,0])
		linear_extrude(height = horizontal_slot_width)
		polygon(points=[[0,0],[groove_slot_width,0],[groove_slot_width-groove_slant,groove_depth],[-groove_slant,groove_depth]]);
	}

	if(clip_locations=="vertical only" || clip_locations =="horizontal and vertical"){
		translate([-distance_between_vertical_clips/2-vertical_slot_width+ulos, y0+groove_setback,  vertical_offset])
		rotate([90,0,90])
		linear_extrude(height = vertical_slot_width)
		polygon(points=[[0,0],[groove_slot_width,0],[groove_slot_width+groove_slant,groove_depth],[groove_slant,groove_depth]]);

		translate([distance_between_vertical_clips/2+ulos, y0+groove_setback,  vertical_offset])
		rotate([90,0,90])
		linear_extrude(height = vertical_slot_width)
		polygon(points=[[0,0],[groove_slot_width,0],[groove_slot_width+groove_slant,groove_depth],[groove_slant,groove_depth]]);

		translate([-distance_between_vertical_clips/2+ulos, -y0-groove_setback,  vertical_offset])
		rotate([90,0,-90])
		linear_extrude(height = vertical_slot_width)
		polygon(points=[[0,0],[groove_slot_width,0],[groove_slot_width+groove_slant,groove_depth],[groove_slant,groove_depth]]);

		translate([distance_between_vertical_clips/2 + vertical_slot_width+ulos, -y0-groove_setback,  vertical_offset])
		rotate([90,0,-90])
		linear_extrude(height = vertical_slot_width)
		polygon(points=[[0,0],[groove_slot_width,0],[groove_slot_width+groove_slant,groove_depth],[groove_slant,groove_depth]]);
	}
}

// Cuts the status bar, message bar, and command bar openings (upper and lower) through
// the keyguard at their configured heights and positions. Each bar is a centred
// rounded rectangle ("r" + anchor "c") cut in the screen region; type="screen"
// places the cut at the top of the keyguard (sat/2 - kt/2) and applies cell_edge_chamfer.
// @param depth  Cutting depth in mm; pass 0 for laser-cut (2D) output
module bars(depth, reg="screen"){
	if (expose_status_bar=="yes" && expose_upper_message_bar=="no" && expose_upper_command_bar=="no" && sbh_adjust>0){
		translate([adj_lec/2-adj_rec/2,ahm/2-sbhm+sbh_adjust/2,0])
		cut_opening_v2(bar_width,sbh_adjust+ff,"r","c","T",90,90,90,90,bcr,undef,depth,reg);
	}
	if (expose_status_bar=="yes" && expose_upper_message_bar=="yes" && expose_upper_command_bar=="no" && sbh_adjust+umbh_adjust>0){
		translate([adj_lec/2-adj_rec/2,ahm/2-sbhm-umbhm+(max(sbh_adjust,0)+umbh_adjust)/2,0])
		cut_opening_v2(bar_width,max(sbh_adjust,0)+umbh_adjust+ff,"r","c","T",90,bar_edge_slope_inc_acrylic,90,90,bcr,undef,depth,reg);
	}

	if (expose_status_bar=="no" && expose_upper_message_bar=="yes" && expose_upper_command_bar=="yes" && umbh_adjust+ucbh_adjust>0){
		translate([adj_lec/2-adj_rec/2,ahm/2-sbhm-umbhm-ucbhm+(max(umbh_adjust,0)+ucbh_adjust)/2,0])
		cut_opening_v2(bar_width,max(umbh_adjust+ff,0)+ucbh_adjust,"r","c","T",90,90,90,90,bcr,undef,depth,reg);
	}

	if (expose_status_bar=="yes" && expose_upper_message_bar=="yes" && expose_upper_command_bar=="yes" && sbh_adjust+umbh_adjust+ucbh_adjust>0){
		translate([adj_lec/2-adj_rec/2,ahm/2-sbhm-umbhm-ucbhm+(max(sbh_adjust,0)+max(umbh_adjust,0)+ucbh_adjust)/2,0])
		cut_opening_v2(bar_width,max(sbh_adjust,0)+max(umbh_adjust,0)+ucbh_adjust+ff,"r","c","T",90,90,90,90,bcr,undef,depth,reg);
	}

	if (expose_status_bar=="no" && expose_upper_message_bar=="yes" && expose_upper_command_bar=="no" && umbh_adjust>0){
		translate([adj_lec/2-adj_rec/2,ahm/2-sbhm-umbhm+(umbh_adjust)/2,0])
		cut_opening_v2(bar_width,umbh_adjust+ff,"r","c","T",90,bar_edge_slope_inc_acrylic,90,90,bcr,undef,depth,reg);
	}

	if (expose_status_bar=="no" && expose_upper_message_bar=="no" && expose_upper_command_bar=="yes" && ucbh_adjust>0){
		translate([adj_lec/2-adj_rec/2,ahm/2-sbhm-umbhm-ucbhm+(ucbh_adjust)/2,0])
		cut_opening_v2(bar_width,ucbh_adjust+ff,"r","c","T",90,90,90,90,bcr,undef,depth,reg);
	}

	if (expose_status_bar=="yes" && expose_upper_message_bar=="no" && umbhm>0 && expose_upper_command_bar=="yes" && sbh_adjust+ucbh_adjust>0){
		translate([adj_lec/2-adj_rec/2,ahm/2-sbhm+sbh_adjust/2,0])
		cut_opening_v2(bar_width,sbh_adjust+ff,"r","c","T",90,90,90,90,bcr,undef,depth,reg);

		translate([adj_lec/2-adj_rec/2,ahm/2-sbhm-umbhm-ucbhm+(ucbh_adjust)/2,0])
		cut_opening_v2(bar_width,ucbh_adjust+ff,"r","c","T",90,90,90,90,bcr,undef,depth,reg);
	}

	if (expose_status_bar=="yes" && expose_upper_message_bar=="no" && umbhm==0 && expose_upper_command_bar=="yes" && sbh_adjust+ucbh_adjust>0){
		translate([adj_lec/2-adj_rec/2,ahm/2-sbhm+sbh_adjust/2,0])
		cut_opening_v2(bar_width,sbh_adjust+ff,"r","c","T",90,90,90,90,bcr,undef,depth,reg);

		translate([adj_lec/2-adj_rec/2,ahm/2-sbhm-umbhm-ucbhm+(ucbh_adjust)/2+bcr,0])
		cut_opening_v2(bar_width,ucbh_adjust+bcr*2+ff,"r","c","T",90,90,90,90,bcr,undef,depth,reg);
	}

	if (expose_lower_message_bar=="yes" && expose_lower_command_bar=="no" && lmbh_adjust>0){
		translate([adj_lec/2-adj_rec/2,-ahm/2+lmbh_adjust/2+max(lcbh_adjust,0)+adj_bec,0])
		cut_opening_v2(bar_width,lmbh_adjust+ff,"r","c","T",90,bar_edge_slope_inc_acrylic,90,90,bcr,undef,depth,reg);
	}

	if (expose_lower_message_bar=="no" && expose_lower_command_bar=="yes" && lcbh_adjust>0){
		translate([adj_lec/2-adj_rec/2,-ahm/2+lcbhm/2+adj_bec/2,0])
		cut_opening_v2(bar_width,lcbh_adjust+ff,"r","c","T",90,90,90,90,bcr,undef,depth,reg);
	}

	if (expose_lower_message_bar=="yes" && expose_lower_command_bar=="yes" && (lmbh_adjust+max(lcbh_adjust,0))>0){
		translate([adj_lec/2-adj_rec/2,-ahm/2+(lmbh_adjust+max(lcbh_adjust,0))/2+adj_bec,0])
		cut_opening_v2(bar_width,lmbh_adjust+max(lcbh_adjust,0)+ff,"r","c","T",90,90,90,90,bcr,undef,depth,reg);
	}
}

// Generates grid cell openings clipped to the adjusted grid boundary, trimming
// any cells that extend outside the configured grid area. Cells now produce their
// cuts at the screen-area z via cut_opening_v2(type="screen"); the clipping cube
// is made deliberately tall (kt+100) so the clip is z-invariant, and the
// grid-hole tool routes through cut_opening_v2(type="screen") to match the cell
// frame.
// @param depth  Cutting depth in mm; pass 0 for laser-cut (2D) output
module bounded_cells(depth, reg="screen"){
	adj_grid_width = grid_width-col_first_trim-col_last_trim;
	adj_grid_height = grid_height-row_first_trim-row_last_trim;

	difference(){
		cells(depth, reg);
		difference(){
			translate([grid_x0-20,grid_y0-20,-kt/2-50])
			cube([grid_width+40,grid_height+40,kt+100]);

			translate([grid_x0+col_first_trim+adj_grid_width/2, grid_y0+row_first_trim+adj_grid_height/2,0])
			cut_opening_v2(adj_grid_width, adj_grid_height, "r", "c", "t", 90,90,90,90, ocr, undef, depth+4*ff, reg);
		}
	}
}

// Iterates over every cell in the grid and cuts the appropriate opening, handling
// merged cells (horizontal and vertical), covered cells, and both rectangular and
// circular cell shapes.
// @param depth  Cutting depth in mm; pass 0 for laser-cut (2D) output
// @param reg    Cut region ("screen" for the keyguard, "keyguard" to cut through the frame)
module cells(depth, reg="screen"){
	d = (depth > 0) ? depth+2*ff : 0;
	grid_part_w = grid_width/number_of_columns;
	grid_part_h = grid_height/number_of_rows;

	cwid = (cell_shape=="rectangular") ? cw : cell_diameter;
	chei = (cell_shape=="rectangular") ? ch : cell_diameter;

	for (i = [0:row_count-1]){
		for (j = [0:column_count-1]){
			current_cell = j+1+i*column_count;
			cell_x = grid_x0 + j*grid_part_w + grid_part_w/2;
			cell_y = grid_y0 + i*grid_part_h + grid_part_h/2;

			c__x = (j==0 && column_count>1) ? cell_x + col_first_trim/2 :
				  (j==column_count-1 && column_count > 1) ? cell_x - col_last_trim/2 :
				  (column_count==1) ? cell_x + col_first_trim/2 - col_last_trim/2 :
				   cell_x;
			c__y = (i==0 && row_count>1) ? cell_y + row_first_trim/2 :
				  (i==row_count-1 && row_count>1) ? cell_y - row_last_trim/2 :
				  (row_count==1) ? cell_y + row_first_trim/2 - row_last_trim/2 :
				   cell_y;
			c__w = (j==0 && column_count>1) ? cwid - col_first_trim :
				  (j==column_count-1 && column_count > 1) ? cwid - col_last_trim :
				  (column_count==1) ? cwid - col_first_trim - col_last_trim :
				  cwid;
			c__h = (i==0 && i!=row_count-1) ? chei - row_first_trim :
				  (i!=0 && i==row_count-1) ? chei - row_last_trim :
				  (i==0 && i==row_count-1) ? chei - row_first_trim - row_last_trim :
				  chei;
			mrr = (cell_shape=="rectangular") ? ocr : cell_diameter/2;

			// ignore if this cell is covered
			if (!search(current_cell,c_t_c)){
				// if cell is merged horizontally and rectangular
				if ((search(current_cell,m_cell_h))&&(j!=column_count-1)){
					translate([c__x+grid_part_w/2,c__y,0])
					cut_opening_v2(grid_part_w, c__h, "r","c","t", cts,cbs,rs_inc_acrylic,rs_inc_acrylic, 0, undef, d, reg);
				}
				// if cell is merged vertically and rectangular
				if((search(current_cell,m_c_v))&&(i!=row_count-1)){
					translate([c__x, c__y+grid_part_h/2, 0])
					cut_opening_v2(c__w, grid_part_h, "r","c","t", cts,cbs,rs_inc_acrylic,rs_inc_acrylic, 0, undef, d, reg);
				}

				//clean up center pyramid if a cell is in both horizontal and vertical merge and next cell is also in the vertical merge and the cell above is in the horizontal merge
				if((search(current_cell,m_cell_h))&&(search(current_cell,m_c_v))&&(search(current_cell+1,m_c_v))&&(search(current_cell+number_of_columns,m_cell_h))){
					translate([c__x+grid_part_w/2, c__y+grid_part_h/2, 0])
					cut_opening_v2(grid_part_w, grid_part_h, "r","c","t", cts,cbs,rs_inc_acrylic,rs_inc_acrylic, 0, undef, d, reg);
				}

				//basic, no-merge cell cut these two statements will have no impact if cell has been merged, cell can be any shape
				translate([c__x,c__y,0])
				if (cell_shape=="rectangular"){
					cut_opening_v2(c__w+ff,c__h+ff, "r","c","t", cts,cbs,rs_inc_acrylic,rs_inc_acrylic, ocr, undef, d, reg);
				}
				else{
					cut_opening_v2(cell_diameter,cell_diameter, "c","c","t", cts,cbs,rs_inc_acrylic,rs_inc_acrylic, 0, undef, d, reg);
				}

				// Outer-arc cuts at the inner concave corners produced by L-shaped merges.
				// Routes through cut_opening_v2 so the chamfer matches cell_edge_chamfer
				// automatically. cut_opening's oa1-4 branches apply their own (+/-r, +/-r)
				// internal offset, so the (x,y) here is the cell's geometric corner
				// (not corner + mrr as the previous direct create_cutting_tool calls used).
				//
				// When a ridge is being added to this merge group, the rounded inner
				// corner gets ENLARGED to `mrr + thickness_of_ridge` so the merged
				// ridge's outer face (an aridge with outer radius mrr + thickness)
				// lands exactly on the rounded opening boundary. Plain merges (no
				// ridge) keep the original `mrr` radius.
				_group_ct = cell_merge_group(current_cell);
				_ridge_on_group = _any_in_ridge_set(_group_ct);
				eff_mrr = _ridge_on_group ? mrr + thickness_of_ridge : mrr;
				// Tooth-tip rounding radius: with a ridge we match the L-bay
				// (eff_mrr = mrr + t); without a ridge we use ccr so the
				// convex tooth-tip corner rounds at the standard cell corner
				// radius.
				tt_r = _ridge_on_group ? mrr + thickness_of_ridge : ccr;
				if (eff_mrr > 0){
					// Config 1: same cell starts H-right and V-up — corner at top-right -> oa3
					if((search(current_cell,m_cell_h))&&(j!=column_count-1)&&
						(search(current_cell,m_c_v))&&(i!=row_count-1)&&
						!((search(current_cell+1,m_c_v))&&(search(current_cell+number_of_columns,m_cell_h)))){
						translate([c__x+c__w/2, c__y+c__h/2, 0])
						cut_opening_v2(0,0, "oa3", undef,undef, cts,0,0,0, eff_mrr, undef, d, reg);
					}
					// Config 2: current starts H-right, cell below starts V-up — corner at bottom-right -> oa4
					if((search(current_cell,m_cell_h))&&(j!=column_count-1)&&
						(i!=0)&&(search(current_cell-number_of_columns,m_c_v))&&
						!((search(current_cell-number_of_columns,m_cell_h))&&(search(current_cell+1-number_of_columns,m_c_v)))){
						translate([c__x+c__w/2, c__y-c__h/2, 0])
						cut_opening_v2(0,0, "oa4", undef,undef, cts,0,0,0, eff_mrr, undef, d, reg);
					}
					// Config 3: left neighbour starts H-right to current; current starts V-up — corner at top-left -> oa2
					if((search(current_cell,m_c_v))&&(i!=row_count-1)&&
						(j!=0)&&(search(current_cell-1,m_cell_h))&&
						!((search(current_cell-1,m_c_v))&&(search(current_cell-1+number_of_columns,m_cell_h)))){
						translate([c__x-c__w/2, c__y+c__h/2, 0])
						cut_opening_v2(0,0, "oa2", undef,undef, cts,0,0,0, eff_mrr, undef, d, reg);
					}
					// Config 4: left neighbour starts H-right; cell below starts V-up — corner at bottom-left -> oa1
					if((j!=0)&&(search(current_cell-1,m_cell_h))&&
						(i!=0)&&(search(current_cell-number_of_columns,m_c_v))&&
						!((search(current_cell-1-number_of_columns,m_cell_h))&&(search(current_cell-1-number_of_columns,m_c_v)))){
						translate([c__x-c__w/2, c__y-c__h/2, 0])
						cut_opening_v2(0,0, "oa1", undef,undef, cts,0,0,0, eff_mrr, undef, d, reg);
					}
				}

				// Tooth-tip rounding: at a junction where all 4 surrounding
				// cells are in the same merge group and exactly one wall is
				// present (the tooth wall), round the convex corner where
				// the tooth tip meets THIS cell. The two cells flanking the
				// tooth wall each emit one oa cut here; the corresponding
				// aridge is placed by merged_group_ridge below.
				if (tt_r > 0){
					ncols = number_of_columns;
					// === TR corner (junction at j+1, i+1) ===
					if (j != column_count-1 && i != row_count-1){
						pbr = current_cell + 1;
						ptl = current_cell + ncols;
						ptr = ptl + 1;
						if ((search(pbr,_group_ct)!=[]) && (search(ptl,_group_ct)!=[]) && (search(ptr,_group_ct)!=[])){
							n_abs = (search(ptl, m_cell_h) != []);
							s_abs = (search(current_cell, m_cell_h) != []);
							w_abs = (search(current_cell, m_c_v) != []);
							e_abs = (search(pbr, m_c_v) != []);
							// S-tooth: bite SE -> oa4. Tip capped by the N bridge
							// above (cells ptl/ptr); place at ptl's opening bottom.
							if (!s_abs && n_abs && e_abs && w_abs){
								translate([c__x+c__w/2, _cell_oy(ptl)-_cell_oh(ptl)/2, 0])
								cut_opening_v2(0,0, "oa4", undef,undef, cts,0,0,0, tt_r, undef, d, reg);
							}
							// W-tooth: bite NW -> oa2. Tip capped by the E bridge
							// to the right (cells pbr/ptr); place at pbr's left edge.
							if (!w_abs && n_abs && s_abs && e_abs){
								translate([_cell_ox(pbr)-_cell_ow(pbr)/2, c__y+c__h/2, 0])
								cut_opening_v2(0,0, "oa2", undef,undef, cts,0,0,0, tt_r, undef, d, reg);
							}
						}
					}
					// === TL corner (junction at j, i+1) ===
					if (j != 0 && i != row_count-1){
						pbl = current_cell - 1;
						ptl = current_cell - 1 + ncols;
						ptr = current_cell + ncols;
						if ((search(pbl,_group_ct)!=[]) && (search(ptl,_group_ct)!=[]) && (search(ptr,_group_ct)!=[])){
							n_abs = (search(ptl, m_cell_h) != []);
							s_abs = (search(pbl, m_cell_h) != []);
							w_abs = (search(pbl, m_c_v) != []);
							e_abs = (search(current_cell, m_c_v) != []);
							// S-tooth: bite SW -> oa1. Tip capped by the N bridge
							// above (cells ptl/ptr); place at ptl's opening bottom.
							if (!s_abs && n_abs && e_abs && w_abs){
								translate([c__x-c__w/2, _cell_oy(ptl)-_cell_oh(ptl)/2, 0])
								cut_opening_v2(0,0, "oa1", undef,undef, cts,0,0,0, tt_r, undef, d, reg);
							}
							// E-tooth: bite NE -> oa3. Tip capped by the W bridge
							// to the left (cells pbl/ptl); place at pbl's right edge.
							if (!e_abs && n_abs && s_abs && w_abs){
								translate([_cell_ox(pbl)+_cell_ow(pbl)/2, c__y+c__h/2, 0])
								cut_opening_v2(0,0, "oa3", undef,undef, cts,0,0,0, tt_r, undef, d, reg);
							}
						}
					}
					// === BR corner (junction at j+1, i) ===
					if (j != column_count-1 && i != 0){
						pbl = current_cell - ncols;
						pbr = current_cell - ncols + 1;
						ptr = current_cell + 1;
						if ((search(pbl,_group_ct)!=[]) && (search(pbr,_group_ct)!=[]) && (search(ptr,_group_ct)!=[])){
							n_abs = (search(current_cell, m_cell_h) != []);
							s_abs = (search(pbl, m_cell_h) != []);
							w_abs = (search(pbl, m_c_v) != []);
							e_abs = (search(pbr, m_c_v) != []);
							// N-tooth: bite NE -> oa3. Tip capped by the S bridge
							// below (cells pbl/pbr); place at pbl's opening top.
							if (!n_abs && s_abs && e_abs && w_abs){
								translate([c__x+c__w/2, _cell_oy(pbl)+_cell_oh(pbl)/2, 0])
								cut_opening_v2(0,0, "oa3", undef,undef, cts,0,0,0, tt_r, undef, d, reg);
							}
							// W-tooth: bite SW -> oa1. Tip capped by the E bridge
							// to the right (cells pbr/ptr); place at pbr's left edge.
							if (!w_abs && n_abs && s_abs && e_abs){
								translate([_cell_ox(pbr)-_cell_ow(pbr)/2, c__y-c__h/2, 0])
								cut_opening_v2(0,0, "oa1", undef,undef, cts,0,0,0, tt_r, undef, d, reg);
							}
						}
					}
					// === BL corner (junction at j, i) ===
					if (j != 0 && i != 0){
						pbl = current_cell - ncols - 1;
						pbr = current_cell - ncols;
						ptl = current_cell - 1;
						if ((search(pbl,_group_ct)!=[]) && (search(pbr,_group_ct)!=[]) && (search(ptl,_group_ct)!=[])){
							n_abs = (search(ptl, m_cell_h) != []);
							s_abs = (search(pbl, m_cell_h) != []);
							w_abs = (search(pbl, m_c_v) != []);
							e_abs = (search(pbr, m_c_v) != []);
							// N-tooth: bite NW -> oa2. Tip capped by the S bridge
							// below (cells pbl/pbr); place at pbl's opening top.
							if (!n_abs && s_abs && e_abs && w_abs){
								translate([c__x-c__w/2, _cell_oy(pbl)+_cell_oh(pbl)/2, 0])
								cut_opening_v2(0,0, "oa2", undef,undef, cts,0,0,0, tt_r, undef, d, reg);
							}
							// E-tooth: bite SE -> oa4. Tip capped by the W bridge
							// to the left (cells pbl/ptl); place at pbl's right edge.
							if (!e_abs && n_abs && s_abs && w_abs){
								translate([_cell_ox(pbl)+_cell_ow(pbl)/2, c__y-c__h/2, 0])
								cut_opening_v2(0,0, "oa4", undef,undef, cts,0,0,0, tt_r, undef, d, reg);
							}
						}
					}
				}
			}
		}
	}
}

// Returns the list of cells reachable from `seed` via horizontal/vertical merge links
// (BFS). A non-merged cell returns [seed].
function cell_merge_group(seed) = _cmg_bfs([seed], [seed]);

function _cmg_bfs(frontier, visited) =
	let (raw = [for (c = frontier) for (n = _cmg_neighbors(c)) if (search(n, visited)==[]) n])
	let (next = _cmg_dedup(raw, 0, []))
	(len(next) == 0) ? visited
	: _cmg_bfs(next, concat(visited, next));

function _cmg_neighbors(c) =
	let (j = (c-1) % column_count, i = floor((c-1)/column_count))
	[
		if (j != column_count-1 && search(c, m_cell_h)) c+1,
		if (j != 0 && search(c-1, m_cell_h)) c-1,
		if (i != row_count-1 && search(c, m_c_v)) c+column_count,
		if (i != 0 && search(c-column_count, m_c_v)) c-column_count,
	];

function _cmg_dedup(list, i, acc) =
	(i >= len(list)) ? acc
	: (search(list[i], acc)==[]) ? _cmg_dedup(list, i+1, concat(acc, [list[i]]))
	: _cmg_dedup(list, i+1, acc);

function _cmg_min(list, i=0, m=undef) =
	(i >= len(list)) ? m
	: _cmg_min(list, i+1, (m==undef || list[i]<m) ? list[i] : m);

// True if any cell in `group` is listed in a_r_a (the cells the user has
// asked for a ridge around). cells() uses this to decide whether the
// oa1-4 corner cut radius should be enlarged for a ridge.
function _any_in_ridge_set(group) =
	len([for (c = group) if (search(c, a_r_a)) c]) > 0;

// Adds tactile ridges around the specified grid cells, using either a rounded-rectangle
// wall or a circular wall depending on the cell shape. Merged cells (horizontal,
// vertical, or L-shaped combinations) are recognised and wrapped by a single
// perimeter ridge so the ridge never cuts across the interior of the merge.
module cell_ridges(){
	grid_part_w = grid_width/number_of_columns;
	grid_part_h = grid_height/number_of_rows;

	cwid = (cell_shape=="rectangular") ? cw : cell_diameter;
	chei = (cell_shape=="rectangular") ? ch : cell_diameter;

	// place_addition_v2 internally translates by -sata and adds sata to hgt2; the wall
	// occupies z=[-kt/2, -kt/2+height_of_ridge+sat] when the caller passes
	// translate [...,-kt/2+sata] and top_slope_mm = height_of_ridge + sat - sata.
	ridge_hgt = height_of_ridge + sat - sata;

	for (i = [0:row_count-1]){
		for (j = [0:column_count-1]){
			current_cell = j+1+i*column_count;
			cell_x = grid_x0 + j*grid_part_w + grid_part_w/2;
			cell_y = grid_y0 + i*grid_part_h + grid_part_h/2;

			c__x = (j==0 && column_count>1) ? cell_x + col_first_trim/2 :
				  (j==column_count-1 && column_count > 1) ? cell_x - col_last_trim/2 :
				  (column_count==1) ? cell_x + col_first_trim/2 - col_last_trim/2 :
				   cell_x;
			c__y = (i==0 && row_count>1) ? cell_y + row_first_trim/2 :
				  (i==row_count-1 && row_count>1) ? cell_y - row_last_trim/2 :
				  (row_count==1) ? cell_y + row_first_trim/2 - row_last_trim/2 :
				   cell_y;
			c__w = (j==0 && column_count>1) ? cwid - col_first_trim :
				  (j==column_count-1 && column_count > 1) ? cwid - col_last_trim :
				  (column_count==1) ? cwid - col_first_trim - col_last_trim :
				  cwid;
			c__h = (i==0 && i!=row_count-1) ? chei - row_first_trim :
				  (i!=0 && i==row_count-1) ? chei - row_last_trim :
				  (i==0 && i==row_count-1) ? chei - row_first_trim - row_last_trim :
				  chei;

			if (search(current_cell,a_r_a)){
				if (cell_shape=="rectangular"){
					group = cell_merge_group(current_cell);
					// Emit the ridge exactly once per group, anchored at the lowest
					// USER-SELECTED cell in the group. Anchoring at the lowest cell
					// in the group regardless of selection would miss the ridge when
					// the user picks (e.g.) the centre cell of a cross merge whose
					// numeric minimum is an arm tip the user didn't select.
					selected_in_group = [for (gc = group) if (search(gc, a_r_a)) gc];
					if (current_cell == _cmg_min(selected_in_group)){
						if (len(group) == 1){
							// Single-cell ridge: rounded-rectangle wall via V2 rridge.
							// Pass the cell opening dims as INNER — the wall grows
							// outward, leaving the opening at its full size.
							translate([c__x - c__w/2, c__y - c__h/2, -kt/2 + sata])
							place_addition_v2(c__w, c__h, "rridge", height_of_ridge, ridge_hgt, thickness_of_ridge, thickness_of_ridge, 0, 0, ocr, undef);
						}
						else{
							// Multi-cell merge: assemble the ridge from the existing
							// `ridge` and `aridge` primitives that single-cell ridges
							// already use, so the chamfered cross-section and corner
							// arcs are inherited rather than re-implemented.
							merged_group_ridge(group, grid_part_w, grid_part_h, cwid, chei);
						}
					}
				}
				else{
					// Circular cells: merging is not supported for circular cells, so
					// always use the per-cell circular wall, with the opening diameter
					// as the inner diameter.
					translate([c__x, c__y, -kt/2 + sata])
					place_addition_v2(0, cell_diameter, "cridge", height_of_ridge, ridge_hgt, thickness_of_ridge, thickness_of_ridge, 0, 0, 0, undef);
				}
			}
		}
	}
}

// Assembles the perimeter ridge around a multi-cell merge group from the
// existing `ridge` and `aridge` primitives — the same primitives a single-cell
// ridge is built from via rounded_rectangle_wall. Each exposed cell side
// becomes a `ridge` of length cwl-2*ccr (or chl-2*ccr); each exposed cell
// corner becomes an `aridge` of radius ccr; each merge bridge contributes
// two `ridge`s for its exposed transverse sides. Concave inner corners (at
// L/T merge bays) get an aridge in the opposite quadrant — the anchor point
// may need tuning once visually inspected.
//
// Tooth-tip detection at a cell-corner. Returns the wall direction
// ("N"/"S"/"E"/"W") of the lone tooth wall at this junction, or "" if not
// a tooth tip. A tooth tip exists when all 4 surrounding cells are in
// group and exactly one wall is present. (qx, qy) ∈ {-1,+1} picks the
// corner of cell c: (+1,+1)=TR, (-1,+1)=TL, (+1,-1)=BR, (-1,-1)=BL.
function _tt_dir(c, qx, qy, group) =
	let (j = (c-1) % column_count, i = floor((c-1)/column_count),
		 ncols = column_count,
		 oob = (qx>0 && j==ncols-1) || (qx<0 && j==0)
			|| (qy>0 && i==row_count-1) || (qy<0 && i==0),
		 // 4 cells around the junction:
		 //   bl = SW, br = SE, tl = NW, tr = NE
		 bl = (qx<0 && qy<0) ? c-1-ncols : (qx>0 && qy<0) ? c-ncols : (qx<0 && qy>0) ? c-1 : c,
		 br = bl + 1,
		 tl = bl + ncols,
		 tr = bl + ncols + 1,
		 all_in = !oob
			&& (bl==c || search(bl, group)!=[])
			&& (br==c || search(br, group)!=[])
			&& (tl==c || search(tl, group)!=[])
			&& (tr==c || search(tr, group)!=[]),
		 // Wall present iff cells flanking it are NOT bridged.
		 n_abs = search(tl, m_cell_h)!=[],
		 s_abs = search(bl, m_cell_h)!=[],
		 w_abs = search(bl, m_c_v)!=[],
		 e_abs = search(br, m_c_v)!=[],
		 n_only = !all_in ? false : (!n_abs && s_abs && e_abs && w_abs),
		 s_only = !all_in ? false : (!s_abs && n_abs && e_abs && w_abs),
		 e_only = !all_in ? false : (!e_abs && n_abs && s_abs && w_abs),
		 w_only = !all_in ? false : (!w_abs && n_abs && s_abs && e_abs))
	n_only ? "N" : s_only ? "S" : e_only ? "E" : w_only ? "W" : "";

// Opening-rectangle geometry for any cell index, with the SAME first/last
// row/column trims the per-cell ridge and cut loops apply. Used to locate a
// tooth tip at its CAPPING cell (the cell across the rail whose perpendicular
// bridge caps the tooth), not at the flanking cell whose corner owns it — the
// two differ by the rail width, which is exactly the offset that left the
// tooth-tip aridges/fillets stranded mid-tooth.
function _cell_ox(cc) = let(j=(cc-1)%column_count, cellx=grid_x0 + j*(grid_width/number_of_columns) + (grid_width/number_of_columns)/2)
	(j==0 && column_count>1) ? cellx + col_first_trim/2 :
	(j==column_count-1 && column_count>1) ? cellx - col_last_trim/2 :
	(column_count==1) ? cellx + col_first_trim/2 - col_last_trim/2 : cellx;
function _cell_oy(cc) = let(i=floor((cc-1)/column_count), celly=grid_y0 + i*(grid_height/number_of_rows) + (grid_height/number_of_rows)/2)
	(i==0 && row_count>1) ? celly + row_first_trim/2 :
	(i==row_count-1 && row_count>1) ? celly - row_last_trim/2 :
	(row_count==1) ? celly + row_first_trim/2 - row_last_trim/2 : celly;
function _cell_ow(cc) = let(j=(cc-1)%column_count)
	(j==0 && column_count>1) ? cw - col_first_trim :
	(j==column_count-1 && column_count>1) ? cw - col_last_trim :
	(column_count==1) ? cw - col_first_trim - col_last_trim : cw;
function _cell_oh(cc) = let(i=floor((cc-1)/column_count))
	(i==0 && i!=row_count-1) ? ch - row_first_trim :
	(i!=0 && i==row_count-1) ? ch - row_last_trim :
	(i==0 && i==row_count-1) ? ch - row_first_trim - row_last_trim : ch;

module merged_group_ridge(group, gpw, gph, cwid, chei){
	t = thickness_of_ridge;
	cr = ccr;
	// Per-cell pieces.
	for (c = group){
		j = (c-1) % column_count;
		i = floor((c-1)/column_count);
		cell_x = grid_x0 + j*gpw + gpw/2;
		cell_y = grid_y0 + i*gph + gph/2;
		cx = (j==0 && column_count>1) ? cell_x + col_first_trim/2 :
		     (j==column_count-1 && column_count>1) ? cell_x - col_last_trim/2 :
		     (column_count==1) ? cell_x + col_first_trim/2 - col_last_trim/2 :
		     cell_x;
		cy = (i==0 && row_count>1) ? cell_y + row_first_trim/2 :
		     (i==row_count-1 && row_count>1) ? cell_y - row_last_trim/2 :
		     (row_count==1) ? cell_y + row_first_trim/2 - row_last_trim/2 :
		     cell_y;
		cwl = (j==0 && column_count>1) ? cwid - col_first_trim :
		      (j==column_count-1 && column_count>1) ? cwid - col_last_trim :
		      (column_count==1) ? cwid - col_first_trim - col_last_trim :
		      cwid;
		chl = (i==0 && i!=row_count-1) ? chei - row_first_trim :
		      (i!=0 && i==row_count-1) ? chei - row_last_trim :
		      (i==0 && i==row_count-1) ? chei - row_first_trim - row_last_trim :
		      chei;

		// Bridged-side flags (true if cell c has a group-mate on that side).
		right_brg = (j != column_count-1) && search(c, m_cell_h) && search(c+1, group);
		left_brg  = (j != 0) && search(c-1, m_cell_h) && search(c-1, group);
		top_brg   = (i != row_count-1) && search(c, m_c_v) && search(c+column_count, group);
		bot_brg   = (i != 0) && search(c-column_count, m_c_v) && search(c-column_count, group);

		// Diagonal cells: used to distinguish a concave L-bay corner (diag not
		// in group) from an interior 2x2 merge corner (diag in group).
		tr_diag_in = (j != column_count-1) && (i != row_count-1) && search(c+1+column_count, group);
		tl_diag_in = (j != 0) && (i != row_count-1) && search(c-1+column_count, group);
		br_diag_in = (j != column_count-1) && (i != 0) && search(c+1-column_count, group);
		bl_diag_in = (j != 0) && (i != 0) && search(c-1-column_count, group);

		// Tooth-tip ownership per cell corner. A tooth-tip junction is owned
		// jointly by the TWO cells flanking the tooth wall; each tooth-tip
		// direction (N/S/E/W) is owned at one corner of each flanking cell.
		// _tt_dir reports the topology; the filter below keeps only the
		// directions this cell owns at this corner. "" means not an owner.
		_tt_tr_raw = _tt_dir(c, +1, +1, group);
		_tt_tl_raw = _tt_dir(c, -1, +1, group);
		_tt_br_raw = _tt_dir(c, +1, -1, group);
		_tt_bl_raw = _tt_dir(c, -1, -1, group);
		tt_tr = (_tt_tr_raw=="S" || _tt_tr_raw=="W") ? _tt_tr_raw : "";
		tt_tl = (_tt_tl_raw=="S" || _tt_tl_raw=="E") ? _tt_tl_raw : "";
		tt_br = (_tt_br_raw=="N" || _tt_br_raw=="W") ? _tt_br_raw : "";
		tt_bl = (_tt_bl_raw=="N" || _tt_bl_raw=="E") ? _tt_bl_raw : "";
		shorten_tt = ccr + t;

		// Side ridges. Each end is positioned according to what's at the
		// adjacent corner:
		//   • CONVEX (both adjacent sides exposed → corner has an aridge):
		//     end AT the aridge tangent = cell_edge ∓ ccr. The aridge takes
		//     over from there; extending past would push the ridge into the
		//     aridge area where the curved outer face is INSIDE the bridge's
		//     straight outer line, producing a visible drop.
		//   • COLLINEAR (one adjacent side bridged, diagonal NOT in group →
		//     perpendicular bridge meets here collinearly): extend by `_ov`
		//     past the cell edge so the end-cap notch sits inside the
		//     perpendicular bridge.
		//   • TOOTH-TIP (one adjacent side bridged, diagonal IN group → this
		//     end sits at the tip of an interior "tooth" wall sticking into
		//     the merged opening, e.g. the central wall of a U/horseshoe
		//     merge): terminate flush at the cell edge (offset 0) so the
		//     ridge meets the perpendicular tooth-top transverse with a
		//     clean square corner instead of extending past the tooth top
		//     into the merged opening.
		// Cell side ridges are only emitted when THIS side is exposed, so the
		// adjacent corner can never be concave (concave requires THIS side
		// also bridged).
		_ov = 0.5;
		// At each (ridge, end) the tooth direction that lets the ridge fire
		// (one of the two adjacent sides bridged → tooth direction COLLINEAR
		// with this ridge) is the one that retracts the end by shorten_tt
		// so the ridge meets the tooth-tip aridge tangent. The PERPENDICULAR
		// tooth direction at the same end makes the OPPOSITE ridge fire (and
		// is handled by that block's offset).
		// Tooth-tip shortening is NOT applied here. A flanking cell's side
		// ridge edge is mid-tooth (the tip sits at the CAPPING bridge, which
		// can be a full cell-plus-rail away); shortening here would punch a
		// gap into an otherwise continuous tooth side. The segment that
		// actually REACHES the tip (a bridge transverse) shortens instead —
		// see the per-bridge loop. So these ends stay flush (0) at a diag-in
		// corner, exactly as the pre-tooth (v80) code did.
		if (!top_brg){
			tl_off = left_brg  ? (tl_diag_in ? 0 : -_ov) : ccr;
			tr_off = right_brg ? (tr_diag_in ? 0 : -_ov) : ccr;
			s = cx - cwl/2 + tl_off;
			e = cx + cwl/2 - tr_off;
			if (e > s) translate([s, cy + chl/2 + t/2, -kt/2 + sata]) _mridge(e - s, t, height_of_ridge, 0);
		}
		if (!bot_brg){
			bl_off = left_brg  ? (bl_diag_in ? 0 : -_ov) : ccr;
			br_off = right_brg ? (br_diag_in ? 0 : -_ov) : ccr;
			s = cx - cwl/2 + bl_off;
			e = cx + cwl/2 - br_off;
			if (e > s) translate([s, cy - chl/2 - t/2, -kt/2 + sata]) _mridge(e - s, t, height_of_ridge, 0);
		}
		if (!right_brg){
			br_off = bot_brg ? (br_diag_in ? 0 : -_ov) : ccr;
			tr_off = top_brg ? (tr_diag_in ? 0 : -_ov) : ccr;
			s = cy - chl/2 + br_off;
			e = cy + chl/2 - tr_off;
			if (e > s) translate([cx + cwl/2 + t/2, s, -kt/2 + sata]) _mridge(e - s, t, height_of_ridge, 90);
		}
		if (!left_brg){
			bl_off = bot_brg ? (bl_diag_in ? 0 : -_ov) : ccr;
			tl_off = top_brg ? (tl_diag_in ? 0 : -_ov) : ccr;
			s = cy - chl/2 + bl_off;
			e = cy + chl/2 - tl_off;
			if (e > s) translate([cx - cwl/2 - t/2, s, -kt/2 + sata]) _mridge(e - s, t, height_of_ridge, 90);
		}

		// Corner aridges. Convex outer corners take the OPPOSITE-quadrant
		// aridge (TR cell corner -> aridge1, TL -> aridge4, BL -> aridge3,
		// BR -> aridge2) because each aridge1-4 wrapper in V1's
		// place_addition pre-translates the arc into its NAMED quadrant
		// relative to the placement point — so placing aridge1 (BL) at a
		// TR cell corner puts the arc below-and-left of that corner, which
		// is OUTSIDE the cell at that corner. Concave L-bay corners take
		// the natural-quadrant aridge AND shift outward into the bay by
		// `t` on each axis — the bay's rounded inner corner has been
		// enlarged from cr to cr+t by cells() above, so the aridge's
		// arc center sits at distance (cr+t) along each axis from the
		// original cell corner, matching the enlarged opening boundary.
		// TR
		if (!top_brg && !right_brg) translate([cx + cwl/2, cy + chl/2, -kt/2 + sata]) _aridge_quadrant("aridge1", cr, t);
		else if (top_brg && right_brg && !tr_diag_in) translate([cx + cwl/2 + t, cy + chl/2 + t, -kt/2 + sata]) _aridge_quadrant("aridge3", cr, t);
		// TL
		if (!top_brg && !left_brg) translate([cx - cwl/2, cy + chl/2, -kt/2 + sata]) _aridge_quadrant("aridge4", cr, t);
		else if (top_brg && left_brg && !tl_diag_in) translate([cx - cwl/2 - t, cy + chl/2 + t, -kt/2 + sata]) _aridge_quadrant("aridge2", cr, t);
		// BL
		if (!bot_brg && !left_brg) translate([cx - cwl/2, cy - chl/2, -kt/2 + sata]) _aridge_quadrant("aridge3", cr, t);
		else if (bot_brg && left_brg && !bl_diag_in) translate([cx - cwl/2 - t, cy - chl/2 - t, -kt/2 + sata]) _aridge_quadrant("aridge1", cr, t);
		// BR
		if (!bot_brg && !right_brg) translate([cx + cwl/2, cy - chl/2, -kt/2 + sata]) _aridge_quadrant("aridge2", cr, t);
		else if (bot_brg && right_brg && !br_diag_in) translate([cx + cwl/2 + t, cy - chl/2 - t, -kt/2 + sata]) _aridge_quadrant("aridge4", cr, t);

		// Tooth-tip aridges. The OA cut in cells() rounds the tooth solid's
		// tip corner; this aridge sits on that rounded corner. The corner is
		// at the tooth TIP, which is the edge of the CAPPING cell (the cell
		// across the rail whose perpendicular bridge caps the tooth) — NOT
		// this flanking cell's own opening edge. So the ALONG-tooth coordinate
		// comes from _cell_o{x,y}/_cell_o{w,h} of the capping cell; the
		// CROSS-tooth coordinate (the tooth wall) stays this cell's edge. The
		// 2t offset lands the aridge's outer arc on the OA cut boundary (the
		// arc-center must equal the OA cut center; see _aridge_quadrant). The
		// aridge# is the bite quadrant (oa# in cells() and aridge# share the
		// BL/TL/TR/BR=1/2/3/4 scheme).
		ncols = column_count;
		if (tt_tr == "S") translate([cx + cwl/2 + t, _cell_oy(c+ncols)-_cell_oh(c+ncols)/2 - t, -kt/2 + sata]) _aridge_quadrant("aridge4", cr, t);
		if (tt_tr == "W") translate([_cell_ox(c+1)-_cell_ow(c+1)/2 - t, cy + chl/2 + t, -kt/2 + sata]) _aridge_quadrant("aridge2", cr, t);
		if (tt_tl == "S") translate([cx - cwl/2 - t, _cell_oy(c-1+ncols)-_cell_oh(c-1+ncols)/2 - t, -kt/2 + sata]) _aridge_quadrant("aridge1", cr, t);
		if (tt_tl == "E") translate([_cell_ox(c-1)+_cell_ow(c-1)/2 + t, cy + chl/2 + t, -kt/2 + sata]) _aridge_quadrant("aridge3", cr, t);
		if (tt_br == "N") translate([cx + cwl/2 + t, _cell_oy(c-ncols)+_cell_oh(c-ncols)/2 + t, -kt/2 + sata]) _aridge_quadrant("aridge3", cr, t);
		if (tt_br == "W") translate([_cell_ox(c+1-ncols)-_cell_ow(c+1-ncols)/2 - t, cy - chl/2 - t, -kt/2 + sata]) _aridge_quadrant("aridge1", cr, t);
		if (tt_bl == "N") translate([cx - cwl/2 - t, _cell_oy(c-1-ncols)+_cell_oh(c-1-ncols)/2 + t, -kt/2 + sata]) _aridge_quadrant("aridge2", cr, t);
		if (tt_bl == "E") translate([_cell_ox(c-1-ncols)+_cell_ow(c-1-ncols)/2 + t, cy - chl/2 - t, -kt/2 + sata]) _aridge_quadrant("aridge4", cr, t);
	}

	// Per-bridge ridges. Each merge bridge contributes two ridges for its two
	// exposed transverse sides (the side facing the merge direction is internal).
	for (c = group){
		j = (c-1) % column_count;
		i = floor((c-1)/column_count);
		cell_x = grid_x0 + j*gpw + gpw/2;
		cell_y = grid_y0 + i*gph + gph/2;
		cwl = (j==0 && column_count>1) ? cwid - col_first_trim :
		      (j==column_count-1 && column_count>1) ? cwid - col_last_trim :
		      (column_count==1) ? cwid - col_first_trim - col_last_trim :
		      cwid;
		chl = (i==0 && i!=row_count-1) ? chei - row_first_trim :
		      (i!=0 && i==row_count-1) ? chei - row_last_trim :
		      (i==0 && i==row_count-1) ? chei - row_first_trim - row_last_trim :
		      chei;
		// Cell-c bridging booleans (recomputed here because the per-cell loop
		// above is a separate scope).
		c_top_brg = (i != row_count-1) && search(c, m_c_v) && search(c+column_count, group);
		c_bot_brg = (i != 0) && search(c-column_count, m_c_v) && search(c-column_count, group);
		c_left_brg = (j != 0) && search(c-1, m_cell_h) && search(c-1, group);
		c_right_brg = (j != column_count-1) && search(c, m_cell_h) && search(c+1, group);
		c_tr_diag = (j != column_count-1) && (i != row_count-1) && search(c+1+column_count, group);
		c_tl_diag = (j != 0) && (i != row_count-1) && search(c-1+column_count, group);
		c_br_diag = (j != column_count-1) && (i != 0) && search(c+1-column_count, group);
		c_bl_diag = (j != 0) && (i != 0) && search(c-1-column_count, group);
		// Bridge ridges. Each transverse end is classified by what's at the
		// adjacent cell-corner — the side parallel to the bridge is always
		// bridged here (that's the bridge's reason to exist), so the corner
		// is one of:
		//   • CONCAVE  (perpendicular side bridged AND diagonal NOT in group)
		//                → aridge3 fills the corner; bridge end SHORTENS by
		//                  (ccr + t) so it meets the aridge3's tangent.
		//   • SKIP     (perpendicular side EXPOSED)
		//                → cell side ridge meets here collinearly; bridge end
		//                  EXTENDS by `_ov` past the cell edge so its end-cap
		//                  notch hides inside the cell side ridge.
		//   • INTERIOR (perpendicular side bridged AND diagonal IN group)
		//                → this end sits inside the merged opening (e.g. 2×2
		//                  merge). Offset is 0 here; when BOTH ends are
		//                  INTERIOR the entire transverse is suppressed
		//                  below to avoid a free-floating ridge fragment.
		_ov = 0.5;
		shorten = ccr + t;
		// Horizontal bridge from c to c+1.
		if ((j != column_count-1) && search(c, m_cell_h) && search(c+1, group)){
			c1 = c + 1;
			c1_top_brg = (i != row_count-1) && search(c1, m_c_v) && search(c1+column_count, group);
			c1_bot_brg = (i != 0) && search(c1-column_count, m_c_v) && search(c1-column_count, group);
			c1_tl_diag = (i != row_count-1) && search(c + column_count, group); // c1's TL diag = c1-1+ncols = c+ncols
			c1_bl_diag = (i != 0) && search(c-column_count, group); // c1-1-ncols
			// West top end → cell c TR. East top end → cell c+1 TL. (etc.)
			// At each end, if the junction is a tooth tip whose wall is
			// PERPENDICULAR to this transverse (N at top end, S at bottom),
			// terminate at the aridge tangent (shorten). When BOTH ends are
			// truly interior (no tooth) the whole transverse is suppressed
			// below, so the offset doesn't matter then.
			_wt_tt = _tt_dir(c,    +1, +1, group);
			_et_tt = _tt_dir(c+1,  -1, +1, group);
			_wb_tt = _tt_dir(c,    +1, -1, group);
			_eb_tt = _tt_dir(c+1,  -1, -1, group);
			west_top_off = c_top_brg ? (c_tr_diag ? (_wt_tt != "" ? shorten : 0) : shorten) : -_ov;
			east_top_off = c1_top_brg ? (c1_tl_diag ? (_et_tt != "" ? shorten : 0) : shorten) : -_ov;
			west_bot_off = c_bot_brg ? (c_br_diag ? (_wb_tt != "" ? shorten : 0) : shorten) : -_ov;
			east_bot_off = c1_bot_brg ? (c1_bl_diag ? (_eb_tt != "" ? shorten : 0) : shorten) : -_ov;
			// Interior-transverse suppression: when BOTH ends of a transverse
			// are INTERIOR (perpendicular bridge present AND diagonal cell in
			// group) AND the wall on the far side of the transverse is ALSO
			// bridged, the transverse sits entirely inside the merged opening
			// (e.g. the row-0 horizontal bridge's TOP side in a 2×2 merge).
			// Drawing it would deposit a free-floating ridge fragment inside
			// the opening. Skip those.
			//
			// The far-side-wall check distinguishes a true square 2×2 interior
			// (where the row above/below is ALSO horizontally merged, so no
			// tooth) from a U/horseshoe topology (where the row above/below
			// is NOT merged, leaving a "tooth" wall whose top/bottom edge is
			// a real perimeter segment that MUST be ridged).
			top_interior = c_top_brg && c_tr_diag && c1_top_brg && c1_tl_diag
				&& (search(c+column_count, m_cell_h) != []);
			bot_interior = c_bot_brg && c_br_diag && c1_bot_brg && c1_bl_diag
				&& (search(c-column_count, m_cell_h) != []);
			top_start = cell_x + cwl/2 + west_top_off;
			top_end   = cell_x + gpw - cwl/2 - east_top_off;
			bot_start = cell_x + cwl/2 + west_bot_off;
			bot_end   = cell_x + gpw - cwl/2 - east_bot_off;
			if (!top_interior && top_end > top_start)
				translate([top_start, cell_y + chl/2 + t/2, -kt/2 + sata]) _mridge(top_end - top_start, t, height_of_ridge, 0);
			if (!bot_interior && bot_end > bot_start)
				translate([bot_start, cell_y - chl/2 - t/2, -kt/2 + sata]) _mridge(bot_end - bot_start, t, height_of_ridge, 0);
		}
		// Vertical bridge from c to c+column_count — same logic transposed.
		if ((i != row_count-1) && search(c, m_c_v) && search(c+column_count, group)){
			c2 = c + column_count;
			c2_left_brg = (j != 0) && search(c2-1, m_cell_h) && search(c2-1, group);
			c2_right_brg = (j != column_count-1) && search(c2, m_cell_h) && search(c2+1, group);
			c2_bl_diag = (j != 0) && search(c-1, group);                  // c2-1-ncols == c-1
			c2_br_diag = (j != column_count-1) && search(c+1, group);     // c2+1-ncols == c+1
			// Tooth-tip check at each end of the vertical transverses: the end
			// retracts to the tip aridge tangent (shorten) whenever ANY tooth
			// wall is present at that diag-in corner (_tt_dir != ""), whether
			// PERPENDICULAR (this transverse caps a horizontal tooth) or
			// COLLINEAR (it runs along a vertical rail tooth to its tip). A
			// true square 2x2 interior corner (_tt_dir=="") takes offset 0.
			_sl_tt = _tt_dir(c,                  -1, +1, group);
			_nl_tt = _tt_dir(c+column_count,     -1, -1, group);
			_sr_tt = _tt_dir(c,                  +1, +1, group);
			_nr_tt = _tt_dir(c+column_count,     +1, -1, group);
			south_left_off  = c_left_brg  ? (c_tl_diag  ? (_sl_tt != "" ? shorten : 0) : shorten) : -_ov;  // cell c TL
			north_left_off  = c2_left_brg ? (c2_bl_diag ? (_nl_tt != "" ? shorten : 0) : shorten) : -_ov;  // cell c2 BL
			south_right_off = c_right_brg ? (c_tr_diag  ? (_sr_tt != "" ? shorten : 0) : shorten) : -_ov;  // cell c TR
			north_right_off = c2_right_brg? (c2_br_diag ? (_nr_tt != "" ? shorten : 0) : shorten) : -_ov;  // cell c2 BR
			// Same interior-transverse suppression as the horizontal bridge,
			// with the far-side-wall check that distinguishes a true square
			// 2×2 interior from a (rotated) U/horseshoe tooth.
			left_interior  = c_left_brg  && c_tl_diag  && c2_left_brg  && c2_bl_diag
				&& (search(c-1, m_c_v) != []);
			right_interior = c_right_brg && c_tr_diag  && c2_right_brg && c2_br_diag
				&& (search(c+1, m_c_v) != []);
			left_start  = cell_y + chl/2 + south_left_off;
			left_end    = cell_y + gph - chl/2 - north_left_off;
			right_start = cell_y + chl/2 + south_right_off;
			right_end   = cell_y + gph - chl/2 - north_right_off;
			if (!left_interior && left_end > left_start)
				translate([cell_x - cwl/2 - t/2, left_start, -kt/2 + sata]) _mridge(left_end - left_start, t, height_of_ridge, 90);
			if (!right_interior && right_end > right_start)
				translate([cell_x + cwl/2 + t/2, right_start, -kt/2 + sata]) _mridge(right_end - right_start, t, height_of_ridge, 90);
		}
	}
}

// Place one of aridge1/2/3/4 at the current origin with the given corner
// radius and thickness. Mirrors the translate+rotate the V1 place_addition
// rridge dispatch uses, so the four quadrants behave identically here.
module _aridge_quadrant(which, radius, thickness){
	if (which == "aridge1"){
		translate([-radius, -radius, 0]) aridge(radius, thickness, height_of_ridge);
	}
	else if (which == "aridge2"){
		translate([-radius, radius, 0]) rotate([0,0,-90]) aridge(radius, thickness, height_of_ridge);
	}
	else if (which == "aridge3"){
		translate([radius, radius, 0]) rotate([0,0,180]) aridge(radius, thickness, height_of_ridge);
	}
	else if (which == "aridge4"){
		translate([radius, -radius, 0]) rotate([0,0,90]) aridge(radius, thickness, height_of_ridge);
	}
}

// Creates a hollow circular ring wall (annulus) of the specified inner diameter,
// wall thickness, and height, with a chamfered top edge.
// @param ID         Inner diameter of the ring in mm
// @param thickness  Wall thickness in mm
// @param hgt        Wall height in mm
module circular_wall(ID,thickness,hgt){
	rotate_extrude()
	polygon([[ID/2,0],[ID/2+thickness,0],[ID/2+thickness,hgt-.5],[ID/2+thickness-.5,hgt],[ID/2+.5,hgt],[ID/2,hgt-.5]]);
}

// Creates a hollow rounded-rectangle wall of given outer dimensions, corner radius,
// wall thickness, and height, by combining straight and corner wall segments.
// @param width          INNER opening width in mm (wall grows outward by thickness)
// @param hgt            Height of the rectangle (Y dimension) in mm
// @param corner_radius  Corner radius in mm
// @param thickness      Wall thickness in mm
// @param hgt2           Wall height (Z dimension) in mm
module rounded_rectangle_wall(width,hgt,corner_radius,thickness,hgt2){
	rr_wall1(width,hgt,corner_radius,thickness,hgt2);
	mirror([0,1,0])
	rr_wall1(width,hgt,corner_radius,thickness,hgt2);
	
	rr_wall2(width,hgt,corner_radius,thickness,hgt2);
	mirror([1,0,0])
	rr_wall2(width,hgt,corner_radius,thickness,hgt2);

	rr_corner_wall(width,hgt,corner_radius,thickness,hgt2);
	mirror([1,0,0])
	rr_corner_wall(width,hgt,corner_radius,thickness,hgt2);
	mirror([0,1,0])
	rr_corner_wall(width,hgt,corner_radius,thickness,hgt2);
	mirror([1,0,0])
	mirror([0,1,0])
	rr_corner_wall(width,hgt,corner_radius,thickness,hgt2);
}

// Generates the top straight segment of a rounded-rectangle wall (used by rounded_rectangle_wall).
// @param width          INNER opening width in mm (wall grows outward by thickness)
// @param hgt            Height of the rectangle (Y dimension) in mm
// @param corner_radius  Corner radius in mm
// @param thickness      Wall thickness in mm
// @param hgt2           Wall height (Z dimension) in mm
module rr_wall1(width,hgt,corner_radius,thickness,hgt2){
	translate([width/2-corner_radius,-hgt/2,0])
	rotate([0,0,-90])
	rotate([90,0,0])
	linear_extrude(height=width-corner_radius*2)
	polygon([[0,0],[thickness,0],[thickness,hgt2-.5],[thickness-.5,hgt2],[.5,hgt2],[0,hgt2-.5]]);
}

// Generates the left straight segment of a rounded-rectangle wall (used by rounded_rectangle_wall).
// @param width          INNER opening width in mm (wall grows outward by thickness)
// @param hgt            Height of the rectangle (Y dimension) in mm
// @param corner_radius  Corner radius in mm
// @param thickness      Wall thickness in mm
// @param hgt2           Wall height (Z dimension) in mm
module rr_wall2(width,hgt,corner_radius,thickness,hgt2){
	translate([-width/2-thickness,hgt/2-corner_radius,0])
	rotate([90,0,0])
	linear_extrude(height=hgt-corner_radius*2)
	polygon([[0,0],[thickness,0],[thickness,hgt2-.5],[thickness-.5,hgt2],[.5,hgt2],[0,hgt2-.5]]);
}

// Generates one 90-degree arc corner segment of a rounded-rectangle wall
// (used by rounded_rectangle_wall for the top-right quadrant; mirroring covers the rest).
// @param width          INNER opening width in mm (wall grows outward by thickness)
// @param hgt            Height of the rectangle (Y dimension) in mm
// @param corner_radius  Corner radius in mm
// @param thickness      Wall thickness in mm
// @param hgt2           Wall height (Z dimension) in mm
module rr_corner_wall(width,hgt,corner_radius,thickness,hgt2){
	translate([width/2-corner_radius,hgt/2-corner_radius,0])
	rotate_extrude(angle=90)
	translate([corner_radius,0,0])
	polygon([[0,0],[thickness,0],[thickness,hgt2-.5],[thickness-.5,hgt2],[.5,hgt2],[0,hgt2-.5]]);
}

// Primary opening cutter: cuts a tapered hole with per-side slope angles and an optional
// corner radius. For 3D-printed keyguards, adds an edge-chamfer layer on top.
// @param hole_width    Opening width in mm
// @param hole_height   Opening height in mm
// @param top_slope     Slope angle on the top edge in degrees (90 = vertical)
// @param bottom_slope  Slope angle on the bottom edge in degrees
// @param left_slope    Slope angle on the left edge in degrees
// @param right_slope   Slope angle on the right edge in degrees
// @param radius        Corner radius in mm (0 = sharp corners)
// @param depth         Cut depth in mm
// @param edge_chamfer  Chamfer depth in mm — pass cec for screen-region cuts,
//                      kec for case-region cuts (defaults to cec for all existing callers)
module hole_cutter(hole_width,hole_height,top_slope,bottom_slope,left_slope,right_slope,radius,depth,edge_chamfer=cec){
	d = (is_3d_printed) ? depth-edge_chamfer : depth;
	z = (is_3d_printed) ? -edge_chamfer/2 : 0;

	rad1=min(hole_width/2,hole_height/2,radius);

	if(depth>0 && edge_chamfer>0){
		translate([0,0,z])
		union(){
			// Body cutter. For the flat (all-90) cell case the old cut() built the
			// body as a hull() of two ~ff-thin coplanar slabs. Manifold's boolean
			// snaps that near-degenerate slab pair at certain exact (round) cec/sat
			// values and leaves a thin floor ("membrane") in scattered cells —
			// razor-sharp and value-exact (cec=0.5/1.5, sat=3.5, … clean ±0.01).
			// A single linear_extrude prism is the SAME solid (CGAL-identical)
			// without the thin-slab hull, so Manifold renders it clean. Mirrors the
			// 2026-05-16 single-solid fix already applied to the screen-recess
			// cutter in hole_cutter2. Sloped bodies keep cut() (a hull of two
			// DIFFERENT-size rects = the safe, non-degenerate hull case).
			straight = (top_slope==90 && bottom_slope==90 && left_slope==90 && right_slope==90);
			if(d>0){
				if(straight){
					translate([0,0,-d/2-2*ff])
					linear_extrude(d+3*ff)
					rounded_rect(hole_width, hole_height, (rad1==0)?0:rad1-ff);
				}
				else{
					cut(hole_width,hole_height,top_slope,bottom_slope,left_slope,right_slope,rad1,d);
				}
			}

			if (is_3d_printed){  // add edge chamfer to cutting tool
				l_s = (left_slope>=chamfer_angle_stop || left_slope<0) ? 45 : left_slope;
				r_s = (right_slope>=chamfer_angle_stop || right_slope<0) ? 45 : right_slope;
				t_s = (top_slope>=chamfer_angle_stop || top_slope<0) ? 45 : top_slope;
				b_s = (bottom_slope>=chamfer_angle_stop || bottom_slope<0) ? 45 : bottom_slope;

				left = d * tan(90-left_slope);
				right = d * tan(90-right_slope);
				top = d * tan(90-top_slope);
				bottom = d * tan(90-bottom_slope);
				w1 = hole_width+left+right;
				h1 = hole_height+top+bottom;

				m1 = min(hole_width,hole_height);
				m2 = min(w1,h1);

				rad = (radius>m1/2) ? m2/2 :
					((hole_width==hole_height && radius<hole_width/2) || (hole_width!=hole_height) && radius!=m1/2) ? radius : m2/2;

				radius2 = (radius==0) ? 0 : rad;

				translate([(right-left)/2,(top-bottom)/2,d/2+edge_chamfer/2])
				cut(w1,h1,t_s,b_s,l_s,r_s,radius2,edge_chamfer);
			}
		}
	}
	else{
		// Membrane fix (mirrors the edge_chamfer>0 branch above): with a 0 edge
		// chamfer a straight (all-90) solid cut must STILL use a single
		// linear_extrude prism, not cut()'s near-degenerate two-slab hull, or
		// Manifold/CGAL leave a thin floor ("membrane") at the base of the cut
		// (TC53: chamfer-0 rounded-rect and circular cuts). The prism is the
		// SAME solid, CGAL-identical, without the degenerate slab pair. Sloped
		// cuts and 2D (depth<=0) cuts stay on cut().
		straight = (top_slope==90 && bottom_slope==90 && left_slope==90 && right_slope==90);
		if(d>0 && straight){
			translate([0,0,-d/2-2*ff])
			linear_extrude(d+3*ff)
			rounded_rect(hole_width, hole_height, (rad1==0)?0:rad1-ff);
		}
		else{
			cut(hole_width,hole_height,top_slope,bottom_slope,left_slope,right_slope,radius,d);
		}
	}
}

// Simplified opening cutter that delegates directly to cut() without adding a
// cell-edge chamfer layer. Used for openings that must not be chamfered (e.g. flipped cuts).
// @param hole_width    Opening width in mm
// @param hole_height   Opening height in mm
// @param top_slope     Slope angle on the top edge in degrees
// @param bottom_slope  Slope angle on the bottom edge in degrees
// @param left_slope    Slope angle on the left edge in degrees
// @param right_slope   Slope angle on the right edge in degrees
// @param radius        Corner radius in mm
// @param depth         Cut depth in mm
module hole_cutter_3(hole_width,hole_height,top_slope,bottom_slope,left_slope,right_slope,radius,depth){
	rad1=min(hole_width/2,hole_height/2,radius);
	cut(hole_width,hole_height,top_slope,bottom_slope,left_slope,right_slope,rad1,depth);
}

// Alternative opening cutter that places the chamfer layer below the main cut and
// adds a flush top cap; used for special opening types that need a different layer order.
// Applies only to 3D-printed keyguards.
// @param hole_width    Opening width in mm
// @param hole_height   Opening height in mm
// @param top_slope     Slope angle on the top edge in degrees
// @param bottom_slope  Slope angle on the bottom edge in degrees
// @param left_slope    Slope angle on the left edge in degrees
// @param right_slope   Slope angle on the right edge in degrees
// @param radius        Corner radius in mm
// @param depth         Cut depth in mm
module hole_cutter2(hole_width,hole_height,top_slope,bottom_slope,left_slope,right_slope,radius,depth){
	//applies only to 3D-printed keyguards
	l_s = (left_slope>=chamfer_angle_stop || left_slope<0) ? 45 : left_slope;
	r_s = (right_slope>=chamfer_angle_stop || right_slope<0) ? 45 : right_slope;
	t_s = (top_slope>=chamfer_angle_stop || top_slope<0) ? 45 : top_slope;
	b_s = (bottom_slope>=chamfer_angle_stop || bottom_slope<0) ? 45 : bottom_slope;
	
	left = depth * tan(90-left_slope);
	right = depth * tan(90-right_slope);
	top = depth * tan(90-top_slope);
	bottom = depth * tan(90-bottom_slope);
	w1 = hole_width+left+right;
	h1 = hole_height+top+bottom;
	
	m1 = min(hole_width,hole_height);
	m2 = min(w1,h1);
	
	rad = (radius>m1/2) ? m2/2 : 
		((hole_width==hole_height && radius<hole_width/2) || (hole_width!=hole_height) && radius!=m1/2) ? radius : m2/2;
	radius2 = (radius==0) ? 0 : rad;

	d = depth-cec;
	cec1 = (depth>cec) ? cec : depth;

	straight = (top_slope==90 && bottom_slope==90 && left_slope==90 && right_slope==90);

	if (straight){
		// *** 2026-05-16 SINGLE-SOLID screen-recess refactor (chamfer kept) ***
		// The OLD path was 3 stacked cut() solids: (1) a 45deg chamfer cap on
		// the recess edge, (2) a straight body, (3) a 20mm straight trim
		// cutter. Blocks 2 & 3 are STRAIGHT (all-90) cut()s — each a hull() of
		// two ~ff-thin COPLANAR slabs, and their flat faces stacked within
		// ~ff/cec of each other and the keyguard top — the near-coplanar point
		// set that put CGAL convex_hull_3 into undefined behaviour
		// (ghost / membrane / WASM crash, chaotic by geometry).
		//
		// Fix: keep block 1 (the chamfer) — it is a SLOPED cut() (hull of two
		// DIFFERENT-size rects = genuinely non-coplanar = the safe hull case,
		// it never tripped the assertion) so the bevelled recess edge is
		// preserved. Replace ONLY the degenerate straight blocks 2 & 3 with
		// ONE linear_extrude prism: no cut(), no hull, no near-coincident
		// stack. It spans the recess floor (z = -depth-2ff, the same fudged
		// floor the old stack produced, so cell/screen-opening alignment is
		// unchanged) up through the keyguard top and +20mm above (the +20mm
		// subsumes the trim cutter's job of clearing clip-on pedestals out of
		// the screen area). Its only two faces (recess floor; prism top 20mm
		// up in air) are well separated; the chamfer is the lone hull and it
		// is the safe sloped kind.

		// block 1: 45deg chamfered recess edge (sloped cut() — safe)
		if(cec>0 && depth>0){
			translate([(right-left)/2,(top-bottom)/2,-cec1/2])
			cut(w1,h1,t_s,b_s,l_s,r_s,radius2,cec1);
		}

		// blocks 2+3 collapsed: one clean straight prism (recess body +
		// pedestal/protrusion clearance), no cut()/hull/stack
		dd = (depth > 0) ? depth : 0;          // no recess when kt<=sat
		translate([0,0,-dd-2*ff])
		linear_extrude(height = dd + 20 + 2*ff)
		rounded_rect(hole_width, hole_height, radius2);
	}
	else{
		// Sloped recess: hole_cutter2 has NO sloped caller today (its only
		// use is the all-90 screen recess at line ~2064). Kept unchanged for
		// module generality.
		if(cec>0 && depth>0){
			translate([(right-left)/2,(top-bottom)/2,-cec1/2])
			cut(w1,h1,t_s,b_s,l_s,r_s,radius2,cec1);
		}

		if(d>0){
			translate([0,0,-d/2-cec])
			cut(hole_width,hole_height,top_slope,bottom_slope,left_slope,right_slope,radius,d);
		}

		translate([0,0,10-ff])
		cut(w1+cec1*tan(45)*2,h1+cec1*tan(45)*2,90,90,90,90,radius2,20);
	}

}


// 2D opening cutter wrapper — delegates to cut_2d() for laser-cut keyguard profiles.
// @param hole_width   Opening width in mm
// @param hole_height  Opening height in mm
// @param radius       Corner radius in mm (0 = sharp corners)
module hole_cutter_2d(hole_width,hole_height,radius){
	cut_2d(hole_width,hole_height,radius);
}

// Produces a centred 2D rounded-rectangle profile.  When the corner radius is so
// large relative to the bounding box that the inner square would be near-zero
// (≤ 2·ff on a side), substitutes an ellipse to avoid degenerate CGAL geometry.
// @param w  Bounding-box width in mm
// @param h  Bounding-box height in mm
// @param r  Corner radius in mm (0 = sharp corners)
module rounded_rect(w, h, r) {
	sw = w - 2*r;
	sh = h - 2*r;
	if (r <= 0)
		square([w, h], center=true);
	else if (sw <= 2*ff && sh <= 2*ff)
		// Near-circular: substitute an ellipse to avoid a near-degenerate inner square
		scale([w/max(w,h), h/max(w,h)]) circle(r=max(w,h)/2);
	else
		offset(r=r) square([max(sw,ff), max(sh,ff)], center=true);
}

// Core geometry primitive: produces a tapered hull solid (or 2D shape when thick=0)
// centred at the origin, used by all hole_cutter variants.
// The top slab of the hull is centred at ((right-left)/2, (top-bottom)/2), which
// equals the original centre=false + complex-translate formulation.
// @param cut_w         Base width in mm
// @param cut_h         Base height in mm
// @param top_angle     Slope angle on the top face in degrees
// @param bottom_angle  Slope angle on the bottom face in degrees
// @param left_angle    Slope angle on the left face in degrees
// @param right_angle   Slope angle on the right face in degrees
// @param radius        Corner radius in mm
// @param thick         Extrusion thickness in mm (0 produces a 2D shape)
module cut(cut_w, cut_h, top_angle, bottom_angle, left_angle, right_angle, radius, thick){
	th1 = thick + 2*ff;

	radius1 = (radius==0) ? 0 : radius-ff;

	left = th1 * tan(90-left_angle);
	right = th1 * tan(90-right_angle);
	top = th1 * tan(90-top_angle);
	bottom = th1 * tan(90-bottom_angle);
	w1 = cut_w+left+right;
	h1 = cut_h+top+bottom;
	m1 = min(cut_w,cut_h);
	m2 = min(w1,h1);

	rad = (radius>m1/2) ? m2/2 :
		((cut_w==cut_h && radius<cut_w/2) || (cut_w!=cut_h) && radius!=m1/2) ? radius : m2/2;

	radius2 = (radius==0) ? 0 : rad-ff;

	if (thick > 0){
		translate([0,0,-th1/2-ff])
		hull(){
			linear_extrude(ff)
			rounded_rect(cut_w, cut_h, radius1);

			translate([(right-left)/2,(top-bottom)/2,th1])
			linear_extrude(ff)
			rounded_rect(w1, h1, radius2);
		}
	}
	else{
		rounded_rect(cut_w, cut_h, radius1);
	}
}


// Core 2D geometry primitive: produces a centred rounded-rectangle 2D shape used
// by hole_cutter_2d and other laser-cut profiling modules.
// @param cut_w   Width in mm
// @param cut_h   Height in mm
// @param radius  Corner radius in mm (0 = sharp corners)
module cut_2d(cut_w, cut_h, radius){
	radius1 = (radius==0) ? 0 : radius-ff;
	rounded_rect(cut_w, cut_h, radius1);
}


// Generates a standalone cell insert — a small 3D object that fits inside a grid
// cell opening and can carry Braille dots, engraved text, or a plain surface.
module create_cell_insert(){
	chamfer = .5;
	btod = Braille_to_opening_distance+1;
	comma_loc = search(",",Braille_text);
	word_one = (len(comma_loc)==0) ? Braille_text : 
				(Braille_text[0]== ",") ? "" : substr(Braille_text,0,comma_loc[0]);
	word_two = (len(comma_loc)==0) ? "" : substr(Braille_text,comma_loc[0]+1);
	binary_text_one = search(word_one,braille_a);
	binary_text_two = search(word_two,braille_a);

	roo = diameter_of_opening/2+2;

	// A circular cell takes a disc the size of the hole it drops into; a
	// rectangular one takes the cell's width and height.
	iw = (cell_shape=="rectangular") ? cw : cell_diameter;
	ih = (cell_shape=="rectangular") ? ch : cell_diameter;

	// With no Braille and no engraved text there is nothing to make room for,
	// so the opening sits in the middle of the insert.
	no_text = (Braille_text=="" && e_t=="");

	// above below
	bh = bsm * 6.5; //braille height
	v = ih/2;

	BA = (Braille_location=="above opening" && e_t=="");
	BB = (Braille_location=="below opening" && e_t=="");
	BAB = (Braille_location=="above and below opening");
	BAE = (Braille_location=="above opening" && e_t!="");
	BBE = (Braille_location=="below opening" && e_t!="");

	elements_v = (BAB) ? bh*2+btod*2+roo*2 :
				 (BA || BB) ? bh+btod+roo*2 : 0;
	b_v = v-elements_v/2;

	z1 = (BA || BAB) ? v-bh/2-b_v :
		 (BB) ? -v+bh/2+b_v : 
		 (BBE) ? -v+(v-roo)/2 :
		 (BAE) ? v-(v-roo)/2 : 0;
		 
	z2 = (BAB) ? -v+b_v+bh/2 :
		 (BAE) ? -v+(v-roo)/2 :
		 (BBE) ? v-(v-roo)/2 : 0;
		 
	o_z = (no_text || BAB || BAE || BBE) ? 0 : 
		  (BA) ? -v+roo+b_v :
		  (BB) ? v-roo-b_v : 0;

	//left right
	hacw = iw/2;

	BL = (Braille_location=="left of opening" && e_t=="");
	BR = (Braille_location=="right of opening" && e_t=="");
	BLR = (Braille_location=="left and right of opening");
	BLE = (Braille_location=="left of opening" && e_t!="");
	BRE = (Braille_location=="right of opening" && e_t!="");

	braille_letters1 = len(word_one);
	braille_letters2 = len(word_two);
	base_braille_width1 = (braille_letters1 == 1) ? 4 : (braille_letters1-1)*6.1 + 4;
	base_braille_width2 = (braille_letters2 == 1) ? 4 : (braille_letters2-1)*6.1 + 4;
	w1 = bsm * base_braille_width1;
	w2 = bsm * base_braille_width2;

	elements_h = (BL || BR) ? w1+btod+roo*2 : 
				 (BLR) ? w1+w2+btod*2+roo*2 : 0;
				 
	b_h = hacw-elements_h/2;

	x1 = (BL || BLR) ? -hacw+b_h+w1/2 : 
		 (BR) ? hacw-b_h-w1/2 : 
		 (BLE) ? -hacw+(hacw-roo)/2 :
		 (BRE) ? hacw-(hacw-roo)/2 : 0;
				
	x2 = (BLR) ? hacw-b_h-w2/2 :
		 (BLE) ? hacw-(hacw-roo)/2 : 
		 (BRE) ? -hacw+(hacw-roo)/2 : 0;

	o_x = (no_text || BLE || BRE) ? 0 :
		  (BL) ? hacw-b_h-roo :
		  (BLR) ? -hacw+b_h+w1+btod+roo :
		  (BR) ? -hacw+b_h+roo : 0;
	
	s_f=insert_tightness_of_fit;
			
	if (BA || BB || BAB || BAE || BBE){
		difference(){
			rotate([90,0,0])
			chamfered_shape(iw+s_f/2,insert_thickness,ih+s_f/2,chamfer,cell_corner_radius);
			
			if(add_circular_opening=="yes"){
				translate([0,0,o_z])
				rotate([90,0,0])
				cylinder(r1=diameter_of_opening/2,r2=diameter_of_opening/2 + 2,h=insert_thickness+2,center=true);
			}
			
			if (BAE || BBE){
				translate([0,-.1,z2])
				add_engraved_text("center");
			}
		}

		translate([0,0,z1])
		if(word_one !="") add_braille(binary_text_one);
		
		if (BAB){			
			translate([0,0,z2])
			if(word_two !="") add_braille(binary_text_two);
		}
	}
	else {
		difference(){
			rotate([90,0,0])
			chamfered_shape(iw+s_f/2,insert_thickness,ih+s_f/2,chamfer,cell_corner_radius);
			
			if(add_circular_opening=="yes"){
				translate([o_x,0,0])
				rotate([90,0,0])
				cylinder(r1=diameter_of_opening/2,r2=diameter_of_opening/2 + 2,h=insert_thickness+2,center=true);
			}
			
			if (BLE || BRE){
				translate([x2,-.1,0])
				add_engraved_text("center");
			}
		}

		translate([x1,0,0])
		if(word_one !="") add_braille(binary_text_one);
		
		if (BLR){
			translate([x2,0,0])
			if(word_two !="") add_braille(binary_text_two);
		}

	}
	
	// // // if (Bliss_concept!=""){
		// // // Bliss_graphic();
	// // // }
	
}

// Iterates over the screen_openings vector and cuts each opening at the
// correct position relative to the screen coordinate origin. Rows whose ID
// is "#" are cut normally; the optional hl flag (set by render_oa_highlights)
// re-runs the module to emit translucent overlays for those rows.
// @param s_o    Screen openings vector (rows of opening definitions)
// @param depth  Cut depth in mm; pass 0 for 2D laser-cut output
// @param hl     false = cut as normal (default); true = emit overlays only for ID == "#"
// @param on_frame  When true, the openings are cut into the keyguard FRAME (at
//                  keyguard_frame_thickness) rather than the screen recess — used
//                  when a slid framed keyguard lets the frame cover part of the
//                  screen. Forwards type "keyguard_cell" (full-thickness z-placement
//                  and cec chamfer, as the grid's cells and bars are cut through the
//                  frame) instead of "screen"; x/y/unit/starting-corner logic is
//                  unchanged.
module cut_screen_openings(s_o,depth,hl=false,on_frame=false,as_keyguard=false){
	// as_keyguard: cut from the keyguard's top surface, as a case opening is (see screen_openings_cut)
	// on_frame: cut through the keyguard FRAME exactly as the grid's cells and bars are
	// ("keyguard_cell": full-thickness placement, cell edge chamfer) — Ken, 27 Nov 2026.
	cut_region = on_frame ? "keyguard_cell" : as_keyguard ? "keyguard" : "screen";
	for(i = [0 : len(s_o)-1]){
		opening = s_o[i]; //0:ID, 1:x, 2:y, 3:width,  4:height, 5:shape, 6:top slope, 7:bottom slope, 8:left slope, 9:right slope, 10:corner_radius, 11:other
		opening_ID = opening[0];
		opening_x = opening[1];
		opening_y = opening[2];
		opening_width = (opening[3]==undef) ? 0 : opening[3];
		opening_height = opening[4];
		opening_shape = opening[5];
		opening_top_slope = (is_laser_cut || (opening[6]==0 && opening_shape!="svg" && opening_shape!="ridge" && opening_shape!="ttext" && opening_shape!="btext")) ? 90 : opening[6];
		opening_bottom_slope = (is_laser_cut || (opening[7]==0 && opening_shape!="svg" && opening_shape!="ridge" && opening_shape!="ttext" && opening_shape!="btext")) ? 90 : opening[7];
		opening_left_slope = (is_laser_cut || (opening[8]==0 && opening_shape!="svg" && opening_shape!="ridge" && opening_shape!="ttext" && opening_shape!="btext")) ? 90 : opening[8];
		opening_right_slope = (is_laser_cut || (opening[9]==0 && opening_shape!="svg" && opening_shape!="ridge" && opening_shape!="ttext" && opening_shape!="btext")) ? 90 : opening[9];
		opening_corner_radius = opening[10];
		opening_other = opening[11];
		opening_width_mm = (using_px) ? opening_width * mpp : opening_width;
		opening_height_mm = (using_px) ? opening_height * mpp : opening_height;
		opening_x_mm = (using_px) ? opening_x * mpp : opening_x;

		o_s = opening_shape;
		o_c_r = (o_s=="oa1" || o_s=="oa2" || o_s=="oa3" || o_s=="oa4") ? opening_corner_radius : min(opening_corner_radius,min(opening_width,opening_height)/2);
		opening_corner_radius_mm = (using_px) ? o_c_r * mpp : o_c_r;

		has_invalid_dims = (opening_width_mm < 0 || opening_height_mm < 0)
		                && o_s != "ridge" && o_s != "ttext" && o_s != "btext" && o_s != "svg";
		if (has_invalid_dims) {
			echo(str("WARNING: screen_openings entry '", opening_ID,
			         "' has negative dimensions (width=", opening_width_mm,
			         "mm, height=", opening_height_mm, "mm) — skipping."));
		}
		if (!has_invalid_dims) {
		opening_y_mm = (starting_corner_for_screen_measurements == "upper-left")
		             ? ((using_px) ? (shp - opening_y) * mpp : (ahm - opening_y))
		             : ((using_px) ? opening_y * mpp : opening_y);
		if(depth>0){
			oa_geom(opening_ID, hl)
			translate([osx0+opening_x_mm,osy0+opening_y_mm,0])
			cut_opening(opening_width_mm, opening_height_mm, opening_shape, opening_top_slope, opening_bottom_slope, opening_left_slope, opening_right_slope, opening_corner_radius_mm, opening_other,depth,cut_region);
		}
		else{
			oa_geom(opening_ID, hl)
			translate([osx0+opening_x_mm,osy0+opening_y_mm,0])
			cut_opening_2d(opening_width_mm, opening_height_mm, opening_shape, opening_top_slope, opening_corner_radius_mm);
		}
		} // end if (!has_invalid_dims)
	}
}

// =============================================================================
// V2 OPENINGS-FILE SUPPORT
//
// These helpers and modules support openings_and_additions.txt files that use
// the v2 data structure (identified by oa_version = 2 at the top of the file).
// V1 and V2 are independent processing paths. V2 modules process rows
// directly and call geometry modules without routing through V1 modules.
//
// V2 column layout — screen_openings / case_openings / tablet_openings:
//   [ID, shape, height, width, corner, x, y, cut/build, anchor, surface,
//    length, thickness, [edge_slopes], [special_parms]]
//    [0]  [1]    [2]    [3]    [4]    [5] [6]   [7]      [8]     [9]
//    [10]     [11]       [12]             [13]
//
// V2 column layout — case_additions:
//   [ID, shape, height, width, corner, x, y, cut/build, [trim]]
//    [0]  [1]    [2]    [3]    [4]    [5] [6]   [7]      [8]
//
// V1 equivalent column layout (for reference):
//   screen/case/tablet openings:
//     [ID, x, y, width, height, shape, top_slope, bottom_slope,
//      left_slope, right_slope, corner_radius, other]
//   case_additions:
//     [ID, x, y, width, height, shape, thickness,
//      trim_above, trim_below, trim_to_right, trim_to_left, corner_radius]
// =============================================================================

// Returns the raw slope value at index idx from a V2 [edge_slopes] array.
// When the array has fewer than 4 entries the first value is reused for all
// missing positions.  A value of 0 is mapped to 90 for ordinary shapes,
// matching the V1 normalisation rule (0 means "vertical / no slope").
// @param slopes  The [edge_slopes] sub-array from a V2 row
// @param idx     0 = top, 1 = bottom, 2 = left, 3 = right
// @param shape   V2 shape name (suppresses 0→90 for special shapes)
function v2_slope(slopes, idx, shape) =
	let(
		n   = (slopes == undef) ? 0 : len(slopes),
		raw = (n == 0)   ? 0 :
		      (n == 1)   ? slopes[0] :
		      (idx < n)  ? slopes[idx] : slopes[0],
		is_special = (shape == "svg"    || shape == "ridge"   || shape == "hridge"  ||
		              shape == "vridge" || shape == "cridge"  || shape == "rridge"  ||
		              shape == "hdridge"|| shape == "aridge1" || shape == "aridge2" ||
		              shape == "aridge3"|| shape == "aridge4" || shape == "text"    ||
		              shape == "bump")
	)
	(raw == 0 && !is_special) ? 90 : raw;

// Converts a V2 font-style string to the V1 numeric code expected by
// cut_opening() and place_addition():  "bold"→1, "italic"→2,
// "bold/italic"→3, anything else→0 (normal).
function v2_font_style_code(s) =
	(s == "bold")        ? 1 :
	(s == "italic")      ? 2 :
	(s == "bold/italic") ? 3 : 0;

// Converts a V2 horizontal-alignment string to the V1 numeric code:
// "left"→1, "center"→2, "right"→3; default→1.
function v2_h_align_code(s) =
	(s == "left")   ? 1 :
	(s == "center") ? 2 :
	(s == "right")  ? 3 : 1;

// Converts a V2 vertical-alignment string to the V1 numeric code:
// "bottom"→1, "baseline"→2, "center"→3, "top"→4; default→1.
function v2_v_align_code(s) =
	(s == "bottom")   ? 1 :
	(s == "baseline") ? 2 :
	(s == "center")   ? 3 :
	(s == "top")      ? 4 : 1;

// Translucent pink used by oa_geom() to render highlight overlays for O&A
// rows whose ID is "#". A constant so the colour can be tuned in one place.
oa_highlight_color = [1, 0.3, 0.3, 0.45];

// Overlay-aware wrapper for O&A row geometry emission.
//
// Why: OpenSCAD's "#" preview-only debug modifier (used previously when an
// O&A row's ID was "#") is dropped by F6 render and by 3MF export, so the
// browser-based clinician app couldn't show highlighted rows. This helper
// lets the same O&A iteration module serve both passes: a normal "cut/add"
// pass (children pass through unchanged), and a "highlight" pass that emits
// only ID == "#" rows wrapped in a translucent colour(). The highlight pass
// is invoked from render_oa_highlights() outside the main difference() so
// the overlays appear as positive solids, not as subtractors.
//
// @param id              The O&A row ID; "#" enables overlay emission
// @param highlight_only  false = children pass through (default cut/add pass)
//                        true  = emit only ID == "#" rows, wrapped in colour()
module oa_geom(id, highlight_only=false) {
	if (highlight_only) {
		if (id == "#") color(oa_highlight_color) children();
	} else {
		children();
	}
}

// ---------------------------------------------------------------------------
// V2 explicit opening row format — 14 fixed columns, all fields mandatory:
//
//   [ID, shape, height, width, corner, x, y, cut | build, anchor, surface, length, thickness, [es], [sp]]
//   [0]  [1]    [2]     [3]    [4]    [5] [6]     [7]     [8]     [9]     [10]    [11]       [12]  [13]
//
//   ID         — string label; "#" enables OpenSCAD debug highlight
//   shape      — shape family name
//   height     — opening height (mm or px); diameter for "bump"; ridge_height for other ridges
//   width      — opening width; 0 for "bump"/"c"/"text"; ridge length for other ridges (use [10])
//   corner     — corner radius (0 = none); z_pos for "text"; rotation for "svg"; 0 for bump/vh/c/hd
//   x          — x position (all shapes use [5])
//   y          — y position (all shapes use [6])
//   cut | build— cb value; negative = cut to depth |cb|; positive = build/extrude solid of height cb; 0 = full depth cut; ridge_height for "vridge"/"hridge"
//   anchor     — "L"/"l" (left, default) or "C"/"c" (centre); supported for "r", "rr", "hd", "c", "cridge"; ignored for "oa1-4"
//   surface    — "T"/"t" (top, default) or "B"/"b" (bottom)
//   length     — ridge length for "vridge","hridge" and other ridges; 0 otherwise
//   thickness  — ridge base thickness for "vridge","hridge" and other ridges; 0 otherwise
//   [es]       — edge slopes [top,bot,left,right]; single value [n] applies to all edges for "oa" shapes
//   [sp]       — special params (text value, SVG filename, ridge direction, etc.)
//
// No parsing function — dispatch modules read columns directly and use
// if/else-if blocks per shape family, matching the V1 dispatch style.
// ---------------------------------------------------------------------------


// Parses a single V2 compact case_additions row.
//
// Supported shapes: r1-4, cm1-4, t1-4, f1-4, oa1-4, ped1-4.
// Subtractive shapes use a negative cb value instead of a "-" shape name prefix.
// "c" and "r" are not supported in V2 case_additions; use r1-4 instead.
// "rr" and "crr" are rejected with a warning by the V2 dispatchers; use r1-4.
//
// Compact format (all fields explicit — no blank entries):
//   without cut | build: [ID, shape, height, width, corner, x, y,      [trim]]
//   with    cut | build: [ID, shape, height, width, corner, x, y, cb,  [trim]]
//
// cb is present when r[7] is a number. [trim] is always the last element.
// [trim] entries: [trim_above, trim_below, trim_to_right, trim_to_left].
// Missing trim entries default to -999 (no clipping on that edge).
//
// cb semantics:
//   cb > 0          add shape, extruded to this depth (mm)
//   cb = 0 or omitted  add shape, full keyguard height (2D outline addition)
//   -8.99 to -0.01  subtract shape, pocket to this depth (mm)
//   cb <= -9        subtract shape, full keyguard height (2D outline subtraction)
//                   (safe threshold: keyguards are never >= 9 mm thick)
//
// Returns: [ID, shape, height, width, corner, x, y, thickness, trim_above, trim_below, trim_right, trim_left, is_sub]
//   [0]     [1]   [2]    [3]    [4]   [5] [6]    [7]      [8]         [9]        [10]       [11]    [12]
//
// @param r  A single compact V2 case_additions row
function v2_parse_addition(r) =
	let(
		has_cb    = (len(r) >= 9 && is_num(r[7])),
		cb_raw    = has_cb ? r[7] : 0,
		is_2d_sub = (cb_raw <= -9),
		is_3d_sub = (cb_raw < 0 && !is_2d_sub),
		is_sub    = is_2d_sub || is_3d_sub,
		thickness = is_2d_sub ? 0 : is_3d_sub ? -cb_raw : cb_raw,
		trim_raw  = has_cb ? ((r[8] == undef) ? [] : r[8]) :
		                     (!is_num(r[7]) && r[7] != undef ? r[7] : []),
		ta = (len(trim_raw) >= 1) ? trim_raw[0] : -999,
		tb = (len(trim_raw) >= 2) ? trim_raw[1] : -999,
		tr = (len(trim_raw) >= 3) ? trim_raw[2] : -999,
		tl = (len(trim_raw) >= 4) ? trim_raw[3] : -999
	)
	let(
		is_oa     = (r[1] == "oa1" || r[1] == "oa2" || r[1] == "oa3" || r[1] == "oa4"),
		fin_thick = is_oa ? 0      : thickness,
		fin_sub   = is_oa ? true   : is_sub
	)
	[r[0], r[1], r[2], r[3], (r[4] == undef ? 0 : r[4]), r[5], r[6], fin_thick, ta, tb, tr, tl, fin_sub];


// ---------------------------------------------------------------------------
// V2 dispatch modules — read fixed columns directly from each row;
// one if/else-if block per shape family, each using only the columns it needs.
// ---------------------------------------------------------------------------

// V2 version of cut_screen_openings.
// Iterates over the screen_openings vector and cuts each opening at the
// correct position relative to the screen coordinate origin.
// @param s_o    Screen openings vector (V2 explicit 14-column format)
// @param depth  Cut depth in mm; pass 0 for 2D laser-cut output
// @param on_frame  When true, cut into the keyguard FRAME (at keyguard_frame_thickness)
//                  rather than the screen recess — forwards type "keyguard_cell"
//                  (full-thickness z-placement and cec chamfer, as the grid's cells
//                  and bars are cut through the frame) instead of "screen".
//                  See cut_screen_openings (V1) for the framed-keyguard rationale.
module cut_screen_openings_v2(s_o, depth, hl=false, on_frame=false, as_keyguard=false) {
	// as_keyguard: cut from the keyguard's top surface, as a case opening is (see screen_openings_cut)
	// on_frame: cut through the keyguard FRAME exactly as the grid's cells and bars are
	// ("keyguard_cell": full-thickness placement, cell edge chamfer) — Ken, 27 Nov 2026.
	cut_region = on_frame ? "keyguard_cell" : as_keyguard ? "keyguard" : "screen";
	for(i = [0 : len(s_o)-1]) {
		r = s_o[i];
		opening_ID = r[0];
		// r[5]=x, r[6]=y — same for all shapes; pixel-convert here once
		x_mm = (using_px) ? r[5] * mpp : r[5];
		y_raw = r[6];

		if (r[1] == "support") {
			// built by keyguard_supports(), which needs the finished keyguard
		} else if (r[1] == "vridge" || r[1] == "hridge") {
			// r[7]=ridge_height(cb), r[10]=length, r[11]=thickness, r[13]=sp
			sp = r[13];
			h = (r[1] == "vridge") ? r[10] : 0;
			w = (r[1] == "hridge") ? r[10] : 0;
			h_mm = (using_px) ? h * mpp : h;
			w_mm = (using_px) ? w * mpp : w;
			top_sl = r[7]; top_sl_mm = (using_px) ? top_sl * mpp : top_sl;
			bot_sl = r[11]; bot_sl_mm = (using_px) ? bot_sl * mpp : bot_sl;
			lft_sl = (len(sp) >= 1) ? sp[0] : 0;
			if (depth > 0) {
				y_mm = (starting_corner_for_screen_measurements == "upper-left") ?
				       ((using_px) ? (shp - y_raw) * mpp : (ahm - y_raw)) :
				       ((using_px) ? y_raw * mpp : y_raw);
				oa_geom(opening_ID, hl)
				translate([osx0+x_mm, osy0+y_mm, 0])
				cut_opening(w_mm, h_mm, r[1], top_sl, bot_sl, lft_sl, 0, 0, undef, depth, cut_region);
			}

		} else if (r[1] == "ridge" || r[1] == "cridge" || r[1] == "rridge" ||
		           r[1] == "aridge1" || r[1] == "aridge2" ||
		           r[1] == "aridge3" || r[1] == "aridge4") {
			// r[2]=ridge_height, r[10]=length (ridge/cridge/aridge), r[3]=width r[4]=corner (rridge), r[11]=thickness, r[13]=sp
			sp = r[13];
			rr = (r[1] == "rridge");
			ridge_h = r[2]; w_mm = (using_px) ? (rr ? r[3] : r[10]) * mpp : (rr ? r[3] : r[10]);
			top_sl = ridge_h; bot_sl = r[11];
			lft_sl = (len(sp) >= 1) ? sp[0] : 0;
			c_r = rr ? r[4] : r[11];
			if (depth > 0) {
				y_mm = (starting_corner_for_screen_measurements == "upper-left") ?
				       ((using_px) ? (shp - y_raw) * mpp : (ahm - y_raw)) :
				       ((using_px) ? y_raw * mpp : y_raw);
				oa_geom(opening_ID, hl)
				translate([osx0+x_mm, osy0+y_mm, 0])
				cut_opening(w_mm, ridge_h, r[1], top_sl, bot_sl, lft_sl, 0, c_r, (r[7]==0 ? undef : r[7]), depth, cut_region);
			}

		} else if (r[1] == "text") {
			// r[2]=font_height, r[7]=z_pos, r[9]=surface, r[12]=es, r[13]=sp
			sp = r[13];
			surface = (r[9] == "B" || r[9] == "b") ? "b" : undef;
			h_mm = (using_px) ? r[2] * mpp : r[2];
			top_sl = (len(sp) >= 2) ? sp[1] : 0;
			bot_sl = v2_font_style_code((len(sp) >= 3) ? sp[2] : "");
			lft_sl = v2_h_align_code((len(sp) >= 4) ? sp[3] : "");
			rgt_sl = v2_v_align_code((len(sp) >= 5) ? sp[4] : "");
			other  = (len(sp) >= 1) ? sp[0] : undef;
			if (depth > 0) {
				y_mm = (starting_corner_for_screen_measurements == "upper-left") ?
				       ((using_px) ? (shp - y_raw) * mpp : (ahm - y_raw)) :
				       ((using_px) ? y_raw * mpp : y_raw);
				oa_geom(opening_ID, hl)
				translate([osx0+x_mm, osy0+y_mm, 0])
				cut_opening_v2(0, h_mm, "text", undef, surface, top_sl, bot_sl, lft_sl, rgt_sl, (using_px ? r[7]*mpp : r[7]), other, depth, cut_region);
			}

		} else if (r[1] == "svg") {
			// r[2]=height, r[3]=width, r[4]=depth (negative=cut, positive=raise), r[13]=sp
			sp = r[13];
			h_mm = (using_px) ? r[2] * mpp : r[2];
			w_mm = (using_px) ? r[3] * mpp : r[3];
			top_sl = (len(sp) >= 2) ? sp[1] : 0;
			other  = (len(sp) >= 1) ? sp[0] : undef;
			if (depth > 0) {
				y_mm = (starting_corner_for_screen_measurements == "upper-left") ?
				       ((using_px) ? (shp - y_raw) * mpp : (ahm - y_raw)) :
				       ((using_px) ? y_raw * mpp : y_raw);
				oa_geom(opening_ID, hl)
				translate([osx0+x_mm, osy0+y_mm, 0])
				cut_opening(w_mm, h_mm, "svg", top_sl, 0, 0, 0, (using_px ? r[4]*mpp : r[4]), other, depth, cut_region);
			}

		} else {
			// Standard shapes: r, c, hd, oa1-4, bump (+ r1-4 for case_openings/tablet_openings).
			// Shape passes through to cut_opening_v2 directly — anchor/surface/corner
			// are dispatched there; no V1 shape-code translation needed.
			es = r[12];
			sp = r[13];
			rot = (len(sp) > 0 && is_num(sp[0])) ? sp[0] : 0;
			anchor  = ((r[8] == "C" || r[8] == "c")) ? "c" : undef;
			surface = (r[9] == "B" || r[9] == "b") ? "b" : undef;
			h = r[2];
			w = (r[1] == "bump") ? r[2] : (r[1] == "c" ? 0 : r[3]);
			h_mm = (using_px) ? h * mpp : h;
			w_mm = (using_px) ? w * mpp : w;
			c_r  = (r[1] == "oa1" || r[1] == "oa2" || r[1] == "oa3" || r[1] == "oa4") ? r[4] :
			       min(r[4], min(w, h)/2);
			c_r_mm = (using_px) ? c_r * mpp : c_r;
			top_sl = is_laser_cut ? 90 : v2_slope(es, 0, r[1]);
			bot_sl = is_laser_cut ? 90 : v2_slope(es, 1, r[1]);
			lft_sl = is_laser_cut ? 90 : v2_slope(es, 2, r[1]);
			rgt_sl = is_laser_cut ? 90 : v2_slope(es, 3, r[1]);
			has_invalid_dims = (w_mm < 0 || h_mm < 0);
			if (has_invalid_dims) {
				echo(str("WARNING: screen_openings entry '", opening_ID,
				         "' has negative dimensions (w=", w_mm, "mm h=", h_mm, "mm) — skipping."));
			}
			if (!has_invalid_dims) {
				if (depth > 0 && r[7] <= 0) {
					y_mm = (starting_corner_for_screen_measurements == "upper-left") ?
					       ((using_px) ? (shp - y_raw) * mpp : (ahm - y_raw)) :
					       ((using_px) ? y_raw * mpp : y_raw);
					oa_geom(opening_ID, hl)
					translate([osx0+x_mm, osy0+y_mm, 0])
					cut_opening_v2(w_mm, h_mm, r[1], anchor, surface, top_sl, bot_sl, lft_sl, rgt_sl, c_r_mm, (r[7]==0 ? undef : (surface=="b") ? r[7] : -r[7]), depth, cut_region, rot);
				} else if (depth <= 0) {
					y_mm = (starting_corner_for_screen_measurements == "upper-left") ?
					       ((using_px) ? (shp - y_raw) * mpp : (ahm - y_raw)) :
					       ((using_px) ? y_raw * mpp : y_raw);
					oa_geom(opening_ID, hl)
					translate([osx0+x_mm, osy0+y_mm, 0])
					cut_opening_2d_v2(w_mm, h_mm, r[1], anchor, top_sl, c_r_mm, rot);
				}
				// r[7] > 0: build — handled by adding_plastic_v2
			} // end if (!has_invalid_dims)
		}
	}
}


// =============================================================================
// SCREEN OPENINGS THAT LEAVE THE SCREEN AREA (Ken, 29 Oct 2026)
//
// When the keyguard is thicker than its screen area, the screen area is a recess
// and the border around it stands kt-sat higher. Screen openings and additions
// used to be cut and built from the recess floor wherever they were, so one placed
// off the screen area (Custom Openings lets you drag one there) landed inside the
// thicker border: a ridge buried in it and hanging out of its underside, a hole's
// top chamfer cut as a hidden groove, a pocket below the plastic. Each now follows
// the surface it lands on:
//
//   - A CUT is split at the recess wall. The part over the screen area is cut as
//     before; the part over the border is cut from the keyguard's top surface,
//     exactly as a case opening there is ("keyguard" region, depth kt, kec
//     chamfer), so its top edge is chamfered on both sides of the wall. The two
//     parts overlap by sr_overlap at the wall so no two cut faces coincide.
//   - A BUILD (ridge, bump, raised text/svg/shape) keeps ONE flat top (Ken: anything
//     raised from the top surface must have a flat top). If any of it is off the
//     screen area it is built on the keyguard's top surface, and the part over the
//     screen area is filled down to the screen area's surface (ridges: down to the
//     underside, as ridges always reach).
//
// An item wholly on the screen area is unchanged. _so_near_edge() sends an item that
// is clearly inside the recess down the old single call; for the rest the split is
// decided by geometry: the zones below are empty when none of the item's body
// leaves the recess, which leaves the old result.
// =============================================================================

follow_surface = is_3d_printed && (kt - sat > 0.01);

// The screen recess's wall: the same footprint keyguard() cuts with hole_cutter2.
sr_l = max(adj_lec,0);
sr_r = max(adj_rec,0);
sr_t = max(adj_tec,0);
sr_b = max(adj_bec,0);
sr_w = screen_width + cec*2 - sr_l - sr_r + cell_top_offset*2;
sr_h = screen_height + cec*2 - sr_t - sr_b + cell_top_offset*2;
sr_cx = sr_l/2 - sr_r/2;
sr_cy = sr_b/2 - sr_t/2;
sr_cr = min(bcr + cec/2, min(sr_w, sr_h)/2);
sr_tol = 0.02;      // body that leaves the recess by less than this counts as on it
sr_overlap = 0.05;  // the two parts of a split cut overlap by this at the wall

module screen_recess_2d(grow=0){
	translate([sr_cx, sr_cy])
	offset(delta=grow)
	rounded_rect(sr_w, sr_h, sr_cr);
}

function _so_mm(v) = (using_px) ? v * mpp : v;
function _so_y_mm(y) = (starting_corner_for_screen_measurements == "upper-left") ?
	((using_px) ? (shp - y) * mpp : (ahm - y)) : _so_mm(y);
function _so_abs(v) = is_num(v) ? abs(v) : 0;

function _so_v2_std(s) = s=="r" || s=="c" || s=="hd" || s=="oa1" || s=="oa2" || s=="oa3" || s=="oa4";
function _so_v1_std(s) = s=="r" || s=="rr" || s=="cr" || s=="crr" || s=="c" || s=="lc" || s=="hd" || s=="lhd" ||
                         s=="oa1" || s=="oa2" || s=="oa3" || s=="oa4";
function _so_ridge(s) = s=="ridge" || s=="hridge" || s=="vridge" || s=="cridge" || s=="rridge" || s=="crridge" ||
                        s=="hdridge" || s=="aridge1" || s=="aridge2" || s=="aridge3" || s=="aridge4";
function _so_shape(r, v2) = v2 ? r[1] : r[5];
function _so_engraving(r, v2) = let(s = _so_shape(r, v2)) s=="text" || s=="ttext" || s=="btext" || s=="svg";

// Where the item is anchored, in keyguard coordinates.
function _so_anchor(r, v2) = v2 ? [osx0 + _so_mm(r[5]), osy0 + _so_y_mm(r[6])]
                                : [osx0 + _so_mm(r[1]), osy0 + _so_y_mm(r[2])];

// A distance from the anchor that the item's body cannot reach beyond: twice the
// sum of its size columns, whatever its anchor or rotation. Text has no size column
// for its length, so it always takes the geometric test.
function _so_reach(r, v2) =
	_so_engraving(r, v2) && _so_shape(r, v2) != "svg" ? 1e6 :
	v2 ? 2*_so_mm(_so_abs(r[2]) + _so_abs(r[3]) + _so_abs(r[4]) + _so_abs(r[10]) + _so_abs(r[11])) + 1
	   : 2*_so_mm(_so_abs(r[3]) + _so_abs(r[4]) + _so_abs(r[10]) +
	              ((_so_ridge(r[5]) || r[5]=="bump") ? _so_abs(r[6]) + _so_abs(r[7]) : 0)) + 1;

// Is a disc of radius R at p inside the recess? (Tests the disc's bounding square.)
function _so_in_recess(p, R) =
	let(hw = sr_w/2, hh = sr_h/2,
	    ex = abs(p[0] - sr_cx) + R, ey = abs(p[1] - sr_cy) + R)
	is_num(ex) && is_num(ey) && ex <= hw && ey <= hh &&
	(ex <= hw - sr_cr || ey <= hh - sr_cr || norm([ex - (hw - sr_cr), ey - (hh - sr_cr)]) <= sr_cr);

function _so_near_edge(r, v2) = !_so_in_recess(_so_anchor(r, v2), _so_reach(r, v2));

// How far a cutter can spread past the item's body: its chamfer plus its edge slopes
// over the keyguard's full thickness.
function _so_margin(r, v2) =
	let(s  = _so_shape(r, v2),
	    sl = v2 ? (_so_v2_std(s) ? [for (k = [0:3]) v2_slope(r[12], k, s)] : [90])
	            : (_so_v1_std(s) ? [for (k = [6:9]) (r[k] == 0 ? 90 : r[k])] : [90]),
	    spread = max([for (a = sl) is_num(a) ? abs(tan(90 - a)) : 0]))
	max(cec, kec) + kt * min(spread, 3) + 0.5;

module _so_cut(one, v2, depth, hl, top){
	if (v2) cut_screen_openings_v2(one, depth, hl, as_keyguard=top);
	else    cut_screen_openings   (one, depth, hl, as_keyguard=top);
}

module _so_build(one, v2, hl, top){
	if (v2) adding_plastic_v2(one, "screen", hl, on_keyguard_top=top);
	else    adding_plastic   (one, "screen", hl, on_keyguard_top=top);
}

// The item's body seen from above, without the chamfer or slope spread of its
// cutters: the outline a laser-cut keyguard gets for a plain opening, and a slice
// through anything raised or engraved, just above or below the screen area's surface.
module _so_outline(r, v2){
	s = _so_shape(r, v2);
	oa = s=="oa1" || s=="oa2" || s=="oa3" || s=="oa4";
	if (v2 && _so_v2_std(s)){
		sp = r[13];
		rot = (len(sp) > 0 && is_num(sp[0])) ? sp[0] : 0;
		anchor = (r[8] == "C" || r[8] == "c") ? "c" : undef;
		w = (s == "c") ? 0 : r[3];
		c_r = oa ? r[4] : min(r[4], min(w, r[2])/2);
		translate(_so_anchor(r, v2))
		cut_opening_2d_v2(_so_mm(w), _so_mm(r[2]), s, anchor, 90, _so_mm(c_r), rot);
	}
	else if (!v2 && _so_v1_std(s)){
		w = (r[3] == undef) ? 0 : r[3];
		c_r = oa ? r[10] : min(r[10], min(w, r[4])/2);
		translate(_so_anchor(r, v2))
		cut_opening_2d(_so_mm(w), _so_mm(r[4]), s, 90, _so_mm(c_r));
	}
}

module _so_build_footprint(r, v2){
	projection(cut=true)
	translate([0, 0, kt/2 - sat - 0.05])
	_so_build([r], v2, false, false);
}

module _so_footprint(r, v2){
	_so_outline(r, v2);
	if (is_3d_printed) _so_build_footprint(r, v2);
	if (_so_engraving(r, v2)){
		projection(cut=true)
		translate([0, 0, kt/2 - sat + 0.05])
		_so_cut([r], v2, sat, false, false);
	}
}

// What of the item lies off the screen area, grown by m and kept outside the
// recess (grown by `grow`). Empty when the item's body stays on the screen area.
module _so_off_zone(r, v2, m, grow){
	linear_extrude(height=1000, center=true)
	difference(){
		offset(r=m)
		difference(){
			_so_footprint(r, v2);
			screen_recess_2d(sr_tol);
		}
		screen_recess_2d(grow);
	}
}

// Everything within `whole` of the part of the item off the screen area: covers the
// whole item when any of it is off, and is empty when none of it is.
module _so_off_any(r, v2, whole){
	linear_extrude(height=1000, center=true)
	offset(r=whole)
	difference(){
		_so_footprint(r, v2);
		screen_recess_2d(sr_tol);
	}
}

// Fills under a build raised to the keyguard's top surface where it is over the
// screen area: down to that surface, or for a ridge down to the underside.
module _so_skirt(r, v2){
	z0 = _so_ridge(_so_shape(r, v2)) ? -kt/2 - ff : -kt/2 + sat - ff;
	translate([0, 0, z0])
	linear_extrude(height = kt/2 - z0)
	intersection(){
		_so_build_footprint(r, v2);
		screen_recess_2d(sr_overlap);
	}
}

// Screen-opening cuts, each following the surface it lands on.
// @param s_o    screen_openings vector (V1 or V2)
// @param depth  screen-area cut depth (sat; 0 for the 2D first layer)
// @param hl     highlight-only pass (see oa_geom)
module screen_openings_cut(s_o, depth, hl=false){
	v2 = is_v2(s_o);
	if (!follow_surface || depth <= 0) _so_cut(s_o, v2, depth, hl, false);
	else for (i = [0 : len(s_o)-1]){
		r = s_o[i];
		if (v2 && r[1] == "support") {}   // built by keyguard_supports()
		else if (!_so_near_edge(r, v2)) _so_cut([r], v2, depth, hl, false);
		else {
			m = _so_margin(r, v2);
			difference(){
				_so_cut([r], v2, depth, hl, false);
				_so_off_zone(r, v2, m, sr_overlap);
			}
			intersection(){
				_so_cut([r], v2, kt, hl, true);
				_so_off_zone(r, v2, m, -sr_overlap);
			}
		}
	}
}

// Screen-opening builds (ridges, bumps, raised text, svg and shapes), each with one
// flat top set by the highest surface under it.
// @param s_o  screen_openings vector (V1 or V2)
// @param hl   highlight-only pass (see oa_geom)
module screen_openings_build(s_o, hl=false){
	v2 = is_v2(s_o);
	if (!follow_surface) _so_build(s_o, v2, hl, false);
	else for (i = [0 : len(s_o)-1]){
		r = s_o[i];
		if (v2 && r[1] == "support") {}   // built by keyguard_supports()
		else if (!_so_near_edge(r, v2)) _so_build([r], v2, hl, false);
		else {
			whole = min(_so_reach(r, v2)*2 + _so_margin(r, v2), 1000);
			difference(){
				_so_build([r], v2, hl, false);
				_so_off_any(r, v2, whole);
			}
			intersection(){
				union(){
					_so_build([r], v2, hl, true);
					oa_geom(r[0], hl) _so_skirt(r, v2);
				}
				_so_off_any(r, v2, whole);
			}
		}
	}
}


// =============================================================================
// SUPPORTS (Ken, 20 Nov 2026)
//
// A "support" is a flat bar of plastic laid across an opening to stiffen the
// keyguard. Unlike a ridge it never stands proud: it is exactly as thick as the
// keyguard where it lies — from the underside up to the screen area's surface
// over the screen area, and up to the keyguard's top surface over the border.
// It can be written in screen_openings, case_openings or tablet_openings (V2
// rows only):
//
//   [ID, "support", 0, width, fillet radius, x, y, 0, anchor, "", length, 0, [], [direction]]
//
//   width      the bar's width; 0 means 2 mm
//   corner     the radius of the fillets where it meets plastic (0 = square)
//   x, y       "L" anchor (default): the middle of the bar's starting end, as a
//              ridge; "C": the middle of the bar
//   length     0 means 10 mm
//   direction  0, 90, 180 or 270 degrees (0 = to the right); a support runs only
//              across or up and down (Ken, 20 Nov 2026), so any other is skipped
//
// The fillets follow the keyguard as actually cut, so the bar can cross a round
// opening or a slanted wall, cross several openings and the plastic between them,
// or run on into the plastic, and is filleted wherever it really meets plastic —
// including another support it crosses, whose bar counts as plastic here. The keyguard, with everything cut but before
// ridges and other builds, is sliced just below the bevel on its top edges. Near
// the bar, the openings in that slice, less the bar, have their corners rounded
// by the radius (shrunk by it, then grown by it), and the plastic that rounding
// leaves is the fillets. Rounding cannot fit into a part of an opening narrower
// than twice the radius right beside the bar, so such a sliver is filled in.
//
// Its top edges are beveled by the cell edge chamfer (Ken, 20 Nov 2026) over the
// screen area and by the keyguard edge chamfer over the border — the chamfer the
// openings there have, so the bevel runs on round the fillets into the opening's
// own. The bevel follows the new edge of the opening, cut by a cone swept round
// it (minkowski), and the support reaches a little into the plastic beside it so
// that the opening's old bevel there is filled and cut again to the new edge.
//
// Cost: the slice needs the finished keyguard. A render works it out once and
// reuses it (OpenSCAD caches identical geometry), but desktop OpenSCAD's quick
// preview (F5) has to work it out in full, so a design with a support previews
// about as slowly as it renders.
// =============================================================================

sup_default_width  = 2;
sup_default_length = 10;

// A support runs only across or up and down: 0, 90, 180 or 270 degrees (Ken,
// 20 Nov 2026 — narrower than a ridge). Any other direction is skipped, and says so.
function _sup_angle(r) = (is_list(r[13]) && len(r[13]) >= 1 && is_num(r[13][0])) ? r[13][0] : 0;
function _sup_square(r) = (_sup_angle(r) % 90 == 0) ? true :
	echo(str("WARNING: support '", r[0], "' runs at ", _sup_angle(r),
	         " degrees; a support must run at 0, 90, 180 or 270 degrees — skipping.")) false;

function _sup_rows(v) = (!is_list(v) || len(v) == 0 || !is_v2(v)) ? [] :
	[for (r = v) if (is_list(r) && len(r) >= 14 && r[1] == "support" && _sup_square(r)) r];

// One support row, resolved to [ID, [x,y] of its starting end, length, width,
// angle, fillet radius], all in millimeters in keyguard coordinates.
// @param where  "screen", "case" or "tablet" — which list it came from
// @param uo     the unequal-case-opening shift case openings move by
function _sup_resolve(r, where, uo) =
	let(k   = (where == "screen" && using_px) ? mpp : 1,
	    a0  = _sup_angle(r),
	    w   = (is_num(r[3])  && r[3]  > 0) ? r[3]  * k : sup_default_width,
	    l   = (is_num(r[10]) && r[10] > 0) ? r[10] * k : sup_default_length,
	    rad = (is_num(r[4])  && r[4]  > 0) ? r[4]  * k : 0,
	    p   = (where == "screen") ? [osx0 + _so_mm(r[5]), osy0 + _so_y_mm(r[6])] :
	          (where == "case")   ? [cox0 + r[5] + uo[0], coy0 + r[6] + uo[1]] :
	          (is_landscape)      ? [tx0 + r[5], ty0 + r[6]] : [tx0 + r[6], -ty0 - r[5]],
	    // a portrait tablet's openings are turned a quarter turn (x,y -> y,-x)
	    a   = (where == "tablet" && !is_landscape) ? a0 - 90 : a0,
	    st  = (r[8] == "C" || r[8] == "c") ? p - l/2 * [cos(a), sin(a)] : p)
	[r[0], st, l, w, a, rad];

// Every support the keyguard gets, under the same gates as the additions in its list.
function _sup_all(cheat, uo) = concat(
	(type_of_tablet != "blank")
		? [for (r = concat(is_undef(screen_openings) ? [] : _sup_rows(screen_openings), _sup_rows(m_s_o)))
		   _sup_resolve(r, "screen", uo)] : [],
	(has_case && !has_frame && cheat == "no")
		? [for (r = concat(is_undef(case_openings) ? [] : _sup_rows(case_openings), _sup_rows(m_c_o)))
		   _sup_resolve(r, "case", uo)] : [],
	(tablet_height > 0 && tablet_width > 0 && cheat == "no" && !has_frame)
		? [for (r = concat(is_undef(tablet_openings) ? [] : _sup_rows(tablet_openings), _sup_rows(m_t_o)))
		   _sup_resolve(r, "tablet", uo)] : []);

module _sup_bar_2d(s){
	translate(s[1]) rotate([0, 0, s[4]]) translate([0, -s[3]/2]) square([s[2], s[3]]);
}

// How far round the bar the openings are looked at: well past where any fillet,
// bevel or rounding near the bar can reach, so the window's own edge never shows.
function _sup_reach(s) = 4*s[5] + 5;

// Rounds the corners of an opening by R (shrink by R, grow back by R); leaves its
// inward corners and any part wider than 2R as they were.
module _sup_round(R){
	if (R > 0) offset(r=R) offset(r=-R) children();
	else children();
}

// The openings near support s once it is in, their new corners rounded.
// children(): the keyguard's plastic, as a 2D slice.
module _sup_holes(s){
	_sup_round(s[5])
	difference(){
		offset(delta = _sup_reach(s)) _sup_bar_2d(s);
		children();
		_sup_bar_2d(s);
	}
}

// The plastic support s adds over the openings: the bar and its fillets.
// children(): the keyguard's plastic, as a 2D slice.
module _sup_body(s){
	_sup_bar_2d(s);
	if (s[5] > 0)
	intersection(){
		offset(delta = 2*s[5] + 0.01) _sup_bar_2d(s);
		difference(){
			offset(delta = _sup_reach(s)) _sup_bar_2d(s);
			children();
			_sup_holes(s) children();
		}
	}
}

// What support s is built over: its body, reaching c (and a little) into the
// plastic beside it so it shares no wall with it and fills the opening's old bevel there.
module _sup_footprint(s, c){
	_sup_body(s) children();
	intersection(){
		// r, not delta: the body has slivers whose sharp points a delta offset
		// would draw out into long spikes across the plastic
		offset(r = c + 0.05) _sup_body(s) children();
		children();
	}
}

// The bevel on support s's top edges: everything within c of its openings at the
// top surface ztop, narrowing at 45 degrees to nothing c below it: a cone swept
// round the openings (minkowski). Smooth, so where it cuts again the bevel an
// opening already had beside the support, it cuts the same bevel.
module _sup_bevel(s, ztop, c){
	minkowski(){
		translate([0, 0, ztop])
		linear_extrude(height = 1)
		// merges pieces that touch at a point, which CGAL cannot close. delta, not
		// r: rounding every corner here quadruples the minkowski's work (two
		// crossing supports took 6.4 s in the web app's engine instead of 3.4).
		// The openings here are already rounded by the fillet radius, so a
		// 0.01 mm mitered grow cannot draw out a spike of any size.
		offset(delta = 0.01)
		intersection(){
			offset(delta = 2*s[5] + 2*c + 1) _sup_bar_2d(s);
			_sup_holes(s) children();
		}
		translate([0, 0, -c])
		cylinder(h = c, r1 = 0, r2 = c, $fn = 32);
	}
}

// The screen area seen from above, for splitting a support where it leaves it.
module _sup_zone(zone){
	if (zone == "in") intersection(){ children(); screen_recess_2d(sr_overlap); }
	// what is left off the screen area, less any hair-thin sliver (CGAL cannot close one)
	else if (zone == "out") offset(r=0.02) offset(r=-0.02)
		difference(){ children(); screen_recess_2d(max(cec, kec) + 0.1); }
	else children();
}

// The plastic every support is filleted against: the keyguard (children) sliced at
// zs, and every support's bar. With the bars in it, where two supports cross each
// sees the other as plastic, so the corners where they meet get fillets too (Ken,
// 20 Nov 2026).
module _sup_plastic(sups, zs){
	projection(cut = true) translate([0, 0, -zs]) children();
	for (t = sups) _sup_bar_2d(t);
}

// The supports over one zone, up to its top surface ztop and beveled by c.
// children(): the keyguard with everything cut.
module _sup_part(sups, zone, ztop, c){
	zs = max(ztop - c - 0.05, -kt/2 + 0.02);
	fn0 = $fn;
	for (s = sups)
	difference(){
		translate([0, 0, -kt/2 - ff])
		linear_extrude(height = ztop + kt/2 + ff)
		// merges pieces that touch at a point, which CGAL cannot close; 8 sides is
		// plenty at 0.01 mm and keeps the outline light. $fn is handed back to
		// what is inside, or the fillets would be drawn with 8 sides too.
		offset(r = 0.01, $fn = 8)
		_sup_zone(zone, $fn = fn0)
		_sup_footprint(s, c)
		_sup_plastic(sups, zs) children();

		if (c > 0)
		_sup_bevel(s, ztop, c)
		_sup_plastic(sups, zs) children();
	}
}

// The keyguard with everything cut (its children), plus its supports.
module keyguard_supports(cheat){
	uo = (!has_frame) ? [-unequal_left_side_offset, -unequal_bottom_side_offset] : [0, 0];
	sups = _sup_all(cheat, uo);
	children();
	if (len(sups) > 0){
		keyguard_underside_trim(cheat){
			if (!is_3d_printed) _sup_part(sups, "all", kt/2, 0) children();
			// one surface: one piece, beveled as the cells are
			else if (!follow_surface) _sup_part(sups, "all", kt/2, cec) children();
			else {
				_sup_part(sups, "in", follow_surface ? -kt/2 + sat : kt/2, cec) children();
				_sup_part(sups, "out", kt/2, kec) children();
			}
		}
	}
}

// The 2D laser-cut keyguard (its children), plus its supports.
module keyguard_supports_2d(){
	sups = _sup_all("no", [-unequal_left_side_offset, -unequal_bottom_side_offset]);
	children();
	// every bar counts as plastic, so crossing supports fillet each other
	for (s = sups) _sup_footprint(s, 0) union(){ children(); for (t = sups) _sup_bar_2d(t); }
}

// The supports' highlight overlays: the bar alone, at its full thickness.
// @param depth  0 for the 2D first layer
module keyguard_supports_highlight(depth, cheat){
	uo = (!has_frame) ? [-unequal_left_side_offset, -unequal_bottom_side_offset] : [0, 0];
	for (s = _sup_all(cheat, uo))
	oa_geom(s[0], true){
		if (depth <= 0) _sup_bar_2d(s);
		else if (follow_surface){
			translate([0, 0, -kt/2]) linear_extrude(height = sat)
			intersection(){ _sup_bar_2d(s); screen_recess_2d(sr_overlap); }
			translate([0, 0, -kt/2]) linear_extrude(height = kt)
			difference(){ _sup_bar_2d(s); screen_recess_2d(0); }
		}
		else translate([0, 0, -kt/2]) linear_extrude(height = kt) _sup_bar_2d(s);
	}
}

// V2 version of cut_case_openings.
// Iterates over the case_openings vector and cuts each opening at the
// correct position relative to the case-opening coordinate origin.
// @param c_o    Case openings vector (V2 explicit 14-column format)
// @param depth  Cut depth in mm; pass 0 for 2D laser-cut output
module cut_case_openings_v2(c_o, depth, hl=false) {
	for(i = [0 : len(c_o)-1]) {
		r = c_o[i];
		opening_ID = r[0];

		if (r[1] == "support") {
			// built by keyguard_supports()
		} else if (r[1] == "vridge" || r[1] == "hridge") {
			sp = r[13];
			h = (r[1] == "vridge") ? r[10] : 0;
			w = (r[1] == "hridge") ? r[10] : 0;
			top_sl = r[7]; bot_sl = r[11];
			lft_sl = (len(sp) >= 1) ? sp[0] : 0;
			if (depth > 0) {
				oa_geom(opening_ID, hl)
				translate([cox0+r[5], coy0+r[6], 0])
				cut_opening(w, h, r[1], top_sl, bot_sl, lft_sl, 0, 0, undef, depth, "keyguard");
			}

		} else if (r[1] == "ridge" || r[1] == "cridge" || r[1] == "rridge" ||
		           r[1] == "aridge1" || r[1] == "aridge2" ||
		           r[1] == "aridge3" || r[1] == "aridge4") {
			sp = r[13];
			rr = (r[1] == "rridge");
			top_sl = r[2]; bot_sl = r[11];
			lft_sl = (len(sp) >= 1) ? sp[0] : 0;
			if (depth > 0) {
				oa_geom(opening_ID, hl)
				translate([cox0+r[5], coy0+r[6], 0])
				cut_opening(rr ? r[3] : r[10], r[2], r[1], top_sl, bot_sl, lft_sl, 0, rr ? r[4] : r[11], (r[7]==0 ? undef : r[7]), depth, "keyguard");
			}

		} else if (r[1] == "text") {
			// r[2]=font_height, r[7]=z_pos, r[9]=surface, r[13]=sp
			sp = r[13];
			surface = (r[9] == "B" || r[9] == "b") ? "b" : undef;
			top_sl = (len(sp) >= 2) ? sp[1] : 0;
			bot_sl = v2_font_style_code((len(sp) >= 3) ? sp[2] : "");
			lft_sl = v2_h_align_code((len(sp) >= 4) ? sp[3] : "");
			rgt_sl = v2_v_align_code((len(sp) >= 5) ? sp[4] : "");
			other  = (len(sp) >= 1) ? sp[0] : undef;
			if (depth > 0) {
				oa_geom(opening_ID, hl)
				translate([cox0+r[5], coy0+r[6], 0])
				cut_opening_v2(0, r[2], "text", undef, surface, top_sl, bot_sl, lft_sl, rgt_sl, r[7], other, depth, "keyguard");
			}

		} else if (r[1] == "svg") {
			sp = r[13];
			top_sl = (len(sp) >= 2) ? sp[1] : 0;
			other  = (len(sp) >= 1) ? sp[0] : undef;
			if (depth > 0) {
				oa_geom(opening_ID, hl)
				translate([cox0+r[5], coy0+r[6], 0])
				cut_opening(r[3], r[2], "svg", top_sl, 0, 0, 0, r[4], other, depth, "keyguard");
			}

		} else {
			es = r[12];
			sp = r[13];
			rot = (len(sp) > 0 && is_num(sp[0])) ? sp[0] : 0;
			anchor  = ((r[8] == "C" || r[8] == "c")) ? "c" : undef;
			surface = (r[9] == "B" || r[9] == "b") ? "b" : undef;
			w = (r[1] == "bump") ? r[2] : (r[1] == "c" ? 0 : r[3]);
			h = r[2];
			c_r = (w > 0 && h > 0) ? min(r[4], min(w, h)/2) : r[4];
			top_sl = is_laser_cut ? 90 : v2_slope(es, 0, r[1]);
			bot_sl = is_laser_cut ? 90 : v2_slope(es, 1, r[1]);
			lft_sl = is_laser_cut ? 90 : v2_slope(es, 2, r[1]);
			rgt_sl = is_laser_cut ? 90 : v2_slope(es, 3, r[1]);
			has_invalid_dims = (w < 0 || h < 0);
			if (has_invalid_dims) {
				echo(str("WARNING: case_openings entry '", opening_ID,
				         "' has negative dimensions (w=", w, "mm h=", h, "mm) — skipping."));
			}
			if (!has_invalid_dims) {
				if (depth > 0 && r[7] <= 0) {
					oa_geom(opening_ID, hl)
					translate([cox0+r[5], coy0+r[6], 0])
					cut_opening_v2(w, h, r[1], anchor, surface, top_sl, bot_sl, lft_sl, rgt_sl, c_r, (r[7]==0 ? undef : (surface=="b") ? r[7] : -r[7]), depth, "keyguard", rot);
				} else if (depth <= 0) {
					oa_geom(opening_ID, hl)
					translate([cox0+r[5], coy0+r[6], 0])
					cut_opening_2d_v2(w, h, r[1], anchor, top_sl, c_r, rot);
				}
				// r[7] > 0: build — handled by adding_plastic_v2
			} // end if (!has_invalid_dims)
		}
	}
}

// V2 version of cut_tablet_openings.
// Iterates over the tablet_openings vector and cuts each opening at the
// correct position relative to the tablet coordinate origin.
// @param t_o    Tablet openings vector (V2 explicit 14-column format)
// @param depth  Cut depth in mm
module cut_tablet_openings_v2(t_o, depth, hl=false) {
	for(i = [0 : len(t_o)-1]) {
		r = t_o[i];
		opening_ID = r[0];

		if (r[1] == "support") {
			// built by keyguard_supports()
		} else if (r[1] == "vridge" || r[1] == "hridge") {
			sp = r[13];
			h = (r[1] == "vridge") ? r[10] : 0;
			w = (r[1] == "hridge") ? r[10] : 0;
			top_sl = r[7]; bot_sl = r[11];
			lft_sl = (len(sp) >= 1) ? sp[0] : 0;
			trans = (is_landscape) ? [tx0+r[5], ty0+r[6], 0] : [tx0+r[6], -ty0-r[5], 0];
			oa_geom(opening_ID, hl)
			translate(trans)
			cut_opening(w, h, r[1], top_sl, bot_sl, lft_sl, 0, 0, undef, depth, "tablet");

		} else if (r[1] == "ridge" || r[1] == "cridge" || r[1] == "rridge" ||
		           r[1] == "aridge1" || r[1] == "aridge2" ||
		           r[1] == "aridge3" || r[1] == "aridge4") {
			sp = r[13];
			rr = (r[1] == "rridge");
			top_sl = r[2]; bot_sl = r[11];
			lft_sl = (len(sp) >= 1) ? sp[0] : 0;
			trans = (is_landscape) ? [tx0+r[5], ty0+r[6], 0] : [tx0+r[6], -ty0-r[5], 0];
			oa_geom(opening_ID, hl)
			translate(trans)
			cut_opening(rr ? r[3] : r[10], r[2], r[1], top_sl, bot_sl, lft_sl, 0, rr ? r[4] : r[11], (r[7]==0 ? undef : r[7]), depth, "tablet");

		} else if (r[1] == "text") {
			// r[2]=font_height, r[7]=z_pos, r[9]=surface, r[13]=sp
			sp = r[13];
			surface = (r[9] == "B" || r[9] == "b") ? "b" : undef;
			top_sl = (len(sp) >= 2) ? sp[1] : 0;
			bot_sl = v2_font_style_code((len(sp) >= 3) ? sp[2] : "");
			lft_sl = v2_h_align_code((len(sp) >= 4) ? sp[3] : "");
			rgt_sl = v2_v_align_code((len(sp) >= 5) ? sp[4] : "");
			other  = (len(sp) >= 1) ? sp[0] : undef;
			trans = (is_landscape) ? [tx0+r[5], ty0+r[6], 0] : [tx0+r[6], -ty0-r[5], 0];
			oa_geom(opening_ID, hl)
			translate(trans)
			cut_opening_v2(0, r[2], "text", undef, surface, top_sl, bot_sl, lft_sl, rgt_sl, r[7], other, depth, "tablet");

		} else if (r[1] == "svg") {
			sp = r[13];
			top_sl = (len(sp) >= 2) ? sp[1] : 0;
			other  = (len(sp) >= 1) ? sp[0] : undef;
			trans = (is_landscape) ? [tx0+r[5], ty0+r[6], 0] : [tx0+r[6], -ty0-r[5], 0];
			oa_geom(opening_ID, hl)
			translate(trans)
			cut_opening(r[3], r[2], "svg", top_sl, 0, 0, 0, r[4], other, depth, "tablet");

		} else {
			es = r[12];
			sp = r[13];
			rot = (len(sp) > 0 && is_num(sp[0])) ? sp[0] : 0;
			anchor  = ((r[8] == "C" || r[8] == "c")) ? "c" : undef;
			surface = (r[9] == "B" || r[9] == "b") ? "b" : undef;
			w = (r[1] == "bump") ? r[2] : (r[1] == "c" ? 0 : r[3]);
			h = r[2];
			c_r = (w > 0 && h > 0) ? min(r[4], min(w, h)/2) : r[4];
			top_sl = is_laser_cut ? 90 : v2_slope(es, 0, r[1]);
			bot_sl = is_laser_cut ? 90 : v2_slope(es, 1, r[1]);
			lft_sl = is_laser_cut ? 90 : v2_slope(es, 2, r[1]);
			rgt_sl = is_laser_cut ? 90 : v2_slope(es, 3, r[1]);
			has_invalid_dims = (w < 0 || h < 0);
			if (has_invalid_dims) {
				echo(str("WARNING: tablet_openings entry '", opening_ID,
				         "' has negative dimensions (w=", w, "mm h=", h, "mm) — skipping."));
			}
			if (!has_invalid_dims) {
				trans = (is_landscape) ? [tx0+r[5], ty0+r[6], 0] : [tx0+r[6], -ty0-r[5], 0];
				if (r[7] <= 0) {
					oa_geom(opening_ID, hl)
					translate(trans)
					cut_opening_v2(w, h, r[1], anchor, surface, top_sl, bot_sl, lft_sl, rgt_sl, c_r, (r[7]==0 ? undef : (surface=="b") ? r[7] : -r[7]), depth, "tablet", rot);
				}
				// r[7] > 0: build — handled by adding_plastic_v2 (if tablet openings are used as additions source)
			} // end if (!has_invalid_dims)
		}
	}
}

// Geometry-only helper for the positive-cb (emboss) branch of adding_plastic_v2.
// All translate/rotate/hole_cutter calls are inside this module so that the
// caller can apply the # debug modifier by writing #place_emboss_v2(...).
// V2-native: dispatches on shape + anchor + corner instead of V1 shape codes.
// @param shape     V2 shape: "r", "c", "hd"
// @param anchor    undef/"L"/"l" (L-anchored) or "C"/"c" (centred)
// @param xb, yb    Base XY position (x0+x_mm, y0+y_mm) from the caller
// @param trans     Base Z translation from adding_plastic_v2
// @param rot_b     Z-axis rotation in degrees
// @param w_mm_b, h_mm_b  Shape width and height in mm
// @param dep_b     Full emboss depth in mm
// @param main_dep_b  Depth of the main body (dep_b minus chamfer if any)
// @param top_sl_b, bot_sl_b, lft_sl_b, rgt_sl_b  Edge slopes
// @param c_r_b     Corner radius in mm (used as-is for "r"; computed from dims for "c"/"hd")
// @param has_ch_b  1 if a top chamfer cap should be added, 0 otherwise
// @param ec_b      Edge chamfer size in mm
module place_emboss_v2(shape, anchor, xb, yb, trans, rot_b,
                       w_mm_b, h_mm_b, dep_b, main_dep_b,
                       top_sl_b, bot_sl_b, lft_sl_b, rgt_sl_b,
                       c_r_b, has_ch_b, ec_b) {
	// rotate([180,0,0]) flips the build body so the narrow face (= specified w×h)
	// is at the top (apex) and the wide face is at the keyguard surface — a mountain
	// shape. The flip inverts y, so top_sl and bot_sl are swapped in the call so
	// that top_sl still widens the +y edge and bot_sl widens the -y edge at the base.
	is_c = (anchor == "C" || anchor == "c");

	if (shape == "r") {
		if (w_mm_b > 0) {
			cx = is_c ? xb : xb + w_mm_b/2;
			cy = is_c ? yb : yb + h_mm_b/2;
			translate([cx, cy, trans + main_dep_b/2])
			rotate([0,0,rot_b]) rotate([180,0,0])
			hole_cutter(w_mm_b, h_mm_b, bot_sl_b, top_sl_b, lft_sl_b, rgt_sl_b, c_r_b, main_dep_b, 0);
			if (has_ch_b)
				translate([cx, cy, trans + dep_b - ec_b/2])
				rotate([0,0,rot_b]) rotate([180,0,0])
				cut(max(ff, w_mm_b-2*ec_b), max(ff, h_mm_b-2*ec_b), 45, 45, 45, 45, max(0, c_r_b-ec_b), ec_b);
		}
	} else if (shape == "c") {
		cx = is_c ? xb : xb + h_mm_b/2;
		cy = is_c ? yb : yb + h_mm_b/2;
		translate([cx, cy, trans + main_dep_b/2])
		rotate([0,0,rot_b]) rotate([180,0,0])
		hole_cutter(h_mm_b, h_mm_b, bot_sl_b, top_sl_b, lft_sl_b, rgt_sl_b, h_mm_b/2, main_dep_b, 0);
		if (has_ch_b)
			translate([cx, cy, trans + dep_b - ec_b/2])
			rotate([0,0,rot_b]) rotate([180,0,0])
			cut(max(ff, h_mm_b-2*ec_b), max(ff, h_mm_b-2*ec_b), 45, 45, 45, 45, max(0, h_mm_b/2-ec_b), ec_b);
	} else if (shape == "hd") {
		if (w_mm_b > 0) {
			m_b = min(w_mm_b, h_mm_b);
			cx = is_c ? xb : xb + w_mm_b/2;
			cy = is_c ? yb : yb + h_mm_b/2;
			translate([cx, cy, trans + main_dep_b/2])
			rotate([0,0,rot_b]) rotate([180,0,0])
			hole_cutter(w_mm_b, h_mm_b, bot_sl_b, top_sl_b, lft_sl_b, rgt_sl_b, m_b/2, main_dep_b, 0);
			if (has_ch_b)
				translate([cx, cy, trans + dep_b - ec_b/2])
				rotate([0,0,rot_b]) rotate([180,0,0])
				cut(max(ff, w_mm_b-2*ec_b), max(ff, h_mm_b-2*ec_b), 45, 45, 45, 45, max(0, m_b/2-ec_b), ec_b);
		}
	}
}

// V2 version of adding_plastic.
// Iterates over screen or case openings and builds solid additions (bumps,
// ridges, text, SVG imports) at the correct coordinate-system origin.
// @param additions  Screen or case openings vector (V2 explicit 14-column format)
// @param where      Coordinate context: "screen" or "case"
// @param on_frame  When true with where=="screen", the additions are placed on the
//                  keyguard FRAME — their z-base becomes the frame top
//                  (keyguard_frame_thickness/2) instead of the recessed screen
//                  surface (-kt/2+sat). Used when a slid framed keyguard lets the
//                  frame cover part of the screen. x/y/unit/starting-corner logic
//                  (keyed on where=="screen") is unchanged.
module adding_plastic_v2(additions, where, hl=false, on_frame=false, on_keyguard_top=false) {
	x0    = (where == "screen") ? osx0 : cox0;
	y0    = (where == "screen") ? osy0 : coy0;
	// on_keyguard_top: build on the keyguard's top surface, as a case addition is (see screen_openings_build)
	trans = (where == "screen" && on_frame) ? keyguard_frame_thickness/2 :
	        (where == "screen" && on_keyguard_top) ? kt/2 :
	        (where == "screen") ? -kt/2+sat :
	        (where == "case" && generate == "keyguard") ? kt/2 :
	        keyguard_frame_thickness/2;

	for(i = [0 : len(additions)-1]) {
		r = additions[i];
		addition_ID = r[0];
		px = (using_px && where == "screen");
		x_mm = px ? r[5] * mpp : r[5];
		y_raw = r[6];

		if (r[1] == "support") {
			// built by keyguard_supports(), which needs the finished keyguard
		} else if (r[1] == "bump") {
			// r[2]=diameter; sphere: height=width=diameter
			diam    = r[2];
			diam_mm = px ? diam * mpp : diam;
			top_sl  = v2_slope(r[12], 0, "bump");
			top_sl_mm = px ? top_sl * mpp : top_sl;
			bot_sl  = v2_slope(r[12], 1, "bump");
			bot_sl_mm = px ? bot_sl * mpp : bot_sl;
			lft_sl  = v2_slope(r[12], 2, "bump");
			rgt_sl  = v2_slope(r[12], 3, "bump");
			y_mm = (starting_corner_for_screen_measurements == "upper-left" && where == "screen") ?
			       (px ? (shp - y_raw) * mpp : (ahm - y_raw)) :
			       (px ? y_raw * mpp : y_raw);
			oa_geom(addition_ID, hl)
			translate([x0+x_mm, y0+y_mm, trans-ff])
			place_addition_v2(diam_mm, diam_mm, "bump", top_sl, top_sl_mm, bot_sl, bot_sl_mm, lft_sl, rgt_sl, 0, (r[7]==0 ? undef : r[7]));

		} else if (r[1] == "vridge" || r[1] == "hridge") {
			// r[7]=ridge_height, r[10]=length, r[11]=thickness, r[13]=sp
			sp = r[13];
			h = (r[1] == "vridge") ? r[10] : 0;
			w = (r[1] == "hridge") ? r[10] : 0;
			h_mm = px ? h * mpp : h; w_mm = px ? w * mpp : w;
			top_sl = r[7]; top_sl_mm = px ? top_sl * mpp : top_sl;
			bot_sl = r[11]; bot_sl_mm = px ? bot_sl * mpp : bot_sl;
			lft_sl = (len(sp) >= 1) ? sp[0] : 0;
			y_mm = (starting_corner_for_screen_measurements == "upper-left" && where == "screen") ?
			       (px ? (shp - y_raw) * mpp : (ahm - y_raw)) :
			       (px ? y_raw * mpp : y_raw);
			c_ax = ((r[8] == "C" || r[8] == "c") && r[1] == "hridge") ? -w_mm/2 : 0;
			c_ay = ((r[8] == "C" || r[8] == "c") && r[1] == "vridge") ? -h_mm/2 : 0;
			oa_geom(addition_ID, hl)
			translate([x0+x_mm+c_ax, y0+y_mm+c_ay, trans-ff])
			place_addition_v2(w_mm, h_mm, r[1], top_sl, top_sl_mm, bot_sl, bot_sl_mm, lft_sl, 0, 0, (r[7]==0 ? undef : r[7]));

		} else if (r[1] == "ridge" || r[1] == "cridge" || r[1] == "rridge" || r[1] == "hdridge" ||
		           r[1] == "aridge1" || r[1] == "aridge2" ||
		           r[1] == "aridge3" || r[1] == "aridge4") {
			// All shapes: r[7]=ridge_height (cb), r[11]=thickness. ridge/cridge/aridge: r[10]=length. rridge/hdridge: r[2]=rect_height, r[3]=width, r[4]=corner (rridge only). cridge: r[2]=circle_size. aridge1-4: r[4]=corner.
			sp = r[13];
			rr = (r[1] == "rridge");
			hdr = (r[1] == "hdridge");
			cr = (r[1] == "cridge");
			ar = (r[1] == "aridge1" || r[1] == "aridge2" || r[1] == "aridge3" || r[1] == "aridge4");
			w_src = (rr || hdr) ? r[3] : r[10];
			w_mm = px ? w_src * mpp : w_src;
			top_sl = r[7]; top_sl_mm = px ? top_sl * mpp : top_sl;
			bot_sl = r[11]; bot_sl_mm = px ? bot_sl * mpp : bot_sl;
			lft_sl = (len(sp) >= 1) ? sp[0] : 0;
			y_mm = (starting_corner_for_screen_measurements == "upper-left" && where == "screen") ?
			       (px ? (shp - y_raw) * mpp : (ahm - y_raw)) :
			       (px ? y_raw * mpp : y_raw);
			// cridge: circular_wall is centered at origin so x,y is always the centre unless we
			// apply an offset. For "L" anchor shift by inner_radius so x,y becomes the lower-left
			// corner of the inner bounding box, aligning with a "c" circle of the same diameter.
			inner_r_cr = cr ? (px ? r[2]*mpp : r[2])/2 : 0;
			c_ax = ((r[8] == "C" || r[8] == "c") && r[1] == "ridge") ? -w_mm/2 * cos(lft_sl) :
			       ((r[8] == "C" || r[8] == "c") && (rr || hdr))      ? -w_mm/2 :
			       (!(r[8] == "C" || r[8] == "c") && cr)               ? inner_r_cr : 0;
			c_ay = ((r[8] == "C" || r[8] == "c") && r[1] == "ridge") ? -w_mm/2 * sin(lft_sl) :
			       ((r[8] == "C" || r[8] == "c") && (rr || hdr))      ? -(px ? r[2]*mpp : r[2])/2 :
			       (!(r[8] == "C" || r[8] == "c") && cr)               ? inner_r_cr : 0;
			oa_geom(addition_ID, hl)
			translate([x0+x_mm+c_ax, y0+y_mm+c_ay, trans-ff])
			place_addition_v2(w_mm, r[2], r[1], top_sl, top_sl_mm, bot_sl, bot_sl_mm, lft_sl, 0, (rr || ar) ? r[4] : r[11], (r[7]==0 ? undef : r[7]));

		} else if (r[1] == "text") {
			// r[2]=font_height, r[7]=z_pos, r[9]=surface, r[13]=sp
			sp = r[13];
			surface = (r[9] == "B" || r[9] == "b") ? "b" : undef;
			h_mm = px ? r[2] * mpp : r[2];
			top_sl = (len(sp) >= 2) ? sp[1] : 0;
			top_sl_mm = px ? top_sl * mpp : top_sl;
			bot_sl = (len(sp) >= 3) ? sp[2] : "";   // font style string: "bold", "italic", "bold italic", or ""
			lft_sl = (len(sp) >= 4) ? sp[3] : "";   // halign string: "left", "center", "right"
			rgt_sl = (len(sp) >= 5) ? sp[4] : "";   // valign string: "bottom", "baseline", "center", "top"
			other  = (len(sp) >= 1) ? sp[0] : undef;
			y_mm = (starting_corner_for_screen_measurements == "upper-left" && where == "screen") ?
			       (px ? (shp - y_raw) * mpp : (ahm - y_raw)) :
			       (px ? y_raw * mpp : y_raw);
			oa_geom(addition_ID, hl)
			translate([x0+x_mm, y0+y_mm, trans-ff])
			place_addition_v2(0, h_mm, "text", top_sl, top_sl_mm, bot_sl, 0, lft_sl, rgt_sl, (px ? r[7]*mpp : r[7]), other, surface);

		} else if (r[1] == "svg") {
			// r[2]=height, r[3]=width, r[4]=depth (negative=cut, positive=raise), r[13]=sp
			sp = r[13];
			h_mm = px ? r[2] * mpp : r[2]; w_mm = px ? r[3] * mpp : r[3];
			top_sl = (len(sp) >= 2) ? sp[1] : 0;
			top_sl_mm = px ? top_sl * mpp : top_sl;
			other  = (len(sp) >= 1) ? sp[0] : undef;
			y_mm = (starting_corner_for_screen_measurements == "upper-left" && where == "screen") ?
			       (px ? (shp - y_raw) * mpp : (ahm - y_raw)) :
			       (px ? y_raw * mpp : y_raw);
			oa_geom(addition_ID, hl)
			translate([x0+x_mm, y0+y_mm, trans-ff])
			place_addition_v2(w_mm, h_mm, "svg", top_sl, top_sl_mm, 0, 0, 0, 0, (px ? r[4]*mpp : r[4]), other);
		} else if (r[7] > 0) {
			// Standard opening shape with positive cb — extrude solid upward from surface.
			// Geometry: main body (full width, no chamfer) + inward-chamfer cap at top edge.
			// cut() narrows from bottom to top, so rotate([180,0,0]) gives wide-at-base,
			// narrow-at-top — the inward bevel shape we need.
			es = r[12];
			sp_b = r[13];
			rot_b = (len(sp_b) > 0 && is_num(sp_b[0])) ? sp_b[0] : 0;
			anchor   = ((r[8] == "C" || r[8] == "c")) ? "c" : undef;
			h_mm_b   = px ? r[2] * mpp : r[2];
			w_mm_b   = px ? (r[1] == "c" ? 0 : r[3]) * mpp : (r[1] == "c" ? 0 : r[3]);
			dep_b    = px ? r[7] * mpp : r[7];
			c_r_b    = (w_mm_b > 0 && h_mm_b > 0) ? min(r[4], min(w_mm_b, h_mm_b)/2) : r[4];
			top_sl_b = is_laser_cut ? 90 : v2_slope(es, 0, r[1]);
			bot_sl_b = is_laser_cut ? 90 : v2_slope(es, 1, r[1]);
			lft_sl_b = is_laser_cut ? 90 : v2_slope(es, 2, r[1]);
			rgt_sl_b = is_laser_cut ? 90 : v2_slope(es, 3, r[1]);
			ec_b     = (where == "screen" && !on_keyguard_top) ? cec : kec;
			has_ch_b = ec_b > 0 && dep_b > ec_b;
			main_dep_b = has_ch_b ? dep_b - ec_b : dep_b;
			y_mm = (starting_corner_for_screen_measurements == "upper-left" && where == "screen") ?
			       (px ? (shp - y_raw) * mpp : (ahm - y_raw)) :
			       (px ? y_raw * mpp : y_raw);
			if (is_3d_printed && h_mm_b > 0) {
				oa_geom(addition_ID, hl)
				place_emboss_v2(r[1], anchor, x0+x_mm, y0+y_mm, trans, rot_b,
				                w_mm_b, h_mm_b, dep_b, main_dep_b,
				                top_sl_b, bot_sl_b, lft_sl_b, rgt_sl_b,
				                c_r_b, has_ch_b, ec_b);
			}
		}
	}
}

// V2 version of apply_flex_height_shapes.
// Iterates over the case_additions vector and applies (or subtracts) shapes
// that have an explicit thickness (flex-height shapes).
// @param c_a     Case additions vector (V2 format)
// @param is_sub  false = add positive shapes; true = subtract negative shapes
module apply_flex_height_shapes_v2(c_a, is_sub, hl=false, grow=0) {
	if (len(c_a) > 0) {
		for(i = [0 : len(c_a)-1]) {
			p = v2_parse_addition(c_a[i]);
			addition_ID            = p[0];
			addition_shape         = p[1];
			addition_height        = is_sub ? p[2]+ff : p[2];
			addition_width         = is_sub ? p[3]+ff : p[3];
			addition_corner_radius = p[4];
			addition_x             = p[5];
			addition_y             = p[6];
			addition_thickness     = (is_laser_cut && generate=="first layer for SVG/DXF file") ? 0
			                       : is_sub ? p[7]+ff : p[7];
			addition_trim_above    = p[8];
			addition_trim_below    = p[9];
			addition_trim_to_right = p[10];
			addition_trim_to_left  = p[11];

			is_sub_shape   = p[12];
			is_unsupported = addition_shape == "rr" || addition_shape == "crr";
			if (is_unsupported) {
				echo(str("WARNING: V2 case_additions shape '", addition_shape, "' not supported; use r1-4 instead (ID=", addition_ID, ")"));
			} else if (addition_thickness > 0 && is_sub == is_sub_shape) {
				oa_geom(addition_ID, hl)
				translate([0, 0, is_sub ? -kt/2-ff : -kt/2])
				linear_extrude(height=addition_thickness+grow)
				// grow: keyguard_underside_trim() spreads and raises the cut slightly (see there)
				if (grow == 0) build_trimmed_addition(addition_x, addition_y, addition_width, addition_height, addition_shape, addition_trim_above, addition_trim_below, addition_trim_to_right, addition_trim_to_left, addition_corner_radius);
				else offset(delta=grow) build_trimmed_addition(addition_x, addition_y, addition_width, addition_height, addition_shape, addition_trim_above, addition_trim_below, addition_trim_to_right, addition_trim_to_left, addition_corner_radius);
			}
		}
	}
}

// V2 version of add_case_full_height_shapes.
// Iterates over the case_additions vector and adds (or subtracts) full-height
// 2D shapes extruded through the entire keyguard thickness.
// @param c_a   Case additions vector (V2 format)
// @param type  "add" or "sub"
module add_case_full_height_shapes_v2(c_a, type, hl=false) {
	x0 = (generate_keyguard) ? kx0 : case_x0;
	y0 = (generate_keyguard) ? ky0 : case_y0;

	for(i = [0 : len(c_a)-1]) {
		p = v2_parse_addition(c_a[i]);
		addition_ID            = p[0];
		addition_shape         = p[1];
		addition_height        = p[2];
		addition_width         = p[3];
		addition_corner_radius = p[4];
		addition_x             = p[5];
		addition_y             = p[6];
		addition_thickness     = p[7];
		addition_trim_above    = p[8];
		addition_trim_below    = p[9];
		addition_trim_to_right = p[10];
		addition_trim_to_left  = p[11];
		is_sub_shape           = p[12];

		is_unsupported = addition_shape == "rr" || addition_shape == "crr";
		if (is_unsupported) {
			echo(str("WARNING: V2 case_additions shape '", addition_shape, "' not supported; use r1-4 instead (ID=", addition_ID, ")"));
		} else if (addition_thickness == 0 && addition_shape != undef) {
			if (type == "add" && !is_sub_shape) {
				oa_geom(addition_ID, hl)
				difference() {
					translate([x0+addition_x, y0+addition_y])
					build_addition(addition_width, addition_height, addition_shape, addition_corner_radius);
					if (addition_trim_below > -999) { translate([0,-kh+addition_trim_below]) square([kw*2,kh*2],center=true); }
					if (addition_trim_above > -999) { translate([0, kh+addition_trim_above]) square([kw*2,kh*2],center=true); }
					if (addition_trim_to_right > -999) { translate([addition_trim_to_right,0]) square([kw*2,kh*2],center=true); }
					if (addition_trim_to_left  > -999) { translate([-kw+addition_trim_to_left,0]) square([kw*2,kh*2],center=true); }
				}
			}
			if (type == "sub" && is_sub_shape) {
				oa_geom(addition_ID, hl)
				translate([x0+addition_x, y0+addition_y])
				build_addition(addition_width, addition_height, addition_shape, addition_corner_radius);
			}
		}
	}
}

// V2 version of add_manual_mount_pedestals.
// Iterates over the case_additions vector and places ped1-4 mount pedestals.
// @param c_a    Case additions vector (V2 format)
// @param depth  Surface-z thickness in mm: pedestals sit on top of the slab at z = depth/2.
//               Defaults to kt for the standard keyguard call site. When called from
//               keyguard_frame(), pass keyguard_frame_thickness so pedestals sit on the
//               frame surface rather than at kt/2 (which is below the frame top when
//               kt != keyguard_frame_thickness).
module add_manual_mount_pedestals_v2(c_a, depth=kt, hl=false) {
	x0 = (generate_keyguard) ? kx0 : case_x0;
	y0 = (generate_keyguard) ? ky0 : case_y0;
	pz = depth/2;

	for(i = [0 : len(c_a)-1]) {
		p = v2_parse_addition(c_a[i]);
		addition_ID    = p[0];
		addition_shape = p[1];
		addition_x     = p[5];
		addition_y     = p[6];
		addition_corner_radius = p[4];
		s = addition_shape;
		shape = ((s=="rr1" || s=="rr2" || s=="rr3" || s=="rr4") && addition_corner_radius==0) ? "r" : s;

		oa_geom(addition_ID, hl)
		translate([addition_x, addition_y])
		if (shape == "ped1") {
			translate([x0, y0-manual_pedestal_edge_inset, pz]) rotate([0,0,-90])
			linear_extrude(height=pedestal_height, scale=pedestal_taper) square([pedestal_base_size, vertical_pedestal_width], center=true);
		} else if (shape == "ped2") {
			translate([x0-manual_pedestal_edge_inset, y0, pz]) rotate([0,0,0])
			linear_extrude(height=pedestal_height, scale=pedestal_taper) square([pedestal_base_size, horizontal_pedestal_width], center=true);
		} else if (shape == "ped3") {
			translate([x0, y0+manual_pedestal_edge_inset, pz]) rotate([0,0,-90])
			linear_extrude(height=pedestal_height, scale=pedestal_taper) square([pedestal_base_size, vertical_pedestal_width], center=true);
		} else if (shape == "ped4") {
			translate([x0+manual_pedestal_edge_inset, y0, pz]) rotate([0,0,0])
			linear_extrude(height=pedestal_height, scale=pedestal_taper) square([pedestal_base_size, horizontal_pedestal_width], center=true);
		}
	}
}

// V2 version of cut_manual_mount_pedestal_slots.
// Iterates over the case_additions vector and cuts wedge grooves for ped1-4.
// @param c_a  Case additions vector (V2 format)
module cut_manual_mount_pedestal_slots_v2(c_a, hl=false) {
	x0 = (generate_keyguard) ? kx0 : case_x0;
	y0 = (generate_keyguard) ? ky0 : case_y0;

	for(i = [0 : len(c_a)-1]) {
		p = v2_parse_addition(c_a[i]);
		addition_ID    = p[0];
		addition_shape = p[1];
		addition_x     = p[5];
		addition_y     = p[6];
		addition_corner_radius = p[4];
		s = addition_shape;
		shape = ((s=="rr1" || s=="rr2" || s=="rr3" || s=="rr4") && addition_corner_radius==0) ? "r" : s;

		oa_geom(addition_ID, hl)
		translate([x0+addition_x, y0+addition_y])
		if (shape == "ped1") {
			translate([vertical_slot_width/2, -manual_pedestal_slot_inset-kec, vertical_offset]) rotate([90,0,-90])
			linear_extrude(height=vertical_slot_width) polygon(points=[[0,0],[groove_slot_width,0],[groove_slot_width+groove_slant,groove_depth],[groove_slant,groove_depth]]);
		} else if (shape == "ped3") {
			translate([-vertical_slot_width/2, manual_pedestal_slot_inset+kec, vertical_offset]) rotate([90,0,90])
			linear_extrude(height=vertical_slot_width) polygon(points=[[0,0],[groove_slot_width,0],[groove_slot_width+groove_slant,groove_depth],[groove_slant,groove_depth]]);
		} else if (shape == "ped2") {
			translate([-kec-manual_pedestal_slot_inset, -horizontal_slot_width/2, vertical_offset]) rotate([90,0,180])
			linear_extrude(height=horizontal_slot_width) polygon(points=[[0,0],[groove_slot_width,0],[groove_slot_width+groove_slant,groove_depth],[groove_slant,groove_depth]]);
		} else if (shape == "ped4") {
			translate([kec+manual_pedestal_slot_inset, horizontal_slot_width/2, vertical_offset]) rotate([90,0,0])
			linear_extrude(height=horizontal_slot_width) polygon(points=[[0,0],[groove_slot_width,0],[groove_slot_width+groove_slant,groove_depth],[groove_slant,groove_depth]]);
		}
	}
}

// =============================================================================
// END V2 OPENINGS-FILE SUPPORT
// =============================================================================

// Iterates over the case_openings vector and cuts each opening at the correct
// position relative to the case-opening coordinate origin. Rows whose ID is
// "#" are cut normally; the optional hl flag (set by render_oa_highlights)
// re-runs the module to emit translucent overlays for those rows.
// @param c_o    Case openings vector (rows of opening definitions)
// @param depth  Cut depth in mm; pass 0 for 2D laser-cut output
// @param hl     false = cut as normal (default); true = emit overlays only for ID == "#"
module cut_case_openings(c_o,depth,hl=false){

	for(i = [0 : len(c_o)-1]){
		opening = c_o[i]; //0:ID, 1:x, 2:y, 3:width,  4:height, 5:shape, 6:top slope, 7:bottom slope, 8:left slope, 9:right slope, 10:corner_radius, 11:other
		opening_ID = opening[0];
		opening_x = opening[1];
		opening_y = opening[2];
		opening_width = opening[3];
		opening_height = opening[4];
		opening_shape = opening[5];
		opening_top_slope = (is_laser_cut || (opening[6]==0 && opening_shape!="svg" && opening_shape!="ridge" && opening_shape!="ttext" && opening_shape!="btext")) ? 90 : opening[6];
		opening_bottom_slope = (is_laser_cut || (opening[7]==0 && opening_shape!="svg" && opening_shape!="ridge" && opening_shape!="ttext" && opening_shape!="btext")) ? 90 : opening[7];
		opening_left_slope = (is_laser_cut || (opening[8]==0 && opening_shape!="svg" && opening_shape!="ridge" && opening_shape!="ttext" && opening_shape!="btext")) ? 90 : opening[8];
		opening_right_slope = (is_laser_cut || (opening[9]==0 && opening_shape!="svg" && opening_shape!="ridge" && opening_shape!="ttext" && opening_shape!="btext")) ? 90 : opening[9];
		opening_corner_radius = opening[10];
		opening_other = opening[11];

		o_c_r = (opening_width>0 && opening_height>0) ? min(opening_corner_radius,min(opening_width,opening_height)/2) : opening_corner_radius;

		has_invalid_dims = (opening_width < 0 || opening_height < 0)
		                && opening_shape != "ridge" && opening_shape != "ttext"
		                && opening_shape != "btext" && opening_shape != "svg";
		if (has_invalid_dims) {
			echo(str("WARNING: case_openings entry '", opening_ID,
			         "' has negative dimensions (width=", opening_width,
			         "mm, height=", opening_height, "mm) — skipping."));
		}
		if (!has_invalid_dims) {
			if(depth>0){
				oa_geom(opening_ID, hl)
				translate([cox0+opening_x,coy0+opening_y,0])
				cut_opening(opening_width, opening_height, opening_shape, opening_top_slope, opening_bottom_slope, opening_left_slope, opening_right_slope, o_c_r, opening_other,depth, "keyguard");
			}
			else{
				oa_geom(opening_ID, hl)
				translate([cox0+opening_x,coy0+opening_y,0])
				cut_opening_2d(opening_width, opening_height, opening_shape, opening_top_slope,  o_c_r);
			}
		} // end if (!has_invalid_dims)
	}

}

// Iterates over the tablet_openings vector and cuts each opening at the
// correct position relative to the tablet coordinate origin, applying the
// current orientation rotation. Rows whose ID is "#" are cut normally; the
// optional hl flag (set by render_oa_highlights) re-runs the module to emit
// translucent overlays for those rows.
// @param t_o    Tablet openings vector (rows of opening definitions)
// @param depth  Cut depth in mm
// @param hl     false = cut as normal (default); true = emit overlays only for ID == "#"
module cut_tablet_openings(t_o,depth,hl=false){

	for(i = [0 : len(t_o)-1]){
		opening = t_o[i]; //0:ID, 1:x, 2:y, 3:width,  4:height, 5:shape, 6:top slope, 7:bottom slope, 8:left slope, 9:right slope, 10:corner_radius, 11:other
		
		opening_ID = opening[0];
		opening_x = opening[1];
		opening_y = opening[2];
		opening_width = opening[3];
		opening_height = opening[4];
		opening_shape = opening[5];
		opening_top_slope = (opening[6]==0 || is_laser_cut) ? 90 : opening[6];
		opening_bottom_slope = (opening[7]==0 || is_laser_cut) ? 90 : opening[7];
		opening_left_slope = (opening[8]==0 || is_laser_cut) ? 90 : opening[8];
		opening_right_slope = (opening[9]==0 || is_laser_cut) ? 90 : opening[9];
		opening_corner_radius = opening[10];
		opening_other = opening[11];
		
		o_c_r = (opening_width>0 && opening_height>0) ? min(opening_corner_radius,min(opening_width,opening_height)/2) : opening_corner_radius;

		has_invalid_dims = (opening_width < 0 || opening_height < 0)
		                && opening_shape != "ridge" && opening_shape != "ttext"
		                && opening_shape != "btext" && opening_shape != "svg";
		if (has_invalid_dims) {
			echo(str("WARNING: tablet_openings entry '", opening_ID,
			         "' has negative dimensions (width=", opening_width,
			         "mm, height=", opening_height, "mm) — skipping."));
		}
		if (!has_invalid_dims) {
			trans = (is_landscape) ? [tx0+opening_x,ty0+opening_y,0] : [tx0+opening_y,-ty0-opening_x,0];
			oa_geom(opening_ID, hl)
			translate(trans)
			cut_opening(opening_width, opening_height, opening_shape, opening_top_slope, opening_bottom_slope, opening_left_slope, opening_right_slope, o_c_r, opening_other,depth, "tablet");
		} // end if (!has_invalid_dims)
	}
}
// Iterates over the ambient-light-sensor openings vector and cuts each opening at
// the correct tablet-relative position, respecting the current orientation.
// @param a_o    ALS openings vector (V2 14-column format rows)
// @param depth  Cut depth in mm
// @param hl     false = cut as normal (default); true = emit overlays only for ID == "#"
module cut_als_openings(a_o,depth,hl=false){

	for(i = [0 : len(a_o)-1]){
		r = a_o[i]; // V2: 0:ID, 1:shape, 2:height, 3:width, 4:corner, 5:x, 6:y, 7:cb, 8:anchor, 9:surface, 10:length, 11:thickness, 12:[es], 13:[sp]

		opening_ID     = r[0];
		opening_shape  = r[1];
		opening_height = r[2];
		opening_width  = r[3];
		opening_corner = r[4];
		opening_x      = r[5];
		opening_y      = r[6];
		es             = r[12];

		top_sl = v2_slope(es, 0, opening_shape);
		bot_sl = v2_slope(es, 1, opening_shape);
		lft_sl = v2_slope(es, 2, opening_shape);
		rgt_sl = v2_slope(es, 3, opening_shape);

		trans = (is_landscape) ? [tx0+opening_x, ty0+opening_y, 0] : [tx0+opening_y, -ty0-opening_x, 0];
		oa_geom(opening_ID, hl)
		translate(trans)
		cut_opening(opening_width, opening_height, opening_shape, top_sl, bot_sl, lft_sl, rgt_sl, opening_corner, undef, depth, "tablet");
	}
}

// Translates to position then cuts with hole_cutter (normal) or hole_cutter_3 +
// 180° rotation (flipped), depending on the flip flag. Centralises the
// flip/non-flip branch that would otherwise be repeated for every shape in
// cut_opening.
// @param tx           X translation
// @param ty           Y translation
// @param tz           Z translation
// @param w            Cut width in mm
// @param h            Cut height in mm
// @param ts           Top-edge slope angle in degrees
// @param bs           Bottom-edge slope angle in degrees
// @param ls           Left-edge slope angle in degrees
// @param rs           Right-edge slope angle in degrees
// @param cr           Corner radius in mm
// @param dep          Cut depth in mm
// @param flip         true = rotate 180° and cut from bottom surface (chamfer lands at cut face); false = cut from top
// @param edge_chamfer Chamfer depth forwarded to hole_cutter (defaults to cec)
module cut_hole(tx, ty, tz, w, h, ts, bs, ls, rs, cr, dep, flip, edge_chamfer=cec, rotation=0){
	translate([tx, ty, tz]){
		if (flip){
			rotate([0,180,0])
			rotate([0,0,rotation])
			hole_cutter(w, h, ts, bs, ls, rs, cr, dep, edge_chamfer);
		}
		else{
			rotate([0,0,rotation])
			hole_cutter(w, h, ts, bs, ls, rs, cr, dep, edge_chamfer);
		}
	}
}

// Dispatches to the correct 3D cutting geometry for a single opening based on its
// shape code, slope parameters, and depth offset. Handles all built-in shape types
// (r, cr, c, lc, hd, lhd, rr, crr, oa1-4, svg, ttext/btext, ridges, etc.).
// @param cut_width     Opening width in mm
// @param cut_height    Opening height in mm
// @param shape         Shape code string (e.g. "r", "c", "rr", "oa1", "svg")
// @param top_slope     Top-edge slope angle in degrees
// @param bottom_slope  Bottom-edge slope angle in degrees
// @param left_slope    Left-edge slope angle in degrees
// @param right_slope   Right-edge slope angle in degrees
// @param corner_radius Corner radius in mm
// @param other         Numeric depth override or text string (shape-dependent)
// @param depth         Full cut depth in mm
// @param type          Coordinate context: "screen", "keyguard", or "tablet"
// V1-shape-code adapter for cut_opening_v2. Translates a V1 shape string
// (r/rr/cr/crr/c/lc/hd/lhd/oa1-4/ttext/btext/svg) into the V2 form
// (shape + anchor + surface + corner) and forwards to the V2-native
// cut_opening_v2 dispatcher. Called from V1 row dispatchers
// (cut_screen_openings, cut_case_openings, cut_tablet_openings,
// cut_als_openings) and by legacy code paths. When V1 O&A support is
// dropped this adapter is one of the few modules that can be deleted
// outright.
module cut_opening(cut_width, cut_height, shape, top_slope, bottom_slope, left_slope, right_slope, corner_radius, other, depth, type, rotation=0){
	anchor  = (shape=="cr" || shape=="crr" || shape=="c" || shape=="hd") ? "c" : undef;
	surface = (shape=="btext") ? "b" : undef;
	v2_shape =
		(shape=="r" || shape=="rr" || shape=="cr" || shape=="crr") ? "r" :
		(shape=="c" || shape=="lc")                                 ? "c" :
		(shape=="hd" || shape=="lhd")                               ? "hd" :
		(shape=="ttext" || shape=="btext")                          ? "text" :
		shape; // oa1-4, svg pass through
	cut_opening_v2(cut_width, cut_height, v2_shape, anchor, surface, top_slope, bottom_slope, left_slope, right_slope, corner_radius, other, depth, type, rotation);
}


// V2-native opening cutter. Dispatches on the V2 shape vocabulary plus anchor,
// surface, and corner parameters carried as their own arguments rather than
// encoded into the shape string. The single "r" branch covers V1 r/cr/rr/crr;
// the "c" branch covers V1 c/lc; "hd" covers hd/lhd; "text" carries surface
// to choose top-face vs bottom-face engraving. Every built-in feature that
// has been migrated calls this module directly; the V1 cut_opening above is
// a thin V1→V2 adapter retained for V1 O&A row dispatchers.
// @param cut_width     Opening width in mm
// @param cut_height    Opening height in mm
// @param shape         V2 shape name: "r", "c", "hd", "oa1-4", "text", "svg"
// @param anchor        undef/"L"/"l" (anchored at left, default) or "C"/"c" (centred)
// @param surface       "T"/"t" (top, default) or "B"/"b" (bottom; "text" only)
// @param top_slope     Top-edge slope angle in degrees
// @param bottom_slope  Bottom-edge slope angle in degrees
// @param left_slope    Left-edge slope angle in degrees
// @param right_slope   Right-edge slope angle in degrees
// @param corner        Corner radius in mm (also outer-arc radius for "oa1-4")
// @param other         Special parameter (text string, SVG filename, depth offset…)
// @param depth         Cut depth in mm; 0 selects laser-cut 2D output
// @param type          Region: "screen", "case", "keyguard", or "tablet"
// @param rotation      Z-rotation of the cut in degrees (default 0)
// Through-bore extender added alongside the chamfered cutter for screen-region
// 3D-printed through-cuts. Lives in the cut's BODY xy footprint (NOT the
// chamfer-widened footprint), spans z = [-kt/2 - overshoot, kt/2 + overshoot]
// so it pokes past both keyguard faces into empty space. Combined with the
// original chamfered cutter (still cuts at the keyguard top edge), this
// produces a clean rectangular through-bore in the body footprint with no
// flat face coincident with the keyguard at z = ±kt/2. The chamfer's sloped
// bevel in the ring outside the body footprint is preserved because the
// extender doesn't reach there. CGAL: final boolean unchanged (extender's
// removed volume in body xy is a superset of the original body cutter's
// volume in that xy). Manifold: clean boundary faces well away from any
// near-coincident plane.
// @param w       Body width in mm (= bottom-face width of body cutter)
// @param h       Body height in mm (= bottom-face height of body cutter)
// @param radius  Corner radius in mm (matches body)
// @param ts/bs/ls/rs  Per-edge slopes (default 90 = vertical). For undercut
//        edges (offset eo = th1*tan(90-s) < 0) the body cutter's TOP face is
//        INSIDE the bottom by |eo|, so the body's slope wall projects into
//        the design footprint. A straight prism at design width would clip
//        through that wall (the TC5 gouge). Pulling the extender's edge
//        inward by |eo| on those edges keeps the prism inside the slope wall
//        at every z, preserving the undercut. Positive-slope edges are
//        unchanged (their body top is OUTWARD from design, so the extender
//        at design width fits inside the body's projection as before).
// @param th1   Body cutter z thickness in mm (depth - region_chamfer + 2*ff);
//        equals the body's hull height, used to size the per-edge offset.
//        Default 0 = no inset (back-compat for callers that pass all-90).
module screen_through_cut_extender(w, h, radius,
                                    ts=90, bs=90, ls=90, rs=90,
                                    th1=0){
	function inset(s) = let(eo = th1 * tan(90 - s)) (eo < 0) ? -eo : 0;
	dl = inset(ls);
	dr = inset(rs);
	dt = inset(ts);
	db = inset(bs);
	nw = w - dl - dr;
	nh = h - dt - db;
	if (nw > 0 && nh > 0){
		translate([(dl - dr)/2, (db - dt)/2, 0])
		linear_extrude(kt + 2*screen_through_cut_overlap, center=true)
		rounded_rect(nw, nh, min(radius, min(nw, nh)/2));
	}
}

module cut_opening_v2(cut_width, cut_height, shape, anchor, surface, top_slope, bottom_slope, left_slope, right_slope, corner, other, depth, type, rotation=0){

	other_number = is_num(other);
	other_pos = other_number && other>=0;
	other_neg = other_number && other<0;

	// Region chamfer: screen area uses cell_edge_chamfer (cec), case/keyguard
	// and tablet regions use keyguard_edge_chamfer (kec). "keyguard_cell" positions like
	// "keyguard" (cells/bars cut THROUGH the frame) but is a screen feature, so it keeps
	// the cell chamfer (cec).
	region_chamfer = (type=="screen" || type=="keyguard_cell") ? cec : kec;

	offset = (is_3d_printed && other_number && other_pos && type=="screen")                              ? depth - other :
	         (is_3d_printed && other_number && other_pos && (type=="keyguard"||type=="keyguard_cell")) ? (depth - other)/2 :
	         (is_3d_printed && other_number && other_neg && type=="screen")                              ? -depth-other :
	         (is_3d_printed && other_number && other_neg && (type=="keyguard"||type=="keyguard_cell")) ? -(depth+other)/2 :
	         0;
	dep  = (is_3d_printed && other_number && other_pos) ? other :
	       (is_3d_printed && other_number && other_neg) ? -other :
	       depth;
	flip = (other_number && other_neg) ? true : false;
	trans = (type=="screen") ? -sat/2 - kt/2 + sat + offset/2 : offset;

	// Centred-vs-L-anchor offset to feed to cut_hole. "C"/"c" anchors at the
	// translate origin; anything else (undef/"L"/"l") anchors at the lower-left
	// corner — the V1 rr/cr distinction is now just (anchor != "c").
	is_c = (anchor == "C" || anchor == "c");

	// Screen-region through-cut extender. For canonical depth=sat downward
	// through-cuts (3D-printed, no depth override, not flipped), add a
	// straight prism in the body's xy footprint spanning past both keyguard
	// faces. This eliminates the near-coincident plane at z = ±kt/2 (~2*ff
	// overlap) that Manifold mishandles for small cutters. The chamfered
	// cutter from cut_hole is kept intact so the chamfer continues to bevel
	// the top edge in the ring outside the body footprint.
	//
	// Sloped base edges (cut_hole builds a tapered hull()) are included.
	// An earlier all-90 gate excluded them on a hunch that the extender
	// would tip a known WASM convex_hull_3 warning into a hard crash, but
	// re-testing on 2026-05-15 showed sloped+extender renders cleanly in
	// current openscad-wasm, and the all-90 gate was excluding the bulk of
	// real clinician designs (cell_edge_slope=60 is the dominant pattern).
	// Screen-region 3D cells were the original case. Tablet-region cuts
	// (home button, camera, ALS) hit the same Manifold near-coincident-plane
	// sliver — visible on the home/camera openings in the laser-cut 3D
	// preview — so extend those too, in both 3D and laser-cut solid renders.
	// Excluded for "first layer for SVG/DXF file": that output is pure 2D,
	// and injecting a linear_extrude prism would corrupt the exported SVG.
	//
	// Native/CGAL gate (extend_through_cuts="no", the default): the extender is
	// a strict CGAL no-op for FLAT (all-90) through-cuts — their vertical body
	// cutter already spans the full thickness — so it is skipped to keep native
	// renders fast (the speedup f4a6501 was after). A SLOPED through-cut's body
	// is a tapered hull() that stops short of the far face; without the extender
	// CGAL faithfully keeps the leftover floor, turning a cut=0 through-hole into
	// a blind pocket (the TC54 regression). So sloped cuts (!all_90) keep the
	// extender even natively. The web app still passes extend_through_cuts="yes"
	// to also fix the Manifold thin-floor membrane on flat cuts.
	//
	// HIGHLIGHT-ONLY PASS: skipped. The extender is a cutting aid — it exists so
	// the cut punches clean through the faces — and it is screen_through_cut_overlap
	// (2 mm) longer than the part at each end for that reason. In the web app's
	// highlights pass nothing is being cut: the same shapes are emitted purely to
	// be painted pink over the keyguard, so the overlap has no job to do and shows
	// as a pink bar standing proud of both faces, hiding the chamfer or slope the
	// clinician opened the marker to look at. Suppressing it here changes the
	// marker only — every real cut still gets its extender, because that pass runs
	// with only_oa_highlights=="no". (Native preview draws highlights in the SAME
	// pass as the keyguard, so this does not reach OpenSCAD's own display; that is
	// a display nicety there and not worth threading a flag down for.)
	all_90 = (top_slope == 90) && (bottom_slope == 90) && (left_slope == 90) && (right_slope == 90);
	want_extender = (extend_through_cuts == "yes" || !all_90)
	                && ((type == "screen" && is_3d_printed) ||
	                    (type == "tablet" && generate != "first layer for SVG/DXF file"))
	                && only_oa_highlights != "yes"
	                && !other_number && !flip;

	// Body cutter z thickness — matches hole_cutter's `cut()` body span (depth -
	// edge_chamfer + 2*ff). Used to size the extender's per-edge undercut inset
	// so it tracks the body cutter's narrow (top) face on negative slopes.
	body_th = max(0, dep - region_chamfer + 2*ff);

	if (shape == "r"){
		if (cut_width > 0 && cut_height > 0){
			tx = is_c ? 0 : cut_width/2;
			ty = is_c ? 0 : cut_height/2;
			cut_hole(tx, ty, trans, cut_width, cut_height, top_slope, bottom_slope, left_slope, right_slope, corner, dep, flip, region_chamfer, rotation);
			if (want_extender){
				translate([tx, ty, 0])
				rotate([0, 0, rotation])
				screen_through_cut_extender(cut_width, cut_height, corner,
					ts=top_slope, bs=bottom_slope, ls=left_slope, rs=right_slope, th1=body_th);
			}
		}
	}
	else if (shape == "c"){
		if (cut_height > 0){
			tx = is_c ? 0 : cut_height/2;
			ty = tx;
			if (is_3d_printed){
				cut_hole(tx, ty, trans, cut_height, cut_height, top_slope, bottom_slope, left_slope, right_slope, cut_height/2, dep, flip, region_chamfer, rotation);
				if (want_extender){
					translate([tx, ty, 0])
					screen_through_cut_extender(cut_height, cut_height, cut_height/2,
						ts=top_slope, bs=bottom_slope, ls=left_slope, rs=right_slope, th1=body_th);
				}
			}
			else{
				// Laser-cut path: inflate diameter to clear acrylic for sloped sensor wells.
				aoa = sat_incl_acrylic/tan(top_slope);
				translate([tx, ty, 0])
				hole_cutter(cut_height+aoa*2, cut_height+aoa*2, 90,90,90,90, (cut_height+aoa*2)/2, dep);
				if (want_extender){
					translate([tx, ty, 0])
					screen_through_cut_extender(cut_height+aoa*2, cut_height+aoa*2, (cut_height+aoa*2)/2);
				}
			}
		}
	}
	else if (shape == "hd"){
		if (cut_width > 0 && cut_height > 0){
			tx = is_c ? 0 : cut_width/2;
			ty = is_c ? 0 : cut_height/2;
			m  = min(cut_width, cut_height);
			cut_hole(tx, ty, trans, cut_width, cut_height, top_slope, bottom_slope, left_slope, right_slope, m/2, dep, flip, region_chamfer, rotation);
			if (want_extender){
				translate([tx, ty, 0])
				rotate([0, 0, rotation])
				screen_through_cut_extender(cut_width, cut_height, m/2,
					ts=top_slope, bs=bottom_slope, ls=left_slope, rs=right_slope, th1=body_th);
			}
		}
	}
	else if (shape == "oa1"){
		if (corner > 0){
			translate([-corner, -corner, trans])
			create_cutting_tool(0, corner*2, dep+0.05, top_slope, "oa", region_chamfer);
		}
	}
	else if (shape == "oa2"){
		if (corner > 0){
			translate([-corner, corner, trans])
			create_cutting_tool(-90, corner*2, dep+0.05, top_slope, "oa", region_chamfer);
		}
	}
	else if (shape == "oa3"){
		if (corner > 0){
			translate([corner, corner, trans])
			create_cutting_tool(180, corner*2, dep+0.05, top_slope, "oa", region_chamfer);
		}
	}
	else if (shape == "oa4"){
		if (corner > 0){
			translate([corner, -corner, trans])
			create_cutting_tool(90, corner*2, dep+0.05, top_slope, "oa", region_chamfer);
		}
	}
	else if (shape == "text"){
		// Font style, halign, valign carry as numeric codes in the slope columns —
		// matches the existing cut_opening conventions. v2 surface "b" engraves
		// the bottom face (flipped via rotate 180°); anything else engraves the top.
		f_s   = (bottom_slope==1) ? "Liberation Sans:style=Bold" :
		        (bottom_slope==2) ? "Liberation Sans:style=Italic" :
		        (bottom_slope==3) ? "Liberation Sans:style=Bold Italic" :
		                            "Liberation Sans";
		horiz = (left_slope==1) ? "left" :
		        (left_slope==2) ? "center" :
		        (left_slope==3) ? "right" : "left";
		vert  = (right_slope==1) ? "bottom" :
		        (right_slope==2) ? "baseline" :
		        (right_slope==3) ? "center" :
		        (right_slope==4) ? "top" : "bottom";
		is_btext = (surface == "B" || surface == "b");
		if (cut_height > 0 && corner < 0){
			if (is_btext){
				if (is_3d_printed){
					ttrans = (type=="screen") ? -corner-kt/2-ff : -corner-kt/2;
					translate([0,0,ttrans])
					rotate([0,180,0])
					rotate([0,0,top_slope])
					linear_extrude(height = -corner+ff*2)
					text(str(other), font=f_s, size=cut_height, valign=vert, halign=horiz);
				}
			}
			else{
				ttrans = (type=="screen") ? corner-kt/2+sat-.005 : kt/2+corner;
				translate([0,0,ttrans])
				rotate([0,0,top_slope])
				linear_extrude(height = -corner+.01)
				text(str(other), font=f_s, size=cut_height, valign=vert, halign=horiz);
			}
		}
	}
	else if (shape == "svg" && is_3d_printed){
		if (cut_width > 0 && cut_height > 0 && corner < 0){
			strans = (type=="screen") ? corner-kt/2+sat-ff : kt/2+corner;
			translate([0,0,strans])
			rotate([0,0,-top_slope])
			resize([cut_width, cut_height, -corner+ff*2])
			linear_extrude(height=1)
			offset(delta = .005)
			import(file = other, center=true);
		}
	}
}


// V1-shape-code adapter for cut_opening_2d_v2. Translates a V1 shape string
// into V2 form (shape + anchor + corner) and forwards to the V2-native
// cut_opening_2d_v2 dispatcher. Called from V1 row dispatchers and legacy
// engrave_emboss_instruction code paths.
module cut_opening_2d(cut_width, cut_height, shape, top_slope=0, corner_radius=0, rotation=0){
	anchor = (shape=="cr" || shape=="crr" || shape=="c" || shape=="hd") ? "c" : undef;
	v2_shape =
		(shape=="r" || shape=="rr" || shape=="cr" || shape=="crr") ? "r" :
		(shape=="c" || shape=="lc")                                 ? "c" :
		(shape=="hd" || shape=="lhd")                               ? "hd" :
		shape; // oa1-4 pass through
	cut_opening_2d_v2(cut_width, cut_height, v2_shape, anchor, top_slope, corner_radius, rotation);
}


// V2-native 2D opening cutter for laser-cut keyguard outlines. Dispatches on
// V2 shape + anchor + corner. Counterpart to cut_opening_v2 — V1 cut_opening_2d
// above is a thin adapter retained for V1 O&A row dispatchers.
// @param cut_width     Opening width in mm
// @param cut_height    Opening height in mm
// @param shape         V2 shape: "r", "c", "hd", or "oa1-4"
// @param anchor        undef/"L"/"l" (L-anchored) or "C"/"c" (centred)
// @param top_slope     Top-edge slope angle in degrees (controls acrylic inflation for "c")
// @param corner        Corner radius in mm (also outer-arc radius for "oa1-4")
// @param rotation      Z-rotation of the cut in degrees (default 0)
module cut_opening_2d_v2(cut_width, cut_height, shape, anchor, top_slope=0, corner=0, rotation=0){
	is_c = (anchor == "C" || anchor == "c");

	if (shape == "r"){
		if (cut_width > 0 && cut_height > 0){
			tx = is_c ? 0 : cut_width/2;
			ty = is_c ? 0 : cut_height/2;
			translate([tx, ty])
			rotate([0,0,rotation])
			hole_cutter_2d(cut_width, cut_height, corner);
		}
	}
	else if (shape == "c"){
		if (cut_height > 0){
			// Laser-cut circles inflate by sat_incl_acrylic/tan(top_slope) to clear
			// the acrylic for sloped sensor wells.
			aoa = sat_incl_acrylic/tan(top_slope);
			tx = is_c ? 0 : cut_height/2;
			ty = tx;
			translate([tx, ty])
			rotate([0,0,rotation])
			hole_cutter_2d(cut_height+aoa*2, cut_height+aoa*2, (cut_height+aoa*2)/2);
		}
	}
	else if (shape == "hd"){
		if (cut_width > 0 && cut_height > 0){
			m  = min(cut_width, cut_height);
			tx = is_c ? 0 : cut_width/2;
			ty = is_c ? 0 : cut_height/2;
			translate([tx, ty])
			rotate([0,0,rotation])
			hole_cutter_2d(cut_width, cut_height, m/2);
		}
	}
	else if (shape == "oa1"){
		if (corner > 0){
			translate([-corner, -corner])
			create_cutting_tool_2d(0, corner*2);
		}
	}
	else if (shape == "oa2"){
		if (corner > 0){
			translate([-corner, corner])
			create_cutting_tool_2d(-90, corner*2);
		}
	}
	else if (shape == "oa3"){
		if (corner > 0){
			translate([corner, corner])
			create_cutting_tool_2d(180, corner*2);
		}
	}
	else if (shape == "oa4"){
		if (corner > 0){
			translate([corner, -corner])
			create_cutting_tool_2d(90, corner*2);
		}
	}
}

// Iterates over an additions vector and places bump, ridge, SVG, and text additions
// on the keyguard surface at positions relative to the screen or case coordinate origin.
// @param additions  Vector of addition definitions from screen_openings or case_openings
// @param where      Coordinate context: "screen" or "case"
// @param on_frame  When true with where=="screen", place additions on the keyguard
//                  FRAME (z-base = keyguard_frame_thickness/2) instead of the
//                  recessed screen surface. See adding_plastic_v2 for rationale.
module adding_plastic(additions,where,hl=false,on_frame=false,on_keyguard_top=false){
	for(i = [0 : len(additions)-1]){
		addition = additions[i]; //0:ID, 1:x, 2:y, 3:width,  4:height, 5:shape, 6:top slope, 7:bottom slope, 8:left slope, 9:right slope, 10:corner_radius, 11:other
		
		addition_ID = addition[0];
		addition_x = addition[1];
		addition_y = addition[2];
		addition_width = addition[3];
		addition_height = addition[4];
		addition_shape = addition[5];
		addition_top_slope = addition[6];
		addition_bottom_slope = addition[7];
		addition_left_slope = addition[8];
		addition_right_slope = addition[9];
		addition_corner_radius = addition[10];
		addition_other = addition[11];
		
		x0 = (where=="screen") ? osx0 : cox0;
		y0 = (where=="screen") ? osy0 : coy0;
		
		trans = (where=="screen" && on_frame) ? keyguard_frame_thickness/2 :
		        (where=="screen" && on_keyguard_top) ? kt/2 :
		        (where=="screen") ? -kt/2+sat :
		        (where=="case" && generate=="keyguard") ? kt/2 :
				keyguard_frame_thickness/2;
		
		if (addition_shape == "bump" || addition_shape == "hridge" || addition_shape == "vridge" || addition_shape == "cridge" || addition_shape == "rridge" || addition_shape == "crridge" || addition_shape == "hdridge" || addition_shape == "ridge" || addition_shape == "aridge1" || addition_shape == "aridge2" || addition_shape == "aridge3" || addition_shape == "aridge4" || addition_shape == "svg" || addition_shape == "ttext") {
	
			addition_width_mm = (using_px && where=="screen") ? addition_width * mpp : addition_width;
			addition_height_mm = (using_px && where=="screen") ? addition_height * mpp : addition_height;
			addition_x_mm = (using_px && where=="screen") ? addition_x * mpp : addition_x;
			addition_corner_radius_mm = (using_px && where=="screen") ? addition_corner_radius * mpp : addition_corner_radius;
			addition_top_slope_mm = (using_px && where=="screen") ? addition_top_slope * mpp : addition_top_slope;
			addition_bottom_slope_mm = (using_px && where=="screen") ? addition_bottom_slope * mpp : addition_bottom_slope;

			addition_y_mm = (starting_corner_for_screen_measurements == "upper-left" && where=="screen")
			              ? ((using_px) ? (shp - addition_y) * mpp : (ahm - addition_y))
			              : ((using_px && where=="screen") ? addition_y * mpp : addition_y);
			oa_geom(addition_ID, hl)
			translate([x0+addition_x_mm,y0+addition_y_mm,trans-ff])
			place_addition(addition_width_mm, addition_height_mm, addition_shape, addition_top_slope, addition_top_slope_mm, addition_bottom_slope, addition_bottom_slope_mm, addition_left_slope, addition_right_slope, addition_corner_radius_mm, addition_other);
		}
	}
}

// Builds the 3D solid for a single bump, ridge (hridge/vridge/ridge/aridge/cridge/rridge),
// SVG import, or engraved/embossed text addition.
// @param addition_width    Width of the addition in mm
// @param addition_height   Height of the addition in mm
// @param shape             Shape code string (e.g. "bump", "hridge", "svg", "ttext")
// @param top_slope         Slope angle for the addition top in degrees
// @param top_slope_mm      Ridge height in mm (used by ridge-type shapes)
// @param bottom_slope      Slope angle for the addition bottom in degrees
// @param bottom_slope_mm   Ridge base thickness in mm (used by ridge-type shapes)
// @param left_slope        Left-slope / rotation angle in degrees
// @param right_slope       Right-slope angle in degrees
// @param corner_radius     Corner radius or arc radius in mm
// @param other             Text string or secondary numeric value (shape-dependent)
module place_addition(addition_width, addition_height, shape, top_slope, top_slope_mm, bottom_slope, bottom_slope_mm, left_slope, right_slope, corner_radius, other){
	if (shape=="bump"){
		if(addition_width>0){
			difference(){
				sphere(d=addition_width,$fn=40);
				translate([0,0,-addition_width])
				cube([addition_width*2, addition_width*2,addition_width*2],center=true);
			}
		}
	}
	else if (shape=="hridge"){
		if(addition_width>=1 && bottom_slope_mm>=.1 && top_slope_mm>=.1){
			ridge(addition_width, bottom_slope_mm, top_slope_mm,0);
		}
		else{ echo(str("WARNING: screen_openings/case_openings shape '", shape, "' has invalid dimensions or slopes — skipping.")); }
	}
	else if (shape=="vridge"){
		if(addition_height>=1 && bottom_slope_mm>=.1 && top_slope_mm>=.1){
			ridge(addition_height, bottom_slope_mm, top_slope_mm,90);
		}
		else{ echo(str("WARNING: screen_openings/case_openings shape '", shape, "' has invalid dimensions or slopes — skipping.")); }
	}
	else if (shape=="ridge"){
		if(addition_width>=1 && bottom_slope_mm>=.1 && top_slope_mm>=.1){
			ridge(addition_width, bottom_slope_mm, top_slope_mm,left_slope);
		}
		else{ echo(str("WARNING: screen_openings/case_openings shape '", shape, "' has invalid dimensions or slopes — skipping.")); }
	}
	else if (shape=="aridge1"){
		if(corner_radius>=1 && bottom_slope>=.1 && top_slope>=.1){
			adj = corner_radius;
			translate([-adj,-adj,0])
			rotate([0,0,0])
			aridge(corner_radius, bottom_slope, top_slope);
		}
		else{ echo(str("WARNING: screen_openings/case_openings shape '", shape, "' has invalid dimensions or slopes — skipping.")); }
	}
	else if (shape=="aridge2"){
		if(corner_radius>=1 && bottom_slope>=.1 && top_slope>=.1){
			adj = corner_radius;
			translate([-adj,adj,0])
			rotate([0,0,-90])
			aridge(corner_radius, bottom_slope, top_slope);
		}
		else{ echo(str("WARNING: screen_openings/case_openings shape '", shape, "' has invalid dimensions or slopes — skipping.")); }
	}
	else if (shape=="aridge3"){
		if(corner_radius>=1 && bottom_slope>=.1 && top_slope>=.1){
			adj = corner_radius;
			translate([adj,adj,0])
			rotate([0,0,180])
			aridge(corner_radius, bottom_slope, top_slope);
		}
		else{ echo(str("WARNING: screen_openings/case_openings shape '", shape, "' has invalid dimensions or slopes — skipping.")); }
	}
	else if (shape=="aridge4"){
		if(corner_radius>=1 && bottom_slope>=.1 && top_slope>=.1){
			adj = corner_radius;
			translate([adj,-adj,0])
			rotate([0,0,90])
			aridge(corner_radius, bottom_slope, top_slope);
		}
		else{ echo(str("WARNING: screen_openings/case_openings shape '", shape, "' has invalid dimensions or slopes — skipping.")); }
	}
	else if (shape=="cridge"){
		if(addition_height>=1 && bottom_slope>=.1 && top_slope>=.1){
			translate([0,0,-sata])
			rotate([0,0,left_slope])
			circular_wall(addition_height,bottom_slope_mm,top_slope_mm+sata);
		}
		else{ echo(str("WARNING: screen_openings/case_openings shape '", shape, "' has invalid dimensions or slopes — skipping.")); }
	}
	else if (shape=="rridge"){
		// width/height are the INNER opening dims; rounded_rectangle_wall's `width`
		// param IS the inner width — the wall is built outward from it by thickness
		// on every side, so passing addition_width/_height directly is correct.
		if(addition_height>=1 && bottom_slope>=.1 && top_slope>=.1){
			translate([addition_width/2,addition_height/2,-sata])
			rotate([0,0,left_slope])
			rounded_rectangle_wall(addition_width,addition_height,corner_radius,bottom_slope_mm,top_slope_mm+sata);
		}
		else{ echo(str("WARNING: screen_openings/case_openings shape '", shape, "' has invalid dimensions or slopes — skipping.")); }
	}
	else if (shape=="crridge"){
		// width/height are the INNER opening dims (centre-anchored).
		if(addition_height>=1 && bottom_slope>=.1 && top_slope>=.1){
			translate([0,0,-sata])
			rotate([0,0,left_slope])
			rounded_rectangle_wall(addition_width,addition_height,corner_radius,bottom_slope_mm,top_slope_mm+sata);
		}
		else{ echo(str("WARNING: screen_openings/case_openings shape '", shape, "' has invalid dimensions or slopes — skipping.")); }
	}
	else if (shape=="hdridge"){
		// width/height are the INNER opening dims.
		if(addition_height>=1 && bottom_slope>=.1 && top_slope>=.1){
			translate([addition_width/2,addition_height/2,-sata])
			rotate([0,0,left_slope])
			rounded_rectangle_wall(addition_width,addition_height,min(addition_width,addition_height)/2,bottom_slope_mm,top_slope_mm+sata);
		}
		else{ echo(str("WARNING: screen_openings/case_openings shape '", shape, "' has invalid dimensions or slopes — skipping.")); }
	}
	else if (shape=="svg"){
		if(addition_height>0 && addition_width>0 && corner_radius>0){
			rotate([0,0,-top_slope])
			resize([addition_width,addition_height,corner_radius])
			linear_extrude(height=corner_radius)
			offset(delta = .005)
			import(file = other,center=true);
		}
	}
	else if (shape=="ttext"){
		f_s =
			(bottom_slope==1)? "Liberation Sans:style=Bold"
		  : (bottom_slope==2)? "Liberation Sans:style=Italic"
		  : (bottom_slope==3)? "Liberation Sans:style=Bold Italic"
		  : "Liberation Sans";

		// "left", "center" and "right"
		horiz =
			(left_slope==1)? "left"
		  : (left_slope==2)? "center"
		  : (left_slope==3)? "right"
		  : "left";

		// "top", "center", "baseline" and "bottom"
		vert =
			(right_slope==1)? "bottom"
		  : (right_slope==2)? "baseline"
		  : (right_slope==3)? "center"
		  : (right_slope==4)? "top"
		  : "bottom";

		if(addition_height>0 && corner_radius>0){
			rotate([0,0,top_slope])
			linear_extrude(height=corner_radius)
			text(str(other),font = f_s, size=addition_height,valign=vert,halign=horiz);
		}
	}
}

// V2-independent variant of place_addition(). Parameter names follow V2
// conventions — `cb_mm`/`thickness_mm` describe what these slots actually
// hold (ridge cb height / base thickness in mm), not V1's misleading
// `*_slope_mm` aliases; `rotation` reflects the dominant non-text use as
// a Z-axis rotation angle in the ridge/cridge/rridge/hdridge branches.
//
// The "text" shape overloads four slots as V2 schema strings:
//   bottom_slope  font style: "bold", "italic", "bold italic", or "" (normal)
//   rotation      halign:     "left", "center", "right"
//   right_slope   valign:     "bottom", "baseline", "center", "top"
//   top_slope     direction (Z-rotation in degrees for the text glyphs)
// (the overload is intentional — these positional slots carry shape-specific
// payloads, and V2 OA rows fill them with the appropriate strings/numbers).
//
// @param addition_width    Width of the addition in mm
// @param addition_height   Height of the addition in mm
// @param shape             Shape code string (e.g. "bump", "hridge", "svg", "text")
// @param top_slope         Top slope angle in degrees (or text Z-rotation)
// @param cb_mm             Ridge cb (height above surface) in mm — ridge-family shapes
// @param bottom_slope      Bottom slope angle in degrees (or font-style string for text)
// @param thickness_mm      Ridge base thickness in mm — ridge-family shapes
// @param rotation          Z-rotation in degrees for ridge variants (or halign string for text)
// @param right_slope       Right-slope angle in degrees (or valign string for text)
// @param corner_radius     Corner radius or arc radius in mm, or text depth in mm
// @param other             Text string or secondary numeric value (shape-dependent)
module place_addition_v2(addition_width, addition_height, shape, top_slope, cb_mm, bottom_slope, thickness_mm, rotation, right_slope, corner_radius, other, surface=undef){
	if (shape=="bump"){
		if(addition_width>0){
			difference(){
				sphere(d=addition_width,$fn=40);
				translate([0,0,-addition_width])
				cube([addition_width*2, addition_width*2,addition_width*2],center=true);
			}
		}
	}
	else if (shape=="hridge"){
		if(addition_width>=1 && thickness_mm>=.1 && cb_mm>=.1){
			ridge(addition_width, thickness_mm, cb_mm,0);
		}
		else{ echo(str("WARNING: screen_openings/case_openings shape '", shape, "' has invalid length, cb, or thickness — skipping.")); }
	}
	else if (shape=="vridge"){
		if(addition_height>=1 && thickness_mm>=.1 && cb_mm>=.1){
			ridge(addition_height, thickness_mm, cb_mm,90);
		}
		else{ echo(str("WARNING: screen_openings/case_openings shape '", shape, "' has invalid length, cb, or thickness — skipping.")); }
	}
	else if (shape=="ridge"){
		if(addition_width>=1 && thickness_mm>=.1 && cb_mm>=.1){
			ridge(addition_width, thickness_mm, cb_mm,rotation);
		}
		else{ echo(str("WARNING: screen_openings/case_openings shape '", shape, "' has invalid length, cb, or thickness — skipping.")); }
	}
	else if (shape=="aridge1"){
		if(corner_radius>=1 && bottom_slope>=.1 && top_slope>=.1){
			adj = corner_radius;
			translate([-adj,-adj,0])
			rotate([0,0,0])
			aridge(corner_radius, bottom_slope, top_slope);
		}
		else{ echo(str("WARNING: screen_openings/case_openings shape '", shape, "' has invalid corner_radius or slopes — skipping.")); }
	}
	else if (shape=="aridge2"){
		if(corner_radius>=1 && bottom_slope>=.1 && top_slope>=.1){
			adj = corner_radius;
			translate([-adj,adj,0])
			rotate([0,0,-90])
			aridge(corner_radius, bottom_slope, top_slope);
		}
		else{ echo(str("WARNING: screen_openings/case_openings shape '", shape, "' has invalid corner_radius or slopes — skipping.")); }
	}
	else if (shape=="aridge3"){
		if(corner_radius>=1 && bottom_slope>=.1 && top_slope>=.1){
			adj = corner_radius;
			translate([adj,adj,0])
			rotate([0,0,180])
			aridge(corner_radius, bottom_slope, top_slope);
		}
		else{ echo(str("WARNING: screen_openings/case_openings shape '", shape, "' has invalid corner_radius or slopes — skipping.")); }
	}
	else if (shape=="aridge4"){
		if(corner_radius>=1 && bottom_slope>=.1 && top_slope>=.1){
			adj = corner_radius;
			translate([adj,-adj,0])
			rotate([0,0,90])
			aridge(corner_radius, bottom_slope, top_slope);
		}
		else{ echo(str("WARNING: screen_openings/case_openings shape '", shape, "' has invalid corner_radius or slopes — skipping.")); }
	}
	else if (shape=="cridge"){
		if(addition_height>=1 && bottom_slope>=.1 && top_slope>=.1){
			translate([0,0,-sata])
			rotate([0,0,rotation])
			circular_wall(addition_height,thickness_mm,cb_mm+sata);
		}
		else{ echo(str("WARNING: screen_openings/case_openings shape '", shape, "' has invalid length or slopes — skipping.")); }
	}
	else if (shape=="rridge"){
		// width/height are the INNER opening dims; rounded_rectangle_wall's `width`
		// param IS the inner width — the wall grows outward by `thickness` on every
		// side, so passing addition_width/_height directly is correct.
		if(addition_height>=1 && bottom_slope>=.1 && top_slope>=.1){
			translate([addition_width/2,addition_height/2,-sata])
			rotate([0,0,rotation])
			rounded_rectangle_wall(addition_width,addition_height,corner_radius,thickness_mm,cb_mm+sata);
		}
		else{ echo(str("WARNING: screen_openings/case_openings shape '", shape, "' has invalid dimensions or slopes — skipping.")); }
	}
	else if (shape=="hdridge"){
		// width/height are the INNER opening dims.
		if(addition_height>=1 && bottom_slope>=.1 && top_slope>=.1){
			translate([addition_width/2,addition_height/2,-sata])
			rotate([0,0,rotation])
			rounded_rectangle_wall(addition_width,addition_height,min(addition_width,addition_height)/2,thickness_mm,cb_mm+sata);
		}
		else{ echo(str("WARNING: screen_openings/case_openings shape '", shape, "' has invalid dimensions or slopes — skipping.")); }
	}
	else if (shape=="svg"){
		if(addition_height>0 && addition_width>0 && corner_radius>0){
			rotate([0,0,-top_slope])
			resize([addition_width,addition_height,corner_radius])
			linear_extrude(height=corner_radius)
			offset(delta = .005)
			import(file = other,center=true);
		}
	}
	else if (shape=="text"){
		// V2 form: shape="text" + surface "t"/"b". Currently only top-face emboss
		// (surface != "b") is implemented; bottom-face emboss falls through silently,
		// matching the pre-V2-native behaviour where place_addition_v2 had no "btext"
		// branch. NOTE: this branch repurposes the bottom_slope / rotation /
		// right_slope slots as font-style / halign / valign strings (see module
		// docstring above).
		is_btext = (surface == "B" || surface == "b");
		f_s =
			(bottom_slope=="bold")        ? "Liberation Sans:style=Bold"
		  : (bottom_slope=="italic")      ? "Liberation Sans:style=Italic"
		  : (bottom_slope=="bold italic") ? "Liberation Sans:style=Bold Italic"
		  : "Liberation Sans";

		horiz =
			(rotation=="left")   ? "left"
		  : (rotation=="center") ? "center"
		  : (rotation=="right")  ? "right"
		  : "left";

		vert =
			(right_slope=="bottom")   ? "bottom"
		  : (right_slope=="baseline") ? "baseline"
		  : (right_slope=="center")   ? "center"
		  : (right_slope=="top")      ? "top"
		  : "bottom";

		if(!is_btext && addition_height>0 && corner_radius>0){
			rotate([0,0,top_slope])
			linear_extrude(height=corner_radius)
			text(str(other),font = f_s, size=addition_height,valign=vert,halign=horiz);
		}
	}
}

// Creates a horizontal raised ridge with a trapezoidal cross-section and chamfered
// end caps, rotated by the specified angle.
// @param length     Length of the ridge in mm
// @param thickness  Base width (thickness) of the ridge in mm
// @param hi         Ridge height above the surface in mm
// @param rot        Z-axis rotation in degrees (0 = horizontal ridge along X axis)
module hridge(length, thickness, hi,rot){
	hite = hi + sata;
	rotate([0,0,rot])
	translate([0,-thickness/2,-sata])
	difference(){
		translate([0,0,0])
		rotate([90,0,0])
		rotate([0,90,0])
		linear_extrude(height=length)
		polygon([[0,0],[thickness,0],[thickness,hite-.5],[thickness-.5,hite],[.5,hite],[0,hite-.5]]);
		
		translate([0-ff,thickness,hite-.5+ff])
		rotate([90,0,0])
		linear_extrude(height=thickness)
		polygon([[0,0],[.5,.5],[0,.5]]);
	
		translate([length+ff,thickness,hite-.5+ff])
		rotate([90,0,0])
		linear_extrude(height=thickness)
		polygon([[0,0],[-.5,.5],[0,.5]]);
	}
}

// Creates a vertical raised ridge with a trapezoidal cross-section and chamfered
// end caps, oriented along the Y axis.
// @param length     Length of the ridge in mm
// @param thickness  Base width (thickness) of the ridge in mm
// @param hi         Ridge height above the surface in mm
module vridge(length, thickness, hi){
	hite = hi + sata;
	translate([thickness/2,0,-sata])
	difference(){
		rotate([0,0,180])
		rotate([90,0,0])
		linear_extrude(height=length)
		polygon([[0,0],[thickness,0],[thickness,hite-.5],[thickness-.5,hite],[.5,hite],[0,hite-.5]]);
		
		translate([0,length+ff,hite-.5+ff])
		rotate([0,0,-90])
		rotate([90,0,0])
		linear_extrude(height=thickness)
		polygon([[0,0],[.5,.5],[0,.5]]);
	
		translate([0,0-ff,hite-.5+ff])
		rotate([0,0,-90])
		rotate([90,0,0])
		linear_extrude(height=thickness)
		polygon([[0,0],[-.5,.5],[0,.5]]);
	}
}

// Creates a raised ridge with a trapezoidal cross-section, chamfered end caps, and
// an arbitrary rotation angle. Functionally identical to hridge but exposed as a
// general-purpose ridge primitive.
// @param length     Length of the ridge in mm
// @param thickness  Base width (thickness) of the ridge in mm
// @param hi         Ridge height above the surface in mm
// @param rot        Z-axis rotation in degrees
module ridge(length, thickness, hi,rot){
	hite = hi + sata;
	rotate([0,0,rot])
	translate([0,-thickness/2,-sata])
	difference(){
		translate([0,0,0])
		rotate([90,0,0])
		rotate([0,90,0])
		linear_extrude(height=length)
		polygon([[0,0],[thickness,0],[thickness,hite-.5],[thickness-.5,hite],[.5,hite],[0,hite-.5]]);

		translate([0-ff,thickness,hite-.5+ff])
		rotate([90,0,0])
		linear_extrude(height=thickness)
		polygon([[0,0],[.5,.5],[0,.5]]);

		translate([length+ff,thickness,hite-.5+ff])
		rotate([90,0,0])
		linear_extrude(height=thickness)
		polygon([[0,0],[-.5,.5],[0,.5]]);
	}
}

// Merged-perimeter ridge segment. Same as ridge() but EXTENDED by the
// end-chamfer width (0.5 mm) at BOTH ends. Every segment of a merged-cell
// perimeter ridge butts another segment or a corner aridge (the loop is
// closed), so the 0.5 mm end chamfers would otherwise leave a small notch
// ("divot") at each butt joint. Lengthening each segment by a chamfer width
// at both ends buries those chamfers under the adjacent full-height feature
// (additive overlap), exactly matching the continuous rounded_rectangle_wall
// the non-merged ridge is built from. The overlap rides along the segment's
// own run direction (rot°), so it never pushes the ridge into the opening.
module _mridge(length, thickness, hi, rot){
	ov = 0.5;
	translate([-ov*cos(rot), -ov*sin(rot), 0])
	ridge(length + 2*ov, thickness, hi, rot);
}

// Creates a quarter-arc ridge segment (one corner of a rounded-rectangle ridge),
// used by the aridge1-4 addition shapes.
// @param radius     Arc radius in mm
// @param thickness  Ridge base width in mm
// @param hi         Ridge height above the surface in mm
module aridge(radius, thickness, hi){
	hite = hi + sata;
	translate([-1,-1,-sata])
	difference(){
		translate([-thickness+1,-thickness+1,0])
		rounded_rectangle_wall((radius+thickness)*2,(radius+thickness)*2,radius,thickness,hite);
	
		translate([0,-(radius+thickness)*2,hite/2])
		cube([(radius+thickness)*8,(radius+thickness)*4,hite+2],center=true);
		
		translate([-(radius+thickness)*2,0,hite/2])
		cube([(radius+thickness)*4,(radius+thickness)*8,hite+2],center=true);
	}
}

// Builds the full clip-on strap clip body including the base leg, vertical leg,
// reach leg, spur, chamfers, optional bumper recess, and strap slots.
// @param clip_reach  How far the reach leg extends over the case edge in mm
// @param clip_width  Width of the clip in mm (parallel to the case edge)
module create_clip(clip_reach,clip_width){
	base_thickness   = 4;
	clip_thickness   = 3;
	strap_cut        = clip_width-4;
	bumper_threshold = 30;    // minimum base length to include bumper recess
	bumper_x_inset   = 8;    // inset from vertical-leg face to bumper centre
	bumper_y_inset   = 1;    // inset from inner base face to bumper centre
	bumper_d         = 11;   // bumper recess diameter
	bumper_h         = 1.05; // bumper recess depth
	strap_x_inset    = 7.5;  // distance from base-leg far end to slot centre
	strap_slot_len   = 15;
	strap_slot_wid   = 2;
	strap_slot_y_sep = 5;    // centre-to-centre gap between the two parallel slots

	difference(){
		union(){
			//base leg
			translate([-clip_bottom_length,-base_thickness,0])
			cube([clip_bottom_length+clip_thickness,base_thickness,clip_width]);

			//vertical leg
			translate([0,0,0])
			cube([clip_thickness,case_thick,clip_width]);

			//reach leg
			translate([-clip_reach,case_thick,0])
			cube([clip_reach+clip_thickness,clip_thickness,clip_width]);

			//spur
			translate([-clip_reach,case_thick,0])
			linear_extrude(height = clip_width)
			polygon(points=clip_spur_profile);
		}

		//chamfers for short edges of reach leg
		translate([clip_thickness-clip_chamfer_depth,case_thick+clip_thickness-clip_chamfer_depth,-ff])
		linear_extrude(height = clip_width + ff*2)
		polygon(points=[[0,clip_chamfer_leg],[clip_chamfer_leg,clip_chamfer_leg],[clip_chamfer_leg,0]]);
		translate([-clip_reach-ff,case_thick+clip_thickness-clip_chamfer_depth,-ff])
		linear_extrude(height = clip_width + ff*2)
		polygon(points=[[0,0],[0,clip_chamfer_leg],[clip_chamfer_leg,clip_chamfer_leg]]);

		//chamfers for vertical leg
		translate([clip_thickness-clip_chamfer_depth,-base_thickness-ff,clip_chamfer_depth])
		rotate([-90,0,0])
		linear_extrude(height = base_thickness+case_thick+clip_thickness + ff*2)
		polygon(points=[[0,clip_chamfer_leg],[clip_chamfer_leg,clip_chamfer_leg],[clip_chamfer_leg,0]]);
		translate([clip_thickness-clip_chamfer_depth,-base_thickness-ff,clip_width+ff])
		rotate([-90,0,0])
		linear_extrude(height = base_thickness+case_thick+clip_thickness + ff*2)
		polygon(points=[[0,0],[clip_chamfer_leg,0],[clip_chamfer_leg,clip_chamfer_leg]]);

		//chamfers for long edges of reach leg
		translate([-clip_reach,case_thick+clip_thickness-clip_chamfer_depth,clip_chamfer_depth-ff])
		rotate([0,90,0])
		linear_extrude(height = clip_reach+clip_thickness + ff*2)
		polygon(points=[[0,clip_chamfer_leg],[clip_chamfer_leg,clip_chamfer_leg],[clip_chamfer_leg,0]]);
		translate([clip_thickness,case_thick+clip_thickness+ff,clip_width-clip_chamfer_depth])
		rotate([0,-90,0])
		linear_extrude(height = clip_reach+clip_thickness + ff*2)
		polygon(points=[[0,0],[clip_chamfer_leg,0],[clip_chamfer_leg,-clip_chamfer_leg]]);

		//recess for bumper
		if (clip_bottom_length>=bumper_threshold){
			translate([clip_thickness-bumper_x_inset,-base_thickness+bumper_y_inset,clip_width/2])
			rotate([90,0,0])
			cylinder(d=bumper_d,h=bumper_h);
		}

		//slots for strap
		translate([-clip_bottom_length+strap_x_inset-ff,0,clip_width/2])
		union(){
			translate([0,-strap_slot_y_sep,0])
			cube([strap_slot_len,strap_slot_wid,strap_cut],center=true);

			translate([0,0,0])
			cube([strap_slot_len,strap_slot_wid,strap_cut],center=true);

			translate([-2.5,-3,0])
			cube([5,6,strap_cut],center=true);

			translate([5,-3,0])
			cube([5,6,strap_cut],center=true);
		}
	}
}

// Builds the mini clip-on strap clip variant 1: vertical leg + reach leg + spur,
// without a base leg. Used for thinner case edges.
// @param clip_reach  How far the reach leg extends over the case edge in mm
// @param clip_width  Width of the clip in mm
module create_mini_clip1(clip_reach,clip_width){
	base_thickness = 4;
	clip_thickness = 5;
	strap_cut      = clip_width-4;
	strap_slot_len = 15;
	strap_slot_wid = 2;

	difference(){
		union(){
			//vertical leg
			translate([0,0,0])
			cube([clip_thickness,case_thick,clip_width]);

			//reach leg
			translate([-clip_reach,case_thick,0])
			cube([clip_reach+clip_thickness,clip_thickness,clip_width]);

			//spur
			translate([-clip_reach,case_thick,0])
			linear_extrude(height = clip_width)
			polygon(points=clip_spur_profile);
		}

		//chamfers for short edges of reach leg
		translate([clip_thickness-clip_chamfer_depth,case_thick+clip_thickness-clip_chamfer_depth,-ff])
		linear_extrude(height = clip_width + ff*2)
		polygon(points=[[0,clip_chamfer_leg],[clip_chamfer_leg,clip_chamfer_leg],[clip_chamfer_leg,0]]);
		translate([-clip_reach-ff,case_thick+clip_thickness-clip_chamfer_depth,-ff])
		linear_extrude(height = clip_width + ff*2)
		polygon(points=[[0,0],[0,clip_chamfer_leg],[clip_chamfer_leg,clip_chamfer_leg]]);

		//chamfers for vertical leg
		translate([clip_thickness-clip_chamfer_depth,-base_thickness-ff,clip_chamfer_depth])
		rotate([-90,0,0])
		linear_extrude(height = base_thickness+case_thick+clip_thickness + ff*2)
		polygon(points=[[0,clip_chamfer_leg],[clip_chamfer_leg,clip_chamfer_leg],[clip_chamfer_leg,0]]);
		translate([clip_thickness-clip_chamfer_depth,-base_thickness-ff,clip_width+ff])
		rotate([-90,0,0])
		linear_extrude(height = base_thickness+case_thick+clip_thickness + ff*2)
		polygon(points=[[0,0],[clip_chamfer_leg,0],[clip_chamfer_leg,clip_chamfer_leg]]);

		//chamfers for long edges of reach leg
		translate([-clip_reach,case_thick+clip_thickness-clip_chamfer_depth,clip_chamfer_depth-ff])
		rotate([0,90,0])
		linear_extrude(height = clip_reach+clip_thickness + ff*2)
		polygon(points=[[0,clip_chamfer_leg],[clip_chamfer_leg,clip_chamfer_leg],[clip_chamfer_leg,0]]);
		translate([clip_thickness,case_thick+clip_thickness+ff,clip_width-clip_chamfer_depth])
		rotate([0,-90,0])
		linear_extrude(height = clip_reach+clip_thickness + ff*2)
		polygon(points=[[0,0],[clip_chamfer_leg,0],[clip_chamfer_leg,-clip_chamfer_leg]]);

		//slots for strap
		translate([-1+ff,7.5-ff,clip_width/2])
		rotate([0,0,90])
		union(){
			translate([0,-1,0])
			cube([strap_slot_len,strap_slot_wid,strap_cut],center=true);

			translate([-2.5,-3,0])
			cube([5,6,strap_cut],center=true);

			translate([5,-3,0])
			cube([5,6,strap_cut],center=true);
		}
	}
}

// Builds the mini clip-on strap clip variant 2: reach leg + spur only (no base or
// vertical leg). Used for the thinnest case edges.
// @param clip_reach  How far the reach leg extends over the case edge in mm
// @param clip_width  Width of the clip in mm
module create_mini_clip2(clip_reach,clip_width){
	base_thickness = 4;
	clip_thickness = 5;
	strap_cut      = clip_width-4;
	strap_slot_len = 15;
	strap_slot_wid = 2;

	difference(){
		union(){
			//reach leg
			translate([-clip_reach,case_thick,0])
			cube([clip_reach+clip_thickness,clip_thickness,clip_width]);

			//spur
			translate([-clip_reach,case_thick,0])
			linear_extrude(height = clip_width)
			polygon(points=clip_spur_profile);
		}

		//chamfers for short edges of reach leg
		translate([clip_thickness-clip_chamfer_depth,case_thick+clip_thickness-clip_chamfer_depth,-ff])
		linear_extrude(height = clip_width + ff*2)
		polygon(points=[[0,clip_chamfer_leg],[clip_chamfer_leg,clip_chamfer_leg],[clip_chamfer_leg,0]]);
		translate([-clip_reach-ff,case_thick+clip_thickness-clip_chamfer_depth,-ff])
		linear_extrude(height = clip_width + ff*2)
		polygon(points=[[0,0],[0,clip_chamfer_leg],[clip_chamfer_leg,clip_chamfer_leg]]);

		//chamfers for vertical leg
		translate([clip_thickness-clip_chamfer_depth,-base_thickness-ff,clip_chamfer_depth])
		rotate([-90,0,0])
		linear_extrude(height = base_thickness+case_thick+clip_thickness + ff*2)
		polygon(points=[[0,clip_chamfer_leg],[clip_chamfer_leg,clip_chamfer_leg],[clip_chamfer_leg,0]]);
		translate([clip_thickness-clip_chamfer_depth,-base_thickness-ff,clip_width+ff])
		rotate([-90,0,0])
		linear_extrude(height = base_thickness+case_thick+clip_thickness + ff*2)
		polygon(points=[[0,0],[clip_chamfer_leg,0],[clip_chamfer_leg,clip_chamfer_leg]]);

		//chamfers for long edges of reach leg
		translate([-clip_reach,case_thick+clip_thickness-clip_chamfer_depth,clip_chamfer_depth-ff])
		rotate([0,90,0])
		linear_extrude(height = clip_reach+clip_thickness + ff*2)
		polygon(points=[[0,clip_chamfer_leg],[clip_chamfer_leg,clip_chamfer_leg],[clip_chamfer_leg,0]]);
		translate([clip_thickness,case_thick+clip_thickness+ff,clip_width-clip_chamfer_depth])
		rotate([0,-90,0])
		linear_extrude(height = clip_reach+clip_thickness + ff*2)
		polygon(points=[[0,0],[clip_chamfer_leg,0],[clip_chamfer_leg,-clip_chamfer_leg]]);

		//slots for strap
		translate([-2.4,case_thickness-1+ff,clip_width/2])
		rotate([180,180,0])
		union(){
			translate([0,-1,0])
			cube([strap_slot_len,strap_slot_wid,strap_cut],center=true);

			translate([-2.5,-5,0])
			cube([5,6,strap_cut],center=true);

			translate([5,-5,0])
			cube([5,6,strap_cut],center=true);
		}
	}
}

// Builds the base keyguard blank (extruded case-opening shape) with optional
// sloped edge, shelf lip, and per-edge chamfer slices. Used by both keyguard()
// and keyguard_frame() as their starting solid.
// @param wid        Width of the blank in mm
// @param hei        Height of the blank in mm
// @param crad       Corner radius (scalar or 4-element vector) in mm
// @param thickness  Thickness of the blank in mm (0 = 2D for laser cutting)
// @param cheat      "yes" suppresses case additions that conflict with the frame geometry
module base_keyguard(wid,hei,crad,thickness,cheat){
	//consider moving this logic to global scope
	widt = (add_sloped_keyguard_edge=="no") ? wid :
			(extend_lip_to_edge_of_case=="no") ? cow + hsew*2: case_width;
	heig = (add_sloped_keyguard_edge=="no") ? hei :
			(extend_lip_to_edge_of_case=="no") ? coh + vsew*2: case_height;
	radi = (add_sloped_keyguard_edge=="no") ? crad :
			(extend_lip_to_edge_of_case=="no") ? [cocr+sew,cocr+sew,cocr+sew,cocr+sew] : 
											  [case_corner_radius,case_corner_radius,case_corner_radius,case_corner_radius];
											  
	translate([0,0,-thickness/2])
	difference(){
		case_opening_blank(widt,heig,radi,thickness,cheat);
		
		keyguard_underside_carve(wid,hei,crad,thickness,cheat);

		if (is_3d_printed){  //add chamfer
			for (i = [1:1:chamfer_slices]) { 
				chamfer_slice(i,widt,heig,radi,thickness,cheat);
			}
		}
	}
}

// The cuts that shape the keyguard's underside: the sloped-edge carve and the
// case-to-slope step. base_keyguard() cuts the blank with them; keyguard_underside_trim()
// cuts raised items with them too.
// @param wid,hei,crad,thickness,cheat  as base_keyguard()
// @param lift  0 for the blank. For raised items, the carve is raised by this much and
//              pulled this far into the keyguard's own footprint, so a trimmed end stays
//              just inside the plastic instead of landing exactly on its surface.
module keyguard_underside_carve(wid,hei,crad,thickness,cheat,lift=0){
	widt = (add_sloped_keyguard_edge=="no") ? wid :
			(extend_lip_to_edge_of_case=="no") ? cow + hsew*2: case_width;
	heig = (add_sloped_keyguard_edge=="no") ? hei :
			(extend_lip_to_edge_of_case=="no") ? coh + vsew*2: case_height;
	radi = (add_sloped_keyguard_edge=="no") ? crad :
			(extend_lip_to_edge_of_case=="no") ? [cocr+sew,cocr+sew,cocr+sew,cocr+sew] :
											  [case_corner_radius,case_corner_radius,case_corner_radius,case_corner_radius];

	translate([0,0,lift]){
		if (is_3d_printed && add_sloped_keyguard_edge=="yes"){
			difference(){
				union(){
					translate([0,0,-fudge])
					case_opening_blank(widt+5,heig+5,radi,case_to_screen_depth+fudge*2,cheat);

					// slope_gap lifts the sloped face by sg; extend the carve only over the
					// slope footprint (not the lip) so the lip recess stays governed by csd
					translate([0,0,case_to_screen_depth-fudge])
					case_opening_blank(cow+hsew*2,coh+vsew*2,[cocr+sew,cocr+sew,cocr+sew,cocr+sew],sg+fudge*2,cheat);
				}

				union(){
					hull(){
						translate([0,0,case_to_screen_depth+sg+fudge])
						linear_extrude(height=ff)
						offset(r=cocr+sew)
						square([cow-cocr*2 + 2*(hsew-sew), coh-cocr*2 + 2*(vsew-sew)],true);

						translate([0,0,sloped_edge_starting_height+sg])
						linear_extrude(height=ff)
						offset(r=cocr)
						square([cow-cocr*2,coh-cocr*2],true);
					}

					linear_extrude(height=sloped_edge_starting_height+sg)
					offset(r=cocr)
					square([cow-cocr*2,coh-cocr*2],true);
				}
				
				translate([0,0,-5])
				if (lift == 0) case_opening_blank(wid,hei,crad,thickness+10,cheat);
				else linear_extrude(height=thickness+10) offset(delta=-lift) case_opening_blank_2d(wid,hei,crad,cheat);
			}
		}
		
		if(case_to_slope_depth>0){
			translate([0,0,case_to_screen_depth-fudge])
			difference(){
				case_opening_blank(widt+fudge,heig+fudge,radi,case_to_slope_depth,cheat);

				translate([0,0,-fudge])
				case_opening_blank((cow + hsew*2),(coh + vsew*2),[cocr+sew,cocr+sew,cocr+sew,cocr+sew],case_to_slope_depth+2*fudge,cheat);

			}
		}
	}
}

// Raised items (ridges, bumps, raised text and shapes, from the screen and the case
// openings) are added after the keyguard has been cut, so the cuts that shape its
// underside never reached them: a ridge on the case lip hung out below the sloped
// edge. Ken (29 Oct 2026): cuts on the underside also cut any additive shape that
// extends into that area. So the sloped-edge carve, the case-to-slope step and the
// subtractive case additions that thin the keyguard from below cut the children too.
// Through-cuts are deliberately not applied: a ridge over an opening still reaches
// down through it, as ridges always have.
// @param cheat  as keyguard()
module keyguard_underside_trim(cheat){
	unequal_opening = (!has_frame) ? [-unequal_left_side_offset,-unequal_bottom_side_offset,0] : [0,0,0];
	// the same gate keyguard() applies to subtractive case additions
	flex = has_case && (!has_frame || (has_frame && generate=="keyguard frame" && cheat=="no"));
	has_flex = flex && (len(m_c_a)>0 || (!is_undef(case_additions) && len(case_additions)>0));
	if (!is_3d_printed || !(add_sloped_keyguard_edge=="yes" || case_to_slope_depth>0 || has_flex)){
		children();
	}
	else{
		difference(){
			children();

			translate(unequal_opening){
				translate(kg_slide)
				translate([0,-post_overhang/2,-kt/2])
				keyguard_underside_carve(kw,kh+post_overhang,kcr,kt,cheat,lift=ff);

				if(flex && !is_undef(case_additions) && len(case_additions)>0){
					if(is_v2(case_additions)) apply_flex_height_shapes_v2(case_additions, true, grow=ff); else apply_flex_height_shapes(case_additions, true, grow=ff);
				}
				if(flex && len(m_c_a)>0){
					if(is_v2(m_c_a)) apply_flex_height_shapes_v2(m_c_a, true, grow=ff); else apply_flex_height_shapes(m_c_a, true, grow=ff);
				}
			}
		}
	}
}

// Built-in supports, "print fins" (Ken, 27 Dec 2026), for the sloped edge and, with the same
// sizes, for shelves and raised tabs: see edge_fins(). The underside of
// a sloped edge hangs over the build plate, most people don't know their slicer has to be
// told to add supports, and slicer supports there take up to an hour to remove. The sizes
// were settled by seven test prints of sloped edges and lips. Not to be "simplified":
// (1) nothing touches the keyguard: everything stops pf_gap (one layer) below it;
// (2) nothing reaches past the keyguard's outer edge, which would cost build width;
// (3) a slope of about 22 degrees or more (the default slope is 21.8) needs only fins joined
//     by a strip on the plate. Anything flatter, and the flat lip out to the edge of the
//     case, also needs a wall under its outer edge: a slicer lays all its lines one way,
//     whatever the fins, so on two sides they run out to the edge and must land on something;
// (4) the wall's top is 1.4 mm: at 0.8 the lines let go of it, at 2 it is hard to remove.
pf_gap = 0.2;          // space between the supports and the keyguard
pf_fin = 0.8;          // thickness of a fin, and of the wall below its top
pf_stand = 0.6;        // space between the supports and plastic that reaches the plate
pf_wall_top = 1.4;     // thickness of the wall for its last pf_wall_top_h
pf_wall_top_h = 0.4;
pf_strip = [2,0.6];    // width and height of the strip on the plate
pf_steep = 0.39;       // rise over run from which the wall isn't needed
pf_none = tan(40);     // rise over run from which nothing is needed, as under a chamfer (Ken, 27 Dec 2026)

wants_print_fins = add_print_fins=="yes" && is_3d_printed && has_case;
has_print_fins = wants_print_fins && add_sloped_keyguard_edge=="yes" && hsew>0 && vsew>0;    // for a sloped edge

// The keyguard's print fins, moved and trimmed as the keyguard is.
module keyguard_print_fins(){
	split = (generate=="keyguard") ? undef : split_at(false);
	slide = (!has_frame) ? [-unequal_left_side_offset,-unequal_bottom_side_offset,0] : [0,0,0];
	
	if (wants_print_fins){
		difference(){
			translate(slide){
				if (has_print_fins)
				translate(kg_slide)
				translate([0,-post_overhang/2,0])
				print_fins(kw,kh+post_overhang,kcr,kt,"no",
				           (is_undef(split)) ? undef : split - ((is_landscape) ? slide[0]+kg_slide[0] : slide[1]+kg_slide[1]-post_overhang/2));

				// (with a frame, the shelves and tabs are on the frame)
				if (!has_frame)
				edge_fins(kw,kh+post_overhang,kcr,kt,kg_slide+[0,-post_overhang/2,0],
				          (is_undef(split)) ? undef : split - ((is_landscape) ? slide[0] : slide[1]));
			}

			if (len(t_t_r_ll)==2 && len(t_t_r_ur)==2 && hide_screen_region=="no") trim_to_rectangle();
			if (first_two_layers_only=="yes"){
				translate([0,0,50-kt/2+0.4])
				cube([1000,1000,100],center=true);
			}
		}
	}
}

// The keyguard frame's print fins, moved as the frame is.
module frame_print_fins(){
	split = (generate=="keyguard frame") ? undef :
			(is_landscape) ? split_line_location+unequal_left_side_offset :
			                 split_line_location+unequal_bottom_side_offset;    // as split_cut() cuts it
	
	if (wants_print_fins){
		translate([-unequal_left_side_offset,-unequal_bottom_side_offset,0]){
			if (has_print_fins) print_fins(fw,fh,fcr,keyguard_frame_thickness,"no",split);
			edge_fins(fw,fh,fcr,keyguard_frame_thickness,[0,0,0],split);
		}
	}
}

// The same supports for anything else around the outer edge that hangs over the plate:
// raised tabs, mini tabs, and shelves, which are plastic added past the edge whose lower
// part is cut away (a case opening cut from the bottom, or a negative case addition) or
// that is raised on the keyguard's top. Pockets in the underside that the keyguard closes
// off all round get none. Openings files in the original column order aren't read for shelves.
pf_flat_shapes = ["r","c","hd","oa1","oa2","oa3","oa4"];
function pf_rows(v) = (is_undef(v) || len(v)==0) ? [] : (is_v2(v)) ? v : [];
function pf_has(v,x) = len([for (i=v) if (i==x) 1])>0;
pf_c_o = (wants_print_fins) ? [for (r=concat(pf_rows(case_openings),pf_rows(m_c_o))) if (pf_has(pf_flat_shapes,r[1])) r] : [];
pf_c_a = (wants_print_fins) ? concat(pf_rows(case_additions),pf_rows(m_c_a)) : [];
pf_cuts = [for (r=pf_c_o) if (r[7]<=0) r];
pf_raised = [for (r=pf_c_o) if (r[7]>0) r];

module edge_fins(wid,hei,crad,thickness,base_slide,split){
	raised = m_m=="Raised Tabs";
	mini = m_m=="Posts" && add_mini_tabs=="yes" && !has_frame;
	far = 2*(cow+coh+case_width+case_height);
	side = ((generate=="first half of keyguard" || generate=="first half of keyguard frame")==is_landscape) ? -1 : 1;
	split_in = (split_line_type=="flat") ? pf_gap : 1.5;
	
	// the height above the plate of the underside of every flat shelf
	all_heights = concat(
		[for (r=pf_cuts) if (r[7]<0 && (r[9]=="B" || r[9]=="b")) -r[7]+2*ff],
		[for (r=pf_c_a) let(p=v2_parse_addition(r)) if (p[12] && p[7]>0) p[7]+(thickness-kt)/2],
		(len(pf_raised)>0) ? [thickness-ff] : [],
		(mini) ? [min(mini_tab_height,keyguard_thickness-2)] : []);
	heights = [for (i=[0:1:len(all_heights)-1])
	           if (all_heights[i]-pf_gap>=pf_strip[1] && all_heights[i]<=thickness &&
	               len([for (j=[0:1:i-1]) if (abs(all_heights[j]-all_heights[i])<0.01) 1])==0) all_heights[i]];
	
	// the keyguard around its edge, without its cells, chamfers, sloped edge and raised tabs
	module body() difference(){
		union(){
			translate(base_slide+[0,0,-thickness/2]) linear_extrude(thickness) case_opening_blank_2d(wid,hei,crad,"no");
			if (m_m=="Slide-in Tabs") case_mounts(thickness);
			if (m_m=="Shelf") translate([0,0,-thickness/2]) linear_extrude(shelf_t) build_addition(cow+2*shelf_depth,coh+2*shelf_depth,"r",scr);
			if (m_m=="Posts" && !has_frame) add_mounting_posts();
			if (len(pf_c_a)>0) apply_flex_height_shapes_v2(pf_c_a,false);
			if (len(pf_raised)>0) adding_plastic_v2(pf_raised,"case");
		}
		if (len(pf_cuts)>0) cut_case_openings_v2(pf_cuts,thickness);
		if (len(pf_c_a)>0) apply_flex_height_shapes_v2(pf_c_a,true);
	}
	// where the supports can't go: the other half, and the sloped edge, which has its own
	module off_limits(){
		if (!is_undef(split))
			rotate((is_landscape) ? 0 : 90)
			translate([split+side*(split_in-far/2),0]) square([far,far],true);
		if (add_sloped_keyguard_edge=="yes"){
			offset(r=pf_stand) square([cow+2*hsew,coh+2*vsew],true);
			if (extend_lip_to_edge_of_case=="yes") offset(r=pf_stand) square([case_width,case_height],true);
		}
	}
	// what lies below a shelf at height h, with the space to stand clear of it
	module below(h){
		offset(r=pf_stand) projection() intersection(){
			body();
			translate([0,0,-thickness/2+(h-0.05)/2]) cube([far,far,h-0.05],true);
		}
		if (raised) offset(r=pf_stand) projection() case_mounts(thickness);
		// only around the outer edge: nothing well inside it, nor in an opening under a raised shape
		translate(base_slide)
		if (h>thickness-0.1) offset(r=pf_stand) case_opening_blank_2d(wid,hei,crad,"no");
		else square([max(wid-50,0.1),max(hei-50,0.1)],true);
		off_limits();
	}
	module shelf(h) intersection(){
		// (leaves out slivers)
		offset(delta=0.4) offset(delta=-0.4) shelf_all(h);
		shelf_all(h);
	}
	module shelf_all(h) difference(){
		projection(cut=true) translate([0,0,thickness/2-h-0.25]) body();
		below(h);
	}
	// a band w wide along the inside of the outer edge of children(0), not where it meets children(1)
	module band(w) difference(){
		children(0);
		offset(delta=-w){
			children(0);
			offset(delta=0.05) children(1);
		}
	}
	// lines pointing out from the keyguard, at most 20 mm apart
	module lines(){
		h = far/2;
		for (a=[0,180]) rotate(a){
			intersection(){
				translate([0,coh/2]) polygon([[-cow/2,-min(cow,coh)/2],[-cow/2,0],[-cow/2-h,h],[cow/2+h,h],[cow/2,0],[cow/2,-min(cow,coh)/2]]);
				for (x=[0:20:cow/2+60], m=[-1,1]) translate([m*x,0]) square([pf_fin,2*far],true);
			}
			intersection(){
				translate([cow/2,0]) polygon([[-min(cow,coh)/2,-coh/2],[0,-coh/2],[h,-coh/2-h],[h,coh/2+h],[0,coh/2],[-min(cow,coh)/2,coh/2]]);
				for (y=[0:20:coh/2+60], m=[-1,1]) translate([0,m*y]) square([2*far,pf_fin],true);
			}
		}
	}
	
	for (h=heights) translate([0,0,-thickness/2]){
		top = h-pf_gap;
		linear_extrude(pf_strip[1]) band(pf_strip[0]){ shelf(h); below(h); }
		linear_extrude(top){
			band(pf_fin){ shelf(h); below(h); }
			intersection(){
				lines();
				shelf(h);
				offset(r=20) band(pf_fin){ shelf(h); below(h); }    // none in a closed pocket
			}
		}
		// widens inward a layer at a time, so it needs no support itself
		for (w=[pf_wall_top:-0.2:pf_fin+0.1]){
			z = max(0,top-pf_wall_top_h-(pf_wall_top-w));
			translate([0,0,z]) linear_extrude(top-z) band(w){ shelf(h); below(h); }
		}
	}
	if (raised) tab_fins();

	module tab_fins(){
		s = (raised_tabs_starting_height<thickness-1) ? raised_tabs_starting_height : thickness-1;    // as add_raised_tabs()
		slope = tan(ramp_angle);
		module mounts_2d(edge) intersection(){
			projection() difference(){
				case_mounts(thickness);
				if (len(pf_cuts)>0) cut_case_openings_v2(pf_cuts,thickness);
			}
			for (m=[-1,1]) translate((edge=="x") ? [m*(cow/2+50),0] : [0,m*(coh/2+50)]) square((edge=="x") ? [100,far] : [far,100],true);
		}
		if (horiz_rt) tab_set(horizontal_raised_tab_length,horizontal_raised_tab_width,distance_between_horizontal_raised_tabs,ulbs,cow/2,"x") mounts_2d("x");
		if (vert_rt) tab_set(vertical_raised_tab_length,vertical_raised_tab_width,distance_between_vertical_raised_tabs,ulos,coh/2,"y") mounts_2d("y");

		// tabs of one length reaching out from e, along the x or the y axis
		module tab_set(length,width,apart,off,e,axis){
			tread = length*slope>raised_tab_height;                        // as raised_tab()
			start = (tread) ? (raised_tab_height-s)/slope : length;        // where the ramp ends
			top = ((tread) ? raised_tab_height : s+length*slope)-pf_gap;
			from = (slope<pf_none) ? 0 : start;                            // a steep ramp needs none
			flat = tread || slope<pf_steep;
			n = ceil(width/20);
			
			module region() difference(){
				children();
				grounded();
			}
			module grounded(){
				offset(r=pf_stand) projection() body();
				square((axis=="x") ? [2*(e+from),far] : [far,2*(e+from)],true);
				off_limits();
			}
			if (slope>=0 && top>=pf_strip[1] && length-from>1.5)
			translate([0,0,-thickness/2])
			intersection(){
				union(){
					linear_extrude(pf_strip[1]) band(pf_strip[0]){ region() children(); grounded(); }
					linear_extrude(top){
						band(pf_fin){ region() children(); grounded(); }
						if (n>1) intersection(){
							region() children();
							for (m=[-1,1], i=[1:1:n-1])
								translate((axis=="x") ? [0,off+m*(apart/2+i*width/n)] : [off+m*(apart/2+i*width/n),0])
								square((axis=="x") ? [far,pf_fin] : [pf_fin,far],true);
						}
					}
					if (flat) for (w=[pf_wall_top:-0.2:pf_fin+0.1]){
						z = max(0,top-pf_wall_top_h-((tread) ? 0 : pf_wall_top*slope)-(pf_wall_top-w));
						translate([0,0,z]) linear_extrude(top-z) band(w){ region() children(); grounded(); }
					}
				}
				// the space under the tabs, less the gap
				for (a=[0,180]) rotate(a+((axis=="x") ? 0 : 90)) translate([e,far/2,0]) rotate([90,0,0]) linear_extrude(far)
				polygon([[-1,-1],[-1,s-pf_gap],[0,s-pf_gap],[start,s+start*slope-pf_gap],[length+2,(tread) ? top : s+(length+2)*slope-pf_gap],[length+2,-1]]);
			}
		}
	}
}

// The supports under the space keyguard_underside_carve() cuts from the blank.
// @param wid,hei,crad,thickness,cheat  as base_keyguard()
// @param split  where the keyguard is split (x in landscape, y in portrait), or undef.
//               Each half's supports stop beside the split, clear of any dovetails, with a
//               fin there, where the shelf's lines would otherwise end in the air.
module print_fins(wid,hei,crad,thickness,cheat,split){
	// the slope's underside runs from u0 at the case opening to u1 at its outer edge
	u0 = min(sloped_edge_starting_height,case_to_screen_depth)+sg;
	// (fudge as the carve leaves it, so the gap is exactly pf_gap)
	u1 = case_to_screen_depth+sg+fudge;
	ul = case_to_screen_depth+((case_to_slope_depth>0) ? case_to_slope_depth-fudge : fudge);    // the lip's underside
	mx = (u1-u0)/hsew;
	my = (u1-u0)/vsew;
	
	lip = extend_lip_to_edge_of_case=="yes" && ul<thickness-0.1 && (case_width-cow-2*hsew>2 || case_height-coh-2*vsew>2);
	wall = lip || min(mx,my)<pf_steep;
	
	// how far out there is plastic: a slope as deep as the keyguard is thick meets the top,
	// or the chamfer along it, before its own outer edge
	c = (lip || extend_lip_to_edge_of_case=="yes") ? 0 : max(chamfer_slices*chamfer_slice_size,0);
	dx = min(hsew,(mx>0) ? (thickness-u0)/mx : hsew,(thickness+hsew-c-u0)/(mx+1));
	dy = min(vsew,(my>0) ? (thickness-u0)/my : vsew,(thickness+vsew-c-u0)/(my+1));
	lip_in = (lip) ? max(chamfer_slices*chamfer_slice_size-(thickness-ul),0) : 0;
	ue = (lip) ? ul : u0+mx*dx;                              // the underside at the outer edge
	top = ue-pf_gap;
	
	lx = cow-2*cocr;                                         // the straight part of each side
	ly = coh-2*cocr;
	ox = (lip) ? case_width/2-cow/2 : dx;                    // the width of the supported border
	oy = (lip) ? case_height/2-coh/2 : dy;
	space = (wall) ? 20 : 30;
	nx = max(1,ceil(lx/space-0.001));
	ny = max(1,ceil(ly/space-0.001));
	nc = max((wall) ? 2 : 1,ceil((cocr+max(ox,oy))*PI/2/space));
	far = 2*(cow+coh+case_width+case_height);

	// which way along the split axis this half lies, and how far from the split it is supported
	side = ((generate=="first half of keyguard" || generate=="first half of keyguard frame")==is_landscape) ? -1 : 1;
	split_in = (split_line_type=="flat") ? pf_gap : 1.5;

	// the plastic reaching the plate, which the supports stand clear of, and the other half
	module grounded(){
		if (!is_undef(split))
			rotate((is_landscape) ? 0 : 90)
			translate([split+side*(split_in-far/2),0]) square([far,far],true);
		offset(r=pf_stand) case_opening_blank_2d(wid,hei,crad,cheat);
		offset(r=cocr+pf_stand) square([lx,ly],true);
		// a side at 40 degrees or more needs no support
		if (!lip && mx>=pf_none) square([far,ly],true);
		if (!lip && my>=pf_none) square([lx,far],true);
		// ...but a flat lip beyond it does, if it is wide enough to matter
		if (lip && max(mx,my)>=pf_none){
			slope_outline((mx>=pf_none) ? hsew : 0,(my>=pf_none) ? vsew : 0);
			if (mx>=pf_none && case_width/2-cow/2-hsew<1) square([far,coh+2*vsew],true);
			if (my>=pf_none && case_height/2-coh/2-vsew<1) square([cow+2*hsew,far],true);
		}
		if (m_m=="Shelf") offset(r=pf_stand) build_addition(cow+2*shelf_depth,coh+2*shelf_depth,"r",scr);
		if (m_m=="Slide-in Tabs" || m_m=="Raised Tabs") offset(r=pf_stand) projection() case_mounts(thickness);
		if (m_m=="Posts") offset(r=pf_stand) projection() add_mounting_posts();
		if (!is_undef(case_additions) && len(case_additions)>0){
			offset(r=pf_stand) projection()
			if (is_v2(case_additions)) apply_flex_height_shapes_v2(case_additions,false); else apply_flex_height_shapes(case_additions,false);
		}
		if (len(m_c_a)>0){
			offset(r=pf_stand) projection()
			if (is_v2(m_c_a)) apply_flex_height_shapes_v2(m_c_a,false); else apply_flex_height_shapes(m_c_a,false);
		}
	}
	module slope_outline(x,y) offset(r=cocr+min(x,y)) square([lx+2*(x-min(x,y)),ly+2*(y-min(x,y))],true);
	// the outline of the plastic that hangs over the plate
	module outline(){
		if (lip) offset(delta=-lip_in) case_opening_blank_2d(case_width,case_height,[c_cr,c_cr,c_cr,c_cr],cheat);
		else intersection(){
			if (extend_lip_to_edge_of_case=="yes") case_opening_blank_2d(case_width,case_height,[c_cr,c_cr,c_cr,c_cr],cheat);
			else case_opening_blank_2d(cow+hsew*2,coh+vsew*2,[cocr+sew,cocr+sew,cocr+sew,cocr+sew],cheat);
			slope_outline(dx,dy);
		}
	}
	// a band w wide along the inside of the outer edge
	module band(w) difference(){
		outline();
		offset(delta=-w) outline();
		grounded();
	}
	module fins_2d() difference(){
		intersection(){
			outline();
			union(){
				for (i=[0:nx]) translate([-lx/2+i*lx/nx,0]) square([pf_fin,far],true);
				for (i=[0:ny]) translate([0,-ly/2+i*ly/ny]) square([far,pf_fin],true);
				for (sx=[-1,1], sy=[-1,1], i=[1:1:nc-1])
					translate([sx*lx/2,sy*ly/2]) rotate(atan2(sy*sin(90*i/nc),sx*cos(90*i/nc)))
					translate([0,-pf_fin/2]) square([far,pf_fin]);
				if (!is_undef(split))
					rotate((is_landscape) ? 0 : 90)
					translate([split+side*(split_in+pf_fin/2),0]) square([pf_fin,far],true);
			}
		}
		grounded();
	}
	// the space under the overhang, less the gap
	module space_below() difference(){
		union(){
			translate([0,0,-1]) linear_extrude((lip ? min(ul,u1) : ue)-pf_gap+1) square(far,true);
			if (lip && ul>u1) translate([0,0,-1]) linear_extrude(ul-pf_gap+1) difference(){ square(far,true); offset(r=pf_gap) slope_outline(hsew,vsew); }
			if (lip && ul<u1) translate([0,0,-1]) linear_extrude(u1-pf_gap+1) offset(delta=-pf_gap) slope_outline(hsew,vsew);
		}
		if (u1-u0>0.01) hull(){
			translate([0,0,u0-pf_gap]) linear_extrude(ff) offset(r=cocr) square([lx,ly],true);
			translate([0,0,u1-pf_gap]) linear_extrude(5) slope_outline(hsew,vsew);
		}
	}

	if (top>=pf_strip[1] && dx>1 && dy>1 && (lip || min(mx,my)<pf_none)){
		translate([0,0,-thickness/2])
		intersection(){
			union(){
				linear_extrude(thickness) fins_2d();
				linear_extrude(pf_strip[1]) band(pf_strip[0]);
				if (wall){
					linear_extrude(thickness) band(pf_fin);
					// widens inward a layer at a time, so it needs no support itself
					for (w=[pf_wall_top:-0.2:pf_fin+0.1]){
						z = max(0,top-pf_wall_top_h-((lip) ? 0 : pf_wall_top*max(mx,my))-(pf_wall_top-w));
						translate([0,0,z]) linear_extrude(thickness-z) band(w);
					}
				}
			}
			space_below();
		}
	}
}

// Generates a single chamfer step (a thin ring that is slightly wider at its layer
// position) used to approximate a chamfered edge around the keyguard perimeter.
// @param layer          Step index (1 = outermost, chamfer_slices = innermost)
// @param width          Overall blank width in mm
// @param height         Overall blank height in mm
// @param corner_radius  Corner radius of the blank in mm
// @param thickness      Keyguard thickness in mm
// @param cheat          Passed through to case_opening_blank_2d
module chamfer_slice(layer,width,height,corner_radius,thickness, cheat){
	slice_width = chamfer_slice_size*(chamfer_slices-layer+1);
	slice_height = thickness-chamfer_slice_size*layer;
	
	translate([0,0,slice_height])
	linear_extrude(height=chamfer_slice_size+ff)
	difference(){
		offset(delta=ff)
		case_opening_blank_2d(width,height,corner_radius,cheat);

		offset(delta=-slice_width)
		case_opening_blank_2d(width,height,corner_radius,cheat);
	}
}

// Extrudes the 2D case-opening profile to the specified thickness, or returns the
// 2D profile directly when thickness is 0 (laser-cut mode).
// @param width          Shape width in mm
// @param heigt          Shape height in mm
// @param corner_radius  Corner radius (scalar or 4-element vector) in mm
// @param thickness      Extrusion height in mm (0 = 2D output)
// @param cheat          Passed through to case_opening_blank_2d
module case_opening_blank(width,heigt,corner_radius,thickness,cheat){
	if (thickness > 0){
		linear_extrude(height=thickness)
		case_opening_blank_2d(width,heigt,corner_radius,cheat);
	}
	else{ //to be laser cut
		case_opening_blank_2d(width,heigt,corner_radius,cheat);
	}
}

// Generates the 2D footprint of the keyguard blank — a rounded rectangle that may
// have per-corner radii — including any full-height case addition shapes added to or
// subtracted from the outline.
// @param shape_x  Width of the blank in mm
// @param shape_y  Height of the blank in mm
// @param c_r      Corner radius: scalar (uniform) or 4-element vector [TL,TR,BL,BR] in mm
// @param cheat    "yes" suppresses case addition shapes in the outline
module case_opening_blank_2d(shape_x,shape_y,c_r,cheat){
	same_radii = (c_r[0]==c_r[1] && c_r[0]==c_r[2] && c_r[0]==c_r[3]); // test to see if all radii are the same
	difference(){
		if (same_radii){
			union(){
				// Core keyguard outline — built via the V2 case_additions per-shape
				// dispatcher so the keyguard footprint is conceptually a "seed"
				// case_addition that user-supplied case_additions union with below.
				build_addition(shape_x, shape_y, "r", c_r[0]);

				if(!is_undef(case_additions) && len(case_additions)>0 && add_symmetric_openings=="no" && !(generate=="keyguard" && has_frame) && has_case && cheat=="no"){
					if(is_v2(case_additions)) add_case_full_height_shapes_v2(case_additions,"add"); else add_case_full_height_shapes(case_additions,"add");
				}
				if(len(m_c_a)>0 && add_symmetric_openings=="no" && !(generate=="keyguard" && has_frame) && has_case && cheat=="no"){
					if(is_v2(m_c_a)) add_case_full_height_shapes_v2(m_c_a,"add"); else add_case_full_height_shapes(m_c_a,"add");
				}
			}
		}
		else{
			difference(){
				square([shape_x,shape_y],center=true);
			
				translate([-shape_x/2+c_r[0],shape_y/2-c_r[0]])
				create_cutting_tool_2d(90,c_r[0]*2);
			
				translate([shape_x/2-c_r[1],shape_y/2-c_r[1]])
				create_cutting_tool_2d(0,c_r[1]*2);
			
				translate([-shape_x/2+c_r[2],-shape_y/2+c_r[2]])
				create_cutting_tool_2d(180,c_r[2]*2);
			
				translate([shape_x/2-c_r[3],-shape_y/2+c_r[3]])
				create_cutting_tool_2d(-90,c_r[3]*2);
			}
		}

		if(!is_undef(case_additions) && len(case_additions)>0 && add_symmetric_openings=="no" && !(generate=="keyguard" && has_frame) && has_case && cheat=="no"){
			if(is_v2(case_additions)) add_case_full_height_shapes_v2(case_additions,"sub"); else add_case_full_height_shapes(case_additions,"sub");
		}
		if(len(m_c_a)>0 && add_symmetric_openings=="no" && !(generate=="keyguard" && has_frame) && has_case && cheat=="no"){
			if(is_v2(m_c_a)) add_case_full_height_shapes_v2(m_c_a,"sub"); else add_case_full_height_shapes(m_c_a,"sub");
		}

		if(has_case && m_m=="Posts"){
			above_posts_2d();
		}
	}
}

// Processes the case additions vector in 2D, either adding shapes (type="add") or
// subtracting shapes whose name starts with "-" (type="sub") from the keyguard outline.
// @param c_a   Case additions vector (rows of addition definitions)
// @param type  "add" to union shapes into the outline; "sub" to cut them out
module add_case_full_height_shapes(c_a,type,hl=false){
	x0 = (generate_keyguard) ? kx0 : case_x0;
	y0 = (generate_keyguard) ? ky0 : case_y0;
	
	for(i = [0 : len(c_a)-1]){
		addition = c_a[i]; //0:ID, 1:x, 2:y, 3:width,  4:height, 5:shape, 6:thickness, 7:trim_above, 8:trim_below, 9:trim_to_right, 10:trim_to_left, 11:corner_radius, 12:other
			
		addition_ID = addition[0];		
		addition_x = addition[1];
		addition_y = addition[2];
		addition_width = addition[3];
		addition_height = addition[4];
		addition_shape = addition[5];
		addition_thickness = addition[6];
		addition_trim_above = addition[7];
		addition_trim_below = addition[8];
		addition_trim_to_right = addition[9];
		addition_trim_to_left = addition[10];
		addition_corner_radius = addition[11];
			
		if(addition_thickness==0 && addition_shape != undef){
			if(type=="add" && search("-",addition_shape)==[]){
				oa_geom(addition_ID, hl)
				difference(){
					translate([x0+addition_x ,y0+addition_y])
					build_addition(addition_width, addition_height, addition_shape, addition_corner_radius);

					if (addition_trim_below > -999){
						translate([0,-kh+addition_trim_below])
						square([kw*2,kh*2],center=true);
					}
					if (addition_trim_above > -999){
						translate([0,kh+addition_trim_above])
						square([kw*2,kh*2],center=true);
					}
					if (addition_trim_to_right > -999){
						translate([addition_trim_to_right,0])
						square([kw*2,kh*2],center=true);
					}
					if (addition_trim_to_left > -999){
						translate([-kw+addition_trim_to_left,0])
						square([kw*2,kh*2],center=true);
					}
				}
			}

			if(type=="sub" && search("-",addition_shape)!=[]){
				oa_geom(addition_ID, hl)
				translate([x0+addition_x ,y0+addition_y])
				build_addition(addition_width, addition_height, addition_shape, addition_corner_radius);
			}
		}
	}
}

// Generates the 2D footprint for a single case addition or subtraction shape
// (rectangle, circle, triangle, fillet, crescent, outer-arc corner, etc.) centred
// or anchored according to the shape code convention.
// @param addition_width          Width of the shape in mm
// @param addition_height         Height of the shape in mm
// @param addition_shape          Shape code string (e.g. "r", "cr", "c", "rr", "oa1")
// @param addition_corner_radius  Corner radius in mm (used by rr/crr/oa shapes)
module build_addition(addition_width, addition_height, addition_shape, addition_corner_radius){
	if (addition_shape=="r" || addition_shape=="-r"){
		// V2: "r" in case_additions is always centre-anchored; corner radius optional
		if (addition_width > 0 && addition_height > 0){
			if (addition_corner_radius > 0) {
				rounded_rect(addition_width, addition_height, min(addition_corner_radius, min(addition_width, addition_height)/2));
			} else {
				square([addition_width,addition_height],center=true);
			}
		}
	}
	else if (addition_shape=="cr" || addition_shape=="-cr"){
		if (addition_width > 0 && addition_height > 0){
			square([addition_width,addition_height],center=true);
		}
	}
	else if (addition_shape=="r1" || addition_shape=="-r1"){
		if (addition_width > 0 && addition_height > 0){
			if (addition_corner_radius > 0) {
				translate([0,-ff])
				half_rounded_rectangle(addition_height, addition_width, addition_corner_radius);
			} else {
				translate([0,addition_height/2-ff])
				square([addition_width,addition_height],center=true);
			}
		}
	}
	else if (addition_shape=="r2" || addition_shape=="-r2"){
		if (addition_width > 0 && addition_height > 0){
			if (addition_corner_radius > 0) {
				translate([-ff,0])
				rotate([0,0,-90])
				half_rounded_rectangle(addition_width, addition_height, addition_corner_radius);
			} else {
				translate([addition_width/2-ff,0])
				square([addition_width,addition_height],center=true);
			}
		}
	}
	else if (addition_shape=="r3" || addition_shape=="-r3"){
		if (addition_width > 0 && addition_height > 0){
			if (addition_corner_radius > 0) {
				translate([0,ff])
				rotate([0,0,180])
				half_rounded_rectangle(addition_height, addition_width, addition_corner_radius);
			} else {
				translate([0,-addition_height/2+ff])
				square([addition_width,addition_height],center=true);
			}
		}
	}
	else if (addition_shape=="r4" || addition_shape=="-r4"){
		if (addition_width > 0 && addition_height > 0){
			if (addition_corner_radius > 0) {
				translate([ff,0])
				rotate([0,0,90])
				half_rounded_rectangle(addition_width, addition_height, addition_corner_radius);
			} else {
				translate([-addition_width/2+ff,0])
				square([addition_width,addition_height],center=true);
			}
		}
	}
	else if (addition_shape=="c" || addition_shape=="-c"){
		if (addition_height > 0){
			circle(d=addition_height);
		}
	}
	else if (addition_shape=="t1" || addition_shape=="-t1"){
		translate([-ff,-ff])
		if (addition_width > 0 && addition_height > 0){
			polygon([[0,0],[addition_width,0],[0,addition_height]]);
		}
	}
	else if (addition_shape=="t2" || addition_shape=="-t2"){
		translate([-ff,ff])
		if (addition_width > 0 && addition_height > 0){
			polygon([[0,0],[addition_width,0],[0,-addition_height]]);
		}
	}
	else if (addition_shape=="t4" || addition_shape=="-t4"){
		translate([ff,-ff])
		if (addition_width > 0 && addition_height > 0){
			polygon([[0,0],[-addition_width,0],[0,addition_height]]);
		}
	}
	else if (addition_shape=="t3" || addition_shape=="-t3"){
		translate([ff,ff])
		if (addition_width > 0 && addition_height > 0){
			polygon([[0,0],[-addition_width,0],[0,-addition_height]]);
		}
	}
	else if (addition_shape=="f1" || addition_shape=="-f1"){
		translate([-ff,-ff])
		if (addition_width > 0){
			difference(){
				translate([0,0])
				square([addition_width,addition_width]);
				translate([addition_width,addition_width])
				circle(r=addition_width);
			}
		}
	}
	else if (addition_shape=="f2" || addition_shape=="-f2"){
		translate([-ff,ff])
		if (addition_width > 0){
			difference(){
				translate([0,-addition_width])
				square([addition_width,addition_width]);
				translate([addition_width,-addition_width])
				circle(r=addition_width);
			}
		}
	}
	else if (addition_shape=="f3" || addition_shape=="-f3"){
		translate([ff,ff])
		if (addition_width > 0){
			difference(){
				translate([-addition_width,-addition_width])
				square([addition_width,addition_width]);
				translate([-addition_width,-addition_width])
				circle(r=addition_width);
			}
		}
	}
	else if (addition_shape=="f4" || addition_shape=="-f4"){
		translate([ff,-ff])
		if (addition_width > 0){
			difference(){
				translate([-addition_width,0])
				square([addition_width,addition_width]);
				translate([-addition_width,addition_width])
				circle(r=addition_width);
			}
		}
	}
	else if (addition_shape=="cm1" || addition_shape=="-cm1"){
		if (addition_width > 0 && addition_height > 0){
			$fn=360;

			d1 = addition_height;
			d2 = addition_width/2;
			Cx = (d2*d2)/(2*d1) - d1/2;
			radius = Cx + d1;

			translate([0,-ff])
			rotate([0,0,90])
			difference(){
				translate([-Cx,0])
				circle(r=radius);

				translate([-radius*2-10,-radius-5-ff])
				square([radius*2+10,radius*2+10]);

			}
		}
		else{
			echo(str("WARNING: case_additions shape '", addition_shape, "' has zero or negative dimensions (width=", addition_width, ", height=", addition_height, ") — skipping."));
		}
	}
	else if (addition_shape=="cm2" || addition_shape=="-cm2"){
		if (addition_width > 0 && addition_height > 0){
			$fn=360;

			d1 = addition_width;
			d2 = addition_height/2;
			Cx = (d2*d2)/(2*d1) - d1/2;
			radius = Cx + d1;

			translate([-ff,0])
			difference(){
				translate([-Cx,0])
				circle(r=radius);

				translate([-radius*2-10-ff,-radius-5])
				square([radius*2+10,radius*2+10]);
			}
		}
		else{
			echo(str("WARNING: case_additions shape '", addition_shape, "' has zero or negative dimensions (width=", addition_width, ", height=", addition_height, ") — skipping."));
		}
	}
	else if (addition_shape=="cm3" || addition_shape=="-cm3"){
		if (addition_width > 0 && addition_height > 0){
			$fn=360;

			d1 = addition_height;
			d2 = addition_width/2;
			Cx = (d2*d2)/(2*d1) - d1/2;
			radius = Cx + d1;

			translate([0,ff])
			rotate([0,0,-90])
			difference(){
				translate([-Cx,0])
				circle(r=radius);

				translate([-radius*2-10,-radius-5+ff])
				square([radius*2+10,radius*2+10]);

			}
		}
		else{
			echo(str("WARNING: case_additions shape '", addition_shape, "' has zero or negative dimensions (width=", addition_width, ", height=", addition_height, ") — skipping."));
		}
	}
	else if (addition_shape=="cm4" || addition_shape=="-cm4"){
		if (addition_width > 0 && addition_height > 0){
			$fn=360;

			d1 = addition_width;
			d2 = addition_height/2;
			Cx = (d2*d2)/(2*d1) - d1/2;
			radius = Cx + d1;

			translate([ff,0])
			difference(){
				translate([Cx,0])
				circle(r=radius);

				translate([0+ff,-radius-5])
				square([radius*2+10,radius*2+10]);
			}
		}
		else{
			echo(str("WARNING: case_additions shape '", addition_shape, "' has zero or negative dimensions (width=", addition_width, ", height=", addition_height, ") — skipping."));
		}
	}
	else if (addition_shape=="rr" || addition_shape=="-rr"){
		if (addition_width > 0 && addition_height > 0){
			translate([addition_corner_radius,addition_corner_radius])
			offset(r=addition_corner_radius)
			square([addition_width-addition_corner_radius*2,addition_height-addition_corner_radius*2]);
		}
	}
	else if (addition_shape=="crr" || addition_shape=="-crr"){
		if (addition_width > 0 && addition_height > 0){
			offset(r=addition_corner_radius)
			square([addition_width-addition_corner_radius*2,addition_height-addition_corner_radius*2],center=true);
		}
	}
	else if (addition_shape=="rr1" || addition_shape=="-rr1"){
		rotate([0,0,0])
		translate([0,-ff])
		if (addition_width > 0 && addition_height > 0){
			half_rounded_rectangle(addition_height,addition_width,addition_corner_radius);
		}
	}
	else if (addition_shape=="rr2" || addition_shape=="-rr2"){
		translate([-ff,0])
		rotate([0,0,-90])
		if (addition_width > 0 && addition_height > 0){
			half_rounded_rectangle(addition_width,addition_height,addition_corner_radius);
		}
	}
	else if (addition_shape=="rr3" || addition_shape=="-rr3"){
		translate([0,ff])
		rotate([0,0,180])
		if (addition_width > 0 && addition_height > 0){
			half_rounded_rectangle(addition_height,addition_width,addition_corner_radius);
		}
	}		
	else if (addition_shape=="rr4" || addition_shape=="-rr4"){
		translate([ff,0])
		rotate([0,0,90])
		if (addition_width > 0 && addition_height > 0){
			half_rounded_rectangle(addition_width,addition_height,addition_corner_radius);
		}
	}
	else if (addition_shape=="oa1" || addition_shape=="-oa1"){
		translate([-ff,-ff])
		if (addition_corner_radius > 0){
			translate([-addition_corner_radius,-addition_corner_radius])
			create_cutting_tool_2d(0, addition_corner_radius*2);
		}
	}
	else if (addition_shape=="oa2" || addition_shape=="-oa2"){
		translate([-ff,ff])
		if (addition_corner_radius > 0){
			translate([-addition_corner_radius,addition_corner_radius])
			create_cutting_tool_2d(-90, addition_corner_radius*2);
		}
	}
	else if (addition_shape=="oa3" || addition_shape=="-oa3"){
		translate([ff,ff])
		if (addition_corner_radius > 0){
			translate([addition_corner_radius,addition_corner_radius])
			create_cutting_tool_2d(180, addition_corner_radius*2);
		}
	}
	else if (addition_shape=="oa4" || addition_shape=="-oa4"){
		translate([ff,-ff])
		if (addition_corner_radius > 0){
			translate([addition_corner_radius,-addition_corner_radius])
			create_cutting_tool_2d(90, addition_corner_radius*2);
		}
	}
	// Anything else is a typo or an unimplemented shape name — it would otherwise
	// produce no geometry and no message at all. ped1-4 and cyl1-4 reach here with
	// nothing to draw by design (they are placed by their own modules), so skip them.
	else if (addition_shape != undef
	      && addition_shape != "ped1" && addition_shape != "ped2"
	      && addition_shape != "ped3" && addition_shape != "ped4"
	      && addition_shape != "cyl1" && addition_shape != "cyl2"
	      && addition_shape != "cyl3" && addition_shape != "cyl4"){
		echo(str("WARNING: unrecognised case_additions shape '", addition_shape, "'; nothing was added. Check the shape name against the list in openings_and_additions.txt"));
	}
}

// Iterates the case additions vector and linear-extrudes each addition that has a
// positive thickness (non-zero height shapes like slide-in tabs or pedestals).
// Negative-shape entries are ignored here when is_sub=false.
// @param c_a  Case additions vector (rows of addition definitions)
// Iterates the case additions vector and linear-extrudes each entry whose shape
// matches the requested mode: pass is_sub=false to process positive additions
// (shapes without a leading "-"), or is_sub=true to process subtractions
// (shapes with a leading "-", extruded slightly oversized to ensure clean cuts).
// @param c_a     Case additions vector (rows of addition definitions)
// @param is_sub  false = add positive shapes; true = subtract negative shapes
module apply_flex_height_shapes(c_a, is_sub, hl=false, grow=0){
	if (len(c_a)>0){
		for(i = [0 : len(c_a)-1]){
			addition = c_a[i]; //0:ID, 1:x, 2:y, 3:width,  4:height, 5:shape, 6:thickness, 7:trim_above, 8:trim_below, 9:trim_to_right, 10:trim_to_left, 11:corner_radius, 12:other

			addition_ID = addition[0];
			addition_x = addition[1];
			addition_y = addition[2];
			addition_width     = is_sub ? addition[3]+ff : addition[3];
			addition_height    = is_sub ? addition[4]+ff : addition[4];
			addition_thickness = (is_laser_cut && generate=="first layer for SVG/DXF file") ? 0
			                   : is_sub ? addition[6]+ff : addition[6];
			addition_shape = addition[5];
			addition_trim_above = addition[7];
			addition_trim_below = addition[8];
			addition_trim_to_right = addition[9];
			addition_trim_to_left = addition[10];
			addition_corner_radius = addition[11];

			is_negative = search("-", addition_shape) != [];
			if(addition_thickness>0 && is_sub==is_negative){
				oa_geom(addition_ID, hl)
				translate([0, 0, is_sub ? -kt/2-ff : -kt/2])
				linear_extrude(height=addition_thickness+grow)
				// grow: keyguard_underside_trim() spreads and raises the cut slightly (see there)
				if (grow == 0) build_trimmed_addition(addition_x,addition_y,addition_width, addition_height, addition_shape, addition_trim_above, addition_trim_below, addition_trim_to_right, addition_trim_to_left,addition_corner_radius);
				else offset(delta=grow) build_trimmed_addition(addition_x,addition_y,addition_width, addition_height, addition_shape, addition_trim_above, addition_trim_below, addition_trim_to_right, addition_trim_to_left,addition_corner_radius);
			}
		}
	}
}

// Builds a 2D addition shape and applies optional clipping on each side using the
// trim_above/below/left/right values from the case additions vector.
// @param addition_x             X offset from the coordinate origin in mm
// @param addition_y             Y offset from the coordinate origin in mm
// @param addition_width         Shape width in mm
// @param addition_height        Shape height in mm
// @param addition_shape         Shape code string
// @param addition_trim_above    Y coordinate above which to clip (−999 = no clip)
// @param addition_trim_below    Y coordinate below which to clip (−999 = no clip)
// @param addition_trim_to_right X coordinate to the right of which to clip (−999 = no clip)
// @param addition_trim_to_left  X coordinate to the left of which to clip (−999 = no clip)
// @param addition_corner_radius Corner radius in mm
module build_trimmed_addition(addition_x,addition_y,addition_width, addition_height, addition_shape, addition_trim_above, addition_trim_below, addition_trim_to_right, addition_trim_to_left,addition_corner_radius){
	x0 = (generate_keyguard) ? kx0 : case_x0;
	y0 = (generate_keyguard) ? ky0 : case_y0;
	
	difference(){
		translate([x0+addition_x ,y0+addition_y])
		build_addition(addition_width, addition_height, addition_shape, addition_corner_radius);

		if (addition_trim_below > -999){
			translate([0,-kh+addition_trim_below])
			square([kw*2,kh*2],center=true);
		}
		if (addition_trim_above > -999){
			translate([0,kh+addition_trim_above])
			square([kw*2,kh*2],center=true);
		}
		if (addition_trim_to_right > -999){
			translate([addition_trim_to_right,0])
			square([kw*2,kh*2],center=true);
		}
		if (addition_trim_to_left > -999){
			translate([-kw+addition_trim_to_left,0])
			square([kw*2,kh*2],center=true);
		}
	}
}


// Places horizontal cylinder additions (cyl1-4) from the case additions vector,
// used to add bar-shaped protrusions on the top, right, bottom, or left edges.
// @param case_posts  Case additions vector containing cyl1/cyl2/cyl3/cyl4 entries
module add_case_cylinders(case_posts){
	x0 = (generate_keyguard) ? kx0 : case_x0;
	y0 = (generate_keyguard) ? ky0 : case_y0;
	
	for(i = [0 : len(case_posts)-1]){
		addition = case_posts[i]; //0:ID, 1:x, 2:y, 3:width,  4:height, 5:shape, 6:thickness, 7:trim_above, 8:trim_below, 9:trim_to_right, 10:trim_to_left, 11:corner_radius, 12:other
		
		addition_x = addition[1];
		addition_y = addition[2];
		addition_width = addition[3];
		addition_height = addition[4];
		s = addition[5];
		addition_shape = ((s=="rr1" || s=="rr2" || s=="rr3" || s=="rr4")  && addition[11]==0) ? "r" : s;
		addition_thickness = addition[6];
			
		translate([addition_x,addition_y])
		if (addition_shape=="cyl1"){
			if (addition_width > 0){
				translate([x0,y0+addition_width/2-ff,-kt/2+addition_thickness/2+addition_height])
				rotate([0,0,90])
				rotate([0,90,0])
				cylinder(d=addition_thickness,h=addition_width,center=true);
			}
		}
		else if (addition_shape=="cyl2"){
			if (addition_width > 0){
				translate([x0+addition_width/2-ff,y0,-kt/2+addition_thickness/2+addition_height])
				rotate([0,90,0])
				cylinder(d=addition_thickness,h=addition_width,center=true);
			}
		}
		else if (addition_shape=="cyl3"){
			if (addition_width > 0){
				translate([x0,y0-addition_width/2+ff,-kt/2+addition_thickness/2+addition_height])
				rotate([0,0,90])
				rotate([0,90,0])
				cylinder(d=addition_thickness,h=addition_width,center=true);
			}
		}
		else if (addition_shape=="cyl4"){
			if (addition_width > 0){
				translate([x0-addition_width/2+ff,y0,-kt/2+addition_thickness/2+addition_height])
				rotate([0,90,0])
				cylinder(d=addition_thickness,h=addition_width,center=true);
			}
		}
	}
}
// Generates a 2D rectangle with two rounded corners on one end (a half-rounded
// rectangle), used as the profile for snap-in tab shapes.
// @param h1  Height of the shape in mm
// @param w1  Width of the shape in mm
// @param cr  Corner radius applied to the two rounded corners in mm
module half_rounded_rectangle(h1,w1,cr){
	difference(){
        translate([-w1/2,0,0])
        square([w1,h1]);
        
        translate([-w1/2+cr-ff,h1-cr+ff,0])
        difference(){
			square(size=cr*2,center=true);
            circle(cr);
            translate([0,-cr/2-ff,0])
            square([(cr+ff)*2,cr+ff],center=true);
            
            translate([cr/2+ff,0,0])
            square([cr+ff,(cr+ff)*2],center=true);
		}

        translate([w1/2-cr+ff,h1-cr+ff,0])
        difference(){
			square(size=cr*2,center=true);
            circle(cr);
            translate([0,-cr/2-ff,0])
            square([(cr+ff)*2,cr+ff],center=true);
            
            translate([-cr/2-ff,0,0])
            square([cr+ff,(cr+ff)*2],center=true);
		}
    }
}

// Iterates the case additions vector and adds clip-on strap pedestals for ped1-4
// entries (manually placed pedestals on the top, left, bottom, or right edge).
// @param c_a  Case additions vector containing ped1/ped2/ped3/ped4 entries
module add_manual_mount_pedestals(c_a,hl=false){
	x0 = (generate_keyguard) ? kx0 : case_x0;
	y0 = (generate_keyguard) ? ky0 : case_y0;
	
	for(i = [0 : len(c_a)-1]){
		addition = c_a[i]; //0:ID, 1:x, 2:y, 3:width,  4:height, 5:shape, 6:thickness, 7:trim_above, 8:trim_below, 9:trim_to_right, 10:trim_to_left, 11:corner_radius, 12:other
		
		addition_ID = addition[0];
		addition_x = addition[1];
		addition_y = addition[2];
		s = addition[5];
		addition_shape = ((s=="rr1" || s=="rr2" || s=="rr3" || s=="rr4")  && addition[11]==0) ? "r" : s;
			
		oa_geom(addition_ID, hl)
		translate([addition_x,addition_y])
		if(addition_shape=="ped1"){
			translate([x0,y0-manual_pedestal_edge_inset,kt/2])
			rotate([0,0,-90])
			linear_extrude(height=pedestal_height,scale=pedestal_taper)
			square([pedestal_base_size,vertical_pedestal_width],center=true);
		}
		else if(addition_shape=="ped2"){
			translate([x0-manual_pedestal_edge_inset,y0,kt/2])
			rotate([0,0,0])
			linear_extrude(height=pedestal_height,scale=pedestal_taper)
			square([pedestal_base_size,horizontal_pedestal_width],center=true);
		}
		else if(addition_shape=="ped3"){
			translate([x0,y0+manual_pedestal_edge_inset,kt/2])
			rotate([0,0,-90])
			linear_extrude(height=pedestal_height,scale=pedestal_taper)
			square([pedestal_base_size,vertical_pedestal_width],center=true);
		}
		else if(addition_shape=="ped4"){
			translate([x0+manual_pedestal_edge_inset,y0,kt/2])
			rotate([0,0,0])
			linear_extrude(height=pedestal_height,scale=pedestal_taper)
			square([pedestal_base_size,horizontal_pedestal_width],center=true);
		}
	}
}

// Iterates the case additions vector and cuts the wedge-shaped grooves that
// correspond to manually placed ped1-4 pedestals, for clip-on strap attachment.
// @param c_a  Case additions vector containing ped1/ped2/ped3/ped4 entries
module cut_manual_mount_pedestal_slots(c_a,hl=false){
	x0 = (generate_keyguard) ? kx0 : case_x0;
	y0 = (generate_keyguard) ? ky0 : case_y0;
	
	for(i = [0 : len(c_a)-1]){
		addition = c_a[i]; //0:ID, 1:x, 2:y, 3:width,  4:height, 5:shape, 6:thickness, 7:trim_above, 8:trim_below, 9:trim_to_right, 10:trim_to_left, 11:corner_radius, 12:other
		
		addition_ID = addition[0];
		addition_x = addition[1];
		addition_y = addition[2];
		s = addition[5];
		addition_shape = ((s=="rr1" || s=="rr2" || s=="rr3" || s=="rr4")  && addition[11]==0) ? "r" : s;
			
		oa_geom(addition_ID, hl)
		translate([x0+addition_x,y0+addition_y])
		if(addition_shape=="ped1"){
			translate([vertical_slot_width/2,-manual_pedestal_slot_inset-kec,vertical_offset])
			rotate([90,0,-90])
			linear_extrude(height = vertical_slot_width)
			polygon(points=[[0,0],[groove_slot_width,0],[groove_slot_width+groove_slant,groove_depth],[groove_slant,groove_depth]]);
		}
		else if(addition_shape=="ped3"){
			translate([-vertical_slot_width/2,manual_pedestal_slot_inset+kec,vertical_offset])
			rotate([90,0,90])
			linear_extrude(height = vertical_slot_width)
			polygon(points=[[0,0],[groove_slot_width,0],[groove_slot_width+groove_slant,groove_depth],[groove_slant,groove_depth]]);
		}
		else if(addition_shape=="ped2"){
			translate([-kec-manual_pedestal_slot_inset,-horizontal_slot_width/2,vertical_offset])
			rotate([90,0,180])
			linear_extrude(height = horizontal_slot_width)
			polygon(points=[[0,0],[groove_slot_width,0],[groove_slot_width+groove_slant,groove_depth],[groove_slant,groove_depth]]);
		}
		else if(addition_shape=="ped4"){
			translate([kec+manual_pedestal_slot_inset,horizontal_slot_width/2,vertical_offset])
			rotate([90,0,0])
			linear_extrude(height = horizontal_slot_width)
			polygon(points=[[0,0],[groove_slot_width,0],[groove_slot_width+groove_slant,groove_depth],[groove_slant,groove_depth]]);
		}
	}
}

// Renders translucent overlays for every O&A row whose ID is "#" — across the
// four standard vectors (screen_openings, case_openings, tablet_openings,
// case_additions) plus their m_* manual-vector siblings. Each underlying
// iteration module is invoked a second time with hl=true so only "#" rows are
// emitted, wrapped in oa_highlight_color via oa_geom(). Called from keyguard()
// and lc_keyguard() outside the main difference() block so overlays appear as
// positive solids (the previous "#" preview-only debug modifier did not
// survive F6 render or 3MF export, hiding the highlights from the web
// app). The depth parameter mirrors the corresponding cut depth so highlight
// geometry matches the cut shape.
// @param depth  Cut depth used by the main keyguard cuts (kt for 3D, 0 for laser-cut)
// @param sat_d  Screen-area cut depth (sat for 3D, 0 for laser-cut)
// @param cheat  Forwarded "yes"/"no" cheat flag controlling the same conditions
//               that gate the real cuts inside keyguard()
// @param on_frame  true when generating the keyguard FRAME. The frame cuts its
//               openings differently from keyguard(): everything at
//               keyguard_frame_thickness, case openings inside the frame body's
//               unequal-case-opening shift, screen openings anchored to the
//               screen (outside that shift) with the "keyguard_cell" cut region,
//               and only when cut_cell_openings_and_bars_through_frame is "yes".
//               Mirror that here, or the frame's "#" rows produce no overlay at
//               all — which is what used to happen: the frame branch never
//               called this module.
module render_oa_highlights(depth, sat_d, cheat="no", on_frame=false) {
	// The frame body's own shift (keyguard_frame()'s `trans`). Case openings are
	// cut inside it; screen openings are cut outside it (the screen does not move
	// for an unequal case opening, only the frame does).
	frame_trans = (has_case)
		? [-unequal_left_side_offset,-unequal_bottom_side_offset,0]
		: [-unequal_tablet_left_side_offset,-unequal_tablet_bottom_side_offset,0];

	if (on_frame) {
		// Screen openings cut through the frame (region "keyguard_cell", frame depth),
		// only when cells and bars are (cut_cell_openings_and_bars_through_frame).
		if(!is_undef(screen_openings) && len(screen_openings)>0 && type_of_tablet!="blank"){
			if(cut_cell_openings_and_bars_through_frame=="yes"){
				if(is_v2(screen_openings)) cut_screen_openings_v2(screen_openings, depth, hl=true, on_frame=true);
				else                       cut_screen_openings   (screen_openings, depth, hl=true, on_frame=true);
			}
			if(is_3d_printed){
				if(is_v2(screen_openings)) adding_plastic_v2(screen_openings, "screen", hl=true, on_frame=true);
				else                       adding_plastic   (screen_openings, "screen", hl=true, on_frame=true);
			}
		}
		if(len(m_s_o)>0 && type_of_tablet!="blank"){
			if(cut_cell_openings_and_bars_through_frame=="yes"){
				if(is_v2(m_s_o)) cut_screen_openings_v2(m_s_o, depth, hl=true, on_frame=true);
				else             cut_screen_openings   (m_s_o, depth, hl=true, on_frame=true);
			}
			if(is_3d_printed){
				if(is_v2(m_s_o)) adding_plastic_v2(m_s_o, "screen", hl=true, on_frame=true);
				else             adding_plastic   (m_s_o, "screen", hl=true, on_frame=true);
			}
		}

		// Case openings — cut in the frame body's shifted space.
		translate(frame_trans){
			if(!is_undef(case_openings) && len(case_openings)>0){
				if(is_v2(case_openings)) cut_case_openings_v2(case_openings, depth, hl=true);
				else                     cut_case_openings   (case_openings, depth, hl=true);
				if(is_3d_printed){
					if(is_v2(case_openings)) adding_plastic_v2(case_openings, "case", hl=true);
					else                     adding_plastic   (case_openings, "case", hl=true);
				}
			}
			if(len(m_c_o)>0){
				if(is_v2(m_c_o)) cut_case_openings_v2(m_c_o, depth, hl=true);
				else             cut_case_openings   (m_c_o, depth, hl=true);
				if(is_3d_printed){
					if(is_v2(m_c_o)) adding_plastic_v2(m_c_o, "case", hl=true);
					else             adding_plastic   (m_c_o, "case", hl=true);
				}
			}

			// Full-height case additions (thickness 0). These shape the frame's own
			// OUTLINE via case_opening_blank_2d — that is how a "-" row subtracts
			// plastic from the frame edge — so they must be highlighted here too,
			// extruded to the FRAME's thickness rather than the keyguard's. Same
			// gate case_opening_blank_2d uses. (2D shapes; the extrude keeps them
			// from mixing 2D and 3D at the top level.)
			if(add_symmetric_openings=="no" && has_case && cheat=="no"){
				linear_extrude(height=depth, center=true){
					if(!is_undef(case_additions) && len(case_additions)>0){
						if(is_v2(case_additions)) add_case_full_height_shapes_v2(case_additions, "add", hl=true);
						else                      add_case_full_height_shapes   (case_additions, "add", hl=true);
						if(is_v2(case_additions)) add_case_full_height_shapes_v2(case_additions, "sub", hl=true);
						else                      add_case_full_height_shapes   (case_additions, "sub", hl=true);
					}
					if(len(m_c_a)>0){
						if(is_v2(m_c_a)) add_case_full_height_shapes_v2(m_c_a, "add", hl=true);
						else             add_case_full_height_shapes   (m_c_a, "add", hl=true);
						if(is_v2(m_c_a)) add_case_full_height_shapes_v2(m_c_a, "sub", hl=true);
						else             add_case_full_height_shapes   (m_c_a, "sub", hl=true);
					}
				}
			}

			// Case additions the frame BUILDS on its surface: the "+" flex-height
			// shapes and the manual strap pedestals (with their slots), at frame
			// thickness and inside the frame body's shift.
			if(!is_undef(case_additions) && len(case_additions)>0 && cheat=="no"){
				if(is_v2(case_additions)) apply_flex_height_shapes_v2(case_additions, false, hl=true);
				else                      apply_flex_height_shapes   (case_additions, false, hl=true);
				if(!is_laser_cut){
					if(is_v2(case_additions)) add_manual_mount_pedestals_v2(case_additions, depth, hl=true);
					else                      add_manual_mount_pedestals   (case_additions, hl=true);
					if(is_v2(case_additions)) cut_manual_mount_pedestal_slots_v2(case_additions, hl=true);
					else                      cut_manual_mount_pedestal_slots   (case_additions, hl=true);
				}
			}
			if(len(m_c_a)>0 && cheat=="no"){
				if(is_v2(m_c_a)) apply_flex_height_shapes_v2(m_c_a, false, hl=true);
				else             apply_flex_height_shapes   (m_c_a, false, hl=true);
				if(!is_laser_cut){
					if(is_v2(m_c_a)) add_manual_mount_pedestals_v2(m_c_a, depth, hl=true);
					else             add_manual_mount_pedestals   (m_c_a, hl=true);
					if(is_v2(m_c_a)) cut_manual_mount_pedestal_slots_v2(m_c_a, hl=true);
					else             cut_manual_mount_pedestal_slots   (m_c_a, hl=true);
				}
			}
		}

		// Outside the frame body's shift — keyguard_frame() cuts these in the outer
		// difference(), not inside translate(trans): the "-" flex-height shapes, and
		// the tablet openings (which use kt, not the frame thickness).
		if(!is_undef(case_additions) && len(case_additions)>0 && cheat=="no"){
			if(is_v2(case_additions)) apply_flex_height_shapes_v2(case_additions, true, hl=true);
			else                      apply_flex_height_shapes   (case_additions, true, hl=true);
		}
		if(len(m_c_a)>0 && cheat=="no"){
			if(is_v2(m_c_a)) apply_flex_height_shapes_v2(m_c_a, true, hl=true);
			else             apply_flex_height_shapes   (m_c_a, true, hl=true);
		}
		if(!is_undef(tablet_openings) && len(tablet_openings)>0 && tablet_height>0 && tablet_width>0 && cheat=="no"){
			if(is_v2(tablet_openings)) cut_tablet_openings_v2(tablet_openings, depth, hl=true);
			else                       cut_tablet_openings   (tablet_openings, depth, hl=true);
		}
		if(len(m_t_o)>0 && tablet_height>0 && tablet_width>0 && cheat=="no"){
			if(is_v2(m_t_o)) cut_tablet_openings_v2(m_t_o, depth, hl=true);
			else             cut_tablet_openings   (m_t_o, depth, hl=true);
		}
	}
	else {
	// Screen openings — cuts and positive plastic (bumps/ridges/text/svg)
	if(!is_undef(screen_openings) && len(screen_openings)>0 && type_of_tablet!="blank"){
		screen_openings_cut(screen_openings, sat_d, hl=true);
		if(is_3d_printed) keyguard_underside_trim(cheat) screen_openings_build(screen_openings, hl=true);
	}
	if(len(m_s_o)>0 && type_of_tablet!="blank"){
		screen_openings_cut(m_s_o, sat_d, hl=true);
		if(is_3d_printed) keyguard_underside_trim(cheat) screen_openings_build(m_s_o, hl=true);
	}

	// Case openings — cuts (translated by unequal_opening to match keyguard())
	// and positive plastic
	unequal_opening = (!has_frame) ? [-unequal_left_side_offset,-unequal_bottom_side_offset,0] : [0,0,0];
	if(!is_undef(case_openings) && len(case_openings)>0 && has_case && !(has_frame && generate=="keyguard") && cheat=="no"){
		translate(unequal_opening) {
			if(is_v2(case_openings)) cut_case_openings_v2(case_openings, depth, hl=true);
			else                     cut_case_openings   (case_openings, depth, hl=true);
		}
	}
	if(len(m_c_o)>0 && has_case && !(has_frame && generate=="keyguard") && cheat=="no"){
		translate(unequal_opening) {
			if(is_v2(m_c_o)) cut_case_openings_v2(m_c_o, depth, hl=true);
			else             cut_case_openings   (m_c_o, depth, hl=true);
		}
	}
	if(!is_undef(case_openings) && len(case_openings)>0 && is_3d_printed && has_case && !has_frame && cheat=="no"){
		keyguard_underside_trim(cheat) translate(unequal_opening) {
			if(is_v2(case_openings)) adding_plastic_v2(case_openings, "case", hl=true);
			else                     adding_plastic   (case_openings, "case", hl=true);
		}
	}
	if(len(m_c_o)>0 && is_3d_printed && has_case && !has_frame && cheat=="no"){
		keyguard_underside_trim(cheat) translate(unequal_opening) {
			if(is_v2(m_c_o)) adding_plastic_v2(m_c_o, "case", hl=true);
			else             adding_plastic   (m_c_o, "case", hl=true);
		}
	}

	// Tablet openings — cuts. Same !has_frame gate as keyguard()'s own cut: with a
	// frame these belong to the frame, so the keyguard must not ghost them either.
	if(!is_undef(tablet_openings) && len(tablet_openings)>0 && tablet_height>0 && tablet_width>0 && cheat=="no" && !has_frame){
		if(is_v2(tablet_openings)) cut_tablet_openings_v2(tablet_openings, depth, hl=true);
		else                       cut_tablet_openings   (tablet_openings, depth, hl=true);
	}
	if(len(m_t_o)>0 && tablet_height>0 && tablet_width>0 && cheat=="no" && !has_frame){
		if(is_v2(m_t_o)) cut_tablet_openings_v2(m_t_o, depth, hl=true);
		else             cut_tablet_openings   (m_t_o, depth, hl=true);
	}

	// Supports — the bar alone; its fillets need the finished keyguard
	keyguard_supports_highlight(depth, cheat);

	// Case additions — both positive (add) and negative (sub) entries,
	// flex-height and full-height variants, plus manual-mount pedestals/slots.
	// With a frame these are built on the FRAME (keyguard() skips them), so the
	// keyguard must not ghost them either — the frame's own pass highlights them.
	if(!is_undef(case_additions) && len(case_additions)>0 && has_case && !has_frame){
		if(is_v2(case_additions)) apply_flex_height_shapes_v2(case_additions, false, hl=true);
		else                      apply_flex_height_shapes   (case_additions, false, hl=true);
		if(is_v2(case_additions)) apply_flex_height_shapes_v2(case_additions, true,  hl=true);
		else                      apply_flex_height_shapes   (case_additions, true,  hl=true);
		// add_case_full_height_shapes emits 2D shapes (build_addition is 2D); they
		// only become 3D inside case_opening_blank's linear_extrude. Wrap here so
		// the overlay shapes are extruded to full keyguard thickness instead of
		// triggering "Mixing 2D and 3D objects" warnings at the top level.
		linear_extrude(height=kt, center=true) {
			if(is_v2(case_additions)) add_case_full_height_shapes_v2(case_additions, "add", hl=true);
			else                      add_case_full_height_shapes   (case_additions, "add", hl=true);
			if(is_v2(case_additions)) add_case_full_height_shapes_v2(case_additions, "sub", hl=true);
			else                      add_case_full_height_shapes   (case_additions, "sub", hl=true);
		}
		if(!is_laser_cut){
			if(is_v2(case_additions)) add_manual_mount_pedestals_v2(case_additions, hl=true);
			else                      add_manual_mount_pedestals   (case_additions, hl=true);
			if(is_v2(case_additions)) cut_manual_mount_pedestal_slots_v2(case_additions, hl=true);
			else                      cut_manual_mount_pedestal_slots   (case_additions, hl=true);
		}
	}
	if(len(m_c_a)>0 && has_case && !has_frame){
		if(is_v2(m_c_a)) apply_flex_height_shapes_v2(m_c_a, false, hl=true);
		else             apply_flex_height_shapes   (m_c_a, false, hl=true);
		if(is_v2(m_c_a)) apply_flex_height_shapes_v2(m_c_a, true,  hl=true);
		else             apply_flex_height_shapes   (m_c_a, true,  hl=true);
		linear_extrude(height=kt, center=true) {
			if(is_v2(m_c_a)) add_case_full_height_shapes_v2(m_c_a, "add", hl=true);
			else             add_case_full_height_shapes   (m_c_a, "add", hl=true);
			if(is_v2(m_c_a)) add_case_full_height_shapes_v2(m_c_a, "sub", hl=true);
			else             add_case_full_height_shapes   (m_c_a, "sub", hl=true);
		}
		if(!is_laser_cut){
			if(is_v2(m_c_a)) add_manual_mount_pedestals_v2(m_c_a, hl=true);
			else             add_manual_mount_pedestals   (m_c_a, hl=true);
			if(is_v2(m_c_a)) cut_manual_mount_pedestal_slots_v2(m_c_a, hl=true);
			else             cut_manual_mount_pedestal_slots   (m_c_a, hl=true);
		}
	}

	// Customizer-driven embossed/engraved text. The original engrave_emboss_instruction
	// uses the `#` preview-only debug modifier, which OpenSCAD silently drops in F6
	// render and 3MF/STL export — so the wasm viewport never shows it. Highlighting
	// is especially valuable for engraved text accidentally placed inside a cell,
	// where the clinician otherwise has no visual cue.
	if (text != "" && text_depth != 0)
		color(oa_highlight_color) engrave_emboss_instruction_hl();
	}   // end !on_frame
}


// Produces a cutting solid that trims the keyguard down to exactly the screen area
// (swm × shm), removing everything outside the screen boundary.
module trim_to_the_screen(){
	difference(){
		cube([1000,1000,100],true);
		cube([swm-2*ff,shm-2*ff,100+ff*4],true);
	}
}

// Produces a cutting solid that trims the keyguard to the user-defined rectangular
// region (trim_to_rectangle_lower_left / upper_right parameters).
// t is the thickness of the part being cut: kt for the 3D-printed keyguard,
// 0 for the flat (2D) laser-cut outline.
module trim_to_rectangle(t=kt){
	x0 = (generate_keyguard) ? kx0 : case_x0;
	y0 = (generate_keyguard) ? ky0 : case_y0;
	
	major_dim = (!has_case) ? max(tablet_width,tablet_height) : max(kw,kh);
	minor_dim = (!has_case) ? min(tablet_width,tablet_height): min(kw,kh);
	
	x1 = t_t_r_ll[0];
	y1 = t_t_r_ll[1];
	x2 = t_t_r_ur[0];
	y2 = t_t_r_ur[1];
	
	w1=x2-x1;
	h1=y2-y1;
	
	final_rotation = (is_landscape) ? [0,0,0] : [0,0,-90];

	translate([x0+w1/2+x1,y0+h1/2+y1,0])
	if (t > 0){
		difference(){
			rotate(final_rotation)
			cube([major_dim*3,minor_dim*3,t+ff*2],true);
			
			cube([w1-ff,h1-ff,t+ff*4],true);
		}
	}
	else{ //to be laser cut
		difference(){
			rotate(final_rotation)
			square([major_dim*3,minor_dim*3],true);
			
			square([w1-ff,h1-ff],true);
		}
	}
}

// Produces a tall rectangular cutting solid that removes the entire screen area
// from the bottom of the keyguard (used as a helper for SVG layer output).
// t is the thickness of the part being cut: kt for the keyguard,
// keyguard_frame_thickness when the same cut is made on the keyguard frame.
module cut_screen(t=kt){
	if (t > 0){
		translate([screen_x0,screen_y0,-t/2-ff-50])
		cube([swm,shm,100]);
	}
	else{ //to be laser cut
		translate([screen_x0,screen_y0])
		square([swm,shm]);
	}
}

// Produces a tall rectangular cutting solid that removes the entire app area from
// the keyguard. Without keyguard inset mode the app fills the screen, so this cuts
// exactly what cut_screen() does; with it on, the border around the app is left behind.
// t is the thickness of the part being cut: kt for the keyguard,
// keyguard_frame_thickness when the same cut is made on the keyguard frame.
module cut_app(t=kt){
	if (t > 0){
		translate([app_x0,app_y0,-t/2-ff-50])
		cube([awm,ahm,100]);
	}
	else{ //to be laser cut
		translate([app_x0,app_y0])
		square([awm,ahm]);
	}
}

// Produces a tall rectangular cutting solid that removes the entire grid area from
// the keyguard (used as a helper for SVG layer output).
// t is the thickness of the part being cut: kt for the keyguard,
// keyguard_frame_thickness when the same cut is made on the keyguard frame.
// Emits nothing when there is no grid to hide (zero rows or zero columns).
// grid_width/grid_height are still perfectly good numbers in that case — they're
// just the screen less its padding and bars — so without this test "hide the grid
// region" would carve that whole area out of a design that never had a grid in it.
module cut_grid(t=kt){
	if (column_count>0 && row_count>0){
		if (t > 0){
			translate([grid_x0,grid_y0,-t/2-ff])
			cube([gwm,ghm,100]);
		}
		else{ //to be laser cut
			translate([grid_x0,grid_y0])
			square([gwm,ghm]);
		}
	}
}

// Cuts the triangular snap-in grooves into the keyguard frame at the positions
// where the inner keyguard's snap-in tabs will engage — only on the edges a latch
// meets (side_latches, top_groove, bottom_groove).
// Grooves are centred on the screen area thickness (sat) so that they align with
// the tabs when sat < kt (screen area thinner than the full keyguard body).
module snap_in_tab_grooves(){
	// the top and bottom grooves stand on the opening's edges, which post_overhang moves
	// out to the far wall of the post notches (0 unless a keyguard on posts needs it)
	edge_y = keyguard_height/2 + post_overhang;

	if (side_latches){
		translate([keyguard_width/2-ff,0,-keyguard_frame_thickness/2+sat/2])
		make_snap_ins(groove_size,groove_width);

		translate([-keyguard_width/2+ff,0,-keyguard_frame_thickness/2+sat/2])
		rotate([0,0,180])
		make_snap_ins(groove_size,groove_width);

		translate([keyguard_width/2+.6,0,-keyguard_frame_thickness/2+sat/2-.05-ff])
		cube([snap_in_size+.5,2,sat-.5],center=true);

		translate([-keyguard_width/2-.6,0,-keyguard_frame_thickness/2+sat/2-.05-ff])
		cube([snap_in_size+.5,2,sat-.5],center=true);
	}

	if (top_groove){
		translate([0,edge_y-ff,-keyguard_frame_thickness/2+sat/2])
		rotate([0,0,90])
		make_snap_ins(groove_size,groove_width);

		translate([0,edge_y+.6,-keyguard_frame_thickness/2+sat/2-.05-ff])
		cube([2,snap_in_size+.5,sat-.5],center=true);
	}

	if (bottom_groove){
		translate([0,-edge_y+ff,-keyguard_frame_thickness/2+sat/2])
		rotate([0,0,-90])
		make_snap_ins(groove_size,groove_width);

		translate([0,-edge_y-.6,-keyguard_frame_thickness/2+sat/2-.05-ff])
		cube([2,snap_in_size+.5,sat-.5],center=true);
	}
}


// Adds the triangular snap-in tab protrusions to the edges of the inner keyguard
// that click into the corresponding grooves in the keyguard frame.
// Tabs are centred on the screen area thickness (sat) so that when sat < kt the tab
// sits at the screen-area midpoint rather than the overall keyguard midpoint.
module add_snap_ins(){
	tab_z = sat/2 - kt/2; // Z offset: 0 when sat==kt, shifts toward screen face when sat<kt
	if (side_latches){
		translate([kw/2,0,tab_z])
		make_snap_ins(snap_in_size,snap_in_width);
		translate([kw/2+.4,0,tab_z-.5])
		cube([snap_in_size,1.5,sat-1],center=true);

		translate([-kw/2,0,tab_z])
		rotate([0,0,180])
		make_snap_ins(snap_in_size,snap_in_width);
		translate([-kw/2-.4,0,tab_z-.5])
		cube([snap_in_size,1.5,sat-1],center=true);
	}

	if(bottom_latch){
		// on the bottom edge, which grows by post_overhang (see post_overhang)
		translate([0,-kh/2-post_overhang,tab_z])
		rotate([0,0,-90])
		make_snap_ins(snap_in_size,snap_in_width);

		if(mount_keyguard_with=="snap-in tabs"){
			translate([0,-kh/2-post_overhang-.4,tab_z-.5])
			cube([1.5,snap_in_size,sat-1],center=true);
		}
	}

	if(top_latch){
		translate([0,kh/2,tab_z])
		rotate([0,0,90])
		make_snap_ins(snap_in_size,snap_in_width);
		translate([0,kh/2+.4,tab_z-.5])
		cube([1.5,snap_in_size,sat-1],center=true);
	}
}

// Extrudes a single triangular snap-in tab (or groove tooth) perpendicular to the
// keyguard edge.
// @param size   Height of the triangle in mm (how far the tab protrudes)
// @param width  Width of the tab along the edge in mm
module make_snap_ins(size,width){
	rotate([-90,0,0])
	translate([0,0,-width/2])
	linear_extrude(height=width)
	polygon([[0,-size],[size,0],[0,size]]);
}

// Imports and displays the screenshot SVG file as a semi-transparent colour overlay
// scaled to fit the screen area, for visual alignment of openings.
// @param thickness  Keyguard thickness in mm; used to position the overlay just below the top face
module show_screenshot(thickness){
	color(screenshotcolor,.5)
	translate([msh,msv,-thickness/2-0.5])
	resize([swm,shm,0])
	offset(delta = .005)
	import(file=screenshot_filename,center=true);
}

// Places engraved or embossed text on the keyguard by delegating to cut_opening()
// or place_addition(), positioning the text according to the region, alignment,
// angle, depth, and slide parameters.
module engrave_emboss_instruction(){
	x_start = (keyguard_region=="screen region") ? slide_horizontally/100 * swm : 
	          (keyguard_region=="case region") ? slide_horizontally/100 * cow :
			  slide_horizontally/100 * tw;
	x = (keyguard_location == "top surface") ? x_start : -x_start;
	y = (keyguard_region=="screen region") ? slide_vertically/100 * shm :
		(keyguard_region=="case region") ? slide_vertically/100 * coh :
		slide_vertically/100 * th;
	
	x0 = (keyguard_region=="screen region" && keyguard_location == "top surface") ? sx0 :
	     (keyguard_region=="screen region" && keyguard_location == "bottom surface") ? -sx0 :
		 (keyguard_region=="case region" && keyguard_location == "top surface") ? cox0 :
		 (keyguard_region=="case region" && keyguard_location == "bottom surface") ? -cox0 :
		 (keyguard_location == "top surface") ? tx0 : -tx0;
		 
	t_height = text_height;
	// V2 form: shape="text" + surface "t"/"b". cut_opening_v2, place_addition_v2,
	// and cut_opening_2d_v2 dispatch on the V2 form natively — no V1 ttext/btext
	// codes referenced here.
	surface = (keyguard_location == "top surface") ? "t" : "b";
	direction = (text_angle=="vertical downward") ? -90 :
	              (text_angle=="horizontal") ? 0 :
	              (text_angle=="vertical upward") ? 90 :
	              180;
	font_s  = font_style;                  // V2 string: "normal", "bold", "italic", "bold italic"
	h_align = text_horizontal_alignment;   // V2 string: "left", "center", "right"
	v_align = text_vertical_alignment;     // V2 string: "bottom", "baseline", "center", "top"
	cb = (is_laser_cut) ? -0.1 : text_depth;
	text_string = text;
	depth = sat;

	if(generate=="keyguard" || generate=="first half of keyguard" || generate=="second half of keyguard"){
		if (keyguard_region=="screen region"){
			if (cb > 0){
				translate([x0+x,sy0+y,sat-kt/2-ff])
				#place_addition_v2(10, t_height, "text", direction, direction, font_s, 0, h_align, v_align, cb, text_string, surface);
			}
			else{
				translate([x0+x,sy0+y,ff])
				#cut_opening_v2(0, t_height, "text", undef, surface, direction, v2_font_style_code(font_s), v2_h_align_code(h_align), v2_v_align_code(v_align), cb, text_string, depth*2,"screen");
			}
		}
		else{
			yb = (keyguard_region=="case region") ? coy0 : ty0;
			if (cb > 0){
				translate([x0+x,yb+y,kt/2-ff])
				#place_addition_v2(0, t_height, "text", direction, direction, font_s, 0, h_align, v_align, cb, text_string, surface);
			}
			else{
				translate([x0+x,yb+y,0])
				#cut_opening_v2(0, t_height, "text", undef, surface, direction, v2_font_style_code(font_s), v2_h_align_code(h_align), v2_v_align_code(v_align), cb, text_string, depth,"case");
			}
		}
	}
	else{ // first layer for SVG/DXF file
		if (keyguard_region=="screen region"){
			translate([x0+x,sy0+y,ff])
			#cut_opening_2d_v2(0, t_height, "text", undef, direction, cb);
		}
		else{
			yb = (keyguard_region=="case region") ? coy0 : ty0;
			translate([x0+x,yb+y,-ff])
			#cut_opening_2d_v2(0, t_height, "text", undef, direction, cb);
		}
	}
}

// Highlight-only mirror of engrave_emboss_instruction(). Identical positioning
// logic, but the `#` preview-only debug modifiers are stripped so the geometry
// survives F6/STL/3MF. Called from render_oa_highlights() wrapped in
// color(oa_highlight_color) to give the user a translucent ghost showing where
// their Customizer-driven embossed/engraved text will land — particularly
// useful for catching engraved text accidentally placed inside a cell.
module engrave_emboss_instruction_hl(){
	x_start = (keyguard_region=="screen region") ? slide_horizontally/100 * swm :
	          (keyguard_region=="case region") ? slide_horizontally/100 * cow :
			  slide_horizontally/100 * tw;
	x = (keyguard_location == "top surface") ? x_start : -x_start;
	y = (keyguard_region=="screen region") ? slide_vertically/100 * shm :
		(keyguard_region=="case region") ? slide_vertically/100 * coh :
		slide_vertically/100 * th;

	x0 = (keyguard_region=="screen region" && keyguard_location == "top surface") ? sx0 :
	     (keyguard_region=="screen region" && keyguard_location == "bottom surface") ? -sx0 :
		 (keyguard_region=="case region" && keyguard_location == "top surface") ? cox0 :
		 (keyguard_region=="case region" && keyguard_location == "bottom surface") ? -cox0 :
		 (keyguard_location == "top surface") ? tx0 : -tx0;

	t_height = text_height;
	surface = (keyguard_location == "top surface") ? "t" : "b";
	direction = (text_angle=="vertical downward") ? -90 :
	              (text_angle=="horizontal") ? 0 :
	              (text_angle=="vertical upward") ? 90 :
	              180;
	font_s  = font_style;
	h_align = text_horizontal_alignment;
	v_align = text_vertical_alignment;
	cb = (is_laser_cut) ? -0.1 : text_depth;
	text_string = text;
	depth = sat;

	if(generate=="keyguard" || generate=="first half of keyguard" || generate=="second half of keyguard"){
		if (keyguard_region=="screen region"){
			if (cb > 0){
				translate([x0+x,sy0+y,sat-kt/2-ff])
				place_addition_v2(10, t_height, "text", direction, direction, font_s, 0, h_align, v_align, cb, text_string, surface);
			}
			else{
				translate([x0+x,sy0+y,ff])
				cut_opening_v2(0, t_height, "text", undef, surface, direction, v2_font_style_code(font_s), v2_h_align_code(h_align), v2_v_align_code(v_align), cb, text_string, depth*2,"screen");
			}
		}
		else{
			yb = (keyguard_region=="case region") ? coy0 : ty0;
			if (cb > 0){
				translate([x0+x,yb+y,kt/2-ff])
				place_addition_v2(0, t_height, "text", direction, direction, font_s, 0, h_align, v_align, cb, text_string, surface);
			}
			else{
				translate([x0+x,yb+y,0])
				cut_opening_v2(0, t_height, "text", undef, surface, direction, v2_font_style_code(font_s), v2_h_align_code(h_align), v2_v_align_code(v_align), cb, text_string, depth,"case");
			}
		}
	}
	else{ // first layer for SVG/DXF file
		if (keyguard_region=="screen region"){
			translate([x0+x,sy0+y,ff])
			cut_opening_2d_v2(0, t_height, "text", undef, direction, cb);
		}
		else{
			yb = (keyguard_region=="case region") ? coy0 : ty0;
			translate([x0+x,yb+y,-ff])
			cut_opening_2d_v2(0, t_height, "text", undef, direction, cb);
		}
	}
}

// Echoes all non-default Customizer parameter values to the OpenSCAD console,
// grouped by category, to help users record their configuration.
module echo_settings(){
	echo();
	echo(keyguard_designer_version=keyguard_designer_version);
	echo();
	echo();
	echo("Customizer Settings");
	echo();
	echo();

	echo("---- Keyguard Basics ----");
		if (!is_3d_printed) echo(type_of_keyguard = type_of_keyguard);
		if (keyguard_thickness != 4) echo(keyguard_thickness = keyguard_thickness);
		if (screen_area_thickness != 4) echo(screen_area_thickness = screen_area_thickness);
		if (add_print_fins != "yes") echo(add_print_fins = add_print_fins);
		echo();
		echo();

	echo("---- Tablet ----");
		if (type_of_tablet != "iPad 9th generation") echo(type_of_tablet = type_of_tablet);
		if (!is_landscape) echo(orientation = orientation);
		if (expose_home_button != "yes") echo(expose_home_button = expose_home_button);
		if (home_button_edge_slope!= 30) echo(home_button_edge_slope = home_button_edge_slope);
		if (expose_camera != "yes") echo(expose_camera = expose_camera);
		if (rotate_tablet_180_degrees != "no") echo(rotate_tablet_180_degrees = rotate_tablet_180_degrees);
		if (add_symmetric_openings != "no") echo(add_symmetric_openings = add_symmetric_openings);
		if (expose_ambient_light_sensors != "yes") echo(expose_ambient_light_sensors = expose_ambient_light_sensors);
		echo();
		echo();

	echo("---- Tablet Case ----");
		if (!has_case) echo(have_a_case = have_a_case);
		if (height_of_opening_in_case != 170) echo(height_of_opening_in_case = height_of_opening_in_case);
		if (width_of_opening_in_case != 245) echo(width_of_opening_in_case = width_of_opening_in_case);
		if (case_opening_corner_radius != 5) echo(case_opening_corner_radius = case_opening_corner_radius);
		if (case_height != 220) echo(case_height = case_height);
		if (case_width != 275) echo(case_width = case_width);
		if (case_thickness != 15) echo(case_thickness = case_thickness);
		if (case_corner_radius != 20) echo(case_corner_radius = case_corner_radius);
		if (case_to_screen_depth != 5) echo(case_to_screen_depth = case_to_screen_depth);
		if (top_edge_compensation_for_tight_cases != 0) echo(top_edge_compensation_for_tight_cases = top_edge_compensation_for_tight_cases);
		if (bottom_edge_compensation_for_tight_cases != 0) echo(bottom_edge_compensation_for_tight_cases = bottom_edge_compensation_for_tight_cases);
		if (left_edge_compensation_for_tight_cases != 0) echo(left_edge_compensation_for_tight_cases = left_edge_compensation_for_tight_cases);
		if (right_edge_compensation_for_tight_cases != 0) echo(right_edge_compensation_for_tight_cases = right_edge_compensation_for_tight_cases);
		echo();
		echo();
		
	echo("---- App Layout in px ----");
		if (bottom_of_status_bar != 0) echo(bottom_of_status_bar = bottom_of_status_bar);
		if (bottom_of_upper_message_bar != 0) echo(bottom_of_upper_message_bar = bottom_of_upper_message_bar);
		if (bottom_of_upper_command_bar != 0) echo(bottom_of_upper_command_bar = bottom_of_upper_command_bar);
		if (top_of_lower_message_bar != 0) echo(top_of_lower_message_bar = top_of_lower_message_bar);
		if (top_of_lower_command_bar != 0) echo(top_of_lower_command_bar = top_of_lower_command_bar);
		echo();
		echo();

	echo("---- App Layout in mm ----");
		if (status_bar_height != 0) echo(status_bar_height = status_bar_height);
		if (upper_message_bar_height != 0) echo(upper_message_bar_height = upper_message_bar_height);
		if (upper_command_bar_height != 0) echo(upper_command_bar_height = upper_command_bar_height);
		if (lower_message_bar_height != 0) echo(lower_message_bar_height = lower_message_bar_height);
		if (lower_command_bar_height != 0) echo(lower_command_bar_height = lower_command_bar_height);
		echo();
		echo();

	echo("---- Keyguard Inset Info ----");
		if (keyguard_inset_mode != "no") echo(keyguard_inset_mode = keyguard_inset_mode);
		if (left_inset_size_in_px != 0) echo(left_inset_size_in_px = left_inset_size_in_px);
		if (bottom_inset_size_in_px != 0) echo(bottom_inset_size_in_px = bottom_inset_size_in_px);
		if (left_inset_size_in_mm != 0) echo(left_inset_size_in_mm = left_inset_size_in_mm);
		if (bottom_inset_size_in_mm != 0) echo(bottom_inset_size_in_mm = bottom_inset_size_in_mm);
		if (hide_app_region != "no") echo(hide_app_region = hide_app_region);
		echo();
		echo();

	echo("---- Bar Info ----");
		if (expose_status_bar != "no") echo(expose_status_bar = expose_status_bar);
		if (expose_upper_message_bar != "no") echo(expose_upper_message_bar = expose_upper_message_bar);
		if (expose_upper_command_bar != "no") echo(expose_upper_command_bar = expose_upper_command_bar);
		if (expose_lower_message_bar != "no") echo(expose_lower_message_bar = expose_lower_message_bar);
		if (expose_lower_command_bar != "no") echo(expose_lower_command_bar = expose_lower_command_bar);
		if (bar_edge_slope != 90) echo(bar_edge_slope = bar_edge_slope);
		if (bar_corner_radius != 2) echo(bar_corner_radius = bar_corner_radius);
		echo();
		echo();

	echo("---- Grid Info ----");
		if (number_of_rows != 3) echo(number_of_rows = number_of_rows);
		if (number_of_columns != 4) echo(number_of_columns = number_of_columns);
		if (cell_shape != "rectangular") echo(cell_shape = cell_shape);
		if (cell_height_in_px != 0) echo(cell_height_in_px = cell_height_in_px);
		if (cell_width_in_px != 0) echo(cell_width_in_px = cell_width_in_px);
		if (cell_height_in_mm != 25) echo(cell_height_in_mm = cell_height_in_mm);
		if (cell_width_in_mm != 25) echo(cell_width_in_mm = cell_width_in_mm);
		if (cell_corner_radius != 3) echo(cell_corner_radius = cell_corner_radius);
		if (cell_diameter != 15) echo(cell_diameter = cell_diameter);
		echo();
		echo();
	
	echo("---- Grid Special Settings ----");
		if (cell_edge_slope != 90) echo(cell_edge_slope = cell_edge_slope);
		if (cover_these_cells != "" && cover_these_cells != "[]") echo(cover_these_cells = cover_these_cells);
		if (merge_cells_horizontally_starting_at != "" && merge_cells_horizontally_starting_at != "[]") echo(merge_cells_horizontally_starting_at = merge_cells_horizontally_starting_at);
		if (merge_cells_vertically_starting_at != "" && merge_cells_vertically_starting_at != "[]") echo(merge_cells_vertically_starting_at = merge_cells_vertically_starting_at);
		if (add_a_ridge_around_these_cells != "" && add_a_ridge_around_these_cells != "[]") echo(add_a_ridge_around_these_cells = add_a_ridge_around_these_cells);
		if (height_of_ridge != 2) echo(height_of_ridge = height_of_ridge);
		if (thickness_of_ridge != 2) echo(thickness_of_ridge = thickness_of_ridge);
		if (cell_top_edge_slope != 90) echo(cell_top_edge_slope = cell_top_edge_slope);
		if (cell_bottom_edge_slope != 90) echo(cell_bottom_edge_slope = cell_bottom_edge_slope);
		if (top_padding != 0) echo(top_padding = top_padding);
		if (bottom_padding != 0) echo(bottom_padding = bottom_padding);
		if (left_padding != 0) echo(left_padding = left_padding);
		if (right_padding != 0) echo(right_padding = right_padding);
		if (hide_grid_region != "no") echo(hide_grid_region = hide_grid_region);
		echo();
		echo();

	echo("---- Mounting Method ----");
		if (mounting_method != "- none -") echo(mounting_method = mounting_method);
		echo();
		echo();

	echo("---- Velcro Info ----");
		if (velcro_size != 1) echo(velcro_size = velcro_size);
		echo();
		echo();

	echo("---- Clip-on Straps Info ----");
		if (clip_locations != "horizontal only") echo(clip_locations= clip_locations);
		if (horizontal_clip_width != 20) echo(horizontal_clip_width= horizontal_clip_width);
		if (vertical_clip_width != 20) echo(vertical_clip_width= vertical_clip_width);
		if (distance_between_horizontal_clips != 60) echo(distance_between_horizontal_clips= distance_between_horizontal_clips);
		if (distance_between_vertical_clips != 40) echo(distance_between_vertical_clips= distance_between_vertical_clips);
		if (clip_bottom_length != 35) echo(clip_bottom_length = clip_bottom_length);
		echo();
		echo();

	echo("---- Posts Info ----");
		if (post_diameter != 4) echo(post_diameter= post_diameter);
		if (post_length != 5) echo(post_length= post_length);
		if (mount_to_top_of_opening_distance != 5) echo(mount_to_top_of_opening_distance= mount_to_top_of_opening_distance);
		if (notch_in_post != "yes") echo(notch_in_post= notch_in_post);
		if (add_mini_tabs != "no") echo(add_mini_tabs= add_mini_tabs);
		if (mini_tab_width != 10) echo(mini_tab_width= mini_tab_width);
		if (mini_tab_length != 2) echo(mini_tab_length= mini_tab_length);
		if (mini_tab_inset_distance != 20) echo(mini_tab_inset_distance= mini_tab_inset_distance);
		if (mini_tab_height != 1) echo(mini_tab_height= mini_tab_height);
		if (rotate_mini_tab != 0) echo(rotate_mini_tab= rotate_mini_tab);
		echo();
		echo();

	echo("---- Shelf Info ----");
		if (shelf_thickness != 2) echo(shelf_thickness = shelf_thickness);
		if (shelf_depth != 3) echo(shelf_depth = shelf_depth);
		if (shelf_corner_radius != 5) echo(shelf_corner_radius = shelf_corner_radius);
		echo();
		echo();

	echo("---- Slide-in Tabs Info ----");
		if (slide_in_tab_locations != "horizontal only") echo(slide_in_tab_locations= slide_in_tab_locations);
		if (preferred_slide_in_tab_thickness != 2) echo(preferred_slide_in_tab_thickness = preferred_slide_in_tab_thickness);
		if (horizontal_slide_in_tab_length != 4) echo(horizontal_slide_in_tab_length = horizontal_slide_in_tab_length);
		if (vertical_slide_in_tab_length != 4) echo(vertical_slide_in_tab_length = vertical_slide_in_tab_length);
		if (horizontal_slide_in_tab_width != 20) echo(horizontal_slide_in_tab_width= horizontal_slide_in_tab_width);
		if (vertical_slide_in_tab_width != 20) echo(vertical_slide_in_tab_width= vertical_slide_in_tab_width);
		if (distance_between_horizontal_slide_in_tabs != 60) echo(distance_between_horizontal_slide_in_tabs= distance_between_horizontal_slide_in_tabs);
		if (distance_between_vertical_slide_in_tabs != 60) echo(distance_between_vertical_slide_in_tabs= distance_between_vertical_slide_in_tabs);
		echo();
		echo();

	echo("---- Raised Tabs Info ----");
		if (raised_tab_locations != "horizontal only") echo(raised_tab_locations = raised_tab_locations);
		if (raised_tab_height != 6) echo(raised_tab_height= raised_tab_height);
		if (horizontal_raised_tab_length != 8) echo(horizontal_raised_tab_length= horizontal_raised_tab_length);
		if (horizontal_raised_tab_width != 20) echo(horizontal_raised_tab_width= horizontal_raised_tab_width);
		if (distance_between_horizontal_raised_tabs != 60) echo(distance_between_horizontal_raised_tabs= distance_between_horizontal_raised_tabs);
		if (vertical_raised_tab_length != 8) echo(vertical_raised_tab_length= vertical_raised_tab_length);
		if (vertical_raised_tab_width != 20) echo(vertical_raised_tab_width= vertical_raised_tab_width);
		if (distance_between_vertical_raised_tabs != 60) echo(distance_between_vertical_raised_tabs= distance_between_vertical_raised_tabs);
		if (preferred_raised_tab_thickness != 2) echo(preferred_raised_tab_thickness= preferred_raised_tab_thickness);
		if (raised_tabs_starting_height != 0) echo(raised_tabs_starting_height = raised_tabs_starting_height);
		if (ramp_angle != 30) echo(ramp_angle = ramp_angle);
		if (embed_magnets != "no") echo(embed_magnets = embed_magnets);
		if (magnet_size != "20 x 8 x 1.5") echo(magnet_size = magnet_size);
		echo();
		echo();

	echo("---- Keyguard Frame Info ----");
		if (has_frame) echo(have_a_keyguard_frame = have_a_keyguard_frame);
		if (keyguard_frame_thickness != 5) echo(keyguard_frame_thickness = keyguard_frame_thickness);
		if (keyguard_height != 160) echo(keyguard_height = keyguard_height);
		if (keyguard_width != 210) echo(keyguard_width = keyguard_width);
		if (slide_keyguard_horizontally != 0) echo(slide_keyguard_horizontally = slide_keyguard_horizontally);
		if (slide_keyguard_vertically != 0) echo(slide_keyguard_vertically = slide_keyguard_vertically);
		if (keyguard_corner_radius != 2) echo(keyguard_corner_radius = keyguard_corner_radius);
		if (mount_keyguard_with != "snap-in tabs") echo(mount_keyguard_with = mount_keyguard_with);
		if (snap_in_tab_on_top_edge_of_keyguard != "yes") echo(snap_in_tab_on_top_edge_of_keyguard = snap_in_tab_on_top_edge_of_keyguard);
		if (snap_in_tab_on_bottom_edge_of_keyguard != "yes") echo(snap_in_tab_on_bottom_edge_of_keyguard = snap_in_tab_on_bottom_edge_of_keyguard);
		if (snap_in_tabs_on_left_and_right_edges_of_keyguard != "yes") echo(snap_in_tabs_on_left_and_right_edges_of_keyguard = snap_in_tabs_on_left_and_right_edges_of_keyguard);
		if (post_tightness_of_fit != 0) echo(post_tightness_of_fit = post_tightness_of_fit);
		if (post_extension_distance != 4) echo(post_extension_distance = post_extension_distance);
		if (rotate_keyguard_on_posts != 0) echo(rotate_keyguard_on_posts = rotate_keyguard_on_posts);
		if (keyguard_vertical_tightness_of_fit != 0) echo(keyguard_vertical_tightness_of_fit = keyguard_vertical_tightness_of_fit);
		if (keyguard_horizontal_tightness_of_fit != 0) echo(keyguard_horizontal_tightness_of_fit = keyguard_horizontal_tightness_of_fit);
		if (cut_cell_openings_and_bars_through_frame != "yes") echo(cut_cell_openings_and_bars_through_frame = cut_cell_openings_and_bars_through_frame);
		echo();
		echo();

	echo("---- Split Keyguard Info ----");
		if (split_line_location != 0) echo(split_line_location = split_line_location);
		if (split_line_type != "flat") echo(split_line_type = split_line_type);
		if (dovetail_width != 4.0) echo(dovetail_width = dovetail_width);
		if (slide_dovetails != 0) echo(slide_dovetails = slide_dovetails);
		if (tightness_of_dovetail_joint != 0) echo(tightness_of_dovetail_joint = tightness_of_dovetail_joint);
		echo();
		echo();
	
	echo("---- Sloped Keyguard Edge Info ----");
		if (add_sloped_keyguard_edge != "no") echo(add_sloped_keyguard_edge = add_sloped_keyguard_edge);
		if (sloped_edge_starting_height != 1) echo(sloped_edge_starting_height = sloped_edge_starting_height);
		if (horizontal_sloped_edge_width != 10) echo(horizontal_sloped_edge_width = horizontal_sloped_edge_width);
		if (vertical_sloped_edge_width != 10) echo(vertical_sloped_edge_width = vertical_sloped_edge_width);
		if (case_to_slope_depth != 0) echo(case_to_slope_depth = case_to_slope_depth);
		if (slope_gap != 0) echo(slope_gap = slope_gap);
		if (extend_lip_to_edge_of_case != "no") echo(extend_lip_to_edge_of_case = extend_lip_to_edge_of_case);
		echo();
		echo();

	echo("---- Engraved/Embossed Text ----");
		if (text != "") echo(text = text);
		if (text_height != 5) echo(text_height = text_height);
		if (font_style != "normal") echo(font_style = font_style);
		if (keyguard_location != "top surface") echo(keyguard_location = keyguard_location);
		if (show_back_of_keyguard != "no") echo(show_back_of_keyguard = show_back_of_keyguard);
		if (keyguard_region != "screen region") echo(keyguard_region = keyguard_region);
		if (text_depth != -2) echo(text_depth = text_depth);
		if (text_horizontal_alignment != "center") echo(text_horizontal_alignment = text_horizontal_alignment);
		if (text_vertical_alignment != "center") echo(text_vertical_alignment = text_vertical_alignment);
		if (text_angle != "horizontal") echo(text_angle = text_angle);
		if (slide_horizontally != 0) echo(slide_horizontally = slide_horizontally);
		if (slide_vertically != 0) echo(slide_vertically = slide_vertically);
		echo();
		echo();

	echo("---- Cell Inserts ----");
		if (Braille_location != "above opening") echo(Braille_location = Braille_location);
		if (Braille_text != "") echo(Braille_text = Braille_text);
		if (Braille_size_multiplier != 10) echo(Braille_size_multiplier = Braille_size_multiplier);
		if (add_circular_opening != "yes") echo(add_circular_opening = add_circular_opening);
		if (diameter_of_opening != 10) echo(diameter_of_opening = diameter_of_opening);
		if (Braille_to_opening_distance != 5) echo(Braille_to_opening_distance = Braille_to_opening_distance);
		if (engraved_text != "") echo(engraved_text = engraved_text);
		if (insert_tightness_of_fit != 0) echo(insert_tightness_of_fit = insert_tightness_of_fit);
		if (insert_recess != 0) echo(insert_recess = insert_recess);
		echo();
		echo();

	echo("---- Free-form and Hybrid Keyguard Openings ----");
		if (!using_px) echo(unit_of_measure_for_screen = unit_of_measure_for_screen);
		if (starting_corner_for_screen_measurements != "upper-left") echo(starting_corner_for_screen_measurements = starting_corner_for_screen_measurements);
		echo();
		echo();

	echo("---- Special Actions and Settings ----");
		if (include_screenshot != "no") echo(include_screenshot = include_screenshot);
		if (screenshot_filename != "screenshot.svg") echo(screenshot_filename = screenshot_filename);
		if (keyguard_display_angle != 0) echo(keyguard_display_angle = keyguard_display_angle);
		if (unequal_left_side_of_case_opening != 0) echo(unequal_left_side_of_case_opening = unequal_left_side_of_case_opening);
		if (unequal_bottom_side_of_case_opening != 0) echo(unequal_bottom_side_of_case_opening = unequal_bottom_side_of_case_opening);
		if (unequal_left_side_of_case != 0) echo(unequal_left_side_of_case = unequal_left_side_of_case);
		if (unequal_bottom_side_of_case != 0) echo(unequal_bottom_side_of_case = unequal_bottom_side_of_case);
		if (move_screenshot_horizontally != 0) echo(move_screenshot_horizontally = move_screenshot_horizontally);
		if (move_screenshot_vertically != 0) echo(move_screenshot_vertically = move_screenshot_vertically);
		if (keyguard_edge_chamfer != 1) echo(keyguard_edge_chamfer = keyguard_edge_chamfer);
		if (cell_edge_chamfer != 1) echo(cell_edge_chamfer = cell_edge_chamfer);
		if (hide_screen_region != "no") echo(hide_screen_region = hide_screen_region);
		if (first_two_layers_only != "no") echo(first_two_layers_only = first_two_layers_only);
		if (trim_to_rectangle_lower_left != "" && trim_to_rectangle_lower_left != "[]") echo(trim_to_rectangle_lower_left = trim_to_rectangle_lower_left);
		if (trim_to_rectangle_upper_right != "" && trim_to_rectangle_upper_right != "[]") echo(trim_to_rectangle_upper_right = trim_to_rectangle_upper_right);
		if (!lc_best_practices) echo(use_Laser_Cutting_best_practices = use_Laser_Cutting_best_practices);
		if (other_tablet_general_sizes != "" && other_tablet_general_sizes != "[]") echo(other_tablet_general_sizes = other_tablet_general_sizes);
		if (other_tablet_pixel_sizes != "" && other_tablet_pixel_sizes != "[]") echo(other_tablet_pixel_sizes = other_tablet_pixel_sizes);
		if (my_screen_openings != "") echo(my_screen_openings = my_screen_openings);
		if (my_case_openings != "") echo(my_case_openings = my_case_openings);
		if (my_case_additions != "") echo(my_case_additions = my_case_additions);
		if (my_tablet_openings != "") echo(my_tablet_openings = my_tablet_openings);
		echo();
		echo();
}

// Computes the perimeter rail widths on each side of the keyguard and echoes a
// warning to the console for any rail that is narrower than the minimum acrylic width.
module issues(){
		echo();
		perimeter1 = (kh - shm)/2;
		perimeter1_offset = (expose_status_bar=="yes" && sbhm>0) ? 0 :
							(expose_upper_message_bar=="yes" && umbhm>0) ? sbhm :
							(expose_upper_command_bar=="yes" && ucbhm>0) ? sbhm + umbhm :
							sbhm + umbhm+ucbhm+hrw/2+top_padding-unequal_bottom_side_offset;
		top_perimeter = max(perimeter1+perimeter1_offset,top_edge_compensation_for_tight_cases);
		
		perimeter3 = (kh - shm)/2;
		perimeter3_offset = (expose_lower_command_bar=="yes" && lcbhm>0) ? 0 :
							(expose_lower_message_bar=="yes" && lmbhm>0) ? lcbhm :
							lcbhm+lmbhm+hrw/2+bottom_padding+unequal_bottom_side_offset;
		bottom_perimeter = max(perimeter3+perimeter3_offset,bottom_edge_compensation_for_tight_cases);
		
		perimeter2 = (kw - swm)/2;
		perimeter2_offset = (expose_status_bar=="yes" && sbhm>0) ? 0 :
							(expose_upper_message_bar=="yes" && umbhm>0) ? 0 :
							(expose_upper_command_bar=="yes" && ucbhm>0) ? 0 :
							(expose_lower_command_bar=="yes" && lcbhm>0) ? 0 :
							(expose_lower_message_bar=="yes" && lmbhm>0) ? 0 :
							vrw/2+right_padding-unequal_left_side_offset;
		right_perimeter = max(perimeter2+perimeter2_offset,right_edge_compensation_for_tight_cases);
		
		perimeter4 = (kw - swm)/2;
		perimeter4_offset = (expose_status_bar=="yes" && sbhm>0) ? 0 :
							(expose_upper_message_bar=="yes" && umbhm>0) ? 0 :
							(expose_upper_command_bar=="yes" && ucbhm>0) ? 0 :
							(expose_lower_command_bar=="yes" && lcbhm>0) ? 0 :
							(expose_lower_message_bar=="yes" && lmbhm>0) ? 0 :
							vrw/2+left_padding+unequal_left_side_offset;
		left_perimeter = max(perimeter4+perimeter4_offset,left_edge_compensation_for_tight_cases);
		

		if(top_perimeter<minimum__acrylic_rail_width) echo(str("!!!!!!! ISSUE !!!!!!! -- The top perimeter rail is: ", top_perimeter, " mm wide."));
		if(bottom_perimeter<minimum__acrylic_rail_width) echo(str("!!!!!!! ISSUE !!!!!!! -- The bottom perimeter rail is: ", bottom_perimeter, " mm wide."));
		if(right_perimeter<minimum__acrylic_rail_width) echo(str("!!!!!!! ISSUE !!!!!!! -- The right side perimeter rail is: ", right_perimeter, " mm wide."));
		if(left_perimeter<minimum__acrylic_rail_width) echo(str("!!!!!!! ISSUE !!!!!!! -- The left side perimeter rail is: ", left_perimeter, " mm wide."));
		echo();
}

// Echoes the most important design dimensions and settings to the console
// (tablet, case opening, grid, mounting method, text) for a quick sanity check.
module key_settings(){
	echo(str("type of tablet: ", type_of_tablet));
	echo(str("use Laser Cutting best practices: ", use_Laser_Cutting_best_practices));
	echo(str("orientation: ", orientation));
	echo(str("have a case? ", have_a_case));
	if(has_case){
		echo(str("height of opening in case: ", kh, " mm."));
		echo(str("width of opening in case: ", kw, " mm."));
		echo(str("case opening corner radius: ", ccr, " mm."));
	}
	else{
		tl = st_tablet_tl_corner_radius;
		tr = st_tablet_tr_corner_radius;
		bl = st_tablet_bl_corner_radius;
		br = st_tablet_br_corner_radius;
		echo(str("height of tablet: ", th, " mm."));
		echo(str("width of tablet: ", tw, " mm."));
		echo(str("tablet corner radii: ", tl, ", ",tr, ", ",bl, ", ",br, ", ", " mm."));
	}
	echo(str("number of columns: ", number_of_columns));
	echo(str("number of rows: ", number_of_rows));
	echo(str("vertical rail width: ", vrw, " mm."));
	echo(str("horizontal rail width: ", hrw, " mm."));
	echo(str("mounting method: ", m_m));
	if(m_m=="Slide-in Tabs"){
		echo(str("slide-in tab thickness: ", acrylic_slide_in_tab_thickness, " mm."));
	}
	
	if(text!=""){	
		// account for horizontal and vertical slide
		ssh = swm*slide_horizontally/100;
		ssv = shm*slide_vertically/100;
		csh = cow*slide_horizontally/100;
		csv = coh*slide_vertically/100;
		tsh = tw*slide_horizontally/100;
		tsv = th*slide_vertically/100;
	
		// horizontal location
		x_loc = (keyguard_region=="screen region" && has_case) ? adj_case_border_left + ssh :
				(keyguard_region=="screen region" && !has_case) ? left_border_width + ssh :
				(keyguard_region=="case region" && has_case) ? csh :
				(keyguard_region=="tablet region" && !has_case) ? tsh :
				(keyguard_region=="tablet region" && has_case) ? 0 :
				0;
		// vertical location
		y_loc = (keyguard_region=="screen region" && has_case) ? adj_case_border_bottom + ssv :
				(keyguard_region=="screen region" && !has_case) ? bottom_border_height + ssv :
				(keyguard_region=="case region" && has_case) ? csv :
				(keyguard_region=="tablet region" && !has_case) ? tsv :
				(keyguard_region=="tablet region" && has_case) ? 0 :
				0;
		
		echo();
		echo();
		echo(str("Engraved Text: ", text));
		echo("Font: Liberation Sans");
		echo(str("Font Style: ", font_style));
		echo(str("Text Height: ", text_height," mm"));
		echo(str("Horizontal Alignment: ", text_horizontal_alignment));
		echo(str("Vertical Alignment: ", text_vertical_alignment));
		echo(str("Text Angle: ", text_angle));
		echo(str("Distance from Left Side of Keyguard: ", x_loc," mm"));
		echo(str("Distance from Bottom Side of Keyguard: ", y_loc," mm"));
		echo();
		echo();
	}
}

// Creates a rectangular cuboid with all twelve edges chamfered by the specified amount,
// using an intersection of three chamfered extrusions.
// @param x  Width in mm
// @param y  Height in mm
// @param z  Depth in mm
// @param c  Chamfer size in mm
module chamfered_cuboid (x, y, z, c){
	intersection(){	
		translate([0,0,-z/2])
		linear_extrude(height=z)
		offset(delta=c, chamfer=true)
		square([x-2*c,y-2*c],center=true);

		rotate([0,90,0])
		translate([0,0,-x/2])
		linear_extrude(height=x)
		offset(delta=c, chamfer=true)
		square([z-2*c,y-2*c],center=true);

		rotate([90,0,0])
		translate([0,0,-y/2])
		linear_extrude(height=y)
		offset(delta=c, chamfer=true)
		square([x-2*c,z-2*c],center=true);
	}
}

// Creates a chamfered cell-insert solid with rounded or circular cross-section.
// The chamfer shrinks the top and bottom faces inward by c mm relative to the
// mid-section, producing bevelled top and bottom edges.
// @param x   Width (or diameter for circular cells) in mm
// @param y   Height of the solid in mm
// @param z   Depth (or diameter for circular cells) in mm
// @param c   Chamfer size in mm
// @param cr  Corner radius of the cross-section in mm (ignored for circular cells)
module chamfered_shape(x, y, z, c, cr){
	if (cell_shape=="rectangular"){
		hull(){
			translate([0,0,(y-c*2)/2+c])
			linear_extrude(height=ff)
			offset(r=cr-c)
			square([x-2*(cr),z-2*(cr)],center=true);

			translate([0,0,-(y-c*2)/2])
			linear_extrude(height=y-c*2)
			offset(r=cr)
			square([x-2*cr,z-2*cr],center=true);
			
			translate([0,0,-(y-c*2)/2-c])
			linear_extrude(height=ff)
			offset(r=cr-c)
			square([x-2*(cr),z-2*(cr)],center=true);
		}
	}
	else{
			hull(){
			translate([0,0,(y-c*2)/2+c])
			linear_extrude(height=ff)
			offset(r=-c)
			circle(d=x);

			translate([0,0,-(y-c*2)/2])
			linear_extrude(height=y-c*2)
			circle(d=x);
			
			translate([0,0,-(y-c*2)/2-c])
			linear_extrude(height=ff)
			offset(r=-c)
			circle(d=x);
		}
	}
}

// Positions and rotates a word of Braille dots so they sit on the top surface of
// the cell insert, facing the reader.
// @param word  String to render in Braille (looked up in the braille_d dictionary)
module add_braille(word){
	translate([0,-sat/2,0])
	rotate([90,0,0])
	word_flat(word);
}

// Renders a complete word as a horizontal row of Braille characters by iterating
// over each character and calling braille_by_row.
// @param word  String to render in Braille
module word_flat(word){
	translate([(-6.1*(len(word)-1)/2)*bsm,0,0])
	for(i=[0:len(word)-1]){
	   translate([6.1*i*bsm,0,0])
	   braille_by_row(braille_d[word[i]]);
	}
}
// Decodes a decimal Braille dot pattern into a 6-bit boolean array and calls
// dots_letter to place the corresponding raised dots.
// @param decimal  Integer encoding of the Braille cell dot pattern (bits 1-6)
module braille_by_row(decimal){
	b1 = decimal%2;
	b1a = floor(decimal/2);
	b2 = b1a%2;
	b2a = floor(b1a/2);
	b3 = b2a%2;
	b3a = floor(b2a/2);
	b4 = b3a%2;
	b4a = floor(b3a/2);
	b5 = b4a%2;
	b5a = floor(b4a/2);
	b6 = b5a%2;
	b=[b6,b5,b4,b3,b2,b1];

	dots_letter(b);
}

// Places up to six spherical Braille dots at the standard dot positions for a
// single Braille cell, based on the 6-element boolean array b.
// @param b  6-element array [dot1..dot6]; 1 = place dot, 0 = omit
module dots_letter(b){
	$fn=20;

	if (b[0]==1){
		translate([-1.25*bsm,2.5*bsm,0])
		sphere(d=1.5*bsm);
	}
	if (b[1]==1){
		translate([1.25*bsm,2.5*bsm,0])
		sphere(d=1.5*bsm);
	}
	if (b[2]==1){
		translate([-1.25*bsm,0,0])
		sphere(d=1.5*bsm);
	}
	if (b[3]==1){
		translate([1.25*bsm,0,0])
		sphere(d=1.5*bsm);
	}
	if (b[4]==1){
		translate([-1.25*bsm,-2.5*bsm,0])
		sphere(d=1.5*bsm);
	}
	if (b[5]==1){
		translate([1.25*bsm,-2.5*bsm,0])
		sphere(d=1.5*bsm);
	}
}

// Engraves a text string into the face of a cell insert using the Liberation Sans Bold
// font, scaled by the Braille scale multiplier.
// @param alignment  Horizontal text alignment: "left", "center", or "right"
module add_engraved_text(alignment){
	fs = "Liberation Sans:style=Bold";
	t_h = 8*bsm;
	translate([0,-insert_thickness/2++1-ff,0])
	rotate([90,0,0])
	linear_extrude(height=1)
	text(str(e_t),font=fs,size=t_h,valign="center",halign=alignment);
}


// // // module Bliss_graphic(){
	// // // chamfer = .5;
	// // // s_f=insert_tightness_of_fit/10;
	
	// // // if (path_and_filename != ""){		
		// // // difference(){
			// // // translate([0,2+insert_recess/2,0])
			// // // rotate([90,0,0])
			// // // import(file = path_and_filename,center=true);
			
			// // // translate([0,insert_thickness,0])
			// // // rotate([90,0,0])
			// // // chamfered_shape(cw+s_f/2,insert_thickness,ch+s_f/2,chamfer,cell_corner_radius);
		// // // }
	// // // }
// // // }



// Uncomment this bloc to see how to use this library.
/*
// strToInt(string [,base])

// Resume : Converts a number in string.
// string : The string you wants to converts.
// base (optional) : The base conversion of the number : 2 for binay, 10 for decimal (default), 16 for hexadecimal.
echo("*** strToInt() ***");
echo(strToInt("491585"));
echo(strToInt("01110", 2));
echo(strToInt("D5A4", 16));
echo(strToInt("-15"));
echo(strToInt("-5") + strToInt("10") + 5);

// strcat(vector [,insert])

// Resume : Concatenates a vector of words into a string.
// vector : A vector of string.
// insert (optional) : A string which will added between each words.
echo("*** strcat() ***");
v_data = ["OpenScad", "is", "a", "free", "CAD", "software."];
echo(strcat(v_data)); // ECHO: "OpenScadisafreeCADsoftware."
echo(strcat(v_data, " ")); // ECHO: "OpenScad is a free CAD software."

// substr(str, pos [,length])

// Resume : Substract a substring from a bigger string.
// str : The original string
// pos : The index of the position where the substring will begin.
// length (optional) : The length of the substring. If not specified, the substring will continue until the end of the string.
echo("*** substr() ***");
str = "OpenScad is a free CAD software.";
echo(str); // ECHO: "OpenScad is a free CAD software."
echo(substr(str, 0, 11)); // ECHO: "OpenScad is"
echo(substr(str, 12)); // ECHO: "a free CAD software."
echo(substr(str, 12, 10)); // ECHO: "a free CAD"

// fill(string, occurrences)

// Resume : Fill a string with several characters (or strings).
// string : the character or string which will be copied.
// occurrences : The number of occurences of the string.
echo("*** Fill() ***");
echo(fill("0", 4)); // ECHO: "0000"
echo(fill("hey", 3)); // ECHO: "heyheyhey"

// getsplit(string, index [,separator])

// Resume : Split a string in several words.
// string : The original string.
// index : The index of the word to get.
// separator : The separator which cut the string (default is " ").
// Note : Nowadays it's impossible to get a vector of words because we can't append data in a vector.
echo("*** getsplit() ***");
echo(getsplit(str)); // ECHO: "OpenScad"
echo(getsplit(str, 3)); // ECHO: "free"
echo(getsplit("123, 456, 789", 1, ", ")); // ECHO: "456"
*/


// function strToInt(str, base=10, i=0, nb=0) = (str[0] == "-") ? -1*_strToInt(str, base, 1) : _strToInt(str, base);
// function _strToInt(str, base, i=0, nb=0) = (i == len(str)) ? nb : nb+_strToInt(str, base, i+1, search(str[i],"0123456789ABCDEF")[0]*pow(base,len(str)-i-1));

// function strcat(v, car="") = _strcat(v, len(v)-1, car, 0);
// function _strcat(v, i, car, s) = (i==s ? v[i] : str(_strcat(v, i-1, car, s), str(car,v[i]) ));

function substr(data, i, length=0) = (length == 0) ? _substr(data, i, len(data)) : _substr(data, i, length+i);
function _substr(str, i, j, out="") = (i==j) ? out : str(str[i], _substr(str, i+1, j, out));

// function fill(car, nb_occ, out="") = (nb_occ == 0) ? out : str(fill(car, nb_occ-1, out), car);

// function getsplit(str, index=0, char=" ") = (index==0) ? substr(str, 0, search(char, str)[0]) : getsplit(   substr(str, search(char, str)[0]+1)   , index-1, char);


// ASCII control/space (<=32) + NBSP(160) + ZWSP(8203) + BOM(65279)
function is_ws_any(c) =
    is_undef(c) ? true :
    (is_string(c) && len(c) > 0 ?
        let(o = ord(c[0])) (o <= 32) || (o == 160) || (o == 8203) || (o == 65279)
        : false);

function first_non_ws_any(s, i=0) =
    (i >= len(s) || !is_ws_any(s[i])) ? i : first_non_ws_any(s, i+1);

function last_non_ws_any(s, i=-1) =
    let(idx = (i == -1) ? len(s)-1 : i)
    (idx < 0 || !is_ws_any(s[idx])) ? idx : last_non_ws_any(s, idx-1);

// Inclusive slice s[a..b], bounds-safe
function slice_inclusive(s, a, b) =
    (!is_string(s) || len(s) == 0) ? "" :
    let(
        aa0 = is_undef(a) ? 0        : a,
        bb0 = is_undef(b) ? len(s)-1 : b,
        aa  = max(0, min(aa0, len(s)-1)),
        bb  = max(0, min(bb0, len(s)-1))
    )
    (aa > bb) ? "" : _slice_inc_core(s, aa, bb, aa, "");
function _slice_inc_core(s, aa, bb, k, out) =
    (k > bb) ? out : _slice_inc_core(s, aa, bb, k+1, str(out, s[k]));

// First index of ch in [start..stop]; if stop<0 → len(s)-1
function first_index_of(s, ch, start=0, stop=-1) =
    let(st = (stop < 0) ? (len(s)-1) : stop)
    (start > st) ? -1 : _fio(s, ch, start, st, start);
function _fio(s, ch, start, stop, k) =
    (k > stop) ? -1 :
    (s[k] == ch ? k : _fio(s, ch, start, stop, k+1));

function _is_empty(t) =
    let(i = first_non_ws_any(t), j = last_non_ws_any(t)) (i > j);

// =========================
// 2) Comment stripping (respects quotes)
// =========================
function strip_comments(s) = _strip_comments_core(s, 0, false, "");
function _strip_comments_core(s, i, in_str, out) =
    (i >= len(s)) ? out :
    let(
        c        = s[i],
        quote    = (c == "\""),
        in_str2  = in_str ? (!quote) : quote,
        is_line  = (!in_str && c == "/" && i+1 < len(s) && s[i+1] == "/"),
        is_block = (!in_str && c == "/" && i+1 < len(s) && s[i+1] == "*")
    )
    is_line  ? _strip_comments_core(s, _find_eol(s, i+2), in_str, out) :
    is_block ? _strip_comments_core(s, _find_block_end(s, i+2), in_str, out) :
               _strip_comments_core(s, i+1, in_str2, str(out, c));
function _find_eol(s, k) =
    (k >= len(s)) ? k :
    ((s[k] == "\n" || s[k] == "\r") ? (k+1) : _find_eol(s, k+1));
function _find_block_end(s, k) =
    (k+1 >= len(s)) ? len(s) :
    ((s[k] == "*" && s[k+1] == "/") ? (k+2) : _find_block_end(s, k+1));

// =========================
// 3) Balanced outer [ ... ] detection (don’t strip for CSV-of-rows)
// =========================
function _find_matching_close(s, open_idx) =
    _find_matching_close_core(s, open_idx+1, 1, false);
function _find_matching_close_core(s, k, depth, in_str) =
    (k >= len(s)) ? -1 :
    let(c = s[k],
        quote = (c == "\""),
        in_str2 = in_str ? (!quote) : quote,
        depth2  = in_str ? depth
                         : depth + ((c == "[") ? 1 : 0) - ((c == "]") ? 1 : 0))
    (depth2 == 0) ? k : _find_matching_close_core(s, k+1, depth2, in_str2);

function _is_fully_wrapped(s, i, j) =
    (i < j && s[i] == "[" && s[j] == "]" && _find_matching_close(s, i) == j);

// =========================
/* 4) Number detection / conversion (ints + simple floats) */
// =========================
function _is_digit(c) = !is_undef(c) && (c >= "0" && c <= "9");

function is_num_like(t) =
    let(i = first_non_ws_any(t), j = last_non_ws_any(t))
    (i <= j) && _num_like_worker(t, i, j, i, false, false);
function _num_like_worker(t, i, j, start, seen_dot, seen_digit) =
    (i > j) ? seen_digit :
    let(c = t[i])
        ((c == "-" || c == "+") && i == start) ? _num_like_worker(t, i+1, j, start, seen_dot, seen_digit) :
        ( c == "." && !seen_dot )              ? _num_like_worker(t, i+1, j, start, true, seen_digit) :
        ( _is_digit(c) )                       ? _num_like_worker(t, i+1, j, start, seen_dot, true) :
                                                 false;

function _str_to_num(t) =
    let(i = first_non_ws_any(t), j = last_non_ws_any(t),
        neg   = (i <= j && t[i] == "-"),
        start = (neg || (i <= j && t[i] == "+")) ? i+1 : i,
        dot   = first_index_of(t, ".", start, j))
    (dot == -1)
        ? _parse_int(t, start, j, 0) * (neg ? -1 : 1)
        : (neg ? -1 : 1) * (_parse_int(t, start, dot-1, 0) + _parse_frac(t, dot+1, j, 1, 0));
function _parse_int(t, a, b, acc) =
    (a > b) ? acc : _parse_int(t, a+1, b, acc*10 + _digit_safe(t[a]));
function _parse_frac(t, a, b, place, acc) =
    (a > b) ? acc : _parse_frac(t, a+1, b, place+1, acc + _digit_safe(t[a]) * pow(10, -place));
function _digit_safe(c) = (is_undef(c) || !_is_digit(c)) ? 0 : (ord(c) - ord("0"));

// =========================
// 5) Identifier helpers + substitution (robust)
// =========================
function is_ident_start(c) =
    (!is_undef(c) && ((c >= "A" && c <= "Z") || (c >= "a" && c <= "z") || (c == "_")));
function is_ident_rest(c) =
    is_ident_start(c) || (!is_undef(c) && (c >= "0" && c <= "9"));

// Robust: no default-arg tricks
function ident_end_index(s, start) =
    (!is_string(s) || start < 0 || start >= len(s) || !is_ident_start(s[start]))
        ? (start - 1)
        : _ident_end_index_core(s, start, start);
function _ident_end_index_core(s, start, k) =
    (k + 1 >= len(s) || !is_ident_rest(s[k + 1])) ? k : _ident_end_index_core(s, start, k + 1);

function _find_name_idx(name, names, i=0) =
    (i >= len(names)) ? -1 :
    (names[i] == name ? i : _find_name_idx(name, names, i+1));

// Substitute all identifiers *inside* token string `t` with their values (as text).
function substitute_idents_in_token(t, names, values, strict, i=0, out="") =
    (i >= len(t)) ? out :
    let(c = t[i])
    (is_ident_start(c)
        ? let(
              e    = ident_end_index(t, i),
              name = (e >= i) ? slice_inclusive(t, i, e) : "",
              idx  = (e >= i) ? _find_name_idx(name, names) : -1,
              rep  = (idx >= 0 && idx < len(values))
                        ? str(values[idx])
                        : (strict && (e >= i)) ? assert(false, str("Unknown identifier: ", name))
                                               : name
          )
          substitute_idents_in_token(
              t, names, values, strict,
              (e >= i) ? (e + 1) : (i + 1),
              str(out, (e >= i) ? rep : c)
          )
        : substitute_idents_in_token(t, names, values, strict, i + 1, str(out, c))
    );

// Extract identifiers from tokens like "swm-10/2" → ["swm"]
function idents_in_token(t, i=0, acc=[]) =
    (i >= len(t)) ? acc :
    let(c = t[i])
    (is_ident_start(c)
        ? let(
              e    = ident_end_index(t, i),
              name = (e >= i) ? slice_inclusive(t, i, e) : ""
          )
          idents_in_token(
              t,
              (e >= i) ? (e + 1) : (i + 1),
              (e >= i) ? concat(acc, [name]) : acc
          )
        : idents_in_token(t, i + 1, acc)
    );

// =========================
// 6) Expression evaluator (+ - * /, parentheses, unary ±)
// =========================
function skip_ws(s, i) = (i < len(s) && is_ws_any(s[i])) ? skip_ws(s, i+1) : i;
function is_num_start_char(c) = _is_digit(c) || (c == ".");

// scan number end (digits + optional single dot)
function scan_number_end(s, i, seen_dot=false) =
    (i >= len(s)) ? (i-1) :
    let(c = s[i])
    (_is_digit(c) ? scan_number_end(s, i+1, seen_dot) :
     (c == "." && !seen_dot) ? scan_number_end(s, i+1, true) :
     (i-1));

function parse_number_at(s, i) =
    let(i1 = skip_ws(s, i))
    (i1 >= len(s) || !is_num_start_char(s[i1]))
        ? [false, 0, i]
        : let(j = scan_number_end(s, i1),
              num = _str_to_num(slice_inclusive(s, i1, j)))
          [true, num, j+1];

function parse_factor(s, i) =
    let(i1 = skip_ws(s, i))
    (i1 < len(s) && s[i1] == "(")
        ? let(r = parse_expr(s, i1+1),
              ok = r[0], val = r[1], k = r[2],
              k1 = skip_ws(s, k))
          (ok && k1 < len(s) && s[k1] == ")"
              ? [true, val, k1+1]
              : [false, 0, i])
    : (i1 < len(s) && (s[i1] == "-" || s[i1] == "+"))
        ? let(r = parse_factor(s, i1+1))
          (r[0] ? [true, (s[i1] == "-" ? -r[1] : r[1]), r[2]] : [false, 0, i])
    : parse_number_at(s, i1);

function parse_term_loop(s, acc, i) =
    let(i1 = skip_ws(s, i))
    (i1 < len(s) && (s[i1] == "*" || s[i1] == "/"))
        ? let(rf = parse_factor(s, i1+1))
          (rf[0]
              ? parse_term_loop(s, (s[i1] == "*" ? acc*rf[1] : acc/rf[1]), rf[2])
              : [false, 0, i])
        : [true, acc, i1];

function parse_term(s, i) =
    let(r = parse_factor(s, i))
    (r[0] ? parse_term_loop(s, r[1], r[2]) : r);

function parse_expr_loop(s, acc, i) =
    let(i1 = skip_ws(s, i))
    (i1 < len(s) && (s[i1] == "+" || s[i1] == "-"))
        ? let(rt = parse_term(s, i1+1))
          (rt[0]
              ? parse_expr_loop(s, (s[i1] == "+" ? acc+rt[1] : acc-rt[1]), rt[2])
              : [false, 0, i])
        : [true, acc, i1];

function parse_expr(s, i) =
    let(r = parse_term(s, i))
    (r[0] ? parse_expr_loop(s, r[1], r[2]) : r);

// Try to fully evaluate `t` → [ok, value]
function eval_expr_full(t) =
    let(r = parse_expr(t, 0), ok = r[0], i2 = skip_ws(t, r[2]))
    (ok && i2 == len(t)) ? [true, r[1]] : [false, 0];

// =========================
// 7) Base mixed parser (numbers, quoted strings, identifiers, nesting)
// =========================
function parse_csv_mixed(s) = _csv_loop_mixed(s, 0, 0, "", [], false);

function _csv_loop_mixed(s, i, depth, tok, acc, in_str) =
    (i >= len(s))
        ? _append_token_mixed(acc, tok)
        : let(
              c        = s[i],
              quote    = (c == "\""),
              in_str2  = in_str ? (!quote) : quote,   // toggle on "
              open     = (!in_str && c == "["),
              close    = (!in_str && c == "]"),
              comma0   = (!in_str && c == "," && depth == 0),
              depth2   = depth + (open ? 1 : 0) - (close ? 1 : 0),
              tok2     = (is_ws_any(c) && !in_str) ? tok : str(tok, c),
              acc2     = comma0 ? _append_token_mixed(acc, tok) : acc,
              tok3     = comma0 ? "" : tok2
          )
          _csv_loop_mixed(s, i+1, depth2, tok3, acc2, in_str2);

function _append_token_mixed(acc, tok) =
    _is_empty(tok) ? acc : concat(acc, [ _parse_element(tok) ]);

function _parse_element(tok) =
    let(i = first_non_ws_any(tok), j = last_non_ws_any(tok))
    (i > j) ? "" :
    let(a = tok[i], b = tok[j], t = slice_inclusive(tok, i, j))
        (a == "[" && b == "]") ? parse_csv_mixed(slice_inclusive(tok, i+1, j-1)) :
        (a == "\"" && b == "\"") ? slice_inclusive(tok, i+1, j-1) :
        (is_num_like(t) ? _str_to_num(t) : t);     // unquoted → raw token text

// =========================
// 8) Tagged parser (to discover IDs from the string)
// =========================
function parse_csv_mixed_tagged(s) = _csv_loop_mixed_tagged(s, 0, 0, "", [], false);

function _csv_loop_mixed_tagged(s, i, depth, tok, acc, in_str) =
    (i >= len(s))
        ? _append_token_mixed_tagged(acc, tok)
        : let(
              c        = s[i],
              quote    = (c == "\""),
              in_str2  = in_str ? (!quote) : quote,
              open     = (!in_str && c == "["),
              close    = (!in_str && c == "]"),
              comma0   = (!in_str && c == "," && depth == 0),
              depth2   = depth + (open ? 1 : 0) - (close ? 1 : 0),
              tok2     = (is_ws_any(c) && !in_str) ? tok : str(tok, c),
              acc2     = comma0 ? _append_token_mixed_tagged(acc, tok) : acc,
              tok3     = comma0 ? "" : tok2
          )
          _csv_loop_mixed_tagged(s, i+1, depth2, tok3, acc2, in_str2);

function _append_token_mixed_tagged(acc, tok) =
    _is_empty(tok) ? acc : concat(acc, [ _parse_element_tagged(tok) ]);

function _parse_element_tagged(tok) =
    let(i = first_non_ws_any(tok), j = last_non_ws_any(tok))
    (i > j) ? ["EMPTY"] :
    let(a = tok[i], b = tok[j], t = slice_inclusive(tok, i, j))
        (a == "[" && b == "]") ? parse_csv_mixed_tagged(slice_inclusive(tok, i+1, j-1)) :
        (a == "\"" && b == "\"") ? ["STR", slice_inclusive(tok, i+1, j-1)] :
        (is_num_like(t) ? ["NUM", _str_to_num(t)] : ["ID", t]);

// flat collector (also digs IDs out of expression tokens)
function collect_identifiers_from_tagged(v) =
    is_list(v)
        ? (len(v) > 0 && is_string(v[0]) && v[0] == "ID"
            ? idents_in_token(v[1])
            : [ for (e = v) each collect_identifiers_from_tagged(e) ])
        : [];

function uniq(xs, i=0, acc=[]) =
    (i >= len(xs)) ? acc :
    uniq(xs, i+1, contains(acc, xs[i]) ? acc : concat(acc, [xs[i]]));
function contains(xs, x, i=0) =
    (i >= len(xs)) ? false :
    (xs[i] == x ? true : contains(xs, x, i+1));

// =========================
// 9) Top-level parsers with comment stripping + correct wrapper detection
// =========================
function parse_csv_mixed_top(s) =
    let(
        s0 = strip_comments(s),
        i  = first_non_ws_any(s0), j = last_non_ws_any(s0)
    )
    (_is_fully_wrapped(s0, i, j)
        ? parse_csv_mixed(slice_inclusive(s0, i+1, j-1))
        : parse_csv_mixed(slice_inclusive(s0, i,   j  )));

function parse_csv_mixed_tagged_top(s) =
    let(
        s0 = strip_comments(s),
        i  = first_non_ws_any(s0), j = last_non_ws_any(s0)
    )
    (_is_fully_wrapped(s0, i, j)
        ? parse_csv_mixed_tagged(slice_inclusive(s0, i+1, j-1))
        : parse_csv_mixed_tagged(slice_inclusive(s0, i,   j  )));

// =========================
// 10) Per-input packaging using GLOBAL registry (optional)
// =========================
function vector_variable_parser(s, strict=true) =
    let(
        s0     = strip_comments(s),
        i      = first_non_ws_any(s0), j = last_non_ws_any(s0),
        s_trim = (i > j) ? "" : slice_inclusive(s0, i, j),
        tagged = parse_csv_mixed_tagged_top(s_trim),
        namesU = uniq(collect_identifiers_from_tagged(tagged)),
        valsU  = [ for (nm = namesU)
                    let(idx = _find_name_idx(nm, RESOLVE_NAMES))
                      (idx >= 0 && idx < len(RESOLVE_VALUES))
                        ? RESOLVE_VALUES[idx]
                        : (strict ? assert(false, str("Unknown identifier: ", nm)) : nm) ]
    )
    [ s_trim, namesU, valsU, strict ];

// =========================
// 11) Resolvers (with substitution + evaluation)
// =========================
function parse_csv_mixed_top_resolve(pkg_or_s, names=undef, values=undef, strict=false) =
    is_list(pkg_or_s) && is_undef(names)
        ? _parse_csv_mixed_top_resolve_core(pkg_or_s[0], pkg_or_s[1], pkg_or_s[2],
                                            (len(pkg_or_s) > 3) ? pkg_or_s[3] : false)
        : _parse_csv_mixed_top_resolve_core(pkg_or_s, names, values, strict);

function _parse_csv_mixed_top_resolve_core(s, names, values, strict=false) =
    let(
        s0 = strip_comments(s),
        i  = first_non_ws_any(s0), j = last_non_ws_any(s0)
    )
    parse_csv_mixed_resolve(
        _is_fully_wrapped(s0, i, j) ? slice_inclusive(s0, i+1, j-1) : slice_inclusive(s0, i, j),
        names, values, strict);

function parse_csv_mixed_resolve(s, names, values, strict) =
    _csv_loop_mixed_resolve(s, 0, 0, "", [], false, names, values, strict);

function _csv_loop_mixed_resolve(s, i, depth, tok, acc, in_str, names, values, strict) =
    (i >= len(s))
        ? _append_token_mixed_resolve(acc, tok, names, values, strict)
        : let(
              c        = s[i],
              quote    = (c == "\""),
              in_str2  = in_str ? (!quote) : quote,
              open     = (!in_str && c == "["),
              close    = (!in_str && c == "]"),
              comma0   = (!in_str && c == "," && depth == 0),
              depth2   = depth + (open ? 1 : 0) - (close ? 1 : 0),
              tok2     = (is_ws_any(c) && !in_str) ? tok : str(tok, c),
              acc2     = comma0 ? _append_token_mixed_resolve(acc, tok, names, values, strict) : acc,
              tok3     = comma0 ? "" : tok2
          )
          _csv_loop_mixed_resolve(s, i+1, depth2, tok3, acc2, in_str2, names, values, strict);

function _append_token_mixed_resolve(acc, tok, names, values, strict) =
    _is_empty(tok) ? acc : concat(acc, [ _parse_element_resolve(tok, names, values, strict) ]);

function _parse_element_resolve(tok, names, values, strict) =
    let(i = first_non_ws_any(tok), j = last_non_ws_any(tok))
    (i > j) ? "" :
    let(a = tok[i], b = tok[j], t0 = slice_inclusive(tok, i, j))
        (a == "[" && b == "]")
            ? parse_csv_mixed_resolve(slice_inclusive(tok, i+1, j-1), names, values, strict)
        : (a == "\"" && b == "\"")
            ? slice_inclusive(tok, i+1, j-1) // quoted string
        : let(tSub = substitute_idents_in_token(t0, names, values, strict),
              ev  = eval_expr_full(tSub))
            (ev[0] ? ev[1] : (is_num_like(tSub) ? _str_to_num(tSub) : tSub));  // number if evaluable

// =========================
// 12) Convenience: always return 2D rows
// =========================
function _ensure_2d_rows(v) = (len(v) == 0) ? [] : (is_list(v[0]) ? v : [v]);

function parse_csv_mixed_top_resolve_auto(s, strict=false) =
    _parse_csv_mixed_top_resolve_core(s, RESOLVE_NAMES, RESOLVE_VALUES, strict);

// One-liner for Customizer strings (always returns 2D)
function parse_user_vector(s, strict=false) =
    _ensure_2d_rows( parse_csv_mixed_top_resolve_auto(s, strict) );
