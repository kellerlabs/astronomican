// Astronomican - Painting Handle Stand Test
//
// Test file for painting_handle_stand module and its hole grid.

include <../lib/painting_handle_stand.scad>

$fn = 32;

// Holes give a support 0.3mm; funnels at least 0.8mm apart keep neighbouring 19.2mm arms apart
assert(approx(KL_PAINTING_HANDLE_STAND_HOLE_SIZE, 15.3));
assert(KL_PAINTING_HANDLE_STAND_FUNNEL_SIZE + KL_PAINTING_HANDLE_STAND_FUNNEL_GAP_MIN > KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH);
assert(approx(KL_PAINTING_HANDLE_STAND_FLOOR_THICKNESS, 15.6));

// Hole counts and pitches per grid size, clear of the perimeter top magnets
assert(painting_handle_stand_layout(1, 1)[0] == [0, 0]);
assert(painting_handle_stand_layout(2, 2)[0] == [2, 2]);
assert(painting_handle_stand_layout(3, 3)[0] == [5, 5]);
assert(painting_handle_stand_layout(5, 5)[0] == [9, 9]);
assert(painting_handle_stand_layout(2, 5)[0] == [2, 9]);
assert(approx(painting_handle_stand_layout(2, 2)[1], [21.3, 21.3]));
assert(approx(painting_handle_stand_layout(3, 3)[1], [20.5, 20.5]));

// Across the Customizer range: gaps within 0.8 to 2mm, the most holes that fit, spread to fill the room between the top magnets
for (units = [2:9]) {
  _layout = painting_handle_stand_layout(units, units);
  _gap = _layout[1].x - KL_PAINTING_HANDLE_STAND_FUNNEL_SIZE;
  _span = (_layout[0].x - 1) * _layout[1].x + KL_PAINTING_HANDLE_STAND_FUNNEL_SIZE;
  _room = bin_outline(units, units).x - 2 * (KL_GRIDFINITY_BIN_WALL_THICKNESS + KL_PAINTING_HANDLE_STAND_ISLAND_RESERVE);
  assert(_gap >= KL_PAINTING_HANDLE_STAND_FUNNEL_GAP_MIN - KL_EPSILON && _gap <= KL_PAINTING_HANDLE_STAND_FUNNEL_GAP_MAX + KL_EPSILON, str(units, "x", units, " gap ", _gap));
  assert(_span <= _room + KL_EPSILON, str(units, "x", units, " funnels span ", _span, " in ", _room));
  assert((_layout[0].x + 1) * KL_PAINTING_HANDLE_STAND_FUNNEL_SIZE + _layout[0].x * KL_PAINTING_HANDLE_STAND_FUNNEL_GAP_MIN > _room, str(units, "x", units, " leaves room for another hole"));
  assert(approx(_span, _room) || _gap >= KL_PAINTING_HANDLE_STAND_FUNNEL_GAP_MAX - KL_EPSILON, str(units, "x", units, " leaves its gaps short of the room"));
}

// A support lying flat needs 6 height units
assert(painting_handle_stand_height() == 6);

// Smallest 2x2, the default 5x5 with debug colors, a 3x2 without chamfers or magnets
painting_handle_stand(2, 2);
right(160) painting_handle_stand(5, 5, debug_colors = true);
back(250) painting_handle_stand(3, 2, units_z = 7, magnet_holes = false, disable_chamfer = true);
// 1 unit rises to 3, the lowest stand that holds its floor, with a warning
back(250) right(160) painting_handle_stand(2, 2, units_z = 1);
