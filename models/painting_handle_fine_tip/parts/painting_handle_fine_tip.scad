// Astronomican - Painting Handle Fine Tip
//
// Magnetic fine tip that holds a magnetized part while priming, on a HomeRacker support as handle.

include <../lib/painting_handle_fine_tip.scad>

/* [Magnet] */
// Magnet size as diameter x height in mm
magnet = "3x2";  // ["2x1", "3x1", "3x2"]
// Straight neck between cone and tip in mm, so the tip reaches past parts around a magnet; 0 for none
neck_length = 8;  // [0:1:20]

/* [Debug Parameters] */
// Color the body blue, the support ledges green, and pocket, hollow, socket and lockpin holes red
debug_colors = false;  // [false,true]
// Show the BOSL2 anchors
debug_anchors = false;  // [false,true]

/* [Hidden] */
$fn = 100;
_magnet = painting_handle_fine_tip_magnet(magnet);

painting_handle_fine_tip(magnet_diameter = _magnet[0], magnet_height = _magnet[1], neck_length = neck_length, debug_colors = debug_colors) {
  if (debug_anchors) show_anchors();
}
