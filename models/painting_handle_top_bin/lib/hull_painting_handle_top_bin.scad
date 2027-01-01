// Astronomican - Hull Painting Handle Top Bin
//
// Gridfinity bin that stores hull painting handle tops of one hull lying flat in pockets.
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

include <painting_handle_top_bin.scad>
include <../../painting_handle_top/lib/hull_painting_handle_top.scad>

/**
 * 🚜 hull_painting_handle_top_bin module
 *
 * Public, the module consumers call. BOSL2 attachable.
 * The hull counterpart of painting_handle_top_bin(): the same bin with rectangular pockets for hull_painting_handle_top() discs.
 *
 * Parameters:
 *   inner_length (number): measured inner length of the hull recess, same as the handle top.
 *   inner_width (number): measured inner width of the hull recess, same as the handle top.
 *   fit_clearance (number, default=0.6): gap between handle top and hull walls, same as the handle top.
 *   units_x (int, default=0): grid units along X; 0 picks the auto width, a width too narrow for one top widens with a warning.
 *   units_y (int, default=5): grid units along Y, the same for every bin in a stack; a depth too shallow for one top deepens with a warning.
 *   units_z (int, default=0): height units; 0 picks the lowest that stacks over the tops.
 *   wall_label (bool, default=true): press the hull size into the back wall.
 *   debug_colors (bool, default=false): color the bin parts and the pockets.
 *   anchor (vector, default=BOTTOM): BOSL2 anchor point.
 *   spin (number, default=0): BOSL2 spin rotation.
 *   orient (vector, default=UP): BOSL2 orientation vector.
 *
 * Produces:
 *   The bin in print orientation, Gridfinity feet down.
 *
 * Usage:
 *   hull_painting_handle_top_bin(inner_length = 65, inner_width = 54);
 */
module hull_painting_handle_top_bin(inner_length, inner_width, fit_clearance = KL_HULL_PAINTING_HANDLE_TOP_FIT_CLEARANCE, units_x = 0, units_y = 5, units_z = 0,
  wall_label = true, debug_colors = false, anchor = BOTTOM, spin = 0, orient = UP) {
  assert(is_num(inner_length) && is_num(inner_width), "inner_length and inner_width must be measured numbers");
  _disc = hull_painting_handle_top_disc(inner_length, inner_width, fit_clearance);
  painting_handle_top_bin(_disc[0], _disc[1], label = str(inner_length, "x", inner_width), units_x = units_x, units_y = units_y, units_z = units_z, wall_label = wall_label,
    corner_rounding = KL_HULL_INSERT_ROUNDING, debug_colors = debug_colors, anchor = anchor, spin = spin, orient = orient) children();
}
