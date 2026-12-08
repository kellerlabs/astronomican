// Astronomican - Base Insert
//
// Magnet insert for the hollow underside of a round base.

include <../lib/base_insert.scad>

/* [Base] */
// Nominal base diameter in mm
base_diameter = 25;  // [25, 28.5, 32, 40, 50, 60, 80, 90, 100, 120, 130, 160]
// Measured inner diameter at the deep end in mm; 0 takes the value from data/bases.json
inner_diameter = 0;
// Measured inner diameter at the open rim in mm; 0 takes the value from data/bases.json, a cylinder if unmeasured
inner_opening_diameter = 0;
// Measured inner height in mm; 0 takes the value from data/bases.json
inner_height = 0;
// Added to the diameter against filament shrink in mm; 0.25 fits Bambu TPU for AMS (68D), print a test piece for other filaments
shrink_compensation = 0.25;  // [-0.3:0.05:0.3]

/* [Magnets] */
// Every magnet setting must match the handle top, or the magnets miss each other
// Number of magnets; 0 takes the base default from data/bases.json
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
_base = round_base(base_diameter);

base_insert(
  inner_diameter = inner_diameter > 0 ? inner_diameter : _base.inner_diameter,
  inner_height = inner_height > 0 ? inner_height : _base.inner_height,
  inner_opening_diameter = inner_opening_diameter > 0 ? inner_opening_diameter : _base.inner_opening_diameter,
  magnet_count = magnet_count > 0 ? magnet_count : _base.default_magnet_count, magnet_diameter = magnet_diameter, magnet_height = magnet_height,
  magnet_ring_fraction = magnet_ring_fraction > 0 ? magnet_ring_fraction : KL_BASE_INSERT_MAGNET_RING_FRACTION, shrink_compensation = shrink_compensation,
  floor_thickness = floor_thickness > 0 ? floor_thickness : _base.default_floor_thickness, debug_colors = debug_colors, disable_chamfer = disable_chamfer
) {
  if (debug_anchors) show_anchors();
}
