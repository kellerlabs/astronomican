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
KL_BASE_INSERT_FLOOR_THICKNESS = KL_PRINTING_LAYER_HEIGHT * 2;  // sets the pull force toward the tray
KL_BASE_INSERT_MIN_WALL = KL_PRINTING_LAYER_WIDTH * 3;
KL_BASE_INSERT_CHAMFER = KL_PRINTING_LAYER_HEIGHT * 2;
KL_BASES = import("../../../data/bases.json");

/**
 * 🔎 round_base function
 *
 * Returns the bases.json entry of the round base with the given nominal diameter.
 * Its inner_diameter and inner_height are undef until measured.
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
 *   max_magnets_on_ring(5.28, 8.5)  // 3
 */
function max_magnets_on_ring(ring_radius, pocket_spacing) =
  ring_radius < 0 ? 0
  : pocket_spacing > 2 * ring_radius ? 1
  : floor(180 / asin(pocket_spacing / (2 * ring_radius)));

/**
 * 📐 base_insert module
 *
 * Public, the module consumers call. BOSL2 attachable.
 * A cylinder that fills the hollow underside of a round base, with magnet pockets open toward the model.
 * The bottom face sits flush with the base rim on the tray; the floor below the magnets sets the pull force.
 * A floor too thick for the hollow makes the insert stick out below the rim, with a warning.
 * One magnet sits centred, more are spread evenly on a ring; a count above what fits drops to the maximum, with a warning.
 * Both edges and the pocket openings carry a two-layer chamfer.
 *
 * Parameters:
 *   inner_diameter (number): measured inner diameter of the base hollow, smallest value if the wall tapers.
 *   inner_height (number): measured depth of the base hollow; the insert has this height unless floor and magnet need more.
 *   magnet_count (int, default=1): number of magnets, capped at what fits.
 *   magnet_diameter (number, default=6): magnet diameter.
 *   magnet_height (number, default=2): magnet height.
 *   magnet_ring_radius (number, default=undef): ring radius for magnet_count > 1; undef places the pockets as far out as the wall allows.
 *   floor_thickness (number, default=0.4): material between magnet and tray.
 *   fit_clearance (number, default=KL_TOLERANCE): subtracted from inner_diameter.
 *   debug_colors (bool, default=false): color the magnet pockets KL_MARTIAN_RED.
 *   disable_chamfer (bool, default=false): drop the chamfers on both edges and the pocket openings.
 *   anchor (vector, default=BOTTOM): BOSL2 anchor point.
 *   spin (number, default=0): BOSL2 spin rotation.
 *   orient (vector, default=UP): BOSL2 orientation vector.
 *
 * Produces:
 *   The insert in print orientation, tray side down, with children attached to its bounding cylinder.
 *
 * Usage:
 *   base_insert(inner_diameter = 21.26, inner_height = 2.5);
 *   base_insert(inner_diameter = 59.85, inner_height = 2.8, magnet_count = 3);
 */
module base_insert(inner_diameter, inner_height, magnet_count = 1,
  magnet_diameter = KL_BASE_INSERT_MAGNET_DIAMETER, magnet_height = KL_BASE_INSERT_MAGNET_HEIGHT, magnet_ring_radius = undef,
  floor_thickness = KL_BASE_INSERT_FLOOR_THICKNESS, fit_clearance = KL_TOLERANCE,
  debug_colors = false, disable_chamfer = false, anchor = BOTTOM, spin = 0, orient = UP) {

  _diameter = assert(is_num(inner_diameter) && is_num(inner_height), "inner_diameter and inner_height must be measured numbers") inner_diameter - fit_clearance;
  _height = max(inner_height, floor_thickness + magnet_height);
  _protrusion = _height - inner_height;
  _hole_diameter = magnet_diameter + KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE;
  _hole_depth = _height - floor_thickness;
  _chamfer = disable_chamfer ? 0 : KL_BASE_INSERT_CHAMFER;
  _pocket_spacing = _hole_diameter + 2 * _chamfer + KL_BASE_INSERT_MIN_WALL;                       // wall measured between chamfered pocket mouths
  _max_ring_radius = _diameter / 2 - _hole_diameter / 2 - _chamfer * 2 - KL_BASE_INSERT_MIN_WALL;  // wall measured at the chamfered top
  _ring_limit = is_undef(magnet_ring_radius) ? _max_ring_radius : magnet_ring_radius;
  _max_magnet_count = _max_ring_radius < 0 ? 0 : max_magnets_on_ring(_ring_limit, _pocket_spacing);
  _magnet_count = min(magnet_count, _max_magnet_count);
  _ring_radius = _magnet_count == 1 ? 0 : _ring_limit;

  assert(is_int(magnet_count) && magnet_count >= 1, "magnet_count must be a positive integer");
  assert(_max_magnet_count >= 1, str("A ", _diameter, "mm insert is too small for a ", magnet_diameter, "mm magnet"));
  assert(_ring_radius <= _max_ring_radius, str("Magnet pockets don't fit inside a ", _diameter, "mm insert"));
  assert(_magnet_count < 2 || 2 * _ring_radius * sin(180 / _magnet_count) >= _pocket_spacing, str(_magnet_count, " magnets overlap on a ", _ring_radius, "mm ring"));
  if (magnet_count > _max_magnet_count)
    echo(str("WARNING: a ", _diameter, "mm insert fits at most ", _max_magnet_count, " magnets of ", magnet_diameter, "mm on a ", _ring_limit, "mm ring, rendering ", _max_magnet_count, " instead of ", magnet_count));
  if (_protrusion > 0)
    echo(str("WARNING: floor and magnet need ", _height, "mm, the insert sticks out ", _protrusion, "mm below the base rim"));

  attachable(anchor = anchor, spin = spin, orient = orient, d = _diameter, h = _height) {
    recolor(KL_BASE_INSERT_PRIMARY_COLOR)
      diff()
        cyl(d = _diameter, h = _height, chamfer = _chamfer) {
          tag("remove") position(TOP) up(KL_EPSILON)
            zrot_copies(n = _magnet_count, r = _ring_radius)
              recolor(debug_colors ? KL_MARTIAN_RED : KL_BASE_INSERT_PRIMARY_COLOR)
                cyl(d = _hole_diameter, h = _hole_depth + KL_EPSILON, chamfer2 = -_chamfer, anchor = TOP);
        }
    children();
  }
}
