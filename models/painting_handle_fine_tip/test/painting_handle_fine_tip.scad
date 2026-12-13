// Astronomican - Painting Handle Fine Tip Test
//
// Test file for painting_handle_fine_tip module and its size functions.

include <../lib/painting_handle_fine_tip.scad>

$fn = 32;

// Magnet sizes by name
assert(painting_handle_fine_tip_magnet("2x1") == [2, 1]);
assert(painting_handle_fine_tip_magnet("3x1") == [3, 1]);
assert(painting_handle_fine_tip_magnet("3x2") == [3, 2]);

// Tip: pocket with 0.2mm clearance plus three 0.4mm lines of rim
assert(approx(painting_handle_fine_tip_radius(3), 2.8));
assert(approx(painting_handle_fine_tip_radius(2), 2.3));

// The cone rises to the arm's corners at 45°, so the overall height is the corner step plus the arm
for (diameter = [2, 3])
  let(_radius = painting_handle_fine_tip_radius(diameter))
    assert(approx(painting_handle_fine_tip_height(diameter), KL_PAINTING_HANDLE_TOP_SOCKET_CORNER_RADIUS - _radius + BASE_UNIT));

// Every magnet size renders, the 3x2 default with debug colors
for (i = idx(KL_PAINTING_HANDLE_FINE_TIP_MAGNETS))
  let(_magnet = KL_PAINTING_HANDLE_FINE_TIP_MAGNETS[i][1])
    right(i * 30) painting_handle_fine_tip(magnet_diameter = _magnet[0], magnet_height = _magnet[1], debug_colors = i == 2);
