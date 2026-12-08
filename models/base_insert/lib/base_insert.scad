// Astronomican - Base Insert
//
// This file is part of Astronomican by KellerLab.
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
// SOFTWARE.

include <BOSL2/std.scad>
include <../../essentials/lib/constants.scad>

KL_BASE_INSERT_PRIMARY_COLOR = KL_SCORCHED_EARTH;
KL_BASE_INSERT_MAGNET_DIAMETER = 6;
KL_BASE_INSERT_MAGNET_HEIGHT = 2;
KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE = 0.5;                     // 6.5mm hole fits 6x2mm disc magnets
KL_BASE_INSERT_MAGNET_RING_FRACTION = 2 / 3;                    // of the measured inner radius; mating parts rely on it
KL_BASE_INSERT_FLOOR_THICKNESS = KL_PRINTING_LAYER_HEIGHT * 2;  // sets the pull force toward the tray
KL_BASE_INSERT_MIN_WALL = KL_PRINTING_LAYER_WIDTH * 3;
KL_BASE_INSERT_CHAMFER = KL_PRINTING_LAYER_HEIGHT * 2;
KL_BASE_INSERT_SHRINK_COMPENSATION = 0.25;  // Bambu TPU for AMS (68D) prints inserts 0.25mm under size
KL_BASE_INSERT_MARKING_WIDTH = 1;
KL_BASE_INSERT_MARKING_GAP = 1;  // keeps the grooves off the floor that holds the magnets
KL_BASE_INSERT_MARKING_DEPTH = KL_PRINTING_LAYER_HEIGHT * 2;
KL_BASES = import("../../../data/bases.json");

/**
 * 🔎 round_base function
 *
 * Returns the bases.json entry of the round base with the given nominal diameter.
 * Its inner_diameter, inner_opening_diameter and inner_height are undef until measured.
 *
 * Parameters:
 *   diameter (number): nominal base diameter in mm, as listed in the base size guide.
 *
 * Usage:
 *   round_base(32).inner_diameter
 */
function round_base(diameter) =
  let(_matches = [for (base = KL_BASES.bases) if (base.shape == "round" && base.diameter == diameter) base])
  assert(len(_matches) == 1, str("No round base with diameter ", diameter, " in data/bases.json"))
  _matches[0];

/**
 * 🔢 max_magnets_on_ring function
 *
 * Returns how many pockets fit on a ring, 1 for a single centred pocket, 0 if none fits.
 *
 * Parameters:
 *   ring_radius (number): radius of the ring the pockets sit on; negative when even a centred pocket doesn't fit.
 *   pocket_spacing (number): minimum distance between pocket centres, chamfered pocket mouth plus wall.
 *
 * Usage:
 *   max_magnets_on_ring(5.34, 8.5)  // 3
 */
function max_magnets_on_ring(ring_radius, pocket_spacing) =
  ring_radius < 0 ? 0
  : pocket_spacing > 2 * ring_radius ? 1
  : floor(180 / asin(pocket_spacing / (2 * ring_radius)));

/**
 * 🧲 magnet_layout function
 *
 * Returns [magnet_count, ring_radius] for a base hollow: the shared magnet interface of inserts and every mating part.
 * Depends only on the measured inner diameter and the magnets, never on print tuning, so glued inserts keep matching.
 * The ring sits at ring_fraction of the inner radius, capped where the wall to the chamfered edge gets thinner than the minimum.
 * magnet_count drops to what fits on the ring; one magnet sits centred.
 *
 * Parameters:
 *   inner_diameter (number): measured inner diameter of the base hollow, smallest value of the tapered wall.
 *   magnet_count (int): requested number of magnets.
 *   magnet_diameter (number, default=6): magnet diameter.
 *   magnet_ring_radius (number, default=undef): explicit ring radius; every mating part needs the same value.
 *   ring_fraction (number, default=2/3): ring radius as a fraction of the inner radius.
 *
 * Usage:
 *   magnet_layout(59.85, 3)  // [3, 19.95]
 */
function magnet_layout(inner_diameter, magnet_count, magnet_diameter = KL_BASE_INSERT_MAGNET_DIAMETER,
  magnet_ring_radius = undef, ring_fraction = KL_BASE_INSERT_MAGNET_RING_FRACTION) =
  let(
    _hole_diameter = magnet_diameter + KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE,
    _pocket_spacing = _hole_diameter + 2 * KL_BASE_INSERT_CHAMFER + KL_BASE_INSERT_MIN_WALL,  // wall measured between chamfered pocket mouths
    _max_ring_radius = (inner_diameter - KL_TOLERANCE) / 2 - _hole_diameter / 2 - 2 * KL_BASE_INSERT_CHAMFER - KL_BASE_INSERT_MIN_WALL,
    _ring_radius = is_undef(magnet_ring_radius) ? min(ring_fraction * inner_diameter / 2, _max_ring_radius) : magnet_ring_radius,
    _max_count = _max_ring_radius < 0 ? 0 : max_magnets_on_ring(_ring_radius, _pocket_spacing),
    _count = min(magnet_count, _max_count)
  )
  assert(_count < 2 || _ring_radius <= _max_ring_radius, str("Magnet pockets don't fit on a ", _ring_radius, "mm ring inside a ", inner_diameter, "mm hollow"))
  assert(_count < 2 || 2 * _ring_radius * sin(180 / _count) >= _pocket_spacing, str(_count, " magnets overlap on a ", _ring_radius, "mm ring"))
  [_count, _count == 1 ? 0 : _ring_radius];

/**
 * 📐 base_insert module
 *
 * Public, the module consumers call. BOSL2 attachable.
 * A frustum that fills the tapered hollow underside of a round base, with magnet pockets open toward the model.
 * The wide face sits flush with the base rim on the tray; the floor below the magnets sets the pull force.
 * Without a measured opening the insert is a cylinder of the inner diameter.
 * A floor too thick for the hollow extends the insert straight below the rim, with a warning.
 * Magnet positions come from magnet_layout(); a count above what fits drops to the maximum, with a warning.
 * Both edges and the pocket openings carry a two-layer chamfer.
 * The tray side carries two-layer grooves: a circle around each magnet and spokes from the centre, so users find the magnets.
 *
 * Parameters:
 *   inner_diameter (number): measured inner diameter at the deep end of the base hollow.
 *   inner_height (number): measured depth of the base hollow; the insert has this height unless floor and magnet need more.
 *   inner_opening_diameter (number, default=undef): measured inner diameter at the open rim; undef gives a cylinder.
 *   magnet_count (int, default=1): number of magnets, capped at what fits.
 *   magnet_diameter (number, default=6): magnet diameter.
 *   magnet_height (number, default=2): magnet height.
 *   magnet_ring_radius (number, default=undef): explicit ring radius for magnet_count > 1; undef uses the ring fraction.
 *   magnet_ring_fraction (number, default=2/3): ring radius as a fraction of the inner radius.
 *   floor_thickness (number, default=0.4): material between magnet and tray.
 *   fit_clearance (number, default=KL_TOLERANCE): gap left between insert and hollow wall.
 *   shrink_compensation (number, default=0.25): added to the diameter to offset filament shrink; 0.25 fits Bambu TPU for AMS.
 *   debug_colors (bool, default=false): color the magnet pockets KL_MARTIAN_RED.
 *   disable_chamfer (bool, default=false): drop the chamfers on both edges and the pocket openings.
 *   anchor (vector, default=BOTTOM): BOSL2 anchor point.
 *   spin (number, default=0): BOSL2 spin rotation.
 *   orient (vector, default=UP): BOSL2 orientation vector.
 *
 * Produces:
 *   The insert in print orientation, tray side down, with children attached to its bounding frustum.
 *
 * Usage:
 *   base_insert(inner_diameter = 21.38, inner_height = 2.5, inner_opening_diameter = 22.36);
 *   base_insert(inner_diameter = 59.85, inner_height = 2.8, inner_opening_diameter = 61.53, magnet_count = 3);
 */
module base_insert(inner_diameter, inner_height, inner_opening_diameter = undef, magnet_count = 1,
  magnet_diameter = KL_BASE_INSERT_MAGNET_DIAMETER, magnet_height = KL_BASE_INSERT_MAGNET_HEIGHT,
  magnet_ring_radius = undef, magnet_ring_fraction = KL_BASE_INSERT_MAGNET_RING_FRACTION,
  floor_thickness = KL_BASE_INSERT_FLOOR_THICKNESS, fit_clearance = KL_TOLERANCE, shrink_compensation = KL_BASE_INSERT_SHRINK_COMPENSATION,
  debug_colors = false, disable_chamfer = false, anchor = BOTTOM, spin = 0, orient = UP) {

  assert(is_num(inner_diameter) && is_num(inner_height), "inner_diameter and inner_height must be measured numbers");
  assert(is_int(magnet_count) && magnet_count >= 1, "magnet_count must be a positive integer");

  _size_offset = shrink_compensation - fit_clearance;
  _top_diameter = inner_diameter + _size_offset;
  _bottom_diameter = (is_undef(inner_opening_diameter) ? inner_diameter : inner_opening_diameter) + _size_offset;
  _height = max(inner_height, floor_thickness + magnet_height);
  _protrusion = _height - inner_height;
  _hole_diameter = magnet_diameter + KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE;
  _hole_depth = _height - floor_thickness;
  _chamfer = disable_chamfer ? 0 : KL_BASE_INSERT_CHAMFER;
  _layout = magnet_layout(inner_diameter, magnet_count, magnet_diameter, magnet_ring_radius, magnet_ring_fraction);
  _magnet_count = _layout[0];
  _ring_radius = _layout[1];
  _marking_inner_radius = _hole_diameter / 2 + KL_BASE_INSERT_MARKING_GAP;
  _spoke_length = _ring_radius - _marking_inner_radius - KL_BASE_INSERT_MARKING_WIDTH / 2;  // ends in the middle of the circle groove

  assert(_bottom_diameter >= _top_diameter, "inner_opening_diameter must not be smaller than inner_diameter");
  assert(_magnet_count >= 1, str("A ", inner_diameter, "mm hollow is too small for a ", magnet_diameter, "mm magnet"));
  if (magnet_count > _magnet_count)
    echo(str("WARNING: a ", inner_diameter, "mm hollow fits at most ", _magnet_count, " magnets of ", magnet_diameter, "mm on a ", _ring_radius, "mm ring, rendering ", _magnet_count, " instead of ", magnet_count));
  if (_protrusion > 0)
    echo(str("WARNING: floor and magnet need ", _height, "mm, the insert sticks out ", _protrusion, "mm below the base rim"));

  attachable(anchor = anchor, spin = spin, orient = orient, d1 = _bottom_diameter, d2 = _top_diameter, h = _height) {
    recolor(KL_BASE_INSERT_PRIMARY_COLOR)
      diff()
        up(_protrusion / 2)  // the frustum fills the hollow; a protrusion hangs below it inside the same bounding box
          cyl(d1 = _bottom_diameter, d2 = _top_diameter, h = inner_height, chamfer1 = _protrusion > 0 ? 0 : _chamfer, chamfer2 = _chamfer) {
            if (_protrusion > 0)
              attach(BOTTOM, TOP) cyl(d = _bottom_diameter, h = _protrusion, chamfer1 = min(_chamfer, _protrusion)) _magnet_markings();
            else
              _magnet_markings();
            align(TOP, inside = true, shiftout = KL_EPSILON)
              zrot_copies(n = _magnet_count, r = _ring_radius)
                recolor(debug_colors ? KL_MARTIAN_RED : KL_BASE_INSERT_PRIMARY_COLOR)
                  cyl(d = _hole_diameter, h = _hole_depth + KL_EPSILON, chamfer2 = -_chamfer);
          }
    children();
  }

  // Grooves into the tray side of whichever part is lowest
  module _magnet_markings() {
    align(BOTTOM, inside = true, shiftout = KL_EPSILON)
      recolor(debug_colors ? KL_MARTIAN_RED : KL_BASE_INSERT_PRIMARY_COLOR) {
        zrot_copies(n = _magnet_count, r = _ring_radius)
          tube(ir = _marking_inner_radius, wall = KL_BASE_INSERT_MARKING_WIDTH, h = KL_BASE_INSERT_MARKING_DEPTH + KL_EPSILON);
        if (_magnet_count > 1 && _spoke_length > 0)
          zrot_copies(n = _magnet_count, r = _spoke_length / 2)
            cuboid([_spoke_length, KL_BASE_INSERT_MARKING_WIDTH, KL_BASE_INSERT_MARKING_DEPTH + KL_EPSILON]);
      }
  }
}
