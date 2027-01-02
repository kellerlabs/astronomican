// Astronomican - Weapon Holder Test
//
// One tip or pedestal of the army tray on a plate with the weapon's outline, to try magnet, fit and measurements before printing a tray.

include <../lib/army_tray.scad>

/* [General] */
// tip for a magnet inside a cuff, pedestal for a magnet on a flat spot. The parameters are the same as in army_tray.scad.
holder = "pedestal";  // [tip, pedestal]

/* [Tip] */
// Width of a weapon in mm. Turn parts that stick out further into a gap.
tip_weapon_width = 14;  // [5:0.5:60]
// Magnet on the tip, diameter x height in mm
tip_magnet = "3x2";  // [2x1, 3x1, 3x2]
// Straight neck below the tip in mm, reaches past armour around the weapon's magnet
tip_neck_length = 8;  // [0:0.5:20]

/* [Pedestal] */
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

/* [Debug Parameters] */
// Color the parts
debug_colors = false;  // [false,true]
// Show the BOSL2 anchors
debug_anchors = false;  // [false,true]
// Drop the chamfers
disable_chamfer = false;  // [false,true]

/* [Hidden] */
$fn = 100;

group = holder == "tip" ? army_tray_tip_group(tip_weapon_width, 1, magnet = tip_magnet, neck_length = tip_neck_length)
  : army_tray_pedestal_group([weapon_width, weapon_length], [flat_width, flat_length], weapon_offset = [weapon_to_side, weapon_to_end], flat_offset = flat_to_end, weapon_magnet = weapon_magnet_diameter,
    height = pedestal_height, magnet = [pedestal_magnet_diameter, pedestal_magnet_height]);

army_tray_weapon_test(group, debug_colors, disable_chamfer, anchor = BOTTOM)
  if (debug_anchors) show_anchors();
