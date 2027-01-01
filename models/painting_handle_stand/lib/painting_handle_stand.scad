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
// SOFTWARE.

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
    _axes = [for (room = _inside - 2 * [KL_PAINTING_HANDLE_STAND_ISLAND_RESERVE, KL_PAINTING_HANDLE_STAND_ISLAND_RESERVE]) painting_handle_stand_axis(room)]
  )
  [[_axes[0][0], _axes[1][0]], [_axes[0][1], _axes[1][1]]];

/**
 * 📏 painting_handle_stand_axis function
 *
 * Returns [count, pitch] along one axis: as many items as fit with the minimum gap, the gaps then widened up to the maximum to fill the room.
 * Shared with the fine tip bin.
 *
 * Parameters:
 *   room (number): length available for the items.
 *   size (number, default=KL_PAINTING_HANDLE_STAND_FUNNEL_SIZE): item width along the axis.
 *   gap_min (number, default=0.8): smallest gap between neighbouring items.
 *   gap_max (number, default=2): largest gap; spare room beyond it stays at the edges.
 *
 * Usage:
 *   painting_handle_stand_axis(100)  // [5, 20.175]
 */
function painting_handle_stand_axis(room, size = KL_PAINTING_HANDLE_STAND_FUNNEL_SIZE, gap_min = KL_PAINTING_HANDLE_STAND_FUNNEL_GAP_MIN, gap_max = KL_PAINTING_HANDLE_STAND_FUNNEL_GAP_MAX) =
  let(
    _count = max(0, floor((room + gap_min) / (size + gap_min))),
    _gap = _count > 1 ? min(gap_max, (room - _count * size) / (_count - 1)) : gap_max
  )
  [_count, size + _gap];

/**
 * 📐 painting_handle_stand_height function
 *
 * Returns the height units of a stand whose room above the floor takes a support lying flat.
 *
 * Usage:
 *   painting_handle_stand_height()  // 6
 */
function painting_handle_stand_height() = ceil((BB_HEIGHT + KL_PAINTING_HANDLE_STAND_FLOOR_THICKNESS + BASE_UNIT) / KL_GRIDFINITY_HEIGHT_UNIT);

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
 *   units_z (int, default=0): height units; 0 picks painting_handle_stand_height(), a lower stand warns that a support lying flat doesn't fit, one too low for its floor rises to 3 with a warning.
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
module painting_handle_stand(units_x = 5, units_y = 5, units_z = 0, magnet_holes = true, debug_colors = false, disable_chamfer = false, anchor = BOTTOM, spin = 0, orient = UP) {
  _layout = painting_handle_stand_layout(units_x, units_y);
  _holes = _layout[0];
  _min_units_z = painting_handle_stand_height();
  // The lowest stand whose walls rise above the floor
  _lowest_units_z = floor((BB_HEIGHT + KL_PAINTING_HANDLE_STAND_FLOOR_THICKNESS) / KL_GRIDFINITY_HEIGHT_UNIT) + 1;
  _units_z = max(units_z > 0 ? units_z : _min_units_z, _lowest_units_z);
  assert(_holes.x >= 1 && _holes.y >= 1, "The stand needs room for at least one support hole");
  if (units_z > 0 && units_z < _lowest_units_z)
    echo(str("WARNING: the stand needs ", _lowest_units_z, " height units for its floor, raised from ", units_z));
  if (_units_z < _min_units_z)
    echo(str("WARNING: the stand needs ", _min_units_z, " height units for a support lying flat, built with ", _units_z));

  diff()
    bin(units_x, units_y, _units_z, floor_thickness = KL_PAINTING_HANDLE_STAND_FLOOR_THICKNESS, magnet_holes = magnet_holes, top_magnets = "perimeter", debug_colors = debug_colors,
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
