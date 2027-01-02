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

// Does a base reach into another one? Bases that touch don't.
function reaches_into(group, place, other, other_place) =
  let(_axes = _army_tray_shape(other, other_place[2])[0] - [LAYOUT_TOLERANCE, LAYOUT_TOLERANCE])
  len([for (point = [place[1], each outline(group, place)]) let(_way = point - other_place[1]) if ((abs(_way.x) / _axes.x) ^ other.exponent + (abs(_way.y) / _axes.y) ^ other.exponent < 1) 1]) > 0;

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
      _needed = max(_group.clearance, _other.clearance);
      if (norm(_layout.placements[i][1] - _layout.placements[j][1]) < max(_group.semi_axes) + max(_other.semi_axes) + _needed + 1) {
        assert(gap(_outlines[i], _outlines[j]) >= _needed - LAYOUT_TOLERANCE, str(_name, " puts bases too close"));
        assert(!reaches_into(_group, _layout.placements[i], _other, _layout.placements[j]) && !reaches_into(_other, _layout.placements[j], _group, _layout.placements[i]), str(_name, " overlaps bases"));
      }
    }
  }
}

// The overlap check finds the same spot and a slight overlap, and lets bases touch
touching = 2 * rounds(25, 1).semi_axes.x;
for (distance = [0, touching - 0.5, touching])
  assert(reaches_into(rounds(25, 1), [0, [0, 0], false], rounds(25, 1), [0, [distance, 0], false]) == (distance < touching), str(distance, "mm apart"));

for (depth = [5, 7, 9]) {
  for (diameter = [25, 32, 60], count = [1, 2, 5, 9], clearance = [0, 1, 5, 12]) if (diameter < 60 || count < 9) check_layout([rounds(diameter, count, clearance)], depth);
  for (count = [1, 2, 4], clearance = [0, 1, 8]) check_layout([ovals(count, clearance)], depth);
  check_layout([rounds(25, 9), rounds(32, 0), ovals(1, 8)], depth);
  check_layout([rounds(25, 6), rounds(32, 2), rounds(60, 1), ovals(1)], depth);
  check_layout([rounds(60, 2), rounds(32, 1)], depth);
}

// Between two neighbours the larger clearance counts
for (clearances = [[0, 0], [2, 2], [1, 8], [8, 1]]) let(_a = rounds(25, 1, clearances[0]), _b = rounds(32, 1, clearances[1]))
  assert(approx(last(_army_tray_contact(_army_tray_shape(_a, false), _army_tray_shape(_b, false))).x, _a.semi_axes.x + _b.semi_axes.x + max(clearances)));

// Base sizes side by side in a single row keep their clearance
for (clearance = [0, 1, 8], count = [1, 2, 4, 6]) if (clearance < 8 || count < 4) check_layout([ovals(count, clearance), rounds(25, 1, min(clearance, 1))], 3);
check_layout([ovals(6, 1), rounds(25, 1, 1)], 2);
check_layout([ovals(4, 0), rounds(25, 1, 0)], 2);

// The unit this tray was made for
unit = [rounds(25, 9, KL_ARMY_TRAY_CLEARANCE), ovals(1, KL_ARMY_TRAY_CLEARANCE)];
assert(army_tray_layout(unit, 7).units == [1, 7]);
assert(army_tray_layout(unit, 5).units == [2, 4]);
assert(army_tray_layout([rounds(25, 9, 1), ovals(1, 8)], 5).units == [2, 4]);
assert(army_tray_height(50) == 14);
assert(army_tray_layout([rounds(25, 8, 1)], 5).units == [1, 5]);
assert(army_tray_layout([rounds(60, 4, 1)], 7).units == [2, 7]);
assert(army_tray_layout([rounds(25, 0)], 5) == object(units = [1, 5], placements = []));
assert(army_tray_layout([rounds(32, 1, 4.5)], 5).units == [1, 2]);

// The tallest single model, on the largest measured oval
warlord = [army_tray_group(oval_base(105, 70), 1)];
for (depth = [3, 5, 7]) check_layout(warlord, depth);
check_layout([army_tray_group(oval_base(105, 70), 2), rounds(25, 3)], 7);
assert(army_tray_layout(warlord, 5) == object(units = [2, 3], placements = [[0, [0, 0], false]]));
assert(len(army_tray_magnet_positions(oval_base(105, 70))) == 4);

// Weapons off a model: arms on tips and back weapons on pedestals, next to the robots they belong to
arms = function (count) army_tray_tip_group(14, count);
guns = function (count) army_tray_pedestal_group(weapon = [17.3, 40], flat = [7, 12], count = count, weapon_offset = [2.7, 5.7], flat_offset = 2.8, weapon_magnet = 2, height = 4, magnet = [4, 2]);
robots = [rounds(60, 2, 1), rounds(32, 1, 8), arms(8), guns(4)];
robots_wide = [rounds(60, 2, 1), rounds(32, 1, 14), arms(8), guns(4)];
robots_alone = [rounds(60, 2, 1), arms(8), guns(4)];
for (depth = [5, 7]) {
  check_layout(robots, depth);
  check_layout(robots_wide, depth);
  check_layout(robots_alone, depth);
  check_layout([arms(24)], depth);
  check_layout([guns(5), arms(3)], depth);
}
assert(army_tray_layout(robots, 5).units == [3, 4]);
assert(army_tray_layout(robots_wide, 5).units == [3, 5]);
assert(army_tray_layout(robots_alone, 5).units == [2, 5]);
assert(army_tray_height(70) == 17);

// Weapons keep their clearance corner to corner, to bases and to each other
cannons = function (count) army_tray_pedestal_group([20, 20], [9.2, 9.2], count);

function corner_gap(group, place, other, other_place) =
  let(
    _half = function (group, place) is_undef(group.mount) || group.mount == "tip" ? [0, 0] : _army_tray_shape(group, place[2])[0],
    _radius = function (group) is_undef(group.mount) || group.mount == "tip" ? group.semi_axes.x : 0,
    _halves = _half(group, place) + _half(other, other_place),
    _way = place[1] - other_place[1]
  )
  norm([for (axis = [0, 1]) max(0, abs(_way[axis]) - _halves[axis])]) - _radius(group) - _radius(other);

for (groups = [robots, [cannons(3)], [cannons(8)], [rounds(60, 1, 2), guns(3)], [rounds(25, 5, 2), cannons(4)]], depth = [5, 7]) {
  _places = army_tray_layout(groups, depth).placements;
  for (i = idx(_places), j = idx(_places)) if (i < j) let(_group = groups[_places[i][0]], _other = groups[_places[j][0]], _gap = corner_gap(_group, _places[i], _other, _places[j]))
    assert(_gap >= max(_group.clearance, _other.clearance) - LAYOUT_TOLERANCE, str(_group, _other, _gap));
}

// The weapon's outline surrounds its pedestal, distances count from the magnet's rim
assert(approx(guns(1).semi_axes, [17.3, 40] / 2));
assert(approx(guns(1).magnet_position, [-17.3 / 2 + 2.7 + 1, -20 + 5.7 + 1]));
assert(approx(guns(1).pedestal_position - guns(1).magnet_position, [0, 6 - 2.8 - 1]));
assert(approx(guns(1).pedestal_size, [6.8, 11.8]));
// The far side on the left mirrors the weapon
mirrored = army_tray_pedestal_group(weapon = [17.3, 40], flat = [7, 12], weapon_offset = [17.3 - 2.7 - 2, 5.7], flat_offset = 2.8, weapon_magnet = 2, magnet = [4, 2]);
assert(approx(mirrored.magnet_position, [-guns(1).magnet_position.x, guns(1).magnet_position.y]) && approx(mirrored.semi_axes, guns(1).semi_axes));
// Without distances the magnet sits in the middle, a pedestal larger than the weapon widens the outline
centered = army_tray_pedestal_group(weapon = [20, 30], flat = [10, 10]);
assert(approx(centered.magnet_position, [0, 0]) && approx(centered.pedestal_position, [0, 0]) && centered.magnet == [6, 2]);
assert(approx(army_tray_pedestal_group(weapon = [5, 30], flat = [10, 10]).semi_axes, [4.9, 15]));
for (weapon = [[8, 8], [17.3, 40], [60, 20]], flat = [[4, 4], [7, 12], [10, 10], [20, 9]], offset = [[0, 0], [1, 1], [2.7, 5.7], [60, 100]], flat_offset = [0, 0.1, 2.8, 50]) {
  _group = army_tray_pedestal_group(weapon = weapon, flat = flat, count = 0, weapon_offset = offset, flat_offset = flat_offset);
  assert(_group.magnet[0] >= 1, str(weapon, flat, offset, flat_offset));
  for (axis = [0, 1]) assert(abs(_group.pedestal_position[axis]) + _group.pedestal_size[axis] / 2 <= _group.semi_axes[axis] + KL_EPSILON, str(weapon, flat, offset, flat_offset));
  // the magnet keeps its walls on every side
  for (axis = [0, 1]) assert(abs(_group.magnet_position[axis] - _group.pedestal_position[axis]) + (_group.magnet[0] + KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE) / 2 + KL_ARMY_TRAY_PEDESTAL_WALL <= _group.pedestal_size[axis] / 2 + KL_EPSILON, str(weapon, flat, offset, flat_offset, _group));
}
// A pedestal too small for the magnet takes the largest one that fits
assert(army_tray_pedestal_group(weapon = [17.3, 40], flat = [7, 12], magnet = [6, 2]).magnet == [4, 2]);

// A pedestal without height is a flush pocket, a 3mm magnet needs at least 1mm of it
flush = function (magnet_height) army_tray_pedestal_group(weapon = [20, 20], flat = [10, 10], height = 0, magnet = [6, magnet_height]);
assert(approx(flush(2).pedestal_height, 0) && approx(flush(3).pedestal_height, 1));

// Tips hold the magnets of the painting handle's fine tips
assert(approx(army_tray_tip_height(8), 10.8));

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
for (x = [1:KL_ARMY_TRAY_UNITS_X_MAX], model = [20, 35, 50, 100, 250], clearance = [0, 20, 30, 60]) {
  _height = army_tray_wall_height(army_tray_height(model, clearance));
  _side = _army_tray_wall_side(x, _height, model);
  _slope = _side[4] - _side[3];
  _name = str(x, " units, model ", model, ", clearance ", clearance);
  assert(approx(_slope.y, -_slope.x) && _slope.y > 0, _name);
  assert(_side[3].y >= KL_ARMY_TRAY_MAGNET_DEPTH + model && _side[3].y - _side[2].y >= KL_ARMY_TRAY_SIDE_MIN - KL_EPSILON, _name);
  assert(_side[4].x >= KL_ARMY_TRAY_SOCKET_SIZE / 2 - KL_EPSILON, _name);
}

// The height mark fits on the front of the socket and the table stays clear of it
for (units_z = [5, 14, 17, 99]) assert(textmetrics(_army_tray_height_mark(units_z), size = KL_ARMY_TRAY_MARK_SIZE, font = KL_ARMY_TRAY_FONT).size.x <= KL_ARMY_TRAY_SOCKET_SIZE - 2 * KL_BASE_CHAMFER, units_z);
for (x = [1:KL_ARMY_TRAY_UNITS_X_MAX], model = [20:5:100], clearance = [0, 20, 60]) {
  _height = army_tray_wall_height(army_tray_height(model, clearance));
  assert(_army_tray_wall_side(x, _height, model)[3].y < _height - KL_ARMY_TRAY_MARK_Z - KL_ARMY_TRAY_MARK_SIZE / 2 - 1, str(x, " units, model ", model, ", clearance ", clearance));
}

// OpenSCAD replaces a missing font without a warning
assert(fontmetrics(font = KL_FONT_HEADING).font.family == "Orbitron" && fontmetrics(font = KL_FONT_BODY).font.family == "Source Code Pro", "Run scadm install for the label's fonts");

// Labels stay between the sockets, shrink before they lose letters and never lose more than needed
for (y = [2:9], font = [KL_FONT_HEADING, KL_FONT_BODY], size = [5, 8, 9.5], text = ["I", "Infantry", "Martian Infantry", "Martian Infantry with a far too long name for any tray"]) {
  _max = army_tray_label_units_max(y);
  _fit = army_tray_label_fit(text, _max, size, font);
  _name = str(text, " at ", size, " on ", y, " units: ", _fit);
  _end = abs(_army_tray_label_y(y, _fit.units)) + _army_tray_label_length(_fit.units) / 2;
  _width = function (letters, size) textmetrics(letters, size = size, font = font).size.x + 2 * KL_ARMY_TRAY_LABEL_MARGIN;
  assert(_fit.units <= _max && _end <= army_tray_size([1, y]).y / 2 - KL_ARMY_TRAY_SOCKET_DEPTH, _name);
  assert(_width(_fit.text, _fit.size) <= _army_tray_label_length(_fit.units) + KL_EPSILON, _name);
  // as many free holes before the label as after it, and no longer than that takes
  _free = function (side) len([for (slot = _army_tray_label_slots(y)) if (side * (slot - _army_tray_label_y(y, _fit.units)) > _fit.units * BASE_UNIT / 2) slot]);
  assert(_free(-1) == _free(1), _name);
  assert(_fit.units <= 2 || _width(_fit.text, _fit.size) > _army_tray_label_length(_fit.units - 2), _name);
  assert(_fit.size >= KL_ARMY_TRAY_LABEL_TEXT_SIZE_MIN && _fit.size <= size, _name);
  assert(_fit.size == size || _width(text, _fit.size + 0.5) > _army_tray_label_length(_max), _name);
  assert(_fit.text == text || (_fit.size == KL_ARMY_TRAY_LABEL_TEXT_SIZE_MIN && _width(substr(text, 0, len(_fit.text) + 2), _fit.size) > _army_tray_label_length(_max)), _name);
}
// The tallest and the deepest letters stay on the flat part of the sleeve
for (font = [KL_FONT_HEADING, KL_FONT_BODY]) {
  _letters = textmetrics("ÄÖÜÉgjpqy(),Q", size = KL_ARMY_TRAY_LABEL_TEXT_SIZE_MAX, font = font);
  _middle = _army_tray_label_cap_height(KL_ARMY_TRAY_LABEL_TEXT_SIZE_MAX, font) / 2;
  assert(max(_letters.ascent - _middle, _middle - _letters.descent) <= HR_SLEEVE_WIDTH / 2 - KL_BASE_CHAMFER, font);
}
assert([for (y = [2:9]) army_tray_label_units_max(y)] == [2, 4, 7, 11, 13, 16, 18, 21]);
assert(army_tray_label_fit("Martian Infantry", 16) == object(text = "Martian Infantry", size = 8, units = 8));
assert(army_tray_label_fit("Martian Infantry", 11).units == 7);

// The print layout holds as many lock pins as the assembly needs
assert(army_tray_pin_types([1, 7]) == [0, 0, 0, 0]);
assert(army_tray_pin_types([2, 4], army_tray_label_fit("Infantry", 7)) == [0, 0, 0, 0, 0, 0, 2, 2]);
left(120) army_tray_print_pins([2, 4], army_tray_label_fit("Infantry", 7), anchor = BOTTOM);
left(160) army_tray_support(7, anchor = BOTTOM);
left(180) army_tray_support(6, anchor = BOTTOM);

// The attachable reaches up to the tallest holder, or to the walls' anchors when they are higher
_floor_top = BB_HEIGHT + KL_ARMY_TRAY_DECK + KL_ARMY_TRAY_MAGNET_DEPTH;

module check_height(height) {
  assert(approx($parent_size.z, height), str($parent_size.z, " instead of ", height));
}

army_tray(robots, army_tray_layout(robots, 5), anchor = BOTTOM) check_height(_floor_top + KL_ARMY_TRAY_RECESS_DEPTH + army_tray_tip_height(8));
army_tray([rounds(25, 9)], army_tray_layout([rounds(25, 9)], 5)) check_height(BB_HEIGHT + KL_ARMY_TRAY_DECK + KL_ARMY_TRAY_ANCHOR_HEIGHT);

army_tray_assembly(unit, army_tray_layout(unit, 7), 14, 50, label = army_tray_label_fit("Martian Infantry", army_tray_label_units_max(7)));
left(60) army_tray_label(army_tray_label_fit("I", 2, font = KL_FONT_BODY), KL_FONT_BODY, debug_colors = true, disable_chamfer = true);
right(120) army_tray_assembly([rounds(25, 11)], army_tray_layout([rounds(25, 11)], 5), 14, 50, debug_colors = true);
right(220) army_tray([rounds(25, 0)], army_tray_layout([rounds(25, 0)], 5), grid_magnets = "none");
right(300) army_tray([rounds(60, 2), rounds(32, 1)], army_tray_layout([rounds(60, 2), rounds(32, 1)], 5), grid_magnets = "all", disable_chamfer = true);
right(400) army_tray_wall(2, 20, 80, disable_chamfer = true);
right(500) army_tray_assembly(warlord, army_tray_layout(warlord, 5), army_tray_height(96), 96);
right(700) army_tray_wall(KL_ARMY_TRAY_UNITS_X_MAX, 16, 50);
right(900) army_tray_assembly(robots, army_tray_layout(robots, 5), army_tray_height(70), 70);
right(1100) army_tray(robots_alone, army_tray_layout(robots_alone, 5), debug_colors = true);
right(1300) army_tray([arms(5), army_tray_tip_group(14, 5, magnet = "2x1", neck_length = 0), guns(3)], army_tray_layout([arms(5), army_tray_tip_group(14, 5), guns(3)], 5), disable_chamfer = true);
right(1400) army_tray_weapon_test(arms(1), anchor = BOTTOM);
right(1450) army_tray_weapon_test(guns(1), debug_colors = true, disable_chamfer = true, anchor = BOTTOM);
army_tray_ghosts(robots, army_tray_layout(robots, 5));
right(1500) for (i = [0, 1]) right(30 * i) army_tray_weapon_test(flush(2 + i), anchor = BOTTOM);
