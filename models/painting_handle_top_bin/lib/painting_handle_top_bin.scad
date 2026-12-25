// Astronomican - Painting Handle Top Bin
//
// Gridfinity bin that stores painting handle tops of one base size lying flat in pockets.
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
include <../../painting_handle_top/lib/painting_handle_top.scad>

KL_PAINTING_HANDLE_TOP_BIN_POCKET_DEPTH = KL_PAINTING_HANDLE_TOP_DISC_THICKNESS;                                      // a stored disc sits flush with the floor
KL_PAINTING_HANDLE_TOP_BIN_POCKET_CHAMFER = 1;                                                                        // lead-in at the pocket mouth
KL_PAINTING_HANDLE_TOP_BIN_POCKET_CLEARANCE = KL_TOLERANCE;                                                           // per side around a disc
KL_PAINTING_HANDLE_TOP_BIN_POCKET_GAP = KL_PRINTING_LAYER_WIDTH * 3;                                                  // wall between neighbouring pockets and arms
KL_PAINTING_HANDLE_TOP_BIN_FLOOR_THICKNESS = KL_PAINTING_HANDLE_TOP_BIN_POCKET_DEPTH + KL_PRINTING_LAYER_HEIGHT * 3;  // keeps three layers over the gaps between the Gridfinity feet
KL_PAINTING_HANDLE_TOP_BIN_LABEL_SIZE = 5;
KL_PAINTING_HANDLE_TOP_BIN_LABEL_DEPTH = KL_PRINTING_LAYER_HEIGHT * 2;     // into the back wall
KL_PAINTING_HANDLE_TOP_BIN_POCKET_LABEL_DEPTH = KL_PRINTING_LAYER_HEIGHT;  // into each pocket floor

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
 * 🧲 painting_handle_top_bin_magnet_rule function
 *
 * Returns the top magnets a grid of columns and rows asks for: several of both "perimeter", several rows "front_back", several columns "sides", a single top "none".
 *
 * Usage:
 *   painting_handle_top_bin_magnet_rule([1, 3])  // "front_back"
 */
function painting_handle_top_bin_magnet_rule(counts) =
  min(counts) == 0 ? "none"
  : counts.x >= 2 && counts.y >= 2 ? "perimeter"
  : counts.y >= 2 ? "front_back"
  : counts.x >= 2 ? "sides"
  : "none";

/**
 * 🗂️ painting_handle_top_bin_layout function
 *
 * Returns [columns, rows, rotated, top_magnets] for handle tops lying flat in a bin of the given grid units.
 * Top magnets follow painting_handle_top_bin_magnet_rule() for the grid that fits; a row or column whose arms would hit one of their islands is left out.
 * Where the grid is a single row or column, an option higher up "perimeter", "front_back", "sides", "corners" wins when the islands it adds clear every disc and arm.
 * Where left and right islands cost tops, front and back magnets win when they keep more, see painting_handle_top_bin_side_collision().
 * Rotated turns ovals by 90° when that fits more.
 *
 * Parameters:
 *   semi_axes ([number, number]): semi-length and semi-width of the disc.
 *   units_x (int): grid units along X.
 *   units_y (int): grid units along Y.
 *   exponent (number, default=2): superellipse exponent of the disc outline.
 *
 * Usage:
 *   painting_handle_top_bin_layout([28.345, 15.775], 1, 5, 2.2)  // [1, 3, true, "front_back"]
 */
function painting_handle_top_bin_layout(semi_axes, units_x, units_y, exponent = 2) =
  let(_collision = painting_handle_top_bin_side_collision(semi_axes, units_x, units_y, exponent))
  is_undef(_collision) ? _painting_handle_top_bin_rule_layout(semi_axes, units_x, units_y, exponent) : _collision[0];

/**
 * 💥 painting_handle_top_bin_side_collision function
 *
 * Returns [layout, rule_layout, overlap] when the magnet rule's left and right islands hit arms and front and back magnets keep more tops, otherwise undef.
 * layout is the front and back layout, rule_layout the rule's, both as painting_handle_top_bin_layout() returns them.
 * overlap is how far the deepest arm of the front and back layout would reach into a left or right island; below 0 it stays clear but within the gap between them.
 *
 * Usage:
 *   painting_handle_top_bin_side_collision(painting_handle_top_disc(round_base(40))[0], 2, 5)  // [[2, 5, false, "front_back"], [1, 5, false, "perimeter"], 0.1]
 */
function painting_handle_top_bin_side_collision(semi_axes, units_x, units_y, exponent = 2) =
  let(
    _layout = _painting_handle_top_bin_rule_layout(semi_axes, units_x, units_y, exponent),
    _front_back_islands = [for (island = _painting_handle_top_bin_islands("front_back", units_x, units_y)) island[0]],
    _front_back = _painting_handle_top_bin_place(semi_axes, exponent, units_x, units_y, "front_back", _front_back_islands)
  )
  !in_list(_layout[3], ["perimeter", "sides"]) || _front_back[0] * _front_back[1] <= _layout[0] * _layout[1] ? undef
  : let(
    _pitch = painting_handle_top_bin_pitch(_front_back[2] ? [semi_axes.y, semi_axes.x] : semi_axes),
    _overlaps = [for (island = _painting_handle_top_bin_islands(_layout[3], units_x, units_y)) if (island[1][0] || island[1][1]) let(
      _offset = [for (a = [0, 1]) _painting_handle_top_bin_offset(island[0][a], _front_back[a], _pitch[a])]
    ) if (_painting_handle_top_bin_arm_hits(island, _offset))
      min([for (a = [0, 1]) KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH / 2 + KL_GRIDFINITY_ISLAND_SIZE / 2 + island[2][a] / 2 - _offset[a]])]
  )
  assert(len(_overlaps) > 0, "front and back magnets keep more tops only where left and right ones hit arms")
  [concat(_front_back, "front_back"), _layout, max(_overlaps)];

// The magnet rule's layout: [columns, rows, rotated, top_magnets]
function _painting_handle_top_bin_rule_layout(semi_axes, units_x, units_y, exponent) =
  let(
    _options = ["perimeter", "front_back", "sides", "corners", "none"],
    _place = function (option, rule_islands) _painting_handle_top_bin_place(semi_axes, exponent, units_x, units_y, option, rule_islands),
    _full = _place("none", []),
    _rule = painting_handle_top_bin_magnet_rule([_full[0], _full[1]]),
    _rule_islands = [for (island = _painting_handle_top_bin_islands(_rule, units_x, units_y)) island[0]],
    _higher = min(_full[0], _full[1]) == 0 ? [] : [for (i = [0:1:search([_rule], _options)[0] - 1]) _options[i]],
    _upgrades = [for (option = _higher) let(_layout = _place(option, _rule_islands)) if (_layout[0] * _layout[1] == _full[0] * _full[1]) concat(_layout, option)]
  )
  len(_upgrades) > 0 ? _upgrades[0] : concat(_place(_rule, _rule_islands), _rule);

// Islands homeracker's bin() puts in for a top_magnets option
function _painting_handle_top_bin_islands(option, units_x, units_y) =
  option == "none" ? [] : let(_walls = bin_top_magnet_walls(option)) top_magnet_islands_layout(units_x, units_y, _walls[0], _walls[1], _walls[2], between = _walls[3]);

// [columns, rows, rotated] that fit with the option's islands, turned when that fits more
function _painting_handle_top_bin_place(semi_axes, exponent, units_x, units_y, option, rule_islands) =
  let(
    _inside = bin_outline(units_x, units_y) - 2 * [KL_GRIDFINITY_BIN_WALL_THICKNESS, KL_GRIDFINITY_BIN_WALL_THICKNESS],
    _islands = _painting_handle_top_bin_islands(option, units_x, units_y),
    // corner islands belong to the side walls only for "sides"
    _corner_axis = option == "sides" ? 0 : 1,
    _fit = function (axes) let(_pitch = painting_handle_top_bin_pitch(axes))
    _painting_handle_top_bin_clear([for (axis = [0, 1]) max(0, floor((_inside[axis] + KL_PAINTING_HANDLE_TOP_BIN_POCKET_GAP) / _pitch[axis]))], _pitch, axes, exponent, _islands, _corner_axis, rule_islands),
    _straight = _fit(semi_axes),
    _turned = _fit([semi_axes.y, semi_axes.x])
  )
  _turned.x * _turned.y > _straight.x * _straight.y ? [_turned.x, _turned.y, true] : [_straight.x, _straight.y, false];

// Distance from a coordinate to the nearest of count centres spaced pitch apart around 0
function _painting_handle_top_bin_offset(coordinate, count, pitch) =
  let(_index = max(0, min(count - 1, round(coordinate / pitch + (count - 1) / 2))))
  abs(coordinate - (_index - (count - 1) / 2) * pitch);

// True when an arm, offset from the island centre, hits the island
function _painting_handle_top_bin_arm_hits(island, offset) =
  let(_reach = [for (a = [0, 1]) KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH / 2 + KL_GRIDFINITY_ISLAND_SIZE / 2 + island[2][a] / 2 + KL_PAINTING_HANDLE_TOP_BIN_POCKET_GAP])
  offset.x < _reach.x && offset.y < _reach.y;

// True when a disc, offset from the island centre, lies under the island: its corner nearest the disc centre falls inside the disc outline
function _painting_handle_top_bin_disc_hits(island, offset, semi_axes, exponent) =
  let(_corner = [for (a = [0, 1]) max(0, offset[a] - KL_GRIDFINITY_ISLAND_SIZE / 2 - island[2][a] / 2) / (semi_axes[a] + KL_PAINTING_HANDLE_TOP_BIN_POCKET_CLEARANCE + KL_PAINTING_HANDLE_TOP_BIN_POCKET_GAP)])
  pow(_corner.x, exponent) + pow(_corner.y, exponent) < 1;

// Drops a column or row while an arm hits an island, or a disc lies under one not at rule_islands; a corner island counts for corner_axis
function _painting_handle_top_bin_clear(counts, pitch, semi_axes, exponent, islands, corner_axis, rule_islands) =
  min(counts) == 0 ? counts :
  let(_axes = [for (island = islands) let(
    _offset = [for (a = [0, 1]) _painting_handle_top_bin_offset(island[0][a], counts[a], pitch[a])],
    _rule_island = len([for (position = rule_islands) if (position == island[0]) position]) > 0,
    _side = island[1][0] || island[1][1],
    _row = island[1][2] || island[1][3]
  ) if (_painting_handle_top_bin_arm_hits(island, _offset) || (!_rule_island && _painting_handle_top_bin_disc_hits(island, _offset, semi_axes, exponent)))
    _side && _row ? corner_axis : _row ? 1 : 0])
  len(_axes) == 0 ? counts : _painting_handle_top_bin_clear(counts - [in_list(0, _axes) ? 1 : 0, in_list(1, _axes) ? 1 : 0], pitch, semi_axes, exponent, islands, corner_axis, rule_islands);

/**
 * ↔️ painting_handle_top_bin_width function
 *
 * Returns the narrowest grid width that holds a column of tops, one unit wider when that leaves less unused width beside the columns.
 *
 * Usage:
 *   painting_handle_top_bin_width([30.665, 30.665], 5)  // 2
 */
function painting_handle_top_bin_width(semi_axes, units_y, exponent = 2) =
  let(_narrowest = [for (units = [1:10]) let(_layout = painting_handle_top_bin_layout(semi_axes, units, units_y, exponent)) if (_layout[0] * _layout[1] >= 1) units])
  assert(len(_narrowest) > 0, "This handle top doesn't fit a bin of that depth up to 10 units wide")
  _painting_handle_top_bin_unused_x(semi_axes, _narrowest[0] + 1, units_y, exponent) < _painting_handle_top_bin_unused_x(semi_axes, _narrowest[0], units_y, exponent)
  ? _narrowest[0] + 1 : _narrowest[0];

// Inside width left free beside the columns of tops
function _painting_handle_top_bin_unused_x(semi_axes, units_x, units_y, exponent) =
  let(
    _layout = painting_handle_top_bin_layout(semi_axes, units_x, units_y, exponent),
    _pitch = painting_handle_top_bin_pitch(_layout[2] ? [semi_axes.y, semi_axes.x] : semi_axes)
  )
  bin_outline(units_x, units_y).x - 2 * KL_GRIDFINITY_BIN_WALL_THICKNESS - max(0, _layout[0] * _pitch.x - KL_PAINTING_HANDLE_TOP_BIN_POCKET_GAP);

/**
 * 📐 painting_handle_top_bin_height function
 *
 * Returns the height units of a bin for handle tops with this disc: the arms stay below the wall top, where a stacked bin's feet sink in.
 *
 * Usage:
 *   painting_handle_top_bin_height(painting_handle_top_disc(round_base(25))[0])  // 4
 */
function painting_handle_top_bin_height(semi_axes, exponent = 2, corner_rounding = 0) =
  let(_room = painting_handle_top_height(semi_axes, exponent, corner_rounding) - KL_PAINTING_HANDLE_TOP_BIN_POCKET_DEPTH + KL_GRIDFINITY_STACKING_CLEARANCE)
  ceil((BB_HEIGHT + KL_PAINTING_HANDLE_TOP_BIN_FLOOR_THICKNESS + _room) / KL_GRIDFINITY_HEIGHT_UNIT);

/**
 * 📐 painting_handle_top_bin_min_size function
 *
 * Returns the smallest [units_x, units_y] from the given ones up that holds at least one top: the shallowest depth, then the narrowest width; undef when none up to 10 does.
 *
 * Usage:
 *   painting_handle_top_bin_min_size([30.665, 30.665], 1, 1)  // [2, 2]
 */
function painting_handle_top_bin_min_size(semi_axes, units_x, units_y, exponent = 2) =
  let(_fits = [for (depth = [units_y:max(units_y, 10)], width = [units_x:max(units_x, 10)])
    let(_layout = painting_handle_top_bin_layout(semi_axes, width, depth, exponent)) if (_layout[0] * _layout[1] >= 1)[width, depth]])
  len(_fits) > 0 ? _fits[0] : undef;

/**
 * 🗃️ painting_handle_top_bin module
 *
 * Public, the module consumers call. BOSL2 attachable.
 * A HomeRacker Gridfinity bin for handle tops of one base size, each lying flat, arm up, in a pocket as deep as the disc, so it sits flush, with a 1mm lead-in chamfer.
 * The size label is pressed into every pocket floor, and into the back wall unless wall_label is false.
 * Magnets in the feet; top magnets follow the layout, see painting_handle_top_bin_layout(). The bin is just tall enough for the arms.
 *
 * Parameters:
 *   semi_axes ([number, number]): semi-length and semi-width of the handle top disc, from painting_handle_top_disc().
 *   exponent (number, default=2): superellipse exponent of the disc outline; INF for a rectangle.
 *   label (string): base size text, such as "25" or "60x35.5".
 *   units_x (int, default=0): grid units along X; 0 picks it with painting_handle_top_bin_width(), a width too narrow for one top widens with a warning.
 *   units_y (int, default=5): grid units along Y, the same for every bin in a stack; a depth too shallow for one top deepens with a warning.
 *   units_z (int, default=0): height units; 0 picks painting_handle_top_bin_height(), a lower bin warns that a stacked bin rests on the arms, one too low for its floor rises to 2 with a warning.
 *   wall_label (bool, default=true): press the size label into the back wall.
 *   corner_rounding (number, default=0): corner radius of a rectangular disc; other outlines ignore it.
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
module painting_handle_top_bin(semi_axes, exponent = 2, label, units_x = 0, units_y = 5, units_z = 0, wall_label = true, corner_rounding = 0, debug_colors = false, anchor = BOTTOM, spin = 0, orient = UP) {
  assert(is_string(label), "label names the base size, such as 25 or 60x35.5");
  _min_size = painting_handle_top_bin_min_size(semi_axes, max(units_x, 1), units_y, exponent);
  assert(!is_undef(_min_size), str("A ", label, " handle top doesn't fit a bin up to 10x10 units"));
  _units_y = _min_size.y;
  _units_x = units_x > 0 ? _min_size.x : painting_handle_top_bin_width(semi_axes, _units_y, exponent);
  if (_units_y > units_y)
    echo(str("WARNING: a ", label, " handle top needs ", _units_y, " units of depth, deepened from ", units_y));
  if (units_x > 0 && _units_x > units_x)
    echo(str("WARNING: a ", label, " handle top needs ", _units_x, " units of width, widened from ", units_x));
  _layout = painting_handle_top_bin_layout(semi_axes, _units_x, _units_y, exponent);
  _pocket_axes = (_layout[2] ? [semi_axes.y, semi_axes.x] : semi_axes) + [KL_PAINTING_HANDLE_TOP_BIN_POCKET_CLEARANCE, KL_PAINTING_HANDLE_TOP_BIN_POCKET_CLEARANCE];
  _pitch = painting_handle_top_bin_pitch(_layout[2] ? [semi_axes.y, semi_axes.x] : semi_axes);
  _min_units_z = painting_handle_top_bin_height(semi_axes, exponent, corner_rounding);
  // The lowest bin whose walls rise above the floor
  _lowest_units_z = floor((BB_HEIGHT + KL_PAINTING_HANDLE_TOP_BIN_FLOOR_THICKNESS) / KL_GRIDFINITY_HEIGHT_UNIT) + 1;
  _units_z = max(units_z > 0 ? units_z : _min_units_z, _lowest_units_z);
  if (units_z > 0 && units_z < _lowest_units_z)
    echo(str("WARNING: a handle top bin needs ", _lowest_units_z, " height units for its floor, raised from ", units_z));
  if (_units_z < _min_units_z)
    echo(str("WARNING: a ", label, " handle top bin needs ", _min_units_z, " height units to stack over its tops, built with ", _units_z));
  _cut_color = debug_colors ? KL_MARTIAN_RED : KL_GRIDFINITY_BIN_PRIMARY_COLOR;

  _collision = painting_handle_top_bin_side_collision(semi_axes, _units_x, _units_y, exponent);
  if (!is_undef(_collision))
    echo(str("INFO: left and right magnets ", _collision[2] > 0 ? str("overlap the arms by ", round(_collision[2] * 100) / 100, "mm") : str("come within ", round(-_collision[2] * 100) / 100, "mm of the arms"),
      " and keep ", _collision[1][0] * _collision[1][1], " tops; front and back magnets keep ", _collision[0][0] * _collision[0][1]));
  echo(str("Handle top bin ", label, ": ", _units_x, "x", _units_y, "x", _units_z, " units, ", _layout[0] * _layout[1], " tops, ", _layout[3], " top magnets"));

  diff()
    bin(_units_x, _units_y, _units_z, floor_thickness = KL_PAINTING_HANDLE_TOP_BIN_FLOOR_THICKNESS, magnet_holes = true, top_magnets = _layout[3],
      debug_colors = debug_colors, anchor = anchor, spin = spin, orient = orient) {
      position("inside_bottom") up(KL_EPSILON)
        tag("remove") recolor(_cut_color)
          _painting_handle_top_bin_pockets([_layout[0], _layout[1]], _pitch, _pocket_axes, exponent, corner_rounding, label, _layout[2], anchor = TOP);
      if (wall_label)
        position(BACK) tag("remove") recolor(_cut_color)
          text3d(label, h = KL_PAINTING_HANDLE_TOP_BIN_LABEL_DEPTH + KL_EPSILON, size = KL_PAINTING_HANDLE_TOP_BIN_LABEL_SIZE, atype = "ycenter", anchor = TOP, spin = 180,
            orient = BACK);
      children();
    }
}

// One pocket cutter centred on the origin, chamfered at the top; both outlines run counterclockwise, so the faces need reversing
function _painting_handle_top_bin_pocket_vnf(pocket_axes, exponent, corner_rounding = 0) =
  let(
    _depth = KL_PAINTING_HANDLE_TOP_BIN_POCKET_DEPTH + KL_EPSILON,
    // both profiles take the mouth's segment count, so they pair up point by point
    $fn = segs(max(pocket_axes) + KL_PAINTING_HANDLE_TOP_BIN_POCKET_CHAMFER),
    _path = function (outset) let(_axes = pocket_axes + [outset, outset])
    exponent == INF ? ccw_polygon(rect(2 * _axes, rounding = corner_rounding + KL_PAINTING_HANDLE_TOP_BIN_POCKET_CLEARANCE + outset)) : superellipse(_axes, exponent),
    _outline = _path(0),
    _mouth = _path(KL_PAINTING_HANDLE_TOP_BIN_POCKET_CHAMFER)
  )
  vnf_vertex_array([path3d(_outline, -_depth / 2), path3d(_outline, _depth / 2 - KL_PAINTING_HANDLE_TOP_BIN_POCKET_CHAMFER), path3d(_mouth, _depth / 2)], caps = true, col_wrap = true, reverse = true);

// All pockets as one polyhedron and all floor labels as one solid: cheap to evaluate, and two elements the preview never expands per pocket
module _painting_handle_top_bin_pockets(counts, pitch, pocket_axes, exponent, corner_rounding, label, rotated, anchor = CENTER, spin = 0, orient = UP) {
  _depth = KL_PAINTING_HANDLE_TOP_BIN_POCKET_DEPTH + KL_EPSILON;
  _pocket = _painting_handle_top_bin_pocket_vnf(pocket_axes, exponent, corner_rounding);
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
