// Astronomican - Painting Handle Stand Test
//
// Test file for painting_handle_stand module and its hole grid.

include <../lib/painting_handle_stand.scad>

$fn = 32;

// Holes give a support 0.3mm, sit 6mm apart, and neighbouring 19.2mm arms keep at least 2mm between them
assert(approx(KL_PAINTING_HANDLE_STAND_HOLE_SIZE, 15.3));
assert(approx(KL_PAINTING_HANDLE_STAND_PITCH - KL_PAINTING_HANDLE_STAND_HOLE_SIZE, 6));
assert(KL_PAINTING_HANDLE_STAND_PITCH - KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH >= 2);
assert(approx(KL_PAINTING_HANDLE_STAND_FLOOR_THICKNESS, 15.6));

// Hole counts per grid size, clear of the perimeter top magnets
assert(painting_handle_stand_holes(1, 1) == [0, 0]);
assert(painting_handle_stand_holes(2, 2) == [2, 2]);
assert(painting_handle_stand_holes(5, 5) == [8, 8]);
assert(painting_handle_stand_holes(2, 5) == [2, 8]);

// Smallest 2x2, the default 5x5 with debug colors, a 3x2 without chamfers
painting_handle_stand(2, 2);
right(160) painting_handle_stand(5, 5, debug_colors = true);
back(250) painting_handle_stand(3, 2, units_z = 7, disable_chamfer = true);
