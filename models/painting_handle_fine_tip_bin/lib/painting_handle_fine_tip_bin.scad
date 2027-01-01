// Astronomican - Painting Handle Fine Tip Bin
//
// Gridfinity bin that stores painting handle fine tips upright on pegs.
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
include <homeracker/models/gridfinity/lib/bin.scad>
include <../../painting_handle_fine_tip/lib/painting_handle_fine_tip.scad>
include <../../painting_handle_stand/lib/painting_handle_stand.scad>
include <../../painting_handle_top_bin/lib/painting_handle_top_bin.scad>

KL_PAINTING_HANDLE_FINE_TIP_BIN_PEG_HEIGHT = 6;
KL_PAINTING_HANDLE_FINE_TIP_BIN_PEG_ROUNDING = BASE_STRENGTH;  // same as a support end
KL_PAINTING_HANDLE_FINE_TIP_BIN_PEG_CHAMFER = KL_BASE_CHAMFER;
KL_PAINTING_HANDLE_FINE_TIP_BIN_GAP_MIN = 0.8;  // two 0.4mm lines between neighbouring sockets
KL_PAINTING_HANDLE_FINE_TIP_BIN_GAP_MAX = 4;    // spare room beyond this stays at the edges

/**
 * 📐 painting_handle_fine_tip_bin_height function
 *
 * Returns the height units of a bin for fine tips with the given neck: the tallest tip of any magnet size, proud magnet included, stays below the wall top, where a stacked bin's feet sink in.
 *
 * Usage:
 *   painting_handle_fine_tip_bin_height(8)  // 6
 */
function painting_handle_fine_tip_bin_height(neck_length = KL_PAINTING_HANDLE_FINE_TIP_NECK_LENGTH) =
  let(_tallest = max([for (entry = KL_PAINTING_HANDLE_FINE_TIP_MAGNETS)
    painting_handle_fine_tip_height(entry[1][0], neck_length) + entry[1][1] - painting_handle_fine_tip_pocket_depth(entry[1][1])]))
  ceil((BB_HEIGHT + KL_GRIDFINITY_BIN_FLOOR_THICKNESS + _tallest + KL_GRIDFINITY_STACKING_CLEARANCE) / KL_GRIDFINITY_HEIGHT_UNIT);

/**
 * 🔢 painting_handle_fine_tip_bin_layout function
 *
 * Returns [[pegs_x, pegs_y], [pitch_x, pitch_y], top_magnets] for a bin of the given grid units.
 * Top magnets follow painting_handle_top_bin_magnet_rule() for the grid that fits without them; sockets keep clear of their islands, so a tip drops in past them.
 * Each axis takes as many sockets as fit 0.8mm apart, then widens the gaps up to 4mm to fill the room.
 *
 * Usage:
 *   painting_handle_fine_tip_bin_layout(1, 5)  // [[1, 9], [23.2, 20.7625], "front_back"]
 */
function painting_handle_fine_tip_bin_layout(units_x, units_y) =
  let(
    _full = _painting_handle_fine_tip_bin_place(units_x, units_y, "none"),
    _rule = painting_handle_top_bin_magnet_rule(_full[0]),
    _ruled = _painting_handle_fine_tip_bin_place(units_x, units_y, _rule)
  )
  min(_ruled[0]) > 0 ? concat(_ruled, _rule) : concat(_full, "none");

// [[pegs_x, pegs_y], [pitch_x, pitch_y]] with room kept clear of the islands of a top_magnets option
function _painting_handle_fine_tip_bin_place(units_x, units_y, option) =
  let(
    _inside = bin_outline(units_x, units_y) - 2 * [KL_GRIDFINITY_BIN_WALL_THICKNESS, KL_GRIDFINITY_BIN_WALL_THICKNESS],
    _reserve = [for (walls = [["perimeter", "sides"], ["perimeter", "front_back"]]) in_list(option, walls) ? KL_PAINTING_HANDLE_STAND_ISLAND_RESERVE : 0],
    _axes = [for (axis = [0, 1])
      painting_handle_stand_axis(_inside[axis] - 2 * _reserve[axis], KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH, KL_PAINTING_HANDLE_FINE_TIP_BIN_GAP_MIN, KL_PAINTING_HANDLE_FINE_TIP_BIN_GAP_MAX)]
  )
  [[_axes[0][0], _axes[1][0]], [_axes[0][1], _axes[1][1]]];

/**
 * ↔️ painting_handle_fine_tip_bin_width function
 *
 * Returns the narrowest grid width that holds a column of tips, one unit wider when that leaves less unused width beside the columns.
 *
 * Usage:
 *   painting_handle_fine_tip_bin_width(5)  // 1
 */
function painting_handle_fine_tip_bin_width(units_y) =
  let(_narrowest = [for (units = [1:10]) let(_layout = painting_handle_fine_tip_bin_layout(units, units_y)) if (_layout[0].x * _layout[0].y >= 1) units])
  assert(len(_narrowest) > 0, "A fine tip doesn't fit a bin of that depth up to 10 units wide")
  _painting_handle_fine_tip_bin_unused_x(_narrowest[0] + 1, units_y) < _painting_handle_fine_tip_bin_unused_x(_narrowest[0], units_y) ? _narrowest[0] + 1 : _narrowest[0];

// Inside width left free beside the columns of tips
function _painting_handle_fine_tip_bin_unused_x(units_x, units_y) =
  let(_layout = painting_handle_fine_tip_bin_layout(units_x, units_y))
  bin_outline(units_x, units_y).x - 2 * KL_GRIDFINITY_BIN_WALL_THICKNESS - max(0, (_layout[0].x - 1) * _layout[1].x + KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH);

/**
 * 🗃️ painting_handle_fine_tip_bin module
 *
 * Public, the module consumers call. BOSL2 attachable.
 * A HomeRacker Gridfinity bin for fine tips of any magnet size, each standing tip up on a 15mm peg that plugs into its socket like a support end.
 * Pegs are 6mm high with rounded vertical edges and a chamfered top, spread to fill the floor; see painting_handle_fine_tip_bin_layout().
 * Magnets in the feet; top magnets follow the layout, so bins stack. The bin is just tall enough for the tallest tip with the given neck.
 *
 * Parameters:
 *   units_x (int, default=0): grid units along X; 0 picks it with painting_handle_fine_tip_bin_width().
 *   units_y (int, default=5): grid units along Y, the same for every bin in a stack.
 *   neck_length (number, default=8): neck length of the longest stored tips; sets the bin height.
 *   units_z (int, default=0): height units; 0 picks painting_handle_fine_tip_bin_height(), a lower bin warns that a stacked bin rests on the tips, one too low for its pegs rises to 2 with a warning.
 *   debug_colors (bool, default=false): color the bin parts as homeracker's bin() does and the pegs KL_SPACE_NAVY_BLUE.
 *   anchor (vector, default=BOTTOM): BOSL2 anchor point.
 *   spin (number, default=0): BOSL2 spin rotation.
 *   orient (vector, default=UP): BOSL2 orientation vector.
 *
 * Produces:
 *   The bin in print orientation, Gridfinity feet down.
 *
 * Usage:
 *   painting_handle_fine_tip_bin();
 *   painting_handle_fine_tip_bin(units_x = 3, units_y = 4);
 */
module painting_handle_fine_tip_bin(units_x = 0, units_y = 5, neck_length = KL_PAINTING_HANDLE_FINE_TIP_NECK_LENGTH, units_z = 0, debug_colors = false, anchor = BOTTOM, spin = 0, orient = UP) {
  _units_x = units_x > 0 ? units_x : painting_handle_fine_tip_bin_width(units_y);
  _layout = painting_handle_fine_tip_bin_layout(_units_x, units_y);
  _pegs = _layout[0];
  assert(_pegs.x >= 1 && _pegs.y >= 1, str("A ", _units_x, "x", units_y, " bin has no room for a fine tip"));
  _min_units_z = painting_handle_fine_tip_bin_height(neck_length);
  // The lowest bin whose walls rise above the pegs
  _lowest_units_z = floor((BB_HEIGHT + KL_GRIDFINITY_BIN_FLOOR_THICKNESS + KL_PAINTING_HANDLE_FINE_TIP_BIN_PEG_HEIGHT) / KL_GRIDFINITY_HEIGHT_UNIT) + 1;
  _units_z = max(units_z > 0 ? units_z : _min_units_z, _lowest_units_z);
  if (units_z > 0 && units_z < _lowest_units_z)
    echo(str("WARNING: a fine tip bin needs ", _lowest_units_z, " height units to hold its pegs, raised from ", units_z));
  if (_units_z < _min_units_z)
    echo(str("WARNING: fine tips with a ", neck_length, "mm neck need ", _min_units_z, " height units to stack, built with ", _units_z));

  echo(str("Fine tip bin: ", _units_x, "x", units_y, "x", _units_z, " units, ", _pegs.x * _pegs.y, " tips, ", _layout[2], " top magnets"));

  bin(_units_x, units_y, _units_z, magnet_holes = true, top_magnets = _layout[2], debug_colors = debug_colors, anchor = anchor, spin = spin, orient = orient) {
    position("inside_bottom")
      recolor(debug_colors ? KL_SPACE_NAVY_BLUE : KL_GRIDFINITY_BIN_PRIMARY_COLOR)
        grid_copies(spacing = _layout[1], n = _pegs)
          kl_cuboid([BASE_UNIT, BASE_UNIT, KL_PAINTING_HANDLE_FINE_TIP_BIN_PEG_HEIGHT + KL_EPSILON], rounding = KL_PAINTING_HANDLE_FINE_TIP_BIN_PEG_ROUNDING,
            chamfer = KL_PAINTING_HANDLE_FINE_TIP_BIN_PEG_CHAMFER, chamfer_edges = [TOP + FRONT, TOP + RIGHT, TOP + BACK, TOP + LEFT], anchor = BOTTOM);
    children();
  }
}
