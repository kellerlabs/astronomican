// Astronomican - Hull Tray
//
// Gridfinity tray that carries one vehicle and its magnetized weapons in a crate, with two end walls that hold a HomeRacker support as the handle.

include <../lib/army_tray_parts.scad>
include <../lib/hull_tray.scad>

/* [General] */
// assembly shows everything put together. Switch to print before you export.
part = "assembly";  // [assembly, print, tray, wall, support, lockpins, label]
// Hull, lists the hulls measured in data/hulls.json
hull = "Martian hover tank 65x54";  // ["Martian hover tank 65x54"]
// Room between the hull's highest point and the handle in mm, for fingers and for lifting the hull off its magnets
height_clearance = 20;  // [15:1:80]
// Pockets for 6x2mm magnets in the feet. Four in the corners let go easily when you lift the tray.
grid_magnets = "corners";  // [corners, all, none]
// Show blocks in place of hull and weapons in the previews of assembly and tray. They never get exported.
show_models = true;  // [false,true]

/* [Weapons on tips] */
// Number of weapons with their magnet inside a cuff, such as arms
count_tips = 0;  // [0:1:8]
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
count_pedestals = 2;  // [0:1:8]
// Space around each weapon in mm, between two neighbours the larger value counts
clearance_pedestals = 2;  // [0:0.5:60]
// Whole weapon seen from above, width in mm
weapon_width = 20;  // [5:0.1:120]
// Whole weapon seen from above, length in mm
weapon_length = 20;  // [5:0.1:200]
// From the rim of the weapon's magnet to the left side of the weapon in mm, seen from above with the end nearest to the magnet towards you. 0 when the magnet is in the middle
weapon_to_side = 0;  // [0:0.1:60]
// From the rim of the weapon's magnet to the nearest end of the weapon in mm, 0 when the magnet is in the middle
weapon_to_end = 0;  // [0:0.1:100]
// Diameter of the weapon's own magnet in mm
weapon_magnet_diameter = 6;  // [1:0.5:10]
// Flat spot around the magnet, width in mm. The magnet sits in the middle of it.
flat_width = 9.2;  // [4:0.1:60]
// Flat spot around the magnet, length in mm
flat_length = 9.2;  // [4:0.1:100]
// From the rim of the weapon's magnet to the flat spot's edge towards the same end in mm, 0 when the magnet is in the middle
flat_to_end = 0;  // [0:0.1:50]
// Height of the pedestal in mm, more than what hangs below the flat spot. 0 leaves a flush magnet pocket in the floor.
pedestal_height = 4;  // [0:0.2:20]
// Magnet in the pedestal, diameter in mm. Shrinks when the pedestal is too small for it, see the console.
pedestal_magnet_diameter = 6;  // [1:1:10]
// Magnet in the pedestal, height in mm
pedestal_magnet_height = 2;  // [1:0.5:3]

/* [Label] */
// Name of the vehicle, on a sleeve on top of the handle. Leave it empty for a handle without a label.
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
_hull = hull_by_name(hull);
weapons = [
  army_tray_tip_group(tip_weapon_width, count_tips, clearance_tips, tip_magnet, tip_neck_length),
  army_tray_pedestal_group([weapon_width, weapon_length], [flat_width, flat_length], count_pedestals, clearance_pedestals, [weapon_to_side, weapon_to_end], flat_to_end, weapon_magnet_diameter,
    pedestal_height, [pedestal_magnet_diameter, pedestal_magnet_height])
];

army_tray_parts(part, hull_tray_layout(_hull, weapons).units, _hull.outer_height, height_clearance, label_text, label_font, label_text_size, debug_colors, debug_anchors, disable_chamfer)
  hull_tray(_hull, weapons, grid_magnets, debug_colors, disable_chamfer, anchor = BOTTOM)
    if (debug_anchors && part != "assembly") show_anchors();
if (in_list(part, ["assembly", "tray"]) && show_models) hull_tray_ghosts(_hull, weapons);
