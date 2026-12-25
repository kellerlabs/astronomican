include <BOSL2/std.scad>

/* [Magnet] */
// Magnet size as diameter x height in mm
magnet = "3x2";  // ["2x1", "3x1", "3x2"]
// Straight neck between cone and tip in mm, so the tip reaches past parts around a magnet; 0 for none
neck_length = 8;  // [0:1:20]

/* [Debug Parameters] */
// Color the body blue, the support ledges green, and pocket, hollow, socket and lockpin holes red
debug_colors = false;  // [false,true]
// Show the BOSL2 anchors
debug_anchors = false;  // [false,true]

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
// --- from constants.scad ---
KL_EPSILON = 0.01;
KL_PRINTING_LAYER_HEIGHT = 0.2;
KL_PRINTING_LAYER_WIDTH = 0.4;
KL_MARTIAN_RED = "#DE4343";
KL_PRAETORIAN_GOLD = "#CEA629";
KL_INFANTRY_GREEN = "#00AE42";
KL_SPACE_NAVY_BLUE = "#0078BF";
// --- from painting_handle_top.scad ---
KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH = connector_outer_side_length;
KL_PAINTING_HANDLE_TOP_SOCKET_CORNER_RADIUS = norm([KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH / 2, KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH / 2 - KL_BASE_CHAMFER]);
KL_PAINTING_HANDLE_TOP_TRANSITION_SEGMENTS = 128;
KL_PAINTING_HANDLE_TOP_TRANSITION_ANGLES = let(
  _corner = atan2(KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH / 2 - KL_BASE_CHAMFER, KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH / 2),
  _corners = [for (quadrant = [0:3]) each [90 * quadrant + _corner, 90 * quadrant + 90 - _corner]]
) sort(concat([for (i = [0:KL_PAINTING_HANDLE_TOP_TRANSITION_SEGMENTS - 1]) 360 * i / KL_PAINTING_HANDLE_TOP_TRANSITION_SEGMENTS], _corners));
// --- from painting_handle_fine_tip.scad ---
KL_PAINTING_HANDLE_FINE_TIP_PRIMARY_COLOR = KL_PRAETORIAN_GOLD;
KL_PAINTING_HANDLE_FINE_TIP_NECK_RIM = KL_PRINTING_LAYER_WIDTH * 3;
KL_PAINTING_HANDLE_FINE_TIP_TIP_RIM = KL_PRINTING_LAYER_WIDTH;
KL_PAINTING_HANDLE_FINE_TIP_NECK_LENGTH = 8;
KL_PAINTING_HANDLE_FINE_TIP_WALL = BASE_STRENGTH;
KL_PAINTING_HANDLE_FINE_TIP_POCKET_FLOOR = KL_PRINTING_LAYER_HEIGHT * 3;
KL_PAINTING_HANDLE_FINE_TIP_LEDGE_LEG = 5;
KL_PAINTING_HANDLE_FINE_TIP_LEDGE_HEIGHT = 1;
KL_PAINTING_HANDLE_FINE_TIP_MAGNETS = [["2x1", [2, 1]], ["3x1", [3, 1]], ["3x2", [3, 2]]];
$fn = 100;
_magnet = painting_handle_fine_tip_magnet(magnet);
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
function painting_handle_fine_tip_magnet(name) =
  let(_size = struct_val(KL_PAINTING_HANDLE_FINE_TIP_MAGNETS, name))
  assert(!is_undef(_size), str("Unknown magnet size ", name, ", use one of ", [for (entry = KL_PAINTING_HANDLE_FINE_TIP_MAGNETS) entry[0]]))
  _size;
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
module painting_handle_fine_tip(magnet_diameter = 3, magnet_height = 2, neck_length = KL_PAINTING_HANDLE_FINE_TIP_NECK_LENGTH, debug_colors = false,
  anchor = BOTTOM, spin = 0, orient = UP) {
  assert(magnet_diameter > 0 && magnet_height > 0, "magnet_diameter and magnet_height must be positive");
  assert(neck_length >= 0, "neck_length must not be negative");

  _hole = magnet_diameter + KL_TOLERANCE;
  _neck_radius = painting_handle_fine_tip_radius(magnet_diameter);
  _taper = KL_PAINTING_HANDLE_FINE_TIP_NECK_RIM - KL_PAINTING_HANDLE_FINE_TIP_TIP_RIM;
  _cone_start = _taper + neck_length;
  _junction = _cone_start + painting_handle_fine_tip_cone_height(magnet_diameter);
  _height = painting_handle_fine_tip_height(magnet_diameter, neck_length);
  _pocket = painting_handle_fine_tip_pocket_depth(magnet_height);
  _angles = KL_PAINTING_HANDLE_TOP_TRANSITION_ANGLES;
  _circle = function (radius)[for (angle = _angles) radius * [cos(angle), sin(angle)]];
  _levels = [
    [0, _circle(_hole / 2 + KL_PAINTING_HANDLE_FINE_TIP_TIP_RIM)],
    [_taper, _circle(_neck_radius)],
    if (neck_length > 0)[_cone_start, _circle(_neck_radius)],
    [_junction, [for (angle = _angles) painting_handle_top_socket_radius(angle) * [cos(angle), sin(angle)]]],
  ];

  _hollow_half = (KL_PAINTING_HANDLE_TOP_SOCKET_CORNER_RADIUS - KL_PAINTING_HANDLE_FINE_TIP_WALL * sqrt(2)) / sqrt(2);
  _hollow_depth = min(_hollow_half * sqrt(2), _junction - _pocket - KL_PAINTING_HANDLE_FINE_TIP_POCKET_FLOOR);
  _hollow_top = max(KL_EPSILON, _hollow_half * (1 - _hollow_depth / (_hollow_half * sqrt(2))));
  _ledge_corner = arm_side_length_inner / 2 + KL_EPSILON;
  _cut_color = debug_colors ? KL_MARTIAN_RED : KL_PAINTING_HANDLE_FINE_TIP_PRIMARY_COLOR;

  assert(_hollow_depth > 0, "The magnet pocket leaves no room for the hollow cone");

  attachable(anchor = anchor, spin = spin, orient = orient, region = [rect(KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH, chamfer = KL_BASE_CHAMFER)], h = _height, extent = false) {

    xrot(180) recolor(KL_PAINTING_HANDLE_FINE_TIP_PRIMARY_COLOR)
      diff()
        down(_height / 2)
          recolor(debug_colors ? KL_SPACE_NAVY_BLUE : KL_PAINTING_HANDLE_FINE_TIP_PRIMARY_COLOR)
            skin([for (level = _levels) level[1]], z = [for (level = _levels) level[0]], slices = 0) {
              align(BOTTOM, inside = true, shiftout = KL_EPSILON)
                recolor(_cut_color) cyl(d = _hole, h = _pocket + KL_EPSILON);
              position(TOP) tag("remove") recolor(_cut_color)
                skin([rect(2 * _hollow_top), rect(2 * _hollow_half)], z = [-_hollow_depth, KL_EPSILON], slices = 0);
              position(TOP) tag("keep") recolor(debug_colors ? KL_INFANTRY_GREEN : KL_PAINTING_HANDLE_FINE_TIP_PRIMARY_COLOR)
                for (quadrant = [0:3])
                  zrot(90 * quadrant) move([_ledge_corner, _ledge_corner, -KL_PAINTING_HANDLE_FINE_TIP_LEDGE_HEIGHT])
                    linear_extrude(KL_PAINTING_HANDLE_FINE_TIP_LEDGE_HEIGHT + KL_EPSILON)
                      polygon([[0, 0], [-KL_PAINTING_HANDLE_FINE_TIP_LEDGE_LEG, 0], [0, -KL_PAINTING_HANDLE_FINE_TIP_LEDGE_LEG]]);
              attach(TOP, BOTTOM, overlap = KL_EPSILON) recolor(KL_PAINTING_HANDLE_FINE_TIP_PRIMARY_COLOR) _painting_handle_socket_arm(_cut_color);
            }
    children();
  }
}

painting_handle_fine_tip(magnet_diameter = _magnet[0], magnet_height = _magnet[1], neck_length = neck_length, debug_colors = debug_colors) {
  if (debug_anchors) show_anchors();
}
