// Astronomican - Oval Fit Gauge
//
// Developer tool for measuring a new oval base: inserts at several outline exponents, each labelled on the tray side.
// The one that sits without rotating sets inner_shape_exponent in data/bases.json.

include <../lib/base_insert.scad>

/* [Base] */
// Oval base with measured inner sizes, length x width in mm
base = "60x35.5";  // ["60x35.5", "105x70"]
// Lowest outline exponent to print; 2 is a true ellipse, higher values fill the shoulders
exponent_start = 2;  // [2:0.05:4]
// Highest outline exponent to print; below the lowest, the two swap with a warning
exponent_end = 2.4;  // [2:0.05:4]
// Step between printed exponents
exponent_step = 0.1;  // [0.05:0.05:0.5]
// Filament from data/materials.json; the insert grows by its measured shrink, "none" prints at size
material = "Bambu TPU for AMS (68D)";  // ["none", "Bambu TPU for AMS (68D)"]
// Shrink of another filament in percent, measured on a test print; 0 takes the material's value
shrink_percent = 0;  // [0:0.05:3]

/* [Debug Parameters] */
// Color pockets, recess, grooves and labels
debug_colors = false;  // [false,true]
// Drop the chamfers
disable_chamfer = false;  // [false,true]

/* [Hidden] */
$fn = 100;
_base = base_by_name(base);
_material_shrink = shrink_percent > 0 ? shrink_percent / 100 : material_shrink(material);
_exponent_range = [min(exponent_start, exponent_end), max(exponent_start, exponent_end)];
_shape_exponents = [for (exponent = [_exponent_range[0]:exponent_step:_exponent_range[1] + KL_EPSILON]) exponent];
if (exponent_end < exponent_start)
  echo(str("WARNING: exponent_end ", exponent_end, " is below exponent_start ", exponent_start, ", printing ", _exponent_range[0], " to ", _exponent_range[1]));
assert(_base.shape == "oval", "The fit gauge takes oval bases");

ycopies(spacing = _base.inner_opening_width + 5, n = len(_shape_exponents))
  let(exponent = _shape_exponents[$idx])
    oval_base_insert(
      inner_length = _base.inner_length, inner_width = _base.inner_width, inner_height = _base.inner_height,
      inner_opening_length = _base.inner_opening_length, inner_opening_width = _base.inner_opening_width, shape_exponent = exponent,
      magnet_count = _base.default_magnet_count, floor_thickness = _base.default_floor_thickness,
      inner_nub_diameter = _base.inner_nub_diameter, inner_nub_height = _base.inner_nub_height,
      magnet_positions = _base.magnet_positions, inner_grid = _base.inner_grid, inner_marks = _base.inner_marks,
      material_shrink = _material_shrink, label = str(exponent), debug_colors = debug_colors, disable_chamfer = disable_chamfer
    );
