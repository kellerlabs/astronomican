// Astronomican - Base Insert
//
// Magnet insert for the hollow underside of a round or oval base.

include <../lib/base_insert.scad>

/* [Base] */
// Base: diameter for round bases, length x width for ovals, all in mm; lists the fully measured bases
base = "25";  // ["25", "32", "40", "50", "60", "80", "60x35.5", "105x70"]
// Round bases only: measured inner diameter at the deep end in mm; 0 takes the value from data/bases.json
inner_diameter = 0;
// Round bases only: measured inner diameter at the open rim in mm; 0 takes the value from data/bases.json, a cylinder if unmeasured
inner_opening_diameter = 0;
// Measured inner height in mm; 0 takes the value from data/bases.json
inner_height = 0;
// Filament from data/materials.json; the insert grows by its measured shrink, "none" prints at size
material = "Bambu TPU for AMS (68D)";  // ["none", "Bambu TPU for AMS (68D)"]
// Shrink of another filament in percent, measured on a test print; 0 takes the material's value
shrink_percent = 0;  // [0:0.05:3]

/* [Magnets] */
// Every magnet setting must match the handle top, or the magnets miss each other
// Number of magnets; ovals take 2 or 4, other counts fall back with a warning; 0 takes the base default from data/bases.json
magnet_count = 0;  // [0:1:8]
// Magnet diameter in mm
magnet_diameter = 6;
// Magnet height in mm
magnet_height = 2;
// Ring radius as a fraction of the inner radius; 0 takes the shared default of 2/3, mating parts need the same value
magnet_ring_fraction = 0;  // [0:0.05:1]
// Material between magnet and tray in mm, thicker means weaker pull; 0 takes the base default from data/bases.json
floor_thickness = 0;  // [0:0.2:1.2]

/* [Debug Parameters] */
// Color the magnet pockets
debug_colors = false;  // [false,true]
// Show the BOSL2 anchors
debug_anchors = false;  // [false,true]
// Drop the chamfers for easier measuring
disable_chamfer = false;  // [false,true]

/* [Hidden] */
$fn = 100;
_base = base_by_name(base);
_material_shrink = shrink_percent > 0 ? shrink_percent / 100 : material_shrink(material);
_magnet_count = magnet_count > 0 ? magnet_count : _base.default_magnet_count;
_magnet_ring_fraction = magnet_ring_fraction > 0 ? magnet_ring_fraction : KL_BASE_INSERT_MAGNET_RING_FRACTION;
_floor_thickness = floor_thickness > 0 ? floor_thickness : _base.default_floor_thickness;
_inner_height = inner_height > 0 ? inner_height : _base.inner_height;

if (_base.shape == "oval")
  oval_base_insert(
    inner_length = _base.inner_length, inner_width = _base.inner_width, inner_height = _inner_height,
    inner_opening_length = _base.inner_opening_length, inner_opening_width = _base.inner_opening_width,
    shape_exponent = is_undef(_base.inner_shape_exponent) ? KL_BASE_INSERT_OVAL_SHAPE_EXPONENT : _base.inner_shape_exponent,
    magnet_count = _magnet_count, magnet_diameter = magnet_diameter, magnet_height = magnet_height, magnet_ring_fraction = _magnet_ring_fraction,
    floor_thickness = _floor_thickness, inner_nub_diameter = _base.inner_nub_diameter, inner_nub_height = _base.inner_nub_height,
    magnet_positions = _base.magnet_positions, inner_grid = _base.inner_grid, inner_marks = _base.inner_marks,
    material_shrink = _material_shrink, debug_colors = debug_colors, disable_chamfer = disable_chamfer
  ) {
    if (debug_anchors) show_anchors();
  }
else
  base_insert(
    inner_diameter = inner_diameter > 0 ? inner_diameter : _base.inner_diameter, inner_height = _inner_height,
    inner_opening_diameter = inner_opening_diameter > 0 ? inner_opening_diameter : _base.inner_opening_diameter,
    magnet_count = _magnet_count, magnet_diameter = magnet_diameter, magnet_height = magnet_height, magnet_ring_fraction = _magnet_ring_fraction,
    floor_thickness = _floor_thickness, inner_nub_diameter = _base.inner_nub_diameter, inner_nub_height = _base.inner_nub_height,
    material_shrink = _material_shrink, debug_colors = debug_colors, disable_chamfer = disable_chamfer
  ) {
    if (debug_anchors) show_anchors();
  }
