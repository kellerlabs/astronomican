include <BOSL2/std.scad>

/* [Base] */
// Base: diameter for round bases, length x width for ovals, all in mm; lists the fully measured bases
base = "25";  // ["25", "32", "40", "50", "60", "80", "60x35.5", "105x70"]
// Round bases only: measured inner diameter at the deep end in mm; 0 takes the value from data/bases.json
inner_diameter = 0;
// Round bases only: measured inner diameter at the open rim in mm; 0 takes the value from data/bases.json, inner_diameter if unmeasured
inner_opening_diameter = 0;

/* [Magnets] */
// Every magnet setting must match the insert, or the magnets miss each other
// Number of magnets, same as the insert; ovals take 2 or 4, other counts fall back with a warning; 0 takes the base default from data/bases.json
magnet_count = 0;  // [0:1:8]
// Magnet diameter in mm
magnet_diameter = 6;
// Magnet height in mm
magnet_height = 2;
// Ring radius as a fraction of the inner radius, same as the insert; 0 takes the shared default of 2/3
magnet_ring_fraction = 0;  // [0:0.05:1]

/* [Debug Parameters] */
// Color the disc green, the transition blue, and pockets, socket and lockpin holes red
debug_colors = false;  // [false,true]
// Show the BOSL2 anchors
debug_anchors = false;  // [false,true]
// Drop the chamfers
disable_chamfer = false;  // [false,true]

/* [Hidden] */
// --- from constants.scad ---
KL_TOLERANCE = 0.2;
BASE_UNIT = 15;
BASE_STRENGTH = 2;
KL_BASE_CHAMFER = 1;
LOCKPIN_HOLE_CHAMFER = 0.8;
LOCKPIN_HOLE_SIDE_LENGTH = 4;
// --- from connector.scad ---
connector_outer_side_length = BASE_UNIT + BASE_STRENGTH * 2 + KL_TOLERANCE;
arm_side_length_inner = connector_outer_side_length - BASE_STRENGTH * 2;
// --- from kl_cuboid.scad ---
KL_CUBOID_SIDES = [FRONT, RIGHT, BACK, LEFT];
KL_CUBOID_VERTICAL_EDGES = [FRONT + RIGHT, RIGHT + BACK, BACK + LEFT, LEFT + FRONT];
KL_CUBOID_CHAMFER_EDGES = [for (face = [TOP, BOTTOM]) each concat([face], [for (side = KL_CUBOID_SIDES) face + side])];
// --- from constants.scad ---
KL_EPSILON = 0.01;
KL_PRINTING_LAYER_HEIGHT = 0.2;
KL_PRINTING_LAYER_WIDTH = 0.4;
KL_MARTIAN_RED = "#DE4343";
KL_PRAETORIAN_GOLD = "#CEA629";
KL_INFANTRY_GREEN = "#00AE42";
KL_SPACE_NAVY_BLUE = "#0078BF";
// --- from base_insert.scad ---
KL_BASE_INSERT_MAGNET_DIAMETER = 6;
KL_BASE_INSERT_MAGNET_HEIGHT = 2;
KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE = 0.5;
KL_BASE_INSERT_MAGNET_RING_FRACTION = 2 / 3;
KL_BASE_INSERT_MIN_WALL = KL_PRINTING_LAYER_WIDTH * 3;
KL_BASE_INSERT_CHAMFER = KL_PRINTING_LAYER_HEIGHT * 2;
KL_BASE_INSERT_NUB_CLEARANCE = KL_TOLERANCE;
KL_BASE_INSERT_OVAL_SHAPE_EXPONENT = 2;
KL_BASES = object([["source", "Warhammer Event Companion v1.2, Base Size Guide (last updated June 2026)"], ["bases", [object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 25], ["outer_diameter", 24.8], ["inner_diameter", 21.38], ["inner_opening_diameter", 22.36], ["inner_height", 2.5], ["default_magnet_count", 1], ["default_floor_thickness", 0.4]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 28.5], ["outer_diameter", undef], ["inner_diameter", undef], ["inner_opening_diameter", undef], ["inner_height", undef], ["default_magnet_count", 1], ["default_floor_thickness", 0.4]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 32], ["outer_diameter", 32], ["inner_diameter", 27.26], ["inner_opening_diameter", 28.88], ["inner_height", 2.8], ["default_magnet_count", 1], ["default_floor_thickness", 0.4]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 40], ["outer_diameter", undef], ["inner_diameter", 35.25], ["inner_opening_diameter", 36.9], ["inner_height", 3.05], ["default_magnet_count", 1], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 50], ["outer_diameter", undef], ["inner_diameter", 45.2], ["inner_opening_diameter", 47.11], ["inner_height", 3.05], ["default_magnet_count", 2], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 60], ["outer_diameter", 64.4], ["inner_diameter", 59.85], ["inner_opening_diameter", 61.53], ["inner_height", 2.8], ["default_magnet_count", 3], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 80], ["outer_diameter", undef], ["inner_diameter", 74.1], ["inner_opening_diameter", 76], ["inner_height", 2.75], ["inner_nub_diameter", 6], ["inner_nub_height", 0.75], ["default_magnet_count", 3], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 90], ["outer_diameter", undef], ["inner_diameter", undef], ["inner_opening_diameter", undef], ["inner_height", undef], ["default_magnet_count", 3], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 100], ["outer_diameter", undef], ["inner_diameter", undef], ["inner_opening_diameter", undef], ["inner_height", undef], ["default_magnet_count", 3], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 120], ["outer_diameter", undef], ["inner_diameter", undef], ["inner_opening_diameter", undef], ["inner_height", undef], ["default_magnet_count", 3], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 130], ["outer_diameter", undef], ["inner_diameter", undef], ["inner_opening_diameter", undef], ["inner_height", undef], ["default_magnet_count", 3], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 160], ["outer_diameter", undef], ["inner_diameter", undef], ["inner_opening_diameter", undef], ["inner_height", undef], ["default_magnet_count", 3], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "oval"], ["length", 60], ["width", 35.5], ["outer_length", 59.5], ["outer_width", 34.6], ["inner_length", 54.62], ["inner_width", 30.16], ["inner_opening_length", 56.89], ["inner_opening_width", 31.75], ["inner_shape_exponent", 2.2], ["inner_shape_exponent_note", "fit gauge on the 60x35.5"], ["inner_height", 2.83], ["inner_nub_diameter", 5.44], ["inner_nub_height", 0.82], ["inner_grid", undef], ["inner_marks", undef], ["magnet_positions", undef], ["default_magnet_count", 2], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "oval"], ["length", 75], ["width", 42], ["outer_length", undef], ["outer_width", undef], ["inner_length", undef], ["inner_width", undef], ["inner_opening_length", undef], ["inner_opening_width", undef], ["inner_shape_exponent", 2.2], ["inner_shape_exponent_note", "assumed from the 60x35.5, unverified"], ["inner_height", undef], ["inner_nub_diameter", undef], ["inner_nub_height", undef], ["inner_grid", undef], ["inner_marks", undef], ["magnet_positions", undef], ["default_magnet_count", 2], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "oval"], ["length", 90], ["width", 52.5], ["outer_length", undef], ["outer_width", undef], ["inner_length", undef], ["inner_width", undef], ["inner_opening_length", undef], ["inner_opening_width", undef], ["inner_shape_exponent", 2.2], ["inner_shape_exponent_note", "assumed from the 60x35.5, unverified"], ["inner_height", undef], ["inner_nub_diameter", undef], ["inner_nub_height", undef], ["inner_grid", undef], ["inner_marks", undef], ["magnet_positions", undef], ["default_magnet_count", 4], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "oval"], ["length", 105], ["width", 70], ["outer_length", undef], ["outer_width", undef], ["measurement_note", "measured 105.2x70.1 outside on the base of a supreme Martian leader, kit 99120116032, whose build guide labels it 120 mm round"], ["inner_length", 99.61], ["inner_width", 64.74], ["inner_opening_length", 101.36], ["inner_opening_width", 66.43], ["inner_shape_exponent", 2.1], ["inner_shape_exponent_note", "fit gauge on the 105x70"], ["inner_height", 2.7], ["inner_nub_diameter", 5.4], ["inner_nub_height", 1.3], ["inner_nub_height_note", "assumed, unmeasured; deep enough for any nub seen so far"], ["inner_grid", object([["opening_length", 44.2], ["opening_width", 40.4], ["rib_width", 1.3], ["rib_height", 1.0]])], ["inner_marks", [object([["diameter", 8.5], ["positions", [[0, 14.7], [0, -14.7]]]]), object([["diameter", 6], ["positions", [[28.9, 14.7], [-28.9, 14.7], [-28.9, -14.7], [28.9, -14.7]]]])]], ["magnet_positions", [[28.9, 14.7], [-28.9, 14.7], [-28.9, -14.7], [28.9, -14.7]]], ["magnet_positions_note", "on the 6 mm moulded marks beside the grid"], ["default_magnet_count", 4], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "oval"], ["length", 120], ["width", 92], ["outer_length", undef], ["outer_width", undef], ["inner_length", undef], ["inner_width", undef], ["inner_opening_length", undef], ["inner_opening_width", undef], ["inner_shape_exponent", 2.2], ["inner_shape_exponent_note", "assumed from the 60x35.5, unverified"], ["inner_height", undef], ["inner_nub_diameter", undef], ["inner_nub_height", undef], ["inner_grid", undef], ["inner_marks", undef], ["magnet_positions", undef], ["default_magnet_count", 4], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "oval"], ["length", 150], ["width", 95], ["outer_length", undef], ["outer_width", undef], ["inner_length", undef], ["inner_width", undef], ["inner_opening_length", undef], ["inner_opening_width", undef], ["inner_shape_exponent", 2.2], ["inner_shape_exponent_note", "assumed from the 60x35.5, unverified"], ["inner_height", undef], ["inner_nub_diameter", undef], ["inner_nub_height", undef], ["inner_grid", undef], ["inner_marks", undef], ["magnet_positions", undef], ["default_magnet_count", 4], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "oval"], ["length", 170], ["width", 109], ["outer_length", undef], ["outer_width", undef], ["inner_length", undef], ["inner_width", undef], ["inner_opening_length", undef], ["inner_opening_width", undef], ["inner_shape_exponent", 2.2], ["inner_shape_exponent_note", "assumed from the 60x35.5, unverified"], ["inner_height", undef], ["inner_nub_diameter", undef], ["inner_nub_height", undef], ["inner_grid", undef], ["inner_marks", undef], ["magnet_positions", undef], ["default_magnet_count", 4], ["default_floor_thickness", 0.6]])]]]);
// --- from painting_handle_top.scad ---
KL_PAINTING_HANDLE_TOP_PRIMARY_COLOR = KL_PRAETORIAN_GOLD;
KL_PAINTING_HANDLE_TOP_CHAMFER = KL_PRINTING_LAYER_HEIGHT * 2;
KL_PAINTING_HANDLE_TOP_POCKET_SAG = KL_PRINTING_LAYER_HEIGHT;
KL_PAINTING_HANDLE_TOP_DISC_THICKNESS = KL_BASE_INSERT_MAGNET_HEIGHT + KL_PAINTING_HANDLE_TOP_POCKET_SAG + BASE_STRENGTH;
KL_PAINTING_HANDLE_TOP_RIB_WIDTH = 3;
KL_PAINTING_HANDLE_TOP_RIB_HEIGHT = 2;
KL_PAINTING_HANDLE_TOP_RIB_ROUNDING = 1.5;
KL_PAINTING_HANDLE_TOP_RIB_CHAMFER = KL_PRINTING_LAYER_HEIGHT * 2;
KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH = connector_outer_side_length;
KL_PAINTING_HANDLE_TOP_TRANSITION_SEGMENTS = 128;
KL_PAINTING_HANDLE_TOP_TRANSITION_ANGLES = let(
  _corner = atan2(KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH / 2 - KL_BASE_CHAMFER, KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH / 2),
  _corners = [for (quadrant = [0:3]) each [90 * quadrant + _corner, 90 * quadrant + 90 - _corner]]
) sort(concat([for (i = [0:KL_PAINTING_HANDLE_TOP_TRANSITION_SEGMENTS - 1]) 360 * i / KL_PAINTING_HANDLE_TOP_TRANSITION_SEGMENTS], _corners));
$fn = 100;
_base = base_by_name(base);
_magnet_count = magnet_count > 0 ? magnet_count : _base.default_magnet_count;
_magnet_ring_fraction = magnet_ring_fraction > 0 ? magnet_ring_fraction : KL_BASE_INSERT_MAGNET_RING_FRACTION;
module lockpin_hole(depth, chamfer_top = true, chamfer_bottom = true,
  anchor = CENTER, spin = 0, orient = UP) {
  hole_dims = [LOCKPIN_HOLE_SIDE_LENGTH, LOCKPIN_HOLE_SIDE_LENGTH, depth];
  chamfer_face_dims = [LOCKPIN_HOLE_SIDE_LENGTH + LOCKPIN_HOLE_CHAMFER * 2, LOCKPIN_HOLE_SIDE_LENGTH + LOCKPIN_HOLE_CHAMFER * 2, LOCKPIN_HOLE_CHAMFER];
  attachable(anchor = anchor, spin = spin, orient = orient, size = hole_dims) {
    cuboid(hole_dims) {
      if (chamfer_top)
        align(TOP, inside = true)
          cuboid(chamfer_face_dims, chamfer = LOCKPIN_HOLE_CHAMFER, edges = BOTTOM);
      if (chamfer_bottom)
        align(BOTTOM, inside = true)
          cuboid(chamfer_face_dims, chamfer = LOCKPIN_HOLE_CHAMFER, edges = TOP);
    }
    children();
  }
}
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
function base_name(base) = base.shape == "round" ? str(base.diameter) : str(base.length, "x", base.width);
function base_by_name(name) =
  let(_matches = [for (base = KL_BASES.bases) if (base_name(base) == name) base])
  assert(len(_matches) == 1, str("No base named ", name, " in data/bases.json"))
  _matches[0];
function max_magnets_on_ring(ring_radius, pocket_spacing) =
  ring_radius < 0 ? 0
  : pocket_spacing > 2 * ring_radius ? 1
  : floor(180 / asin(pocket_spacing / (2 * ring_radius)));
function _magnet_max_ring_radius(inner_diameter, magnet_diameter) =
  (inner_diameter - KL_TOLERANCE) / 2 - (magnet_diameter + KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE) / 2 - 2 * KL_BASE_INSERT_CHAMFER - KL_BASE_INSERT_MIN_WALL;
function _magnet_ring_radius(inner_diameter, magnet_diameter, magnet_ring_radius, ring_fraction) =
  is_undef(magnet_ring_radius) ? min(ring_fraction * inner_diameter / 2, _magnet_max_ring_radius(inner_diameter, magnet_diameter)) : magnet_ring_radius;
function magnet_layout(inner_diameter, magnet_count, magnet_diameter = KL_BASE_INSERT_MAGNET_DIAMETER,
  magnet_ring_radius = undef, ring_fraction = KL_BASE_INSERT_MAGNET_RING_FRACTION, inner_nub_diameter = undef) =
  let(
    _hole_diameter = magnet_diameter + KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE,
    _nub_clear_radius = is_undef(inner_nub_diameter) ? 0 : inner_nub_diameter / 2 + KL_BASE_INSERT_NUB_CLEARANCE + _hole_diameter / 2,
    _pocket_spacing = _hole_diameter + 2 * KL_BASE_INSERT_CHAMFER + KL_BASE_INSERT_MIN_WALL,
    _max_ring_radius = _magnet_max_ring_radius(inner_diameter, magnet_diameter),
    _ring_radius = max(_nub_clear_radius, _magnet_ring_radius(inner_diameter, magnet_diameter, magnet_ring_radius, ring_fraction)),
    _max_count = _max_ring_radius < 0 ? 0 : max_magnets_on_ring(_ring_radius, _pocket_spacing),
    _count = min(is_undef(inner_nub_diameter) || magnet_count != 1 ? magnet_count : 2, _max_count)
  )
  assert(is_num(inner_diameter), "inner_diameter must be a measured number, add it to data/bases.json")
  assert(_count < 2 || _ring_radius <= _max_ring_radius, str("Magnet pockets don't fit on a ", _ring_radius, "mm ring inside a ", inner_diameter, "mm hollow"))
  assert(_count < 2 || 2 * _ring_radius * sin(180 / _count) >= _pocket_spacing, str(_count, " magnets overlap on a ", _ring_radius, "mm ring"))
  [_count, _count == 1 ? 0 : _ring_radius];
module magnet_layout_nub_warnings(inner_diameter, magnet_count, magnet_diameter = KL_BASE_INSERT_MAGNET_DIAMETER,
  magnet_ring_radius = undef, ring_fraction = KL_BASE_INSERT_MAGNET_RING_FRACTION, inner_nub_diameter = undef) {
  _plain_ring_radius = _magnet_ring_radius(inner_diameter, magnet_diameter, magnet_ring_radius, ring_fraction);
  _layout = magnet_layout(inner_diameter, magnet_count, magnet_diameter, magnet_ring_radius, ring_fraction, inner_nub_diameter);
  if (!is_undef(inner_nub_diameter) && magnet_count == 1 && _layout[0] > 1)
    echo(str("WARNING: a magnet can't sit on the ", inner_nub_diameter, "mm nub, rendering 2 magnets on a ring instead of 1"));
  if (!is_undef(inner_nub_diameter) && _layout[1] > _plain_ring_radius)
    echo(str("WARNING: a ", _plain_ring_radius, "mm magnet ring sits on the nub, widened to ", _layout[1], "mm"));
}
function superellipse(semi_axes, exponent = KL_BASE_INSERT_OVAL_SHAPE_EXPONENT) =
  let(_segments = segs(max(semi_axes)))
  [for (i = [0:_segments - 1]) let(_angle = 360 * i / _segments, _cos = cos(_angle), _sin = sin(_angle))
    [semi_axes.x * sign(_cos) * pow(abs(_cos), 2 / exponent), semi_axes.y * sign(_sin) * pow(abs(_sin), 2 / exponent)]];
function superellipse_radius(semi_axes, exponent, angle, corner_rounding = 0) =
  exponent == INF ? _rounded_rect_radius(semi_axes, [abs(cos(angle)), abs(sin(angle))], corner_rounding) :
  1 / pow(pow(abs(cos(angle)) / semi_axes.x, exponent) + pow(abs(sin(angle)) / semi_axes.y, exponent), 1 / exponent);
function _rounded_rect_radius(semi_axes, direction, corner_rounding) =
  let(
    _sharp = 1 / max(direction.x / semi_axes.x, direction.y / semi_axes.y),
    _arc_center = semi_axes - [corner_rounding, corner_rounding],
    _along = direction * _arc_center
  )
  _sharp * direction.x > _arc_center.x && _sharp * direction.y > _arc_center.y
  ? _along + sqrt(corner_rounding ^ 2 - _arc_center * _arc_center + _along ^ 2) : _sharp;
function oval_magnet_layout(inner_length, inner_width, magnet_count, magnet_diameter = KL_BASE_INSERT_MAGNET_DIAMETER,
  ring_fraction = KL_BASE_INSERT_MAGNET_RING_FRACTION, inner_nub_diameter = undef) =
  let(
    _hole_diameter = magnet_diameter + KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE,
    _pocket_spacing = _hole_diameter + 2 * KL_BASE_INSERT_CHAMFER + KL_BASE_INSERT_MIN_WALL,
    _edge_margin = _hole_diameter / 2 + 2 * KL_BASE_INSERT_CHAMFER + KL_BASE_INSERT_MIN_WALL,
    _nub_clear_radius = is_undef(inner_nub_diameter) ? 0 : inner_nub_diameter / 2 + KL_BASE_INSERT_NUB_CLEARANCE + _hole_diameter / 2,

    _min_semi_axis = max(_pocket_spacing / 2, _nub_clear_radius),
    _requested_semi_axes = ring_fraction * [inner_length, inner_width] / 2,
    _length_cap = (inner_length - KL_TOLERANCE) / 2 - _edge_margin,
    _width_cap = (inner_width - KL_TOLERANCE) / 2 - _edge_margin,
    _two_semi_length = min(max(_requested_semi_axes.x, _min_semi_axis), _length_cap),

    _four_semi_length = min(max(_two_semi_length, _pocket_spacing / sqrt(2), sqrt(max(0, _pocket_spacing ^ 2 - _width_cap ^ 2))), _length_cap),
    _four_min_semi_width = max(_min_semi_axis, sqrt(max(0, _pocket_spacing ^ 2 - _four_semi_length ^ 2))),
    _count = magnet_count >= 4 && _four_min_semi_width <= _width_cap + 1e-9 ? 4 : 2,
    _semi_length = _count == 4 ? _four_semi_length : _two_semi_length,
    _semi_width = min(max(_requested_semi_axes.y, _count == 4 ? _four_min_semi_width : _min_semi_axis), _width_cap)
  )
  assert(is_num(inner_length) && is_num(inner_width), "inner_length and inner_width must be measured numbers, add them to data/bases.json")
  assert((inner_width - KL_TOLERANCE) / 2 >= _edge_margin, str("Magnet pockets don't fit across a ", inner_width, "mm wide hollow"))
  assert(_semi_length >= _min_semi_axis, str("Two magnets don't fit in a ", inner_length, "mm long hollow", _nub_clear_radius > _pocket_spacing / 2 ? " beside its nub" : ""))
  let(_warning = _count == magnet_count ? undef : echo(str("WARNING: a ", inner_length, "x", inner_width, "mm oval takes 2 magnets on the long axis or 4 in a cross, rendering ", _count, " instead of ", magnet_count)))
  let(_widened = _semi_length > _requested_semi_axes.x || _count == 4 && _semi_width > _requested_semi_axes.y)
  let(_widen_warning = _widened ? echo(str("WARNING: a ", ring_fraction, " ring fraction puts magnets ", _nub_clear_radius > _pocket_spacing / 2 ? "on the nub" : "on each other", ", widened to ", _count == 4 ? str(_semi_length, " by ", _semi_width) : _semi_length, "mm from the centre")) : undef)
  [_count, [_semi_length, _semi_width]];
function magnet_positions(magnet_count, semi_axes) =
  let(_semi_axes = is_num(semi_axes) ? [semi_axes, semi_axes] : semi_axes)
  magnet_count == 1 ? [[0, 0]] : [for (i = [0:magnet_count - 1]) let(_angle = 360 * i / magnet_count)[_semi_axes.x * cos(_angle), _semi_axes.y * sin(_angle)]];
function oval_base_magnet_positions(inner_length, inner_width, magnet_count, magnet_diameter = KL_BASE_INSERT_MAGNET_DIAMETER,
  ring_fraction = KL_BASE_INSERT_MAGNET_RING_FRACTION, listed_positions = undef, inner_nub_diameter = undef) =
  is_undef(listed_positions) ? let(_layout = oval_magnet_layout(inner_length, inner_width, magnet_count, magnet_diameter, ring_fraction, inner_nub_diameter)) magnet_positions(_layout[0], _layout[1])
  : let(
    _hole_diameter = magnet_diameter + KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE,
    _pocket_spacing = _hole_diameter + 2 * KL_BASE_INSERT_CHAMFER + KL_BASE_INSERT_MIN_WALL,
    _edge_margin = _hole_diameter / 2 + 2 * KL_BASE_INSERT_CHAMFER + KL_BASE_INSERT_MIN_WALL,
    _semi_axes = [inner_length - KL_TOLERANCE, inner_width - KL_TOLERANCE] / 2 - [_edge_margin, _edge_margin]
  )
  let(_warning = magnet_count == len(listed_positions) ? undef : echo(str("WARNING: this base takes its ", len(listed_positions), " listed magnet positions, rendering ", len(listed_positions), " instead of ", magnet_count)))
  assert(min([for (i = [0:len(listed_positions) - 1], j = [i + 1:len(listed_positions) - 1]) norm(listed_positions[i] - listed_positions[j])]) >= _pocket_spacing,
    str("Listed magnet pockets of ", magnet_diameter, "mm magnets overlap"))
  assert(_semi_axes.x > 0 && _semi_axes.y > 0 && max([for (position = listed_positions) pow(position.x / _semi_axes.x, 2) + pow(position.y / _semi_axes.y, 2)]) <= 1,
    str("Listed magnet pockets of ", magnet_diameter, "mm magnets reach the base wall"))
  listed_positions;
function painting_handle_top_socket_radius(angle) =
  let(_half = KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH / 2, _cos = abs(cos(angle)), _sin = abs(sin(angle)))
  min(_cos > 0 ? _half / _cos : _half / _sin, _sin > 0 ? _half / _sin : _half / _cos, (2 * _half - KL_BASE_CHAMFER) / (_cos + _sin));
function _painting_handle_top_transition_height(radius_at) =
  max(0, max([for (angle = KL_PAINTING_HANDLE_TOP_TRANSITION_ANGLES) painting_handle_top_socket_radius(angle) - radius_at(angle)]));
module painting_handle_top(inner_diameter, inner_opening_diameter = undef, magnet_count = 1,
  magnet_diameter = KL_BASE_INSERT_MAGNET_DIAMETER, magnet_height = KL_BASE_INSERT_MAGNET_HEIGHT,
  magnet_ring_radius = undef, magnet_ring_fraction = KL_BASE_INSERT_MAGNET_RING_FRACTION, inner_nub_diameter = undef,
  debug_colors = false, disable_chamfer = false, anchor = BOTTOM, spin = 0, orient = UP) {

  assert(is_num(inner_diameter), "inner_diameter must be a measured number");
  assert(is_int(magnet_count) && magnet_count >= 1, "magnet_count must be a positive integer");
  assert(is_undef(inner_opening_diameter) || inner_opening_diameter >= inner_diameter, "inner_opening_diameter must not be smaller than inner_diameter");

  _radius = ((is_undef(inner_opening_diameter) ? inner_diameter : inner_opening_diameter) - KL_TOLERANCE) / 2;
  _layout = magnet_layout(inner_diameter, magnet_count, magnet_diameter, magnet_ring_radius, magnet_ring_fraction, inner_nub_diameter);
  _requested_count = !is_undef(inner_nub_diameter) && magnet_count == 1 ? 2 : magnet_count;
  magnet_layout_nub_warnings(inner_diameter, magnet_count, magnet_diameter, magnet_ring_radius, magnet_ring_fraction, inner_nub_diameter);

  assert(_layout[0] >= 1, str("A ", inner_diameter, "mm hollow is too small for a ", magnet_diameter, "mm magnet"));
  if (_requested_count > _layout[0])
    echo(str("WARNING: a ", inner_diameter, "mm hollow fits at most ", _layout[0], " magnets of ", magnet_diameter, "mm on a ", _layout[1], "mm ring, rendering ", _layout[0], " instead of ", _requested_count));

  _superellipse_painting_handle_top([_radius, _radius], 2, magnet_positions(_layout[0], _layout[1]), magnet_diameter, magnet_height, debug_colors, disable_chamfer, anchor, spin, orient) children();
}
module oval_painting_handle_top(inner_length, inner_width, inner_opening_length = undef, inner_opening_width = undef,
  shape_exponent = KL_BASE_INSERT_OVAL_SHAPE_EXPONENT, magnet_count = 2,
  magnet_diameter = KL_BASE_INSERT_MAGNET_DIAMETER, magnet_height = KL_BASE_INSERT_MAGNET_HEIGHT, magnet_ring_fraction = KL_BASE_INSERT_MAGNET_RING_FRACTION,
  magnet_positions = undef, inner_nub_diameter = undef, debug_colors = false, disable_chamfer = false, anchor = BOTTOM, spin = 0, orient = UP) {

  assert(is_num(inner_length) && is_num(inner_width), "inner_length and inner_width must be measured numbers");
  _opening = [is_undef(inner_opening_length) ? inner_length : inner_opening_length, is_undef(inner_opening_width) ? inner_width : inner_opening_width];
  assert(_opening.x >= inner_length && _opening.y >= inner_width, "The opening must not be smaller than the deep end");

  _positions = oval_base_magnet_positions(inner_length, inner_width, magnet_count, magnet_diameter, magnet_ring_fraction, magnet_positions, inner_nub_diameter);
  _superellipse_painting_handle_top((_opening - [KL_TOLERANCE, KL_TOLERANCE]) / 2, shape_exponent, _positions, magnet_diameter, magnet_height, debug_colors, disable_chamfer, anchor, spin, orient) children();
}
module _superellipse_painting_handle_top(semi_axes, exponent, positions, magnet_diameter, magnet_height, debug_colors, disable_chamfer, anchor, spin, orient)
  _painting_handle_top(function (inset) superellipse(semi_axes - [inset, inset], exponent), function (angle) superellipse_radius(semi_axes, exponent, angle),
    positions, magnet_diameter, magnet_height, debug_colors, disable_chamfer, anchor, spin, orient) children();
module _painting_handle_top(outline, radius_at, positions, magnet_diameter, magnet_height, debug_colors, disable_chamfer, anchor, spin, orient) {
  _pocket_depth = magnet_height + KL_PAINTING_HANDLE_TOP_POCKET_SAG;
  _thickness = KL_PAINTING_HANDLE_TOP_DISC_THICKNESS;
  assert(_pocket_depth <= _thickness - BASE_STRENGTH, str("A ", magnet_height, "mm magnet doesn't fit the ", _thickness, "mm disc, use magnets up to ", KL_BASE_INSERT_MAGNET_HEIGHT, "mm high"));
  _transition_angles = KL_PAINTING_HANDLE_TOP_TRANSITION_ANGLES;
  _disc_radii = [for (angle = _transition_angles) radius_at(angle)];
  _transition_height = _painting_handle_top_transition_height(radius_at);
  _height = _thickness + _transition_height + BASE_UNIT;
  _hole_diameter = magnet_diameter + KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE;
  _chamfer = disable_chamfer ? 0 : KL_PAINTING_HANDLE_TOP_CHAMFER;
  _top_chamfer = _transition_height > 0 ? 0 : _chamfer;
  _cut_color = debug_colors ? KL_MARTIAN_RED : KL_PAINTING_HANDLE_TOP_PRIMARY_COLOR;
  _socket_profile = rect(KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH, chamfer = KL_BASE_CHAMFER);
  _transition_disc = [for (i = idx(_transition_angles)) _disc_radii[i] * [cos(_transition_angles[i]), sin(_transition_angles[i])]];
  _transition_socket = [for (angle = _transition_angles) painting_handle_top_socket_radius(angle) * [cos(angle), sin(angle)]];

  _levels = [
    [0, _chamfer],
    if (_chamfer > 0)[_chamfer, 0],
    if (_top_chamfer > 0)[_thickness - _top_chamfer, 0],
    [_thickness, _top_chamfer],
  ];

  attachable(anchor = anchor, spin = spin, orient = orient, region = union(outline(0), _socket_profile), h = _height, extent = false) {
    recolor(KL_PAINTING_HANDLE_TOP_PRIMARY_COLOR)
      diff()
        down(_height / 2)
          recolor(debug_colors ? KL_INFANTRY_GREEN : KL_PAINTING_HANDLE_TOP_PRIMARY_COLOR)
            skin([for (level = _levels) outline(level[1])], z = [for (level = _levels) level[0]], slices = 0) {
              for (angle = [0:90:270])
                let(_rib_length = radius_at(angle) - _top_chamfer - KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH / 2)
                  if (_rib_length >= KL_PAINTING_HANDLE_TOP_RIB_ROUNDING)
                    position(TOP) zrot(angle) right(KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH / 2 + _rib_length / 2)
                      recolor(KL_PAINTING_HANDLE_TOP_PRIMARY_COLOR)
                        kl_cuboid([_rib_length + KL_EPSILON, KL_PAINTING_HANDLE_TOP_RIB_WIDTH, KL_PAINTING_HANDLE_TOP_RIB_HEIGHT],
                          rounding = KL_PAINTING_HANDLE_TOP_RIB_ROUNDING, rounding_edges = [RIGHT + FRONT, RIGHT + BACK],
                          chamfer = KL_PAINTING_HANDLE_TOP_RIB_CHAMFER, chamfer_edges = [TOP + RIGHT, TOP + FRONT, TOP + BACK], anchor = BOTTOM);
              align(BOTTOM, inside = true, shiftout = KL_EPSILON)
                move_copies(positions)
                  recolor(_cut_color) cyl(d = _hole_diameter, h = _pocket_depth + KL_EPSILON, chamfer1 = -_chamfer);
              if (_transition_height > 0)
                attach(TOP, BOTTOM, overlap = KL_EPSILON)
                  recolor(debug_colors ? KL_SPACE_NAVY_BLUE : KL_PAINTING_HANDLE_TOP_PRIMARY_COLOR) skin([_transition_disc, _transition_socket], z = [0, _transition_height + KL_EPSILON], slices = 0)
                    attach(TOP, BOTTOM, overlap = KL_EPSILON) recolor(KL_PAINTING_HANDLE_TOP_PRIMARY_COLOR) _painting_handle_socket_arm(_cut_color);
              else
                attach(TOP, BOTTOM, overlap = KL_EPSILON) recolor(KL_PAINTING_HANDLE_TOP_PRIMARY_COLOR) _painting_handle_socket_arm(_cut_color);
            }
    children();
  }
}
module _painting_handle_socket_arm(cut_color) {
  cuboid([KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH, KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH, BASE_UNIT], chamfer = KL_BASE_CHAMFER, except = BOTTOM) {
    align(TOP, inside = true, shiftout = KL_EPSILON)
      recolor(cut_color) cuboid([arm_side_length_inner, arm_side_length_inner, BASE_UNIT], chamfer = KL_BASE_CHAMFER, edges = BOTTOM);
    tag("remove") recolor(cut_color) {
      lockpin_hole(depth = KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH + KL_EPSILON, orient = FRONT);
      lockpin_hole(depth = KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH + KL_EPSILON, orient = RIGHT);
    }
  }
}

if (_base.shape == "oval")
  oval_painting_handle_top(
    inner_length = _base.inner_length, inner_width = _base.inner_width,
    inner_opening_length = _base.inner_opening_length, inner_opening_width = _base.inner_opening_width,
    shape_exponent = is_undef(_base.inner_shape_exponent) ? KL_BASE_INSERT_OVAL_SHAPE_EXPONENT : _base.inner_shape_exponent,
    magnet_count = _magnet_count, magnet_diameter = magnet_diameter, magnet_height = magnet_height, magnet_ring_fraction = _magnet_ring_fraction,
    magnet_positions = _base.magnet_positions, inner_nub_diameter = _base.inner_nub_diameter, debug_colors = debug_colors, disable_chamfer = disable_chamfer
  ) {
    if (debug_anchors) show_anchors();
  }
else
  painting_handle_top(
    inner_diameter = inner_diameter > 0 ? inner_diameter : _base.inner_diameter,
    inner_opening_diameter = inner_opening_diameter > 0 ? inner_opening_diameter : _base.inner_opening_diameter,
    magnet_count = _magnet_count, magnet_diameter = magnet_diameter, magnet_height = magnet_height, magnet_ring_fraction = _magnet_ring_fraction,
    inner_nub_diameter = _base.inner_nub_diameter, debug_colors = debug_colors, disable_chamfer = disable_chamfer
  ) {
    if (debug_anchors) show_anchors();
  }
