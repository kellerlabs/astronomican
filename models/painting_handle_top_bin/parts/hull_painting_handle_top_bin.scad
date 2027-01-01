// Astronomican - Hull Painting Handle Top Bin
//
// Gridfinity bin that stores hull painting handle tops of one hull lying flat in pockets.

include <../lib/hull_painting_handle_top_bin.scad>

/* [Hull] */
// Hull of the stored handle tops; lists the hulls measured in data/hulls.json
hull = "Martian hover tank 65x54";  // ["Martian hover tank 65x54"]
// Measured inner length in mm, same as the handle top; 0 takes the value from data/hulls.json
inner_length = 0;
// Measured inner width in mm, same as the handle top; 0 takes the value from data/hulls.json
inner_width = 0;
// Gap between handle top and hull walls in mm, same as the handle top
fit_clearance = 0.6;  // [0:0.1:3]

/* [Bin] */
// Grid units along X; 0 picks the narrowest width that holds a column of tops, or one more when that leaves less space unused
units_x = 0;  // [0:1:8]
// Grid units along Y, the same for every bin in a stack; 4 fits an A1 mini
units_y = 5;  // [1:1:8]
// Height units, 7mm each; 0 picks the lowest that stacks over the tops, a lower bin warns
units_z = 0;  // [0:1:20]
// Press the hull size into the back wall
wall_label = true;  // [false,true]

/* [Debug Parameters] */
// Color the bin parts and the pockets
debug_colors = false;  // [false,true]
// Show the BOSL2 anchors
debug_anchors = false;  // [false,true]

/* [Hidden] */
$fn = 100;
_hull = hull_by_name(hull);

hull_painting_handle_top_bin(
  inner_length = inner_length > 0 ? inner_length : _hull.inner_length, inner_width = inner_width > 0 ? inner_width : _hull.inner_width,
  fit_clearance = fit_clearance, units_x = units_x, units_y = units_y, units_z = units_z, wall_label = wall_label, debug_colors = debug_colors
) {
  if (debug_anchors) show_anchors();
}
