// Astronomican - Painting Handle Top
//
// Magnetic handle top that holds a base insert while painting, on a HomeRacker support as handle.
//
// MIT License
// Copyright (c) 2026 Patrick Pötz
//
// Permission is hereby granted, free of charge, to any person obtaining a copy
// of this software and associated documentation files (the "Software"), to deal
// in the Software without restriction, including without limitation the rights
// to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
// copies of the Software, and to permit persons to whom the Software is
// furnished to do so, subject to the following conditions:
//
// The above copyright notice and this permission notice shall be included in all
// copies or substantial portions of the Software.
//
// THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
// IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
// AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
// LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
// OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
// SOFTWARE.

include <BOSL2/std.scad>
include <homeracker/models/core/lib/connector.scad>
include <homeracker/models/essentials/lib/kl_cuboid.scad>
include <../../base_insert/lib/base_insert.scad>

KL_PAINTING_HANDLE_TOP_PRIMARY_COLOR = KL_PRAETORIAN_GOLD;
KL_PAINTING_HANDLE_TOP_CHAMFER = KL_PRINTING_LAYER_HEIGHT * 2;
KL_PAINTING_HANDLE_TOP_POCKET_SAG = KL_PRINTING_LAYER_HEIGHT;                                                              // the bridged pocket ceiling sags about a layer, so magnets still sit flush
KL_PAINTING_HANDLE_TOP_DISC_THICKNESS = KL_BASE_INSERT_MAGNET_HEIGHT + KL_PAINTING_HANDLE_TOP_POCKET_SAG + BASE_STRENGTH;  // fixed, so tops of one size are all alike
KL_PAINTING_HANDLE_TOP_RIB_WIDTH = 3;                                                                                      // cross of ribs from the arm to the rim
KL_PAINTING_HANDLE_TOP_RIB_HEIGHT = 2;
KL_PAINTING_HANDLE_TOP_RIB_ROUNDING = 1.5;  // rib ends at the rim; ribs shorter than this are left out
KL_PAINTING_HANDLE_TOP_RIB_CHAMFER = KL_PRINTING_LAYER_HEIGHT * 2;
KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH = connector_outer_side_length;
KL_PAINTING_HANDLE_TOP_SOCKET_CORNER_RADIUS = norm([KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH / 2, KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH / 2 - KL_BASE_CHAMFER]);
KL_PAINTING_HANDLE_TOP_TRANSITION_SEGMENTS = 128;
// Evenly spaced angles plus the arm's eight chamfer corners, so the transition reaches the exact corners
KL_PAINTING_HANDLE_TOP_TRANSITION_ANGLES = let(
  _corner = atan2(KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH / 2 - KL_BASE_CHAMFER, KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH / 2),
  _corners = [for (quadrant = [0:3]) each [90 * quadrant + _corner, 90 * quadrant + 90 - _corner]]
) sort(concat([for (i = [0:KL_PAINTING_HANDLE_TOP_TRANSITION_SEGMENTS - 1]) 360 * i / KL_PAINTING_HANDLE_TOP_TRANSITION_SEGMENTS], _corners));

/**
 * 📐 painting_handle_top_socket_radius function
 *
 * Returns the distance from the centre to the socket arm's chamfered square outline at the given angle.
 * The transition pairs each disc point with this outline point at the same angle, so every face rises straight outward.
 *
 * Parameters:
 *   angle (number): angle in degrees from the X axis.
 *
 * Usage:
 *   painting_handle_top_socket_radius(0)  // 9.6
 */
function painting_handle_top_socket_radius(angle) =
  let(_half = KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH / 2, _cos = abs(cos(angle)), _sin = abs(sin(angle)))
  min(_cos > 0 ? _half / _cos : _half / _sin, _sin > 0 ? _half / _sin : _half / _cos, (2 * _half - KL_BASE_CHAMFER) / (_cos + _sin));

/**
 * 📏 painting_handle_top_transition_height function
 *
 * Returns the height of the round-to-square transition a disc needs under socket arm corners that reach past its edge.
 * It equals the largest outward step from disc to arm, so the corners overhang at no more than 45°; discs that hold the whole arm return 0.
 *
 * Parameters:
 *   semi_axes ([number, number]): semi-length and semi-width of the disc; equal values for a round disc.
 *   exponent (number, default=2): superellipse exponent of the disc outline.
 *   corner_rounding (number, default=0): corner radius of a rectangular disc.
 *
 * Usage:
 *   painting_handle_top_transition_height([11.08, 11.08])  // 1.81
 */
function painting_handle_top_transition_height(semi_axes, exponent = 2, corner_rounding = 0) =
  _painting_handle_top_transition_height(function (angle) superellipse_radius(semi_axes, exponent, angle, corner_rounding));

// The same for any disc outline, given as its distance from the centre at an angle
function _painting_handle_top_transition_height(radius_at) =
  max(0, max([for (angle = KL_PAINTING_HANDLE_TOP_TRANSITION_ANGLES) painting_handle_top_socket_radius(angle) - radius_at(angle)]));

/**
 * 🥏 painting_handle_top_disc function
 *
 * Returns [semi_axes, exponent] of the handle top disc for a bases.json entry: its outline seen from above.
 *
 * Parameters:
 *   base (object): a measured bases.json entry, round or oval.
 *
 * Usage:
 *   painting_handle_top_disc(round_base(25))  // [[11.08, 11.08], 2]
 */
function painting_handle_top_disc(base) =
  base.shape == "oval"
  ? [([base.inner_opening_length, base.inner_opening_width] - [KL_TOLERANCE, KL_TOLERANCE]) / 2, is_undef(base.inner_shape_exponent) ? KL_BASE_INSERT_OVAL_SHAPE_EXPONENT : base.inner_shape_exponent]
  : let(_radius = (base.inner_opening_diameter - KL_TOLERANCE) / 2)[[_radius, _radius], 2];

/**
 * 📐 painting_handle_top_height function
 *
 * Returns the overall height of a handle top, disc to the arm's open end.
 *
 * Parameters:
 *   semi_axes ([number, number]): semi-length and semi-width of the disc.
 *   exponent (number, default=2): superellipse exponent of the disc outline.
 *   corner_rounding (number, default=0): corner radius of a rectangular disc.
 *
 * Usage:
 *   painting_handle_top_height([11.08, 11.08])  // 21.01
 */
function painting_handle_top_height(semi_axes, exponent = 2, corner_rounding = 0) =
  KL_PAINTING_HANDLE_TOP_DISC_THICKNESS + painting_handle_top_transition_height(semi_axes, exponent, corner_rounding) + BASE_UNIT;

/**
 * 🧩 _painting_handle_vnf_copies function
 *
 * Internal, for the stand and the top bin. Returns one VNF holding a copy of vnf at every offset, without merging vertices.
 * Keeps hundreds of identical cutters cheap to evaluate.
 *
 * Usage:
 *   vnf_polyhedron(_painting_handle_vnf_copies(cube_vnf, [[0, 0, 0], [20, 0, 0]]));
 */
function _painting_handle_vnf_copies(vnf, offsets) =
  let(_count = len(vnf[0]))
  [
    [for (offset = offsets, vertex = vnf[0]) vertex + offset],
    [for (i = idx(offsets), face = vnf[1])[for (index = face) index + i * _count]],
  ];

/**
 * 🎨 painting_handle_top module
 *
 * Public, the module consumers call. BOSL2 attachable.
 * A disc as wide as the insert's tray side, with magnet pockets open on top, and a HomeRacker connector arm below it.
 * A cross of ribs runs from the arm to the rim, left out where the arm nearly reaches the rim.
 * A standard HomeRacker support plugs into the arm as the handle, locked by a lockpin through either axis.
 * Magnet positions come from magnet_layout(), so they meet the insert's magnets; glue them flush, North pole up.
 * Under arm corners that reach past the disc, a transition morphs the disc into the arm's square with no overhang past 45°, so the handle top prints top face down without supports.
 * The arm stays inside the disc's footprint wherever it fits, so spray reaches the whole base.
 *
 * Parameters:
 *   inner_diameter (number): measured inner diameter at the deep end of the base hollow; positions the magnets.
 *   inner_opening_diameter (number, default=undef): measured inner diameter at the open rim; sets the disc size, undef uses inner_diameter.
 *   magnet_count (int, default=1): number of magnets, capped at what fits; must match the insert.
 *   magnet_diameter (number, default=6): magnet diameter.
 *   magnet_height (number, default=2): magnet height up to 2mm, which the fixed disc thickness holds; the pocket adds one layer for its sagging ceiling.
 *   magnet_ring_radius (number, default=undef): explicit ring radius for magnet_count > 1; must match the insert.
 *   magnet_ring_fraction (number, default=2/3): ring radius as a fraction of the inner radius; must match the insert.
 *   inner_nub_diameter (number, default=undef): diameter of a nub in the hollow's centre, which moves the insert's magnets; must match the insert.
 *   debug_colors (bool, default=false): color the disc KL_INFANTRY_GREEN, the transition KL_SPACE_NAVY_BLUE, and pockets, socket and lockpin holes KL_MARTIAN_RED.
 *   disable_chamfer (bool, default=false): drop the disc and pocket chamfers.
 *   anchor (vector, default=BOTTOM): BOSL2 anchor point.
 *   spin (number, default=0): BOSL2 spin rotation.
 *   orient (vector, default=UP): BOSL2 orientation vector.
 *
 * Produces:
 *   The handle top in print orientation, magnet face down, with children attached to the outline of disc and arm seen from above.
 *
 * Usage:
 *   painting_handle_top(inner_diameter = 21.38, inner_opening_diameter = 22.36);
 *   painting_handle_top(inner_diameter = 59.85, inner_opening_diameter = 61.53, magnet_count = 3);
 */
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

/**
 * 🥚 oval_painting_handle_top module
 *
 * Public, the module consumers call. BOSL2 attachable.
 * The oval counterpart of painting_handle_top(): a superellipse disc as wide as the oval insert's tray side.
 * Magnet positions come from oval_base_magnet_positions(), so they meet the oval insert's magnets.
 *
 * Parameters:
 *   inner_length (number): measured inner length at the deep end of the base hollow; positions the magnets.
 *   inner_width (number): measured inner width at the deep end of the base hollow; positions the magnets.
 *   inner_opening_length (number, default=undef): measured inner length at the open rim; sets the disc size, undef uses inner_length.
 *   inner_opening_width (number, default=undef): measured inner width at the open rim; sets the disc size, undef uses inner_width.
 *   shape_exponent (number, default=2): superellipse exponent of the base outline, same as the insert.
 *   magnet_count (int, default=2): 2 or 4, as on the insert; others fall to the nearest that fits with a warning.
 *   magnet_diameter (number, default=6): magnet diameter.
 *   magnet_height (number, default=2): magnet height; the pocket adds one layer for its sagging ceiling.
 *   magnet_ring_fraction (number, default=2/3): magnet ellipse as a fraction of the inner length and width; must match the insert.
 *   magnet_positions (list, default=undef): [x, y] magnet centres from bases.json, overriding the layout; must match the insert.
 *   inner_nub_diameter (number, default=undef): diameter of a nub in the hollow's centre, which moves the insert's magnets; must match the insert.
 *   debug_colors (bool, default=false): color the disc, transition and cuts as painting_handle_top() does.
 *   disable_chamfer (bool, default=false): drop the disc and pocket chamfers.
 *   anchor (vector, default=BOTTOM): BOSL2 anchor point.
 *   spin (number, default=0): BOSL2 spin rotation.
 *   orient (vector, default=UP): BOSL2 orientation vector.
 *
 * Produces:
 *   The handle top in print orientation, magnet face down, long axis along X.
 *
 * Usage:
 *   oval_painting_handle_top(inner_length = 54.62, inner_width = 30.16, inner_opening_length = 56.89, inner_opening_width = 31.75, shape_exponent = 2.2);
 */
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

// Round and oval tops: the shared body on a superellipse disc
module _superellipse_painting_handle_top(semi_axes, exponent, positions, magnet_diameter, magnet_height, debug_colors, disable_chamfer, anchor, spin, orient)
  _painting_handle_top(function (inset) superellipse(semi_axes - [inset, inset], exponent), function (angle) superellipse_radius(semi_axes, exponent, angle),
    positions, magnet_diameter, magnet_height, debug_colors, disable_chamfer, anchor, spin, orient) children();

// Shared body: a disc with pockets at the given positions, a transition where needed, and the socket arm
// outline(inset) returns the disc's path, radius_at(angle) its distance from the centre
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
  // Height and inset of the disc outline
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

// HomeRacker connector arm, shared with the fine tip: a support plugs in from the open end, a lockpin crosses it in either axis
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
