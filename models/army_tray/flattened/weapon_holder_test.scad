include <BOSL2/std.scad>

/* [General] */
// tip for a magnet inside a cuff, pedestal for a magnet on a flat spot. The parameters are the same as in army_tray.scad.
holder = "pedestal";  // [tip, pedestal]

/* [Tip] */
// Width of a weapon in mm. Turn parts that stick out further into a gap.
tip_weapon_width = 14;  // [5:0.5:60]
// Magnet on the tip, diameter x height in mm
tip_magnet = "3x2";  // [2x1, 3x1, 3x2]
// Straight neck below the tip in mm, reaches past armour around the weapon's magnet
tip_neck_length = 8;  // [0:0.5:20]

/* [Pedestal] */
// Whole weapon seen from above, width in mm
weapon_width = 20;  // [5:0.1:120]
// Whole weapon seen from above, length in mm
weapon_length = 40;  // [5:0.1:200]
// From the rim of the weapon's magnet to the left side of the weapon in mm, seen from above with the end nearest to the magnet towards you. 0 when the magnet is in the middle
weapon_to_side = 0;  // [0:0.1:60]
// From the rim of the weapon's magnet to the nearest end of the weapon in mm, 0 when the magnet is in the middle
weapon_to_end = 0;  // [0:0.1:100]
// Diameter of the weapon's own magnet in mm
weapon_magnet_diameter = 6;  // [1:0.5:10]
// Flat spot around the magnet, width in mm. The magnet sits in the middle of it.
flat_width = 10;  // [4:0.1:60]
// Flat spot around the magnet, length in mm
flat_length = 12;  // [4:0.1:100]
// From the rim of the weapon's magnet to the flat spot's edge towards the same end in mm, 0 when the magnet is in the middle
flat_to_end = 0;  // [0:0.1:50]
// Height of the pedestal in mm, more than what hangs below the flat spot. 0 leaves a flush magnet pocket in the floor.
pedestal_height = 4;  // [0:0.2:20]
// Magnet in the pedestal, diameter in mm. Shrinks when the pedestal is too small for it, see the console.
pedestal_magnet_diameter = 6;  // [1:1:10]
// Magnet in the pedestal, height in mm
pedestal_magnet_height = 2;  // [1:0.5:3]

/* [Debug Parameters] */
// Color the parts
debug_colors = false;  // [false,true]
// Show the BOSL2 anchors
debug_anchors = false;  // [false,true]
// Drop the chamfers
disable_chamfer = false;  // [false,true]

/* [Hidden] */
// --- from constants.scad ---
KL_TOLERANCE = 0.2;
HR_BLUE = "#0056b3";
// --- from kl_cuboid.scad ---
KL_CUBOID_SIDES = [FRONT, RIGHT, BACK, LEFT];
KL_CUBOID_VERTICAL_EDGES = [FRONT + RIGHT, RIGHT + BACK, BACK + LEFT, LEFT + FRONT];
KL_CUBOID_CHAMFER_EDGES = [for (face = [TOP, BOTTOM]) each concat([face], [for (side = KL_CUBOID_SIDES) face + side])];
// --- from constants.scad ---
KL_EPSILON = 0.01;
KL_PRINTING_LAYER_HEIGHT = 0.2;
KL_PRINTING_LAYER_WIDTH = 0.4;
KL_MARTIAN_RED = "#DE4343";
KL_SCORCHED_EARTH = "#333333";
KL_PRAETORIAN_GOLD = "#CEA629";
KL_IVORY_WHITE = "#FFFFFF";
// --- from base_insert.scad ---
KL_BASE_INSERT_MAGNET_DIAMETER = 6;
KL_BASE_INSERT_MAGNET_HEIGHT = 2;
KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE = 0.5;
KL_BASE_INSERT_OVAL_SHAPE_EXPONENT = 2;
// --- from painting_handle_fine_tip.scad ---
KL_PAINTING_HANDLE_FINE_TIP_NECK_RIM = KL_PRINTING_LAYER_WIDTH * 3;
KL_PAINTING_HANDLE_FINE_TIP_TIP_RIM = KL_PRINTING_LAYER_WIDTH;
KL_PAINTING_HANDLE_FINE_TIP_NECK_LENGTH = 8;
KL_PAINTING_HANDLE_FINE_TIP_MAGNETS = [["2x1", [2, 1]], ["3x1", [3, 1]], ["3x2", [3, 2]]];
// --- from army_tray.scad ---
KL_ARMY_TRAY_PRIMARY_COLOR = KL_SCORCHED_EARTH;
KL_ARMY_TRAY_CLEARANCE = 2;
KL_ARMY_TRAY_MAGNET_DEPTH = KL_BASE_INSERT_MAGNET_HEIGHT + KL_PRINTING_LAYER_HEIGHT;
KL_ARMY_TRAY_WEAPON_EXPONENT = 1000;
KL_ARMY_TRAY_TIP_FOOT = 2;
KL_ARMY_TRAY_PEDESTAL_CLEARANCE = 0.2;
KL_ARMY_TRAY_PEDESTAL_WALL = KL_PRINTING_LAYER_WIDTH * 2;
KL_ARMY_TRAY_PEDESTAL_HEIGHT = 4;
KL_ARMY_TRAY_GHOST_ALPHA = 0.45;
KL_ARMY_TRAY_GHOST_BASE_HEIGHT = 4;
KL_ARMY_TRAY_GHOST_WEAPON_HEIGHT = 10;
KL_ARMY_TRAY_GHOST_TIP_REACH = 0.8;
KL_ARMY_TRAY_GHOST_LIFT = 0.1;
KL_ARMY_TRAY_TEST_PLATE = 3;
KL_ARMY_TRAY_EDGE_ROUNDING = 1;
$fn = 100;

group = holder == "tip" ? army_tray_tip_group(tip_weapon_width, 1, magnet = tip_magnet, neck_length = tip_neck_length)
  : army_tray_pedestal_group([weapon_width, weapon_length], [flat_width, flat_length], weapon_offset = [weapon_to_side, weapon_to_end], flat_offset = flat_to_end, weapon_magnet = weapon_magnet_diameter,
    height = pedestal_height, magnet = [pedestal_magnet_diameter, pedestal_magnet_height]);
function kl_rounded_level(p1, p2, z, rounding = 0) = [[abs(p2.x - p1.x), abs(p2.y - p1.y)], rounding, z, (p1 + p2) / 2];
module kl_rounded_stack(levels) {
  assert(len(levels) >= 2, "kl_rounded_stack: needs at least two levels");
  _rings = [for (level = levels) path3d(move(default(level[3], [0, 0]), rect(level[0], rounding = level[1])), level[2])];
  render() for (i = [0:len(_rings) - 2])
    hull() polyhedron(points = concat(_rings[i], _rings[i + 1]), faces = [count(len(_rings[i])), count(len(_rings[i + 1]), len(_rings[i]))]);
}
function kl_cuboid_chamfered_sides(face, rounding_edges, chamfer_edges) =
  let(
    _requested = [for (side = KL_CUBOID_SIDES) in_list(face, chamfer_edges) || in_list(face + side, chamfer_edges)],
    _rounded = [for (edge = KL_CUBOID_VERTICAL_EDGES) in_list(edge, rounding_edges)]
  )
  _kl_cuboid_chain(_requested, _rounded, 3);
function _kl_cuboid_chain(chamfered, rounded, passes) =
  passes == 0 ? chamfered
  : _kl_cuboid_chain(
    [for (i = [0:3]) chamfered[i] || (rounded[i] && chamfered[(i + 1) % 4]) || (rounded[(i + 3) % 4] && chamfered[(i + 3) % 4])],
    rounded, passes - 1
  );
function _kl_cuboid_level(size, rounding, rounded, insets, z) =
  let(
    _width = size.x - insets[1] - insets[3],
    _depth = size.y - insets[0] - insets[2],

    _radii = [for (i = [1, 2, 3, 0]) rounded[i] ? max(rounding - max(insets[i], insets[(i + 1) % 4]), 0) : 0]
  )
  kl_rounded_level([-size.x / 2 + insets[3], -size.y / 2 + insets[0]], [size.x / 2 - insets[1], size.y / 2 - insets[2]], z, _radii);
function _kl_cuboid_level_fits(level) =
  let(_size = level[0], _radii = level[1])
  _radii[0] + _radii[1] <= _size.x && _radii[2] + _radii[3] <= _size.x && _radii[1] + _radii[2] <= _size.y && _radii[3] + _radii[0] <= _size.y;
function _kl_cuboid_level_shrunk(level) =
  let(_size = level[0], _radii = level[1])

  [_size, [for (k = [0:3]) min(_radii[k], _radii[[1, 0, 3, 2][k]] > 0 ? _size.x / 2 : _size.x, _radii[3 - k] > 0 ? _size.y / 2 : _size.y)], level[2], level[3]];
function kl_cuboid_axis(rounding_edges, chamfer_edges) =
  let(
    _rounding_axes = [for (edge = default(rounding_edges, []))[for (c = edge) c == 0 ? 1 : 0]],
    _face_axes = [for (edge = default(chamfer_edges, [])) if (len([for (c = edge) if (c != 0) c]) == 1)[for (c = edge) abs(c)]]
  )
  len(_rounding_axes) > 0 ? _rounding_axes[0]
  : len(_face_axes) > 0 ? _face_axes[0]
  : UP;
function _kl_cuboid_to_axis_frame(direction, axis) = [for (c = rot(from = axis, to = UP, p = direction)) round(c * 1e6) / 1e6];
module kl_cuboid(size, rounding = 0, rounding_edges, chamfer = 0, chamfer_edges,
  anchor = CENTER, spin = 0, orient = UP) {
  _size = scalar_vec3(size);
  _axis = kl_cuboid_axis(rounding_edges, chamfer_edges);
  for (edge = default(rounding_edges, []))
    assert(
      len([for (c = edge) if (abs(c) == 1) c]) == 2 && [for (c = edge) c == 0 ? 1 : 0] == _axis,
      str("kl_cuboid: rounding_edges must all run along one axis, got ", edge)
    );

  _axis_size = [for (c = _kl_cuboid_to_axis_frame(_size, _axis)) abs(c)];
  _axis_rounding_edges = is_undef(rounding_edges) ? KL_CUBOID_VERTICAL_EDGES : [for (edge = rounding_edges) _kl_cuboid_to_axis_frame(edge, _axis)];
  _axis_chamfer_edges = is_undef(chamfer_edges) ? [TOP, BOTTOM] : [for (edge = chamfer_edges) _kl_cuboid_to_axis_frame(edge, _axis)];
  for (i = idx(_axis_chamfer_edges))
    assert(in_list(_axis_chamfer_edges[i], KL_CUBOID_CHAMFER_EDGES), str("kl_cuboid: chamfer_edges must lie on a face across the rounding axis, got ", chamfer_edges[i]));
  assert(chamfer >= 0 && 2 * chamfer <= _axis_size.z, "kl_cuboid: chamfer must fit the length along the axis");

  _rounding_edges = rounding > 0 ? _axis_rounding_edges : [];
  _rounded = [for (edge = KL_CUBOID_VERTICAL_EDGES) in_list(edge, _rounding_edges)];

  _side_lengths = [_axis_size.x, _axis_size.y, _axis_size.x, _axis_size.y];
  for (i = [0:3])
    assert(
      rounding >= 0 && rounding * ((_rounded[(i + 3) % 4] ? 1 : 0) + (_rounded[i] ? 1 : 0)) <= _side_lengths[i],
      "kl_cuboid: rounding must fit the cross-section"
    );
  _bottom_insets = [for (side = kl_cuboid_chamfered_sides(BOTTOM, _rounding_edges, _axis_chamfer_edges)) side ? chamfer : 0];
  _top_insets = [for (side = kl_cuboid_chamfered_sides(TOP, _rounding_edges, _axis_chamfer_edges)) side ? chamfer : 0];
  for (insets = [_bottom_insets, _top_insets])
    assert(insets[1] + insets[3] <= _axis_size.x && insets[0] + insets[2] <= _axis_size.y, "kl_cuboid: chamfer must fit the cross-section");
  _bottom_chamfered = chamfer > 0 && max(_bottom_insets) > 0;
  _top_chamfered = chamfer > 0 && max(_top_insets) > 0;
  _half = _axis_size.z / 2;

  _levels = [
    _kl_cuboid_level(_axis_size, rounding, _rounded, _bottom_insets, -_half),
    if (_bottom_chamfered) _kl_cuboid_level(_axis_size, rounding, _rounded, [0, 0, 0, 0], -_half + chamfer),
    if (_top_chamfered && _half - chamfer > (_bottom_chamfered ? chamfer - _half : -_half)) _kl_cuboid_level(_axis_size, rounding, _rounded, [0, 0, 0, 0], _half - chamfer),
    _kl_cuboid_level(_axis_size, rounding, _rounded, _top_insets, _half)
  ];
  _fits = [for (level = _levels) if (!_kl_cuboid_level_fits(level)) level] == [];

  attachable(anchor = anchor, spin = spin, orient = orient, size = _size) {

    rot(from = UP, to = _axis) if (_fits) kl_rounded_stack(_levels);
    else intersection() {
      kl_rounded_stack([_kl_cuboid_level(_axis_size, rounding, _rounded, [0, 0, 0, 0], -_half), _kl_cuboid_level(_axis_size, rounding, _rounded, [0, 0, 0, 0], _half)]);
      kl_rounded_stack([for (level = _levels) _kl_cuboid_level_shrunk(level)]);
    }
    children();
  }
}
function superellipse(semi_axes, exponent = KL_BASE_INSERT_OVAL_SHAPE_EXPONENT) =
  let(_segments = segs(max(semi_axes)))
  [for (i = [0:_segments - 1]) let(_angle = 360 * i / _segments, _cos = cos(_angle), _sin = sin(_angle))
    [semi_axes.x * sign(_cos) * pow(abs(_cos), 2 / exponent), semi_axes.y * sign(_sin) * pow(abs(_sin), 2 / exponent)]];
function painting_handle_fine_tip_magnet(name) =
  let(_size = struct_val(KL_PAINTING_HANDLE_FINE_TIP_MAGNETS, name))
  assert(!is_undef(_size), str("Unknown magnet size ", name, ", use one of ", [for (entry = KL_PAINTING_HANDLE_FINE_TIP_MAGNETS) entry[0]]))
  _size;
function painting_handle_fine_tip_radius(magnet_diameter) = (magnet_diameter + KL_TOLERANCE) / 2 + KL_PAINTING_HANDLE_FINE_TIP_NECK_RIM;
function painting_handle_fine_tip_pocket_depth(magnet_height) = ceil(magnet_height / 2 / KL_PRINTING_LAYER_HEIGHT - 1e-9) * KL_PRINTING_LAYER_HEIGHT;
function army_tray_tip_group(width, count, clearance = KL_ARMY_TRAY_CLEARANCE, magnet = "3x2", neck_length = KL_PAINTING_HANDLE_FINE_TIP_NECK_LENGTH) =
  assert(clearance >= 0 && neck_length >= 0, "clearance and neck_length must not be negative")
  let(_magnet = painting_handle_fine_tip_magnet(magnet), _half = max(width / 2, painting_handle_fine_tip_radius(_magnet[0]) + KL_ARMY_TRAY_TIP_FOOT))
  object(mount = "tip", count = count, clearance = clearance, semi_axes = [_half, _half], exponent = 2, magnet = _magnet, neck_length = neck_length);
function army_tray_pedestal_group(weapon, flat, count = 1, clearance = KL_ARMY_TRAY_CLEARANCE, weapon_offset = [0, 0], flat_offset = 0, weapon_magnet = KL_BASE_INSERT_MAGNET_DIAMETER,
  height = KL_ARMY_TRAY_PEDESTAL_HEIGHT, magnet = [KL_BASE_INSERT_MAGNET_DIAMETER, KL_BASE_INSERT_MAGNET_HEIGHT]) =
  assert(clearance >= 0, "clearance must not be negative")
  let(

    _to_middle = function (size, offset) offset > 0 ? size / 2 - offset - weapon_magnet / 2 : 0,
    _weapon_middle = [for (axis = [0, 1]) _to_middle(weapon[axis], weapon_offset[axis])],
    _flat_middle = [0, _to_middle(flat.y, flat_offset)],
    _flat_half = add_scalar(flat, -KL_ARMY_TRAY_PEDESTAL_CLEARANCE) / 2,

    _needed = (1 + KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE) / 2 + KL_ARMY_TRAY_PEDESTAL_WALL,
    _pedestal_min = [for (axis = [0, 1]) min(_flat_middle[axis] - _flat_half[axis], -_needed)],
    _pedestal_max = [for (axis = [0, 1]) max(_flat_middle[axis] + _flat_half[axis], _needed)],
    _grown = max(_pedestal_max - _pedestal_min - 2 * _flat_half) > KL_EPSILON,
    _min = [for (axis = [0, 1]) min(_weapon_middle[axis] - weapon[axis] / 2, _pedestal_min[axis])],
    _max = [for (axis = [0, 1]) max(_weapon_middle[axis] + weapon[axis] / 2, _pedestal_max[axis])],
    _room = min(min(_pedestal_max), -max(_pedestal_min)) - KL_ARMY_TRAY_PEDESTAL_WALL,
    _diameter = min(magnet[0], floor(2 * _room - KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE + KL_EPSILON)),

    _height = max(height, magnet[1] + KL_PRINTING_LAYER_HEIGHT - KL_ARMY_TRAY_MAGNET_DEPTH),
    _warnings = [
      if (_height > height + KL_EPSILON) str("A magnet of ", magnet[1], "mm height needs a pedestal of ", _height, "mm."),
      if (_grown) "The flat spot leaves no room for a magnet, so the pedestal is larger than the flat spot. Check its size and the distance of the magnet to its edge.",
      if (_diameter < magnet[0]) str("A ", magnet[0], "mm magnet is too large for the pedestal, it takes one of ", _diameter, "mm.")
    ]
  )
  let(_group = object(mount = "pedestal", count = count, clearance = clearance, semi_axes = (_max - _min) / 2, exponent = KL_ARMY_TRAY_WEAPON_EXPONENT,
    magnet = [_diameter, magnet[1]], magnet_position = -(_min + _max) / 2, pedestal_position = (_pedestal_min + _pedestal_max - _min - _max) / 2, pedestal_size = _pedestal_max - _pedestal_min, pedestal_height = _height))
  count == 0 || len(_warnings) == 0 ? _group : echo(str("WARNING: ", str_join(_warnings, " "))) _group;
function _army_tray_shape(group, turned) = [turned ? [group.semi_axes.y, group.semi_axes.x] : group.semi_axes, group.exponent, group.clearance];
function _army_tray_base_path(group, turned, extra) = superellipse(_army_tray_shape(group, turned)[0] + [extra, extra], group.exponent);
module army_tray_weapon_test(group, debug_colors = false, disable_chamfer = false, anchor = CENTER, spin = 0, orient = UP) {
  _height = KL_ARMY_TRAY_TEST_PLATE + _army_tray_mount_height(group);
  _place = [0, [0, 0], false];
  attachable(anchor, spin, orient, size = [2 * group.semi_axes.x, 2 * group.semi_axes.y, _height]) {
    down(_height / 2) {
      color(debug_colors ? HR_BLUE : KL_ARMY_TRAY_PRIMARY_COLOR) {
        difference() {
          linear_extrude(KL_ARMY_TRAY_TEST_PLATE) if (group.mount == "tip") circle(group.semi_axes.x);
          else rect(2 * group.semi_axes);
          up(KL_ARMY_TRAY_TEST_PLATE) _army_tray_mount_pockets([group], [_place]);
        }
        up(KL_ARMY_TRAY_TEST_PLATE) _army_tray_mounts([group], [_place], disable_chamfer);
      }
      if ($preview) up(KL_ARMY_TRAY_TEST_PLATE) _army_tray_ghost(group);
    }
    children();
  }
}
module _army_tray_ghost(group) {
  _weapon = !is_undef(group.mount);
  _top = _weapon ? _army_tray_mount_height(group) + KL_ARMY_TRAY_GHOST_WEAPON_HEIGHT : KL_ARMY_TRAY_GHOST_BASE_HEIGHT;

  _bottom = group.mount == "tip" ? KL_ARMY_TRAY_TIP_FOOT + group.neck_length * (1 - KL_ARMY_TRAY_GHOST_TIP_REACH) : _weapon ? _army_tray_mount_height(group) : 0;
  color(group.mount == "tip" ? KL_MARTIAN_RED : _weapon ? KL_PRAETORIAN_GOLD : KL_IVORY_WHITE, KL_ARMY_TRAY_GHOST_ALPHA)
    up(_bottom + KL_ARMY_TRAY_GHOST_LIFT) linear_extrude(_top - _bottom) polygon(_army_tray_base_path(group, false, 0));
}
function _army_tray_mount_height(group) = group.mount == "tip" ? army_tray_tip_height(group.neck_length) : group.pedestal_height;
module _army_tray_mounts(groups, placements, disable_chamfer = false) {
  for (place = placements) let(_group = groups[place[0]]) if (!is_undef(_group.mount)) translate(place[1]) zrot(place[2] ? 90 : 0) {
    if (_group.mount == "tip") _army_tray_tip(_group.magnet, _group.neck_length);
    else if (_group.pedestal_height > 0) difference() {
      translate(_group.pedestal_position) down(KL_EPSILON) kl_cuboid([_group.pedestal_size.x, _group.pedestal_size.y, _group.pedestal_height + KL_EPSILON], rounding = KL_ARMY_TRAY_EDGE_ROUNDING,
        chamfer = disable_chamfer ? 0 : min(KL_PRINTING_LAYER_HEIGHT, _group.pedestal_height / 2), chamfer_edges = [TOP], anchor = BOTTOM);
      _army_tray_pedestal_pocket(_group);
    }
  }
}
module _army_tray_mount_pockets(groups, placements) {
  for (place = placements) let(_group = groups[place[0]]) if (_group.mount == "pedestal") translate(place[1]) zrot(place[2] ? 90 : 0) _army_tray_pedestal_pocket(_group);
}
module _army_tray_pedestal_pocket(group) {
  translate([group.magnet_position.x, group.magnet_position.y, group.pedestal_height]) _army_tray_magnet_pocket(group.magnet);
}
module _army_tray_magnet_pocket(magnet = [KL_BASE_INSERT_MAGNET_DIAMETER, KL_BASE_INSERT_MAGNET_HEIGHT]) {
  _depth = magnet[1] + KL_PRINTING_LAYER_HEIGHT;
  down(_depth) cyl(d = magnet[0] + KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE, h = _depth + KL_EPSILON, anchor = BOTTOM);
}
function army_tray_tip_height(neck_length) = KL_ARMY_TRAY_TIP_FOOT + neck_length + KL_PAINTING_HANDLE_FINE_TIP_NECK_RIM - KL_PAINTING_HANDLE_FINE_TIP_TIP_RIM;
module _army_tray_tip(magnet, neck_length) {
  _height = army_tray_tip_height(neck_length);
  _neck = painting_handle_fine_tip_radius(magnet[0]);
  _hole = (magnet[0] + KL_TOLERANCE) / 2;
  _pocket = _height - painting_handle_fine_tip_pocket_depth(magnet[1]);
  rotate_sweep(deduplicate([[0, -KL_EPSILON], [_neck + KL_ARMY_TRAY_TIP_FOOT, -KL_EPSILON], [_neck + KL_ARMY_TRAY_TIP_FOOT, 0], [_neck, KL_ARMY_TRAY_TIP_FOOT], [_neck, KL_ARMY_TRAY_TIP_FOOT + neck_length],
    [_hole + KL_PAINTING_HANDLE_FINE_TIP_TIP_RIM, _height], [_hole, _height], [_hole, _pocket], [0, _pocket]]), closed = true);
}

army_tray_weapon_test(group, debug_colors, disable_chamfer, anchor = BOTTOM)
  if (debug_anchors) show_anchors();
