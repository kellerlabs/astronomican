include <BOSL2/std.scad>

/* [Hull] */
// Hull; lists the hulls measured in data/hulls.json
hull = "Martian hover tank 65x54.2";  // ["Martian hover tank 65x54.2"]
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
// Filament from data/materials.json; the insert grows by its measured shrink, "none" prints at size
material = "Bambu TPU for AMS (68D)";  // ["none", "Bambu TPU for AMS (68D)"]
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
KL_HULL_INSERT_ARROW_WIDTH = 10;
KL_HULLS = object([["hulls", [object([["name", "Martian hover tank 65x54.2"], ["measurement_note", "kit 59-20; the length leaves a gap at the shallow end, where the hull narrows"], ["inner_length", 65], ["inner_width", 54.2], ["inner_height_deep", 11.6], ["inner_height_shallow", 9.6], ["default_floor_thickness", 0.6]])]]]);
$fn = 100;
_hull = hull_by_name(hull);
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

  function _height_at(x) = _inner_height + _slope * x - _recess;

  function _outline(inset, z) = [for (point = rect(_size - 2 * [inset, inset], chamfer = _chamfer))[point.x, point.y, z]];

  function _tilted_outline(inset) = [for (point = _outline(inset, 0))[point.x, point.y, _height_at(point.x) - (_chamfer - inset)]];

  _height = _height_at(_size.x / 2);
  _vnf = skin([
    _outline(_chamfer, 0),
    if (_chamfer > 0) each [_outline(0, _chamfer), _tilted_outline(0)],
    _tilted_outline(_chamfer),
  ], slices = 0);

  if (_recess < recess)
    echo(str("WARNING: a ", recess, "mm recess leaves too little height for floor and magnet, ", _recess < 0 ? str("the insert sticks out ", -_recess, "mm below the rim") : str("reduced to ", _recess, "mm")));

  attachable(anchor = anchor, spin = spin, orient = orient, size = [_size.x, _size.y, _height]) {
    recolor(KL_BASE_INSERT_PRIMARY_COLOR)
      diff()
        down(_height / 2) vnf_polyhedron(_vnf) {
          _base_insert_markings(_positions, _hole_diameter, debug_colors);
          _hull_insert_arrow(_positions, _hole_diameter, debug_colors);
          align(BOTTOM, inside = true)
            recolor(debug_colors ? KL_MARTIAN_RED : KL_BASE_INSERT_PRIMARY_COLOR)
              move_copies(_positions)
                up(floor_thickness)
                  cyl(d = _hole_diameter, h = _height_at($pos.x) - floor_thickness, chamfer2 = -_chamfer)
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
