// Astronomican - Painting Handle Fine Tip Bin Test
//
// Test file for painting_handle_fine_tip_bin module and its layout.

include <../lib/painting_handle_fine_tip_bin.scad>

$fn = 32;

// A peg fits the socket like a support end
assert(BASE_UNIT < arm_side_length_inner);
assert(KL_PAINTING_HANDLE_FINE_TIP_BIN_PEG_HEIGHT < BASE_UNIT);

// Every grid up to 8x8: sockets sit 0.8 to 4mm apart, as many as fit, clear of the islands of the top magnets the layout picks
for (units_x = [1:8], units_y = [1:8]) let(units = [units_x, units_y])
  let(
    _layout = painting_handle_fine_tip_bin_layout(units[0], units[1]),
    _reserve = [for (walls = [["perimeter", "sides"], ["perimeter", "front_back"]]) in_list(_layout[2], walls) ? KL_PAINTING_HANDLE_STAND_ISLAND_RESERVE : 0],
    _room = bin_outline(units[0], units[1]) - 2 * [KL_GRIDFINITY_BIN_WALL_THICKNESS, KL_GRIDFINITY_BIN_WALL_THICKNESS] - 2 * _reserve
  )
    assert(_layout[2] == painting_handle_top_bin_magnet_rule(_layout[0]) || _layout[2] == "none", str("Top magnets ", _layout[2], " on ", units))
      for (axis = [0, 1])
        let(_count = _layout[0][axis], _gap = _layout[1][axis] - KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH)
          assert(_count >= 1, str("No tip on ", units))
            assert(_gap >= KL_PAINTING_HANDLE_FINE_TIP_BIN_GAP_MIN - 1e-9 && _gap <= KL_PAINTING_HANDLE_FINE_TIP_BIN_GAP_MAX + 1e-9, str("Gap ", _gap, " on ", units))
              assert((_count - 1) * _layout[1][axis] + KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH <= _room[axis] + 1e-9, str("Sockets reach the islands on ", units))
                assert((_count + 1) * KL_PAINTING_HANDLE_TOP_SOCKET_SIDE_LENGTH + _count * KL_PAINTING_HANDLE_FINE_TIP_BIN_GAP_MIN > _room[axis], str("Room for one more socket on ", units));

// A single column drops the side magnets, a single row the front and back ones, a single tip all
assert(painting_handle_fine_tip_bin_layout(1, 5) == [[1, 9], [23.2, 20.7625], "front_back"]);
assert(painting_handle_fine_tip_bin_layout(5, 1)[2] == "sides");
assert(painting_handle_fine_tip_bin_layout(1, 1)[2] == "none");
assert(painting_handle_fine_tip_bin_layout(2, 5)[0] == [3, 9] && painting_handle_fine_tip_bin_layout(2, 5)[2] == "perimeter");
assert(painting_handle_fine_tip_bin_width(5) == 1);

// The bin grows with the neck; the 8mm default fits 6 units, as does any neck up to 8mm
assert(painting_handle_fine_tip_bin_height(0) == 5);
assert(painting_handle_fine_tip_bin_height(8) == 6);
assert(painting_handle_fine_tip_bin_height(9) == 7);
assert(painting_handle_fine_tip_bin_height(20) == 8);
// Every neck: the tallest tip clears a stacked bin's feet, and a unit lower would not
for (neck = [0:20]) let(
  _tallest = max([for (entry = KL_PAINTING_HANDLE_FINE_TIP_MAGNETS) painting_handle_fine_tip_height(entry[1][0], neck) + entry[1][1] - painting_handle_fine_tip_pocket_depth(entry[1][1])]),
  _need = BB_HEIGHT + KL_GRIDFINITY_BIN_FLOOR_THICKNESS + _tallest + KL_GRIDFINITY_STACKING_CLEARANCE,
  _units_z = painting_handle_fine_tip_bin_height(neck)
)
  assert(_units_z * KL_GRIDFINITY_HEIGHT_UNIT >= _need && (_units_z - 1) * KL_GRIDFINITY_HEIGHT_UNIT < _need, str("Neck ", neck, " gets ", _units_z, " units"));

// Default single column, a 2x5 with every wall magnetized, and a wider one with debug colors
painting_handle_fine_tip_bin();
right(60) painting_handle_fine_tip_bin(units_x = 2);
right(170) painting_handle_fine_tip_bin(units_x = 3, units_y = 4, debug_colors = true);
// Fixed heights: 1 unit rises to 2 with a warning, 4 units warns, 10 units matches a taller neighbour
back(260) left(60) painting_handle_fine_tip_bin(units_z = 1);
back(260) painting_handle_fine_tip_bin(units_z = 4);
back(260) right(60) painting_handle_fine_tip_bin(units_z = 10);
