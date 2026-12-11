// Astronomican - Painting Handle Stand
//
// Gridfinity bin that holds painting handles upright to dry and stores spare supports lying flat.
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

KL_PAINTING_HANDLE_STAND_HOLE_CLEARANCE = 0.3;  // looser than HomeRacker's 0.2, so supports glide in and out
KL_PAINTING_HANDLE_STAND_HOLE_SIZE = BASE_UNIT + KL_PAINTING_HANDLE_STAND_HOLE_CLEARANCE;
KL_PAINTING_HANDLE_STAND_HOLE_DEPTH = BASE_UNIT;
KL_PAINTING_HANDLE_STAND_HOLE_CHAMFER = BASE_STRENGTH;  // funnels the support in
KL_PAINTING_HANDLE_STAND_HOLE_FLOOR = KL_PRINTING_LAYER_HEIGHT * 3;
KL_PAINTING_HANDLE_STAND_FUNNEL_SIZE = KL_PAINTING_HANDLE_STAND_HOLE_SIZE + 2 * KL_PAINTING_HANDLE_STAND_HOLE_CHAMFER;
KL_PAINTING_HANDLE_STAND_FUNNEL_GAP_MIN = 0.8;  // two 0.4mm lines between neighbouring funnels
KL_PAINTING_HANDLE_STAND_FUNNEL_GAP_MAX = 2;    // spare room beyond this stays at the edges
// Perimeter top magnet islands stand along every wall; the funnels keep clear of them
KL_PAINTING_HANDLE_STAND_ISLAND_RESERVE = KL_GRIDFINITY_MAGNET_OUTLINE_OFFSET - KL_GRIDFINITY_BIN_WALL_THICKNESS + KL_GRIDFINITY_ISLAND_SIZE / 2;
// The holes sit in the floor above the bin base, clear of the gaps between the Gridfinity feet
KL_PAINTING_HANDLE_STAND_FLOOR_THICKNESS = KL_PAINTING_HANDLE_STAND_HOLE_FLOOR + KL_PAINTING_HANDLE_STAND_HOLE_DEPTH;

/**
 * 🔢 painting_handle_stand_layout function
 *
 * Returns [[holes_x, holes_y], [pitch_x, pitch_y]] for a stand of the given grid units.
 * Each axis takes as many holes as fit with the minimum funnel gap, then widens the gaps up to the maximum to fill the room between the top magnets.
 *
 * Usage:
 *   painting_handle_stand_layout(5, 5)  // [[9, 9], [20.75, 20.75]]
 */
function painting_handle_stand_layout(units_x, units_y) =
  let(
    _inside = bin_outline(units_x, units_y) - 2 * [KL_GRIDFINITY_BIN_WALL_THICKNESS, KL_GRIDFINITY_BIN_WALL_THICKNESS],
    _axes = [for (room = _inside - 2 * [KL_PAINTING_HANDLE_STAND_ISLAND_RESERVE, KL_PAINTING_HANDLE_STAND_ISLAND_RESERVE]) _painting_handle_stand_axis(room)]
  )
  [[_axes[0][0], _axes[1][0]], [_axes[0][1], _axes[1][1]]];

// [holes, pitch] along one axis with room for the funnels
function _painting_handle_stand_axis(room) =
  let(
    _holes = max(0, floor((room + KL_PAINTING_HANDLE_STAND_FUNNEL_GAP_MIN) / (KL_PAINTING_HANDLE_STAND_FUNNEL_SIZE + KL_PAINTING_HANDLE_STAND_FUNNEL_GAP_MIN))),
    _gap = _holes > 1 ? min(KL_PAINTING_HANDLE_STAND_FUNNEL_GAP_MAX, (room - _holes * KL_PAINTING_HANDLE_STAND_FUNNEL_SIZE) / (_holes - 1)) : KL_PAINTING_HANDLE_STAND_FUNNEL_GAP_MAX
  )
  [_holes, KL_PAINTING_HANDLE_STAND_FUNNEL_SIZE + _gap];

/**
 * 🧺 painting_handle_stand module
 *
 * Public, the module consumers call. BOSL2 attachable.
 * A HomeRacker Gridfinity bin with a solid floor full of 15mm deep support holes, so painting handles stand upright to dry.
 * Holes have a 2mm funnel chamfer, 0.8 to 2mm between neighbouring funnels, spread to fill the floor; see painting_handle_stand_layout().
 * Walls and a stacking lip leave room for spare supports lying flat. Optional magnets in the feet hold the stand on a top bin; perimeter top magnets take a bin on top, and the holes keep clear of them.
 *
 * Parameters:
 *   units_x (int, default=5): grid units along X, at least 2 to leave room inside the top magnets.
 *   units_y (int, default=5): grid units along Y, at least 2.
 *   units_z (int, default=6): height units; the room above the floor must take a support lying flat.
 *   magnet_holes (bool, default=true): magnet pockets in the feet.
 *   debug_colors (bool, default=false): color the bin parts as homeracker's bin() does.
 *   disable_chamfer (bool, default=false): drop the hole chamfers.
 *   anchor (vector, default=BOTTOM): BOSL2 anchor point.
 *   spin (number, default=0): BOSL2 spin rotation.
 *   orient (vector, default=UP): BOSL2 orientation vector.
 *
 * Produces:
 *   The stand in print orientation, Gridfinity feet down.
 *
 * Usage:
 *   painting_handle_stand(5, 5);
 */
module painting_handle_stand(units_x = 5, units_y = 5, units_z = 6, magnet_holes = true, debug_colors = false, disable_chamfer = false, anchor = BOTTOM, spin = 0, orient = UP) {
  _layout = painting_handle_stand_layout(units_x, units_y);
  _holes = _layout[0];
  _inside_height = units_z * KL_GRIDFINITY_HEIGHT_UNIT - BB_HEIGHT - KL_PAINTING_HANDLE_STAND_FLOOR_THICKNESS;
  assert(_holes.x >= 1 && _holes.y >= 1, "The stand needs room for at least one support hole");
  assert(_inside_height >= BASE_UNIT, str("units_z ", units_z, " leaves ", _inside_height, "mm above the floor, a support lying flat needs ", BASE_UNIT, "mm"));

  diff()
    bin(units_x, units_y, units_z, floor_thickness = KL_PAINTING_HANDLE_STAND_FLOOR_THICKNESS, magnet_holes = magnet_holes, top_magnets = "perimeter", debug_colors = debug_colors,
      anchor = anchor, spin = spin, orient = orient) {
      position("inside_bottom") up(KL_EPSILON)
        tag("remove") recolor(debug_colors ? KL_MARTIAN_RED : KL_GRIDFINITY_BIN_PRIMARY_COLOR)
          _painting_handle_stand_holes(_holes, _layout[1], disable_chamfer ? 0 : KL_PAINTING_HANDLE_STAND_HOLE_CHAMFER, anchor = TOP);
      children();
    }
}

// All support holes as one polyhedron: cheap to evaluate, and a single element the preview never has to expand per hole
module _painting_handle_stand_holes(holes, pitch, chamfer, anchor = CENTER, spin = 0, orient = UP) {
  _size = KL_PAINTING_HANDLE_STAND_HOLE_SIZE;
  _depth = KL_PAINTING_HANDLE_STAND_HOLE_DEPTH + KL_EPSILON;
  _levels = [
    [_size, -_depth / 2],
    if (chamfer > 0)[_size, _depth / 2 - chamfer],
    [_size + 2 * chamfer, _depth / 2],
  ];
  _hole = vnf_vertex_array([for (level = _levels) path3d(rect(level[0]), level[1])], caps = true, col_wrap = true);
  _centers = [for (x = [0:holes.x - 1], y = [0:holes.y - 1])[(x - (holes.x - 1) / 2) * pitch.x, (y - (holes.y - 1) / 2) * pitch.y, 0]];
  _vnf = _painting_handle_vnf_copies(_hole, _centers);
  attachable(anchor, spin, orient, size = [(holes.x - 1) * pitch.x + _size + 2 * chamfer, (holes.y - 1) * pitch.y + _size + 2 * chamfer, _depth]) {
    vnf_polyhedron(_vnf);
    children();
  }
}
