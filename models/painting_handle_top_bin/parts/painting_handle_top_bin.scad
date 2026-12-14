// Astronomican - Painting Handle Top Bin
//
// Gridfinity bin that stores painting handle tops of one base size lying flat in pockets.

include <../lib/painting_handle_top_bin.scad>

/* [Bin] */
// Base size of the stored handle tops; lists the fully measured bases
base = "25";  // ["25", "32", "40", "50", "60", "80", "60x35.5", "105x70"]
// Grid units along X; 0 picks the narrowest width that holds a column of tops, or one more when that leaves less space unused
units_x = 0;  // [0:1:8]
// Grid units along Y, the same for every bin in a stack; 4 fits an A1 mini, rounds up to 160mm need 4, the 170x109 oval needs 5
units_y = 5;  // [1:1:8]
// Height units, 7mm each; 0 picks the lowest that stacks over the tops, a lower bin warns
units_z = 0;  // [0:1:20]
// Press the base size into the back wall
wall_label = true;  // [false,true]

/* [Debug Parameters] */
// Color the bin parts and the pockets
debug_colors = false;  // [false,true]
// Show the BOSL2 anchors
debug_anchors = false;  // [false,true]

/* [Hidden] */
$fn = 100;
_disc = painting_handle_top_disc(base_by_name(base));

painting_handle_top_bin(_disc[0], _disc[1], label = base, units_x = units_x, units_y = units_y, units_z = units_z, wall_label = wall_label, debug_colors = debug_colors) {
  if (debug_anchors) show_anchors();
}
