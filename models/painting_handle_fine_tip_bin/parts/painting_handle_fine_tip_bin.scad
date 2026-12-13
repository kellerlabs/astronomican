// Astronomican - Painting Handle Fine Tip Bin
//
// Gridfinity bin that stores painting handle fine tips upright on pegs.

include <../lib/painting_handle_fine_tip_bin.scad>

/* [Bin] */
// Grid units along X; 0 picks the narrowest width that holds a column of tips, or one more when that leaves less space unused
units_x = 0;  // [0:1:8]
// Grid units along Y, the same for every bin in a stack
units_y = 5;  // [1:1:8]
// Neck length of the longest stored tips in mm; sets the bin height, 8 or less fits 6 units
neck_length = 8;  // [0:1:20]
// Height units, 7mm each; 0 picks the lowest that stacks over the tips, a lower bin warns
units_z = 0;  // [0:1:20]

/* [Debug Parameters] */
// Color the bin parts and the pegs
debug_colors = false;  // [false,true]
// Show the BOSL2 anchors
debug_anchors = false;  // [false,true]

/* [Hidden] */
$fn = 100;

painting_handle_fine_tip_bin(units_x = units_x, units_y = units_y, neck_length = neck_length, units_z = units_z, debug_colors = debug_colors) {
  if (debug_anchors) show_anchors();
}
