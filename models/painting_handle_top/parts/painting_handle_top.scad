// Astronomican - Painting Handle Top
//
// Magnetic handle top for painting a model on its base insert, on a HomeRacker support as handle.

include <../lib/painting_handle_top.scad>

/* [Base] */
// Base: diameter for round bases, length x width for ovals, all in mm; lists the fully measured bases
base = "25";  // ["25", "32", "40", "50", "60", "80", "60x35.5", "105x70"]
// Round bases only: measured inner diameter at the deep end in mm; 0 takes the value from data/bases.json
inner_diameter = 0;
// Round bases only: measured inner diameter at the open rim in mm; 0 takes the value from data/bases.json, inner_diameter if unmeasured
inner_opening_diameter = 0;

/* [Magnets] */
// Every magnet setting must match the insert, or the magnets miss each other
// Number of magnets, same as the insert; ovals take 2 or 4, other counts fall back with a warning; 0 takes the base default from data/bases.json
magnet_count = 0;  // [0:1:8]
// Magnet diameter in mm
magnet_diameter = 6;
// Magnet height in mm
magnet_height = 2;
// Ring radius as a fraction of the inner radius, same as the insert; 0 takes the shared default of 2/3
magnet_ring_fraction = 0;  // [0:0.05:1]

/* [Debug Parameters] */
// Color the disc green, the transition blue, and pockets, socket and lockpin holes red
debug_colors = false;  // [false,true]
// Show the BOSL2 anchors
debug_anchors = false;  // [false,true]
// Drop the chamfers
disable_chamfer = false;  // [false,true]

/* [Hidden] */
$fn = 100;
_base = base_by_name(base);
_magnet_count = magnet_count > 0 ? magnet_count : _base.default_magnet_count;
_magnet_ring_fraction = magnet_ring_fraction > 0 ? magnet_ring_fraction : KL_BASE_INSERT_MAGNET_RING_FRACTION;

if (_base.shape == "oval")
  oval_painting_handle_top(
    inner_length = _base.inner_length, inner_width = _base.inner_width,
    inner_opening_length = _base.inner_opening_length, inner_opening_width = _base.inner_opening_width,
    shape_exponent = is_undef(_base.inner_shape_exponent) ? KL_BASE_INSERT_OVAL_SHAPE_EXPONENT : _base.inner_shape_exponent,
    magnet_count = _magnet_count, magnet_diameter = magnet_diameter, magnet_height = magnet_height, magnet_ring_fraction = _magnet_ring_fraction,
    magnet_positions = _base.magnet_positions, inner_nub_diameter = _base.inner_nub_diameter, debug_colors = debug_colors, disable_chamfer = disable_chamfer
  ) {
    if (debug_anchors) show_anchors();
  }
else
  painting_handle_top(
    inner_diameter = inner_diameter > 0 ? inner_diameter : _base.inner_diameter,
    inner_opening_diameter = inner_opening_diameter > 0 ? inner_opening_diameter : _base.inner_opening_diameter,
    magnet_count = _magnet_count, magnet_diameter = magnet_diameter, magnet_height = magnet_height, magnet_ring_fraction = _magnet_ring_fraction,
    inner_nub_diameter = _base.inner_nub_diameter, debug_colors = debug_colors, disable_chamfer = disable_chamfer
  ) {
    if (debug_anchors) show_anchors();
  }
