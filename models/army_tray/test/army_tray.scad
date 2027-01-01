// Astronomican - Army Tray Test
//
// Checks layouts over base sizes, counts, clearances and depths, then renders variants.

include <../lib/army_tray.scad>

$fn = 32;

LAYOUT_TOLERANCE = 0.05;  // allowed error of the contact tables in mm

function rounds(diameter, count, clearance = 5) = army_tray_group(round_base(diameter), count, clearance);

function ovals(count, clearance = 5) = army_tray_group(oval_base(60, 35.5), count, clearance);

function outline(group, place, extra = 0) = [for (point = _army_tray_base_path(group, place[2], extra)) point + place[1]];

function gap(points, other) = min([for (p = points, q = other) norm(p - q)]);

// Every model is there, keeps its clearance to the others and stays off sides, walls and pin anchors
module check_layout(groups, units_y_max) {
  _layout = army_tray_layout(groups, units_y_max);
  _size = army_tray_size(_layout.units);
  _name = str([for (group = groups)[group.semi_axes, group.count, group.clearance]], " up to ", units_y_max, " deep on ", _layout.units);
  _outlines = [for (place = _layout.placements) outline(groups[place[0]], place)];
  assert(_layout.units.y <= units_y_max, _name);
  for (i = [0:len(groups) - 1]) assert(len([for (place = _layout.placements) if (place[0] == i) 1]) == groups[i].count, str(_name, " misses models"));
  for (i = [0:1:len(_outlines) - 1]) {
    _group = groups[_layout.placements[i][0]];
    _box = pointlist_bounds(_outlines[i]);
    _side = max(_group.clearance, KL_ARMY_TRAY_RECESS_CLEARANCE + KL_ARMY_TRAY_RECESS_WALL);
    _end = max(_group.clearance + KL_ARMY_TRAY_WALL_STRENGTH, KL_ARMY_TRAY_END_MIN);
    assert(_box[1].x + _side <= _size.x / 2 + LAYOUT_TOLERANCE && _box[0].x - _side >= -_size.x / 2 - LAYOUT_TOLERANCE, str(_name, " reaches past a side"));
    assert(_box[1].y + _end <= _size.y / 2 + LAYOUT_TOLERANCE && _box[0].y - _end >= -_size.y / 2 - LAYOUT_TOLERANCE, str(_name, " reaches into a wall"));
    // the returns of the walls stay clear of the bases
    for (point = _outlines[i]) assert(abs(point.x) < _size.x / 2 - KL_ARMY_TRAY_WALL_STRENGTH || abs(point.y) < _size.y / 2 - KL_ARMY_TRAY_WALL_RETURN, str(_name, " hits a wall's return"));
    for (j = [i + 1:1:len(_outlines) - 1]) {
      _other = groups[_layout.placements[j][0]];
      _needed = _group.clearance + _other.clearance;
      if (norm(_layout.placements[i][1] - _layout.placements[j][1]) < max(_group.semi_axes) + max(_other.semi_axes) + _needed + 1)
        assert(gap(_outlines[i], _outlines[j]) >= _needed - LAYOUT_TOLERANCE, str(_name, " puts bases too close"));
    }
  }
}

for (depth = [5, 7, 9]) {
  for (diameter = [25, 32, 60], count = [1, 2, 5, 9], clearance = [0, 1, 5, 12]) if (diameter < 60 || count < 9) check_layout([rounds(diameter, count, clearance)], depth);
  for (count = [1, 2, 4], clearance = [0, 1, 8]) check_layout([ovals(count, clearance)], depth);
  check_layout([rounds(25, 9), rounds(32, 0), ovals(1, 8)], depth);
  check_layout([rounds(25, 6), rounds(32, 2), rounds(60, 1), ovals(1)], depth);
  check_layout([rounds(60, 2), rounds(32, 1)], depth);
}

// The unit this tray was made for
unit = [rounds(25, 9, 1), ovals(1, 1)];
assert(army_tray_layout(unit, 7).units == [1, 7]);
assert(army_tray_layout(unit, 5).units == [2, 4]);
assert(army_tray_height(50) == 16);
assert(army_tray_layout([rounds(25, 8, 1)], 5).units == [1, 5]);
assert(army_tray_layout([rounds(60, 4, 1)], 7).units == [2, 7]);
assert(army_tray_layout([rounds(25, 0)], 5) == object(units = [1, 5], placements = []));
assert(army_tray_layout([rounds(32, 1, 4.5)], 5).units == [1, 2]);

// Three magnets get six pockets, the insert's own positions among them
assert(len(army_tray_magnet_positions(round_base(60))) == 6);
assert(len(army_tray_magnet_positions(round_base(25))) == 1);
assert(len(army_tray_magnet_positions(oval_base(60, 35.5))) == 2);

assert(approx(KL_ARMY_TRAY_GRID_MAGNET_DEPTH, 2.4));

// One wall fits every depth: support, the two holes and the play add up to the space between the walls
for (y = [1:20]) {
  _holes = army_tray_handle_holes(y);
  _space = _army_tray_inside(y) - army_tray_support_units(y) * BASE_UNIT;
  assert(approx(_space, sum(_holes) * KL_ARMY_TRAY_HANDLE_STEP + 2 * KL_ARMY_TRAY_HANDLE_PLAY), str(y, " units deep"));
}
assert([for (y = [2:9]) army_tray_handle_holes(y)] == [[0, 2], [0, 1], [0, 0], [2, 2], [1, 2], [0, 2], [0, 1], [0, 0]]);
assert([for (y = [2:9]) army_tray_support_units(y)] == [5, 8, 11, 13, 16, 19, 22, 25]);
assert(KL_ARMY_TRAY_HANDLE_PLAY > 0 && KL_ARMY_TRAY_HANDLE_PLAY <= KL_TOLERANCE / 2);

// Every wall slopes at 45 degrees, starts above the models and ends at the handle's socket or in a flat top
for (x = [1:KL_ARMY_TRAY_UNITS_X_MAX], model = [20, 35, 50, 100, 250], clearance = [0, 30, 60]) {
  _height = army_tray_wall_height(army_tray_height(model, clearance));
  _side = _army_tray_wall_side(x, _height, model);
  _slope = _side[4] - _side[3];
  _name = str(x, " units, model ", model, ", clearance ", clearance);
  assert(approx(_slope.y, -_slope.x) && _slope.y > 0, _name);
  assert(_side[3].y >= KL_ARMY_TRAY_MAGNET_DEPTH + model && _side[3].y - _side[2].y >= KL_ARMY_TRAY_SIDE_MIN - KL_EPSILON, _name);
  assert(_side[4].x >= KL_ARMY_TRAY_SOCKET_SIZE / 2 - KL_EPSILON, _name);
}

army_tray_assembly(unit, army_tray_layout(unit, 7), 16, 50);
right(120) army_tray_assembly([rounds(25, 11)], army_tray_layout([rounds(25, 11)], 5), 16, 50, debug_colors = true);
right(220) army_tray([rounds(25, 0)], army_tray_layout([rounds(25, 0)], 5), grid_magnets = "none");
right(300) army_tray([rounds(60, 2), rounds(32, 1)], army_tray_layout([rounds(60, 2), rounds(32, 1)], 5), grid_magnets = "all", disable_chamfer = true);
right(400) army_tray_wall(2, 20, 80, disable_chamfer = true);
right(700) army_tray_wall(KL_ARMY_TRAY_UNITS_X_MAX, 16, 50);
