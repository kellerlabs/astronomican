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
KL_HULL_TRAY_WEAPON_SPACING = 15;                                                  // least distance between two weapon magnets
KL_HULL_TRAY_ARROW_WIDTH = 20;
KL_HULL_TRAY_ARROW_DEPTH = KL_PRINTING_LAYER_HEIGHT * 3;

/**
 * 🗂️ hull_tray_layout function
 *
 * Returns object(units, plate_y, weapons_y) for the smallest tray that takes a hull with its weapons in front: grid units, the middle of the plate and the row of weapon magnets along Y.
 * The hull's deep end points to the front and the hull stands as far back as it goes.
 *
 * Parameters:
 *   hull (object): entry of hulls.json, see hull_by_name().
 *
 * Usage:
 *   hull_tray_layout(hull_by_name("Martian hover tank 65x54")).units  // [3, 5]
 */
function hull_tray_layout(hull) =
  assert(is_num(hull.outer_width) && is_num(hull.outer_length) && is_num(hull.outer_height) && is_num(hull.deep_end_overhang),
    "The hull's outer_width, outer_length, outer_height and deep_end_overhang must be measured, add them to data/hulls.json")
  let(
    _ends = 2 * KL_ARMY_TRAY_ANCHOR_DEPTH + KL_HULL_TRAY_END_CLEARANCE + KL_HULL_TRAY_WEAPON_STRIP,
    _needed = [hull.outer_width + 2 * KL_HULL_TRAY_SIDE_CLEARANCE, hull.outer_length + _ends],
    _units = [for (size = _needed) max(KL_ARMY_TRAY_UNITS_Y_MIN, ceil((size + BINBASE_SUBTRACTOR) / GRIDFINITY_BASE_UNIT))],
    _floor_end = army_tray_size(_units).y / 2 - KL_ARMY_TRAY_ANCHOR_DEPTH,
    _hull_front = _floor_end - KL_HULL_TRAY_END_CLEARANCE - hull.outer_length
  )
  object(units = _units, plate_y = _hull_front + hull.deep_end_overhang + hull.inner_length / 2, weapons_y = (_hull_front - _floor_end) / 2);

/**
 * 🧲 hull_tray_weapon_positions function
 *
 * Returns the [x, y] of each weapon magnet, evenly spaced across the tray.
 *
 * Usage:
 *   hull_tray_weapon_positions(hull_tray_layout(hull), 2)  // [[-31.38, -81.5], [31.38, -81.5]]
 */
function hull_tray_weapon_positions(layout, count) =
  let(_spacing = army_tray_size(layout.units).x / max(count, 1))
  assert(_spacing >= KL_HULL_TRAY_WEAPON_SPACING, str(count, " weapons don't fit side by side, this tray takes ", floor(army_tray_size(layout.units).x / KL_HULL_TRAY_WEAPON_SPACING)))
  [for (i = [0:1:count - 1])[(i - (count - 1) / 2) * _spacing, layout.weapons_y]];

/**
 * 🚜 hull_tray module
 *
 * BOSL2 attachable. The tray itself, printed feet down, with the front for the hull's deep end.
 * A plate reaches into the hull below its insert and keeps it from sliding, while it carries the hull with its rim off the floor. Its four magnets meet the insert's.
 *
 * Parameters:
 *   hull (object): entry of hulls.json, see hull_by_name().
 *   weapons (int, default=2): magnet pockets for weapons in front of the hull.
 *   grid_magnets (string, default="corners"): "corners", "all" or "none", pockets for 6x2mm magnets in the feet.
 *
 * Usage:
 *   hull_tray(hull_by_name("Martian hover tank 65x54"));
 */
module hull_tray(hull, weapons = 2, grid_magnets = "corners", debug_colors = false, disable_chamfer = false, anchor = CENTER, spin = 0, orient = UP) {
  _layout = hull_tray_layout(hull);
  _size = army_tray_size(_layout.units);
  _floor = KL_ARMY_TRAY_DECK + KL_ARMY_TRAY_MAGNET_DEPTH;
  _height = _army_tray_body_height(_floor + KL_HULL_TRAY_PLATE_HEIGHT);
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
        position(TOP) tag("remove") move_copies(hull_tray_weapon_positions(_layout, weapons)) _army_tray_magnet_pocket();
      }
    }
    children();
  }
}
