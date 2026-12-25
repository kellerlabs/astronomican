// Astronomican - Painting Handle Top Bin Test
//
// Test file for painting_handle_top_bin module, its pocket layout and width choice.

include <../lib/hull_painting_handle_top_bin.scad>

$fn = 32;

_25 = painting_handle_top_disc(round_base(25));
_60 = painting_handle_top_disc(round_base(60));
_oval = painting_handle_top_disc(oval_base(60, 35.5));

// Discs from the measured bases, ovals with their outline exponent
assert(approx(_25, [[11.08, 11.08], 2]));
assert(approx(_oval, [[28.345, 15.775], 2.2]));

// Rows and columns pick the top magnets; a single row or column takes a higher option when every top stays
assert(painting_handle_top_bin_layout(_25[0], 1, 1) == [1, 1, false, "none"]);
assert(painting_handle_top_bin_layout(_25[0], 2, 1) == [2, 1, false, "sides"]);
assert(painting_handle_top_bin_layout(_25[0], 1, 5) == [1, 7, false, "front_back"]);
assert(painting_handle_top_bin_layout(_25[0], 5, 5) == [8, 7, false, "front_back"]);
assert(painting_handle_top_bin_layout(_60[0], 1, 5)[0] == 0);
assert(painting_handle_top_bin_layout(_60[0], 2, 5) == [1, 3, false, "front_back"]);
assert(painting_handle_top_bin_layout(_oval[0], 1, 5, _oval[1]) == [1, 3, true, "front_back"]);
// Only an arm hitting an island costs a row: two 32mm tops clear the corner islands, a third 25mm top would not
assert(painting_handle_top_bin_layout(painting_handle_top_disc(round_base(32))[0], 1, 2) == [1, 2, false, "front_back"]);
assert(painting_handle_top_bin_layout(_25[0], 1, 2) == [1, 2, false, "front_back"]);
// A single top takes magnets that clear it: front and back in a 2x3 bin, the corners in a 2x2 one, none where even the corners sit over it
assert(painting_handle_top_bin_layout(_60[0], 2, 3) == [1, 1, false, "front_back"]);
assert(painting_handle_top_bin_layout(_60[0], 2, 2) == [1, 1, false, "corners"]);
// Left and right islands that cost tops give way to front and back ones: two 40mm columns reach 0.1mm into the side islands
_40 = painting_handle_top_disc(round_base(40));
_40_collision = painting_handle_top_bin_side_collision(_40[0], 2, 5);
assert(painting_handle_top_bin_layout(_40[0], 2, 5) == [2, 5, false, "front_back"]);
assert(_40_collision[1] == [1, 5, false, "perimeter"] && approx(_40_collision[2], 0.1));
assert(is_undef(painting_handle_top_bin_side_collision(_40[0], 1, 5)));
// A turned fallback measures the overlap on its own grid: 60x35.5 ovals in 6x6 lie turned, 7 columns of 4
_oval_collision = painting_handle_top_bin_side_collision(_oval[0], 6, 6, _oval[1]);
assert(_oval_collision[0] == [7, 4, true, "front_back"] && _oval_collision[1] == [4, 6, false, "perimeter"] && approx(_oval_collision[2], 1.4));

// Every base and bin size up to 8x8 follows the magnet rule: the rows and columns pick the magnets, a single row or column takes more only when every top stays, front and back replace left and right only for more tops, and only those magnets cost tops
_magnet_order = ["perimeter", "front_back", "sides", "corners", "none"];
// Every base in data/bases.json measured enough for a handle top disc
_measured_bases = [for (base = KL_BASES.bases) if (is_num(base.inner_opening_diameter) || is_num(base.inner_opening_length)) base_name(base)];
assert(len(_measured_bases) >= 4, "data/bases.json lost measured bases");
// Hull discs follow the same rules
_hull_names = [for (hull = KL_HULLS.hulls) hull.name];
_names = concat(_measured_bases, _hull_names);

function _test_disc(name) =
  in_list(name, _hull_names) ? let(_hull = hull_by_name(name)) hull_painting_handle_top_disc(_hull.inner_length, _hull.inner_width) : painting_handle_top_disc(base_by_name(name));

for (_name = _names, _units_y = [1:8], _units_x = [1:8]) let(
  _disc = _test_disc(_name),
  _layout = painting_handle_top_bin_layout(_disc[0], _units_x, _units_y, _disc[1]),
  _inside = bin_outline(_units_x, _units_y) - 2 * [KL_GRIDFINITY_BIN_WALL_THICKNESS, KL_GRIDFINITY_BIN_WALL_THICKNESS],
  _counts = function (axes) let(_pitch = painting_handle_top_bin_pitch(axes))[for (i = [0, 1]) max(0, floor((_inside[i] + KL_PAINTING_HANDLE_TOP_BIN_POCKET_GAP) / _pitch[i]))],
  _straight = _counts(_disc[0]),
  _turned = _counts([_disc[0].y, _disc[0].x]),
  _full = _turned.x * _turned.y > _straight.x * _straight.y ? _turned : _straight,
  _rule = min(_full) == 0 ? "none" : _full.x >= 2 && _full.y >= 2 ? "perimeter" : _full.y >= 2 ? "front_back" : _full.x >= 2 ? "sides" : "none",
  _tops = _layout[0] * _layout[1],
  _collision = painting_handle_top_bin_side_collision(_disc[0], _units_x, _units_y, _disc[1]),
  _fallback = _layout[3] == "front_back" && in_list(_rule, ["perimeter", "sides"]) && !is_undef(_collision),
  _case = str(_name, " in ", _units_x, "x", _units_y, ": ", _layout)
)
  assert(_layout[3] == _rule || _fallback || (search([_layout[3]], _magnet_order)[0] < search([_rule], _magnet_order)[0] && min(_full) == 1 && _tops == _full.x * _full.y), str(_case, " breaks the magnet rule ", _rule))
    assert(!_fallback || _collision[1][0] * _collision[1][1] < _tops, str(_case, " swaps magnets without gaining tops"))
      assert(_tops == _full.x * _full.y || _layout[3] == _rule || _fallback, str(_case, " drops tops for extra magnets"))
        assert(_tops == _full.x * _full.y || _rule != "none", str(_case, " drops tops without magnets"));

// The same sweep the other way: no higher option whose extra islands clear every disc and arm, and whose rule islands clear every arm, is skipped; checked pocket by pocket
function _test_islands(option, units_x, units_y) =
  option == "none" ? [] : let(_walls = bin_top_magnet_walls(option)) top_magnet_islands_layout(units_x, units_y, _walls[0], _walls[1], _walls[2], between = _walls[3]);

function _test_hits(island, center, axes, exponent, disc) =
  let(
    _half = [for (a = [0, 1]) KL_GRIDFINITY_ISLAND_SIZE / 2 + island[2][a] / 2],
    _distance = [for (a = [0, 1]) abs(island[0][a] - center[a])],
    _arm = _distance.x < KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH / 2 + _half.x + KL_PAINTING_HANDLE_TOP_BIN_POCKET_GAP && _distance.y < KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH / 2 + _half.y + KL_PAINTING_HANDLE_TOP_BIN_POCKET_GAP,
    _corner = [for (a = [0, 1]) max(0, _distance[a] - _half[a]) / (axes[a] + KL_PAINTING_HANDLE_TOP_BIN_POCKET_CLEARANCE + KL_PAINTING_HANDLE_TOP_BIN_POCKET_GAP)]
  ) _arm || (disc && (exponent == INF ? max(_corner) : pow(_corner.x, exponent) + pow(_corner.y, exponent)) < 1);

for (_name = _names, _units_y = [1:8], _units_x = [1:8]) let(
  _disc = _test_disc(_name),
  _layout = painting_handle_top_bin_layout(_disc[0], _units_x, _units_y, _disc[1]),
  _inside = bin_outline(_units_x, _units_y) - 2 * [KL_GRIDFINITY_BIN_WALL_THICKNESS, KL_GRIDFINITY_BIN_WALL_THICKNESS],
  _counts = function (axes) let(_pitch = painting_handle_top_bin_pitch(axes))[for (i = [0, 1]) max(0, floor((_inside[i] + KL_PAINTING_HANDLE_TOP_BIN_POCKET_GAP) / _pitch[i]))],
  _straight = _counts(_disc[0]),
  _turned = _counts([_disc[0].y, _disc[0].x]),
  _rotated = _turned.x * _turned.y > _straight.x * _straight.y,
  _full = _rotated ? _turned : _straight,
  _axes = _rotated ? [_disc[0].y, _disc[0].x] : _disc[0],
  _pitch = painting_handle_top_bin_pitch(_axes),
  _centers = [for (x = [0:1:_full.x - 1], y = [0:1:_full.y - 1])[(x - (_full.x - 1) / 2) * _pitch.x, (y - (_full.y - 1) / 2) * _pitch.y]],
  _rule = min(_full) == 0 ? "none" : _full.x >= 2 && _full.y >= 2 ? "perimeter" : _full.y >= 2 ? "front_back" : _full.x >= 2 ? "sides" : "none",
  _rule_positions = [for (island = _test_islands(_rule, _units_x, _units_y)) island[0]],
  _clear = function (option) len([for (island = _test_islands(option, _units_x, _units_y), center = _centers)
    if (_test_hits(island, center, _axes, _disc[1], len([for (position = _rule_positions) if (position == island[0]) position]) == 0)) island]) == 0,
  _skipped = min(_full) == 0 ? [] : [for (i = [0:1:min(search([_layout[3]], _magnet_order)[0], search([_rule], _magnet_order)[0]) - 1]) if (_clear(_magnet_order[i])) _magnet_order[i]]
)
  assert(_skipped == [], str(_name, " in ", _units_x, "x", _units_y, ": ", _layout, " skips ", _skipped, " that clear every top"));

// Pockets sit as deep as the disc, so a stored top lies flush
assert(KL_PAINTING_HANDLE_TOP_BIN_POCKET_DEPTH == KL_PAINTING_HANDLE_TOP_DISC_THICKNESS);
// Every measured base gets a pocket cutter with outward faces, both ways round
for (_name = _names, _rotated = [false, true]) let(_disc = _test_disc(_name), _axes = _rotated ? [_disc[0].y, _disc[0].x] : _disc[0])
  assert(vnf_volume(_painting_handle_top_bin_pocket_vnf(_axes, _disc[1])) > 0, str(_name, " pocket faces inward"));
// Fine $fs and $fa tessellation keeps the pocket profiles paired
let($fn = 0, $fs = 0.5, $fa = 1) assert(vnf_volume(_painting_handle_top_bin_pocket_vnf(_25[0], _25[1])) > 0);

// Auto width holds one column, one unit wider when that leaves less unused width; a size too small for one top grows, the depth first
assert(painting_handle_top_bin_width(_25[0], 5) == 2);
assert(painting_handle_top_bin_width(_60[0], 4) == 2);
assert(painting_handle_top_bin_width(_60[0], 5) == 2);
assert(painting_handle_top_bin_width(_oval[0], 5, _oval[1]) == 1);
assert(painting_handle_top_bin_width(_oval[0], 1, _oval[1]) == 3);
// Every measured base at every depth: the narrowest width holding a top, or one more when its columns leave less width unused
for (_name = _names, _units_y = [1:8]) let(
  _disc = _test_disc(_name),
  _tops = function (units_x) let(_layout = painting_handle_top_bin_layout(_disc[0], units_x, _units_y, _disc[1])) _layout[0] * _layout[1],
  _unused = function (units_x) let(
    _layout = painting_handle_top_bin_layout(_disc[0], units_x, _units_y, _disc[1]),
    _axes = _layout[2] ? [_disc[0].y, _disc[0].x] : _disc[0],
    _pocket = 2 * max(_axes.x + KL_PAINTING_HANDLE_TOP_BIN_POCKET_CLEARANCE + KL_PAINTING_HANDLE_TOP_BIN_POCKET_CHAMFER, KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH / 2)
  ) bin_outline(units_x, _units_y).x - 2 * KL_GRIDFINITY_BIN_WALL_THICKNESS - _layout[0] * _pocket - max(0, _layout[0] - 1) * KL_PAINTING_HANDLE_TOP_BIN_POCKET_GAP,
  _narrowest = [for (units_x = [1:10]) if (_tops(units_x) > 0) units_x]
) if (len(_narrowest) > 0) let(
  _expected = _unused(_narrowest[0] + 1) < _unused(_narrowest[0]) ? _narrowest[0] + 1 : _narrowest[0],
  _width = painting_handle_top_bin_width(_disc[0], _units_y, _disc[1])
) assert(_width == _expected, str(_name, " at ", _units_y, " deep: width ", _width, ", expected ", _expected));
assert(painting_handle_top_bin_min_size(_60[0], 1, 5) == [2, 5]);
assert(painting_handle_top_bin_min_size(_60[0], 1, 1) == [2, 2]);
assert(painting_handle_top_bin_min_size(_25[0], 1, 1) == [1, 1]);

// Every measured base fits 4 height units; a fixed height overrides it
for (_name = _names) assert(painting_handle_top_bin_height(_test_disc(_name)[0], _test_disc(_name)[1]) == 4, str(_name, " needs another height"));

// Every measured base renders with its auto width
for (i = idx(_measured_bases)) let(_name = _measured_bases[i], _disc = _test_disc(_name))
  right(220 * i) painting_handle_top_bin(_disc[0], _disc[1], label = _name, debug_colors = i == 0);
// A 60mm bin set to 1x1 grows to 2x2, with warnings; a 3 wide 32mm bin gets perimeter magnets
back(240) painting_handle_top_bin(_60[0], label = "60", units_x = 1, units_y = 1);
back(240) right(130) painting_handle_top_bin(painting_handle_top_disc(round_base(32))[0], label = "32", units_x = 3);
// Fixed heights: 1 unit rises to 2 with a warning, 3 units warns, 8 units matches a taller neighbour
back(240) right(245) painting_handle_top_bin(_25[0], label = "25", units_z = 1);
back(240) right(345) painting_handle_top_bin(_25[0], label = "25", units_z = 3);
back(240) right(445) painting_handle_top_bin(_25[0], label = "25", units_z = 8);
back(240) right(545) painting_handle_top_bin(_25[0], label = "25", wall_label = false);
