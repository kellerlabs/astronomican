// Astronomican - Painting Handle Fine Tip Test
//
// Test file for painting_handle_fine_tip module and its size functions.

include <../lib/painting_handle_fine_tip.scad>

$fn = 32;

// Magnet sizes by name
assert(painting_handle_fine_tip_magnet("2x1") == [2, 1]);
assert(painting_handle_fine_tip_magnet("3x1") == [3, 1]);
assert(painting_handle_fine_tip_magnet("3x2") == [3, 2]);

// Neck: pocket with 0.2mm clearance plus three 0.4mm lines of rim
assert(approx(painting_handle_fine_tip_radius(3), 2.8));
assert(approx(painting_handle_fine_tip_radius(2), 2.3));

// Pocket: half the magnet height, rounded up to whole layers
assert(approx(painting_handle_fine_tip_pocket_depth(2), 1));
assert(approx(painting_handle_fine_tip_pocket_depth(1), 0.6));

// Height: 45° tip taper, neck, the 2mm magnet's 45° cone up to the arm's corners, and the socket; the same for every listed magnet
for (entry = KL_PAINTING_HANDLE_FINE_TIP_MAGNETS, neck = [0, 8, 20])
  assert(approx(painting_handle_fine_tip_height(entry[1][0], neck), 0.8 + neck + KL_PAINTING_HANDLE_TOP_SOCKET_CORNER_RADIUS - painting_handle_fine_tip_radius(2) + BASE_UNIT));
assert(approx(painting_handle_fine_tip_height(3), 34.39, eps = 0.01));
// A magnet smaller than every listed one keeps its own 45° cone
assert(approx(painting_handle_fine_tip_cone_height(1), KL_PAINTING_HANDLE_TOP_SOCKET_CORNER_RADIUS - painting_handle_fine_tip_radius(1)));

// Corner ledges reach past a support's rounded, chamfered corner onto its flat end
let(
  _flat_corner = norm([BASE_UNIT / 2 - BASE_STRENGTH, BASE_UNIT / 2 - BASE_STRENGTH]) + BASE_STRENGTH - KL_BASE_CHAMFER,
  _ledge_edge = (arm_side_length_inner / 2) * sqrt(2) - KL_PAINTING_HANDLE_FINE_TIP_LEDGE_LEG / sqrt(2)
)
  assert(_flat_corner - _ledge_edge >= 1 && _flat_corner - _ledge_edge <= 2, str("Ledges overlap a support's flat end by ", _flat_corner - _ledge_edge, "mm"));

// Every magnet size renders without a neck, with the default neck, and with the longest; the 3x2 default with debug colors
for (i = idx(KL_PAINTING_HANDLE_FINE_TIP_MAGNETS), j = [0:2])
  let(_magnet = KL_PAINTING_HANDLE_FINE_TIP_MAGNETS[i][1])
    move([i * 30, j * 30]) painting_handle_fine_tip(magnet_diameter = _magnet[0], magnet_height = _magnet[1], neck_length = [0, 8, 20][j], debug_colors = i == 2 && j == 1);
// Unlisted magnets: a smaller one with its own 45° cone, a 6x3 with a steep cone
move([90, 0]) painting_handle_fine_tip(magnet_diameter = 1, magnet_height = 1);
move([90, 30]) painting_handle_fine_tip(magnet_diameter = 6, magnet_height = 3);
