include <BOSL2/std.scad>

/* [Bin] */
// Grid units along X; 0 picks the narrowest width that holds a column of tips, or one more when that leaves less space unused
units_x = 0;  // [0:1:8]
// Grid units along Y, the same for every bin in a stack
units_y = 5;  // [1:1:8]
// Neck length of the longest stored tips in mm; sets the bin height, 8 or less fits 6 units
neck_length = 8;  // [0:1:20]
// Height units, 7mm each; 0 picks the lowest that stacks over the tips, a lower bin warns
units_z = 0;  // [0:1:20]

/* [Debug Parameters] */
// Color the bin parts and the pegs
debug_colors = false;  // [false,true]
// Show the BOSL2 anchors
debug_anchors = false;  // [false,true]

/* [Hidden] */
// --- from constants.scad ---
HR_EPSILON = 0.01;
KL_TOLERANCE = 0.2;
PRINTING_LAYER_HEIGHT = 0.2;
BASE_UNIT = 15;
BASE_STRENGTH = 2;
KL_BASE_CHAMFER = 1;
HR_YELLOW = "#f7b600";
HR_BLUE = "#0056b3";
HR_RED = "#c41e3a";
HR_GREEN = "#2d7a2e";
HR_CHARCOAL = "#333333";
HR_WHITE = "#f0f0f0";
// --- from kl_cuboid.scad ---
KL_CUBOID_SIDES = [FRONT, RIGHT, BACK, LEFT];
KL_CUBOID_VERTICAL_EDGES = [FRONT + RIGHT, RIGHT + BACK, BACK + LEFT, LEFT + FRONT];
KL_CUBOID_CHAMFER_EDGES = [for (face = [TOP, BOTTOM]) each concat([face], [for (side = KL_CUBOID_SIDES) face + side])];
// --- from constants.scad ---
GRIDFINITY_BASE_UNIT = 42;
BINBASE_SUBTRACTOR = 0.5;
KL_GRIDFINITY_HEIGHT_UNIT = 7;
KL_GRIDFINITY_TOP_EDGE_TRIM = PRINTING_LAYER_HEIGHT * 3;
KL_GRIDFINITY_MAGNET_HOLE_DIAMETER = 6.5;
KL_GRIDFINITY_MAGNET_HOLE_SPACING = 26.2;
// --- from binbase.scad ---
BB_BOTTOM_LIP_SIDE_LENGTH = 35.8;
BB_BOTTOM_LIP_ROUNDING = 0.8;
BB_BOTTOM_LIP_HEIGHT = 0.8;
BB_MID_PART_SIDE_LENGTH = 37.2;
BB_MID_PART_ROUNDING = 1.6;
BB_MID_PART_HEIGHT = 1.8;
BB_TOP_PART_SIDE_LENGTH = 41.5;
BB_TOP_PART_ROUNDING = 3.75;
BB_TOP_PART_HEIGHT = 2.15;
BB_HEIGHT = BB_BOTTOM_LIP_HEIGHT + BB_MID_PART_HEIGHT + BB_TOP_PART_HEIGHT;
KL_GRIDFINITY_BB_MAGNET_HOLE_DEPTH = 2 + PRINTING_LAYER_HEIGHT;
// --- from baseplate.scad ---
BP_BOTTOM_LIP_SIDE_LENGTH = 36.3;
BP_BOTTOM_LIP_ROUNDING = 1.15;
BP_BOTTOM_LIP_HEIGHT = 0.7;
BP_MID_PART_SIDE_LENGTH = 37.7;
BP_MID_PART_ROUNDING = 1.85;
BP_MID_PART_HEIGHT = 1.8;
BP_TOP_PART_SIDE_LENGTH = GRIDFINITY_BASE_UNIT;
BP_TOP_PART_ROUNDING = 4;
BP_TOP_PART_HEIGHT = 2.15;
KL_GRIDFINITY_BP_MAGNET_HOLE_DEPTH = 2 + PRINTING_LAYER_HEIGHT * 2;
KL_GRIDFINITY_BP_MAGNET_FLOOR_HEIGHT = 1;
KL_GRIDFINITY_BP_MAGNET_LAYER_HEIGHT = KL_GRIDFINITY_BP_MAGNET_HOLE_DEPTH + KL_GRIDFINITY_BP_MAGNET_FLOOR_HEIGHT;
KL_GRIDFINITY_BP_MAGNET_PAD_RADIUS = KL_GRIDFINITY_MAGNET_HOLE_DIAMETER / 2 + BASE_STRENGTH;
KL_GRIDFINITY_BP_MAGNET_PUSHOUT_HOLE_DIAMETER = 2;
// --- from bin.scad ---
KL_GRIDFINITY_BIN_WALL_THICKNESS = 1.2;
KL_GRIDFINITY_BIN_FLOOR_THICKNESS = PRINTING_LAYER_HEIGHT * 3;
KL_GRIDFINITY_STACKING_LIP_HEIGHT = 4.4 - KL_GRIDFINITY_TOP_EDGE_TRIM;
KL_GRIDFINITY_STACKING_LIP_DEPTH = 2.6;
KL_GRIDFINITY_BIN_SCOOP_RADIUS = 14;
KL_GRIDFINITY_BIN_PRIMARY_COLOR = HR_YELLOW;
KL_GRIDFINITY_STACKING_CLEARANCE = PRINTING_LAYER_HEIGHT * 4;
KL_GRIDFINITY_MAGNET_OUTLINE_OFFSET = (GRIDFINITY_BASE_UNIT - KL_GRIDFINITY_MAGNET_HOLE_SPACING - BINBASE_SUBTRACTOR) / 2;
KL_GRIDFINITY_ISLAND_WALL_THICKNESS = 1.2;
KL_GRIDFINITY_ISLAND_SIZE = KL_GRIDFINITY_MAGNET_HOLE_DIAMETER + KL_GRIDFINITY_ISLAND_WALL_THICKNESS * 2;
KL_GRIDFINITY_ISLAND_ROUNDING = 1;
KL_GRIDFINITY_ISLAND_CHAMFER = KL_BASE_CHAMFER / 2;
KL_GRIDFINITY_LABEL_THICKNESS = 2;
KL_GRIDFINITY_LABEL_DEPTH = 12.8;
KL_GRIDFINITY_LABEL_PIN_HOLE = 5;
KL_GRIDFINITY_LABEL_PIN_SIZE = 4.8;
KL_GRIDFINITY_LABEL_PIN_HEIGHT = 4;
KL_GRIDFINITY_LABEL_PIN_CLEARANCE = (KL_GRIDFINITY_LABEL_PIN_HOLE - KL_GRIDFINITY_LABEL_PIN_SIZE) / 2;
KL_GRIDFINITY_LABEL_NOTCH_CLEARANCE = KL_TOLERANCE;
KL_GRIDFINITY_LABEL_PIN_HOLE_BACK = KL_GRIDFINITY_STACKING_LIP_DEPTH + KL_TOLERANCE - KL_GRIDFINITY_LABEL_PIN_CLEARANCE;
KL_GRIDFINITY_LABEL_END_GAP = BINBASE_SUBTRACTOR / 2 + KL_GRIDFINITY_STACKING_LIP_DEPTH + KL_TOLERANCE;
KL_GRIDFINITY_LABEL_LEDGE_OVERLAP = 2;
KL_GRIDFINITY_LABEL_SEAT_DEPTH = KL_GRIDFINITY_LABEL_THICKNESS + KL_TOLERANCE;
KL_GRIDFINITY_LABEL_SHELF_DEPTH = KL_GRIDFINITY_STACKING_LIP_DEPTH + KL_GRIDFINITY_LABEL_DEPTH + KL_TOLERANCE;
KL_GRIDFINITY_LABEL_SHELF_THICKNESS = 1.2;
KL_GRIDFINITY_TOP_MIN_HEIGHT = KL_GRIDFINITY_STACKING_CLEARANCE + KL_GRIDFINITY_LABEL_SEAT_DEPTH + KL_GRIDFINITY_LABEL_PIN_HEIGHT;
KL_GRIDFINITY_TOP_MAGNETS = ["none", "back", "front_back", "sides", "corners", "perimeter"];
KL_GRIDFINITY_LABELS = ["none", "fixed", "detachable"];
// --- from connector.scad ---
connector_outer_side_length = BASE_UNIT + BASE_STRENGTH * 2 + KL_TOLERANCE;
// --- from constants.scad ---
KL_EPSILON = 0.01;
KL_PRINTING_LAYER_HEIGHT = 0.2;
KL_PRINTING_LAYER_WIDTH = 0.4;
KL_SPACE_NAVY_BLUE = "#0078BF";
// --- from painting_handle_top.scad ---
KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH = connector_outer_side_length;
KL_PAINTING_HANDLE_TOP_TRANSITION_SEGMENTS = 128;
KL_PAINTING_HANDLE_TOP_TRANSITION_ANGLES = let(
  _corner = atan2(KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH / 2 - KL_BASE_CHAMFER, KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH / 2),
  _corners = [for (quadrant = [0:3]) each [90 * quadrant + _corner, 90 * quadrant + 90 - _corner]]
) sort(concat([for (i = [0:KL_PAINTING_HANDLE_TOP_TRANSITION_SEGMENTS - 1]) 360 * i / KL_PAINTING_HANDLE_TOP_TRANSITION_SEGMENTS], _corners));
// --- from painting_handle_fine_tip.scad ---
KL_PAINTING_HANDLE_FINE_TIP_NECK_RIM = KL_PRINTING_LAYER_WIDTH * 3;
KL_PAINTING_HANDLE_FINE_TIP_TIP_RIM = KL_PRINTING_LAYER_WIDTH;
KL_PAINTING_HANDLE_FINE_TIP_NECK_LENGTH = 8;
KL_PAINTING_HANDLE_FINE_TIP_MAGNETS = [["2x1", [2, 1]], ["3x1", [3, 1]], ["3x2", [3, 2]]];
// --- from painting_handle_stand.scad ---
KL_PAINTING_HANDLE_STAND_HOLE_CLEARANCE = 0.3;
KL_PAINTING_HANDLE_STAND_HOLE_SIZE = BASE_UNIT + KL_PAINTING_HANDLE_STAND_HOLE_CLEARANCE;
KL_PAINTING_HANDLE_STAND_HOLE_CHAMFER = BASE_STRENGTH;
KL_PAINTING_HANDLE_STAND_FUNNEL_SIZE = KL_PAINTING_HANDLE_STAND_HOLE_SIZE + 2 * KL_PAINTING_HANDLE_STAND_HOLE_CHAMFER;
KL_PAINTING_HANDLE_STAND_FUNNEL_GAP_MIN = 0.8;
KL_PAINTING_HANDLE_STAND_FUNNEL_GAP_MAX = 2;
KL_PAINTING_HANDLE_STAND_ISLAND_RESERVE = KL_GRIDFINITY_MAGNET_OUTLINE_OFFSET - KL_GRIDFINITY_BIN_WALL_THICKNESS + KL_GRIDFINITY_ISLAND_SIZE / 2;
// --- from painting_handle_fine_tip_bin.scad ---
KL_PAINTING_HANDLE_FINE_TIP_BIN_PEG_HEIGHT = 6;
KL_PAINTING_HANDLE_FINE_TIP_BIN_PEG_ROUNDING = BASE_STRENGTH;
KL_PAINTING_HANDLE_FINE_TIP_BIN_PEG_CHAMFER = KL_BASE_CHAMFER;
KL_PAINTING_HANDLE_FINE_TIP_BIN_GAP_MIN = 0.8;
KL_PAINTING_HANDLE_FINE_TIP_BIN_GAP_MAX = 4;
$fn = 100;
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
module binbase_cell(magnet_holes = false) {

  difference() {
    kl_rounded_stack([
      [BB_BOTTOM_LIP_SIDE_LENGTH, BB_BOTTOM_LIP_ROUNDING, 0],
      [BB_MID_PART_SIDE_LENGTH, BB_MID_PART_ROUNDING, BB_BOTTOM_LIP_HEIGHT],
      [BB_MID_PART_SIDE_LENGTH, BB_MID_PART_ROUNDING, BB_BOTTOM_LIP_HEIGHT + BB_MID_PART_HEIGHT],
      [BB_TOP_PART_SIDE_LENGTH, BB_TOP_PART_ROUNDING, BB_HEIGHT]
    ]);
    if (magnet_holes)
      grid_copies(n = 2, spacing = KL_GRIDFINITY_MAGNET_HOLE_SPACING)
        down(HR_EPSILON) cyl(d = KL_GRIDFINITY_MAGNET_HOLE_DIAMETER, h = KL_GRIDFINITY_BB_MAGNET_HOLE_DEPTH + HR_EPSILON, anchor = BOTTOM);
  }
}
module binbase(units_x = 1, units_y = 1, anchor = CENTER, spin = 0, orient = UP, magnet_holes = false) {
  assert(is_int(units_x), "units_x must be an integer");
  assert(is_int(units_y), "units_y must be an integer");
  assert(units_x >= 1, "units_x must be at least 1");
  assert(units_y >= 1, "units_y must be at least 1");
  basebin_dimensions = [GRIDFINITY_BASE_UNIT * units_x - BINBASE_SUBTRACTOR, GRIDFINITY_BASE_UNIT * units_y - BINBASE_SUBTRACTOR, BB_HEIGHT];

  attachable(anchor, spin, orient, size = basebin_dimensions) {
    down(BB_HEIGHT / 2) grid_copies(n = [units_x, units_y], spacing = GRIDFINITY_BASE_UNIT)
      binbase_cell(magnet_holes);
    children();
  }
}
module binbase_with_topplate(units_x = 1, units_y = 1, topplate_thickness = 2, anchor = CENTER, spin = 0, orient = UP, magnet_holes = false) {

  length_x = GRIDFINITY_BASE_UNIT * units_x - BINBASE_SUBTRACTOR;
  length_y = GRIDFINITY_BASE_UNIT * units_y - BINBASE_SUBTRACTOR;
  height_total = BB_HEIGHT + topplate_thickness;

  attachable(anchor, spin, orient, size = [length_x, length_y, height_total]) {
    down(height_total / 2)
      binbase(units_x, units_y, magnet_holes = magnet_holes, anchor = BOTTOM)
        attach(TOP, BOTTOM)
          cuboid([length_x, length_y, topplate_thickness],
            rounding = BB_TOP_PART_ROUNDING, except = [BOTTOM, TOP]);
    children();
  }
}
module baseplate_profile_cutout(units_x = 1, units_y = 1, anchor = BOTTOM, spin = 0, orient = UP) {
  _grow = [GRIDFINITY_BASE_UNIT * (units_x - 1), GRIDFINITY_BASE_UNIT * (units_y - 1)];
  _bottom_lip_size = [BP_BOTTOM_LIP_SIDE_LENGTH, BP_BOTTOM_LIP_SIDE_LENGTH] + _grow;
  _mid_part_size = [BP_MID_PART_SIDE_LENGTH, BP_MID_PART_SIDE_LENGTH] + _grow;
  _top_part_size = [BP_TOP_PART_SIDE_LENGTH, BP_TOP_PART_SIDE_LENGTH] + _grow;
  _lower_height = BP_BOTTOM_LIP_HEIGHT + BP_MID_PART_HEIGHT;
  _height = _lower_height + BP_TOP_PART_HEIGHT;
  attachable(anchor, spin, orient, size = [_top_part_size.x, _top_part_size.y, _height]) {
    down(_height / 2)
      kl_rounded_stack([
        [_bottom_lip_size, BP_BOTTOM_LIP_ROUNDING, 0],
        [_mid_part_size, BP_MID_PART_ROUNDING, BP_BOTTOM_LIP_HEIGHT],
        [_mid_part_size, BP_MID_PART_ROUNDING, _lower_height],
        [_top_part_size, BP_TOP_PART_ROUNDING, _height]
      ]);
    children();
  }
}
function baseplate_magnet_opening() =
  let(
    _lip_half = BP_BOTTOM_LIP_SIDE_LENGTH / 2,
    _hole_offset = KL_GRIDFINITY_MAGNET_HOLE_SPACING / 2,
    _pad_edge = _hole_offset - KL_GRIDFINITY_BP_MAGNET_PAD_RADIUS,
    _corner = concat(
      [[_lip_half, _pad_edge]],
      arc(cp = [_hole_offset, _hole_offset], r = KL_GRIDFINITY_BP_MAGNET_PAD_RADIUS, start = 270, angle = -90),
      [[_pad_edge, _lip_half]]
    )
  )
  [for (quarter = [0:3]) each zrot(quarter * 90, p = _corner)];
module baseplate_magnet_layer_cutout(anchor = CENTER, spin = 0, orient = UP) {
  attachable(anchor, spin, orient, size = [BP_BOTTOM_LIP_SIDE_LENGTH, BP_BOTTOM_LIP_SIDE_LENGTH, KL_GRIDFINITY_BP_MAGNET_LAYER_HEIGHT]) {

    down(KL_GRIDFINITY_BP_MAGNET_LAYER_HEIGHT / 2 + HR_EPSILON)
      linear_extrude(KL_GRIDFINITY_BP_MAGNET_LAYER_HEIGHT + HR_EPSILON * 2, convexity = 10) polygon(baseplate_magnet_opening());
    children();
  }
}
module baseplate_cutout(magnet_holes = false, magnet_pushout_holes = false, units_x = 1, units_y = 1) {
  if (magnet_holes) {
    baseplate_magnet_layer_cutout(anchor = BOTTOM) {
      attach(TOP, BOTTOM) baseplate_profile_cutout();
      position(TOP) grid_copies(n = 2, spacing = KL_GRIDFINITY_MAGNET_HOLE_SPACING)
        up(HR_EPSILON) cyl(d = KL_GRIDFINITY_MAGNET_HOLE_DIAMETER, h = KL_GRIDFINITY_BP_MAGNET_HOLE_DEPTH + HR_EPSILON, anchor = TOP);
      if (magnet_pushout_holes)
        position(BOTTOM) grid_copies(n = 2, spacing = KL_GRIDFINITY_MAGNET_HOLE_SPACING)
          down(HR_EPSILON) cyl(d = KL_GRIDFINITY_BP_MAGNET_PUSHOUT_HOLE_DIAMETER, h = KL_GRIDFINITY_BP_MAGNET_FLOOR_HEIGHT + HR_EPSILON * 2, anchor = BOTTOM);
    }
  } else {

    baseplate_profile_cutout(units_x, units_y)
      position(BOTTOM)
        linear_extrude(HR_EPSILON * 2, center = true)
          polygon(rect([BP_BOTTOM_LIP_SIDE_LENGTH + GRIDFINITY_BASE_UNIT * (units_x - 1), BP_BOTTOM_LIP_SIDE_LENGTH + GRIDFINITY_BASE_UNIT * (units_y - 1)], rounding = BP_BOTTOM_LIP_ROUNDING));
  }
}
function bin_outline(units_x = 1, units_y = 1) = [GRIDFINITY_BASE_UNIT * units_x - BINBASE_SUBTRACTOR, GRIDFINITY_BASE_UNIT * units_y - BINBASE_SUBTRACTOR];
function bin_top_fits(units_z, floor_thickness = KL_GRIDFINITY_BIN_FLOOR_THICKNESS) = units_z * KL_GRIDFINITY_HEIGHT_UNIT - BB_HEIGHT - floor_thickness >= KL_GRIDFINITY_TOP_MIN_HEIGHT;
function bin_has_label_seats(units_z, label = "none", top_magnets = "none", floor_thickness = KL_GRIDFINITY_BIN_FLOOR_THICKNESS) =
  bin_top_fits(units_z, floor_thickness) && (label == "detachable" || (label == "fixed" && bin_top_magnet_walls(top_magnets)[0]));
function bin_top_magnet_walls(top_magnets = "none") = [
  in_list(top_magnets, ["back", "front_back", "corners", "perimeter"]),
  in_list(top_magnets, ["front_back", "corners", "perimeter"]),
  in_list(top_magnets, ["sides", "perimeter"]),
  top_magnets != "corners"
];
function stacking_lip_support_height(wall_thickness = KL_GRIDFINITY_BIN_WALL_THICKNESS) = KL_GRIDFINITY_STACKING_LIP_DEPTH - wall_thickness;
function bin_inside_anchors(size, center = [0, 0, 0]) = [
  for (dir = [FRONT, BACK, LEFT, RIGHT, BOTTOM, FRONT + BOTTOM, BACK + BOTTOM, LEFT + BOTTOM, RIGHT + BOTTOM])
  let(
    _names = [if (dir.y < 0) "front", if (dir.y > 0) "back", if (dir.x < 0) "left", if (dir.x > 0) "right", if (dir.z < 0) "bottom"],

    _spin = dir.x == 0 && dir.y == 0 ? 0 : atan2(-dir.y, -dir.x) + 90
  )
  named_anchor(str("inside_", str_join(_names, "_")), center + v_mul(dir, size / 2), -unit(dir), _spin)
];
module bin_wall(units_x = 1, units_y = 1, height = KL_GRIDFINITY_HEIGHT_UNIT, wall_thickness = KL_GRIDFINITY_BIN_WALL_THICKNESS, anchor = CENTER, spin = 0, orient = UP) {
  _outline = bin_outline(units_x, units_y);
  _inside = [_outline.x - wall_thickness * 2, _outline.y - wall_thickness * 2, height];
  attachable(anchor, spin, orient, size = [_outline.x, _outline.y, height], anchors = bin_inside_anchors(_inside)) {
    tag_scope() diff()
      cuboid([_outline.x, _outline.y, height], rounding = BB_TOP_PART_ROUNDING, except = [BOTTOM, TOP])
        tag("remove") cuboid([_inside.x, _inside.y, height + HR_EPSILON * 2], rounding = BB_TOP_PART_ROUNDING - wall_thickness, except = [BOTTOM, TOP]);
    children();
  }
}
module stacking_lip(units_x = 1, units_y = 1, wall_thickness = KL_GRIDFINITY_BIN_WALL_THICKNESS, anchor = CENTER, spin = 0, orient = UP) {
  _outline = bin_outline(units_x, units_y);
  _support_height = stacking_lip_support_height(wall_thickness);
  _height = _support_height + KL_GRIDFINITY_STACKING_LIP_HEIGHT;
  attachable(anchor, spin, orient, size = [_outline.x, _outline.y, _height]) {
    tag_scope() diff()
      cuboid([_outline.x, _outline.y, _height], rounding = BB_TOP_PART_ROUNDING, except = [BOTTOM, TOP]) {
        tag("remove") position(BOTTOM) up(_support_height) baseplate_cutout(units_x = units_x, units_y = units_y);
        tag("remove") position(BOTTOM) down(HR_EPSILON)
          prismoid(
            _outline - [1, 1] * wall_thickness * 2, _outline - [1, 1] * KL_GRIDFINITY_STACKING_LIP_DEPTH * 2,
            rounding1 = BB_TOP_PART_ROUNDING - wall_thickness, rounding2 = BB_TOP_PART_ROUNDING - KL_GRIDFINITY_STACKING_LIP_DEPTH,
            h = _support_height + HR_EPSILON, anchor = BOTTOM
          );
      }
    children();
  }
}
function top_magnet_islands_layout(units_x = 1, units_y = 1, back = true, front = false, sides = false, side_corners = [-1, 1], between = true, between_back = undef) =
  let(
    _span = GRIDFINITY_BASE_UNIT - KL_GRIDFINITY_MAGNET_HOLE_SPACING,
    _corner = [for (u = [units_x, units_y]) u * GRIDFINITY_BASE_UNIT / 2 - GRIDFINITY_BASE_UNIT / 2 + KL_GRIDFINITY_MAGNET_HOLE_SPACING / 2],
    _rows = [if (front) -1, if (back) 1],
    _columns = sides ? [-1, 1] : [],

    _corner_rows = sides && !back ? side_corners : _rows
  ) concat(
    [for (row = _corner_rows, side = [-1, 1])[[side * _corner.x, row * _corner.y], [side < 0, side > 0, row < 0, row > 0], [0, 0], row > 0 && back]],
    [for (row = _rows, j = [1:1:units_x - 1]) if (row > 0 ? default(between_back, between) : between)[[(j - units_x / 2) * GRIDFINITY_BASE_UNIT, row * _corner.y], [false, false, row < 0, row > 0], [_span, 0], row > 0]],
    [for (column = between ? _columns : [], j = [1:1:units_y - 1])[[column * _corner.x, (j - units_y / 2) * GRIDFINITY_BASE_UNIT], [column < 0, column > 0, false, false], [0, _span], false]]
  );
function top_magnet_island_level(walls, extents, z, rounding) =
  kl_rounded_level(
    [-extents[0], -extents[2]], [extents[1], extents[3]], z,

    [for (corner = [[1, 3], [0, 3], [0, 2], [1, 2]]) walls[corner[0]] || walls[corner[1]] ? 0 : rounding]
  );
module top_magnet_island(walls, wall_distance, height, span = [0, 0], label_holes = true, knobs = true) {
  _half = KL_GRIDFINITY_ISLAND_SIZE / 2;
  _chamfer = KL_GRIDFINITY_ISLAND_CHAMFER;
  _rounding = KL_GRIDFINITY_ISLAND_ROUNDING;
  _block = KL_GRIDFINITY_BB_MAGNET_HOLE_DEPTH + KL_GRIDFINITY_ISLAND_WALL_THICKNESS;
  _open = [for (wall = walls) wall ? 0 : 1];

  _core = [for (i = [0:3]) _half + [span.x, span.x, span.y, span.y][i] / 2];
  _wall = wall_distance + HR_EPSILON;
  _island = [for (i = [0:3]) walls[i] ? _wall : _core[i]];

  tag_scope() diff() {
    kl_rounded_stack([
      top_magnet_island_level(walls, _island, -_block, _rounding),
      top_magnet_island_level(walls, _island, -_chamfer, _rounding),
      top_magnet_island_level(walls, _island - _open * _chamfer, 0, _rounding - _chamfer)
    ]);
    for (pocket = span == [0, 0] ? [[0, 0]] : [-span / 2, span / 2])
      tag("remove") move(pocket) up(HR_EPSILON) cyl(d = KL_GRIDFINITY_MAGNET_HOLE_DIAMETER, h = KL_GRIDFINITY_BB_MAGNET_HOLE_DEPTH + HR_EPSILON, anchor = TOP);
  }
  if (knobs && span != [0, 0]) top_magnet_island_knob(walls, span, _core - _open * _chamfer);
  if (label_holes) {
    _seat = KL_GRIDFINITY_LABEL_SEAT_DEPTH;
    _hole = KL_GRIDFINITY_LABEL_PIN_HOLE;
    _slope_top = _seat + KL_GRIDFINITY_ISLAND_WALL_THICKNESS;
    _hole_gap = KL_GRIDFINITY_ISLAND_CHAMFER;
    _base = _island + [_open[0], _open[1], 0, 0] * (_hole_gap + _hole + KL_GRIDFINITY_ISLAND_WALL_THICKNESS);

    _run = _base[2] + _base[3] - HR_EPSILON;
    _slope = min(height - _slope_top, _run);
    _taper = function (run) top_magnet_island_level(walls, _base - [0, 0, run, 0], -_slope_top - run, min(_rounding, _run - run));

    _hole_back = KL_GRIDFINITY_MAGNET_OUTLINE_OFFSET - KL_GRIDFINITY_LABEL_PIN_HOLE_BACK;
    _hole_level = function (x, z, grow) kl_rounded_level([x - grow, _hole_back - _hole - grow], [x + _hole + grow, _hole_back + grow], z);
    tag_scope() diff() {
      kl_rounded_stack([_taper(_slope), if (_slope > _run - _rounding) _taper(_run - _rounding), _taper(0), top_magnet_island_level(walls, _base, -_seat, _rounding)]);
      for (x = [if (_open[0]) -_core[0] - _hole_gap - _hole, if (_open[1]) _core[1] + _hole_gap])
        tag("remove") kl_rounded_stack([_hole_level(x, -height - HR_EPSILON, 0), _hole_level(x, -_seat - _chamfer, 0), _hole_level(x, -_seat + HR_EPSILON, _chamfer + HR_EPSILON)]);
    }
  } else {

    _cone_closes = [for (axis = [[0, 1], [2, 3]]) let(_taper = _open[axis[0]] + _open[axis[1]]) if (_taper > 0)(_island[axis[0]] + _island[axis[1]]) / _taper];
    _cone_height = min(height - _block, min(_cone_closes));
    if (_cone_height > 0)
      kl_rounded_stack([
        top_magnet_island_level(walls, _island - _open * _cone_height, -_block - _cone_height, max(0, _rounding - _cone_height)),
        top_magnet_island_level(walls, _island, -_block + HR_EPSILON, _rounding)
      ]);
  }
}
module top_magnet_island_knob(walls, span, top) {
  _wall_top = KL_GRIDFINITY_STACKING_CLEARANCE;
  _along = span.x > 0 ? [1, 1, 0, 0] : [0, 0, 1, 1];
  _wall_side = [walls[1] ? 1 : walls[0] ? -1 : 0, walls[3] ? 1 : walls[2] ? -1 : 0, 0];
  _lower_height = BP_BOTTOM_LIP_HEIGHT + BP_MID_PART_HEIGHT;
  _bottom_width = GRIDFINITY_BASE_UNIT - BP_BOTTOM_LIP_SIDE_LENGTH;
  _mid_width = GRIDFINITY_BASE_UNIT - BP_MID_PART_SIDE_LENGTH;
  _top_width = _mid_width - (KL_GRIDFINITY_STACKING_LIP_HEIGHT - _lower_height) * 2;

  _level = function (width, z) top_magnet_island_level(walls, [for (i = [0:3]) _along[i] == 1 ? width / 2 : walls[i] ? KL_GRIDFINITY_MAGNET_OUTLINE_OFFSET : top[i]], z, width / 2);

  kl_rounded_stack([
    _level(_bottom_width, -HR_EPSILON), _level(_bottom_width, _wall_top), _level(_mid_width, _wall_top + BP_BOTTOM_LIP_HEIGHT), _level(_mid_width, _wall_top + _lower_height),
    _level(_top_width, _wall_top + KL_GRIDFINITY_STACKING_LIP_HEIGHT)
  ]);

  _block = [for (i = [0:3]) _along[i] == 1 ? top[i] : walls[i] ? KL_GRIDFINITY_MAGNET_OUTLINE_OFFSET : top[i] - _bottom_width / 2];
  tag_scope() diff() {
    cuboid(p1 = [-_block[0], -_block[2], _wall_top], p2 = [_block[1], _block[3], _wall_top + KL_GRIDFINITY_STACKING_LIP_HEIGHT]);
    for (side = [-1, 1])
      tag("remove") move((span.x > 0 ? RIGHT : BACK) * side * GRIDFINITY_BASE_UNIT / 2 - _wall_side * KL_GRIDFINITY_MAGNET_HOLE_SPACING / 2) up(_wall_top) baseplate_profile_cutout(anchor = BOTTOM);
  }
}
module top_magnet_islands(units_x = 1, units_y = 1, height = KL_GRIDFINITY_HEIGHT_UNIT, wall_thickness = KL_GRIDFINITY_BIN_WALL_THICKNESS,
  back = true, front = false, sides = false, label_holes = true, knobs = true, anchor = CENTER, spin = 0, orient = UP, side_corners = [-1, 1], between = true, between_back = undef) {
  _outline = bin_outline(units_x, units_y);
  attachable(anchor, spin, orient, size = [_outline.x - wall_thickness * 2, _outline.y - wall_thickness * 2, height]) {
    for (island = top_magnet_islands_layout(units_x, units_y, back, front, sides, side_corners, between, between_back))
      move([island[0].x, island[0].y, height / 2 - KL_GRIDFINITY_STACKING_CLEARANCE])
        top_magnet_island(island[1], KL_GRIDFINITY_MAGNET_OUTLINE_OFFSET - wall_thickness, height - KL_GRIDFINITY_STACKING_CLEARANCE, island[2], island[3] && label_holes, knobs);
    children();
  }
}
module label_shelf(units_x = 1, height = KL_GRIDFINITY_HEIGHT_UNIT, wall_thickness = KL_GRIDFINITY_BIN_WALL_THICKNESS, anchor = CENTER, spin = 0, orient = UP) {
  _width = bin_outline(units_x, 1).x - wall_thickness * 2 + HR_EPSILON * 2;
  _depth = KL_GRIDFINITY_LABEL_SHELF_DEPTH - wall_thickness + HR_EPSILON;
  _slope = min(height - KL_GRIDFINITY_STACKING_CLEARANCE, _depth + KL_GRIDFINITY_LABEL_SHELF_THICKNESS) - KL_GRIDFINITY_LABEL_SHELF_THICKNESS;
  attachable(anchor, spin, orient, size = [_width, _depth, height]) {
    up(height / 2 - KL_GRIDFINITY_STACKING_CLEARANCE) cuboid([_width, _depth, KL_GRIDFINITY_LABEL_SHELF_THICKNESS], anchor = TOP)
      if (_slope > 0)
        position(BOTTOM + BACK) up(HR_EPSILON)
          prismoid([_width, _depth - _slope], [_width, _depth], h = _slope + HR_EPSILON, shift = [0, -_slope / 2], anchor = TOP + BACK);
    children();
  }
}
module label_supports(units_x = 1, height = KL_GRIDFINITY_HEIGHT_UNIT, wall_thickness = KL_GRIDFINITY_BIN_WALL_THICKNESS, magnets = false, anchor = CENTER, spin = 0, orient = UP) {
  _half = KL_GRIDFINITY_ISLAND_SIZE / 2;
  _rounding = KL_GRIDFINITY_ISLAND_ROUNDING;
  _pin = KL_GRIDFINITY_LABEL_PIN_SIZE;
  _clearance = KL_GRIDFINITY_LABEL_PIN_CLEARANCE;
  _hole = KL_GRIDFINITY_LABEL_PIN_HOLE;
  _inside_x = bin_outline(units_x, 1).x - wall_thickness * 2;

  _front = magnets ? KL_GRIDFINITY_MAGNET_OUTLINE_OFFSET + _half + KL_GRIDFINITY_LABEL_NOTCH_CLEARANCE + KL_GRIDFINITY_LABEL_DEPTH : KL_GRIDFINITY_LABEL_SHELF_DEPTH;
  _depth = _front - wall_thickness;
  _end = KL_GRIDFINITY_LABEL_END_GAP;

  _reach = _end + (magnets ? KL_GRIDFINITY_LABEL_LEDGE_OVERLAP : _pin + _clearance + KL_GRIDFINITY_ISLAND_WALL_THICKNESS);
  _top = height / 2 - KL_GRIDFINITY_STACKING_CLEARANCE - KL_GRIDFINITY_LABEL_SEAT_DEPTH;
  _slope_top = KL_GRIDFINITY_ISLAND_WALL_THICKNESS;
  _y = [-_depth / 2, _depth / 2 + HR_EPSILON];

  _run = _depth;
  _slope = min(height - KL_GRIDFINITY_STACKING_CLEARANCE - KL_GRIDFINITY_LABEL_SEAT_DEPTH - _slope_top, _run);
  _hole_y = _depth / 2 + wall_thickness - KL_GRIDFINITY_LABEL_PIN_HOLE_BACK;
  _hole_level = function (x, z, grow) kl_rounded_level([x - grow, _hole_y - _hole - grow], [x + _hole + grow, _hole_y + grow], z);

  attachable(anchor, spin, orient, size = [_inside_x, _depth, height]) {
    if (magnets)
      for (side = [-1, 1])
        let(
          _wall = side * (_inside_x / 2 + HR_EPSILON),
          _edge = side * (units_x * GRIDFINITY_BASE_UNIT / 2 - _reach),
          _width = abs(_edge - _wall),
          _ledge_run = _width - HR_EPSILON,

          _level = function (inset, z, rounding) let(_inner = _edge + side * inset)
          kl_rounded_level([min(_wall, _inner), _y[0] + inset], [max(_wall, _inner), _y[1]], z, side < 0 ? [0, 0, 0, rounding] : [0, 0, rounding, 0]),
          _taper = function (inset) _level(inset, _top - _slope_top - inset, min(_rounding, _ledge_run - inset))
        ) kl_rounded_stack([_taper(_ledge_run), _taper(_ledge_run - _rounding), _taper(0), _level(0, _top, _rounding)]);
    else tag_scope() diff() {
      for (j = [0:units_x])
        let(
          _boundary = (j - units_x / 2) * GRIDFINITY_BASE_UNIT,
          _x = [max(_boundary - _reach, -_inside_x / 2 - HR_EPSILON), min(_boundary + _reach, _inside_x / 2 + HR_EPSILON)],

          _level = function (run, z, rounding) kl_rounded_level([_x[0], _y[0] + run], [_x[1], _y[1]], z, [0, 0, j == 0 ? 0 : rounding, j == units_x ? 0 : rounding]),
          _taper = function (run) _level(run, _top - _slope_top - run, min(_rounding, _run - run))
        ) {
          kl_rounded_stack([_taper(_slope), if (_slope > _run - _rounding) _taper(_run - _rounding), _taper(0), _level(0, _top, _rounding)]);

          for (x = [if (j > 0) _boundary - _end - _pin - _clearance, if (j < units_x) _boundary + _end - _clearance])
            tag("remove") kl_rounded_stack([
              _hole_level(x, -height / 2 - HR_EPSILON, 0), _hole_level(x, _top - KL_GRIDFINITY_ISLAND_CHAMFER, 0),
              _hole_level(x, _top + HR_EPSILON, KL_GRIDFINITY_ISLAND_CHAMFER + HR_EPSILON)
            ]);
        }
    }
    children();
  }
}
module bin(units_x = 1, units_y = 1, units_z = 3,
  wall_thickness = KL_GRIDFINITY_BIN_WALL_THICKNESS, floor_thickness = KL_GRIDFINITY_BIN_FLOOR_THICKNESS,
  stacking_lip = true, magnet_holes = false, scoop = false, scoop_radius = KL_GRIDFINITY_BIN_SCOOP_RADIUS,
  label = "none", top_magnets = "none", enforce_on_scoop = false, debug_colors = false,
  anchor = CENTER, spin = 0, orient = UP) {
  assert(is_int(units_z) && units_z >= 1, "units_z must be an integer of at least 1");
  assert(wall_thickness > 0 && wall_thickness < KL_GRIDFINITY_STACKING_LIP_DEPTH, "wall_thickness must be between 0 and the stacking lip depth");
  assert(scoop_radius > 0, "scoop_radius must be positive");
  assert(in_list(top_magnets, KL_GRIDFINITY_TOP_MAGNETS), str("top_magnets must be one of ", KL_GRIDFINITY_TOP_MAGNETS));
  assert(in_list(label, KL_GRIDFINITY_LABELS), str("label must be one of ", KL_GRIDFINITY_LABELS));
  _outline = bin_outline(units_x, units_y);
  _body_height = units_z * KL_GRIDFINITY_HEIGHT_UNIT;
  _height = _body_height + (stacking_lip ? KL_GRIDFINITY_STACKING_LIP_HEIGHT : 0);
  _wall_height = _body_height - BB_HEIGHT - floor_thickness;
  _inside = [_outline.x - wall_thickness * 2, _outline.y - wall_thickness * 2, _wall_height];
  _inside_center = [0, 0, BB_HEIGHT + floor_thickness + _wall_height / 2 - _height / 2];
  _scoop_radius = min(scoop_radius, _wall_height);
  if (scoop && scoop_radius > _wall_height)
    echo(str("WARNING: scoop_radius ", scoop_radius, "mm exceeds the inside height, limited to ", _scoop_radius, "mm"));
  _scoop_color = debug_colors ? HR_WHITE : KL_GRIDFINITY_BIN_PRIMARY_COLOR;
  _top_color = debug_colors ? HR_CHARCOAL : KL_GRIDFINITY_BIN_PRIMARY_COLOR;
  _top_fits = bin_top_fits(units_z, floor_thickness);
  if (!_top_fits && (label != "none" || top_magnets != "none"))
    echo(str("WARNING: top magnets and label shelves need ", KL_GRIDFINITY_TOP_MIN_HEIGHT, "mm from the wall top to the floor, skipped"));
  _walls = bin_top_magnet_walls(top_magnets);
  _islands = _top_fits && top_magnets != "none";
  _back_islands = _islands && _walls[0];
  _label_seats = bin_has_label_seats(units_z, label, top_magnets, floor_thickness);
  _front_islands = _islands && _walls[1] && (!scoop || enforce_on_scoop);
  _side_islands = _islands && _walls[2];

  _side_corners = [if (!scoop || enforce_on_scoop) -1, if (label == "none") 1];
  _plain_shelf = _top_fits && label == "fixed" && !_label_seats;
  _top_z = _inside_center.z + _wall_height / 2;
  _label_anchors = !_label_seats ? [] : [
    for (i = [0:units_x - 1])
    named_anchor(str("label_", i), [(i - (units_x - 1) / 2) * GRIDFINITY_BASE_UNIT, _outline.y / 2 - KL_GRIDFINITY_STACKING_LIP_DEPTH - KL_TOLERANCE, _top_z - KL_GRIDFINITY_STACKING_CLEARANCE - KL_TOLERANCE], UP)
  ];

  attachable(anchor, spin, orient, size = [_outline.x, _outline.y, _height], anchors = concat(bin_inside_anchors(_inside, _inside_center), _label_anchors)) {
    down(_height / 2) color_this(debug_colors ? HR_GREEN : KL_GRIDFINITY_BIN_PRIMARY_COLOR)
      binbase_with_topplate(units_x, units_y, floor_thickness, magnet_holes = magnet_holes, anchor = BOTTOM)
        attach(TOP, BOTTOM) color_this(debug_colors ? HR_BLUE : KL_GRIDFINITY_BIN_PRIMARY_COLOR) bin_wall(units_x, units_y, _wall_height, wall_thickness) {
          if (stacking_lip)
            attach(TOP, BOTTOM, overlap = stacking_lip_support_height(wall_thickness)) color_this(debug_colors ? HR_RED : KL_GRIDFINITY_BIN_PRIMARY_COLOR) stacking_lip(units_x, units_y, wall_thickness);

          tag_scope() diff() {
            tag("remove") color(_top_color) rect_tube(size = _outline + [2, 2], isize = _outline, irounding = BB_TOP_PART_ROUNDING, h = _wall_height + HR_EPSILON * 2, anchor = CENTER);

            if (scoop && stacking_lip)
              attach("inside_front", FRONT, overlap = HR_EPSILON) color_this(_scoop_color)
                cuboid([_inside.x + HR_EPSILON * 2, KL_GRIDFINITY_STACKING_LIP_DEPTH - wall_thickness + HR_EPSILON, _wall_height])
                  position(BOTTOM + BACK) color_this(_scoop_color) fillet(l = _inside.x + HR_EPSILON * 2, r = _scoop_radius, orient = RIGHT, spin = 90);
            if (scoop && !stacking_lip)
              position("inside_front_bottom") color_this(_scoop_color) fillet(l = _inside.x + HR_EPSILON * 2, r = _scoop_radius, orient = RIGHT, spin = 90);
            if (_islands)
              attach("inside_bottom", BOTTOM) color_this(_top_color)
                top_magnet_islands(units_x, units_y, _wall_height, wall_thickness, back = _back_islands, front = _front_islands, sides = _side_islands, side_corners = _side_corners, between = _walls[3], between_back = _walls[3] || _label_seats, label_holes = _label_seats, knobs = stacking_lip);
            if (_label_seats)
              attach("inside_back", BACK, overlap = HR_EPSILON) color_this(_top_color) label_supports(units_x, _wall_height, wall_thickness, magnets = _back_islands);
            if (_plain_shelf)
              attach("inside_back", BACK, overlap = HR_EPSILON) color_this(_top_color) label_shelf(units_x, _wall_height, wall_thickness);
          }
        }
    children();
  }
}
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
function painting_handle_top_socket_radius(angle) =
  let(_half = KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH / 2, _cos = abs(cos(angle)), _sin = abs(sin(angle)))
  min(_cos > 0 ? _half / _cos : _half / _sin, _sin > 0 ? _half / _sin : _half / _cos, (2 * _half - KL_BASE_CHAMFER) / (_cos + _sin));
function painting_handle_top_transition_height(semi_axes, exponent = 2, corner_rounding = 0) =
  _painting_handle_top_transition_height(function (angle) superellipse_radius(semi_axes, exponent, angle, corner_rounding));
function _painting_handle_top_transition_height(radius_at) =
  max(0, max([for (angle = KL_PAINTING_HANDLE_TOP_TRANSITION_ANGLES) painting_handle_top_socket_radius(angle) - radius_at(angle)]));
function painting_handle_fine_tip_radius(magnet_diameter) = (magnet_diameter + KL_TOLERANCE) / 2 + KL_PAINTING_HANDLE_FINE_TIP_NECK_RIM;
function painting_handle_fine_tip_pocket_depth(magnet_height) = ceil(magnet_height / 2 / KL_PRINTING_LAYER_HEIGHT - 1e-9) * KL_PRINTING_LAYER_HEIGHT;
function painting_handle_fine_tip_cone_height(magnet_diameter) =
  let(
    _baseline = min([for (entry = KL_PAINTING_HANDLE_FINE_TIP_MAGNETS) entry[1][0]]),
    _radius = painting_handle_fine_tip_radius(min(magnet_diameter, _baseline))
  )
  painting_handle_top_transition_height([_radius, _radius]);
function painting_handle_fine_tip_height(magnet_diameter, neck_length = KL_PAINTING_HANDLE_FINE_TIP_NECK_LENGTH) =
  KL_PAINTING_HANDLE_FINE_TIP_NECK_RIM - KL_PAINTING_HANDLE_FINE_TIP_TIP_RIM + neck_length + painting_handle_fine_tip_cone_height(magnet_diameter) + BASE_UNIT;
function painting_handle_stand_axis(room, size = KL_PAINTING_HANDLE_STAND_FUNNEL_SIZE, gap_min = KL_PAINTING_HANDLE_STAND_FUNNEL_GAP_MIN, gap_max = KL_PAINTING_HANDLE_STAND_FUNNEL_GAP_MAX) =
  let(
    _count = max(0, floor((room + gap_min) / (size + gap_min))),
    _gap = _count > 1 ? min(gap_max, (room - _count * size) / (_count - 1)) : gap_max
  )
  [_count, size + _gap];
function painting_handle_top_bin_magnet_rule(counts) =
  min(counts) == 0 ? "none"
  : counts.x >= 2 && counts.y >= 2 ? "perimeter"
  : counts.y >= 2 ? "front_back"
  : counts.x >= 2 ? "sides"
  : "none";
function painting_handle_fine_tip_bin_height(neck_length = KL_PAINTING_HANDLE_FINE_TIP_NECK_LENGTH) =
  let(_tallest = max([for (entry = KL_PAINTING_HANDLE_FINE_TIP_MAGNETS)
    painting_handle_fine_tip_height(entry[1][0], neck_length) + entry[1][1] - painting_handle_fine_tip_pocket_depth(entry[1][1])]))
  ceil((BB_HEIGHT + KL_GRIDFINITY_BIN_FLOOR_THICKNESS + _tallest + KL_GRIDFINITY_STACKING_CLEARANCE) / KL_GRIDFINITY_HEIGHT_UNIT);
function painting_handle_fine_tip_bin_layout(units_x, units_y) =
  let(
    _full = _painting_handle_fine_tip_bin_place(units_x, units_y, "none"),
    _rule = painting_handle_top_bin_magnet_rule(_full[0]),
    _ruled = _painting_handle_fine_tip_bin_place(units_x, units_y, _rule)
  )
  min(_ruled[0]) > 0 ? concat(_ruled, _rule) : concat(_full, "none");
function _painting_handle_fine_tip_bin_place(units_x, units_y, option) =
  let(
    _inside = bin_outline(units_x, units_y) - 2 * [KL_GRIDFINITY_BIN_WALL_THICKNESS, KL_GRIDFINITY_BIN_WALL_THICKNESS],
    _reserve = [for (walls = [["perimeter", "sides"], ["perimeter", "front_back"]]) in_list(option, walls) ? KL_PAINTING_HANDLE_STAND_ISLAND_RESERVE : 0],
    _axes = [for (axis = [0, 1])
      painting_handle_stand_axis(_inside[axis] - 2 * _reserve[axis], KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH, KL_PAINTING_HANDLE_FINE_TIP_BIN_GAP_MIN, KL_PAINTING_HANDLE_FINE_TIP_BIN_GAP_MAX)]
  )
  [[_axes[0][0], _axes[1][0]], [_axes[0][1], _axes[1][1]]];
function painting_handle_fine_tip_bin_width(units_y) =
  let(_narrowest = [for (units = [1:10]) let(_layout = painting_handle_fine_tip_bin_layout(units, units_y)) if (_layout[0].x * _layout[0].y >= 1) units])
  assert(len(_narrowest) > 0, "A fine tip doesn't fit a bin of that depth up to 10 units wide")
  _painting_handle_fine_tip_bin_unused_x(_narrowest[0] + 1, units_y) < _painting_handle_fine_tip_bin_unused_x(_narrowest[0], units_y) ? _narrowest[0] + 1 : _narrowest[0];
function _painting_handle_fine_tip_bin_unused_x(units_x, units_y) =
  let(_layout = painting_handle_fine_tip_bin_layout(units_x, units_y))
  bin_outline(units_x, units_y).x - 2 * KL_GRIDFINITY_BIN_WALL_THICKNESS - max(0, (_layout[0].x - 1) * _layout[1].x + KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH);
module painting_handle_fine_tip_bin(units_x = 0, units_y = 5, neck_length = KL_PAINTING_HANDLE_FINE_TIP_NECK_LENGTH, units_z = 0, debug_colors = false, anchor = BOTTOM, spin = 0, orient = UP) {
  _units_x = units_x > 0 ? units_x : painting_handle_fine_tip_bin_width(units_y);
  _layout = painting_handle_fine_tip_bin_layout(_units_x, units_y);
  _pegs = _layout[0];
  assert(_pegs.x >= 1 && _pegs.y >= 1, str("A ", _units_x, "x", units_y, " bin has no room for a fine tip"));
  _min_units_z = painting_handle_fine_tip_bin_height(neck_length);

  _lowest_units_z = floor((BB_HEIGHT + KL_GRIDFINITY_BIN_FLOOR_THICKNESS + KL_PAINTING_HANDLE_FINE_TIP_BIN_PEG_HEIGHT) / KL_GRIDFINITY_HEIGHT_UNIT) + 1;
  _units_z = max(units_z > 0 ? units_z : _min_units_z, _lowest_units_z);
  if (units_z > 0 && units_z < _lowest_units_z)
    echo(str("WARNING: a fine tip bin needs ", _lowest_units_z, " height units to hold its pegs, raised from ", units_z));
  if (_units_z < _min_units_z)
    echo(str("WARNING: fine tips with a ", neck_length, "mm neck need ", _min_units_z, " height units to stack, built with ", _units_z));

  echo(str("Fine tip bin: ", _units_x, "x", units_y, "x", _units_z, " units, ", _pegs.x * _pegs.y, " tips, ", _layout[2], " top magnets"));

  bin(_units_x, units_y, _units_z, magnet_holes = true, top_magnets = _layout[2], debug_colors = debug_colors, anchor = anchor, spin = spin, orient = orient) {
    position("inside_bottom")
      recolor(debug_colors ? KL_SPACE_NAVY_BLUE : KL_GRIDFINITY_BIN_PRIMARY_COLOR)
        grid_copies(spacing = _layout[1], n = _pegs)
          kl_cuboid([BASE_UNIT, BASE_UNIT, KL_PAINTING_HANDLE_FINE_TIP_BIN_PEG_HEIGHT + KL_EPSILON], rounding = KL_PAINTING_HANDLE_FINE_TIP_BIN_PEG_ROUNDING,
            chamfer = KL_PAINTING_HANDLE_FINE_TIP_BIN_PEG_CHAMFER, chamfer_edges = [TOP + FRONT, TOP + RIGHT, TOP + BACK, TOP + LEFT], anchor = BOTTOM);
    children();
  }
}

painting_handle_fine_tip_bin(units_x = units_x, units_y = units_y, neck_length = neck_length, units_z = units_z, debug_colors = debug_colors) {
  if (debug_anchors) show_anchors();
}
