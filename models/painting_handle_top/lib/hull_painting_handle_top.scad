// Astronomican - Hull Painting Handle Top
//
// Magnetic handle top that reaches into a vehicle's recessed underside and holds its hull insert while painting.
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

include <painting_handle_top.scad>
include <../../base_insert/lib/hull_insert.scad>

KL_HULL_PAINTING_HANDLE_TOP_FIT_CLEARANCE = 0.6;  // slides in and out of the hull, measured hulls are off by a tenth or two

/**
 * 🥏 hull_painting_handle_top_disc function
 *
 * Returns [semi_axes, exponent] of the hull handle top disc, like painting_handle_top_disc(); the exponent INF stands for a rectangle.
 *
 * Parameters:
 *   inner_length (number): measured inner length of the hull recess.
 *   inner_width (number): measured inner width of the hull recess.
 *   fit_clearance (number, default=0.6): gap left between disc and hull walls, both sides together.
 *
 * Usage:
 *   hull_painting_handle_top_disc(65, 54)  // [[32.2, 26.7], INF]
 */
function hull_painting_handle_top_disc(inner_length, inner_width, fit_clearance = KL_HULL_PAINTING_HANDLE_TOP_FIT_CLEARANCE) =
  [([inner_length, inner_width] - [fit_clearance, fit_clearance]) / 2, INF];

/**
 * 🚜 hull_painting_handle_top module
 *
 * Public, the module consumers call. BOSL2 attachable.
 * The hull counterpart of painting_handle_top(): a rectangular disc with the insert's rounded corners that reaches into the recess below a hull_insert(), so the hull's walls keep the vehicle from sliding.
 * The disc is thicker than the recess, so ribs and socket stay outside and the hull's rim hangs free.
 * Magnet positions come from hull_magnet_positions(), so they meet the insert's magnets; glue them flush, North pole up.
 *
 * Parameters:
 *   inner_length (number): measured inner length of the hull recess, same as the insert.
 *   inner_width (number): measured inner width of the hull recess, same as the insert.
 *   recess (number, default=2): distance from the hull's rim up to the insert; warns when the disc is too thin to fill it.
 *   magnet_diameter (number, default=6): magnet diameter.
 *   magnet_height (number, default=2): magnet height up to 2mm; the pocket adds one layer for its sagging ceiling.
 *   magnet_ring_fraction (number, default=2/3): magnet rectangle as a fraction of the inner length and width; must match the insert.
 *   fit_clearance (number, default=0.6): gap left between disc and hull walls, both sides together.
 *   debug_colors (bool, default=false): color the disc, transition and cuts as painting_handle_top() does.
 *   disable_chamfer (bool, default=false): drop the disc and pocket chamfers.
 *   anchor (vector, default=BOTTOM): BOSL2 anchor point.
 *   spin (number, default=0): BOSL2 spin rotation.
 *   orient (vector, default=UP): BOSL2 orientation vector.
 *
 * Produces:
 *   The handle top in print orientation, magnet face down, length along X.
 *
 * Usage:
 *   hull_painting_handle_top(inner_length = 65, inner_width = 54);
 */
module hull_painting_handle_top(inner_length, inner_width, recess = KL_HULL_INSERT_RECESS,
  magnet_diameter = KL_BASE_INSERT_MAGNET_DIAMETER, magnet_height = KL_BASE_INSERT_MAGNET_HEIGHT, magnet_ring_fraction = KL_BASE_INSERT_MAGNET_RING_FRACTION,
  fit_clearance = KL_HULL_PAINTING_HANDLE_TOP_FIT_CLEARANCE, debug_colors = false, disable_chamfer = false, anchor = BOTTOM, spin = 0, orient = UP) {

  assert(is_num(inner_length) && is_num(inner_width), "inner_length and inner_width must be measured numbers");
  _disc = hull_painting_handle_top_disc(inner_length, inner_width, fit_clearance);
  _positions = hull_magnet_positions(inner_length, inner_width, magnet_diameter, magnet_ring_fraction);
  if (recess >= KL_PAINTING_HANDLE_TOP_DISC_THICKNESS)
    echo(str("WARNING: a ", recess, "mm recess swallows the ", KL_PAINTING_HANDLE_TOP_DISC_THICKNESS, "mm disc, so its ribs reach into the hull"));

  _painting_handle_top(
    function (inset) rect(2 * (_disc[0] - [inset, inset]), rounding = KL_HULL_INSERT_ROUNDING - inset, $fn = 64),
    function (angle) superellipse_radius(_disc[0], _disc[1], angle, KL_HULL_INSERT_ROUNDING),
    _positions, magnet_diameter, magnet_height, debug_colors, disable_chamfer, anchor, spin, orient
  ) children();
}
