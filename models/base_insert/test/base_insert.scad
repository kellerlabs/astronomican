// Astronomican - Base Insert Test
//
// Test file for the round and oval inserts, their magnet layouts and the base lookups.

include <../lib/base_insert.scad>

$fn = 32;

// Lookup returns measured and unmeasured values
assert(round_base(25).inner_diameter == 21.38);
assert(round_base(60).inner_opening_diameter == 61.53);
assert(is_undef(round_base(28.5).inner_height));
assert(is_undef(round_base(28.5).inner_opening_diameter));

// Base defaults: one magnet on a thin floor up to 32mm, then a thicker floor with one, two and three magnets
assert(round_base(32).default_magnet_count == 1 && round_base(32).default_floor_thickness == 0.4);
assert(round_base(40).default_magnet_count == 1 && round_base(40).default_floor_thickness == 0.6);
assert(round_base(50).default_magnet_count == 2 && round_base(50).default_floor_thickness == 0.6);
assert(round_base(60).default_magnet_count == 3 && round_base(60).default_floor_thickness == 0.6);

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
// A nub moves one magnet onto a ring of two and widens a ring on it to nub radius + clearance + pocket radius
assert(approx(magnet_layout(74.1, 1, inner_nub_diameter = 6), [2, 24.7]));
assert(approx(magnet_layout(74.1, 3, inner_nub_diameter = 6, ring_fraction = 0.05), [3, 3 + 0.2 + 3.25]));
assert(approx(magnet_layout(74.1, 3, magnet_ring_radius = 4, inner_nub_diameter = 6), [3, 6.45]));
assert(approx(magnet_layout(74.1, 3, inner_nub_diameter = 6), magnet_layout(74.1, 3)));

// Oval lookups and Customizer names
assert(oval_base(60, 35.5).inner_nub_height == 0.82);
assert(round_base(80).inner_nub_diameter == 6 && round_base(80).inner_nub_height == 0.75);
assert(material_shrink("none") == 0 && material_shrink("Bambu TPU for AMS (68D)") == 0.01);
assert(oval_base(60, 35.5).inner_shape_exponent == 2.2 && oval_base(90, 52.5).inner_shape_exponent == 2.2);
assert(base_name(round_base(28.5)) == "28.5" && base_name(oval_base(60, 35.5)) == "60x35.5");
assert(base_by_name("60x35.5").shape == "oval" && base_by_name("32").diameter == 32);
assert(len([for (base = KL_BASES.bases) if (base.shape == "oval" && base.default_magnet_count != (base.length >= 90 ? 4 : 2)) base]) == 0);

// Oval layout: ellipse at 2/3 of the inner size, the short axis capped by the wall
assert(approx(oval_magnet_layout(54.62, 30.16, 2), [2, [54.62 / 3, 9.73]]));
assert(approx(oval_magnet_layout(54.62, 30.16, 4), [4, [54.62 / 3, 9.73]]));
assert(approx(magnet_positions(2, [18, 9]), [[18, 0], [-18, 0]]));
assert(approx(magnet_positions(4, [18, 9]), [[18, 0], [0, 9], [-18, 0], [0, -9]]));
assert(approx(magnet_positions(3, 6), [[6, 0], [-3, 6 * sin(120)], [-3, -6 * sin(120)]]));
assert(magnet_positions(1, 0) == [[0, 0]]);

// Listed positions override the oval layout; every listed set matches its base's default count
assert(approx(oval_base_magnet_positions(54.62, 30.16, 2), [[54.62 / 3, 0], [-54.62 / 3, 0]]));
assert(oval_base_magnet_positions(99.61, 64.74, 2, listed_positions = [[20, 5], [-20, -5]]) == [[20, 5], [-20, -5]]);
// Counts other than 2 or 4, and listed positions with another count, fall back with a warning
assert(oval_magnet_layout(54.62, 30.16, 0)[0] == 2);
assert(oval_magnet_layout(54.62, 30.16, 3)[0] == 2);
assert(oval_magnet_layout(54.62, 30.16, 8)[0] == 4);
assert(oval_magnet_layout(54.62, 19.1, 4)[0] == 2);
assert(oval_magnet_layout(54.62, 19.3, 4)[0] == 4);
// A ring fraction too small widens the ellipse until magnets clear each other (8.5mm pocket spacing) and a nub (5.44 / 2 + 0.2 + 6.5 / 2)
assert(approx(oval_magnet_layout(54.62, 30.16, 2, ring_fraction = 0.05), [2, [4.25, 4.25]]));
assert(approx(oval_magnet_layout(54.62, 30.16, 4, ring_fraction = 0.05, inner_nub_diameter = 5.44), [4, [6.17, 6.17]]));
assert(approx(oval_magnet_layout(54.62, 30.16, 4, ring_fraction = 0.3, inner_nub_diameter = 5.44), [4, [54.62 * 0.15, 6.17]]));
assert(approx(oval_magnet_layout(54.62, 30.16, 2, inner_nub_diameter = 5.44), oval_magnet_layout(54.62, 30.16, 2)));
// A 4-cross also widens until neighbours clear each other, the long axis first
assert(approx(oval_magnet_layout(54.62, 30.16, 4, ring_fraction = 0.05), [4, [8.5 / sqrt(2), 8.5 / sqrt(2)]]));
assert(approx(oval_magnet_layout(54.62, 30.16, 4, magnet_diameter = 8, ring_fraction = 0.05, inner_nub_diameter = 5.44), [4, [10.5 / sqrt(2), 10.5 / sqrt(2)]]));
assert(approx(oval_magnet_layout(54.62, 30.16, 4, ring_fraction = 0.25), [4, [54.62 / 8, sqrt(8.5 ^ 2 - (54.62 / 8) ^ 2)]]));
assert(approx(oval_magnet_layout(54.62, 19.3, 4, ring_fraction = 0.05), [4, [sqrt(8.5 ^ 2 - 4.3 ^ 2), 4.3]]));
// The 4-cross needs its width magnets clear of the nub, with the 5.25mm edge margin: from a 23.04mm wide hollow
assert(oval_magnet_layout(54.62, 23.14, 4, inner_nub_diameter = 5.44)[0] == 4);
assert(oval_magnet_layout(54.62, 22.94, 4, inner_nub_diameter = 5.44)[0] == 2);
assert(len(oval_base_magnet_positions(99.61, 64.74, 8, listed_positions = [[20, 5], [-20, -5]])) == 2);
assert(len([for (base = KL_BASES.bases) if (base.shape == "oval" && !is_undef(base.magnet_positions) && len(base.magnet_positions) != base.default_magnet_count) base]) == 0);
assert(oval_base(105, 70).magnet_positions[0] == [28.9, 14.7] && oval_base(105, 70).inner_grid.rib_width == 1.3);

// Superellipse: exponent 2 is the ellipse, every point lies on the curve, higher exponents fill the shoulders
assert(max([for (point = superellipse([20, 10], 2, $fn = 32)) abs(pow(point.x / 20, 2) + pow(point.y / 10, 2) - 1)]) < 1e-9);
assert(max([for (point = superellipse([20, 10], 2.5, $fn = 32)) abs(pow(abs(point.x / 20), 2.5) + pow(abs(point.y / 10), 2.5) - 1)]) < 1e-9);
assert(norm(superellipse([20, 10], 3, $fn = 8)[1]) > norm(superellipse([20, 10], 2, $fn = 8)[1]));

// Superellipse radius: semi-axes on the axes, the circle everywhere for equal axes
assert(approx(superellipse_radius([20, 10], 2.2, 0), 20) && approx(superellipse_radius([20, 10], 2.2, 90), 10));
assert(approx(superellipse_radius([7, 7], 2, 33), 7));
assert(superellipse_radius([20, 10], 3, 45) > superellipse_radius([20, 10], 2, 45));

// Every measured base renders tapered with its default magnets, floor and nub recess
for (i = [0:5]) let(_base = round_base([25, 32, 40, 50, 60, 80][i]))
  right([0, 30, 65, 110, 170, 250][i])
    base_insert(
      inner_diameter = _base.inner_diameter, inner_height = _base.inner_height, inner_opening_diameter = _base.inner_opening_diameter,
      magnet_count = _base.default_magnet_count, floor_thickness = _base.default_floor_thickness,
      inner_nub_diameter = _base.inner_nub_diameter, inner_nub_height = _base.inner_nub_height
    );

// Unmeasured opening gives a cylinder; debug colors, no chamfers, no shrink
back(70) base_insert(inner_diameter = 59.85, inner_height = 2.8, magnet_count = 4, debug_colors = true, disable_chamfer = true, material_shrink = 0);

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

// Oval: 60x35.5 tapered with its nub recess, 4 magnets in a cross, a protruding floor, straight walls without chamfers
let(_oval = oval_base(60, 35.5)) {
  back(280) oval_base_insert(
    inner_length = _oval.inner_length, inner_width = _oval.inner_width, inner_height = _oval.inner_height,
    inner_opening_length = _oval.inner_opening_length, inner_opening_width = _oval.inner_opening_width,
    floor_thickness = _oval.default_floor_thickness, inner_nub_diameter = _oval.inner_nub_diameter, inner_nub_height = _oval.inner_nub_height, debug_colors = true
  );
  back(280) right(70) oval_base_insert(inner_length = _oval.inner_length, inner_width = _oval.inner_width, inner_height = _oval.inner_height, magnet_count = 4);
  back(330) oval_base_insert(inner_length = _oval.inner_length, inner_width = _oval.inner_width, inner_height = _oval.inner_height, floor_thickness = 1.2);
  // A ring fraction too small widens the cross off the nub, with a warning
  back(330) right(140) oval_base_insert(inner_length = _oval.inner_length, inner_width = _oval.inner_width, inner_height = _oval.inner_height, magnet_count = 4, magnet_ring_fraction = 0.05,
    inner_nub_diameter = _oval.inner_nub_diameter, inner_nub_height = _oval.inner_nub_height);
  back(330) right(70) oval_base_insert(inner_length = _oval.inner_length, inner_width = _oval.inner_width, inner_height = _oval.inner_height, disable_chamfer = true, material_shrink = 0);
}

// A nub recess in a round insert, its magnets on a ring around it
back(70) right(80) base_insert(inner_diameter = 27.26, inner_height = 2.8, inner_opening_diameter = 28.88, magnet_count = 3, inner_nub_diameter = 4, inner_nub_height = 0.6);
// A single magnet moves off the nub onto a ring of two, a ring on the nub widens to clear it, both with warnings
back(500) base_insert(inner_diameter = 74.1, inner_height = 2.75, inner_opening_diameter = 76, magnet_count = 1, inner_nub_diameter = 6, inner_nub_height = 0.75);
// 1 % shrink grows round and oval outlines
back(600) base_insert(inner_diameter = 74.1, inner_height = 2.75, inner_opening_diameter = 76, magnet_count = 3, inner_nub_diameter = 6, inner_nub_height = 0.75, material_shrink = 0.01);
back(600) right(90) let(_oval = oval_base(105, 70)) oval_base_insert(inner_length = _oval.inner_length, inner_width = _oval.inner_width, inner_height = _oval.inner_height,
  inner_opening_length = _oval.inner_opening_length, inner_opening_width = _oval.inner_opening_width, shape_exponent = _oval.inner_shape_exponent,
  magnet_count = _oval.default_magnet_count, magnet_positions = _oval.magnet_positions, inner_grid = _oval.inner_grid, inner_marks = _oval.inner_marks, material_shrink = 0.01);
back(500) right(90) base_insert(inner_diameter = 74.1, inner_height = 2.75, inner_opening_diameter = 76, magnet_count = 3, magnet_ring_fraction = 0.05, inner_nub_diameter = 6, inner_nub_height = 0.75);

// 105x70: grid grooves, mark recesses and magnets on its listed marks; every oval with a grid or marks renders with them; 4mm magnets leave the 6mm marks recessed
for (i = [0:2]) let(_oval = oval_base(105, 70))
  back(450) right(i * 110) oval_base_insert(
    inner_length = _oval.inner_length, inner_width = _oval.inner_width, inner_height = _oval.inner_height,
    inner_opening_length = _oval.inner_opening_length, inner_opening_width = _oval.inner_opening_width, shape_exponent = _oval.inner_shape_exponent,
    magnet_count = _oval.default_magnet_count, floor_thickness = _oval.default_floor_thickness,
    inner_nub_diameter = _oval.inner_nub_diameter, inner_nub_height = _oval.inner_nub_height,
    magnet_positions = _oval.magnet_positions, inner_grid = _oval.inner_grid, inner_marks = _oval.inner_marks,
    magnet_diameter = i == 2 ? 4 : KL_BASE_INSERT_MAGNET_DIAMETER, debug_colors = i == 0, disable_chamfer = i == 1
  );

// Fuller oval outline with a tray-side label
back(380) oval_base_insert(inner_length = 54.62, inner_width = 30.16, inner_height = 2.83, shape_exponent = 2.5, label = "2.5");
