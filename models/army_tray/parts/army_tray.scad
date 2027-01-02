// Astronomican - Army Tray
//
// Gridfinity tray that carries the models of one unit and their loose weapons in a crate, with two end walls that hold a HomeRacker support as the handle.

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

// Show blocks in place of models and weapons in the previews of assembly and tray. They never get exported.
show_models = true;  // [false,true]

/* [Round bases, 25 mm] */
// Number of models
count_25 = 0;  // [0:1:40]
// Space around each base in mm, also to the sides of the tray. Between two neighbours the larger value counts, 0 puts them base to base. Raise it when weapons or arms need more room than turning the models gives.
clearance_25 = 2;  // [0:0.5:60]

/* [Round bases, 32 mm] */
// Number of models
count_32 = 0;  // [0:1:40]
// Space around each base in mm
clearance_32 = 2;  // [0:0.5:60]

/* [Round bases, 60 mm] */
// Number of models
count_60 = 0;  // [0:1:20]
// Space around each base in mm
clearance_60 = 2;  // [0:0.5:60]

/* [Oval bases, 60x35.5 mm] */
// Number of models
count_60x35 = 0;  // [0:1:20]
// Space around each base in mm
clearance_60x35 = 2;  // [0:0.5:60]

/* [Oval bases, 105x70 mm] */
// Number of models
count_105x70 = 0;  // [0:1:20]
// Space around each base in mm
clearance_105x70 = 2;  // [0:0.5:60]

/* [Weapons on tips] */
// Number of weapons with their magnet inside a cuff, such as arms
count_tips = 0;  // [0:1:40]
// Space around each weapon in mm, between two neighbours the larger value counts
clearance_tips = 2;  // [0:0.5:60]
// Width of a weapon in mm. Turn parts that stick out further into a gap.
tip_weapon_width = 14;  // [5:0.5:60]
// Magnet on the tip, diameter x height in mm
tip_magnet = "3x2";  // [2x1, 3x1, 3x2]
// Straight neck below the tip in mm, reaches past armour around the weapon's magnet
tip_neck_length = 8;  // [0:0.5:20]

/* [Weapons on pedestals] */
// Number of weapons with their magnet on a flat spot
count_pedestals = 0;  // [0:1:40]
// Space around each weapon in mm, between two neighbours the larger value counts
clearance_pedestals = 2;  // [0:0.5:60]
// Whole weapon seen from above, width in mm
weapon_width = 20;  // [5:0.1:120]
// Whole weapon seen from above, length in mm
weapon_length = 40;  // [5:0.1:200]
// From the rim of the weapon's magnet to the left side of the weapon in mm, seen from above with the end nearest to the magnet towards you. 0 when the magnet is in the middle
weapon_to_side = 0;  // [0:0.1:60]
// From the rim of the weapon's magnet to the nearest end of the weapon in mm, 0 when the magnet is in the middle
weapon_to_end = 0;  // [0:0.1:100]
// Diameter of the weapon's own magnet in mm
weapon_magnet_diameter = 6;  // [1:0.5:10]
// Flat spot around the magnet, width in mm. The magnet sits in the middle of it.
flat_width = 10;  // [4:0.1:60]
// Flat spot around the magnet, length in mm
flat_length = 12;  // [4:0.1:100]
// From the rim of the weapon's magnet to the flat spot's edge towards the same end in mm, 0 when the magnet is in the middle
flat_to_end = 0;  // [0:0.1:50]
// Height of the pedestal in mm, more than what hangs below the flat spot. 0 leaves a flush magnet pocket in the floor.
pedestal_height = 4;  // [0:0.2:20]
// Magnet in the pedestal, diameter in mm. Shrinks when the pedestal is too small for it, see the console.
pedestal_magnet_diameter = 6;  // [1:1:10]
// Magnet in the pedestal, height in mm
pedestal_magnet_height = 2;  // [1:0.5:3]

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
  army_tray_group(oval_base(105, 70), count_105x70, clearance_105x70),
  army_tray_tip_group(tip_weapon_width, count_tips, clearance_tips, tip_magnet, tip_neck_length),
  army_tray_pedestal_group([weapon_width, weapon_length], [flat_width, flat_length], count_pedestals, clearance_pedestals, [weapon_to_side, weapon_to_end], flat_to_end, weapon_magnet_diameter,
    pedestal_height, [pedestal_magnet_diameter, pedestal_magnet_height])
];
layout = army_tray_layout(groups, units_y_max);

army_tray_parts(part, layout.units, model_height, height_clearance, label_text, label_font, label_text_size, debug_colors, debug_anchors, disable_chamfer)
  army_tray(groups, layout, recess_depth, grid_magnets, debug_colors, disable_chamfer, anchor = BOTTOM)
    if (debug_anchors && part != "assembly") show_anchors();
if (in_list(part, ["assembly", "tray"]) && show_models) army_tray_ghosts(groups, layout, recess_depth);
