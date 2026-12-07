// Astronomican - Base Insert Test
//
// Test file for base_insert module and round_base lookup.

include <../lib/base_insert.scad>

$fn = 32;

// Lookup returns measured and unmeasured values
assert(round_base(25).inner_diameter == 21.26);
assert(is_undef(round_base(40).inner_height));

// Base defaults: one magnet on a thin floor for small bases, three on a thicker floor above
assert(round_base(32).default_magnet_count == 1 && round_base(32).default_floor_thickness == 0.4);
assert(round_base(60).default_magnet_count == 3 && round_base(60).default_floor_thickness == 0.6);
assert(len([for (base = KL_BASES.bases) if (base.shape == "oval" && base.default_magnet_count != 2) base]) == 0);

// Magnet limits: none, centred only, ring
assert(max_magnets_on_ring(-1, 8.5) == 0);
assert(max_magnets_on_ring(3, 8.5) == 1);
assert(max_magnets_on_ring(5.28, 8.5) == 3);     // 25mm base
assert(max_magnets_on_ring(8.3, 8.5) == 5);      // 32mm base
assert(max_magnets_on_ring(24.575, 8.5) == 18);  // 60mm base

// Every measured base renders with its default magnet
for (i = [0:2]) let(_base = round_base([25, 32, 60][i]))
  right([0, 30, 80][i]) base_insert(inner_diameter = _base.inner_diameter, inner_height = _base.inner_height);

// Three magnets on the auto ring of a 60mm base, debug colors
back(70) base_insert(inner_diameter = 59.85, inner_height = 2.8, magnet_count = 3, debug_colors = true);

// Explicit ring, thicker floor, no chamfers
back(70) right(70) base_insert(inner_diameter = 60, inner_height = 4, magnet_count = 4, magnet_ring_radius = 15, floor_thickness = 1, disable_chamfer = true);

// Too many magnets render the maximum of 3, with a warning
back(140) base_insert(inner_diameter = 21.26, inner_height = 2.5, magnet_count = 7);

// Thick floor sticks out below the rim, with a warning
back(140) right(30) base_insert(inner_diameter = 21.26, inner_height = 2.5, floor_thickness = 1);

// Explicit inner ring caps the count at what fits on it, with a warning
back(210) base_insert(inner_diameter = 59.85, inner_height = 2.8, magnet_count = 13, magnet_ring_radius = 15);

// Smaller magnets
back(70) right(-50) base_insert(inner_diameter = 28, inner_height = 3, magnet_diameter = 5, magnet_height = 1);
