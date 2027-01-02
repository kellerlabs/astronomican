// Astronomican - Army Tray
//
// Gridfinity tray that carries the models of one unit in a crate, with two end walls that hold a HomeRacker support as the handle.

include <../lib/army_tray_parts.scad>

/* [General] */
// assembly shows everything put together. Switch to print before you export.
part = "assembly";  // [assembly, print, tray, wall, support, lockpins, label]
// Tallest model of the unit in mm, base included
model_height = 50;  // [20:1:250]
// Room between the tallest model and the handle in mm, for fingers and for lifting a model off its magnets
height_clearance = 20;  // [15:1:80]
// Largest depth in 42mm units, crates end at 7. The tray gets wider when the models need more.
units_y_max = 5;  // [2:1:9]

/* [Round bases, 25 mm] */
// Number of models
count_25 = 0;  // [0:1:40]
// Space around each base in mm, 0 puts them base to base. Raise it when weapons or arms need more room than turning the models gives.
clearance_25 = 1;  // [0:0.5:60]

/* [Round bases, 32 mm] */
// Number of models
count_32 = 0;  // [0:1:40]
// Space around each base in mm
clearance_32 = 1;  // [0:0.5:60]

/* [Round bases, 60 mm] */
// Number of models
count_60 = 0;  // [0:1:20]
// Space around each base in mm
clearance_60 = 1;  // [0:0.5:60]

/* [Oval bases, 60x35.5 mm] */
// Number of models
count_60x35 = 0;  // [0:1:20]
// Space around each base in mm
clearance_60x35 = 1;  // [0:0.5:60]

/* [Oval bases, 105x70 mm] */
// Number of models
count_105x70 = 0;  // [0:1:20]
// Space around each base in mm
clearance_105x70 = 1;  // [0:0.5:60]

/* [Tray] */
// How deep a base sinks into the tray in mm
recess_depth = 1.6;  // [0.4:0.2:2.4]
// Pockets for 6x2mm magnets in the feet. Four in the corners let go easily when you lift the tray.
grid_magnets = "corners";  // [corners, all, none]

/* [Label] */
// Name of the unit, on a sleeve on top of the handle. Leave it empty for a handle without a label.
label_text = "";
label_font = "Orbitron";  // [Orbitron, Source Code Pro]
// Shrinks to 5 when the text is too long for the handle. Letters that still don't fit are cut off, see the console.
label_text_size = 8;  // [5:0.5:9.5]

/* [Debug Parameters] */
// Color the parts
debug_colors = false;  // [false,true]
// Show the BOSL2 anchors
debug_anchors = false;  // [false,true]
// Drop the chamfers
disable_chamfer = false;  // [false,true]

/* [Hidden] */
$fn = 100;

groups = [
  army_tray_group(round_base(25), count_25, clearance_25),
  army_tray_group(round_base(32), count_32, clearance_32),
  army_tray_group(round_base(60), count_60, clearance_60),
  army_tray_group(oval_base(60, 35.5), count_60x35, clearance_60x35),
  army_tray_group(oval_base(105, 70), count_105x70, clearance_105x70)
];
layout = army_tray_layout(groups, units_y_max);

army_tray_parts(part, layout.units, model_height, height_clearance, label_text, label_font, label_text_size, debug_colors, debug_anchors, disable_chamfer)
  army_tray(groups, layout, recess_depth, grid_magnets, debug_colors, disable_chamfer, anchor = BOTTOM)
    if (debug_anchors && part != "assembly") show_anchors();
