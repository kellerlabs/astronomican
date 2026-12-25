// Astronomican - Hull Painting Handle Top Bin Test
//
// Test file for the hull handle top bin, its pocket outline and sizes; the layout rules are swept in painting_handle_top_bin.scad.

include <../lib/hull_painting_handle_top_bin.scad>

$fn = 32;

_hull = hull_by_name("Martian hover tank 65x54");
_disc = hull_painting_handle_top_disc(_hull.inner_length, _hull.inner_width);
assert(_disc == [[32.2, 26.7], INF]);

// The pocket is a rectangle 0.2mm larger than the disc on every side, with faces outward both ways round
_clearance = [KL_PAINTING_HANDLE_TOP_BIN_POCKET_CLEARANCE, KL_PAINTING_HANDLE_TOP_BIN_POCKET_CLEARANCE];
for (_axes = [_disc[0], [_disc[0].y, _disc[0].x]]) let(
  _vnf = _painting_handle_top_bin_pocket_vnf(_axes + _clearance, INF, KL_HULL_INSERT_ROUNDING),
  _bottom = min([for (point = _vnf[0]) point.z]),
  _floor = [for (point = _vnf[0]) if (approx(point.z, _bottom))[point.x, point.y]],
  _bounds = pointlist_bounds(_floor)
) {
  assert(vnf_volume(_vnf) > 0, "pocket faces inward");
  assert(approx(_bounds[1] - _bounds[0], 2 * _axes + [0.4, 0.4]));
  // Every corner of the disc, rounded like the hull insert, keeps the full clearance
  assert(min([for (point = rect(2 * _axes, rounding = KL_HULL_INSERT_ROUNDING, $fn = 64)) let(_nearest = path_closest_point(_floor, point, closed = true)) norm(point - _nearest[1])]) > 0.18);
}

// Five deep, turned tops leave room for magnets along every wall; a second column makes the bin three wide
assert(painting_handle_top_bin_layout(_disc[0], 2, 5, _disc[1]) == [1, 3, true, "perimeter"]);
assert(painting_handle_top_bin_layout(_disc[0], 3, 5, _disc[1]) == [2, 3, true, "perimeter"]);
assert(painting_handle_top_bin_width(_disc[0], 5, _disc[1]) == 3);
assert(painting_handle_top_bin_min_size(_disc[0], 1, 1, _disc[1]) == [2, 2]);

// A rectangular disc reaches under corner magnets that an ellipse of its size clears
_corner = [KL_GRIDFINITY_ISLAND_SIZE / 2 + 0.8 * _disc[0].x, KL_GRIDFINITY_ISLAND_SIZE / 2 + 0.8 * _disc[0].y];
_island = [[0, 0], [true, false, false, true], [0, 0], true];
assert(_painting_handle_top_bin_disc_hits(_island, _corner, _disc[0], INF));
assert(!_painting_handle_top_bin_disc_hits(_island, _corner, _disc[0], 2));

// A handle top seated in the middle pocket, flush with the floor, then the auto width
left(120) hull_painting_handle_top_bin(_hull.inner_length, _hull.inner_width, units_x = 2, debug_colors = true)
  position("inside_bottom") down(KL_PAINTING_HANDLE_TOP_BIN_POCKET_DEPTH) hull_painting_handle_top(_hull.inner_length, _hull.inner_width, spin = 90);
hull_painting_handle_top_bin(_hull.inner_length, _hull.inner_width);
// A bin set to 1x1 grows to 2x2 with warnings; the smallest hull and a 100x40 one
right(120) hull_painting_handle_top_bin(_hull.inner_length, _hull.inner_width, units_x = 1, units_y = 1);
right(240) hull_painting_handle_top_bin(19.3, 19.3, units_y = 2, wall_label = false);
right(330) hull_painting_handle_top_bin(100, 40, units_y = 3);
