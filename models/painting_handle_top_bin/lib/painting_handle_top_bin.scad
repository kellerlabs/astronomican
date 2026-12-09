// Astronomican - Painting Handle Top Bin
//
// Gridfinity bin that stores painting handle tops of one base size lying flat in pockets.
// It contains the base_insert module: a round magnet insert glued into the hollow underside of a miniature base.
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
include <homeracker/models/gridfinity/lib/bin.scad>
include <../../painting_handle_top/lib/painting_handle_top.scad>

KL_PAINTING_HANDLE_TOP_BIN_POCKET_DEPTH = KL_PAINTING_HANDLE_TOP_DISC_THICKNESS;                                      // a stored disc sits flush with the floor
KL_PAINTING_HANDLE_TOP_BIN_POCKET_CHAMFER = 1;                                                                        // lead-in at the pocket mouth
KL_PAINTING_HANDLE_TOP_BIN_POCKET_CLEARANCE = KL_TOLERANCE;                                                           // per side around a disc
KL_PAINTING_HANDLE_TOP_BIN_POCKET_GAP = KL_PRINTING_LAYER_WIDTH * 3;                                                  // wall between neighbouring pockets and arms
KL_PAINTING_HANDLE_TOP_BIN_FLOOR_THICKNESS = KL_PAINTING_HANDLE_TOP_BIN_POCKET_DEPTH + KL_PRINTING_LAYER_HEIGHT * 3;  // keeps three layers over the gaps between the Gridfinity feet
KL_PAINTING_HANDLE_TOP_BIN_LABEL_SIZE = 5;
KL_PAINTING_HANDLE_TOP_BIN_LABEL_DEPTH = KL_PRINTING_LAYER_HEIGHT * 2;     // into the front wall
KL_PAINTING_HANDLE_TOP_BIN_POCKET_LABEL_DEPTH = KL_PRINTING_LAYER_HEIGHT;  // into each pocket floor
// Top magnet islands stand along the walls; pockets keep clear of them
KL_PAINTING_HANDLE_TOP_BIN_ISLAND_RESERVE = KL_GRIDFINITY_MAGNET_OUTLINE_OFFSET - KL_GRIDFINITY_BIN_WALL_THICKNESS + KL_GRIDFINITY_ISLAND_SIZE / 2 + KL_PAINTING_HANDLE_TOP_BIN_POCKET_GAP;

/**
 * 📏 painting_handle_top_bin_pitch function
 *
 * Returns the [x, y] distance between neighbouring pockets: the wider of the chamfered pocket mouth and the arm, plus a wall.
 *
 * Parameters:
 *   pocket_axes ([number, number]): semi-axes of the disc as it lies in the bin, turned or not.
 *
 * Usage:
 *   painting_handle_top_bin_pitch([11.08, 11.08])  // [25.76, 25.76]
 */
function painting_handle_top_bin_pitch(pocket_axes) =
  [for (axis = [0, 1]) 2 * max(pocket_axes[axis] + KL_PAINTING_HANDLE_TOP_BIN_POCKET_CLEARANCE + KL_PAINTING_HANDLE_TOP_BIN_POCKET_CHAMFER,
    KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH / 2) + KL_PAINTING_HANDLE_TOP_BIN_POCKET_GAP];

/**
 * 🗂️ painting_handle_top_bin_layout function
 *
 * Returns [columns, rows, rotated, top_magnets] for handle tops lying flat in a bin of the given grid units.
 * Top magnets follow the layout: several columns and rows get "perimeter", several rows "front_back", several columns "sides", a single top "none".
 * Each option keeps the pockets clear of its magnet islands; rotated turns ovals by 90° when that fits more.
 *
 * Parameters:
 *   semi_axes ([number, number]): semi-length and semi-width of the disc.
 *   units_x (int): grid units along X.
 *   units_y (int): grid units along Y.
 *
 * Usage:
 *   painting_handle_top_bin_layout([28.345, 15.775], 1, 5)  // [1, 3, true, "front_back"]
 */
function painting_handle_top_bin_layout(semi_axes, units_x, units_y) =
  let(
    _inside = bin_outline(units_x, units_y) - 2 * [KL_GRIDFINITY_BIN_WALL_THICKNESS, KL_GRIDFINITY_BIN_WALL_THICKNESS],
    // [option, islands along the side walls, islands along the front and back walls, the layout it needs]
    _options = [["perimeter", true, true, [2, 2]], ["front_back", false, true, [1, 2]], ["sides", true, false, [2, 1]], ["none", false, false, [0, 0]]],
    _fit = function (axes, reserve)
    let(_room = _inside - 2 * KL_PAINTING_HANDLE_TOP_BIN_ISLAND_RESERVE * reserve, _pitch = painting_handle_top_bin_pitch(axes))
    [for (axis = [0, 1]) max(0, floor((_room[axis] + KL_PAINTING_HANDLE_TOP_BIN_POCKET_GAP) / _pitch[axis]))],
    _best = function (reserve)
    let(_straight = _fit(semi_axes, reserve), _turned = _fit([semi_axes.y, semi_axes.x], reserve))
    _turned.x * _turned.y > _straight.x * _straight.y ? [_turned.x, _turned.y, true] : [_straight.x, _straight.y, false],
    _layouts = [for (option = _options) let(_layout = _best([option[1] ? 1 : 0, option[2] ? 1 : 0])) if (_layout[0] >= option[3].x && _layout[1] >= option[3].y) concat(_layout, option[0])]
  )
  _layouts[0];

/**
 * ↔️ painting_handle_top_bin_width function
 *
 * Returns the grid width (1 to units_y) that stores the most tops per unit of width, the narrowest on a tie.
 *
 * Usage:
 *   painting_handle_top_bin_width([11.08, 11.08], 5)  // 3
 */
function painting_handle_top_bin_width(semi_axes, units_y) =
  let(
    _density = [for (units = [1:units_y]) let(_layout = painting_handle_top_bin_layout(semi_axes, units, units_y)) _layout[0] * _layout[1] / units],
    _best = max(_density)
  )
  assert(_best > 0, "This handle top doesn't fit a bin of that depth")
  [for (i = idx(_density)) if (_density[i] == _best) i + 1][0];

/**
 * 📐 painting_handle_top_bin_min_size function
 *
 * Returns the smallest [units_x, units_y] from the given ones up that holds at least one top: the shallowest depth, then the narrowest width; undef when none up to 10 does.
 *
 * Usage:
 *   painting_handle_top_bin_min_size([30.665, 30.665], 1, 1)  // [2, 2]
 */
function painting_handle_top_bin_min_size(semi_axes, units_x, units_y) =
  let(_fits = [for (depth = [units_y:max(units_y, 10)], width = [units_x:max(units_x, 10)])
    let(_layout = painting_handle_top_bin_layout(semi_axes, width, depth)) if (_layout[0] * _layout[1] >= 1)[width, depth]])
  len(_fits) > 0 ? _fits[0] : undef;

/**
 * 🗃️ painting_handle_top_bin module
 *
 * Public, the module consumers call. BOSL2 attachable.
 * A HomeRacker Gridfinity bin for handle tops of one base size, each lying flat, arm up, in a pocket as deep as the disc, so it sits flush, with a 1mm lead-in chamfer.
 * The size label is pressed into the front wall and into every pocket floor.
 * Magnets in the feet; top magnets follow the layout, see painting_handle_top_bin_layout(). The bin is just tall enough for the arms.
 *
 * Parameters:
 *   semi_axes ([number, number]): semi-length and semi-width of the handle top disc, from painting_handle_top_disc().
 *   exponent (number, default=2): superellipse exponent of the disc outline.
 *   label (string): base size text, such as "25" or "60x35.5".
 *   units_x (int, default=0): grid units along X; 0 picks the width that stores the most tops per unit, a width too narrow for one top widens with a warning.
 *   units_y (int, default=5): grid units along Y, the same for every bin in a stack; a depth too shallow for one top deepens with a warning.
 *   debug_colors (bool, default=false): color the bin parts as homeracker's bin() does and the pockets KL_MARTIAN_RED.
 *   anchor (vector, default=BOTTOM): BOSL2 anchor point.
 *   spin (number, default=0): BOSL2 spin rotation.
 *   orient (vector, default=UP): BOSL2 orientation vector.
 *
 * Produces:
 *   The bin in print orientation, Gridfinity feet down.
 *
 * Usage:
 *   painting_handle_top_bin(painting_handle_top_disc(round_base(25))[0], label = "25");
 */
module painting_handle_top_bin(semi_axes, exponent = 2, label, units_x = 0, units_y = 5, debug_colors = false, anchor = BOTTOM, spin = 0, orient = UP) {
  assert(is_string(label), "label names the base size, such as 25 or 60x35.5");
  _min_size = painting_handle_top_bin_min_size(semi_axes, max(units_x, 1), units_y);
  assert(!is_undef(_min_size), str("A ", label, " handle top doesn't fit a bin up to 10x10 units"));
  _units_y = _min_size.y;
  _units_x = units_x > 0 ? _min_size.x : painting_handle_top_bin_width(semi_axes, _units_y);
  if (_units_y > units_y)
    echo(str("WARNING: a ", label, " handle top needs ", _units_y, " units of depth, deepened from ", units_y));
  if (units_x > 0 && _units_x > units_x)
    echo(str("WARNING: a ", label, " handle top needs ", _units_x, " units of width, widened from ", units_x));
  _layout = painting_handle_top_bin_layout(semi_axes, _units_x, _units_y);
  _pocket_axes = (_layout[2] ? [semi_axes.y, semi_axes.x] : semi_axes) + [KL_PAINTING_HANDLE_TOP_BIN_POCKET_CLEARANCE, KL_PAINTING_HANDLE_TOP_BIN_POCKET_CLEARANCE];
  _pitch = painting_handle_top_bin_pitch(_layout[2] ? [semi_axes.y, semi_axes.x] : semi_axes);
  // Arms stop below the wall top, where a stacked bin's feet sink in
  _room = painting_handle_top_height(semi_axes, exponent) - KL_PAINTING_HANDLE_TOP_BIN_POCKET_DEPTH + KL_GRIDFINITY_STACKING_CLEARANCE;
  _units_z = ceil((BB_HEIGHT + KL_PAINTING_HANDLE_TOP_BIN_FLOOR_THICKNESS + _room) / KL_GRIDFINITY_HEIGHT_UNIT);
  _cut_color = debug_colors ? KL_MARTIAN_RED : KL_GRIDFINITY_BIN_PRIMARY_COLOR;

  echo(str("Handle top bin ", label, ": ", _units_x, "x", _units_y, "x", _units_z, " units, ", _layout[0] * _layout[1], " tops, ", _layout[3], " top magnets"));

  diff()
    bin(_units_x, _units_y, _units_z, floor_thickness = KL_PAINTING_HANDLE_TOP_BIN_FLOOR_THICKNESS, magnet_holes = true, top_magnets = _layout[3],
      debug_colors = debug_colors, anchor = anchor, spin = spin, orient = orient) {
      position("inside_bottom") up(KL_EPSILON)
        tag("remove") recolor(_cut_color)
          _painting_handle_top_bin_pockets([_layout[0], _layout[1]], _pitch, _pocket_axes, exponent, label, _layout[2], anchor = TOP);
      position(FRONT) tag("remove") recolor(_cut_color)
        text3d(label, h = KL_PAINTING_HANDLE_TOP_BIN_LABEL_DEPTH + KL_EPSILON, size = KL_PAINTING_HANDLE_TOP_BIN_LABEL_SIZE, atype = "ycenter", anchor = TOP, orient = FWD);
      children();
    }
}

// All pockets as one polyhedron and all floor labels as one solid: cheap to evaluate, and two elements the preview never expands per pocket
module _painting_handle_top_bin_pockets(counts, pitch, pocket_axes, exponent, label, rotated, anchor = CENTER, spin = 0, orient = UP) {
  _depth = KL_PAINTING_HANDLE_TOP_BIN_POCKET_DEPTH + KL_EPSILON;
  _outline = superellipse(pocket_axes, exponent);
  _mouth = superellipse(pocket_axes + [KL_PAINTING_HANDLE_TOP_BIN_POCKET_CHAMFER, KL_PAINTING_HANDLE_TOP_BIN_POCKET_CHAMFER], exponent);
  _pocket = vnf_vertex_array([path3d(_outline, -_depth / 2), path3d(_outline, _depth / 2 - KL_PAINTING_HANDLE_TOP_BIN_POCKET_CHAMFER), path3d(_mouth, _depth / 2)], caps = true, col_wrap = true);
  _centers = [for (x = [0:counts.x - 1], y = [0:counts.y - 1])[(x - (counts.x - 1) / 2) * pitch.x, (y - (counts.y - 1) / 2) * pitch.y, 0]];
  attachable(anchor, spin, orient, size = [(counts.x - 1) * pitch.x + 2 * pocket_axes.x, (counts.y - 1) * pitch.y + 2 * pocket_axes.y, _depth]) {
    vnf_polyhedron(_painting_handle_vnf_copies(_pocket, _centers)) {
      render() for (center = _centers)
        move(center + [0, 0, -_depth / 2 - KL_PAINTING_HANDLE_TOP_BIN_POCKET_LABEL_DEPTH]) zrot(rotated ? 90 : 0)
          linear_extrude(KL_PAINTING_HANDLE_TOP_BIN_POCKET_LABEL_DEPTH + KL_EPSILON)
            text(label, size = KL_PAINTING_HANDLE_TOP_BIN_LABEL_SIZE, halign = "center", valign = "center");
    }
    children();
  }
}
