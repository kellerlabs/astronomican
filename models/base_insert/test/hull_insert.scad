// Astronomican - Hull Insert Test
//
// Test file for the hull insert, its magnet layout and the hull lookup.

include <../lib/hull_insert.scad>

$fn = 32;

// Lookup returns the measured hull
_hull = hull_by_name("Martian hover tank 65x54.2");
assert([_hull.inner_length, _hull.inner_width, _hull.inner_height_deep, _hull.inner_height_shallow] == [65, 54.2, 11.6, 9.6]);

// Magnets sit at 2/3 of the inner size, capped by the wall (5.25mm edge margin) and widened off each other (8.5mm pocket spacing)
assert(approx(hull_magnet_positions(65, 54.2)[0], [65 / 3, 54.2 / 3]));
assert(approx(hull_magnet_positions(65, 54.2)[2], -[65 / 3, 54.2 / 3]));
assert(approx(hull_magnet_positions(65, 54.2, ring_fraction = 1)[0], [32.4 - 5.25, 27 - 5.25]));
assert(approx(hull_magnet_positions(65, 54.2, ring_fraction = 0.05)[0], [4.25, 4.25]));
assert(approx(hull_magnet_positions(19.3, 19.3)[0], [4.3, 4.3]));

module martian_hover_tank_insert(recess = KL_HULL_INSERT_RECESS, magnet_ring_fraction = KL_BASE_INSERT_MAGNET_RING_FRACTION, floor_thickness = 0.6, material_shrink = 0, disable_chamfer = false)
  hull_insert(_hull.inner_length, _hull.inner_width, _hull.inner_height_deep, _hull.inner_height_shallow, recess = recess,
    magnet_ring_fraction = magnet_ring_fraction, floor_thickness = floor_thickness, material_shrink = material_shrink, disable_chamfer = disable_chamfer) children();

// The bounding box is the hull less the 0.2mm clearance, the deep end less the recess
martian_hover_tank_insert() assert(approx([$parent_size.x, $parent_size.y], [64.8, 54]) && approx($parent_size.z, 9.6 - 0.1 / 32.5));

// 1% shrink, without chamfers
right(90) martian_hover_tank_insert(material_shrink = 0.01, disable_chamfer = true) assert(approx($parent_size.x, 64.8 / 0.99));

// Flush with the rim, magnets at the walls and next to each other
back(80) martian_hover_tank_insert(recess = 0, magnet_ring_fraction = 1);
back(80) right(90) martian_hover_tank_insert(magnet_ring_fraction = 0.05);

// A recess too deep for floor and magnet shrinks until the shallowest shaft edge holds both
back(160) martian_hover_tank_insert(recess = 20) assert(approx($parent_size.z, 2.6 + 2 / 65 * (65 / 3 + 3.25 + 32.4)));

// A level hull floor, the smallest hull and one shallower than floor and magnet
back(160) right(90) hull_insert(40, 30, 6, 6);
back(240) hull_insert(19.3, 19.3, 6, 5);
back(240) right(90) hull_insert(40, 30, 2, 1.5);
