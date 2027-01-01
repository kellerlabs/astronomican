include <BOSL2/std.scad>

/* [Hull] */
// Hull; lists the hulls measured in data/hulls.json
hull = "Martian hover tank 65x54";  // ["Martian hover tank 65x54"]
// Measured inner length in mm, from the shallow to the deep end; 0 takes the value from data/hulls.json
inner_length = 0;
// Measured inner width in mm; 0 takes the value from data/hulls.json
inner_width = 0;
// Measured depth from the rim to the hull floor at the deep end in mm; 0 takes the value from data/hulls.json
inner_height_deep = 0;
// Measured depth from the rim to the hull floor at the shallow end in mm; 0 takes the value from data/hulls.json
inner_height_shallow = 0;
// Distance from the hull's rim up to the insert in mm, room for mating parts to reach into the hull
recess = 2;  // [0:0.2:5]
// Filament from data/materials.json; the insert grows by its measured shrink. "none" fits this thick block, which shrinks far less than a flat base insert
material = "none";  // ["none", "Bambu TPU for AMS (68D)"]
// Shrink of another filament in percent, measured on a test print; 0 takes the material's value
shrink_percent = 0;  // [0:0.05:3]

/* [Magnets] */
// Magnet diameter in mm
magnet_diameter = 6;
// Magnet height in mm
magnet_height = 2;
// Magnet rectangle as a fraction of the inner length and width; 0 takes the shared default of 2/3, mating parts need the same value
magnet_ring_fraction = 0;  // [0:0.05:1]
// Material between magnet and tray in mm, thicker means weaker pull; 0 takes the hull default from data/hulls.json
floor_thickness = 0;  // [0:0.2:1.2]

/* [Debug Parameters] */
// Color the magnet shafts and grooves
debug_colors = false;  // [false,true]
// Show the BOSL2 anchors
debug_anchors = false;  // [false,true]
// Drop the chamfers for easier measuring
disable_chamfer = false;  // [false,true]

/* [Hidden] */
// --- from kl_cuboid.scad ---
KL_CUBOID_SIDES = [FRONT, RIGHT, BACK, LEFT];
KL_CUBOID_VERTICAL_EDGES = [FRONT + RIGHT, RIGHT + BACK, BACK + LEFT, LEFT + FRONT];
KL_CUBOID_CHAMFER_EDGES = [for (face = [TOP, BOTTOM]) each concat([face], [for (side = KL_CUBOID_SIDES) face + side])];
// --- from constants.scad ---
KL_TOLERANCE = 0.2;
KL_EPSILON = 0.01;
KL_PRINTING_LAYER_HEIGHT = 0.2;
KL_PRINTING_LAYER_WIDTH = 0.4;
KL_MARTIAN_RED = "#DE4343";
KL_SCORCHED_EARTH = "#333333";
// --- from base_insert.scad ---
KL_BASE_INSERT_PRIMARY_COLOR = KL_SCORCHED_EARTH;
KL_BASE_INSERT_MAGNET_DIAMETER = 6;
KL_BASE_INSERT_MAGNET_HEIGHT = 2;
KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE = 0.5;
KL_BASE_INSERT_MAGNET_RING_FRACTION = 2 / 3;
KL_BASE_INSERT_FLOOR_THICKNESS = KL_PRINTING_LAYER_HEIGHT * 2;
KL_BASE_INSERT_MIN_WALL = KL_PRINTING_LAYER_WIDTH * 3;
KL_BASE_INSERT_CHAMFER = KL_PRINTING_LAYER_HEIGHT * 2;
KL_BASE_INSERT_MARKING_WIDTH = 1;
KL_BASE_INSERT_MARKING_GAP = 1;
KL_BASE_INSERT_MARKING_DEPTH = KL_PRINTING_LAYER_HEIGHT * 2;
KL_MATERIALS = object([["materials", [object([["name", "Bambu TPU for AMS (68D)"], ["shrink", 0.01], ["shrink_note", "insert outlines printed 1.00% under size on the 80 round, 0.94% and 1.23% on the 105x70 length and width"]])]]]);
// --- from hull_insert.scad ---
KL_HULL_INSERT_RECESS = 2;
KL_HULL_INSERT_ROUNDING = 2;
KL_HULL_INSERT_ARROW_WIDTH = 10;
KL_HULLS = object([["hulls", [object([["name", "Martian hover tank 65x54"], ["measurement_note", "kit 59-20; the length leaves a gap at the shallow end, where the hull narrows; the walls are 54.1 apart at the narrowest; the outer width includes the guns at the sides, the outer height the antennas"], ["inner_length", 65], ["inner_width", 54], ["inner_height_deep", 11.6], ["inner_height_shallow", 9.6], ["default_floor_thickness", 0.6], ["outer_width", 115], ["outer_length", 160], ["outer_height", 72], ["deep_end_overhang", 23.88]])]]]);
$fn = 100;
_hull = hull_by_name(hull);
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
function material_shrink(name) =
  name == "none" ? 0 :
  let(_matches = [for (material = KL_MATERIALS.materials) if (material.name == name) material])
  assert(len(_matches) == 1, str("No material named ", name, " in data/materials.json"))
  _matches[0].shrink;
module _base_insert_markings(positions, hole_diameter, debug_colors) {
  _inner_radius = hole_diameter / 2 + KL_BASE_INSERT_MARKING_GAP;
  _depth = KL_BASE_INSERT_MARKING_DEPTH + KL_EPSILON;
  align(BOTTOM, inside = true, shiftout = KL_EPSILON)
    recolor(debug_colors ? KL_MARTIAN_RED : KL_BASE_INSERT_PRIMARY_COLOR) {
      move_copies(positions)
        tube(ir = _inner_radius, wall = KL_BASE_INSERT_MARKING_WIDTH, h = _depth);
      for (position = positions)
        let(_length = norm(position) - _inner_radius - KL_BASE_INSERT_MARKING_WIDTH / 2)
          if (len(positions) > 1 && _length > 0)
            move_copies([position / norm(position) * _length / 2])
              zrot(atan2(position.y, position.x)) cuboid([_length, KL_BASE_INSERT_MARKING_WIDTH, _depth]);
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
module hull_insert(inner_length, inner_width, inner_height_deep, inner_height_shallow, recess = KL_HULL_INSERT_RECESS,
  magnet_diameter = KL_BASE_INSERT_MAGNET_DIAMETER, magnet_height = KL_BASE_INSERT_MAGNET_HEIGHT, magnet_ring_fraction = KL_BASE_INSERT_MAGNET_RING_FRACTION,
  floor_thickness = KL_BASE_INSERT_FLOOR_THICKNESS, fit_clearance = KL_TOLERANCE, material_shrink = 0,
  debug_colors = false, disable_chamfer = false, anchor = BOTTOM, spin = 0, orient = UP) {

  assert(is_num(inner_length) && is_num(inner_width), "inner_length and inner_width must be measured numbers");
  assert(is_num(inner_height_deep) && is_num(inner_height_shallow), "inner_height_deep and inner_height_shallow must be measured numbers");
  assert(inner_height_deep >= inner_height_shallow, "inner_height_deep must not be smaller than inner_height_shallow");
  assert(is_num(material_shrink) && material_shrink >= 0 && material_shrink < 1, "material_shrink must be a fraction from 0 to below 1");

  _size = ([inner_length, inner_width] - [fit_clearance, fit_clearance]) / (1 - material_shrink);
  _slope = (inner_height_deep - inner_height_shallow) / inner_length;
  _hole_diameter = magnet_diameter + KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE;
  _chamfer = disable_chamfer ? 0 : KL_BASE_INSERT_CHAMFER;
  _positions = hull_magnet_positions(inner_length, inner_width, magnet_diameter, magnet_ring_fraction);
  _inner_height = (inner_height_deep + inner_height_shallow) / 2;

  _max_recess = _inner_height - _slope * (_positions[0].x + _hole_diameter / 2) - floor_thickness - magnet_height;
  _recess = min(recess, _max_recess);

  _centre_height = _inner_height - _recess;
  _height = _centre_height + _slope * _size.x / 2;

  if (_recess < recess)
    echo(str("WARNING: a ", recess, "mm recess leaves too little height for floor and magnet, ", _recess < 0 ? str("the insert sticks out ", -_recess, "mm below the rim") : str("reduced to ", _recess, "mm")));

  attachable(anchor = anchor, spin = spin, orient = orient, size = [_size.x, _size.y, _height]) {
    recolor(KL_BASE_INSERT_PRIMARY_COLOR)
      diff()
        kl_cuboid([_size.x, _size.y, _height], rounding = KL_HULL_INSERT_ROUNDING, chamfer = _chamfer, chamfer_edges = [BOTTOM]) {
          _base_insert_markings(_positions, _hole_diameter, debug_colors);
          _hull_insert_arrow(_positions, _hole_diameter, debug_colors);

          align(BOTTOM, inside = true)
            tag_diff("remove", "hull")
              cuboid([_size.x + 2, _size.y + 2, 2 * _height])
                tag("hull") position(BOTTOM) up(_centre_height) skew(szx = _slope)
                  kl_cuboid([_size.x, _size.y, 3 * _height], rounding = KL_HULL_INSERT_ROUNDING, chamfer = _chamfer, chamfer_edges = [TOP], anchor = TOP);
          align(BOTTOM, inside = true)
            recolor(debug_colors ? KL_MARTIAN_RED : KL_BASE_INSERT_PRIMARY_COLOR)
              move_copies(_positions)
                up(floor_thickness)
                  cyl(d = _hole_diameter, h = _centre_height + _slope * $pos.x - floor_thickness, chamfer2 = -_chamfer)
                    attach(TOP, BOTTOM, overlap = KL_EPSILON) cyl(d = _hole_diameter + 2 * _chamfer, h = _height);
        }
    children();
  }
}
module _hull_insert_arrow(positions, hole_diameter, debug_colors) {
  _circle_radius = hole_diameter / 2 + KL_BASE_INSERT_MARKING_GAP + KL_BASE_INSERT_MARKING_WIDTH;
  _width = min(KL_HULL_INSERT_ARROW_WIDTH, 2 * (positions[0].y - _circle_radius - KL_BASE_INSERT_MARKING_GAP));
  if (_width > 0)
    align(BOTTOM, inside = true, shiftout = KL_EPSILON)
      recolor(debug_colors ? KL_MARTIAN_RED : KL_BASE_INSERT_PRIMARY_COLOR)
        right(positions[0].x) regular_prism(3, side = _width, h = KL_BASE_INSERT_MARKING_DEPTH + KL_EPSILON);
}

hull_insert(
  inner_length = inner_length > 0 ? inner_length : _hull.inner_length, inner_width = inner_width > 0 ? inner_width : _hull.inner_width,
  inner_height_deep = inner_height_deep > 0 ? inner_height_deep : _hull.inner_height_deep,
  inner_height_shallow = inner_height_shallow > 0 ? inner_height_shallow : _hull.inner_height_shallow,
  recess = recess, magnet_diameter = magnet_diameter, magnet_height = magnet_height,
  magnet_ring_fraction = magnet_ring_fraction > 0 ? magnet_ring_fraction : KL_BASE_INSERT_MAGNET_RING_FRACTION,
  floor_thickness = floor_thickness > 0 ? floor_thickness : _hull.default_floor_thickness,
  material_shrink = shrink_percent > 0 ? shrink_percent / 100 : material_shrink(material),
  debug_colors = debug_colors, disable_chamfer = disable_chamfer
) {
  if (debug_anchors) show_anchors();
}
