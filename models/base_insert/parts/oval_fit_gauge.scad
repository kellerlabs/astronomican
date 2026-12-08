// Astronomican - Oval Fit Gauge
//
// Developer tool for measuring a new oval base: inserts at several outline exponents, each labelled on the tray side.
// The one that sits without rotating sets inner_shape_exponent in data/bases.json.

include <../lib/base_insert.scad>

/* [Base] */
// Oval base, length x width in mm
base = "60x35.5";  // ["60x35.5", "75x42", "90x52.5", "105x70", "120x92", "150x95", "170x109"]
// Outline exponents to print; 2 is a true ellipse, higher values fill the shoulders
shape_exponents = [2, 2.1, 2.2, 2.3, 2.4];
// Added to length and width against filament shrink in mm; 0.25 fits Bambu TPU for AMS (68D)
shrink_compensation = 0.25;  // [-0.3:0.05:0.3]

/* [Debug Parameters] */
// Color pockets, recess, grooves and labels
debug_colors = false;  // [false,true]
// Drop the chamfers
disable_chamfer = false;  // [false,true]

/* [Hidden] */
$fn = 100;
_base = base_by_name(base);
assert(_base.shape == "oval", "The fit gauge takes oval bases");

ycopies(spacing = _base.inner_opening_width + 5, n = len(shape_exponents))
  let(exponent = shape_exponents[$idx])
    oval_base_insert(
      inner_length = _base.inner_length, inner_width = _base.inner_width, inner_height = _base.inner_height,
      inner_opening_length = _base.inner_opening_length, inner_opening_width = _base.inner_opening_width, shape_exponent = exponent,
      magnet_count = _base.default_magnet_count, floor_thickness = _base.default_floor_thickness,
      inner_nub_diameter = _base.inner_nub_diameter, inner_nub_height = _base.inner_nub_height,
      shrink_compensation = shrink_compensation, label = str(exponent), debug_colors = debug_colors, disable_chamfer = disable_chamfer
    );
