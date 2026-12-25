// Astronomican - Hull Painting Handle Top Test
//
// Test file for the hull handle top and its fit under the hull insert.

include <../lib/hull_painting_handle_top.scad>

$fn = 32;

_hull = hull_by_name("Martian hover tank 65x54");

// The disc fills the 2mm recess and keeps its ribs outside the hull
assert(KL_PAINTING_HANDLE_TOP_DISC_THICKNESS > KL_HULL_INSERT_RECESS);

// The measured hull less the 0.6mm clearance, without a transition
hull_painting_handle_top(_hull.inner_length, _hull.inner_width) assert(approx($parent_size, [64.4, 53.4, 4.2 + 15]));

// Seated under the insert, magnet face to tray side
right(90) hull_painting_handle_top(_hull.inner_length, _hull.inner_width, debug_colors = true)
  attach(BOTTOM, BOTTOM, spin = 180) hull_insert(_hull.inner_length, _hull.inner_width, _hull.inner_height_deep, _hull.inner_height_shallow);

// Magnets at the walls and next to each other, no chamfers
back(80) hull_painting_handle_top(_hull.inner_length, _hull.inner_width, magnet_ring_fraction = 1);
back(80) right(90) hull_painting_handle_top(_hull.inner_length, _hull.inner_width, magnet_ring_fraction = 0.05, disable_chamfer = true);

// The disc radius follows the outline round its corners, so the transition starts on the disc
for (_size = [[19.3, 19.3], [19.3, 60], [_hull.inner_length, _hull.inner_width]]) let(_disc = hull_painting_handle_top_disc(_size.x, _size.y), _outline = rect(2 * _disc[0], rounding = KL_HULL_INSERT_ROUNDING, $fn = 720))
  for (_angle = KL_PAINTING_HANDLE_TOP_TRANSITION_ANGLES) let(_point = superellipse_radius(_disc[0], _disc[1], _angle, KL_HULL_INSERT_ROUNDING) * [cos(_angle), sin(_angle)])
    assert(norm(_point - path_closest_point(_outline, _point, closed = true)[1]) < 0.001, str(_size, " leaves the outline at ", _angle));

// The smallest hull needs a transition as high as the arm's corners reach past the rounded disc; a recess deeper than the disc warns
_small_disc = hull_painting_handle_top_disc(19.3, 19.3);
_small_transition = painting_handle_top_transition_height(_small_disc[0], _small_disc[1], KL_HULL_INSERT_ROUNDING);
assert(_small_transition > painting_handle_top_transition_height(_small_disc[0], _small_disc[1]));
back(160) hull_painting_handle_top(19.3, 19.3, debug_colors = true) assert(approx($parent_size.z, 4.2 + _small_transition + 15));
back(160) right(90) hull_painting_handle_top(_hull.inner_length, _hull.inner_width, recess = 5);
