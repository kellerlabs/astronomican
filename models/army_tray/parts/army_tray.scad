// Astronomican - Army Tray
//
// Gridfinity tray that carries the models of one unit in a crate, with two end walls that hold a HomeRacker support as the handle.

include <../lib/army_tray.scad>

/* [General] */
// assembly shows everything put together. Switch to print before you export.
part = "assembly";  // [assembly, print, tray, wall, support, lockpins, label]
// Tallest model of the unit in mm, base included
model_height = 50;  // [20:1:250]
// Room between the tallest model and the handle in mm, for fingers and for lifting a model off its magnets
height_clearance = 20;  // [15:1:80]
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

/* [Label] */
// Name of the unit, on a sleeve on top of the handle. Leave it empty for a handle without a label.
label_text = "";
label_font = "Orbitron";  // [Orbitron, Source Code Pro]
// Shrinks to 5 when the text is too long for the handle. Letters that still don't fit are cut off, see the console.
label_text_size = 8;  // [5:0.5:9.5]

/* [Debug Parameters] */
// Color the parts
debug_colors = false;  // [false,true]
// Show the BOSL2 anchors
debug_anchors = false;  // [false,true]
// Drop the chamfers
disable_chamfer = false;  // [false,true]

/* [Hidden] */
$fn = 100;
KL_ARMY_TRAY_PRINT_GAP = 5;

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

label_font_name = label_font == "Orbitron" ? KL_FONT_HEADING : KL_FONT_BODY;

function fit_label(units_y) = army_tray_label_fit(label_text, army_tray_label_units_max(units_y), label_text_size, label_font_name);

label = label_text == "" ? undef : fit_label(units.y);

echo(str("Tray of ", units.x, "x", units.y, " units, ", units_z, " height units with the handle. Needs a HomeRacker support of ", army_tray_support_units(units.y), " units and ", len(army_tray_pin_types(units)), " lock pins. The handle's pins go into hole ", handle_holes[0], " of one wall and ", handle_holes[1], " of the other."));
if (!is_undef(label)) {
  echo(str("Label of ", label.units, " units with text size ", label.size, ". Needs ", len(army_tray_label_pins(label.units)), " headless lock pins."));
  if (label.text != label_text) {
    _depths = [for (depth = [units.y + 1:1:KL_ARMY_TRAY_TABLE_DEPTH_MAX]) if (fit_label(depth).text == label_text) depth];
    echo(str("WARNING: The label's text is too long and got cut off after \"", label.text, "\". ", len(_depths) > 0 ? str("It fits trays from ", _depths[0], " units deep.") : "It fits no tray."));
  }
}

if (part == "label" && is_undef(label)) echo("WARNING: Enter a label_text to get a label.");

if (part == "assembly")
  army_tray_assembly(groups, layout, units_z, model_height, recess_depth, grid_magnets, label, label_font_name, debug_colors, disable_chamfer, anchor = BOTTOM) {
    if (debug_anchors) show_anchors();
  }
if (part == "tray" || part == "print")
  army_tray(groups, layout, recess_depth, grid_magnets, debug_colors, disable_chamfer, anchor = BOTTOM) {
    if (debug_anchors) show_anchors();
  }
if (part == "wall" || part == "print")
  for (side = part == "print" ? [-1, 1] : [0]) translate(side == 0 ? [0, 0, 0] : [army_tray_size(units).x + KL_ARMY_TRAY_PRINT_GAP, side * (wall_length + KL_ARMY_TRAY_PRINT_GAP) / 2, 0])
    army_tray_wall(units.x, units_z, model_height, debug_colors, disable_chamfer, anchor = FRONT, orient = FRONT) {
      if (debug_anchors) show_anchors();
    }

// left of the tray: support, label, lock pins
print_support_x = -(army_tray_size(units).x + BASE_UNIT) / 2 - KL_ARMY_TRAY_PRINT_GAP;
print_label_x = print_support_x - (BASE_UNIT + HR_SLEEVE_WIDTH) / 2 - KL_ARMY_TRAY_PRINT_GAP;
print_pins_x = (is_undef(label) ? print_support_x - BASE_UNIT / 2 : print_label_x - HR_SLEEVE_WIDTH / 2) - KL_ARMY_TRAY_PRINT_PIN_SPACING.x - KL_ARMY_TRAY_PRINT_GAP;
if (part == "support" || part == "print")
  right(part == "print" ? print_support_x : 0) army_tray_support(units.y, debug_colors, disable_chamfer, anchor = BOTTOM) {
    if (debug_anchors) show_anchors();
  }
if (part == "lockpins" || part == "print")
  right(part == "print" ? print_pins_x : 0) army_tray_print_pins(units, label, debug_colors, anchor = BOTTOM) {
    if (debug_anchors) show_anchors();
  }
if (!is_undef(label) && (part == "label" || part == "print"))
  right(part == "print" ? print_label_x : 0)
    army_tray_label(label, label_font_name, debug_colors, disable_chamfer, anchor = TOP, orient = DOWN) {
      if (debug_anchors) show_anchors();
    }
