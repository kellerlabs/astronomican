// Astronomican - Army Tray
//
// Gridfinity tray that carries the models of one unit in a crate, with two end walls that hold a HomeRacker support as the handle.

include <../lib/army_tray.scad>

/* [General] */
// assembly shows everything put together. Switch to print before you export.
part = "assembly";  // [assembly, print, tray, wall]
// Tallest model of the unit in mm, base included
model_height = 50;  // [20:1:250]
// Room between the tallest model and the handle in mm, for fingers and for lifting a model off its magnets
height_clearance = 30;  // [15:1:80]
// Largest depth in 42mm units, crates end at 7. The tray gets wider when the models need more.
units_y_max = 5;  // [2:1:9]

/* [Round bases, 25 mm] */
// Number of models
count_25 = 0;  // [0:1:40]
// Space around each base in mm, 0 puts them base to base. Raise it when weapons or arms need more room than turning the models gives.
clearance_25 = 1;  // [0:0.5:60]

/* [Round bases, 32 mm] */
// Number of models
count_32 = 0;  // [0:1:40]
// Space around each base in mm
clearance_32 = 1;  // [0:0.5:60]

/* [Round bases, 60 mm] */
// Number of models
count_60 = 0;  // [0:1:20]
// Space around each base in mm
clearance_60 = 1;  // [0:0.5:60]

/* [Oval bases, 60x35.5 mm] */
// Number of models
count_60x35 = 0;  // [0:1:20]
// Space around each base in mm
clearance_60x35 = 1;  // [0:0.5:60]

/* [Tray] */
// How deep a base sinks into the tray in mm
recess_depth = 1.6;  // [0.4:0.2:2.4]
// Pockets for 6x2mm magnets in the feet. Four in the corners let go easily when you lift the tray.
grid_magnets = "corners";  // [corners, all, none]

/* [Debug Parameters] */
// Color tray, walls and pins
debug_colors = false;  // [false,true]
// Show the BOSL2 anchors
debug_anchors = false;  // [false,true]
// Drop the chamfers
disable_chamfer = false;  // [false,true]

/* [Hidden] */
$fn = 100;
PRINT_GAP = 5;

groups = [
  army_tray_group(round_base(25), count_25, clearance_25),
  army_tray_group(round_base(32), count_32, clearance_32),
  army_tray_group(round_base(60), count_60, clearance_60),
  army_tray_group(oval_base(60, 35.5), count_60x35, clearance_60x35)
];
layout = army_tray_layout(groups, units_y_max);
units = layout.units;
units_z = army_tray_height(model_height, height_clearance);
handle_holes = [for (hole = army_tray_handle_holes(units.y)) KL_ARMY_TRAY_HANDLE_HOLES[hole]];
wall_length = army_tray_wall_height(units_z);

echo(str("Tray of ", units.x, "x", units.y, " units, ", units_z, " height units with the handle. Needs a HomeRacker support of ", army_tray_support_units(units.y), " units and ", 2 * len(army_tray_wall_pins(units.x)) + 2, " lock pins. The handle's pins go into hole ", handle_holes[0], " of one wall and ", handle_holes[1], " of the other."));

if (part == "assembly")
  army_tray_assembly(groups, layout, units_z, model_height, recess_depth, grid_magnets, debug_colors, disable_chamfer, anchor = BOTTOM) {
    if (debug_anchors) show_anchors();
  }
if (part == "tray" || part == "print")
  army_tray(groups, layout, recess_depth, grid_magnets, debug_colors, disable_chamfer, anchor = BOTTOM) {
    if (debug_anchors) show_anchors();
  }
if (part == "wall" || part == "print")
  for (side = part == "print" ? [-1, 1] : [0]) translate(side == 0 ? [0, 0, 0] : [army_tray_size(units).x + PRINT_GAP, side * (wall_length + PRINT_GAP) / 2, 0])
    army_tray_wall(units.x, units_z, model_height, debug_colors, disable_chamfer, anchor = FRONT, orient = FRONT) {
      if (debug_anchors) show_anchors();
    }
