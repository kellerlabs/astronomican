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


include <../../painting_handle_top/lib/painting_handle_top.scad>

KL_PAINTING_HANDLE_FINE_TIP_PRIMARY_COLOR = KL_PRAETORIAN_GOLD;
KL_PAINTING_HANDLE_FINE_TIP_RIM = KL_PRINTING_LAYER_WIDTH * 3;  // three lines, so the tip stands on the bed with a brim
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
 * Returns the radius of the tip: the magnet pocket plus three lines of rim.
 *
 * Parameters:
 *   magnet_diameter (number): magnet diameter.
 *
 * Usage:
 *   painting_handle_fine_tip_radius(3)  // 2.8
 */
function painting_handle_fine_tip_radius(magnet_diameter) = (magnet_diameter + KL_TOLERANCE) / 2 + KL_PAINTING_HANDLE_FINE_TIP_RIM;

/**
 * 📐 painting_handle_fine_tip_height function
 *
 * Returns the overall height of a fine tip, tip to the arm's open end.
 *
 * Parameters:
 *   magnet_diameter (number): magnet diameter.
 *
 * Usage:
 *   painting_handle_fine_tip_height(3)  // 25.09
 */
function painting_handle_fine_tip_height(magnet_diameter) =
  let(_radius = painting_handle_fine_tip_radius(magnet_diameter)) painting_handle_top_transition_height([_radius, _radius]) + BASE_UNIT;

/**
 * 🖌️ painting_handle_fine_tip module
 *
 * Public, the module consumers call. BOSL2 attachable.
 * A round tip with a flush magnet pocket that widens into a HomeRacker connector arm with no overhang past 45°.
 * Holds one magnetized part, such as a weapon or arm, for priming; magnets stacked on the tip reach into recessed sockets.
 * Prints tip down with a brim, no supports needed.
 *
 * Parameters:
 *   magnet_diameter (number, default=3): magnet diameter; the pocket adds 0.2mm.
 *   magnet_height (number, default=2): magnet height; the pocket is as deep, so the magnet sits flush.
 *   debug_colors (bool, default=false): color the cone KL_SPACE_NAVY_BLUE, and pocket, socket and lockpin holes KL_MARTIAN_RED.
 *   anchor (vector, default=BOTTOM): BOSL2 anchor point.
 *   spin (number, default=0): BOSL2 spin rotation.
 *   orient (vector, default=UP): BOSL2 orientation vector.
 *
 * Produces:
 *   The fine tip in print orientation, magnet face down.
 *
 * Usage:
 *   painting_handle_fine_tip();
 *   painting_handle_fine_tip(magnet_diameter = 2, magnet_height = 1);
 */
module painting_handle_fine_tip(magnet_diameter = 3, magnet_height = 2, debug_colors = false, anchor = BOTTOM, spin = 0, orient = UP) {
  _radius = painting_handle_fine_tip_radius(magnet_diameter);
  _cone_height = painting_handle_top_transition_height([_radius, _radius]);
  _height = painting_handle_fine_tip_height(magnet_diameter);
  _angles = KL_PAINTING_HANDLE_TOP_TRANSITION_ANGLES;
  _cut_color = debug_colors ? KL_MARTIAN_RED : KL_PAINTING_HANDLE_FINE_TIP_PRIMARY_COLOR;

  assert(magnet_diameter > 0 && magnet_height > 0, "magnet_diameter and magnet_height must be positive");
  assert(_cone_height > magnet_height, str("A ", magnet_diameter, "mm magnet leaves too little cone for its pocket"));

  attachable(anchor = anchor, spin = spin, orient = orient, region = [rect(KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH, chamfer = KL_BASE_CHAMFER)], h = _height, extent = false) {
    recolor(KL_PAINTING_HANDLE_FINE_TIP_PRIMARY_COLOR)
      diff()
        down(_height / 2)
          recolor(debug_colors ? KL_SPACE_NAVY_BLUE : KL_PAINTING_HANDLE_FINE_TIP_PRIMARY_COLOR)
            skin([[for (angle = _angles) _radius * [cos(angle), sin(angle)]], [for (angle = _angles) painting_handle_top_socket_radius(angle) * [cos(angle), sin(angle)]]],
              z = [0, _cone_height], slices = 0) {
              align(BOTTOM, inside = true, shiftout = KL_EPSILON)
                recolor(_cut_color) cyl(d = magnet_diameter + KL_TOLERANCE, h = magnet_height + KL_EPSILON);
              attach(TOP, BOTTOM, overlap = KL_EPSILON) recolor(KL_PAINTING_HANDLE_FINE_TIP_PRIMARY_COLOR) _painting_handle_socket_arm(_cut_color);
            }
    children();
  }
}
