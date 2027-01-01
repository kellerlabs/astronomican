// Astronomican - Hull Insert
//
// Magnet insert for the recessed underside of a vehicle without a base.

include <../lib/hull_insert.scad>

/* [Hull] */
// Hull; lists the hulls measured in data/hulls.json
hull = "Martian hover tank 65x54";  // ["Martian hover tank 65x54"]
// Measured inner length in mm, from the shallow to the deep end; 0 takes the value from data/hulls.json
inner_length = 0;
// Measured inner width in mm; 0 takes the value from data/hulls.json
inner_width = 0;
// Measured depth from the rim to the hull floor at the deep end in mm; 0 takes the value from data/hulls.json
inner_height_deep = 0;
// Measured depth from the rim to the hull floor at the shallow end in mm; 0 takes the value from data/hulls.json
inner_height_shallow = 0;
// Distance from the hull's rim up to the insert in mm, room for mating parts to reach into the hull
recess = 2;  // [0:0.2:5]
// Filament from data/materials.json; the insert grows by its measured shrink. "none" fits this thick block, which shrinks far less than a flat base insert
material = "none";  // ["none", "Bambu TPU for AMS (68D)"]
// Shrink of another filament in percent, measured on a test print; 0 takes the material's value
shrink_percent = 0;  // [0:0.05:3]

/* [Magnets] */
// Magnet diameter in mm
magnet_diameter = 6;
// Magnet height in mm
magnet_height = 2;
// Magnet rectangle as a fraction of the inner length and width; 0 takes the shared default of 2/3, mating parts need the same value
magnet_ring_fraction = 0;  // [0:0.05:1]
// Material between magnet and tray in mm, thicker means weaker pull; 0 takes the hull default from data/hulls.json
floor_thickness = 0;  // [0:0.2:1.2]

/* [Debug Parameters] */
// Color the magnet shafts and grooves
debug_colors = false;  // [false,true]
// Show the BOSL2 anchors
debug_anchors = false;  // [false,true]
// Drop the chamfers for easier measuring
disable_chamfer = false;  // [false,true]

/* [Hidden] */
$fn = 100;
_hull = hull_by_name(hull);

hull_insert(
  inner_length = inner_length > 0 ? inner_length : _hull.inner_length, inner_width = inner_width > 0 ? inner_width : _hull.inner_width,
  inner_height_deep = inner_height_deep > 0 ? inner_height_deep : _hull.inner_height_deep,
  inner_height_shallow = inner_height_shallow > 0 ? inner_height_shallow : _hull.inner_height_shallow,
  recess = recess, magnet_diameter = magnet_diameter, magnet_height = magnet_height,
  magnet_ring_fraction = magnet_ring_fraction > 0 ? magnet_ring_fraction : KL_BASE_INSERT_MAGNET_RING_FRACTION,
  floor_thickness = floor_thickness > 0 ? floor_thickness : _hull.default_floor_thickness,
  material_shrink = shrink_percent > 0 ? shrink_percent / 100 : material_shrink(material),
  debug_colors = debug_colors, disable_chamfer = disable_chamfer
) {
  if (debug_anchors) show_anchors();
}
