// Astronomican - Painting Handle Stand
//
// Gridfinity bin that holds painting handles upright to dry and stores spare supports lying flat.

include <../lib/painting_handle_stand.scad>

/* [Stand] */
// Grid units along X, 42mm each
units_x = 5;  // [2:1:9]
// Grid units along Y; 5 matches the handle top bins
units_y = 5;  // [2:1:9]
// Height units, 7mm each; 0 picks the lowest with room for supports lying flat, a lower stand warns
units_z = 0;  // [0:1:20]
// 6x2mm magnet pockets in each cell's bottom corners
magnet_holes = true;

/* [Debug Parameters] */
// Color the bin parts and the holes
debug_colors = false;  // [false,true]
// Show the BOSL2 anchors
debug_anchors = false;  // [false,true]
// Drop the hole chamfers
disable_chamfer = false;  // [false,true]

/* [Hidden] */
$fn = 100;

painting_handle_stand(units_x, units_y, units_z, magnet_holes = magnet_holes, debug_colors = debug_colors, disable_chamfer = disable_chamfer) {
  if (debug_anchors) show_anchors();
}
