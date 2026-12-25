// Astronomican - Hull Painting Handle Top Test
//
// Test file for the hull handle top and its fit under the hull insert.

include <../lib/hull_painting_handle_top.scad>

$fn = 32;

_hull = hull_by_name("Martian hover tank 65x54.2");

// The disc fills the 2mm recess and keeps its ribs outside the hull
assert(KL_PAINTING_HANDLE_TOP_DISC_THICKNESS > KL_HULL_INSERT_RECESS);

// The measured hull less the 0.6mm clearance, without a transition
hull_painting_handle_top(_hull.inner_length, _hull.inner_width) assert(approx($parent_size, [64.4, 53.6, 4.2 + 15]));

// Seated under the insert, magnet face to tray side
right(90) hull_painting_handle_top(_hull.inner_length, _hull.inner_width, debug_colors = true)
  attach(BOTTOM, BOTTOM, spin = 180) hull_insert(_hull.inner_length, _hull.inner_width, _hull.inner_height_deep, _hull.inner_height_shallow);

// Magnets at the walls and next to each other, no chamfers
back(80) hull_painting_handle_top(_hull.inner_length, _hull.inner_width, magnet_ring_fraction = 1);
back(80) right(90) hull_painting_handle_top(_hull.inner_length, _hull.inner_width, magnet_ring_fraction = 0.05, disable_chamfer = true);

// The smallest hull needs a transition under the arm; a recess deeper than the disc warns
back(160) hull_painting_handle_top(19.3, 19.3, debug_colors = true);
back(160) right(90) hull_painting_handle_top(_hull.inner_length, _hull.inner_width, recess = 5);
