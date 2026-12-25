// Astronomican - Hull Painting Handle Top
//
// Magnetic handle top for painting a vehicle on its hull insert, on a HomeRacker support as handle.

include <../lib/hull_painting_handle_top.scad>

/* [Hull] */
// Hull, same as the insert; lists the hulls measured in data/hulls.json
hull = "Martian hover tank 65x54.2";  // ["Martian hover tank 65x54.2"]
// Measured inner length in mm, same as the insert; 0 takes the value from data/hulls.json
inner_length = 0;
// Measured inner width in mm, same as the insert; 0 takes the value from data/hulls.json
inner_width = 0;
// Distance from the hull's rim up to the insert in mm, same as the insert
recess = 2;  // [0:0.2:5]
// Gap between handle top and hull walls in mm, both sides together
fit_clearance = 0.6;  // [0:0.1:3]

/* [Magnets] */
// Every magnet setting must match the insert, or the magnets miss each other
// Magnet diameter in mm
magnet_diameter = 6;
// Magnet height in mm
magnet_height = 2;
// Magnet rectangle as a fraction of the inner length and width, same as the insert; 0 takes the shared default of 2/3
magnet_ring_fraction = 0;  // [0:0.05:1]

/* [Debug Parameters] */
// Color the disc green, the transition blue, and pockets, socket and lockpin holes red
debug_colors = false;  // [false,true]
// Show the BOSL2 anchors
debug_anchors = false;  // [false,true]
// Drop the chamfers
disable_chamfer = false;  // [false,true]

/* [Hidden] */
$fn = 100;
_hull = hull_by_name(hull);

hull_painting_handle_top(
  inner_length = inner_length > 0 ? inner_length : _hull.inner_length, inner_width = inner_width > 0 ? inner_width : _hull.inner_width,
  recess = recess, magnet_diameter = magnet_diameter, magnet_height = magnet_height,
  magnet_ring_fraction = magnet_ring_fraction > 0 ? magnet_ring_fraction : KL_BASE_INSERT_MAGNET_RING_FRACTION,
  fit_clearance = fit_clearance, debug_colors = debug_colors, disable_chamfer = disable_chamfer
) {
  if (debug_anchors) show_anchors();
}
