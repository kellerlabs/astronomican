include <BOSL2/std.scad>

/* [Bin] */
// Base size of the stored handle tops; lists the fully measured bases
base = "25";  // ["25", "32", "40", "50", "60", "80", "60x35.5", "105x70"]
// Grid units along X; 0 picks the narrowest width that holds a column of tops, or one more when that leaves less space unused
units_x = 0;  // [0:1:8]
// Grid units along Y, the same for every bin in a stack; 4 fits an A1 mini, rounds up to 160mm need 4, the 170x109 oval needs 5
units_y = 5;  // [1:1:8]
// Height units, 7mm each; 0 picks the lowest that stacks over the tops, a lower bin warns
units_z = 0;  // [0:1:20]
// Press the base size into the back wall
wall_label = true;  // [false,true]

/* [Debug Parameters] */
// Color the bin parts and the pockets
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
KL_MARTIAN_RED = "#DE4343";
// --- from base_insert.scad ---
KL_BASE_INSERT_MAGNET_HEIGHT = 2;
KL_BASE_INSERT_OVAL_SHAPE_EXPONENT = 2;
KL_BASES = object([["source", "Warhammer Event Companion v1.2, Base Size Guide (last updated June 2026)"], ["bases", [object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 25], ["outer_diameter", 24.8], ["inner_diameter", 21.38], ["inner_opening_diameter", 22.36], ["inner_height", 2.5], ["default_magnet_count", 1], ["default_floor_thickness", 0.4]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 28.5], ["outer_diameter", undef], ["inner_diameter", undef], ["inner_opening_diameter", undef], ["inner_height", undef], ["default_magnet_count", 1], ["default_floor_thickness", 0.4]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 32], ["outer_diameter", 32], ["inner_diameter", 27.26], ["inner_opening_diameter", 28.88], ["inner_height", 2.8], ["default_magnet_count", 1], ["default_floor_thickness", 0.4]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 40], ["outer_diameter", undef], ["inner_diameter", 35.25], ["inner_opening_diameter", 36.9], ["inner_height", 3.05], ["default_magnet_count", 1], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 50], ["outer_diameter", undef], ["inner_diameter", 45.2], ["inner_opening_diameter", 47.11], ["inner_height", 3.05], ["default_magnet_count", 2], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 60], ["outer_diameter", 64.4], ["inner_diameter", 59.85], ["inner_opening_diameter", 61.53], ["inner_height", 2.8], ["default_magnet_count", 3], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 80], ["outer_diameter", undef], ["inner_diameter", 74.1], ["inner_opening_diameter", 76], ["inner_height", 2.75], ["inner_nub_diameter", 6], ["inner_nub_height", 0.75], ["default_magnet_count", 3], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 90], ["outer_diameter", undef], ["inner_diameter", undef], ["inner_opening_diameter", undef], ["inner_height", undef], ["default_magnet_count", 3], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 100], ["outer_diameter", undef], ["inner_diameter", undef], ["inner_opening_diameter", undef], ["inner_height", undef], ["default_magnet_count", 3], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 120], ["outer_diameter", undef], ["inner_diameter", undef], ["inner_opening_diameter", undef], ["inner_height", undef], ["default_magnet_count", 3], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 130], ["outer_diameter", undef], ["inner_diameter", undef], ["inner_opening_diameter", undef], ["inner_height", undef], ["default_magnet_count", 3], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 160], ["outer_diameter", undef], ["inner_diameter", undef], ["inner_opening_diameter", undef], ["inner_height", undef], ["default_magnet_count", 3], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "oval"], ["length", 60], ["width", 35.5], ["outer_length", 59.5], ["outer_width", 34.6], ["inner_length", 54.62], ["inner_width", 30.16], ["inner_opening_length", 56.89], ["inner_opening_width", 31.75], ["inner_shape_exponent", 2.2], ["inner_shape_exponent_note", "fit gauge on the 60x35.5"], ["inner_height", 2.83], ["inner_nub_diameter", 5.44], ["inner_nub_height", 0.82], ["inner_grid", undef], ["inner_marks", undef], ["magnet_positions", undef], ["default_magnet_count", 2], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "oval"], ["length", 75], ["width", 42], ["outer_length", undef], ["outer_width", undef], ["inner_length", undef], ["inner_width", undef], ["inner_opening_length", undef], ["inner_opening_width", undef], ["inner_shape_exponent", 2.2], ["inner_shape_exponent_note", "assumed from the 60x35.5, unverified"], ["inner_height", undef], ["inner_nub_diameter", undef], ["inner_nub_height", undef], ["inner_grid", undef], ["inner_marks", undef], ["magnet_positions", undef], ["default_magnet_count", 2], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "oval"], ["length", 90], ["width", 52.5], ["outer_length", undef], ["outer_width", undef], ["inner_length", undef], ["inner_width", undef], ["inner_opening_length", undef], ["inner_opening_width", undef], ["inner_shape_exponent", 2.2], ["inner_shape_exponent_note", "assumed from the 60x35.5, unverified"], ["inner_height", undef], ["inner_nub_diameter", undef], ["inner_nub_height", undef], ["inner_grid", undef], ["inner_marks", undef], ["magnet_positions", undef], ["default_magnet_count", 4], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "oval"], ["length", 105], ["width", 70], ["outer_length", undef], ["outer_width", undef], ["measurement_note", "measured 105.2x70.1 outside on the base of a supreme Martian leader, kit 99120116032, whose build guide labels it 120 mm round"], ["inner_length", 99.61], ["inner_width", 64.74], ["inner_opening_length", 101.36], ["inner_opening_width", 66.43], ["inner_shape_exponent", 2.1], ["inner_shape_exponent_note", "fit gauge on the 105x70"], ["inner_height", 2.7], ["inner_nub_diameter", 5.4], ["inner_nub_height", 1.3], ["inner_nub_height_note", "assumed, unmeasured; deep enough for any nub seen so far"], ["inner_grid", object([["opening_length", 44.2], ["opening_width", 40.4], ["rib_width", 1.3], ["rib_height", 1.0]])], ["inner_marks", [object([["diameter", 8.5], ["positions", [[0, 14.7], [0, -14.7]]]]), object([["diameter", 6], ["positions", [[28.9, 14.7], [-28.9, 14.7], [-28.9, -14.7], [28.9, -14.7]]]])]], ["magnet_positions", [[28.9, 14.7], [-28.9, 14.7], [-28.9, -14.7], [28.9, -14.7]]], ["magnet_positions_note", "on the 6 mm moulded marks beside the grid"], ["default_magnet_count", 4], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "oval"], ["length", 120], ["width", 92], ["outer_length", undef], ["outer_width", undef], ["inner_length", undef], ["inner_width", undef], ["inner_opening_length", undef], ["inner_opening_width", undef], ["inner_shape_exponent", 2.2], ["inner_shape_exponent_note", "assumed from the 60x35.5, unverified"], ["inner_height", undef], ["inner_nub_diameter", undef], ["inner_nub_height", undef], ["inner_grid", undef], ["inner_marks", undef], ["magnet_positions", undef], ["default_magnet_count", 4], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "oval"], ["length", 150], ["width", 95], ["outer_length", undef], ["outer_width", undef], ["inner_length", undef], ["inner_width", undef], ["inner_opening_length", undef], ["inner_opening_width", undef], ["inner_shape_exponent", 2.2], ["inner_shape_exponent_note", "assumed from the 60x35.5, unverified"], ["inner_height", undef], ["inner_nub_diameter", undef], ["inner_nub_height", undef], ["inner_grid", undef], ["inner_marks", undef], ["magnet_positions", undef], ["default_magnet_count", 4], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "oval"], ["length", 170], ["width", 109], ["outer_length", undef], ["outer_width", undef], ["inner_length", undef], ["inner_width", undef], ["inner_opening_length", undef], ["inner_opening_width", undef], ["inner_shape_exponent", 2.2], ["inner_shape_exponent_note", "assumed from the 60x35.5, unverified"], ["inner_height", undef], ["inner_nub_diameter", undef], ["inner_nub_height", undef], ["inner_grid", undef], ["inner_marks", undef], ["magnet_positions", undef], ["default_magnet_count", 4], ["default_floor_thickness", 0.6]])]]]);
// --- from painting_handle_top.scad ---
KL_PAINTING_HANDLE_TOP_POCKET_SAG = KL_PRINTING_LAYER_HEIGHT;
KL_PAINTING_HANDLE_TOP_DISC_THICKNESS = KL_BASE_INSERT_MAGNET_HEIGHT + KL_PAINTING_HANDLE_TOP_POCKET_SAG + BASE_STRENGTH;
KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH = connector_outer_side_length;
KL_PAINTING_HANDLE_TOP_TRANSITION_SEGMENTS = 128;
KL_PAINTING_HANDLE_TOP_TRANSITION_ANGLES = let(
  _corner = atan2(KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH / 2 - KL_BASE_CHAMFER, KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH / 2),
  _corners = [for (quadrant = [0:3]) each [90 * quadrant + _corner, 90 * quadrant + 90 - _corner]]
) sort(concat([for (i = [0:KL_PAINTING_HANDLE_TOP_TRANSITION_SEGMENTS - 1]) 360 * i / KL_PAINTING_HANDLE_TOP_TRANSITION_SEGMENTS], _corners));
// --- from painting_handle_top_bin.scad ---
KL_PAINTING_HANDLE_TOP_BIN_POCKET_DEPTH = KL_PAINTING_HANDLE_TOP_DISC_THICKNESS;
KL_PAINTING_HANDLE_TOP_BIN_POCKET_CHAMFER = 1;
KL_PAINTING_HANDLE_TOP_BIN_POCKET_CLEARANCE = KL_TOLERANCE;
KL_PAINTING_HANDLE_TOP_BIN_POCKET_GAP = KL_PRINTING_LAYER_WIDTH * 3;
KL_PAINTING_HANDLE_TOP_BIN_FLOOR_THICKNESS = KL_PAINTING_HANDLE_TOP_BIN_POCKET_DEPTH + KL_PRINTING_LAYER_HEIGHT * 3;
KL_PAINTING_HANDLE_TOP_BIN_LABEL_SIZE = 5;
KL_PAINTING_HANDLE_TOP_BIN_LABEL_DEPTH = KL_PRINTING_LAYER_HEIGHT * 2;
KL_PAINTING_HANDLE_TOP_BIN_POCKET_LABEL_DEPTH = KL_PRINTING_LAYER_HEIGHT;
$fn = 100;
_disc = painting_handle_top_disc(base_by_name(base));
function kl_rounded_level(p1, p2, z, rounding = 0) = [[abs(p2.x - p1.x), abs(p2.y - p1.y)], rounding, z, (p1 + p2) / 2];
module kl_rounded_stack(levels) {
  assert(len(levels) >= 2, "kl_rounded_stack: needs at least two levels");
  _rings = [for (level = levels) path3d(move(default(level[3], [0, 0]), rect(level[0], rounding = level[1])), level[2])];
  render() for (i = [0:len(_rings) - 2])
    hull() polyhedron(points = concat(_rings[i], _rings[i + 1]), faces = [count(len(_rings[i])), count(len(_rings[i + 1]), len(_rings[i]))]);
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
function base_name(base) = base.shape == "round" ? str(base.diameter) : str(base.length, "x", base.width);
function base_by_name(name) =
  let(_matches = [for (base = KL_BASES.bases) if (base_name(base) == name) base])
  assert(len(_matches) == 1, str("No base named ", name, " in data/bases.json"))
  _matches[0];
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
function painting_handle_top_socket_radius(angle) =
  let(_half = KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH / 2, _cos = abs(cos(angle)), _sin = abs(sin(angle)))
  min(_cos > 0 ? _half / _cos : _half / _sin, _sin > 0 ? _half / _sin : _half / _cos, (2 * _half - KL_BASE_CHAMFER) / (_cos + _sin));
function painting_handle_top_transition_height(semi_axes, exponent = 2, corner_rounding = 0) =
  _painting_handle_top_transition_height(function (angle) superellipse_radius(semi_axes, exponent, angle, corner_rounding));
function _painting_handle_top_transition_height(radius_at) =
  max(0, max([for (angle = KL_PAINTING_HANDLE_TOP_TRANSITION_ANGLES) painting_handle_top_socket_radius(angle) - radius_at(angle)]));
function painting_handle_top_disc(base) =
  base.shape == "oval"
  ? [([base.inner_opening_length, base.inner_opening_width] - [KL_TOLERANCE, KL_TOLERANCE]) / 2, is_undef(base.inner_shape_exponent) ? KL_BASE_INSERT_OVAL_SHAPE_EXPONENT : base.inner_shape_exponent]
  : let(_radius = (base.inner_opening_diameter - KL_TOLERANCE) / 2)[[_radius, _radius], 2];
function painting_handle_top_height(semi_axes, exponent = 2, corner_rounding = 0) =
  KL_PAINTING_HANDLE_TOP_DISC_THICKNESS + painting_handle_top_transition_height(semi_axes, exponent, corner_rounding) + BASE_UNIT;
function _painting_handle_vnf_copies(vnf, offsets) =
  let(_count = len(vnf[0]))
  [
    [for (offset = offsets, vertex = vnf[0]) vertex + offset],
    [for (i = idx(offsets), face = vnf[1])[for (index = face) index + i * _count]],
  ];
function painting_handle_top_bin_pitch(pocket_axes) =
  [for (axis = [0, 1]) 2 * max(pocket_axes[axis] + KL_PAINTING_HANDLE_TOP_BIN_POCKET_CLEARANCE + KL_PAINTING_HANDLE_TOP_BIN_POCKET_CHAMFER,
    KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH / 2) + KL_PAINTING_HANDLE_TOP_BIN_POCKET_GAP];
function painting_handle_top_bin_magnet_rule(counts) =
  min(counts) == 0 ? "none"
  : counts.x >= 2 && counts.y >= 2 ? "perimeter"
  : counts.y >= 2 ? "front_back"
  : counts.x >= 2 ? "sides"
  : "none";
function painting_handle_top_bin_layout(semi_axes, units_x, units_y, exponent = 2) =
  let(_collision = painting_handle_top_bin_side_collision(semi_axes, units_x, units_y, exponent))
  is_undef(_collision) ? _painting_handle_top_bin_rule_layout(semi_axes, units_x, units_y, exponent) : _collision[0];
function painting_handle_top_bin_side_collision(semi_axes, units_x, units_y, exponent = 2) =
  let(
    _layout = _painting_handle_top_bin_rule_layout(semi_axes, units_x, units_y, exponent),
    _front_back_islands = [for (island = _painting_handle_top_bin_islands("front_back", units_x, units_y)) island[0]],
    _front_back = _painting_handle_top_bin_place(semi_axes, exponent, units_x, units_y, "front_back", _front_back_islands)
  )
  !in_list(_layout[3], ["perimeter", "sides"]) || _front_back[0] * _front_back[1] <= _layout[0] * _layout[1] ? undef
  : let(
    _pitch = painting_handle_top_bin_pitch(_front_back[2] ? [semi_axes.y, semi_axes.x] : semi_axes),
    _overlaps = [for (island = _painting_handle_top_bin_islands(_layout[3], units_x, units_y)) if (island[1][0] || island[1][1]) let(
      _offset = [for (a = [0, 1]) _painting_handle_top_bin_offset(island[0][a], _front_back[a], _pitch[a])]
    ) if (_painting_handle_top_bin_arm_hits(island, _offset))
      min([for (a = [0, 1]) KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH / 2 + KL_GRIDFINITY_ISLAND_SIZE / 2 + island[2][a] / 2 - _offset[a]])]
  )
  assert(len(_overlaps) > 0, "front and back magnets keep more tops only where left and right ones hit arms")
  [concat(_front_back, "front_back"), _layout, max(_overlaps)];
function _painting_handle_top_bin_rule_layout(semi_axes, units_x, units_y, exponent) =
  let(
    _options = ["perimeter", "front_back", "sides", "corners", "none"],
    _place = function (option, rule_islands) _painting_handle_top_bin_place(semi_axes, exponent, units_x, units_y, option, rule_islands),
    _full = _place("none", []),
    _rule = painting_handle_top_bin_magnet_rule([_full[0], _full[1]]),
    _rule_islands = [for (island = _painting_handle_top_bin_islands(_rule, units_x, units_y)) island[0]],
    _higher = min(_full[0], _full[1]) == 0 ? [] : [for (i = [0:1:search([_rule], _options)[0] - 1]) _options[i]],
    _upgrades = [for (option = _higher) let(_layout = _place(option, _rule_islands)) if (_layout[0] * _layout[1] == _full[0] * _full[1]) concat(_layout, option)]
  )
  len(_upgrades) > 0 ? _upgrades[0] : concat(_place(_rule, _rule_islands), _rule);
function _painting_handle_top_bin_islands(option, units_x, units_y) =
  option == "none" ? [] : let(_walls = bin_top_magnet_walls(option)) top_magnet_islands_layout(units_x, units_y, _walls[0], _walls[1], _walls[2], between = _walls[3]);
function _painting_handle_top_bin_place(semi_axes, exponent, units_x, units_y, option, rule_islands) =
  let(
    _inside = bin_outline(units_x, units_y) - 2 * [KL_GRIDFINITY_BIN_WALL_THICKNESS, KL_GRIDFINITY_BIN_WALL_THICKNESS],
    _islands = _painting_handle_top_bin_islands(option, units_x, units_y),

    _corner_axis = option == "sides" ? 0 : 1,
    _fit = function (axes) let(_pitch = painting_handle_top_bin_pitch(axes))
    _painting_handle_top_bin_clear([for (axis = [0, 1]) max(0, floor((_inside[axis] + KL_PAINTING_HANDLE_TOP_BIN_POCKET_GAP) / _pitch[axis]))], _pitch, axes, exponent, _islands, _corner_axis, rule_islands),
    _straight = _fit(semi_axes),
    _turned = _fit([semi_axes.y, semi_axes.x])
  )
  _turned.x * _turned.y > _straight.x * _straight.y ? [_turned.x, _turned.y, true] : [_straight.x, _straight.y, false];
function _painting_handle_top_bin_offset(coordinate, count, pitch) =
  let(_index = max(0, min(count - 1, round(coordinate / pitch + (count - 1) / 2))))
  abs(coordinate - (_index - (count - 1) / 2) * pitch);
function _painting_handle_top_bin_arm_hits(island, offset) =
  let(_reach = [for (a = [0, 1]) KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH / 2 + KL_GRIDFINITY_ISLAND_SIZE / 2 + island[2][a] / 2 + KL_PAINTING_HANDLE_TOP_BIN_POCKET_GAP])
  offset.x < _reach.x && offset.y < _reach.y;
function _painting_handle_top_bin_disc_hits(island, offset, semi_axes, exponent) =
  let(_corner = [for (a = [0, 1]) max(0, offset[a] - KL_GRIDFINITY_ISLAND_SIZE / 2 - island[2][a] / 2) / (semi_axes[a] + KL_PAINTING_HANDLE_TOP_BIN_POCKET_CLEARANCE + KL_PAINTING_HANDLE_TOP_BIN_POCKET_GAP)])
  pow(_corner.x, exponent) + pow(_corner.y, exponent) < 1;
function _painting_handle_top_bin_clear(counts, pitch, semi_axes, exponent, islands, corner_axis, rule_islands) =
  min(counts) == 0 ? counts :
  let(_axes = [for (island = islands) let(
    _offset = [for (a = [0, 1]) _painting_handle_top_bin_offset(island[0][a], counts[a], pitch[a])],
    _rule_island = len([for (position = rule_islands) if (position == island[0]) position]) > 0,
    _side = island[1][0] || island[1][1],
    _row = island[1][2] || island[1][3]
  ) if (_painting_handle_top_bin_arm_hits(island, _offset) || (!_rule_island && _painting_handle_top_bin_disc_hits(island, _offset, semi_axes, exponent)))
    _side && _row ? corner_axis : _row ? 1 : 0])
  len(_axes) == 0 ? counts : _painting_handle_top_bin_clear(counts - [in_list(0, _axes) ? 1 : 0, in_list(1, _axes) ? 1 : 0], pitch, semi_axes, exponent, islands, corner_axis, rule_islands);
function painting_handle_top_bin_width(semi_axes, units_y, exponent = 2) =
  let(_narrowest = [for (units = [1:10]) let(_layout = painting_handle_top_bin_layout(semi_axes, units, units_y, exponent)) if (_layout[0] * _layout[1] >= 1) units])
  assert(len(_narrowest) > 0, "This handle top doesn't fit a bin of that depth up to 10 units wide")
  _painting_handle_top_bin_unused_x(semi_axes, _narrowest[0] + 1, units_y, exponent) < _painting_handle_top_bin_unused_x(semi_axes, _narrowest[0], units_y, exponent)
  ? _narrowest[0] + 1 : _narrowest[0];
function _painting_handle_top_bin_unused_x(semi_axes, units_x, units_y, exponent) =
  let(
    _layout = painting_handle_top_bin_layout(semi_axes, units_x, units_y, exponent),
    _pitch = painting_handle_top_bin_pitch(_layout[2] ? [semi_axes.y, semi_axes.x] : semi_axes)
  )
  bin_outline(units_x, units_y).x - 2 * KL_GRIDFINITY_BIN_WALL_THICKNESS - max(0, _layout[0] * _pitch.x - KL_PAINTING_HANDLE_TOP_BIN_POCKET_GAP);
function painting_handle_top_bin_height(semi_axes, exponent = 2, corner_rounding = 0) =
  let(_room = painting_handle_top_height(semi_axes, exponent, corner_rounding) - KL_PAINTING_HANDLE_TOP_BIN_POCKET_DEPTH + KL_GRIDFINITY_STACKING_CLEARANCE)
  ceil((BB_HEIGHT + KL_PAINTING_HANDLE_TOP_BIN_FLOOR_THICKNESS + _room) / KL_GRIDFINITY_HEIGHT_UNIT);
function painting_handle_top_bin_min_size(semi_axes, units_x, units_y, exponent = 2) =
  let(_fits = [for (depth = [units_y:max(units_y, 10)], width = [units_x:max(units_x, 10)])
    let(_layout = painting_handle_top_bin_layout(semi_axes, width, depth, exponent)) if (_layout[0] * _layout[1] >= 1)[width, depth]])
  len(_fits) > 0 ? _fits[0] : undef;
module painting_handle_top_bin(semi_axes, exponent = 2, label, units_x = 0, units_y = 5, units_z = 0, wall_label = true, corner_rounding = 0, debug_colors = false, anchor = BOTTOM, spin = 0, orient = UP) {
  assert(is_string(label), "label names the base size, such as 25 or 60x35.5");
  _min_size = painting_handle_top_bin_min_size(semi_axes, max(units_x, 1), units_y, exponent);
  assert(!is_undef(_min_size), str("A ", label, " handle top doesn't fit a bin up to 10x10 units"));
  _units_y = _min_size.y;
  _units_x = units_x > 0 ? _min_size.x : painting_handle_top_bin_width(semi_axes, _units_y, exponent);
  if (_units_y > units_y)
    echo(str("WARNING: a ", label, " handle top needs ", _units_y, " units of depth, deepened from ", units_y));
  if (units_x > 0 && _units_x > units_x)
    echo(str("WARNING: a ", label, " handle top needs ", _units_x, " units of width, widened from ", units_x));
  _layout = painting_handle_top_bin_layout(semi_axes, _units_x, _units_y, exponent);
  _pocket_axes = (_layout[2] ? [semi_axes.y, semi_axes.x] : semi_axes) + [KL_PAINTING_HANDLE_TOP_BIN_POCKET_CLEARANCE, KL_PAINTING_HANDLE_TOP_BIN_POCKET_CLEARANCE];
  _pitch = painting_handle_top_bin_pitch(_layout[2] ? [semi_axes.y, semi_axes.x] : semi_axes);
  _min_units_z = painting_handle_top_bin_height(semi_axes, exponent, corner_rounding);

  _lowest_units_z = floor((BB_HEIGHT + KL_PAINTING_HANDLE_TOP_BIN_FLOOR_THICKNESS) / KL_GRIDFINITY_HEIGHT_UNIT) + 1;
  _units_z = max(units_z > 0 ? units_z : _min_units_z, _lowest_units_z);
  if (units_z > 0 && units_z < _lowest_units_z)
    echo(str("WARNING: a handle top bin needs ", _lowest_units_z, " height units for its floor, raised from ", units_z));
  if (_units_z < _min_units_z)
    echo(str("WARNING: a ", label, " handle top bin needs ", _min_units_z, " height units to stack over its tops, built with ", _units_z));
  _cut_color = debug_colors ? KL_MARTIAN_RED : KL_GRIDFINITY_BIN_PRIMARY_COLOR;

  _collision = painting_handle_top_bin_side_collision(semi_axes, _units_x, _units_y, exponent);
  if (!is_undef(_collision))
    echo(str("INFO: left and right magnets ", _collision[2] > 0 ? str("overlap the arms by ", round(_collision[2] * 100) / 100, "mm") : str("come within ", round(-_collision[2] * 100) / 100, "mm of the arms"),
      " and keep ", _collision[1][0] * _collision[1][1], " tops; front and back magnets keep ", _collision[0][0] * _collision[0][1]));
  echo(str("Handle top bin ", label, ": ", _units_x, "x", _units_y, "x", _units_z, " units, ", _layout[0] * _layout[1], " tops, ", _layout[3], " top magnets"));

  diff()
    bin(_units_x, _units_y, _units_z, floor_thickness = KL_PAINTING_HANDLE_TOP_BIN_FLOOR_THICKNESS, magnet_holes = true, top_magnets = _layout[3],
      debug_colors = debug_colors, anchor = anchor, spin = spin, orient = orient) {
      position("inside_bottom") up(KL_EPSILON)
        tag("remove") recolor(_cut_color)
          _painting_handle_top_bin_pockets([_layout[0], _layout[1]], _pitch, _pocket_axes, exponent, corner_rounding, label, _layout[2], anchor = TOP);
      if (wall_label)
        position(BACK) tag("remove") recolor(_cut_color)
          text3d(label, h = KL_PAINTING_HANDLE_TOP_BIN_LABEL_DEPTH + KL_EPSILON, size = KL_PAINTING_HANDLE_TOP_BIN_LABEL_SIZE, atype = "ycenter", anchor = TOP, spin = 180,
            orient = BACK);
      children();
    }
}
function _painting_handle_top_bin_pocket_vnf(pocket_axes, exponent, corner_rounding = 0) =
  let(
    _depth = KL_PAINTING_HANDLE_TOP_BIN_POCKET_DEPTH + KL_EPSILON,

    $fn = segs(max(pocket_axes) + KL_PAINTING_HANDLE_TOP_BIN_POCKET_CHAMFER),
    _path = function (outset) let(_axes = pocket_axes + [outset, outset])
    exponent == INF ? ccw_polygon(rect(2 * _axes, rounding = corner_rounding + KL_PAINTING_HANDLE_TOP_BIN_POCKET_CLEARANCE + outset)) : superellipse(_axes, exponent),
    _outline = _path(0),
    _mouth = _path(KL_PAINTING_HANDLE_TOP_BIN_POCKET_CHAMFER)
  )
  vnf_vertex_array([path3d(_outline, -_depth / 2), path3d(_outline, _depth / 2 - KL_PAINTING_HANDLE_TOP_BIN_POCKET_CHAMFER), path3d(_mouth, _depth / 2)], caps = true, col_wrap = true, reverse = true);
module _painting_handle_top_bin_pockets(counts, pitch, pocket_axes, exponent, corner_rounding, label, rotated, anchor = CENTER, spin = 0, orient = UP) {
  _depth = KL_PAINTING_HANDLE_TOP_BIN_POCKET_DEPTH + KL_EPSILON;
  _pocket = _painting_handle_top_bin_pocket_vnf(pocket_axes, exponent, corner_rounding);
  _centers = [for (x = [0:counts.x - 1], y = [0:counts.y - 1])[(x - (counts.x - 1) / 2) * pitch.x, (y - (counts.y - 1) / 2) * pitch.y, 0]];
  attachable(anchor, spin, orient, size = [(counts.x - 1) * pitch.x + 2 * pocket_axes.x, (counts.y - 1) * pitch.y + 2 * pocket_axes.y, _depth]) {
    vnf_polyhedron(_painting_handle_vnf_copies(_pocket, _centers)) {
      render() for (center = _centers)
        move(center + [0, 0, -_depth / 2 - KL_PAINTING_HANDLE_TOP_BIN_POCKET_LABEL_DEPTH]) zrot(rotated ? 90 : 0)
          linear_extrude(KL_PAINTING_HANDLE_TOP_BIN_POCKET_LABEL_DEPTH + KL_EPSILON)
            text(label, size = KL_PAINTING_HANDLE_TOP_BIN_LABEL_SIZE, halign = "center", valign = "center");
    }
    children();
  }
}

painting_handle_top_bin(_disc[0], _disc[1], label = base, units_x = units_x, units_y = units_y, units_z = units_z, wall_label = wall_label, debug_colors = debug_colors) {
  if (debug_anchors) show_anchors();
}
