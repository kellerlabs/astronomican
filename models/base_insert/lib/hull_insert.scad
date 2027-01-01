// Astronomican - Hull Insert
//
// This file is part of Astronomican by KellerLab.
// It contains the hull_insert module: a rectangular magnet insert glued into the recessed underside of a vehicle.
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

include <homeracker/models/essentials/lib/kl_cuboid.scad>
include <base_insert.scad>

KL_HULL_INSERT_RECESS = 2;        // room for mating parts to reach into the hull and stop it from sliding
KL_HULL_INSERT_ROUNDING = 2;      // vertical edges, keeps corners from bulging in print
KL_HULL_INSERT_ARROW_WIDTH = 10;  // points to the deep end on the tray side
KL_HULLS = import("../../../data/hulls.json");

/**
 * 🔎 hull_by_name function
 *
 * Returns the hulls.json entry of the named hull; the parts dropdowns list these names.
 *
 * Usage:
 *   hull_by_name("Martian hover tank 65x54").inner_length  // 65
 */
function hull_by_name(name) =
  let(_matches = [for (hull = KL_HULLS.hulls) if (hull.name == name) hull])
  assert(len(_matches) == 1, str("No hull named ", name, " in data/hulls.json"))
  _matches[0];

/**
 * 🧲 hull_magnet_positions function
 *
 * Returns the [x, y] centres of the four magnets in a rectangular hull: the shared magnet interface of the insert and every mating part.
 * They sit at ring_fraction of the inner length and width, capped where the wall gets thinner than the minimum.
 * A fraction that puts magnets on each other widens until they clear, with a warning.
 * Depends only on the measured inner size and the magnets, never on print tuning.
 *
 * Parameters:
 *   inner_length (number): measured inner length of the hull recess.
 *   inner_width (number): measured inner width of the hull recess.
 *   magnet_diameter (number, default=6): magnet diameter.
 *   ring_fraction (number, default=2/3): magnet rectangle as a fraction of the inner length and width.
 *
 * Usage:
 *   hull_magnet_positions(65, 54)  // [[21.67, 18], [-21.67, 18], [-21.67, -18], [21.67, -18]]
 */
function hull_magnet_positions(inner_length, inner_width, magnet_diameter = KL_BASE_INSERT_MAGNET_DIAMETER, ring_fraction = KL_BASE_INSERT_MAGNET_RING_FRACTION) =
  let(
    _hole_diameter = magnet_diameter + KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE,
    _min_offset = (_hole_diameter + 2 * KL_BASE_INSERT_CHAMFER + KL_BASE_INSERT_MIN_WALL) / 2,
    _edge_margin = _hole_diameter / 2 + 2 * KL_BASE_INSERT_CHAMFER + KL_BASE_INSERT_MIN_WALL,
    _requested = ring_fraction * [inner_length, inner_width] / 2,
    _caps = [for (size = [inner_length, inner_width])(size - KL_TOLERANCE) / 2 - _edge_margin],
    _offsets = [for (i = [0, 1]) min(max(_requested[i], _min_offset), _caps[i])]
  )
  assert(min(_caps) >= _min_offset, str("Four ", magnet_diameter, "mm magnets don't fit in a ", inner_length, "x", inner_width, "mm hull"))
  let(_warning = min(_requested) >= _min_offset ? undef : echo(str("WARNING: a ", ring_fraction, " ring fraction puts magnets on each other, widened to ", _offsets.x, " by ", _offsets.y, "mm from the centre")))
  [[_offsets.x, _offsets.y], [-_offsets.x, _offsets.y], [-_offsets.x, -_offsets.y], [_offsets.x, -_offsets.y]];

/**
 * 🚜 hull_insert module
 *
 * Public, the module consumers call. BOSL2 attachable.
 * A wedge with rounded vertical edges for the recessed underside of a vehicle whose hull floor tilts against the ground: the model side follows the floor, the tray side stays parallel to the ground.
 * The tray side sits recess above the hull's rim, so mating parts reach into the hull and can't slide off.
 * Four magnet shafts open toward the model and reach down to the floor; positions come from hull_magnet_positions().
 * A recess that leaves too little height for floor and magnet shrinks, with a warning.
 * The tray side carries two-layer grooves: a circle around each magnet, spokes from the centre and an arrow to the deep end.
 *
 * Parameters:
 *   inner_length (number): measured length of the hull recess the insert covers, from shallow to deep end.
 *   inner_width (number): measured inner width of the hull recess.
 *   inner_height_deep (number): measured depth from the rim to the hull floor at the deep end.
 *   inner_height_shallow (number): measured depth from the rim to the hull floor at the shallow end.
 *   recess (number, default=2): distance from the hull's rim up to the tray side.
 *   magnet_diameter (number, default=6): magnet diameter.
 *   magnet_height (number, default=2): magnet height.
 *   magnet_ring_fraction (number, default=2/3): magnet rectangle as a fraction of the inner length and width.
 *   floor_thickness (number, default=0.4): material between magnet and tray.
 *   fit_clearance (number, default=KL_TOLERANCE): gap left between insert and hull walls, both sides together.
 *   material_shrink (number, default=0): fraction the filament shrinks by; the outline grows so the print keeps fit_clearance.
 *   debug_colors (bool, default=false): color the magnet shafts and grooves KL_MARTIAN_RED.
 *   disable_chamfer (bool, default=false): drop the chamfers on all edges and the shaft openings.
 *   anchor (vector, default=BOTTOM): BOSL2 anchor point.
 *   spin (number, default=0): BOSL2 spin rotation.
 *   orient (vector, default=UP): BOSL2 orientation vector.
 *
 * Produces:
 *   The insert in print orientation, tray side down, deep end toward +X, with children attached to its bounding box.
 *
 * Usage:
 *   hull_insert(inner_length = 65, inner_width = 54, inner_height_deep = 11.6, inner_height_shallow = 9.6);
 */
module hull_insert(inner_length, inner_width, inner_height_deep, inner_height_shallow, recess = KL_HULL_INSERT_RECESS,
  magnet_diameter = KL_BASE_INSERT_MAGNET_DIAMETER, magnet_height = KL_BASE_INSERT_MAGNET_HEIGHT, magnet_ring_fraction = KL_BASE_INSERT_MAGNET_RING_FRACTION,
  floor_thickness = KL_BASE_INSERT_FLOOR_THICKNESS, fit_clearance = KL_TOLERANCE, material_shrink = 0,
  debug_colors = false, disable_chamfer = false, anchor = BOTTOM, spin = 0, orient = UP) {

  assert(is_num(inner_length) && is_num(inner_width), "inner_length and inner_width must be measured numbers");
  assert(is_num(inner_height_deep) && is_num(inner_height_shallow), "inner_height_deep and inner_height_shallow must be measured numbers");
  assert(inner_height_deep >= inner_height_shallow, "inner_height_deep must not be smaller than inner_height_shallow");
  assert(is_num(material_shrink) && material_shrink >= 0 && material_shrink < 1, "material_shrink must be a fraction from 0 to below 1");

  _size = ([inner_length, inner_width] - [fit_clearance, fit_clearance]) / (1 - material_shrink);
  _slope = (inner_height_deep - inner_height_shallow) / inner_length;
  _hole_diameter = magnet_diameter + KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE;
  _chamfer = disable_chamfer ? 0 : KL_BASE_INSERT_CHAMFER;
  _positions = hull_magnet_positions(inner_length, inner_width, magnet_diameter, magnet_ring_fraction);
  _inner_height = (inner_height_deep + inner_height_shallow) / 2;
  // The outer edge of the shafts at the shallow end has the least height for floor and magnet
  _max_recess = _inner_height - _slope * (_positions[0].x + _hole_diameter / 2) - floor_thickness - magnet_height;
  _recess = min(recess, _max_recess);

  // Heights of the model side above the tray side, in the centre and at the deep end
  _centre_height = _inner_height - _recess;
  _height = _centre_height + _slope * _size.x / 2;

  if (_recess < recess)
    echo(str("WARNING: a ", recess, "mm recess leaves too little height for floor and magnet, ", _recess < 0 ? str("the insert sticks out ", -_recess, "mm below the rim") : str("reduced to ", _recess, "mm")));

  attachable(anchor = anchor, spin = spin, orient = orient, size = [_size.x, _size.y, _height]) {
    recolor(KL_BASE_INSERT_PRIMARY_COLOR)
      diff()
        kl_cuboid([_size.x, _size.y, _height], rounding = KL_HULL_INSERT_ROUNDING, chamfer = _chamfer, chamfer_edges = [BOTTOM]) {
          _base_insert_markings(_positions, _hole_diameter, debug_colors);
          _hull_insert_arrow(_positions, _hole_diameter, debug_colors);
          // Trims the top to a kl_cuboid sheared along the hull floor, so its chamfer follows the tilt
          align(BOTTOM, inside = true)
            tag_diff("remove", "hull")
              cuboid([_size.x + 2, _size.y + 2, 2 * _height])
                tag("hull") position(BOTTOM) up(_centre_height) skew(szx = _slope)
                  kl_cuboid([_size.x, _size.y, 3 * _height], rounding = KL_HULL_INSERT_ROUNDING, chamfer = _chamfer, chamfer_edges = [TOP], anchor = TOP);
          align(BOTTOM, inside = true)
            recolor(debug_colors ? KL_MARTIAN_RED : KL_BASE_INSERT_PRIMARY_COLOR)
              move_copies(_positions)
                up(floor_thickness)
                  cyl(d = _hole_diameter, h = _centre_height + _slope * $pos.x - floor_thickness, chamfer2 = -_chamfer)
                    attach(TOP, BOTTOM, overlap = KL_EPSILON) cyl(d = _hole_diameter + 2 * _chamfer, h = _height);
        }
    children();
  }
}

// Arrow into the tray side pointing to the deep end, between the magnets there
module _hull_insert_arrow(positions, hole_diameter, debug_colors) {
  _circle_radius = hole_diameter / 2 + KL_BASE_INSERT_MARKING_GAP + KL_BASE_INSERT_MARKING_WIDTH;
  _width = min(KL_HULL_INSERT_ARROW_WIDTH, 2 * (positions[0].y - _circle_radius - KL_BASE_INSERT_MARKING_GAP));
  if (_width > 0)
    align(BOTTOM, inside = true, shiftout = KL_EPSILON)
      recolor(debug_colors ? KL_MARTIAN_RED : KL_BASE_INSERT_PRIMARY_COLOR)
        right(positions[0].x) regular_prism(3, side = _width, h = KL_BASE_INSERT_MARKING_DEPTH + KL_EPSILON);
}
