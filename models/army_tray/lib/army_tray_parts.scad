// Astronomican - Army Tray Parts
//
// What the parts files of all army trays share: the console output, the part to show and the print layout.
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

include <army_tray.scad>

KL_ARMY_TRAY_PRINT_GAP = 5;

/**
 * 🖨️ army_tray_parts module
 *
 * Shows one part of a tray, all of them assembled or all of them laid out for printing, and lists what the tray needs in the console.
 * The tray itself is the child, standing on z = 0.
 *
 * Parameters:
 *   part (string): "assembly", "print", "tray", "wall", "support", "lockpins" or "label".
 *   units (list): [x, y] grid units of the tray.
 *   model_height (number): tallest model.
 *   height_clearance (number, default=20): room between the tallest model and the handle.
 *   label_text (string, default=""): text on the handle's label, empty for none.
 *   label_font (string, default="Orbitron"): "Orbitron" or "Source Code Pro".
 *   label_text_size (number, default=8): see army_tray_label_fit().
 *   debug_anchors (bool, default=false): show the BOSL2 anchors of every part but the tray.
 *
 * Usage:
 *   army_tray_parts("print", [1, 7], 50) army_tray(groups, layout, anchor = BOTTOM);
 */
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
  // left of the tray: support, label, lock pins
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
