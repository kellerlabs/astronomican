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

include <BOSL2/std.scad>
include <homeracker/models/core/lib/connector.scad>
include <../../base_insert/lib/base_insert.scad>

KL_PAINTING_HANDLE_TOP_PRIMARY_COLOR = KL_PRAETORIAN_GOLD;
KL_PAINTING_HANDLE_TOP_CHAMFER = KL_PRINTING_LAYER_HEIGHT * 2;
KL_PAINTING_HANDLE_TOP_POCKET_SAG = KL_PRINTING_LAYER_HEIGHT;  // the bridged pocket ceiling sags about a layer, so magnets still sit flush
KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH = connector_outer_side_length;
KL_PAINTING_HANDLE_TOP_SOCKET_CORNER_RADIUS = norm([KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH / 2, KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH / 2 - BASE_CHAMFER]);
KL_PAINTING_HANDLE_TOP_TRANSITION_SEGMENTS = 128;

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
  min(_cos > 0 ? _half / _cos : _half / _sin, _sin > 0 ? _half / _sin : _half / _cos, (2 * _half - BASE_CHAMFER) / (_cos + _sin));

/**
 * 📏 painting_handle_top_transition_height function
 *
 * Returns the height of the round-to-square transition a disc needs under socket arm corners that reach past its edge.
 * The corners overhang at 45°; discs that hold the whole arm return 0.
 *
 * Parameters:
 *   disc_radius (number): radius of the disc.
 *
 * Usage:
 *   painting_handle_top_transition_height(11.08)  // 1.81
 */
function painting_handle_top_transition_height(disc_radius) =
  max(0, KL_PAINTING_HANDLE_TOP_SOCKET_CORNER_RADIUS - disc_radius);

/**
 * 🎨 painting_handle_top module
 *
 * Public, the module consumers call. BOSL2 attachable.
 * A disc as wide as the insert's tray side, with magnet pockets open on top, and a HomeRacker connector arm below it.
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
 *   magnet_height (number, default=2): magnet height; the pocket adds one layer for its sagging ceiling.
 *   magnet_ring_radius (number, default=undef): explicit ring radius for magnet_count > 1; must match the insert.
 *   magnet_ring_fraction (number, default=2/3): ring radius as a fraction of the inner radius; must match the insert.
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
  magnet_ring_radius = undef, magnet_ring_fraction = KL_BASE_INSERT_MAGNET_RING_FRACTION,
  debug_colors = false, disable_chamfer = false, anchor = BOTTOM, spin = 0, orient = UP) {

  assert(is_num(inner_diameter), "inner_diameter must be a measured number");
  assert(is_int(magnet_count) && magnet_count >= 1, "magnet_count must be a positive integer");

  _diameter = (is_undef(inner_opening_diameter) ? inner_diameter : inner_opening_diameter) - KL_TOLERANCE;
  _pocket_depth = magnet_height + KL_PAINTING_HANDLE_TOP_POCKET_SAG;
  _thickness = _pocket_depth + BASE_STRENGTH;
  _transition_height = painting_handle_top_transition_height(_diameter / 2);
  _height = _thickness + _transition_height + BASE_UNIT;
  _hole_diameter = magnet_diameter + KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE;
  _chamfer = disable_chamfer ? 0 : KL_PAINTING_HANDLE_TOP_CHAMFER;
  _layout = magnet_layout(inner_diameter, magnet_count, magnet_diameter, magnet_ring_radius, magnet_ring_fraction);
  _magnet_count = _layout[0];
  _ring_radius = _layout[1];
  _cut_color = debug_colors ? KL_MARTIAN_RED : KL_PAINTING_HANDLE_TOP_PRIMARY_COLOR;
  _socket_profile = rect(KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH, chamfer = BASE_CHAMFER);
  _transition_angles = [for (i = [0:KL_PAINTING_HANDLE_TOP_TRANSITION_SEGMENTS - 1]) 360 * i / KL_PAINTING_HANDLE_TOP_TRANSITION_SEGMENTS];
  _transition_disc = [for (angle = _transition_angles) _diameter / 2 * [cos(angle), sin(angle)]];
  _transition_socket = [for (angle = _transition_angles) painting_handle_top_socket_radius(angle) * [cos(angle), sin(angle)]];

  assert(is_undef(inner_opening_diameter) || inner_opening_diameter >= inner_diameter, "inner_opening_diameter must not be smaller than inner_diameter");
  assert(_magnet_count >= 1, str("A ", inner_diameter, "mm hollow is too small for a ", magnet_diameter, "mm magnet"));
  if (magnet_count > _magnet_count)
    echo(str("WARNING: a ", inner_diameter, "mm hollow fits at most ", _magnet_count, " magnets of ", magnet_diameter, "mm on a ", _ring_radius, "mm ring, rendering ", _magnet_count, " instead of ", magnet_count));

  attachable(anchor = anchor, spin = spin, orient = orient, region = union(circle(d = _diameter), _socket_profile), h = _height, extent = false) {
    recolor(KL_PAINTING_HANDLE_TOP_PRIMARY_COLOR)
      diff()
        down(_height / 2)
          recolor(debug_colors ? KL_INFANTRY_GREEN : KL_PAINTING_HANDLE_TOP_PRIMARY_COLOR) cyl(d = _diameter, h = _thickness, chamfer1 = _chamfer, chamfer2 = _transition_height > 0 ? 0 : _chamfer, anchor = BOTTOM) {
            align(BOTTOM, inside = true, shiftout = KL_EPSILON)
              zrot_copies(n = _magnet_count, r = _ring_radius)
                recolor(_cut_color) cyl(d = _hole_diameter, h = _pocket_depth + KL_EPSILON, chamfer1 = -_chamfer);
            if (_transition_height > 0)
              attach(TOP, BOTTOM, overlap = KL_EPSILON)
                recolor(debug_colors ? KL_SPACE_NAVY_BLUE : KL_PAINTING_HANDLE_TOP_PRIMARY_COLOR) skin([_transition_disc, _transition_socket], z = [0, _transition_height + KL_EPSILON], slices = 0)
                  attach(TOP, BOTTOM, overlap = KL_EPSILON) recolor(KL_PAINTING_HANDLE_TOP_PRIMARY_COLOR) _socket_arm();
            else
              attach(TOP, BOTTOM, overlap = KL_EPSILON) recolor(KL_PAINTING_HANDLE_TOP_PRIMARY_COLOR) _socket_arm();
          }
    children();
  }

  // HomeRacker connector arm: a support plugs in from the open end, a lockpin crosses it in either axis
  module _socket_arm() {
    cuboid([KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH, KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH, BASE_UNIT], chamfer = BASE_CHAMFER, except = BOTTOM) {
      align(TOP, inside = true, shiftout = KL_EPSILON)
        recolor(_cut_color) cuboid([arm_side_length_inner, arm_side_length_inner, BASE_UNIT], chamfer = BASE_CHAMFER, edges = BOTTOM);
      tag("remove") recolor(_cut_color) {
        lockpin_hole(depth = KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH + KL_EPSILON, orient = FRONT);
        lockpin_hole(depth = KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH + KL_EPSILON, orient = RIGHT);
      }
    }
  }
}
