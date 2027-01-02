include <BOSL2/std.scad>

/* [General] */
// assembly shows everything put together. Switch to print before you export.
part = "assembly";  // [assembly, print, tray, wall, support, lockpins, label]
// Tallest model of the unit in mm, base included
model_height = 50;  // [20:1:250]
// Room between the tallest model and the handle in mm, for fingers and for lifting a model off its magnets
height_clearance = 20;  // [15:1:80]
// Largest depth in 42mm units, crates end at 7. The tray gets wider when the models need more.
units_y_max = 5;  // [2:1:9]

// Show blocks in place of models and weapons in the previews of assembly and tray. They never get exported.
show_models = true;  // [false,true]

/* [Round bases, 25 mm] */
// Number of models
count_25 = 0;  // [0:1:40]
// Space around each base in mm, also to the sides of the tray. Between two neighbours the larger value counts, 0 puts them base to base. Raise it when weapons or arms need more room than turning the models gives.
clearance_25 = 2;  // [0:0.5:60]

/* [Round bases, 32 mm] */
// Number of models
count_32 = 0;  // [0:1:40]
// Space around each base in mm
clearance_32 = 2;  // [0:0.5:60]

/* [Round bases, 60 mm] */
// Number of models
count_60 = 0;  // [0:1:20]
// Space around each base in mm
clearance_60 = 2;  // [0:0.5:60]

/* [Oval bases, 60x35.5 mm] */
// Number of models
count_60x35 = 0;  // [0:1:20]
// Space around each base in mm
clearance_60x35 = 2;  // [0:0.5:60]

/* [Oval bases, 105x70 mm] */
// Number of models
count_105x70 = 0;  // [0:1:20]
// Space around each base in mm
clearance_105x70 = 2;  // [0:0.5:60]

/* [Weapons on tips] */
// Number of weapons with their magnet inside a cuff, such as arms
count_tips = 0;  // [0:1:40]
// Space around each weapon in mm, between two neighbours the larger value counts
clearance_tips = 2;  // [0:0.5:60]
// Width of a weapon in mm. Turn parts that stick out further into a gap.
tip_weapon_width = 14;  // [5:0.5:60]
// Magnet on the tip, diameter x height in mm
tip_magnet = "3x2";  // [2x1, 3x1, 3x2]
// Straight neck below the tip in mm, reaches past armour around the weapon's magnet
tip_neck_length = 8;  // [0:0.5:20]

/* [Weapons on pedestals] */
// Number of weapons with their magnet on a flat spot
count_pedestals = 0;  // [0:1:40]
// Space around each weapon in mm, between two neighbours the larger value counts
clearance_pedestals = 2;  // [0:0.5:60]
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

/* [Tray] */
// How deep a base sinks into the tray in mm
recess_depth = 1.6;  // [0.4:0.2:2.4]
// Pockets for 6x2mm magnets in the feet. Four in the corners let go easily when you lift the tray.
grid_magnets = "corners";  // [corners, all, none]

/* [Label] */
// Name of the unit, on a sleeve on top of the handle. Leave it empty for a handle without a label.
label_text = "";
label_font = "Orbitron";  // [Orbitron, Source Code Pro]
// Shrinks to 5 when the text is too long for the handle. Letters that still don't fit are cut off, see the console.
label_text_size = 8;  // [5:0.5:9.5]

/* [Debug Parameters] */
// Color the parts
debug_colors = false;  // [false,true]
// Show the BOSL2 anchors
debug_anchors = false;  // [false,true]
// Drop the chamfers
disable_chamfer = false;  // [false,true]

/* [Hidden] */
// --- from constants.scad ---
HR_EPSILON = 0.01;
KL_TOLERANCE = 0.2;
PRINTING_LAYER_WIDTH = 0.4;
PRINTING_LAYER_HEIGHT = 0.2;
BASE_UNIT = 15;
BASE_STRENGTH = 2;
KL_BASE_CHAMFER = 1;
LOCKPIN_HOLE_CHAMFER = 0.8;
LOCKPIN_HOLE_SIDE_LENGTH = 4;
LOCKPIN_HOLE_SIDE_LENGTH_DIMENSION = [LOCKPIN_HOLE_SIDE_LENGTH, LOCKPIN_HOLE_SIDE_LENGTH];
LP_GRIP_STANDARD = 0;
LP_GRIP_EXTENDED = 1;
LP_GRIP_NO_GRIP = 2;
LP_NECK_EXT_NONE = 0;
LP_NECK_EXT_NECK = 1;
LP_NECK_EXT_BOTH = 2;
LP_NECK_EXT_TAIL = 3;
LP_NECK_EXTENSION_UNIT = BASE_STRENGTH + KL_TOLERANCE / 2;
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
// --- from support.scad ---
HR_CORE_SUPPORT_PRIMARY_COLOR = HR_CHARCOAL;
HR_CORE_SUPPORT_SECONDARY_COLOR = HR_YELLOW;
// --- from lockpin.scad ---
lockpin_chamfer = PRINTING_LAYER_WIDTH;
lockpin_width_outer = LOCKPIN_HOLE_SIDE_LENGTH;
lockpin_width_inner = LOCKPIN_HOLE_SIDE_LENGTH + PRINTING_LAYER_WIDTH * 2;
lockpin_height = lockpin_width_outer - KL_TOLERANCE;
lockpin_prismoid_length = (BASE_UNIT - BASE_STRENGTH) / 2;
lockpin_endpart_length = BASE_STRENGTH + BASE_STRENGTH / 2 + KL_TOLERANCE;
grip_width = lockpin_width_outer + BASE_STRENGTH * 2;
grip_thickness_inner = PRINTING_LAYER_WIDTH * 2;
grip_thickness_outer = BASE_STRENGTH / 2;
grip_distance = BASE_STRENGTH / 2;
grip_base_length = grip_thickness_inner + grip_thickness_outer + grip_distance + lockpin_chamfer + KL_TOLERANCE / 2;
HR_CORE_LOCKPIN_PRIMARY_COLOR = HR_YELLOW;
HR_CORE_LOCKPIN_TENSION_HOLE_STRENGTH_REGULAR = 4;
// --- from constants.scad ---
GRIDFINITY_BASE_UNIT = 42;
BINBASE_SUBTRACTOR = 0.5;
KL_GRIDFINITY_HEIGHT_UNIT = 7;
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
KL_BASE_INSERT_MAGNET_RING_FRACTION = 2 / 3;
KL_BASE_INSERT_MIN_WALL = KL_PRINTING_LAYER_WIDTH * 3;
KL_BASE_INSERT_CHAMFER = KL_PRINTING_LAYER_HEIGHT * 2;
KL_BASE_INSERT_NUB_CLEARANCE = KL_TOLERANCE;
KL_BASE_INSERT_OVAL_SHAPE_EXPONENT = 2;
KL_BASES = object([["source", "Warhammer Event Companion v1.2, Base Size Guide (last updated June 2026)"], ["bases", [object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 25], ["outer_diameter", 24.8], ["inner_diameter", 21.38], ["inner_opening_diameter", 22.36], ["inner_height", 2.5], ["default_magnet_count", 1], ["default_floor_thickness", 0.4]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 28.5], ["outer_diameter", undef], ["inner_diameter", undef], ["inner_opening_diameter", undef], ["inner_height", undef], ["default_magnet_count", 1], ["default_floor_thickness", 0.4]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 32], ["outer_diameter", 32], ["inner_diameter", 27.26], ["inner_opening_diameter", 28.88], ["inner_height", 2.8], ["default_magnet_count", 1], ["default_floor_thickness", 0.4]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 40], ["outer_diameter", undef], ["inner_diameter", 35.25], ["inner_opening_diameter", 36.9], ["inner_height", 3.05], ["default_magnet_count", 1], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 50], ["outer_diameter", undef], ["inner_diameter", 45.2], ["inner_opening_diameter", 47.11], ["inner_height", 3.05], ["default_magnet_count", 2], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 60], ["outer_diameter", 64.4], ["inner_diameter", 59.85], ["inner_opening_diameter", 61.53], ["inner_height", 2.8], ["default_magnet_count", 3], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 80], ["outer_diameter", undef], ["inner_diameter", 74.1], ["inner_opening_diameter", 76], ["inner_height", 2.75], ["inner_nub_diameter", 6], ["inner_nub_height", 0.75], ["default_magnet_count", 3], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 90], ["outer_diameter", undef], ["inner_diameter", undef], ["inner_opening_diameter", undef], ["inner_height", undef], ["default_magnet_count", 3], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 100], ["outer_diameter", undef], ["inner_diameter", undef], ["inner_opening_diameter", undef], ["inner_height", undef], ["default_magnet_count", 3], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 120], ["outer_diameter", undef], ["inner_diameter", undef], ["inner_opening_diameter", undef], ["inner_height", undef], ["default_magnet_count", 3], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 130], ["outer_diameter", undef], ["inner_diameter", undef], ["inner_opening_diameter", undef], ["inner_height", undef], ["default_magnet_count", 3], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "round"], ["diameter", 160], ["outer_diameter", undef], ["inner_diameter", undef], ["inner_opening_diameter", undef], ["inner_height", undef], ["default_magnet_count", 3], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "oval"], ["length", 60], ["width", 35.5], ["outer_length", 59.5], ["outer_width", 34.6], ["inner_length", 54.62], ["inner_width", 30.16], ["inner_opening_length", 56.89], ["inner_opening_width", 31.75], ["inner_shape_exponent", 2.2], ["inner_shape_exponent_note", "fit gauge on the 60x35.5"], ["inner_height", 2.83], ["inner_nub_diameter", 5.44], ["inner_nub_height", 0.82], ["inner_grid", undef], ["inner_marks", undef], ["magnet_positions", undef], ["default_magnet_count", 2], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "oval"], ["length", 75], ["width", 42], ["outer_length", undef], ["outer_width", undef], ["inner_length", undef], ["inner_width", undef], ["inner_opening_length", undef], ["inner_opening_width", undef], ["inner_shape_exponent", 2.2], ["inner_shape_exponent_note", "assumed from the 60x35.5, unverified"], ["inner_height", undef], ["inner_nub_diameter", undef], ["inner_nub_height", undef], ["inner_grid", undef], ["inner_marks", undef], ["magnet_positions", undef], ["default_magnet_count", 2], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "oval"], ["length", 90], ["width", 52.5], ["outer_length", undef], ["outer_width", undef], ["inner_length", undef], ["inner_width", undef], ["inner_opening_length", undef], ["inner_opening_width", undef], ["inner_shape_exponent", 2.2], ["inner_shape_exponent_note", "assumed from the 60x35.5, unverified"], ["inner_height", undef], ["inner_nub_diameter", undef], ["inner_nub_height", undef], ["inner_grid", undef], ["inner_marks", undef], ["magnet_positions", undef], ["default_magnet_count", 4], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "oval"], ["length", 105], ["width", 70], ["outer_length", 104.06], ["outer_width", 69.1], ["measurement_note", "measured on the base of a supreme Martian leader, kit 99120116032, whose build guide labels it 120 mm round"], ["inner_length", 99.61], ["inner_width", 64.74], ["inner_opening_length", 101.36], ["inner_opening_width", 66.43], ["inner_shape_exponent", 2.1], ["inner_shape_exponent_note", "fit gauge on the 105x70"], ["inner_height", 2.7], ["inner_nub_diameter", 5.4], ["inner_nub_height", 1.3], ["inner_nub_height_note", "assumed, unmeasured; deep enough for any nub seen so far"], ["inner_grid", object([["opening_length", 44.2], ["opening_width", 40.4], ["rib_width", 1.3], ["rib_height", 1.0]])], ["inner_marks", [object([["diameter", 8.5], ["positions", [[0, 14.7], [0, -14.7]]]]), object([["diameter", 6], ["positions", [[28.9, 14.7], [-28.9, 14.7], [-28.9, -14.7], [28.9, -14.7]]]])]], ["magnet_positions", [[28.9, 14.7], [-28.9, 14.7], [-28.9, -14.7], [28.9, -14.7]]], ["magnet_positions_note", "on the 6 mm moulded marks beside the grid"], ["default_magnet_count", 4], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "oval"], ["length", 120], ["width", 92], ["outer_length", undef], ["outer_width", undef], ["inner_length", undef], ["inner_width", undef], ["inner_opening_length", undef], ["inner_opening_width", undef], ["inner_shape_exponent", 2.2], ["inner_shape_exponent_note", "assumed from the 60x35.5, unverified"], ["inner_height", undef], ["inner_nub_diameter", undef], ["inner_nub_height", undef], ["inner_grid", undef], ["inner_marks", undef], ["magnet_positions", undef], ["default_magnet_count", 4], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "oval"], ["length", 150], ["width", 95], ["outer_length", undef], ["outer_width", undef], ["inner_length", undef], ["inner_width", undef], ["inner_opening_length", undef], ["inner_opening_width", undef], ["inner_shape_exponent", 2.2], ["inner_shape_exponent_note", "assumed from the 60x35.5, unverified"], ["inner_height", undef], ["inner_nub_diameter", undef], ["inner_nub_height", undef], ["inner_grid", undef], ["inner_marks", undef], ["magnet_positions", undef], ["default_magnet_count", 4], ["default_floor_thickness", 0.6]]), object([["type", "Citadel compatible"], ["shape", "oval"], ["length", 170], ["width", 109], ["outer_length", undef], ["outer_width", undef], ["inner_length", undef], ["inner_width", undef], ["inner_opening_length", undef], ["inner_opening_width", undef], ["inner_shape_exponent", 2.2], ["inner_shape_exponent_note", "assumed from the 60x35.5, unverified"], ["inner_height", undef], ["inner_nub_diameter", undef], ["inner_nub_height", undef], ["inner_grid", undef], ["inner_marks", undef], ["magnet_positions", undef], ["default_magnet_count", 4], ["default_floor_thickness", 0.6]])]]]);
// --- from painting_handle_fine_tip.scad ---
KL_PAINTING_HANDLE_FINE_TIP_NECK_RIM = KL_PRINTING_LAYER_WIDTH * 3;
KL_PAINTING_HANDLE_FINE_TIP_TIP_RIM = KL_PRINTING_LAYER_WIDTH;
KL_PAINTING_HANDLE_FINE_TIP_NECK_LENGTH = 8;
KL_PAINTING_HANDLE_FINE_TIP_MAGNETS = [["2x1", [2, 1]], ["3x1", [3, 1]], ["3x2", [3, 2]]];
// --- from kl_fonts.scad ---
KL_FONT_HEADING = "Orbitron:style=Black";
KL_FONT_BODY = "Source Code Pro:style=Medium";
// --- from sleeve.scad ---
HR_SLEEVE_PRIMARY_COLOR = HR_YELLOW;
HR_SLEEVE_WIDTH = BASE_UNIT + 2 * BASE_STRENGTH + KL_TOLERANCE;
HR_SLEEVE_DEPTH = BASE_UNIT + BASE_STRENGTH + KL_TOLERANCE / 2;
// --- from label.scad ---
KL_ARMY_TRAY_LABEL_COLOR = KL_MARTIAN_RED;
KL_ARMY_TRAY_LABEL_TEXT_COLOR = KL_IVORY_WHITE;
KL_ARMY_TRAY_LABEL_TEXT_SIZE = 8;
KL_ARMY_TRAY_LABEL_TEXT_SIZE_MIN = 5;
KL_ARMY_TRAY_LABEL_TEXT_SIZE_MAX = 9.5;
KL_ARMY_TRAY_LABEL_TEXT_DEPTH = KL_PRINTING_LAYER_HEIGHT * 5;
KL_ARMY_TRAY_LABEL_MARGIN = KL_BASE_CHAMFER + 1;
KL_ARMY_TRAY_LABEL_FN = 24;
// --- from army_tray.scad ---
KL_ARMY_TRAY_PRIMARY_COLOR = KL_SCORCHED_EARTH;
KL_ARMY_TRAY_WALL_COLOR = KL_MARTIAN_RED;
KL_ARMY_TRAY_PIN_COLOR = KL_IVORY_WHITE;
KL_ARMY_TRAY_CLEARANCE = 2;
KL_ARMY_TRAY_HEIGHT_CLEARANCE = 20;
KL_ARMY_TRAY_RECESS_CLEARANCE = 0.25;
KL_ARMY_TRAY_RECESS_DEPTH = 1.6;
KL_ARMY_TRAY_RECESS_WALL = 1.2;
KL_ARMY_TRAY_MAGNET_DEPTH = KL_BASE_INSERT_MAGNET_HEIGHT + KL_PRINTING_LAYER_HEIGHT;
KL_ARMY_TRAY_GRID_MAGNET_DEPTH = 2 + KL_PRINTING_LAYER_HEIGHT * 2;
KL_ARMY_TRAY_DECK = KL_PRINTING_LAYER_HEIGHT * 3;
KL_ARMY_TRAY_FLOOR_CHAMFER = KL_PRINTING_LAYER_HEIGHT * 2;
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
KL_ARMY_TRAY_WALL_STRENGTH = 1.2;
KL_ARMY_TRAY_WALL_GAP = 0.1;
KL_ARMY_TRAY_WALL_CHAMFER = 2.2;
KL_ARMY_TRAY_EDGE_ROUNDING = 1;
KL_ARMY_TRAY_BEND_ROUNDING = 3;
KL_ARMY_TRAY_END_CHAMFER = KL_PRINTING_LAYER_HEIGHT * 3;
KL_ARMY_TRAY_MOUTH_CHAMFER = KL_PRINTING_LAYER_HEIGHT * 4;
KL_ARMY_TRAY_BOTTOM_CHAMFER = KL_PRINTING_LAYER_HEIGHT * 2;
KL_ARMY_TRAY_SOCKET_INSIDE = BASE_UNIT + KL_TOLERANCE;
KL_ARMY_TRAY_SOCKET_SIZE = KL_ARMY_TRAY_SOCKET_INSIDE + 2 * BASE_STRENGTH;
KL_ARMY_TRAY_PIN_INSET = 12.7;
KL_ARMY_TRAY_PIN_WALL = 2;
KL_ARMY_TRAY_PIN_Y = KL_ARMY_TRAY_WALL_STRENGTH + KL_ARMY_TRAY_WALL_GAP + KL_ARMY_TRAY_PIN_WALL + LOCKPIN_HOLE_SIDE_LENGTH / 2;
KL_ARMY_TRAY_PIN_Z = 4.3;
KL_ARMY_TRAY_ANCHOR_DEPTH = KL_ARMY_TRAY_PIN_Y + LOCKPIN_HOLE_SIDE_LENGTH / 2 + KL_ARMY_TRAY_PIN_WALL;
KL_ARMY_TRAY_ANCHOR_HEIGHT = KL_ARMY_TRAY_PIN_Z + LOCKPIN_HOLE_SIDE_LENGTH / 2 + KL_ARMY_TRAY_PIN_WALL;
KL_ARMY_TRAY_WALL_RETURN = KL_ARMY_TRAY_ANCHOR_DEPTH - KL_ARMY_TRAY_WALL_GAP;
KL_ARMY_TRAY_SLEEVE_INSIDE = KL_ARMY_TRAY_ANCHOR_HEIGHT + KL_TOLERANCE;
KL_ARMY_TRAY_STIFFENER = 2;
KL_ARMY_TRAY_GRIP_DEPTH = KL_ARMY_TRAY_PIN_INSET - BASE_UNIT / 2 - KL_ARMY_TRAY_WALL_GAP - BASE_STRENGTH;
KL_ARMY_TRAY_GRIP_HEIGHT = KL_ARMY_TRAY_PIN_Z + LOCKPIN_HOLE_SIDE_LENGTH / 2 + 15;
KL_ARMY_TRAY_SIDE_MIN = 5;
KL_ARMY_TRAY_HANDLE_RETURN = KL_ARMY_TRAY_WALL_STRENGTH + (BASE_UNIT - LOCKPIN_HOLE_SIDE_LENGTH) / 2 - 1;
KL_ARMY_TRAY_END_MIN = KL_ARMY_TRAY_ANCHOR_DEPTH + KL_ARMY_TRAY_RECESS_CLEARANCE + 0.1;
KL_ARMY_TRAY_END_SPARE = 1;
KL_ARMY_TRAY_HANDLE_STEP = 3;
KL_ARMY_TRAY_HANDLE_HOLES = ["A", "B", "C"];
KL_ARMY_TRAY_HANDLE_PAIRS = [[0, 0], [0, 1], [0, 2], [1, 2], [2, 2]];
KL_ARMY_TRAY_HANDLE_PLAY = (_army_tray_inside(1) % KL_ARMY_TRAY_HANDLE_STEP) / 2;
KL_ARMY_TRAY_HANDLE_Y = KL_ARMY_TRAY_WALL_STRENGTH + KL_ARMY_TRAY_HANDLE_PLAY + BASE_UNIT / 2;
KL_ARMY_TRAY_SOCKET_END = 4;
KL_ARMY_TRAY_SOCKET_DEPTH = KL_ARMY_TRAY_HANDLE_Y + 2 * KL_ARMY_TRAY_HANDLE_STEP + LOCKPIN_HOLE_SIDE_LENGTH / 2 + KL_ARMY_TRAY_SOCKET_END;
KL_ARMY_TRAY_FONT = "Liberation Sans:style=Bold";
KL_ARMY_TRAY_TEXT_DEPTH = KL_PRINTING_LAYER_HEIGHT * 2;
KL_ARMY_TRAY_TEXT_FN = 24;
KL_ARMY_TRAY_LETTER_SIZE = 3.5;
KL_ARMY_TRAY_MARK_SIZE = 6;
KL_ARMY_TRAY_MARK_Z = 5;
KL_ARMY_TRAY_TABLE_TEXT_SIZE = 4;
KL_ARMY_TRAY_TABLE_SIZE = [31, 51];
KL_ARMY_TRAY_TABLE_DEPTH_MAX = 9;
KL_ARMY_TRAY_PRINT_PIN_SPACING = [12, 28];
KL_ARMY_TRAY_UNITS_X_MAX = 7;
KL_ARMY_TRAY_UNITS_Y_MIN = 2;
// --- from army_tray_parts.scad ---
KL_ARMY_TRAY_PRINT_GAP = 5;
$fn = 100;

groups = [
  army_tray_group(round_base(25), count_25, clearance_25),
  army_tray_group(round_base(32), count_32, clearance_32),
  army_tray_group(round_base(60), count_60, clearance_60),
  army_tray_group(oval_base(60, 35.5), count_60x35, clearance_60x35),
  army_tray_group(oval_base(105, 70), count_105x70, clearance_105x70),
  army_tray_tip_group(tip_weapon_width, count_tips, clearance_tips, tip_magnet, tip_neck_length),
  army_tray_pedestal_group([weapon_width, weapon_length], [flat_width, flat_length], count_pedestals, clearance_pedestals, [weapon_to_side, weapon_to_end], flat_to_end, weapon_magnet_diameter,
    pedestal_height, [pedestal_magnet_diameter, pedestal_magnet_height])
];
layout = army_tray_layout(groups, units_y_max);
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
module support(units = 3, x_holes = false,
  debug_colors = false, disable_chamfer = false,
  anchor = CENTER, spin = 0, orient = UP) {

  support_dimensions = [BASE_UNIT, BASE_UNIT * units, BASE_UNIT];
  attachable(anchor = anchor, spin = spin, orient = orient, size = support_dimensions) {
    difference() {

      color(debug_colors ? HR_YELLOW : HR_CORE_SUPPORT_PRIMARY_COLOR)
        kl_cuboid(support_dimensions, chamfer = disable_chamfer ? 0 : KL_BASE_CHAMFER, rounding = BASE_STRENGTH);

      ycopies(spacing = BASE_UNIT, n = units) {

        color(debug_colors ? HR_RED : HR_CORE_SUPPORT_PRIMARY_COLOR) lockpin_hole_support();
      }
      if (x_holes) {
        ycopies(spacing = BASE_UNIT, n = units) {

          color(debug_colors ? HR_RED : HR_CORE_SUPPORT_PRIMARY_COLOR) rotate([0, 90, 0]) lockpin_hole_support();
        }
      }
    }
    children();
  }
}
module lockpin_hole_support(
  disable_chamfer = false, debug_colors = false) {
  lock_pin_center_side = LOCKPIN_HOLE_SIDE_LENGTH + PRINTING_LAYER_WIDTH * 2;
  lock_pin_center_dimension = [lock_pin_center_side, lock_pin_center_side];

  lock_pin_outer_side = LOCKPIN_HOLE_SIDE_LENGTH + (disable_chamfer ? 0 : LOCKPIN_HOLE_CHAMFER * 2);
  lock_pin_outer_dimension = [lock_pin_outer_side, lock_pin_outer_side];

  lock_pin_prismoid_inner_length = BASE_UNIT / 2 - LOCKPIN_HOLE_CHAMFER;
  lock_pin_prismoid_outer_length = LOCKPIN_HOLE_CHAMFER;

  attachable_side_length = disable_chamfer ? lock_pin_center_side : lock_pin_outer_side;
  attachable_height_half = lock_pin_prismoid_inner_length + lock_pin_prismoid_outer_length;

  module hole_half(anchor = CENTER, spin = 0, orient = UP) {
    attachable(anchor = anchor, spin = spin, orient = orient, size = [attachable_side_length, attachable_side_length, attachable_height_half]) {
      down(attachable_height_half / 2)
        color_this(debug_colors ? HR_GREEN : HR_CORE_SUPPORT_SECONDARY_COLOR)
          prismoid(size1 = lock_pin_center_dimension, size2 = LOCKPIN_HOLE_SIDE_LENGTH_DIMENSION, h = lock_pin_prismoid_inner_length) {
            attach(TOP, BOTTOM) color_this(debug_colors ? HR_RED : HR_CORE_SUPPORT_SECONDARY_COLOR)
              prismoid(size1 = LOCKPIN_HOLE_SIDE_LENGTH_DIMENSION, size2 = lock_pin_outer_dimension, h = lock_pin_prismoid_outer_length);
          }
      children();
    }
  }

  attachable(anchor = CENTER, spin = 0, orient = UP, size = [attachable_side_length, attachable_side_length, attachable_height_half * 2]) {
    up(attachable_height_half / 2)
      hole_half() {
        attach(BOTTOM, BOTTOM) hole_half();
      }
    children();
  }
}
module lockpin(grip_type = LP_GRIP_STANDARD, neck_extension = LP_NECK_EXT_NONE,
  strength = HR_CORE_LOCKPIN_TENSION_HOLE_STRENGTH_REGULAR,
  debug_colors = false, chamfer_enabled = true
) {
  rotate([90, 0, 0])
    difference() {

      union() {

        color_this(debug_colors ? HR_BLUE : HR_CORE_LOCKPIN_PRIMARY_COLOR)
          tension_shape(chamfer_enabled);

        color_this(debug_colors ? HR_GREEN : HR_CORE_LOCKPIN_PRIMARY_COLOR)
          end_parts(grip_type, neck_extension, chamfer_enabled);

        color_this(debug_colors ? HR_BLUE : HR_CORE_LOCKPIN_PRIMARY_COLOR)
          neck(neck_extension, grip_type, chamfer_enabled);

        color_this(debug_colors ? HR_YELLOW : HR_CORE_LOCKPIN_PRIMARY_COLOR)
          grip(grip_type, neck_extension, chamfer_enabled);
      }

      color_this(debug_colors ? HR_RED : HR_CORE_LOCKPIN_PRIMARY_COLOR)
        tension_hole(strength);
    }
}
module grip(grip_type = LP_GRIP_STANDARD, neck_extension = LP_NECK_EXT_NONE, chamfer_enabled = true) {
  if (grip_type != LP_GRIP_NO_GRIP) {
    has_neck_ext = neck_extension == LP_NECK_EXT_NECK || neck_extension == LP_NECK_EXT_BOTH;
    grip_side_extension = has_neck_ext ? LP_NECK_EXTENSION_UNIT : 0;
    grip_base_dimensions = [lockpin_width_outer, lockpin_height, grip_base_length];
    grip_outer_dimensions = [grip_type == LP_GRIP_EXTENDED ? grip_width * 1.5 : grip_width, lockpin_height, grip_thickness_outer];
    grip_inner_dimensions = [grip_width, lockpin_height, grip_thickness_inner];

    base_translation = lockpin_prismoid_length + lockpin_endpart_length - lockpin_chamfer - KL_TOLERANCE / 2 + grip_side_extension;

    union() {

      translate([0, 0, -base_translation - grip_base_length / 2])
        cuboid(grip_base_dimensions, chamfer = chamfer_enabled ? lockpin_chamfer : 0, except = TOP);

      if (grip_type == LP_GRIP_STANDARD || grip_type == LP_GRIP_EXTENDED) {
        translate([0, 0, -base_translation - grip_base_length + grip_thickness_outer / 2])
          cuboid(grip_outer_dimensions, chamfer = chamfer_enabled ? lockpin_chamfer : 0, edges = BOTTOM);

        translate([0, 0, -base_translation - grip_base_length + grip_thickness_outer + grip_thickness_inner / 2 + grip_distance])
          cuboid(grip_inner_dimensions, chamfer = chamfer_enabled ? lockpin_chamfer : 0, edges = BOTTOM);
      }
    }
  }
}
module neck(neck_extension = LP_NECK_EXT_NONE, grip_type = LP_GRIP_STANDARD, chamfer_enabled = true) {
  lockpin_fillet = lockpin_width_outer / 3;
  neck_dimensions = [lockpin_width_outer, lockpin_height, LP_NECK_EXTENSION_UNIT];
  neck_z = lockpin_prismoid_length + lockpin_endpart_length - KL_TOLERANCE / 2 + LP_NECK_EXTENSION_UNIT / 2;
  has_neck_ext = neck_extension == LP_NECK_EXT_NECK || neck_extension == LP_NECK_EXT_BOTH;
  has_tail_neck = neck_extension == LP_NECK_EXT_TAIL || neck_extension == LP_NECK_EXT_BOTH;

  if (has_neck_ext) {
    translate([0, 0, -neck_z])
      if (grip_type != LP_GRIP_NO_GRIP) {

        cuboid(neck_dimensions, chamfer = chamfer_enabled ? lockpin_chamfer : 0, except = [TOP, BOTTOM]);
      } else {

        intersection() {
          cuboid(neck_dimensions, rounding = lockpin_fillet, edges = [BOTTOM + LEFT, BOTTOM + RIGHT]);
          cuboid(neck_dimensions, chamfer = chamfer_enabled ? lockpin_chamfer : 0, edges = [FRONT, BACK], except = TOP);
        }
      }
  }

  if (has_tail_neck) {
    translate([0, 0, neck_z])

      intersection() {
        cuboid(neck_dimensions, rounding = lockpin_fillet, edges = [TOP + LEFT, TOP + RIGHT]);
        cuboid(neck_dimensions, chamfer = chamfer_enabled ? lockpin_chamfer : 0, edges = [FRONT, BACK], except = BOTTOM);
      }
  }
}
module end_parts(grip_type = LP_GRIP_STANDARD, neck_extension = LP_NECK_EXT_NONE, chamfer_enabled = true) {
  has_neck_ext = neck_extension == LP_NECK_EXT_NECK || neck_extension == LP_NECK_EXT_BOTH;
  has_tail_neck = neck_extension == LP_NECK_EXT_TAIL || neck_extension == LP_NECK_EXT_BOTH;
  end_part_half(true, has_tail_neck, chamfer_enabled);
  mirror([0, 0, 1]) end_part_half(grip_type == LP_GRIP_NO_GRIP && neck_extension == LP_NECK_EXT_NONE, has_neck_ext, chamfer_enabled);
}
module end_part_half(front = false, has_neck = false, chamfer_enabled = true) {

  lockpin_fillet_front = lockpin_width_outer / 3;
  lockpin_endpart_dimension = [lockpin_width_outer, lockpin_height, lockpin_endpart_length];

  translate([0, 0, lockpin_prismoid_length + lockpin_endpart_length / 2 - KL_TOLERANCE / 2])

    intersection() {
      cuboid(lockpin_endpart_dimension, rounding = front && !has_neck ? lockpin_fillet_front : 0, edges = [TOP + LEFT, TOP + RIGHT]);
      cuboid(lockpin_endpart_dimension, chamfer = chamfer_enabled ? lockpin_chamfer : 0, edges = [FRONT, BACK], except = has_neck ? [BOTTOM, TOP] : BOTTOM);
    }
}
module tension_shape(chamfer_enabled = true) {
  tension_shape_half(chamfer_enabled);
  mirror([0, 0, 1]) tension_shape_half(chamfer_enabled);
}
module tension_shape_half(chamfer_enabled = true) {
  lockpin_inner_dimension = [lockpin_width_inner, lockpin_height];
  lockpin_outer_dimension = [lockpin_width_outer, lockpin_height];
  lockpin_fillet_sides = BASE_UNIT;

  prismoid(lockpin_inner_dimension, lockpin_outer_dimension, height = lockpin_prismoid_length, chamfer = (chamfer_enabled ? lockpin_chamfer : 0));
}
module tension_hole(tension_hole_strength_multiplier = HR_CORE_LOCKPIN_TENSION_HOLE_STRENGTH_REGULAR) {
  tension_hole_half(tension_hole_strength_multiplier);
  mirror([0, 0, 1]) tension_hole_half(tension_hole_strength_multiplier);
}
module tension_hole_half(tension_hole_strength_multiplier = HR_CORE_LOCKPIN_TENSION_HOLE_STRENGTH_REGULAR) {
  lockpin_tension_angle = 86.5;
  lockpin_tension_hole_width_inner = PRINTING_LAYER_WIDTH * tension_hole_strength_multiplier;
  lockpin_tension_hole_height = BASE_UNIT / 2;
  lockpin_tension_hole_inner_dimension = [lockpin_tension_hole_width_inner, lockpin_height + HR_EPSILON];
  prismoid(size1 = lockpin_tension_hole_inner_dimension, height = lockpin_tension_hole_height, xang = lockpin_tension_angle, yang = 90);
}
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
function round_base(diameter) =
  let(_matches = [for (base = KL_BASES.bases) if (base.shape == "round" && base.diameter == diameter) base])
  assert(len(_matches) == 1, str("No round base with diameter ", diameter, " in data/bases.json"))
  _matches[0];
function oval_base(length, width) =
  let(_matches = [for (base = KL_BASES.bases) if (base.shape == "oval" && base.length == length && base.width == width) base])
  assert(len(_matches) == 1, str("No oval base of ", length, "x", width, " in data/bases.json"))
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
function painting_handle_fine_tip_magnet(name) =
  let(_size = struct_val(KL_PAINTING_HANDLE_FINE_TIP_MAGNETS, name))
  assert(!is_undef(_size), str("Unknown magnet size ", name, ", use one of ", [for (entry = KL_PAINTING_HANDLE_FINE_TIP_MAGNETS) entry[0]]))
  _size;
function painting_handle_fine_tip_radius(magnet_diameter) = (magnet_diameter + KL_TOLERANCE) / 2 + KL_PAINTING_HANDLE_FINE_TIP_NECK_RIM;
function painting_handle_fine_tip_pocket_depth(magnet_height) = ceil(magnet_height / 2 / KL_PRINTING_LAYER_HEIGHT - 1e-9) * KL_PRINTING_LAYER_HEIGHT;
module sleeve(
  length, color = HR_SLEEVE_PRIMARY_COLOR,
  debug_colors = false, disable_chamfer = false,
  anchor = CENTER, orient = UP, spin = 0) {
  assert(is_int(length) && length > 0, "Length must be a positive integer");

  attachable_width = HR_SLEEVE_WIDTH;
  attachable_depth = HR_SLEEVE_DEPTH;
  attachable_height = length * BASE_UNIT - KL_TOLERANCE;
  inner_back_y = -attachable_depth / 2 + BASE_STRENGTH;

  override = function (anchor)
    anchor != [0, 1, 0] ? undef
    : [[0, inner_back_y, 0]];
  tag_scope("sleeve")
    attachable(anchor = anchor, orient = orient, spin = spin, size = [attachable_width, attachable_depth, attachable_height], override = override) {
      color_this(debug_colors ? HR_GREEN : color)
        diff()
          cuboid([attachable_width, attachable_depth, attachable_height], chamfer = disable_chamfer ? 0 : KL_BASE_CHAMFER) {
            align(BACK, inside = true, overlap = HR_EPSILON) tag("remove")
              color_this(debug_colors ? HR_WHITE : color)
                cuboid([BASE_UNIT + KL_TOLERANCE + HR_EPSILON, BASE_UNIT + KL_TOLERANCE / 2, attachable_height + HR_EPSILON]);
            zcopies(BASE_UNIT, n = length) tag("remove") back((BASE_STRENGTH + KL_TOLERANCE / 2) / 2)
              color(debug_colors ? HR_RED : color) rotate([0, 90, 0])
                lockpin_hole(depth = attachable_width + HR_EPSILON, chamfer_top = !disable_chamfer, chamfer_bottom = !disable_chamfer);
          }
      children();
    }
}
function army_tray_label_fit(text, units_max, size = KL_ARMY_TRAY_LABEL_TEXT_SIZE, font = KL_FONT_HEADING) =
  assert(size >= KL_ARMY_TRAY_LABEL_TEXT_SIZE_MIN && size <= KL_ARMY_TRAY_LABEL_TEXT_SIZE_MAX, str("The label's text size must be between ", KL_ARMY_TRAY_LABEL_TEXT_SIZE_MIN, " and ", KL_ARMY_TRAY_LABEL_TEXT_SIZE_MAX))
  let(
    _width = function (letters, size) letters == "" ? 0 : textmetrics(letters, size = size, font = font).size.x,
    _room = _army_tray_label_length(units_max) - 2 * KL_ARMY_TRAY_LABEL_MARGIN,
    _sizes = [for (shrunk = [size:-0.5:KL_ARMY_TRAY_LABEL_TEXT_SIZE_MIN]) if (_width(text, shrunk) <= _room) shrunk],
    _size = len(_sizes) > 0 ? _sizes[0] : KL_ARMY_TRAY_LABEL_TEXT_SIZE_MIN,
    _text = len(_sizes) > 0 ? text : _army_tray_label_cut(text, function (letters) _width(letters, _size) <= _room),
    _units = max(1, ceil((_width(_text, _size) + 2 * KL_ARMY_TRAY_LABEL_MARGIN + KL_TOLERANCE) / BASE_UNIT))
  )
  object(text = _text, size = _size, units = _units + (units_max - _units) % 2);
function _army_tray_label_cut(text, fits) = text == "" || (fits(text) && text[len(text) - 1] != " ") ? text : _army_tray_label_cut(substr(text, 0, len(text) - 1), fits);
function _army_tray_label_length(units) = units * BASE_UNIT - KL_TOLERANCE;
function army_tray_label_pins(units) = units == 1 ? [0] : [-1, 1] * (units - 1) * BASE_UNIT / 2;
module army_tray_label(fit, font = KL_FONT_HEADING, debug_colors = false, disable_chamfer = false, anchor = CENTER, spin = 0, orient = UP) {
  _size = [HR_SLEEVE_WIDTH, _army_tray_label_length(fit.units), HR_SLEEVE_DEPTH];
  _support = named_anchor("support", [0, 0, (HR_SLEEVE_DEPTH - HR_SLEEVE_WIDTH) / 2], UP, 0);

  attachable(anchor, spin, orient, size = _size, anchors = [_support]) {
    union() {
      color(debug_colors ? HR_YELLOW : KL_ARMY_TRAY_LABEL_COLOR) difference() {
        xrot(-90) let($align_msg = false) sleeve(fit.units, disable_chamfer = disable_chamfer);
        up(_size.z / 2 - KL_ARMY_TRAY_LABEL_TEXT_DEPTH) _army_tray_label_text(fit, font, KL_ARMY_TRAY_LABEL_TEXT_DEPTH + KL_EPSILON);
      }
      color(debug_colors ? HR_RED : KL_ARMY_TRAY_LABEL_TEXT_COLOR)
        up(_size.z / 2 - KL_ARMY_TRAY_LABEL_TEXT_DEPTH) _army_tray_label_text(fit, font, KL_ARMY_TRAY_LABEL_TEXT_DEPTH);
    }
    children();
  }
}
function _army_tray_label_cap_height(size, font) = textmetrics("H", size = size, font = font).ascent;
module _army_tray_label_text(fit, font, height) {
  linear_extrude(height) zrot(90) fwd(_army_tray_label_cap_height(fit.size, font) / 2) text(fit.text, size = fit.size, font = font, halign = "center", valign = "baseline", $fn = KL_ARMY_TRAY_LABEL_FN);
}
function army_tray_size(units) = [for (count = units) count * GRIDFINITY_BASE_UNIT - BINBASE_SUBTRACTOR];
function army_tray_group(base, count, clearance = KL_ARMY_TRAY_CLEARANCE) =
  let(_outer = base.shape == "round" ? [base.outer_diameter, base.outer_diameter] : [base.outer_width, base.outer_length])
  assert(is_num(_outer.x) && is_num(_outer.y), "The base's outer size must be measured, add it to data/bases.json")
  assert(clearance >= 0, "clearance must not be negative")
  object(base = base, count = count, clearance = clearance, semi_axes = _outer / 2, exponent = base.shape == "round" ? 2 : base.inner_shape_exponent);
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
function army_tray_layout(groups, units_y_max) =
  let(
    _used = [for (i = [0:1:len(groups) - 1]) if (groups[i].count > 0) i],
    _order = [for (i = [0:1:len(_used) - 1]) _used[sortidx([for (g = _used) -groups[g].semi_axes.x * groups[g].semi_axes.y])[i]]],
    _items = [for (g = _order) each repeat(g, groups[g].count)],
    _turns = len([for (g = _used) if (groups[g].semi_axes.x != groups[g].semi_axes.y) g]) > 0 ? [false, true] : [false]
  )
  assert(units_y_max >= KL_ARMY_TRAY_UNITS_Y_MIN, str("units_y_max must be at least ", KL_ARMY_TRAY_UNITS_Y_MIN))
  len(_items) == 0 ? object(units = [1, units_y_max], placements = [])
  : let(
    _variants = [for (turned = _turns) let(_shapes = [for (group = groups) _army_tray_shape(group, turned)])
      [turned, _shapes, [for (a = _shapes)[for (b = _shapes) _army_tray_contact(a, b)]]]],
    _fit = _army_tray_narrowest(_items, _variants, units_y_max, 1)
  )
  assert(!is_undef(_fit), str("These models don't fit a tray of ", KL_ARMY_TRAY_UNITS_X_MAX, "x", units_y_max, " units, split them over several trays"))
  _fit;
function _army_tray_shape(group, turned) = [turned ? [group.semi_axes.y, group.semi_axes.x] : group.semi_axes, group.exponent, group.clearance];
function _army_tray_outline_point(semi_axes, exponent, angle) =
  let(
    _dual = exponent / (exponent - 1),
    _reach = [semi_axes.x * cos(angle), semi_axes.y * sin(angle)],
    _support = (_reach.x ^ _dual + _reach.y ^ _dual) ^ (1 / _dual)
  )
  [for (axis = [0, 1]) semi_axes[axis] * (_reach[axis] / _support) ^ (_dual - 1)];
function _army_tray_contact(a, b) =
  [for (angle = [90:-1:0]) let(_point = _army_tray_outline_point(a[0], a[1], angle) + _army_tray_outline_point(b[0], b[1], angle) + max(a[2], b[2]) * [cos(angle), sin(angle)])
    [_point.x, angle == 0 ? 0 : _point.y]];
function _army_tray_side_inset(shape) = shape[0].x + max(shape[2], KL_ARMY_TRAY_RECESS_CLEARANCE + KL_ARMY_TRAY_RECESS_WALL);
function _army_tray_end_inset(shape) = shape[0].y + max(shape[2] + KL_ARMY_TRAY_WALL_STRENGTH, KL_ARMY_TRAY_END_MIN);
function _army_tray_narrowest(items, variants, units_y_max, units_x) =
  units_x > KL_ARMY_TRAY_UNITS_X_MAX ? undef
  : let(
    _width = army_tray_size([units_x, 1]).x,
    _depth_max = army_tray_size([1, units_y_max]).y,
    _smallest = min([for (variant = variants, item = items) _army_tray_side_inset(variant[1][item])]),
    _columns_max = max(1, 2 * floor(_width / (2 * _smallest)) + 1),
    _results = [for (variant = variants) if (max([for (item = items) _army_tray_side_inset(variant[1][item])]) <= _width / 2 + KL_EPSILON)
      for (columns = [1:_columns_max]) let(_placed = _army_tray_place(items, variant[1], _army_tray_columns(items, variant, _width, columns), _depth_max)) if (!is_undef(_placed))
      [max([for (place = _placed) place[1].y + _army_tray_end_inset(variant[1][place[0]])]), _placed, variant]],
    _best = len(_results) == 0 ? undef : _results[min_index([for (result = _results) result[0]])]
  )
  is_undef(_best) ? _army_tray_narrowest(items, variants, units_y_max, units_x + 1)
  : let(
    _units = [units_x, max(KL_ARMY_TRAY_UNITS_Y_MIN, ceil((_best[0] + BINBASE_SUBTRACTOR - KL_EPSILON) / GRIDFINITY_BASE_UNIT))],
    _depth = army_tray_size(_units).y,
    _shapes = _best[2][1],

    _rows = max([for (place = _best[1]) place[1].y - _army_tray_end_inset(_shapes[place[0]])]) > KL_EPSILON,
    _spare = (_depth - _best[0]) / 2,
    _shift = _rows ? min(KL_ARMY_TRAY_END_SPARE, _spare) : _spare,
    _stretch = _rows ? min([for (place = _best[1])(_depth - _army_tray_end_inset(_shapes[place[0]]) - 2 * _shift) / place[1].y]) : 1
  )
  object(units = _units, placements = [for (place = _best[1]) let(_oval = _shapes[place[0]][0].x != _shapes[place[0]][0].y)
    [place[0], [place[1].x, place[1].y * _stretch + _shift - _depth / 2], _oval && _best[2][0]]]);
function _army_tray_columns(items, variant, width, columns) =
  let(_xs = [for (i = idx(variant[1])) in_list(i, items) ? let(_room = max(0, width / 2 - _army_tray_side_inset(variant[1][i]))) columns == 1 ? [0] : [for (c = [0:columns - 1]) _room * (2 * c / (columns - 1) - 1)] : []])
  [for (i = idx(_xs))[_xs[i], [for (j = idx(_xs)) let(_table = variant[2][i][j])
    [for (x = _xs[i])[for (other = _xs[j]) let(_distance = abs(x - other)) _distance < last(_table).x - KL_EPSILON ? lookup(_distance, _table) : 0]]]]];
function _army_tray_place(items, shapes, columns, depth_max, placed = []) =
  len(placed) == len(items) ? [for (place = placed)[place[0], [columns[place[0]][0][place[1]], place[2]]]]
  : let(
    _item = items[len(placed)],
    _start = _army_tray_end_inset(shapes[_item]),
    _reaches = columns[_item][1],
    _ys = [for (c = idx(columns[_item][0])) _army_tray_free([for (place = placed) let(_reach = _reaches[place[0]][c][place[1]]) if (_reach > 0)[place[2] - _reach, place[2] + _reach]], _start)],
    _column = min_index(_ys)
  )
  _ys[_column] + _start > depth_max + KL_EPSILON ? undef
  : _army_tray_place(items, shapes, columns, depth_max, concat(placed, [[_item, _column, _ys[_column]]]));
function _army_tray_free(blocked, start) =
  let(_ends = [for (range = blocked) if (range[0] < start - KL_EPSILON / 10 && range[1] > start + KL_EPSILON / 10) range[1]])
  len(_ends) == 0 ? start : _army_tray_free(blocked, max(_ends));
function army_tray_height(model_height, height_clearance = KL_ARMY_TRAY_HEIGHT_CLEARANCE) =
  ceil((BB_HEIGHT + KL_ARMY_TRAY_DECK + KL_ARMY_TRAY_MAGNET_DEPTH + model_height + height_clearance + KL_ARMY_TRAY_SOCKET_SIZE) / KL_GRIDFINITY_HEIGHT_UNIT);
function army_tray_wall_height(units_z) = units_z * KL_GRIDFINITY_HEIGHT_UNIT - BB_HEIGHT - KL_ARMY_TRAY_DECK;
function army_tray_support_units(units_y) = floor(_army_tray_inside(units_y) / BASE_UNIT);
function _army_tray_inside(units_y) = army_tray_size([1, units_y]).y - 2 * KL_ARMY_TRAY_WALL_STRENGTH;
function army_tray_handle_holes(units_y) =
  KL_ARMY_TRAY_HANDLE_PAIRS[floor((_army_tray_inside(units_y) - army_tray_support_units(units_y) * BASE_UNIT) / KL_ARMY_TRAY_HANDLE_STEP)];
function army_tray_wall_pins(units_x) =
  units_x == 1 ? [[0, 1]] : [for (side = [-1, 1])[side * (army_tray_size([units_x, 1]).x / 2 - KL_ARMY_TRAY_PIN_INSET), side]];
function army_tray_magnet_positions(base) =
  base.shape == "oval" ? [for (position = oval_base_magnet_positions(base.inner_length, base.inner_width, base.default_magnet_count,
    listed_positions = base.magnet_positions, inner_nub_diameter = base.inner_nub_diameter))[position.y, position.x]]
  : let(
    _layout = magnet_layout(base.inner_diameter, base.default_magnet_count, inner_nub_diameter = base.inner_nub_diameter),
    _spacing = KL_BASE_INSERT_MAGNET_DIAMETER + KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE + KL_BASE_INSERT_MIN_WALL,
    _double = _layout[0] > 1 && 2 * _layout[1] * sin(90 / _layout[0]) >= _spacing
  )
  magnet_positions(_layout[0] * (_double ? 2 : 1), _layout[1]);
function _army_tray_base_path(group, turned, extra) = superellipse(_army_tray_shape(group, turned)[0] + [extra, extra], group.exponent);
module _army_tray_grid_magnets(units) {
  grid_copies(n = 2, spacing = add_scalar(units * GRIDFINITY_BASE_UNIT, KL_GRIDFINITY_MAGNET_HOLE_SPACING - GRIDFINITY_BASE_UNIT))
    down(KL_EPSILON) cyl(d = KL_GRIDFINITY_MAGNET_HOLE_DIAMETER, h = KL_ARMY_TRAY_GRID_MAGNET_DEPTH + KL_EPSILON, anchor = BOTTOM);
}
function _army_tray_body_height(floor, groups, placements) =
  BB_HEIGHT + max([floor, KL_ARMY_TRAY_DECK + KL_ARMY_TRAY_ANCHOR_HEIGHT, each [for (place = placements) let(_group = groups[place[0]]) if (!is_undef(_group.mount)) floor + _army_tray_mount_height(_group)]]);
module _army_tray_body(units, grid_magnets, disable_chamfer) {
  assert(in_list(grid_magnets, ["corners", "all", "none"]), "grid_magnets must be corners, all or none");
  _size = army_tray_size(units);
  if (grid_magnets == "all")
    grid_copies(n = units, spacing = GRIDFINITY_BASE_UNIT) difference() {
      binbase_cell();
      _army_tray_grid_magnets([1, 1]);
    }
  else
    difference() {
      binbase(units.x, units.y, anchor = BOTTOM);
      if (grid_magnets == "corners") _army_tray_grid_magnets(units);
    }
  up(BB_HEIGHT - KL_EPSILON) linear_extrude(KL_ARMY_TRAY_DECK + KL_EPSILON) rect(_size, rounding = BB_TOP_PART_ROUNDING);
  for (end = [0, 180], pin = army_tray_wall_pins(units.x)) up(BB_HEIGHT + KL_ARMY_TRAY_DECK - KL_EPSILON) zrot(end)
    translate([pin[0], -_size.y / 2 + KL_ARMY_TRAY_WALL_STRENGTH + KL_ARMY_TRAY_WALL_GAP, 0]) _army_tray_anchor(disable_chamfer);
}
module _army_tray_floor(units, floor, disable_chamfer) {
  _size = army_tray_size(units);
  up(BB_HEIGHT - KL_EPSILON)
    kl_cuboid([_size.x, _size.y - 2 * KL_ARMY_TRAY_ANCHOR_DEPTH, floor + KL_EPSILON], rounding = KL_ARMY_TRAY_EDGE_ROUNDING, chamfer = disable_chamfer ? 0 : KL_ARMY_TRAY_FLOOR_CHAMFER, chamfer_edges = [TOP], anchor = BOTTOM)
      children();
}
module army_tray(groups, layout, recess_depth = KL_ARMY_TRAY_RECESS_DEPTH, grid_magnets = "corners",
  debug_colors = false, disable_chamfer = false, anchor = CENTER, spin = 0, orient = UP) {
  _size = army_tray_size(layout.units);
  _floor = KL_ARMY_TRAY_DECK + KL_ARMY_TRAY_MAGNET_DEPTH + recess_depth;
  _height = _army_tray_body_height(_floor, groups, layout.placements);
  _chamfer = disable_chamfer ? 0 : KL_ARMY_TRAY_FLOOR_CHAMFER;

  attachable(anchor, spin, orient, size = [_size.x, _size.y, _height]) {
    down(_height / 2) color(debug_colors ? HR_BLUE : KL_ARMY_TRAY_PRIMARY_COLOR) {
      _army_tray_body(layout.units, grid_magnets, disable_chamfer);
      difference() {
        _army_tray_floor(layout.units, _floor, disable_chamfer);
        for (place = layout.placements) let(_group = groups[place[0]]) if (is_undef(_group.mount)) translate([place[1].x, place[1].y, BB_HEIGHT + _floor]) {
          down(recess_depth) linear_extrude(recess_depth + 1) polygon(_army_tray_base_path(_group, place[2], KL_ARMY_TRAY_RECESS_CLEARANCE));
          if (_chamfer > 0) hull() {
            down(_chamfer) linear_extrude(KL_EPSILON) polygon(_army_tray_base_path(_group, place[2], KL_ARMY_TRAY_RECESS_CLEARANCE));
            linear_extrude(KL_EPSILON) polygon(_army_tray_base_path(_group, place[2], KL_ARMY_TRAY_RECESS_CLEARANCE + _chamfer));
          }
          for (magnet = army_tray_magnet_positions(_group.base)) translate(place[2] ? [magnet.y, magnet.x, 0] : [magnet.x, magnet.y, 0])
            down(recess_depth) _army_tray_magnet_pocket();
        }
        up(BB_HEIGHT + _floor) _army_tray_mount_pockets(groups, layout.placements);
      }
      up(BB_HEIGHT + _floor) _army_tray_mounts(groups, layout.placements, disable_chamfer);
    }
    children();
  }
}
module army_tray_ghosts(groups, layout, recess_depth = KL_ARMY_TRAY_RECESS_DEPTH) {
  _floor = BB_HEIGHT + KL_ARMY_TRAY_DECK + KL_ARMY_TRAY_MAGNET_DEPTH + recess_depth;
  if ($preview) for (place = layout.placements) let(_group = groups[place[0]])
    translate([place[1].x, place[1].y, _floor - (is_undef(_group.mount) ? recess_depth : 0)]) zrot(place[2] ? 90 : 0) _army_tray_ghost(_group);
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
module _army_tray_anchor(disable_chamfer) {
  _front = KL_ARMY_TRAY_WALL_STRENGTH + KL_ARMY_TRAY_WALL_GAP;
  difference() {
    kl_cuboid([BASE_UNIT, KL_ARMY_TRAY_ANCHOR_DEPTH - _front, KL_ARMY_TRAY_ANCHOR_HEIGHT + KL_EPSILON], rounding = KL_ARMY_TRAY_EDGE_ROUNDING,
      chamfer = disable_chamfer ? 0 : KL_BASE_CHAMFER, chamfer_edges = [TOP], anchor = BOTTOM + FRONT);
    translate([0, KL_ARMY_TRAY_PIN_Y - _front, KL_ARMY_TRAY_PIN_Z + KL_EPSILON]) yrot(90) lockpin_hole_support(disable_chamfer = disable_chamfer);
  }
}
function _army_tray_wall_side(units_x, height, model_height) =
  let(
    _half = army_tray_size([units_x, 1]).x / 2,
    _socket = KL_ARMY_TRAY_SOCKET_SIZE / 2,

    _grip_depth = units_x == 1 ? _half - _socket : KL_ARMY_TRAY_GRIP_DEPTH,
    _grip_height = units_x == 1 ? KL_ARMY_TRAY_SLEEVE_INSIDE + BASE_STRENGTH : KL_ARMY_TRAY_GRIP_HEIGHT,
    _side_bottom = _grip_height + _grip_depth,
    _side_top = max(height - (_half - _socket), KL_ARMY_TRAY_MAGNET_DEPTH + model_height, _side_bottom + KL_ARMY_TRAY_SIDE_MIN)
  )
  [[_half - _grip_depth, 0], [_half - _grip_depth, _grip_height], [_half, _side_bottom],
    [_half, _side_top], [_half - (height - _side_top), height]];
function _army_tray_wall_outline(side, inset, extra) =
  let(
    _right = [[side[0].x, -extra - inset], each select(side, 1, -1)],
    _path = offset(concat(_right, reverse(xflip(_right))), delta = -inset, closed = true),
    _turns = [KL_ARMY_TRAY_EDGE_ROUNDING + extra, KL_ARMY_TRAY_BEND_ROUNDING + inset, KL_ARMY_TRAY_BEND_ROUNDING - inset, KL_ARMY_TRAY_BEND_ROUNDING - inset, KL_ARMY_TRAY_EDGE_ROUNDING]
  )
  round_corners(_path, r = concat(_turns, reverse(_turns)), closed = true);
module _army_tray_wall_solid(outline, half_width, depth, chamfer, side_chamfer, end_chamfer = 0) {
  _bounds = pointlist_bounds(outline);
  intersection() {
    mirror([0, 1, 0]) xrot(90) offset_sweep(outline, height = depth, bottom = os_chamfer(chamfer), top = os_chamfer(end_chamfer), steps = 1);
    up(_bounds[0].y - 1) linear_extrude(_bounds[1].y - _bounds[0].y + 2)
      polygon([[-half_width, depth + 1], [-half_width, side_chamfer], [-half_width + side_chamfer, 0], [half_width - side_chamfer, 0], [half_width, side_chamfer], [half_width, depth + 1]]);
  }
}
module _army_tray_opening(depth, height, extra, lead_in) {
  _width = KL_ARMY_TRAY_SOCKET_INSIDE;
  down(extra) cuboid([_width, depth, height + extra], anchor = BOTTOM + BACK);
  if (lead_in > 0) hull() {
    translate([0, -lead_in, -extra]) cuboid([_width, KL_EPSILON, height + extra], anchor = BOTTOM + BACK);
    translate([0, KL_EPSILON, -max(extra, lead_in)]) cuboid([_width + 2 * lead_in, KL_EPSILON, height + max(extra, lead_in) + lead_in], anchor = BOTTOM + BACK);
  }
}
module _army_tray_stiffener_end() {
  back(KL_ARMY_TRAY_WALL_STRENGTH / 2) cuboid([KL_ARMY_TRAY_STIFFENER, KL_ARMY_TRAY_WALL_STRENGTH / 2 + KL_ARMY_TRAY_STIFFENER, KL_ARMY_TRAY_STIFFENER], anchor = FRONT);
}
module _army_tray_handle_cuts(disable_chamfer) {
  _surface = KL_ARMY_TRAY_SOCKET_SIZE / 2 - KL_ARMY_TRAY_TEXT_DEPTH;
  _beside = LOCKPIN_HOLE_SIDE_LENGTH / 2 + LOCKPIN_HOLE_CHAMFER + 0.6 + KL_ARMY_TRAY_LETTER_SIZE / 2;
  for (i = idx(KL_ARMY_TRAY_HANDLE_HOLES)) back(KL_ARMY_TRAY_HANDLE_Y + i * KL_ARMY_TRAY_HANDLE_STEP) {
    yrot(i == 1 ? 0 : 90) lockpin_hole(depth = KL_ARMY_TRAY_SOCKET_SIZE, chamfer_top = !disable_chamfer, chamfer_bottom = !disable_chamfer);

    if (i == 1) xrot(180) translate([_beside, 0, _surface]) _army_tray_letter(KL_ARMY_TRAY_HANDLE_HOLES[i]);
    else for (side = [-90, 90]) up(_beside) rot([90, 0, side]) up(_surface) _army_tray_letter(KL_ARMY_TRAY_HANDLE_HOLES[i]);
  }
}
module _army_tray_letter(letter) {
  linear_extrude(KL_ARMY_TRAY_TEXT_DEPTH + KL_EPSILON) text(letter, size = KL_ARMY_TRAY_LETTER_SIZE, font = KL_ARMY_TRAY_FONT, halign = "center", valign = "center", $fn = KL_ARMY_TRAY_TEXT_FN);
}
function _army_tray_height_mark(units_z) = str("H", units_z);
module _army_tray_outer_text(text, size, halign = "center") {
  back(KL_ARMY_TRAY_TEXT_DEPTH) xrot(90) linear_extrude(KL_ARMY_TRAY_TEXT_DEPTH + KL_EPSILON)
    text(text, size = size, font = KL_ARMY_TRAY_FONT, halign = halign, valign = "center", $fn = KL_ARMY_TRAY_TEXT_FN);
}
module _army_tray_hole_table() {
  _rows = concat([["GF", "HR", "PINS"]], [for (depth = [KL_ARMY_TRAY_UNITS_Y_MIN:KL_ARMY_TRAY_TABLE_DEPTH_MAX])
    [str(depth), str(army_tray_support_units(depth)), str_join([for (hole = army_tray_handle_holes(depth)) KL_ARMY_TRAY_HANDLE_HOLES[hole]], "+")]]);
  _pitch = KL_ARMY_TRAY_TABLE_SIZE.y / len(_rows);
  _columns = [[-KL_ARMY_TRAY_TABLE_SIZE.x / 2, "left"], [-KL_ARMY_TRAY_TABLE_SIZE.x / 12, "center"], [KL_ARMY_TRAY_TABLE_SIZE.x / 2, "right"]];
  for (row = idx(_rows), column = idx(_columns))
    translate([_columns[column][0], 0, ((len(_rows) - 1) / 2 - row) * _pitch])
      _army_tray_outer_text(_rows[row][column], KL_ARMY_TRAY_TABLE_TEXT_SIZE, _columns[column][1]);
}
module army_tray_wall(units_x, units_z, model_height, debug_colors = false, disable_chamfer = false, anchor = CENTER, spin = 0, orient = UP) {
  _width = army_tray_size([units_x, 1]).x;
  _height = army_tray_wall_height(units_z);
  _depth = KL_ARMY_TRAY_SOCKET_DEPTH;
  _side = _army_tray_wall_side(units_x, _height, model_height);
  _half = _width / 2;
  _chamfer = disable_chamfer ? 0 : KL_BASE_CHAMFER;
  _end_chamfer = disable_chamfer ? 0 : KL_ARMY_TRAY_END_CHAMFER;
  _lead_in = disable_chamfer ? 0 : KL_ARMY_TRAY_MOUTH_CHAMFER;

  _outline = _army_tray_wall_outline(_side, 0, disable_chamfer ? 0 : KL_BASE_CHAMFER - KL_ARMY_TRAY_BOTTOM_CHAMFER);
  _inline = _army_tray_wall_outline(_side, KL_ARMY_TRAY_WALL_STRENGTH, 5);
  _bend = (2 - sqrt(2)) * KL_ARMY_TRAY_WALL_STRENGTH;
  _y_edges = [TOP + LEFT, TOP + RIGHT, BOTTOM + LEFT, BOTTOM + RIGHT];
  _table_bottom = units_x == 1 ? _side[2].y : 0;
  _handle_bottom = _height - KL_ARMY_TRAY_SOCKET_SIZE;
  assert(_height >= _side[2].y + max(KL_ARMY_TRAY_SOCKET_SIZE, KL_ARMY_TRAY_SIDE_MIN), str(units_z, " height units leave no room for the handle"));

  attachable(anchor, spin, orient, size = [_width, _depth, _height]) {
    translate([0, -_depth / 2, -_height / 2]) color(debug_colors ? HR_YELLOW : KL_ARMY_TRAY_WALL_COLOR) difference() {
      intersection() {
        _army_tray_wall_solid(_outline, _half, _depth, _chamfer, KL_ARMY_TRAY_WALL_CHAMFER);
        cuboid([_width + 2, 2 * _depth + 2, _height], anchor = BOTTOM);
        union() {
          difference() {
            union() {
              _army_tray_wall_solid(_outline, _half, KL_ARMY_TRAY_HANDLE_RETURN, 0, 0, _end_chamfer);
              intersection() {
                _army_tray_wall_solid(_outline, _half, KL_ARMY_TRAY_WALL_RETURN, 0, 0, _end_chamfer);

                rot([90, 0, 90]) linear_extrude(_width + 2, center = true) polygon([[-1, -1], [KL_ARMY_TRAY_WALL_RETURN, -1],
                  [KL_ARMY_TRAY_WALL_RETURN, _handle_bottom - KL_ARMY_TRAY_WALL_RETURN + KL_ARMY_TRAY_HANDLE_RETURN], [KL_ARMY_TRAY_HANDLE_RETURN, _handle_bottom], [-1, _handle_bottom]]);
              }
            }
            back(KL_ARMY_TRAY_WALL_STRENGTH)
              _army_tray_wall_solid(_inline, _half - KL_ARMY_TRAY_WALL_STRENGTH, _depth, max(_chamfer - _bend, 0), KL_ARMY_TRAY_WALL_CHAMFER - _bend);
          }
          for (pin = army_tray_wall_pins(units_x)) right(pin[0])
            kl_cuboid([KL_ARMY_TRAY_SOCKET_SIZE, KL_ARMY_TRAY_WALL_RETURN, KL_ARMY_TRAY_SLEEVE_INSIDE + BASE_STRENGTH], rounding = KL_ARMY_TRAY_EDGE_ROUNDING, rounding_edges = _y_edges,
              chamfer = _end_chamfer, chamfer_edges = [BACK], anchor = BOTTOM + FRONT);

          for (side = [-1, 1]) hull() {
            translate([side * (_side[0].x - BASE_STRENGTH), 0, KL_ARMY_TRAY_SLEEVE_INSIDE + BASE_STRENGTH / 2]) _army_tray_stiffener_end();
            translate([-side * ((_side[3].x + _side[4].x) / 2 + KL_ARMY_TRAY_STIFFENER), 0, (_side[3].y + _side[4].y) / 2 + KL_ARMY_TRAY_STIFFENER]) _army_tray_stiffener_end();
          }
          up(_height) kl_cuboid([KL_ARMY_TRAY_SOCKET_SIZE, _depth, KL_ARMY_TRAY_SOCKET_SIZE], rounding = KL_ARMY_TRAY_EDGE_ROUNDING, rounding_edges = _y_edges,
            chamfer = _end_chamfer, chamfer_edges = [BACK], anchor = TOP + FRONT);
        }
      }
      for (pin = army_tray_wall_pins(units_x)) right(pin[0]) {
        back(KL_ARMY_TRAY_WALL_RETURN) _army_tray_opening(KL_ARMY_TRAY_WALL_RETURN - KL_ARMY_TRAY_WALL_STRENGTH, KL_ARMY_TRAY_SLEEVE_INSIDE, 1, _lead_in);
        translate([0, KL_ARMY_TRAY_PIN_Y, KL_ARMY_TRAY_PIN_Z]) yrot(90) lockpin_hole(depth = KL_ARMY_TRAY_SOCKET_SIZE, chamfer_top = !disable_chamfer, chamfer_bottom = !disable_chamfer);
      }
      translate([0, _depth, _handle_bottom + BASE_STRENGTH]) {
        _army_tray_opening(_depth - KL_ARMY_TRAY_WALL_STRENGTH, KL_ARMY_TRAY_SOCKET_INSIDE, 0, _lead_in);
      }
      up(_height - KL_ARMY_TRAY_SOCKET_SIZE / 2) _army_tray_handle_cuts(disable_chamfer);
      up(_height - KL_ARMY_TRAY_MARK_Z) _army_tray_outer_text(_army_tray_height_mark(units_z), KL_ARMY_TRAY_MARK_SIZE);

      if (_side[3].y - _table_bottom >= KL_ARMY_TRAY_TABLE_SIZE.y) up((_table_bottom + _side[3].y) / 2) _army_tray_hole_table();
    }
    children();
  }
}
function _army_tray_label_slots(units_y) =
  let(
    _count = army_tray_support_units(units_y),
    _reach = army_tray_size([1, units_y]).y / 2 - KL_ARMY_TRAY_SOCKET_DEPTH - BASE_UNIT / 2
  )
  [for (i = [0:_count - 1]) let(_y = _army_tray_handle_shift(units_y) + (i - (_count - 1) / 2) * BASE_UNIT) if (abs(_y) <= _reach) _y];
function army_tray_label_units_max(units_y) = len(_army_tray_label_slots(units_y));
function _army_tray_label_y(units_y, units) =
  let(
    _slots = _army_tray_label_slots(units_y),
    _middles = [for (i = [0:len(_slots) - units])(_slots[i] + _slots[i + units - 1]) / 2]
  )
  _middles[min_index([for (middle = _middles) abs(middle)])];
module army_tray_frame(units, units_z, model_height, label = undef, label_font = KL_FONT_HEADING,
  debug_colors = false, disable_chamfer = false, anchor = CENTER, spin = 0, orient = UP) {
  _size = army_tray_size(units);
  _height = units_z * KL_GRIDFINITY_HEIGHT_UNIT;
  _handle_z = _height - KL_ARMY_TRAY_SOCKET_SIZE / 2;

  attachable(anchor, spin, orient, size = [_size.x, _size.y, _height]) {
    down(_height / 2) {
      for (end = [0, 180]) zrot(end) translate([0, -_size.y / 2, BB_HEIGHT + KL_ARMY_TRAY_DECK])
        army_tray_wall(units.x, units_z, model_height, debug_colors, disable_chamfer, anchor = BOTTOM + FRONT);
      translate([0, _army_tray_handle_shift(units.y), _handle_z]) yrot(90) army_tray_support(units.y, debug_colors, disable_chamfer);
      _army_tray_pins(units, units_z, debug_colors);
      if (!is_undef(label)) translate([0, _army_tray_label_y(units.y, label.units), _handle_z]) {
        army_tray_label(label, label_font, debug_colors, disable_chamfer, anchor = "support");
        color(debug_colors ? HR_GREEN : KL_ARMY_TRAY_PIN_COLOR) for (y = army_tray_label_pins(label.units)) back(y) _army_tray_pin(1, LP_GRIP_NO_GRIP);
      }
    }
    children();
  }
}
module army_tray_support(units_y, debug_colors = false, disable_chamfer = false, anchor = CENTER, spin = 0, orient = UP) {
  support(army_tray_support_units(units_y), x_holes = in_list(1, army_tray_handle_holes(units_y)), debug_colors = debug_colors, disable_chamfer = disable_chamfer, anchor = anchor, spin = spin, orient = orient)
    children();
}
function army_tray_pin_types(units, label = undef) = [
  each repeat(LP_GRIP_STANDARD, 2 * len(army_tray_wall_pins(units.x)) + 2),
  if (!is_undef(label)) each repeat(LP_GRIP_NO_GRIP, len(army_tray_label_pins(label.units)))
];
module army_tray_print_pins(units, label = undef, debug_colors = false, anchor = CENTER, spin = 0, orient = UP) {
  _types = army_tray_pin_types(units, label);
  _rows = ceil(len(_types) / 2);
  attachable(anchor, spin, orient, size = [KL_ARMY_TRAY_PRINT_PIN_SPACING.x * 2, KL_ARMY_TRAY_PRINT_PIN_SPACING.y * _rows, LOCKPIN_HOLE_SIDE_LENGTH - KL_TOLERANCE]) {
    color(debug_colors ? HR_GREEN : KL_ARMY_TRAY_PIN_COLOR) for (i = idx(_types))
      translate([(i % 2 - 0.5) * KL_ARMY_TRAY_PRINT_PIN_SPACING.x, ((_rows - 1) / 2 - floor(i / 2)) * KL_ARMY_TRAY_PRINT_PIN_SPACING.y, 0]) lockpin(_types[i]);
    children();
  }
}
function _army_tray_handle_shift(units_y) = let(_holes = army_tray_handle_holes(units_y))(_holes[0] - _holes[1]) * KL_ARMY_TRAY_HANDLE_STEP / 2;
module _army_tray_pins(units, units_z, debug_colors = false) {
  _size = army_tray_size(units);
  _handle_z = units_z * KL_GRIDFINITY_HEIGHT_UNIT - KL_ARMY_TRAY_SOCKET_SIZE / 2;
  color(debug_colors ? HR_GREEN : KL_ARMY_TRAY_PIN_COLOR) for (end = [0, 180]) zrot(end) {
    for (pin = army_tray_wall_pins(units.x))
      translate([pin[0], -_size.y / 2 + KL_ARMY_TRAY_PIN_Y, BB_HEIGHT + KL_ARMY_TRAY_DECK + KL_ARMY_TRAY_PIN_Z]) _army_tray_pin(pin[1]);
    let(_hole = army_tray_handle_holes(units.y)[end / 180])
      translate([0, -_size.y / 2 + KL_ARMY_TRAY_HANDLE_Y + _hole * KL_ARMY_TRAY_HANDLE_STEP, _handle_z])

        if (_hole == 1) xrot(-90) lockpin();
        else _army_tray_pin(1);
  }
}
module _army_tray_pin(side, grip_type = LP_GRIP_STANDARD) {
  zrot(side > 0 ? -90 : 90) yrot(90) lockpin(grip_type);
}
module army_tray_parts(part, units, model_height, height_clearance = KL_ARMY_TRAY_HEIGHT_CLEARANCE, label_text = "", label_font = "Orbitron", label_text_size = KL_ARMY_TRAY_LABEL_TEXT_SIZE,
  debug_colors = false, debug_anchors = false, disable_chamfer = false) {
  _units_z = army_tray_height(model_height, height_clearance);
  _holes = [for (hole = army_tray_handle_holes(units.y)) KL_ARMY_TRAY_HANDLE_HOLES[hole]];
  _font = label_font == "Orbitron" ? KL_FONT_HEADING : KL_FONT_BODY;
  _fit_label = function (units_y) army_tray_label_fit(label_text, army_tray_label_units_max(units_y), label_text_size, _font);
  _label = label_text == "" ? undef : _fit_label(units.y);

  echo(str("Tray of ", units.x, "x", units.y, " units, ", _units_z, " height units with the handle. Needs a HomeRacker support of ", army_tray_support_units(units.y), " units and ", len(army_tray_pin_types(units)), " lock pins. The handle's pins go into hole ", _holes[0], " of one wall and ", _holes[1], " of the other."));
  if (!is_undef(_label)) {
    echo(str("Label of ", _label.units, " units with text size ", _label.size, ". Needs ", len(army_tray_label_pins(_label.units)), " headless lock pins."));
    if (_label.text != label_text) {
      _depths = [for (depth = [units.y + 1:1:KL_ARMY_TRAY_TABLE_DEPTH_MAX]) if (_fit_label(depth).text == label_text) depth];
      echo(str("WARNING: The label's text is too long and got cut off after \"", _label.text, "\". ", len(_depths) > 0 ? str("It fits trays from ", _depths[0], " units deep.") : "It fits no tray."));
    }
  }
  if (part == "label" && is_undef(_label)) echo("WARNING: Enter a label_text to get a label.");

  _print = part == "print";
  _size = army_tray_size(units);
  _wall_length = army_tray_wall_height(_units_z);

  _support_x = -(_size.x + BASE_UNIT) / 2 - KL_ARMY_TRAY_PRINT_GAP;
  _label_x = _support_x - (BASE_UNIT + HR_SLEEVE_WIDTH) / 2 - KL_ARMY_TRAY_PRINT_GAP;
  _pins_x = (is_undef(_label) ? _support_x - BASE_UNIT / 2 : _label_x - HR_SLEEVE_WIDTH / 2) - KL_ARMY_TRAY_PRINT_PIN_SPACING.x - KL_ARMY_TRAY_PRINT_GAP;

  if (part == "assembly") {
    army_tray_frame(units, _units_z, model_height, _label, _font, debug_colors, disable_chamfer, anchor = BOTTOM)
      if (debug_anchors) show_anchors();
    children();
  }
  if (part == "tray" || _print) children();
  if (part == "wall" || _print)
    for (side = _print ? [-1, 1] : [0]) translate(_print ? [_size.x + KL_ARMY_TRAY_PRINT_GAP, side * (_wall_length + KL_ARMY_TRAY_PRINT_GAP) / 2, 0] : [0, 0, 0])
      army_tray_wall(units.x, _units_z, model_height, debug_colors, disable_chamfer, anchor = FRONT, orient = FRONT)
        if (debug_anchors) show_anchors();
  if (part == "support" || _print)
    right(_print ? _support_x : 0) army_tray_support(units.y, debug_colors, disable_chamfer, anchor = BOTTOM)
      if (debug_anchors) show_anchors();
  if (part == "lockpins" || _print)
    right(_print ? _pins_x : 0) army_tray_print_pins(units, _label, debug_colors, anchor = BOTTOM)
      if (debug_anchors) show_anchors();
  if (!is_undef(_label) && (part == "label" || _print))
    right(_print ? _label_x : 0) army_tray_label(_label, _font, debug_colors, disable_chamfer, anchor = TOP, orient = DOWN)
      if (debug_anchors) show_anchors();
}

army_tray_parts(part, layout.units, model_height, height_clearance, label_text, label_font, label_text_size, debug_colors, debug_anchors, disable_chamfer)
  army_tray(groups, layout, recess_depth, grid_magnets, debug_colors, disable_chamfer, anchor = BOTTOM)
    if (debug_anchors && part != "assembly") show_anchors();
if (in_list(part, ["assembly", "tray"]) && show_models) army_tray_ghosts(groups, layout, recess_depth);
