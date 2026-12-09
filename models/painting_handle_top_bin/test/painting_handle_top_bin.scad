// Astronomican - Painting Handle Top Bin Test
//
// Test file for painting_handle_top_bin module, its pocket layout and width choice.

include <../lib/painting_handle_top_bin.scad>

$fn = 32;

_25 = painting_handle_top_disc(round_base(25));
_60 = painting_handle_top_disc(round_base(60));
_oval = painting_handle_top_disc(oval_base(60, 35.5));

// Discs from the measured bases, ovals with their outline exponent
assert(approx(_25, [[11.08, 11.08], 2]));
assert(approx(_oval, [[28.345, 15.775], 2.2]));

// Layouts pick their top magnets: a single top none, one row sides, one column front and back, both perimeter
assert(painting_handle_top_bin_layout(_25[0], 1, 1) == [1, 1, false, "none"]);
assert(painting_handle_top_bin_layout(_25[0], 2, 1) == [2, 1, false, "sides"]);
assert(painting_handle_top_bin_layout(_25[0], 1, 5) == [1, 7, false, "front_back"]);
assert(painting_handle_top_bin_layout(_25[0], 5, 5) == [7, 7, false, "perimeter"]);
assert(painting_handle_top_bin_layout(_60[0], 1, 5)[0] == 0);
assert(painting_handle_top_bin_layout(_60[0], 2, 5) == [1, 2, false, "front_back"]);
assert(painting_handle_top_bin_layout(_oval[0], 1, 5) == [1, 3, true, "front_back"]);

// Pockets sit as deep as the disc, so a stored top lies flush
assert(KL_PAINTING_HANDLE_TOP_BIN_POCKET_DEPTH == KL_PAINTING_HANDLE_TOP_DISC_THICKNESS);

// Auto width stores the most tops per unit of width; a size too small for one top grows, the depth first
assert(painting_handle_top_bin_width(_25[0], 5) == 5);
assert(painting_handle_top_bin_width(_60[0], 5) == 2);
assert(painting_handle_top_bin_min_size(_60[0], 1, 5) == [2, 5]);
assert(painting_handle_top_bin_min_size(_60[0], 1, 1) == [2, 2]);
assert(painting_handle_top_bin_min_size(_25[0], 1, 1) == [1, 1]);

// Every measured base renders with its auto width; an explicit narrow 60mm bin on a 4 deep grid
for (i = [0:3]) let(_name = ["25", "32", "60", "60x35.5"][i], _disc = painting_handle_top_disc(base_by_name(_name)))
  right(220 * i) painting_handle_top_bin(_disc[0], _disc[1], label = _name, debug_colors = i == 0);
// A 60mm bin set to 1x1 grows to 2x2, with warnings; a two column 32mm bin gets perimeter magnets
back(240) painting_handle_top_bin(_60[0], label = "60", units_x = 1, units_y = 1);
back(240) right(120) painting_handle_top_bin(painting_handle_top_disc(round_base(32))[0], label = "32", units_x = 3);
