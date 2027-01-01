// Astronomican - Hull Tray Test
//
// Checks sizes and positions for every hull and for hulls of other proportions, then renders variants.

include <../lib/army_tray_parts.scad>
include <../lib/hull_tray.scad>

$fn = 32;

function hull_of(width, length, overhang) = object(inner_length = 65, inner_width = 54, outer_width = width, outer_length = length, outer_height = 72, deep_end_overhang = overhang);

// Hull, plate and weapons stay on the floor and apart from each other
module check_hull(hull) {
  _layout = hull_tray_layout(hull);
  _size = army_tray_size(_layout.units);
  _name = str(hull.outer_width, "x", hull.outer_length, " hull on ", _layout);
  _front = _layout.plate_y - hull.inner_length / 2 - hull.deep_end_overhang;
  _back = _front + hull.outer_length;
  _floor_end = _size.y / 2 - KL_ARMY_TRAY_ANCHOR_DEPTH;
  _pocket = (KL_BASE_INSERT_MAGNET_DIAMETER + KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE) / 2;
  assert(hull.outer_width + 2 * KL_HULL_TRAY_SIDE_CLEARANCE <= _size.x, _name);
  assert(approx(_back + KL_HULL_TRAY_END_CLEARANCE, _floor_end), _name);
  assert(_front + _floor_end >= KL_HULL_TRAY_WEAPON_STRIP - KL_EPSILON, _name);
  assert(approx(_layout.weapons_y + _floor_end, _front - _layout.weapons_y), _name);
  // one unit less would not do
  assert(hull.outer_width + 2 * KL_HULL_TRAY_SIDE_CLEARANCE > _size.x - GRIDFINITY_BASE_UNIT || _layout.units.x == 2, _name);
  assert(_front + _floor_end < KL_HULL_TRAY_WEAPON_STRIP + GRIDFINITY_BASE_UNIT || _layout.units.y == 2, _name);
  for (count = [0:floor(_size.x / KL_HULL_TRAY_WEAPON_SPACING)]) {
    _weapons = hull_tray_weapon_positions(_layout, count);
    assert(len(_weapons) == count, _name);
    for (weapon = _weapons) assert(abs(weapon.x) + _pocket + KL_ARMY_TRAY_RECESS_WALL <= _size.x / 2, _name);
  }
}

for (hull = KL_HULLS.hulls) check_hull(hull);
for (width = [60, 81, 82, 115, 123.5, 123.6, 200], length = [100, 125, 126, 160, 167.9, 168, 250], overhang = [5, 24]) check_hull(hull_of(width, length, overhang));

tank = hull_by_name("Martian hover tank 65x54");
layout = hull_tray_layout(tank);
assert(layout.units == [3, 5]);
assert(approx(layout.plate_y, -11.17, 0.01) && approx(layout.weapons_y, -81.5, 0.01), str(layout));
assert(army_tray_height(tank.outer_height) == 17);

// The printed insert sits 2.26mm above the rim, the plate still lifts the hull by more than a layer
assert(KL_HULL_TRAY_PLATE_HEIGHT - 2.26 > KL_PRINTING_LAYER_HEIGHT);

army_tray_parts("assembly", layout.units, tank.outer_height, label_text = "Hover Tank") hull_tray(tank, anchor = BOTTOM);
right(400) army_tray_parts("print", layout.units, tank.outer_height, debug_colors = true) hull_tray(tank, weapons = 8, debug_colors = true, anchor = BOTTOM);
right(800) hull_tray(tank, weapons = 0, grid_magnets = "none", disable_chamfer = true);
right(1000) hull_tray(hull_of(60, 100, 5), grid_magnets = "all");
