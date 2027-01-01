include <BOSL2/std.scad>

/* [Base] */
// Base: diameter for round bases, length x width for ovals, all in mm; lists the fully measured bases
base = "25";  // ["25", "32", "40", "50", "60", "80", "60x35.5", "105x70"]
// Round bases only: measured inner diameter at the deep end in mm; 0 takes the value from data/bases.json
inner_diameter = 0;
// Round bases only: measured inner diameter at the open rim in mm; 0 takes the value from data/bases.json, a cylinder if unmeasured
inner_opening_diameter = 0;
// Measured inner height in mm; 0 takes the value from data/bases.json
inner_height = 0;
// Filament from data/materials.json; the insert grows by its measured shrink, "none" prints at size
material = "Bambu TPU for AMS (68D)";  // ["none", "Bambu TPU for AMS (68D)"]
// Shrink of another filament in percent, measured on a test print; 0 takes the material's value
shrink_percent = 0;  // [0:0.05:3]

/* [Magnets] */
// Every magnet setting must match the handle top, or the magnets miss each other
// Number of magnets; ovals take 2 or 4, other counts fall back with a warning; 0 takes the base default from data/bases.json
magnet_count = 0;  // [0:1:8]
// Magnet diameter in mm
magnet_diameter = 6;
// Magnet height in mm
magnet_height = 2;
// Ring radius as a fraction of the inner radius; 0 takes the shared default of 2/3, mating parts need the same value
magnet_ring_fraction = 0;  // [0:0.05:1]
// Material between magnet and tray in mm, thicker means weaker pull; 0 takes the base default from data/bases.json
floor_thickness = 0;  // [0:0.2:1.2]

/* [Debug Parameters] */
// Color the magnet pockets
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
KL_BASE_INSERT_NUB_CLEARANCE = KL_TOLERANCE;
KL_BASE_INSERT_GRID_CLEARANCE = KL_TOLERANCE;
KL_BASE_INSERT_MARK_CLEARANCE = KL_TOLERANCE;
KL_BASE_INSERT_MARK_RECESS_DEPTH = KL_PRINTING_LAYER_HEIGHT * 2;
KL_BASE_INSERT_OVAL_SHAPE_EXPONENT = 2;
KL_BASE_INSERT_LABEL_SIZE = 5;
KL_BASE_INSERT_LABEL_DEPTH = KL_PRINTING_LAYER_HEIGHT * 2;
KL_BASES = object([["source", "Warhammer Event Companion v1.2, Base Size Guide (last updated June 2026)"], ["bases", [object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 25], ["outer_diameter", 24.8], ["inner_diameter", 21.38], ["inner_opening_diameter", 22.36], ["inner_height", 2.5], ["default_magnet_count", 1], ["default_floor_thickness", 0.4]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 28.5], ["outer_diameter", undef], ["inner_diameter", undef], ["inner_opening_diameter", undef], ["inner_height", undef], ["default_magnet_count", 1], ["default_floor_thickness", 0.4]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 32], ["outer_diameter", 32], ["inner_diameter", 27.26], ["inner_opening_diameter", 28.88], ["inner_height", 2.8], ["default_magnet_count", 1], ["default_floor_thickness", 0.4]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 40], ["outer_diameter", undef], ["inner_diameter", 35.25], ["inner_opening_diameter", 36.9], ["inner_height", 3.05], ["default_magnet_count", 1], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 50], ["outer_diameter", undef], ["inner_diameter", 45.2], ["inner_opening_diameter", 47.11], ["inner_height", 3.05], ["default_magnet_count", 2], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 60], ["outer_diameter", 64.4], ["inner_diameter", 59.85], ["inner_opening_diameter", 61.53], ["inner_height", 2.8], ["default_magnet_count", 3], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 80], ["outer_diameter", undef], ["inner_diameter", 74.1], ["inner_opening_diameter", 76], ["inner_height", 2.75], ["inner_nub_diameter", 6], ["inner_nub_height", 0.75], ["default_magnet_count", 3], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 90], ["outer_diameter", undef], ["inner_diameter", undef], ["inner_opening_diameter", undef], ["inner_height", undef], ["default_magnet_count", 3], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 100], ["outer_diameter", undef], ["inner_diameter", undef], ["inner_opening_diameter", undef], ["inner_height", undef], ["default_magnet_count", 3], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 120], ["outer_diameter", undef], ["inner_diameter", undef], ["inner_opening_diameter", undef], ["inner_height", undef], ["default_magnet_count", 3], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 130], ["outer_diameter", undef], ["inner_diameter", undef], ["inner_opening_diameter", undef], ["inner_height", undef], ["default_magnet_count", 3], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 160], ["outer_diameter", undef], ["inner_diameter", undef], ["inner_opening_diameter", undef], ["inner_height", undef], ["default_magnet_count", 3], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "oval"], ["length", 60], ["width", 35.5], ["outer_length", 59.5], ["outer_width", 34.6], ["inner_length", 54.62], ["inner_width", 30.16], ["inner_opening_length", 56.89], ["inner_opening_width", 31.75], ["inner_shape_exponent", 2.2], ["inner_shape_exponent_note", "fit gauge on the 60x35.5"], ["inner_height", 2.83], ["inner_nub_diameter", 5.44], ["inner_nub_height", 0.82], ["inner_grid", undef], ["inner_marks", undef], ["magnet_positions", undef], ["default_magnet_count", 2], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "oval"], ["length", 75], ["width", 42], ["outer_length", undef], ["outer_width", undef], ["inner_length", undef], ["inner_width", undef], ["inner_opening_length", undef], ["inner_opening_width", undef], ["inner_shape_exponent", 2.2], ["inner_shape_exponent_note", "assumed from the 60x35.5, unverified"], ["inner_height", undef], ["inner_nub_diameter", undef], ["inner_nub_height", undef], ["inner_grid", undef], ["inner_marks", undef], ["magnet_positions", undef], ["default_magnet_count", 2], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "oval"], ["length", 90], ["width", 52.5], ["outer_length", undef], ["outer_width", undef], ["inner_length", undef], ["inner_width", undef], ["inner_opening_length", undef], ["inner_opening_width", undef], ["inner_shape_exponent", 2.2], ["inner_shape_exponent_note", "assumed from the 60x35.5, unverified"], ["inner_height", undef], ["inner_nub_diameter", undef], ["inner_nub_height", undef], ["inner_grid", undef], ["inner_marks", undef], ["magnet_positions", undef], ["default_magnet_count", 4], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "oval"], ["length", 105], ["width", 70], ["outer_length", undef], ["outer_width", undef], ["measurement_note", "measured 105.2x70.1 outside on the base of a supreme Martian leader, kit 99120116032, whose build guide labels it 120 mm round"], ["inner_length", 99.61], ["inner_width", 64.74], ["inner_opening_length", 101.36], ["inner_opening_width", 66.43], ["inner_shape_exponent", 2.1], ["inner_shape_exponent_note", "fit gauge on the 105x70"], ["inner_height", 2.7], ["inner_nub_diameter", 5.4], ["inner_nub_height", 1.3], ["inner_nub_height_note", "assumed, unmeasured; deep enough for any nub seen so far"], ["inner_grid", object([["opening_length", 44.2], ["opening_width", 40.4], ["rib_width", 1.3], ["rib_height", 1.0]])], ["inner_marks", [object([["diameter", 8.5], ["positions", [[0, 14.7], [0, -14.7]]]]), object([["diameter", 6], ["positions", [[28.9, 14.7], [-28.9, 14.7], [-28.9, -14.7], [28.9, -14.7]]]])]], ["magnet_positions", [[28.9, 14.7], [-28.9, 14.7], [-28.9, -14.7], [28.9, -14.7]]], ["magnet_positions_note", "on the 6 mm moulded marks beside the grid"], ["default_magnet_count", 4], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "oval"], ["length", 120], ["width", 92], ["outer_length", undef], ["outer_width", undef], ["inner_length", undef], ["inner_width", undef], ["inner_opening_length", undef], ["inner_opening_width", undef], ["inner_shape_exponent", 2.2], ["inner_shape_exponent_note", "assumed from the 60x35.5, unverified"], ["inner_height", undef], ["inner_nub_diameter", undef], ["inner_nub_height", undef], ["inner_grid", undef], ["inner_marks", undef], ["magnet_positions", undef], ["default_magnet_count", 4], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "oval"], ["length", 150], ["width", 95], ["outer_length", undef], ["outer_width", undef], ["inner_length", undef], ["inner_width", undef], ["inner_opening_length", undef], ["inner_opening_width", undef], ["inner_shape_exponent", 2.2], ["inner_shape_exponent_note", "assumed from the 60x35.5, unverified"], ["inner_height", undef], ["inner_nub_diameter", undef], ["inner_nub_height", undef], ["inner_grid", undef], ["inner_marks", undef], ["magnet_positions", undef], ["default_magnet_count", 4], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "oval"], ["length", 170], ["width", 109], ["outer_length", undef], ["outer_width", undef], ["inner_length", undef], ["inner_width", undef], ["inner_opening_length", undef], ["inner_opening_width", undef], ["inner_shape_exponent", 2.2], ["inner_shape_exponent_note", "assumed from the 60x35.5, unverified"], ["inner_height", undef], ["inner_nub_diameter", undef], ["inner_nub_height", undef], ["inner_grid", undef], ["inner_marks", undef], ["magnet_positions", undef], ["default_magnet_count", 4], ["default_floor_thickness", 0.6]])]]]);
KL_MATERIALS = object([["materials", [object([["name", "Bambu TPU for AMS (68D)"], ["shrink", 0.01], ["shrink_note", "insert outlines printed 1.00% under size on the 80 round, 0.94% and 1.23% on the 105x70 length and width"]])]]]);
$fn = 100;
_base = base_by_name(base);
_material_shrink = shrink_percent > 0 ? shrink_percent / 100 : material_shrink(material);
_magnet_count = magnet_count > 0 ? magnet_count : _base.default_magnet_count;
_magnet_ring_fraction = magnet_ring_fraction > 0 ? magnet_ring_fraction : KL_BASE_INSERT_MAGNET_RING_FRACTION;
_floor_thickness = floor_thickness > 0 ? floor_thickness : _base.default_floor_thickness;
_inner_height = inner_height > 0 ? inner_height : _base.inner_height;
function material_shrink(name) =
  name == "none" ? 0 :
  let(_matches = [for (material = KL_MATERIALS.materials) if (material.name == name) material])
  assert(len(_matches) == 1, str("No material named ", name, " in data/materials.json"))
  _matches[0].shrink;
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
module base_insert(inner_diameter, inner_height, inner_opening_diameter = undef, magnet_count = 1,
  magnet_diameter = KL_BASE_INSERT_MAGNET_DIAMETER, magnet_height = KL_BASE_INSERT_MAGNET_HEIGHT,
  magnet_ring_radius = undef, magnet_ring_fraction = KL_BASE_INSERT_MAGNET_RING_FRACTION,
  floor_thickness = KL_BASE_INSERT_FLOOR_THICKNESS, inner_nub_diameter = undef, inner_nub_height = undef,
  fit_clearance = KL_TOLERANCE, material_shrink = 0,
  debug_colors = false, disable_chamfer = false, anchor = BOTTOM, spin = 0, orient = UP) {

  assert(is_num(inner_diameter) && is_num(inner_height), "inner_diameter and inner_height must be measured numbers");
  assert(is_int(magnet_count) && magnet_count >= 1, "magnet_count must be a positive integer");

  assert(is_num(material_shrink) && material_shrink >= 0 && material_shrink < 1, "material_shrink must be a fraction from 0 to below 1");
  _top_diameter = (inner_diameter - fit_clearance) / (1 - material_shrink);
  _bottom_diameter = ((is_undef(inner_opening_diameter) ? inner_diameter : inner_opening_diameter) - fit_clearance) / (1 - material_shrink);
  _height = max(inner_height, floor_thickness + magnet_height);
  _protrusion = _height - inner_height;
  _hole_diameter = magnet_diameter + KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE;
  _hole_depth = _height - floor_thickness;
  _chamfer = disable_chamfer ? 0 : KL_BASE_INSERT_CHAMFER;
  _nub = !is_undef(inner_nub_diameter) && !is_undef(inner_nub_height);
  _layout = magnet_layout(inner_diameter, magnet_count, magnet_diameter, magnet_ring_radius, magnet_ring_fraction, _nub ? inner_nub_diameter : undef);
  _magnet_count = _layout[0];
  _ring_radius = _layout[1];
  _positions = magnet_positions(_magnet_count, _ring_radius);
  _requested_count = _nub && magnet_count == 1 ? 2 : magnet_count;
  if (_nub) magnet_layout_nub_warnings(inner_diameter, magnet_count, magnet_diameter, magnet_ring_radius, magnet_ring_fraction, inner_nub_diameter);

  assert(_bottom_diameter >= _top_diameter, "inner_opening_diameter must not be smaller than inner_diameter");
  assert(_magnet_count >= 1, str("A ", inner_diameter, "mm hollow is too small for a ", magnet_diameter, "mm magnet"));
  if (_requested_count > _magnet_count)
    echo(str("WARNING: a ", inner_diameter, "mm hollow fits at most ", _magnet_count, " magnets of ", magnet_diameter, "mm on a ", _ring_radius, "mm ring, rendering ", _magnet_count, " instead of ", _requested_count));
  if (_protrusion > 0)
    echo(str("WARNING: floor and magnet need ", _height, "mm, the insert sticks out ", _protrusion, "mm below the base rim"));

  attachable(anchor = anchor, spin = spin, orient = orient, d1 = _bottom_diameter, d2 = _top_diameter, h = _height) {
    recolor(KL_BASE_INSERT_PRIMARY_COLOR)
      diff()
        up(_protrusion / 2)
          cyl(d1 = _bottom_diameter, d2 = _top_diameter, h = inner_height, chamfer1 = _protrusion > 0 ? 0 : _chamfer, chamfer2 = _chamfer) {
            if (_protrusion > 0)
              attach(BOTTOM, TOP) cyl(d = _bottom_diameter, h = _protrusion, chamfer1 = min(_chamfer, _protrusion))
                _base_insert_markings(_positions, _hole_diameter, debug_colors);
            else
              _base_insert_markings(_positions, _hole_diameter, debug_colors);
            _base_insert_pockets(_positions, _hole_diameter, _hole_depth, _chamfer, debug_colors);
            _base_insert_nub_recess(inner_nub_diameter, inner_nub_height, _height - floor_thickness, _positions, _hole_diameter, _chamfer, debug_colors);
          }
    children();
  }
}
module oval_base_insert(inner_length, inner_width, inner_height, inner_opening_length = undef, inner_opening_width = undef,
  shape_exponent = KL_BASE_INSERT_OVAL_SHAPE_EXPONENT, magnet_count = 2,
  magnet_diameter = KL_BASE_INSERT_MAGNET_DIAMETER, magnet_height = KL_BASE_INSERT_MAGNET_HEIGHT, magnet_ring_fraction = KL_BASE_INSERT_MAGNET_RING_FRACTION,
  floor_thickness = KL_BASE_INSERT_FLOOR_THICKNESS, inner_nub_diameter = undef, inner_nub_height = undef,
  magnet_positions = undef, inner_grid = undef, inner_marks = undef,
  fit_clearance = KL_TOLERANCE, material_shrink = 0, label = undef,
  debug_colors = false, disable_chamfer = false, anchor = BOTTOM, spin = 0, orient = UP) {

  assert(is_num(shape_exponent) && shape_exponent >= 2, "shape_exponent must be 2 (ellipse) or more");
  assert(is_num(inner_length) && is_num(inner_width) && is_num(inner_height), "inner_length, inner_width and inner_height must be measured numbers");

  assert(is_num(material_shrink) && material_shrink >= 0 && material_shrink < 1, "material_shrink must be a fraction from 0 to below 1");
  _top_semi_axes = ([inner_length, inner_width] - [fit_clearance, fit_clearance]) / (2 * (1 - material_shrink));
  _bottom_semi_axes = ([is_undef(inner_opening_length) ? inner_length : inner_opening_length, is_undef(inner_opening_width) ? inner_width : inner_opening_width] - [fit_clearance, fit_clearance]) / (2 * (1 - material_shrink));
  _height = max(inner_height, floor_thickness + magnet_height);
  _protrusion = _height - inner_height;
  _hole_diameter = magnet_diameter + KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE;
  _hole_depth = _height - floor_thickness;
  _chamfer = disable_chamfer ? 0 : KL_BASE_INSERT_CHAMFER;
  _bottom_chamfer = _protrusion > 0 ? min(_chamfer, _protrusion) : _chamfer;
  _positions = oval_base_magnet_positions(inner_length, inner_width, magnet_count, magnet_diameter, magnet_ring_fraction, magnet_positions,
    is_undef(inner_nub_height) ? undef : inner_nub_diameter);
  _chamfer_axes = [_chamfer, _chamfer];
  _label_offset = KL_BASE_INSERT_LABEL_SIZE;
  _bottom_chamfer_axes = [_bottom_chamfer, _bottom_chamfer];

  function _semi_axes_at(z) = _bottom_semi_axes + (_top_semi_axes - _bottom_semi_axes) * (z - _protrusion) / inner_height;

  _levels = [
    [0, _bottom_semi_axes - _bottom_chamfer_axes],
    if (_bottom_chamfer > 0)[_bottom_chamfer, _bottom_chamfer <= _protrusion ? _bottom_semi_axes : _semi_axes_at(_bottom_chamfer)],
    if (_protrusion > _bottom_chamfer)[_protrusion, _bottom_semi_axes],
    if (_chamfer > 0)[_height - _chamfer, _semi_axes_at(_height - _chamfer)],
    [_height, _top_semi_axes - _chamfer_axes],
  ];
  _vnf = skin([for (level = _levels) superellipse(level[1], shape_exponent)], z = [for (level = _levels) level[0] - _height / 2], slices = 0);

  assert(_bottom_semi_axes.x >= _top_semi_axes.x && _bottom_semi_axes.y >= _top_semi_axes.y, "The opening must not be smaller than the deep end");
  if (_protrusion > 0)
    echo(str("WARNING: floor and magnet need ", _height, "mm, the insert sticks out ", _protrusion, "mm below the base rim"));

  attachable(anchor = anchor, spin = spin, orient = orient, vnf = _vnf) {
    recolor(KL_BASE_INSERT_PRIMARY_COLOR)
      diff()
        vnf_polyhedron(_vnf) {
          _base_insert_markings(_positions, _hole_diameter, debug_colors);
          _base_insert_pockets(_positions, _hole_diameter, _hole_depth, _chamfer, debug_colors);
          _base_insert_nub_recess(inner_nub_diameter, inner_nub_height, _hole_depth, _positions, _hole_diameter, _chamfer, debug_colors);
          _base_insert_grid_grooves(inner_grid, 2 * _bottom_semi_axes.x, _hole_depth, _positions, _hole_diameter, _chamfer, debug_colors);
          _base_insert_mark_recesses(inner_marks, _positions, _hole_diameter, _chamfer, debug_colors);
          if (!is_undef(label))
            align(BOTTOM, inside = true, shiftout = KL_EPSILON)
              recolor(debug_colors ? KL_MARTIAN_RED : KL_BASE_INSERT_PRIMARY_COLOR)
                fwd(_label_offset) text3d(label, h = KL_BASE_INSERT_LABEL_DEPTH + KL_EPSILON, size = KL_BASE_INSERT_LABEL_SIZE, atype = "ycenter", anchor = CENTER, spin = 180, orient = DOWN);
        }
    children();
  }
}
module _base_insert_pockets(positions, hole_diameter, depth, chamfer, debug_colors) {
  align(TOP, inside = true, shiftout = KL_EPSILON)
    move_copies(positions)
      recolor(debug_colors ? KL_MARTIAN_RED : KL_BASE_INSERT_PRIMARY_COLOR)
        cyl(d = hole_diameter, h = depth + KL_EPSILON, chamfer2 = -chamfer);
}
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
module _base_insert_grid_grooves(grid, span, max_depth, positions, hole_diameter, chamfer, debug_colors) {
  if (!is_undef(grid)) {
    _width = grid.rib_width + 2 * KL_BASE_INSERT_GRID_CLEARANCE;
    _depth = grid.rib_height + KL_BASE_INSERT_GRID_CLEARANCE;
    _rib_offsets = [grid.opening_length + grid.rib_width, grid.opening_width + grid.rib_width] / 2;
    _clear = hole_diameter / 2 + 2 * chamfer + _width / 2;
    assert(_depth < max_depth, str("A ", grid.rib_height, "mm grid leaves no floor under its grooves"));
    for (position = positions)
      assert(abs(abs(position.x) - _rib_offsets.x) >= _clear && abs(abs(position.y) - _rib_offsets.y) >= _clear, str("The magnet at ", position, " sits under a grid rib"));
    align(TOP, inside = true, shiftout = KL_EPSILON)
      recolor(debug_colors ? KL_MARTIAN_RED : KL_BASE_INSERT_PRIMARY_COLOR) {
        ycopies(spacing = 2 * _rib_offsets.y, n = 2) cuboid([span + 2, _width, _depth + KL_EPSILON], chamfer = -chamfer, edges = TOP);
        xcopies(spacing = 2 * _rib_offsets.x, n = 2) cuboid([_width, span + 2, _depth + KL_EPSILON], chamfer = -chamfer, edges = TOP);
      }
  }
}
module _base_insert_mark_recesses(marks, positions, hole_diameter, chamfer, debug_colors) {
  if (!is_undef(marks)) {
    for (group = marks, mark = group.positions, position = positions)
      assert(norm(mark - position) < KL_EPSILON || norm(mark - position) >= (group.diameter + 2 * KL_BASE_INSERT_MARK_CLEARANCE + hole_diameter) / 2 + 2 * chamfer, str("The mark at ", mark, " overlaps the magnet at ", position));
    align(TOP, inside = true, shiftout = KL_EPSILON)
      recolor(debug_colors ? KL_MARTIAN_RED : KL_BASE_INSERT_PRIMARY_COLOR)
        for (group = marks)
          move_copies(group.positions) cyl(d = group.diameter + 2 * KL_BASE_INSERT_MARK_CLEARANCE, h = KL_BASE_INSERT_MARK_RECESS_DEPTH + KL_EPSILON, chamfer2 = -chamfer);
  }
}
module _base_insert_nub_recess(nub_diameter, nub_height, max_depth, positions, hole_diameter, chamfer, debug_colors) {
  if (!is_undef(nub_diameter) && !is_undef(nub_height)) {
    _depth = nub_height + KL_BASE_INSERT_NUB_CLEARANCE;
    _clear_radius = nub_diameter / 2 + KL_BASE_INSERT_NUB_CLEARANCE + hole_diameter / 2;
    assert(min([for (position = positions) norm(position)]) >= _clear_radius, "A magnet sits under the nub, use more magnets so they move onto a ring");
    assert(_depth < max_depth, str("A ", nub_height, "mm nub leaves no floor under its recess"));
    align(TOP, inside = true, shiftout = KL_EPSILON)
      recolor(debug_colors ? KL_MARTIAN_RED : KL_BASE_INSERT_PRIMARY_COLOR)
        cyl(d = nub_diameter + 2 * KL_BASE_INSERT_NUB_CLEARANCE, h = _depth + KL_EPSILON, chamfer2 = -chamfer);
  }
}

if (_base.shape == "oval")
  oval_base_insert(
    inner_length = _base.inner_length, inner_width = _base.inner_width, inner_height = _inner_height,
    inner_opening_length = _base.inner_opening_length, inner_opening_width = _base.inner_opening_width,
    shape_exponent = is_undef(_base.inner_shape_exponent) ? KL_BASE_INSERT_OVAL_SHAPE_EXPONENT : _base.inner_shape_exponent,
    magnet_count = _magnet_count, magnet_diameter = magnet_diameter, magnet_height = magnet_height, magnet_ring_fraction = _magnet_ring_fraction,
    floor_thickness = _floor_thickness, inner_nub_diameter = _base.inner_nub_diameter, inner_nub_height = _base.inner_nub_height,
    magnet_positions = _base.magnet_positions, inner_grid = _base.inner_grid, inner_marks = _base.inner_marks,
    material_shrink = _material_shrink, debug_colors = debug_colors, disable_chamfer = disable_chamfer
  ) {
    if (debug_anchors) show_anchors();
  }
else
  base_insert(
    inner_diameter = inner_diameter > 0 ? inner_diameter : _base.inner_diameter, inner_height = _inner_height,
    inner_opening_diameter = inner_opening_diameter > 0 ? inner_opening_diameter : _base.inner_opening_diameter,
    magnet_count = _magnet_count, magnet_diameter = magnet_diameter, magnet_height = magnet_height, magnet_ring_fraction = _magnet_ring_fraction,
    floor_thickness = _floor_thickness, inner_nub_diameter = _base.inner_nub_diameter, inner_nub_height = _base.inner_nub_height,
    material_shrink = _material_shrink, debug_colors = debug_colors, disable_chamfer = disable_chamfer
  ) {
    if (debug_anchors) show_anchors();
  }
