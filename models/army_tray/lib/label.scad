// Astronomican - Army Tray Label
//
// HomeRacker sleeve that sits on a tray's handle from above and carries the unit's name, flush in a second color.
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
include <homeracker/models/essentials/lib/kl_fonts.scad>
include <homeracker/models/sleeve/lib/sleeve.scad>
include <../../essentials/lib/constants.scad>

KL_ARMY_TRAY_LABEL_COLOR = KL_MARTIAN_RED;
KL_ARMY_TRAY_LABEL_TEXT_COLOR = KL_IVORY_WHITE;
KL_ARMY_TRAY_LABEL_TEXT_SIZE = 8;
KL_ARMY_TRAY_LABEL_TEXT_SIZE_MIN = 5;    // strokes of smaller letters get thinner than a line
KL_ARMY_TRAY_LABEL_TEXT_SIZE_MAX = 9.5;  // letters like g and Ä stay on the flat part of the sleeve
KL_ARMY_TRAY_LABEL_TEXT_DEPTH = KL_PRINTING_LAYER_HEIGHT * 5;
KL_ARMY_TRAY_LABEL_MARGIN = KL_BASE_CHAMFER + 1;  // from the text to the ends of the sleeve
KL_ARMY_TRAY_LABEL_FN = 24;

/**
 * 🏷️ army_tray_label_fit function
 *
 * Returns how a text goes on a label of at most units_max HomeRacker units, as an object:
 *   units (int): length of the label. Odd or even like units_max, so the same number of holes stays free on both sides.
 *   size (number): text size. Shrinks where the text doesn't fit, down to KL_ARMY_TRAY_LABEL_TEXT_SIZE_MIN.
 *   text (string): what fits at that size, whole letters only.
 *
 * Usage:
 *   army_tray_label_fit("Infantry", 16)  // units = 4, size = 8, text = "Infantry"
 */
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

// Drops letters from the end until the text fits
function _army_tray_label_cut(text, fits) = text == "" || (fits(text) && text[len(text) - 1] != " ") ? text : _army_tray_label_cut(substr(text, 0, len(text) - 1), fits);

function _army_tray_label_length(units) = units * BASE_UNIT - KL_TOLERANCE;

/**
 * 🏷️ army_tray_label_pins function
 *
 * Returns where the headless lock pins sit along a label, from its middle. One on a label of one unit, otherwise one at each end.
 */
function army_tray_label_pins(units) = units == 1 ? [0] : [-1, 1] * (units - 1) * BASE_UNIT / 2;

/**
 * 🏷️ army_tray_label module
 *
 * BOSL2 attachable. The label along Y with its text on TOP, print it with that face down. "support" is the middle of the support inside.
 *
 * Parameters:
 *   fit (object): see army_tray_label_fit().
 *   font (string, default=KL_FONT_HEADING): the one army_tray_label_fit() got.
 *
 * Usage:
 *   army_tray_label(army_tray_label_fit("Infantry", 16));
 */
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

// Height of the uppercase letters. They sit in the middle of the label, whatever reaches below the line.
function _army_tray_label_cap_height(size, font) = textmetrics("H", size = size, font = font).ascent;

module _army_tray_label_text(fit, font, height) {
  linear_extrude(height) zrot(90) fwd(_army_tray_label_cap_height(fit.size, font) / 2) text(fit.text, size = fit.size, font = font, halign = "center", valign = "baseline", $fn = KL_ARMY_TRAY_LABEL_FN);
}
