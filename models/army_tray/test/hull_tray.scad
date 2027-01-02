// Astronomican - Hull Tray Test
//
// Checks sizes and positions for every hull, for hulls of other proportions and for different weapons, then renders variants.

include <../lib/army_tray_parts.scad>
include <../lib/hull_tray.scad>

$fn = 32;

function hull_of(width, length, overhang) = object(inner_length = 65, inner_width = 54, outer_width = width, outer_length = length, outer_height = 72, deep_end_overhang = overhang);

cannons = function (count) army_tray_pedestal_group([20, 20], [9.2, 9.2], count);
arms = function (count) army_tray_tip_group(14, count);
guns = function (count) army_tray_pedestal_group([17.3, 40], [7, 12], count, weapon_offset = [2.7, 5.7], flat_offset = 2.8, weapon_magnet = 2, magnet = [4, 2]);

// Hull, plate and weapons stay on the floor and apart from each other
module check_hull(hull, weapons = []) {
  _layout = hull_tray_layout(hull, weapons);
  _size = army_tray_size(_layout.units);
  _name = str(hull.outer_width, "x", hull.outer_length, " hull with ", [for (group = weapons)[group.count, group.semi_axes]], " on ", _layout);
  _front = _layout.plate_y - hull.inner_length / 2 - hull.deep_end_overhang;
  _floor_end = _size.y / 2 - KL_ARMY_TRAY_ANCHOR_DEPTH;
  assert(hull.outer_width + 2 * KL_HULL_TRAY_SIDE_CLEARANCE <= _size.x, _name);
  assert(approx(_front + hull.outer_length + KL_HULL_TRAY_END_CLEARANCE, _floor_end), _name);
  assert(_front + _floor_end >= KL_HULL_TRAY_WEAPON_STRIP - KL_EPSILON, _name);
  for (i = idx(weapons)) assert(len([for (place = _layout.placements) if (place[0] == i) 1]) == weapons[i].count, _name);
  // half the size of each weapon
  _halves = [for (place = _layout.placements) let(_group = weapons[place[0]], _half = _group.semi_axes) place[2] ? [_half.y, _half.x] : _half];
  for (i = idx(_halves)) {
    _at = _layout.placements[i][1];
    _clearance = weapons[_layout.placements[i][0]].clearance;
    assert(abs(_at.x) + _halves[i].x + _clearance <= _size.x / 2 + KL_EPSILON, _name);
    assert(_at.y + _halves[i].y + _clearance <= _front + KL_EPSILON && _at.y - _halves[i].y - _clearance >= -_floor_end - KL_EPSILON, _name);
    if (i > 0) let(_before = _layout.placements[i - 1])
      assert(_at.x - _before[1].x >= _halves[i].x + _halves[i - 1].x + max(_clearance, weapons[_before[0]].clearance) - KL_EPSILON, _name);
  }
  // one unit less would not do
  if (len(_halves) == 0) {
    assert(hull.outer_width + 2 * KL_HULL_TRAY_SIDE_CLEARANCE > _size.x - GRIDFINITY_BASE_UNIT || _layout.units.x == 2, _name);
    assert(_front + _floor_end < KL_HULL_TRAY_WEAPON_STRIP + GRIDFINITY_BASE_UNIT || _layout.units.y == 2, _name);
  }
}

loads = [[], [cannons(0)], [cannons(1)], [cannons(2)], [cannons(8)], [arms(7)], [guns(2)], [guns(5)], [arms(3), guns(1)], [arms(4), cannons(2)], [army_tray_tip_group(14, 2, 8), cannons(1)]];
for (hull = KL_HULLS.hulls, weapons = loads) check_hull(hull, weapons);
for (width = [60, 81, 82, 115, 123.5, 123.6, 200], length = [100, 125, 126, 160, 167.9, 168, 250], overhang = [5, 24], weapons = loads) check_hull(hull_of(width, length, overhang), weapons);

tank = hull_by_name("Martian hover tank 65x54");
layout = hull_tray_layout(tank, [cannons(2)]);
assert(layout.units == [3, 5]);
assert(approx(layout.plate_y, -11.17, 0.01), str(layout));
assert(approx([for (place = layout.placements) place[1]], [[-30.875, -81.5], [30.875, -81.5]], 0.01), str(layout));
assert(army_tray_height(tank.outer_height) == 17);
// Long weapons lie across the tray
assert(hull_tray_layout(tank, [guns(2)]).units == [3, 5] && hull_tray_layout(tank, [guns(2)]).placements[0][2]);
assert(hull_tray_layout(tank) == object(units = [3, 5], plate_y = layout.plate_y, placements = []));

// The smaller of both trays has to fit the largest crate, a load too large either way still renders
bulky = function (weapon, count) hull_tray_layout(tank, [army_tray_pedestal_group(weapon, [9.2, 9.2], count)]).units;
assert(bulky([73, 65], 4) == [7, 7], bulky([73, 65], 4));
assert(bulky([20, 115], 2) == [6, 5], bulky([20, 115], 2));
assert(bulky([73, 65], 8).x > KL_ARMY_TRAY_UNITS_X_MAX);

// The printed insert sits 2.26mm above the rim, the plate still lifts the hull by more than a layer
assert(KL_HULL_TRAY_PLATE_HEIGHT - 2.26 > KL_PRINTING_LAYER_HEIGHT);

// The attachable reaches up to the tallest holder
hull_tray(tank, [arms(1)]) assert(approx($parent_size.z, BB_HEIGHT + KL_ARMY_TRAY_DECK + KL_ARMY_TRAY_MAGNET_DEPTH + army_tray_tip_height(8)));

army_tray_parts("assembly", layout.units, tank.outer_height, label_text = "Hover Tank") hull_tray(tank, [cannons(2)], anchor = BOTTOM);
right(400) army_tray_parts("print", layout.units, tank.outer_height, debug_colors = true) hull_tray(tank, [arms(7)], debug_colors = true, anchor = BOTTOM);
right(800) hull_tray(tank, grid_magnets = "none", disable_chamfer = true);
right(1000) hull_tray(hull_of(60, 100, 5), [arms(1), guns(1)], grid_magnets = "all");
hull_tray_ghosts(tank, [cannons(2)]);
