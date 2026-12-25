// Astronomican - Painting Handle Fine Tip
//
// Magnetic fine tip that holds a magnetized part while priming, on a HomeRacker support as handle.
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


include <../../painting_handle_top/lib/painting_handle_top.scad>

KL_PAINTING_HANDLE_FINE_TIP_PRIMARY_COLOR = KL_PRAETORIAN_GOLD;
KL_PAINTING_HANDLE_FINE_TIP_NECK_RIM = KL_PRINTING_LAYER_WIDTH * 3;  // around the magnet along the neck
KL_PAINTING_HANDLE_FINE_TIP_TIP_RIM = KL_PRINTING_LAYER_WIDTH;       // single line at the very tip, so it reaches into narrow sockets
KL_PAINTING_HANDLE_FINE_TIP_NECK_LENGTH = 8;
KL_PAINTING_HANDLE_FINE_TIP_WALL = BASE_STRENGTH;                         // hollow cone wall, square to its 45° corners
KL_PAINTING_HANDLE_FINE_TIP_POCKET_FLOOR = KL_PRINTING_LAYER_HEIGHT * 3;  // between the magnet pocket and the hollow cone
KL_PAINTING_HANDLE_FINE_TIP_LEDGE_LEG = 5;                                // corner ledges overlap a support's flat end by about 1.5mm
KL_PAINTING_HANDLE_FINE_TIP_LEDGE_HEIGHT = 1;
// Magnet sizes as [diameter, height] by name
KL_PAINTING_HANDLE_FINE_TIP_MAGNETS = [["2x1", [2, 1]], ["3x1", [3, 1]], ["3x2", [3, 2]]];

/**
 * 🧲 painting_handle_fine_tip_magnet function
 *
 * Returns [diameter, height] of a magnet size from KL_PAINTING_HANDLE_FINE_TIP_MAGNETS.
 *
 * Parameters:
 *   name (string): magnet size as diameter x height, e.g. "3x2".
 *
 * Usage:
 *   painting_handle_fine_tip_magnet("3x2")  // [3, 2]
 */
function painting_handle_fine_tip_magnet(name) =
  let(_size = struct_val(KL_PAINTING_HANDLE_FINE_TIP_MAGNETS, name))
  assert(!is_undef(_size), str("Unknown magnet size ", name, ", use one of ", [for (entry = KL_PAINTING_HANDLE_FINE_TIP_MAGNETS) entry[0]]))
  _size;

/**
 * 📏 painting_handle_fine_tip_radius function
 *
 * Returns the radius of the neck: the magnet pocket plus three lines of rim.
 *
 * Parameters:
 *   magnet_diameter (number): magnet diameter.
 *
 * Usage:
 *   painting_handle_fine_tip_radius(3)  // 2.8
 */
function painting_handle_fine_tip_radius(magnet_diameter) = (magnet_diameter + KL_TOLERANCE) / 2 + KL_PAINTING_HANDLE_FINE_TIP_NECK_RIM;

/**
 * 🕳️ painting_handle_fine_tip_pocket_depth function
 *
 * Returns the magnet pocket depth: half the magnet height, rounded up to whole layers, so the magnet stands about half proud.
 *
 * Parameters:
 *   magnet_height (number): magnet height.
 *
 * Usage:
 *   painting_handle_fine_tip_pocket_depth(1)  // 0.6
 */
function painting_handle_fine_tip_pocket_depth(magnet_height) = ceil(magnet_height / 2 / KL_PRINTING_LAYER_HEIGHT - 1e-9) * KL_PRINTING_LAYER_HEIGHT;

/**
 * 📐 painting_handle_fine_tip_cone_height function
 *
 * Returns the height of the cone from neck to socket: the smallest listed magnet's 45° cone, so every listed size shares one height and wider necks meet the socket steeper.
 * A magnet smaller than every listed one keeps its own 45° cone.
 *
 * Parameters:
 *   magnet_diameter (number): magnet diameter.
 *
 * Usage:
 *   painting_handle_fine_tip_cone_height(3)  // 10.59
 */
function painting_handle_fine_tip_cone_height(magnet_diameter) =
  let(
    _baseline = min([for (entry = KL_PAINTING_HANDLE_FINE_TIP_MAGNETS) entry[1][0]]),
    _radius = painting_handle_fine_tip_radius(min(magnet_diameter, _baseline))
  )
  painting_handle_top_transition_height([_radius, _radius]);

/**
 * 📐 painting_handle_fine_tip_height function
 *
 * Returns the height of a fine tip from the socket's open end to the tip, without the proud magnet; the same for every listed magnet size.
 *
 * Parameters:
 *   magnet_diameter (number): magnet diameter.
 *   neck_length (number, default=8): straight neck length.
 *
 * Usage:
 *   painting_handle_fine_tip_height(3)  // 34.39
 */
function painting_handle_fine_tip_height(magnet_diameter, neck_length = KL_PAINTING_HANDLE_FINE_TIP_NECK_LENGTH) =
  KL_PAINTING_HANDLE_FINE_TIP_NECK_RIM - KL_PAINTING_HANDLE_FINE_TIP_TIP_RIM + neck_length + painting_handle_fine_tip_cone_height(magnet_diameter) + BASE_UNIT;

/**
 * 🖌️ painting_handle_fine_tip module
 *
 * Public, the module consumers call. BOSL2 attachable.
 * A HomeRacker connector socket that narrows into a round neck, which tapers at 45° to a single-line tip around a magnet pocket.
 * The cone is as tall as the smallest listed magnet's 45° cone, so tips of every listed size are the same height.
 * Holds one magnetized part, such as a weapon or arm, for priming; the magnet stands half proud, and magnets stacked on it reach into recessed sockets.
 * The cone is hollow with 2mm walls, so nothing bridges when printed socket down; corner ledges stop a support at the socket depth.
 *
 * Parameters:
 *   magnet_diameter (number, default=3): magnet diameter; the pocket adds 0.2mm.
 *   magnet_height (number, default=2): magnet height; the pocket takes half of it, rounded up to whole layers.
 *   neck_length (number, default=8): straight neck length between cone and tip, 0 for none.
 *   debug_colors (bool, default=false): color the body KL_SPACE_NAVY_BLUE, the ledges KL_INFANTRY_GREEN, and pocket, hollow, socket and lockpin holes KL_MARTIAN_RED.
 *   anchor (vector, default=BOTTOM): BOSL2 anchor point.
 *   spin (number, default=0): BOSL2 spin rotation.
 *   orient (vector, default=UP): BOSL2 orientation vector.
 *
 * Produces:
 *   The fine tip in print orientation, socket open end down.
 *
 * Usage:
 *   painting_handle_fine_tip();
 *   painting_handle_fine_tip(magnet_diameter = 2, magnet_height = 1, neck_length = 0);
 */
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
  // Hollow square pyramid: its corners run parallel to the cone's 45° corners, a wall's thickness in, and it stops short of the pocket
  _hollow_half = (KL_PAINTING_HANDLE_TOP_SOCKET_CORNER_RADIUS - KL_PAINTING_HANDLE_FINE_TIP_WALL * sqrt(2)) / sqrt(2);
  _hollow_depth = min(_hollow_half * sqrt(2), _junction - _pocket - KL_PAINTING_HANDLE_FINE_TIP_POCKET_FLOOR);
  _hollow_top = max(KL_EPSILON, _hollow_half * (1 - _hollow_depth / (_hollow_half * sqrt(2))));
  _ledge_corner = arm_side_length_inner / 2 + KL_EPSILON;
  _cut_color = debug_colors ? KL_MARTIAN_RED : KL_PAINTING_HANDLE_FINE_TIP_PRIMARY_COLOR;

  assert(_hollow_depth > 0, "The magnet pocket leaves no room for the hollow cone");

  attachable(anchor = anchor, spin = spin, orient = orient, region = [rect(KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH, chamfer = KL_BASE_CHAMFER)], h = _height, extent = false) {
    // built tip down, then turned socket down for printing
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
