// Astronomican - Base Insert Test
//
// Test file for base_insert module, magnet_layout and round_base lookup.

include <../lib/base_insert.scad>

$fn = 32;

// Lookup returns measured and unmeasured values
assert(round_base(25).inner_diameter == 21.38);
assert(round_base(60).inner_opening_diameter == 61.53);
assert(is_undef(round_base(40).inner_height));
assert(is_undef(round_base(40).inner_opening_diameter));

// Base defaults: one magnet on a thin floor for small bases, three on a thicker floor above
assert(round_base(32).default_magnet_count == 1 && round_base(32).default_floor_thickness == 0.4);
assert(round_base(60).default_magnet_count == 3 && round_base(60).default_floor_thickness == 0.6);
assert(len([for (base = KL_BASES.bases) if (base.shape == "oval" && base.default_magnet_count != 2) base]) == 0);

// Magnet limits: none, centred only, ring
assert(max_magnets_on_ring(-1, 8.5) == 0);
assert(max_magnets_on_ring(3, 8.5) == 1);
assert(max_magnets_on_ring(5.34, 8.5) == 3);
assert(max_magnets_on_ring(19.95, 8.5) == 14);

// Shared layout: one magnet centred, rings at 2/3 of the inner radius or capped by the wall, counts clamped to what fits
assert(magnet_layout(21.38, 1) == [1, 0]);
assert(approx(magnet_layout(21.38, 7), [3, 5.34]));   // 25mm base, capped by the wall
assert(approx(magnet_layout(27.26, 8), [5, 8.28]));   // 32mm base, capped by the wall
assert(approx(magnet_layout(59.85, 3), [3, 19.95]));  // 60mm base at 2/3
assert(approx(magnet_layout(59.85, 20), [14, 19.95]));
assert(approx(magnet_layout(59.85, 13, magnet_ring_radius = 15), [10, 15]));
assert(approx(magnet_layout(59.85, 3, ring_fraction = 0.5), [3, 14.9625]));

// Every measured base renders tapered with its default magnets and floor
for (i = [0:2]) let(_base = round_base([25, 32, 60][i]))
  right([0, 30, 80][i])
    base_insert(
      inner_diameter = _base.inner_diameter, inner_height = _base.inner_height, inner_opening_diameter = _base.inner_opening_diameter,
      magnet_count = _base.default_magnet_count, floor_thickness = _base.default_floor_thickness
    );

// Unmeasured opening gives a cylinder; debug colors, no chamfers, no shrink compensation
back(70) base_insert(inner_diameter = 59.85, inner_height = 2.8, magnet_count = 4, debug_colors = true, disable_chamfer = true, shrink_compensation = 0);

// Too many magnets render the maximum of 3, with a warning
back(140) base_insert(inner_diameter = 21.38, inner_height = 2.5, inner_opening_diameter = 22.36, magnet_count = 7);

// Thick floor extends the tapered insert straight below the rim, with a warning
back(140) right(30) base_insert(inner_diameter = 21.38, inner_height = 2.5, inner_opening_diameter = 22.36, floor_thickness = 1);

// Protrusion thinner than the chamfer renders
back(210) right(-50) base_insert(inner_diameter = 21.38, inner_height = 2.5, inner_opening_diameter = 22.36, floor_thickness = 0.6);

// Ring too close to the centre for spokes renders circles only
back(210) right(-80) base_insert(inner_diameter = 21.38, inner_height = 2.5, magnet_count = 2, magnet_ring_fraction = 0.4);

// Explicit inner ring caps the count at what fits on it, with a warning
back(210) base_insert(inner_diameter = 59.85, inner_height = 2.8, magnet_count = 13, magnet_ring_radius = 15);

// Smaller magnets
back(70) right(-50) base_insert(inner_diameter = 28, inner_height = 3, magnet_diameter = 5, magnet_height = 1);
