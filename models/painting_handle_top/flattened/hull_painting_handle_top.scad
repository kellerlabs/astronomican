include <BOSL2/std.scad>

/* [Hull] */
// Hull, same as the insert; lists the hulls measured in data/hulls.json
hull = "Martian hover tank 65x54";  // ["Martian hover tank 65x54"]
// Measured inner length in mm, same as the insert; 0 takes the value from data/hulls.json
inner_length = 0;
// Measured inner width in mm, same as the insert; 0 takes the value from data/hulls.json
inner_width = 0;
// Distance from the hull's rim up to the insert in mm, same as the insert
recess = 2;  // [0:0.2:5]
// Gap between handle top and hull walls in mm, both sides together
fit_clearance = 0.6;  // [0:0.1:3]

/* [Magnets] */
// Every magnet setting must match the insert, or the magnets miss each other
// Magnet diameter in mm
magnet_diameter = 6;
// Magnet height in mm
magnet_height = 2;
// Magnet rectangle as a fraction of the inner length and width, same as the insert; 0 takes the shared default of 2/3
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
// --- from hull_insert.scad ---
KL_HULL_INSERT_RECESS = 2;
KL_HULL_INSERT_ROUNDING = 2;
KL_HULLS = object([["hulls", [object([["name", "Martian hover tank 65x54"], ["measurement_note", "kit 59-20; the length leaves a gap at the shallow end, where the hull narrows; the walls are 54.1 apart at the narrowest; the outer width includes the guns at the sides, the outer height the antennas"], ["inner_length", 65], ["inner_width", 54], ["inner_height_deep", 11.6], ["inner_height_shallow", 9.6], ["default_floor_thickness", 0.6], ["outer_width", 115], ["outer_length", 160], ["outer_height", 72], ["deep_end_overhang", 23.88]])]]]);
// --- from hull_painting_handle_top.scad ---
KL_HULL_PAINTING_HANDLE_TOP_FIT_CLEARANCE = 0.6;
$fn = 100;
_hull = hull_by_name(hull);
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
function _painting_handle_top_transition_height(radius_at) =
  max(0, max([for (angle = KL_PAINTING_HANDLE_TOP_TRANSITION_ANGLES) painting_handle_top_socket_radius(angle) - radius_at(angle)]));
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
function hull_by_name(name) =
  let(_matches = [for (hull = KL_HULLS.hulls) if (hull.name == name) hull])
  assert(len(_matches) == 1, str("No hull named ", name, " in data/hulls.json"))
  _matches[0];
function hull_magnet_positions(inner_length, inner_width, magnet_diameter = KL_BASE_INSERT_MAGNET_DIAMETER, ring_fraction = KL_BASE_INSERT_MAGNET_RING_FRACTION) =
  let(
    _hole_diameter = magnet_diameter + KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE,
    _min_offset = (_hole_diameter + 2 * KL_BASE_INSERT_CHAMFER + KL_BASE_INSERT_MIN_WALL) / 2,
    _edge_margin = _hole_diameter / 2 + 2 * KL_BASE_INSERT_CHAMFER + KL_BASE_INSERT_MIN_WALL,
    _requested = ring_fraction * [inner_length, inner_width] / 2,
    _caps = [for (size = [inner_length, inner_width])(size - KL_TOLERANCE) / 2 - _edge_margin],
    _offsets = [for (i = [0, 1]) min(max(_requested[i], _min_offset), _caps[i])]
  )
  assert(min(_caps) >= _min_offset, str("Four ", magnet_diameter, "mm magnets don't fit in a ", inner_length, "x", inner_width, "mm hull"))
  let(_warning = min(_requested) >= _min_offset ? undef : echo(str("WARNING: a ", ring_fraction, " ring fraction puts magnets on each other, widened to ", _offsets.x, " by ", _offsets.y, "mm from the centre")))
  [[_offsets.x, _offsets.y], [-_offsets.x, _offsets.y], [-_offsets.x, -_offsets.y], [_offsets.x, -_offsets.y]];
function hull_painting_handle_top_disc(inner_length, inner_width, fit_clearance = KL_HULL_PAINTING_HANDLE_TOP_FIT_CLEARANCE) =
  [([inner_length, inner_width] - [fit_clearance, fit_clearance]) / 2, INF];
module hull_painting_handle_top(inner_length, inner_width, recess = KL_HULL_INSERT_RECESS,
  magnet_diameter = KL_BASE_INSERT_MAGNET_DIAMETER, magnet_height = KL_BASE_INSERT_MAGNET_HEIGHT, magnet_ring_fraction = KL_BASE_INSERT_MAGNET_RING_FRACTION,
  fit_clearance = KL_HULL_PAINTING_HANDLE_TOP_FIT_CLEARANCE, debug_colors = false, disable_chamfer = false, anchor = BOTTOM, spin = 0, orient = UP) {

  assert(is_num(inner_length) && is_num(inner_width), "inner_length and inner_width must be measured numbers");
  _disc = hull_painting_handle_top_disc(inner_length, inner_width, fit_clearance);
  _positions = hull_magnet_positions(inner_length, inner_width, magnet_diameter, magnet_ring_fraction);
  if (recess >= KL_PAINTING_HANDLE_TOP_DISC_THICKNESS)
    echo(str("WARNING: a ", recess, "mm recess swallows the ", KL_PAINTING_HANDLE_TOP_DISC_THICKNESS, "mm disc, so its ribs reach into the hull"));

  _painting_handle_top(
    function (inset) rect(2 * (_disc[0] - [inset, inset]), rounding = KL_HULL_INSERT_ROUNDING - inset, $fn = 64),
    function (angle) superellipse_radius(_disc[0], _disc[1], angle, KL_HULL_INSERT_ROUNDING),
    _positions, magnet_diameter, magnet_height, debug_colors, disable_chamfer, anchor, spin, orient
  ) children();
}

hull_painting_handle_top(
  inner_length = inner_length > 0 ? inner_length : _hull.inner_length, inner_width = inner_width > 0 ? inner_width : _hull.inner_width,
  recess = recess, magnet_diameter = magnet_diameter, magnet_height = magnet_height,
  magnet_ring_fraction = magnet_ring_fraction > 0 ? magnet_ring_fraction : KL_BASE_INSERT_MAGNET_RING_FRACTION,
  fit_clearance = fit_clearance, debug_colors = debug_colors, disable_chamfer = disable_chamfer
) {
  if (debug_anchors) show_anchors();
}
