// Astronomican - Painting Handle Top Test
//
// Test file for painting_handle_top module and its transition height.

include <../lib/painting_handle_top.scad>

$fn = 32;

// HomeRacker connector arm: 19.2mm square with 1mm chamfered corners
assert(approx(KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH, 19.2));
assert(approx(KL_PAINTING_HANDLE_TOP_SOCKET_CORNER_RADIUS, norm([9.6, 8.6])));

// Only discs narrower than the arm's corners get a transition, round or oval
assert(painting_handle_top_transition_height([30.665, 30.665]) == 0);
assert(painting_handle_top_transition_height([28.2, 15.8], 2.2) == 0);
assert(approx(painting_handle_top_transition_height([11.08, 11.08]), KL_PAINTING_HANDLE_TOP_SOCKET_CORNER_RADIUS - 11.08));
assert(painting_handle_top_transition_height([14.9, 9.9], 2.2) > 0);

// The transition is never shorter than the largest outward step, so its overhang stays within 45°
for (disc = [[[9, 9], 2], [[11.08, 11.08], 2], [[12.5, 12.5], 2], [[14.9, 9.9], 2], [[14.9, 9.9], 2.2]])
  let(_height = painting_handle_top_transition_height(disc[0], disc[1]))
    assert(max([for (angle = [0:0.5:360]) painting_handle_top_socket_radius(angle) - superellipse_radius(disc[0], disc[1], angle)]) <= _height + 1e-9,
      str("Overhang past 45° on a ", disc[0], " disc"));

// Socket outline: sides, chamfered corner, never past the corner radius
assert(approx(painting_handle_top_socket_radius(0), 9.6));
assert(approx(painting_handle_top_socket_radius(90), 9.6));
assert(approx(painting_handle_top_socket_radius(45), (19.2 - 1) / sqrt(2)));
assert(max([for (angle = [0:0.5:360]) painting_handle_top_socket_radius(angle)]) <= KL_PAINTING_HANDLE_TOP_SOCKET_CORNER_RADIUS + 1e-9);

// Every measured base renders with its default magnets, matching the insert's layout; 25mm with a transition
for (i = [0:5]) let(_base = round_base([25, 32, 40, 50, 60, 80][i]))
  right([0, 35, 80, 135, 200, 290][i])
    painting_handle_top(inner_diameter = _base.inner_diameter, inner_opening_diameter = _base.inner_opening_diameter, magnet_count = _base.default_magnet_count, inner_nub_diameter = _base.inner_nub_diameter);

// A single magnet over the 80mm base's nub moves onto a ring of two like the insert's, with a warning
back(80) right(100) painting_handle_top(inner_diameter = 74.1, inner_opening_diameter = 76, magnet_count = 1, inner_nub_diameter = 6);

// Unmeasured opening uses the inner diameter; debug colors, no chamfers
back(80) painting_handle_top(inner_diameter = 59.85, magnet_count = 4, debug_colors = true, disable_chamfer = true);

// Too many magnets render the maximum of 3, with a warning
back(80) right(-50) painting_handle_top(inner_diameter = 21.38, inner_opening_diameter = 22.36, magnet_count = 7);

// Explicit ring and smaller magnets; a disc narrower than the arm's sides
back(160) right(-50) painting_handle_top(inner_diameter = 17, inner_opening_diameter = 18);

back(160) painting_handle_top(inner_diameter = 59.85, magnet_count = 5, magnet_ring_radius = 15, magnet_diameter = 5, magnet_height = 1);

// Oval: measured 60x35.5 with its 2.2 outline, 4 magnets in a cross, a plain ellipse
let(_oval = oval_base(60, 35.5)) {
  back(240) oval_painting_handle_top(
    inner_length = _oval.inner_length, inner_width = _oval.inner_width,
    inner_opening_length = _oval.inner_opening_length, inner_opening_width = _oval.inner_opening_width,
    shape_exponent = _oval.inner_shape_exponent, debug_colors = true
  );
  back(240) right(70) oval_painting_handle_top(inner_length = _oval.inner_length, inner_width = _oval.inner_width, magnet_count = 4, disable_chamfer = true);
  // A ring fraction too small widens the cross off the nub like the insert's, with a warning
  back(240) right(140) oval_painting_handle_top(inner_length = _oval.inner_length, inner_width = _oval.inner_width, magnet_count = 4, magnet_ring_fraction = 0.05, inner_nub_diameter = _oval.inner_nub_diameter);
}

// 105x70 takes its listed magnet positions, the same the insert uses
let(_oval = oval_base(105, 70))
  back(420) oval_painting_handle_top(
    inner_length = _oval.inner_length, inner_width = _oval.inner_width,
    inner_opening_length = _oval.inner_opening_length, inner_opening_width = _oval.inner_opening_width,
    shape_exponent = _oval.inner_shape_exponent, magnet_count = _oval.default_magnet_count, magnet_positions = _oval.magnet_positions
  );

// A narrow oval needs a transition under the arm's corners
back(320) oval_painting_handle_top(inner_length = 30, inner_width = 20, shape_exponent = 2.2, debug_colors = true);
