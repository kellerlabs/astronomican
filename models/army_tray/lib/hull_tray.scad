// Astronomican - Hull Tray
//
// Gridfinity tray that carries one vehicle with a hull insert and its magnetized weapons, with the walls and handle of the army tray.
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
include <../../base_insert/lib/hull_insert.scad>

KL_HULL_TRAY_PLATE_HEIGHT = KL_HULL_INSERT_RECESS + KL_PRINTING_LAYER_HEIGHT * 3;  // lifts the hull off the floor, a printed insert sits up to 2.26mm above the rim
KL_HULL_TRAY_FIT_CLEARANCE = 0.6;                                                  // between plate and hull, like the hull handle top
KL_HULL_TRAY_SIDE_CLEARANCE = 1;                                                   // hull to the tray's sides
KL_HULL_TRAY_END_CLEARANCE = 3;                                                    // hull to the lock pin blocks behind it
KL_HULL_TRAY_WEAPON_STRIP = 20;                                                    // least depth in front of the hull for weapons
KL_HULL_TRAY_ARROW_WIDTH = 20;
KL_HULL_TRAY_ARROW_DEPTH = KL_PRINTING_LAYER_HEIGHT * 3;

/**
 * 🗂️ hull_tray_layout function
 *
 * Returns object(units, plate_y, placements) for the smallest tray that takes a hull with its weapons in front: grid units, the middle of the plate along Y and the weapons as in army_tray_layout().
 * The hull's deep end points to the front and the hull stands as far back as it goes. The weapons stand in one row, all along X or all along Y, whichever gives the smaller tray that fits the largest crate. A load too large for it renders with a warning.
 *
 * Parameters:
 *   hull (object): entry of hulls.json, see hull_by_name().
 *   weapons (list, default=[]): see army_tray_tip_group() and army_tray_pedestal_group().
 *
 * Usage:
 *   hull_tray_layout(hull_by_name("Martian hover tank 65x54")).units  // [3, 5]
 */
function hull_tray_layout(hull, weapons = []) =
  assert(is_num(hull.outer_width) && is_num(hull.outer_length) && is_num(hull.outer_height) && is_num(hull.deep_end_overhang),
    "The hull's outer_width, outer_length, outer_height and deep_end_overhang must be measured, add them to data/hulls.json")
  let(
    _layouts = [for (turned = [false, true]) _hull_tray_row(hull, weapons, turned)],
    _fitting = [for (layout = _layouts) if (max(layout.units) <= KL_ARMY_TRAY_UNITS_X_MAX) layout],
    _candidates = len(_fitting) > 0 ? _fitting : _layouts,
    _smallest = _candidates[min_index([for (layout = _candidates) layout.units.x * layout.units.y])]
  )
  len(_fitting) > 0 ? _smallest
  : echo(str("WARNING: The tray takes ", _smallest.units.x, "x", _smallest.units.y, " units, the largest crate has ", KL_ARMY_TRAY_UNITS_X_MAX, "x", KL_ARMY_TRAY_UNITS_X_MAX, ". Split the weapons over several trays.")) _smallest;

// Layout with the weapons along Y, or along X when turned
function _hull_tray_row(hull, weapons, turned) =
  let(
    _items = [for (i = idx(weapons)) each repeat(i, weapons[i].count)],
    _sizes = [for (item = _items) let(_size = 2 * weapons[item].semi_axes) turned ? [_size.y, _size.x] : _size],
    _clearances = [for (item = _items) weapons[item].clearance],
    // space before the first weapon, between two of them and after the last one
    _gaps = [for (i = [0:len(_items)]) max(i > 0 ? _clearances[i - 1] : 0, i < len(_items) ? _clearances[i] : 0)],
    _row = sum([for (size = _sizes) size.x], 0) + sum(_gaps),
    _strip = max([KL_HULL_TRAY_WEAPON_STRIP, each [for (i = idx(_items)) _sizes[i].y + 2 * _clearances[i]]]),
    _needed = [max(hull.outer_width + 2 * KL_HULL_TRAY_SIDE_CLEARANCE, _row), hull.outer_length + 2 * KL_ARMY_TRAY_ANCHOR_DEPTH + KL_HULL_TRAY_END_CLEARANCE + _strip],
    _units = [for (size = _needed) max(KL_ARMY_TRAY_UNITS_Y_MIN, ceil((size + BINBASE_SUBTRACTOR - KL_EPSILON) / GRIDFINITY_BASE_UNIT))],
    _size = army_tray_size(_units),
    _floor_end = _size.y / 2 - KL_ARMY_TRAY_ANCHOR_DEPTH,
    _hull_front = _floor_end - KL_HULL_TRAY_END_CLEARANCE - hull.outer_length,
    _spare = (_size.x - _row) / max(len(_items), 1),
    // from the tray's side to the near side of each weapon
    _starts = [for (i = idx(_items)) sum([for (j = [0:1:i - 1]) _sizes[j].x], 0) + sum([for (j = [0:i]) _gaps[j]]) + (i + 0.5) * _spare]
  )
  object(units = _units, plate_y = _hull_front + hull.deep_end_overhang + hull.inner_length / 2,
    placements = [for (i = idx(_items))[_items[i], [_starts[i] + (_sizes[i].x - _size.x) / 2, (_hull_front - _floor_end) / 2], turned && weapons[_items[i]].semi_axes.x != weapons[_items[i]].semi_axes.y]]);

/**
 * 🚜 hull_tray module
 *
 * BOSL2 attachable. The tray itself, printed feet down, with the front for the hull's deep end.
 * A plate reaches into the hull below its insert and keeps it from sliding, while it carries the hull with its rim off the floor. Its four magnets meet the insert's.
 *
 * Parameters:
 *   hull (object): entry of hulls.json, see hull_by_name().
 *   weapons (list, default=[]): loose weapons in front of the hull, see army_tray_tip_group() and army_tray_pedestal_group().
 *   grid_magnets (string, default="corners"): "corners", "all" or "none", pockets for 6x2mm magnets in the feet.
 *
 * Usage:
 *   hull_tray(hull_by_name("Martian hover tank 65x54"));
 */
module hull_tray(hull, weapons = [], grid_magnets = "corners", debug_colors = false, disable_chamfer = false, anchor = CENTER, spin = 0, orient = UP) {
  _layout = hull_tray_layout(hull, weapons);
  _size = army_tray_size(_layout.units);
  _floor = KL_ARMY_TRAY_DECK + KL_ARMY_TRAY_MAGNET_DEPTH;
  _height = max(BB_HEIGHT + _floor + KL_HULL_TRAY_PLATE_HEIGHT, _army_tray_body_height(_floor, weapons, _layout.placements));
  _plate = [hull.inner_width - KL_HULL_TRAY_FIT_CLEARANCE, hull.inner_length - KL_HULL_TRAY_FIT_CLEARANCE, KL_HULL_TRAY_PLATE_HEIGHT + KL_EPSILON];

  attachable(anchor, spin, orient, size = [_size.x, _size.y, _height]) {
    down(_height / 2) color(debug_colors ? HR_BLUE : KL_ARMY_TRAY_PRIMARY_COLOR) {
      _army_tray_body(_layout.units, grid_magnets, disable_chamfer);
      diff() _army_tray_floor(_layout.units, _floor, disable_chamfer) {
        position(TOP) back(_layout.plate_y) down(KL_EPSILON)
          kl_cuboid(_plate, rounding = KL_HULL_INSERT_ROUNDING, chamfer = disable_chamfer ? 0 : KL_ARMY_TRAY_FLOOR_CHAMFER, chamfer_edges = [TOP], anchor = BOTTOM)
            position(TOP) tag("remove") {
              for (magnet = hull_magnet_positions(hull.inner_length, hull.inner_width)) translate([magnet.y, magnet.x, 0]) _army_tray_magnet_pocket();
              // points to the deep end, like the one on the insert
              up(KL_EPSILON) regular_prism(3, side = KL_HULL_TRAY_ARROW_WIDTH, h = KL_HULL_TRAY_ARROW_DEPTH + KL_EPSILON, anchor = TOP, spin = -90);
            }
        position(TOP) tag("remove") _army_tray_mount_pockets(weapons, _layout.placements);
      }
      up(BB_HEIGHT + _floor) _army_tray_mounts(weapons, _layout.placements, disable_chamfer);
    }
    children();
  }
}

/**
 * 👻 hull_tray_ghosts module
 *
 * Shows the hull and its weapons as transparent blocks with their outlines, see army_tray_ghosts(). Takes the arguments of hull_tray().
 */
module hull_tray_ghosts(hull, weapons = []) {
  _layout = hull_tray_layout(hull, weapons);
  _front = _layout.plate_y - hull.inner_length / 2 - hull.deep_end_overhang;
  if ($preview) translate([0, _front + hull.outer_length / 2, BB_HEIGHT + KL_ARMY_TRAY_DECK + KL_ARMY_TRAY_MAGNET_DEPTH + KL_HULL_TRAY_PLATE_HEIGHT + KL_ARMY_TRAY_GHOST_LIFT])
    color(KL_IVORY_WHITE, KL_ARMY_TRAY_GHOST_ALPHA) cuboid([hull.outer_width, hull.outer_length, KL_ARMY_TRAY_GHOST_BASE_HEIGHT], anchor = BOTTOM);
  army_tray_ghosts(weapons, _layout, recess_depth = 0);
}
