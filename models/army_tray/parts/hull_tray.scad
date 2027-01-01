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
// Pockets for 6x2mm magnets in front of the hull, for weapons with a magnet
weapons = 2;  // [0:1:8]
// Room between the hull's highest point and the handle in mm, for fingers and for lifting the hull off its magnets
height_clearance = 20;  // [15:1:80]
// Pockets for 6x2mm magnets in the feet. Four in the corners let go easily when you lift the tray.
grid_magnets = "corners";  // [corners, all, none]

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

army_tray_parts(part, hull_tray_layout(_hull).units, _hull.outer_height, height_clearance, label_text, label_font, label_text_size, debug_colors, debug_anchors, disable_chamfer)
  hull_tray(_hull, weapons, grid_magnets, debug_colors, disable_chamfer, anchor = BOTTOM)
    if (debug_anchors && part != "assembly") show_anchors();
