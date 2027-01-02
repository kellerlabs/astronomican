// Astronomican - Army Tray
//
// Gridfinity tray that carries the models of one unit in a crate, lifted out by a HomeRacker support across its two end walls.
//
// MIT License
// Copyright (c) 2026 Patrick Pötz
//
// Permission is hereby granted, free of charge, to any person obtaining a copy
// of this software and associated documentation files (the "Software"), to deal
// in the Software without restriction, including without limitation the rights
// to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
// copies of the Software, and to permit persons to whom the Software is
// furnished to do so, subject to the following conditions:
//
// The above copyright notice and this permission notice shall be included in all
// copies or substantial portions of the Software.
//
// THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
// IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
// AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
// LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
// OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
// SOFTWARE.

include <BOSL2/std.scad>
include <homeracker/models/core/lib/support.scad>
include <homeracker/models/core/lib/lockpin.scad>
include <homeracker/models/essentials/lib/kl_cuboid.scad>
include <homeracker/models/gridfinity/lib/binbase.scad>
include <../../base_insert/lib/base_insert.scad>
include <../../painting_handle_fine_tip/lib/painting_handle_fine_tip.scad>
include <label.scad>

KL_ARMY_TRAY_PRIMARY_COLOR = KL_SCORCHED_EARTH;
KL_ARMY_TRAY_WALL_COLOR = KL_MARTIAN_RED;
KL_ARMY_TRAY_PIN_COLOR = KL_IVORY_WHITE;

KL_ARMY_TRAY_CLEARANCE = 2;            // default space around a base or weapon, between two of them the larger one counts
KL_ARMY_TRAY_HEIGHT_CLEARANCE = 20;    // default room between model and handle, for fingers and for lifting a model off its magnets
KL_ARMY_TRAY_RECESS_CLEARANCE = 0.25;  // around a base, it drops in and lifts out freely
KL_ARMY_TRAY_RECESS_DEPTH = 1.6;       // default, holds a base sideways
KL_ARMY_TRAY_RECESS_WALL = 1.2;        // from a recess to the tray's side
KL_ARMY_TRAY_MAGNET_DEPTH = KL_BASE_INSERT_MAGNET_HEIGHT + KL_PRINTING_LAYER_HEIGHT;
KL_ARMY_TRAY_GRID_MAGNET_DEPTH = 2 + KL_PRINTING_LAYER_HEIGHT * 2;  // in the feet, keeps 2mm magnets flush when the pocket's ceiling sags
KL_ARMY_TRAY_DECK = KL_PRINTING_LAYER_HEIGHT * 3;                   // closes the gaps between the Gridfinity feet, below the magnets and the walls

KL_ARMY_TRAY_FLOOR_CHAMFER = KL_PRINTING_LAYER_HEIGHT * 2;

// Weapons that travel off their model
KL_ARMY_TRAY_WEAPON_EXPONENT = 1000;                       // outline of a weapon, a rectangle down to 0.1mm at its corners
KL_ARMY_TRAY_TIP_FOOT = 2;                                 // widens the neck of a tip at 45 degrees on the floor
KL_ARMY_TRAY_PEDESTAL_CLEARANCE = 0.2;                     // a pedestal is this much smaller than the flat spot of its weapon
KL_ARMY_TRAY_PEDESTAL_WALL = KL_PRINTING_LAYER_WIDTH * 2;  // least material around a pedestal's magnet
KL_ARMY_TRAY_PEDESTAL_HEIGHT = 4;

// Blocks in place of bases and weapons in the preview
KL_ARMY_TRAY_GHOST_ALPHA = 0.45;
KL_ARMY_TRAY_GHOST_BASE_HEIGHT = 4;
KL_ARMY_TRAY_GHOST_WEAPON_HEIGHT = 10;
KL_ARMY_TRAY_GHOST_TIP_REACH = 0.8;  // part of a tip's neck inside its weapon
KL_ARMY_TRAY_GHOST_LIFT = 0.1;       // keeps faces that touch from flickering

KL_ARMY_TRAY_TEST_PLATE = 3;  // thickness of the plate below a single weapon holder

KL_ARMY_TRAY_WALL_STRENGTH = 1.2;
KL_ARMY_TRAY_WALL_GAP = 0.1;      // between wall and tray
KL_ARMY_TRAY_WALL_CHAMFER = 2.2;  // clears the rounded corners of a crate's cavity
// Edges by print direction: chamfers on the faces towards bed and nozzle, roundings on the edges that stand upright
KL_ARMY_TRAY_EDGE_ROUNDING = 1;
KL_ARMY_TRAY_BEND_ROUNDING = 3;                              // where the outline of a wall changes direction
KL_ARMY_TRAY_END_CHAMFER = KL_PRINTING_LAYER_HEIGHT * 3;     // free ends of walls, sleeves and sockets
KL_ARMY_TRAY_MOUTH_CHAMFER = KL_PRINTING_LAYER_HEIGHT * 4;   // inside the openings of sleeves and sockets, guides block and support in
KL_ARMY_TRAY_BOTTOM_CHAMFER = KL_PRINTING_LAYER_HEIGHT * 2;  // outer edge of a wall on the deck
KL_ARMY_TRAY_SOCKET_INSIDE = BASE_UNIT + KL_TOLERANCE;
KL_ARMY_TRAY_SOCKET_SIZE = KL_ARMY_TRAY_SOCKET_INSIDE + 2 * BASE_STRENGTH;

// Lock pin anchor: a block on the tray inside a sleeve of the wall, like support and connector. Y counts from the tray's end, Z from the deck.
KL_ARMY_TRAY_PIN_INSET = 12.7;  // tray side to the pin's center, its grip ends flush
KL_ARMY_TRAY_PIN_WALL = 2;      // around the pin hole
KL_ARMY_TRAY_PIN_Y = KL_ARMY_TRAY_WALL_STRENGTH + KL_ARMY_TRAY_WALL_GAP + KL_ARMY_TRAY_PIN_WALL + LOCKPIN_HOLE_SIDE_LENGTH / 2;
KL_ARMY_TRAY_PIN_Z = 4.3;  // the grip clears the deck
KL_ARMY_TRAY_ANCHOR_DEPTH = KL_ARMY_TRAY_PIN_Y + LOCKPIN_HOLE_SIDE_LENGTH / 2 + KL_ARMY_TRAY_PIN_WALL;
KL_ARMY_TRAY_ANCHOR_HEIGHT = KL_ARMY_TRAY_PIN_Z + LOCKPIN_HOLE_SIDE_LENGTH / 2 + KL_ARMY_TRAY_PIN_WALL;
KL_ARMY_TRAY_WALL_RETURN = KL_ARMY_TRAY_ANCHOR_DEPTH - KL_ARMY_TRAY_WALL_GAP;                              // how far the wall reaches around the tray's corners
KL_ARMY_TRAY_SLEEVE_INSIDE = KL_ARMY_TRAY_ANCHOR_HEIGHT + KL_TOLERANCE;                                    // height inside the wall's sleeve
KL_ARMY_TRAY_STIFFENER = 2;                                                                                // width and height of the ribs across a wall
KL_ARMY_TRAY_GRIP_DEPTH = KL_ARMY_TRAY_PIN_INSET - BASE_UNIT / 2 - KL_ARMY_TRAY_WALL_GAP - BASE_STRENGTH;  // tray side to the sleeve, the wall steps in by this around the grips
KL_ARMY_TRAY_GRIP_HEIGHT = KL_ARMY_TRAY_PIN_Z + LOCKPIN_HOLE_SIDE_LENGTH / 2 + 15;                         // where the wall starts to widen again, leaves room for a finger above the grips
KL_ARMY_TRAY_SIDE_MIN = 5;                                                                                 // least height of a wall's straight sides above the grips
KL_ARMY_TRAY_HANDLE_RETURN = KL_ARMY_TRAY_WALL_STRENGTH + (BASE_UNIT - LOCKPIN_HOLE_SIDE_LENGTH) / 2 - 1;  // return beside the handle, its lock pin passes over it
KL_ARMY_TRAY_END_MIN = KL_ARMY_TRAY_ANCHOR_DEPTH + KL_ARMY_TRAY_RECESS_CLEARANCE + 0.1;                    // tray end to a base
KL_ARMY_TRAY_END_SPARE = 1;                                                                                // more distance to the tray's ends where there is room, thickens the rim of the recesses

// A support of whole units leaves 0, 3, 6, 9 or 12mm between the walls, and two of three handle holes, one per wall, add up to each of them. A and C run sideways, B upright.
KL_ARMY_TRAY_HANDLE_STEP = 3;
KL_ARMY_TRAY_HANDLE_HOLES = ["A", "B", "C"];                                                    // each one step further from the wall
KL_ARMY_TRAY_HANDLE_PAIRS = [[0, 0], [0, 1], [0, 2], [1, 2], [2, 2]];                           // by steps of space, sideways holes where possible
KL_ARMY_TRAY_HANDLE_PLAY = (_army_tray_inside(1) % KL_ARMY_TRAY_HANDLE_STEP) / 2;               // per wall
KL_ARMY_TRAY_HANDLE_Y = KL_ARMY_TRAY_WALL_STRENGTH + KL_ARMY_TRAY_HANDLE_PLAY + BASE_UNIT / 2;  // outer face to hole A
KL_ARMY_TRAY_SOCKET_END = 4;                                                                    // from hole C to the socket's open end
KL_ARMY_TRAY_SOCKET_DEPTH = KL_ARMY_TRAY_HANDLE_Y + 2 * KL_ARMY_TRAY_HANDLE_STEP + LOCKPIN_HOLE_SIDE_LENGTH / 2 + KL_ARMY_TRAY_SOCKET_END;

KL_ARMY_TRAY_FONT = "Liberation Sans:style=Bold";  // ships with OpenSCAD
KL_ARMY_TRAY_TEXT_DEPTH = KL_PRINTING_LAYER_HEIGHT * 2;
KL_ARMY_TRAY_TEXT_FN = 24;       // enough for small letters, keeps renders fast
KL_ARMY_TRAY_LETTER_SIZE = 3.5;  // beside the handle holes
KL_ARMY_TRAY_MARK_SIZE = 6;      // height units on the front of the handle's socket
KL_ARMY_TRAY_MARK_Z = 5;         // from the top of the wall to the mark's middle, stays clear of the table
KL_ARMY_TRAY_TABLE_TEXT_SIZE = 4;
KL_ARMY_TRAY_TABLE_SIZE = [31, 51];
KL_ARMY_TRAY_TABLE_DEPTH_MAX = 9;  // largest tray depth in the table

KL_ARMY_TRAY_PRINT_PIN_SPACING = [12, 28];  // between the lock pins on the print bed

KL_ARMY_TRAY_UNITS_X_MAX = 7;  // the largest crate, as deep as it is wide
KL_ARMY_TRAY_UNITS_Y_MIN = 2;  // leaves room for a hand between the handle's sockets

/**
 * 📏 army_tray_size function
 *
 * Returns the [x, y] outline of a tray in mm.
 *
 * Usage:
 *   army_tray_size([1, 5])  // [41.5, 209.5]
 */
function army_tray_size(units) = [for (count = units) count * GRIDFINITY_BASE_UNIT - BINBASE_SUBTRACTOR];

/**
 * 👥 army_tray_group function
 *
 * Returns the models that share a base size, as army_tray_layout() takes them.
 *
 * Parameters:
 *   base (object): entry of bases.json, see round_base() and oval_base().
 *   count (int): number of models.
 *   clearance (number, default=2): space around each base, for weapons and arms that reach past it. Between two neighbours the larger value counts.
 *
 * Usage:
 *   army_tray_group(round_base(25), 9)
 */
function army_tray_group(base, count, clearance = KL_ARMY_TRAY_CLEARANCE) =
  let(_outer = base.shape == "round" ? [base.outer_diameter, base.outer_diameter] : [base.outer_width, base.outer_length])
  assert(is_num(_outer.x) && is_num(_outer.y), "The base's outer size must be measured, add it to data/bases.json")
  assert(clearance >= 0, "clearance must not be negative")
  object(base = base, count = count, clearance = clearance, semi_axes = _outer / 2, exponent = base.shape == "round" ? 2 : base.inner_shape_exponent);

/**
 * 📌 army_tray_tip_group function
 *
 * Returns weapons with their magnet inside a cuff, as army_tray_layout() takes them. Each goes on a tip shaped like the painting handle's fine tip.
 *
 * Parameters:
 *   width (number): width of the weapon. Parts that stick out further point into a gap.
 *   count (int): number of weapons.
 *   clearance (number, default=2): space around each weapon, see army_tray_group().
 *   magnet (string, default="3x2"): see painting_handle_fine_tip_magnet().
 *   neck_length (number, default=8): straight neck between foot and tip.
 *
 * Usage:
 *   army_tray_tip_group(14, 8)
 */
function army_tray_tip_group(width, count, clearance = KL_ARMY_TRAY_CLEARANCE, magnet = "3x2", neck_length = KL_PAINTING_HANDLE_FINE_TIP_NECK_LENGTH) =
  assert(clearance >= 0 && neck_length >= 0, "clearance and neck_length must not be negative")
  let(_magnet = painting_handle_fine_tip_magnet(magnet), _half = max(width / 2, painting_handle_fine_tip_radius(_magnet[0]) + KL_ARMY_TRAY_TIP_FOOT))
  object(mount = "tip", count = count, clearance = clearance, semi_axes = [_half, _half], exponent = 2, magnet = _magnet, neck_length = neck_length);

/**
 * 🧱 army_tray_pedestal_group function
 *
 * Returns weapons with their magnet on a flat spot, as army_tray_layout() takes them. Each lies on a pedestal, so parts that hang below the flat spot stay off the floor.
 * Distances count from the rim of the weapon's magnet, 0 puts the magnet in the middle. A tray magnet too large for the pedestal shrinks with a warning, a flat spot too small for any magnet gets a larger pedestal.
 *
 * Parameters:
 *   weapon (list): [width, length] of the whole weapon seen from above.
 *   flat (list): [width, length] of the flat spot, with the magnet in the middle of its width.
 *   count (int, default=1): number of weapons.
 *   clearance (number, default=2): space around each weapon, see army_tray_group().
 *   weapon_offset (list, default=[0, 0]): magnet to the weapon's [left side, end], seen from above with that end towards you.
 *   flat_offset (number, default=0): magnet to the flat spot's edge towards the same end.
 *   weapon_magnet (number, default=6): diameter of the weapon's magnet.
 *   height (number, default=4): height of the pedestal, more than what hangs below the flat spot. 0 leaves a flush pocket in the floor.
 *   magnet (list, default=[6, 2]): [diameter, height] of the magnet in the pedestal.
 *
 * Usage:
 *   army_tray_pedestal_group([17.3, 40], [7, 12], 4, weapon_offset = [2.7, 5.7], flat_offset = 2.8, weapon_magnet = 2, magnet = [4, 2])
 */
function army_tray_pedestal_group(weapon, flat, count = 1, clearance = KL_ARMY_TRAY_CLEARANCE, weapon_offset = [0, 0], flat_offset = 0, weapon_magnet = KL_BASE_INSERT_MAGNET_DIAMETER,
  height = KL_ARMY_TRAY_PEDESTAL_HEIGHT, magnet = [KL_BASE_INSERT_MAGNET_DIAMETER, KL_BASE_INSERT_MAGNET_HEIGHT]) =
  assert(clearance >= 0, "clearance must not be negative")
  let(
    // from the magnet's middle to the middle of weapon and pedestal
    _to_middle = function (size, offset) offset > 0 ? size / 2 - offset - weapon_magnet / 2 : 0,
    _weapon_middle = [for (axis = [0, 1]) _to_middle(weapon[axis], weapon_offset[axis])],
    _flat_middle = [0, _to_middle(flat.y, flat_offset)],
    _flat_half = add_scalar(flat, -KL_ARMY_TRAY_PEDESTAL_CLEARANCE) / 2,
    // the smallest magnet has 1mm
    _needed = (1 + KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE) / 2 + KL_ARMY_TRAY_PEDESTAL_WALL,
    _pedestal_min = [for (axis = [0, 1]) min(_flat_middle[axis] - _flat_half[axis], -_needed)],
    _pedestal_max = [for (axis = [0, 1]) max(_flat_middle[axis] + _flat_half[axis], _needed)],
    _grown = max(_pedestal_max - _pedestal_min - 2 * _flat_half) > KL_EPSILON,
    _min = [for (axis = [0, 1]) min(_weapon_middle[axis] - weapon[axis] / 2, _pedestal_min[axis])],
    _max = [for (axis = [0, 1]) max(_weapon_middle[axis] + weapon[axis] / 2, _pedestal_max[axis])],
    _room = min(min(_pedestal_max), -max(_pedestal_min)) - KL_ARMY_TRAY_PEDESTAL_WALL,
    _diameter = min(magnet[0], floor(2 * _room - KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE + KL_EPSILON)),
    // the floor takes the pocket of a 2mm magnet, a higher one needs more pedestal
    _height = max(height, magnet[1] + KL_PRINTING_LAYER_HEIGHT - KL_ARMY_TRAY_MAGNET_DEPTH),
    _warnings = [
      if (_height > height + KL_EPSILON) str("A magnet of ", magnet[1], "mm height needs a pedestal of ", _height, "mm."),
      if (_grown) "The flat spot leaves no room for a magnet, so the pedestal is larger than the flat spot. Check its size and the distance of the magnet to its edge.",
      if (_diameter < magnet[0]) str("A ", magnet[0], "mm magnet is too large for the pedestal, it takes one of ", _diameter, "mm.")
    ]
  )
  let(_group = object(mount = "pedestal", count = count, clearance = clearance, semi_axes = (_max - _min) / 2, exponent = KL_ARMY_TRAY_WEAPON_EXPONENT,
    magnet = [_diameter, magnet[1]], magnet_position = -(_min + _max) / 2, pedestal_position = (_pedestal_min + _pedestal_max - _min - _max) / 2, pedestal_size = _pedestal_max - _pedestal_min, pedestal_height = _height))
  count == 0 || len(_warnings) == 0 ? _group : echo(str("WARNING: ", str_join(_warnings, " "))) _group;

/**
 * 🗂️ army_tray_layout function
 *
 * Returns object(units, placements) for the smallest tray that holds all groups: the fewest units along X within the largest depth, then the fewest along Y.
 * Each placement is [group index, [x, y], turned], where turned ovals lie along X.
 * Places the largest bases first, each as far to the front as possible, for several numbers of columns and ovals along X or Y, and keeps the shortest result.
 *
 * Parameters:
 *   groups (list): see army_tray_group(), army_tray_tip_group() and army_tray_pedestal_group().
 *   units_y_max (int): largest depth in grid units.
 *
 * Usage:
 *   army_tray_layout([army_tray_group(round_base(25), 9), army_tray_group(oval_base(60, 35.5), 1, 8)], 5).units  // [2, 4]
 */
function army_tray_layout(groups, units_y_max) =
  let(
    _used = [for (i = [0:1:len(groups) - 1]) if (groups[i].count > 0) i],
    _order = [for (i = [0:1:len(_used) - 1]) _used[sortidx([for (g = _used) -groups[g].semi_axes.x * groups[g].semi_axes.y])[i]]],
    _items = [for (g = _order) each repeat(g, groups[g].count)],
    _turns = len([for (g = _used) if (groups[g].semi_axes.x != groups[g].semi_axes.y) g]) > 0 ? [false, true] : [false]
  )
  assert(units_y_max >= KL_ARMY_TRAY_UNITS_Y_MIN, str("units_y_max must be at least ", KL_ARMY_TRAY_UNITS_Y_MIN))
  len(_items) == 0 ? object(units = [1, units_y_max], placements = [])
  : let(
    _variants = [for (turned = _turns) let(_shapes = [for (group = groups) _army_tray_shape(group, turned)])
      [turned, _shapes, [for (a = _shapes)[for (b = _shapes) _army_tray_contact(a, b)]]]],
    _fit = _army_tray_narrowest(_items, _variants, units_y_max, 1)
  )
  assert(!is_undef(_fit), str("These models don't fit a tray of ", KL_ARMY_TRAY_UNITS_X_MAX, "x", units_y_max, " units, split them over several trays"))
  _fit;

// Shape of a group's bases on the tray: [semi_axes, exponent, clearance]
function _army_tray_shape(group, turned) = [turned ? [group.semi_axes.y, group.semi_axes.x] : group.semi_axes, group.exponent, group.clearance];

// Outline point of a superellipse whose normal has this angle, 0 to 90 degrees
function _army_tray_outline_point(semi_axes, exponent, angle) =
  let(
    _dual = exponent / (exponent - 1),
    _reach = [semi_axes.x * cos(angle), semi_axes.y * sin(angle)],
    _support = (_reach.x ^ _dual + _reach.y ^ _dual) ^ (1 / _dual)
  )
  [for (axis = [0, 1]) semi_axes[axis] * (_reach[axis] / _support) ^ (_dual - 1)];

// How close two shapes may come: a lookup() table from the distance of their centers along X to the smallest one along Y
function _army_tray_contact(a, b) =
  [for (angle = [90:-1:0]) let(_point = _army_tray_outline_point(a[0], a[1], angle) + _army_tray_outline_point(b[0], b[1], angle) + max(a[2], b[2]) * [cos(angle), sin(angle)])
    [_point.x, angle == 0 ? 0 : _point.y]];

// Smallest distance from the tray's side and end to a base's center
function _army_tray_side_inset(shape) = shape[0].x + max(shape[2], KL_ARMY_TRAY_RECESS_CLEARANCE + KL_ARMY_TRAY_RECESS_WALL);

function _army_tray_end_inset(shape) = shape[0].y + max(shape[2] + KL_ARMY_TRAY_WALL_STRENGTH, KL_ARMY_TRAY_END_MIN);

function _army_tray_narrowest(items, variants, units_y_max, units_x) =
  units_x > KL_ARMY_TRAY_UNITS_X_MAX ? undef
  : let(
    _width = army_tray_size([units_x, 1]).x,
    _depth_max = army_tray_size([1, units_y_max]).y,
    _smallest = min([for (variant = variants, item = items) _army_tray_side_inset(variant[1][item])]),
    _columns_max = max(1, 2 * floor(_width / (2 * _smallest)) + 1),
    _results = [for (variant = variants) if (max([for (item = items) _army_tray_side_inset(variant[1][item])]) <= _width / 2 + KL_EPSILON)
      for (columns = [1:_columns_max]) let(_placed = _army_tray_place(items, variant[1], _army_tray_columns(items, variant, _width, columns), _depth_max)) if (!is_undef(_placed))
      [max([for (place = _placed) place[1].y + _army_tray_end_inset(variant[1][place[0]])]), _placed, variant]],
    _best = len(_results) == 0 ? undef : _results[min_index([for (result = _results) result[0]])]
  )
  is_undef(_best) ? _army_tray_narrowest(items, variants, units_y_max, units_x + 1)
  : let(
    _units = [units_x, max(KL_ARMY_TRAY_UNITS_Y_MIN, ceil((_best[0] + BINBASE_SUBTRACTOR - KL_EPSILON) / GRIDFINITY_BASE_UNIT))],
    _depth = army_tray_size(_units).y,
    _shapes = _best[2][1],
    // a single row moves to the middle as one, otherwise the bases spread over the whole depth
    _rows = max([for (place = _best[1]) place[1].y - _army_tray_end_inset(_shapes[place[0]])]) > KL_EPSILON,
    _spare = (_depth - _best[0]) / 2,
    _shift = _rows ? min(KL_ARMY_TRAY_END_SPARE, _spare) : _spare,
    _stretch = _rows ? min([for (place = _best[1])(_depth - _army_tray_end_inset(_shapes[place[0]]) - 2 * _shift) / place[1].y]) : 1
  )
  object(units = _units, placements = [for (place = _best[1]) let(_oval = _shapes[place[0]][0].x != _shapes[place[0]][0].y)
    [place[0], [place[1].x, place[1].y * _stretch + _shift - _depth / 2], _oval && _best[2][0]]]);

// Evenly spaced columns for every shape as [x positions, reaches], where reaches[other shape][column][other column] is how far along Y a base there keeps this one away, 0 when it doesn't
function _army_tray_columns(items, variant, width, columns) =
  let(_xs = [for (i = idx(variant[1])) in_list(i, items) ? let(_room = max(0, width / 2 - _army_tray_side_inset(variant[1][i]))) columns == 1 ? [0] : [for (c = [0:columns - 1]) _room * (2 * c / (columns - 1) - 1)] : []])
  [for (i = idx(_xs))[_xs[i], [for (j = idx(_xs)) let(_table = variant[2][i][j])
    [for (x = _xs[i])[for (other = _xs[j]) let(_distance = abs(x - other)) _distance < last(_table).x - KL_EPSILON ? lookup(_distance, _table) : 0]]]]];

// Puts one item after the other at the frontmost free spot of its columns; undef when one ends behind depth_max
function _army_tray_place(items, shapes, columns, depth_max, placed = []) =
  len(placed) == len(items) ? [for (place = placed)[place[0], [columns[place[0]][0][place[1]], place[2]]]]
  : let(
    _item = items[len(placed)],
    _start = _army_tray_end_inset(shapes[_item]),
    _reaches = columns[_item][1],
    _ys = [for (c = idx(columns[_item][0])) _army_tray_free([for (place = placed) let(_reach = _reaches[place[0]][c][place[1]]) if (_reach > 0)[place[2] - _reach, place[2] + _reach]], _start)],
    _column = min_index(_ys)
  )
  _ys[_column] + _start > depth_max + KL_EPSILON ? undef
  : _army_tray_place(items, shapes, columns, depth_max, concat(placed, [[_item, _column, _ys[_column]]]));

// First y from start on outside of all blocked ranges
function _army_tray_free(blocked, start) =
  let(_ends = [for (range = blocked) if (range[0] < start - KL_EPSILON / 10 && range[1] > start + KL_EPSILON / 10) range[1]])
  len(_ends) == 0 ? start : _army_tray_free(blocked, max(_ends));

/**
 * 📐 army_tray_height function
 *
 * Returns the height of tray and handle in Gridfinity units of 7mm. A crate needs at least as many.
 *
 * Usage:
 *   army_tray_height(50)  // 14
 */
function army_tray_height(model_height, height_clearance = KL_ARMY_TRAY_HEIGHT_CLEARANCE) =
  ceil((BB_HEIGHT + KL_ARMY_TRAY_DECK + KL_ARMY_TRAY_MAGNET_DEPTH + model_height + height_clearance + KL_ARMY_TRAY_SOCKET_SIZE) / KL_GRIDFINITY_HEIGHT_UNIT);

/**
 * 📏 army_tray_wall_height function
 *
 * Returns the height of a wall in mm, it stands on the tray's deck.
 */
function army_tray_wall_height(units_z) = units_z * KL_GRIDFINITY_HEIGHT_UNIT - BB_HEIGHT - KL_ARMY_TRAY_DECK;

/**
 * 📏 army_tray_support_units function
 *
 * Returns the length of the HomeRacker support that fits between the end walls, in units of 15mm.
 *
 * Usage:
 *   army_tray_support_units(5)  // 13
 */
function army_tray_support_units(units_y) = floor(_army_tray_inside(units_y) / BASE_UNIT);

function _army_tray_inside(units_y) = army_tray_size([1, units_y]).y - 2 * KL_ARMY_TRAY_WALL_STRENGTH;

/**
 * 📍 army_tray_handle_holes function
 *
 * Returns the handle holes for the lock pins in the front and the back wall, as indices of KL_ARMY_TRAY_HANDLE_HOLES.
 *
 * Usage:
 *   army_tray_handle_holes(7)  // [0, 2]
 */
function army_tray_handle_holes(units_y) =
  KL_ARMY_TRAY_HANDLE_PAIRS[floor((_army_tray_inside(units_y) - army_tray_support_units(units_y) * BASE_UNIT) / KL_ARMY_TRAY_HANDLE_STEP)];

/**
 * 📍 army_tray_wall_pins function
 *
 * Returns [x, side] for each lock pin of a wall seen from outside: its center and the side its grip points to, 1 for right.
 * Two pins don't fit side by side on a tray of one unit, there it sits in the middle.
 *
 * Usage:
 *   army_tray_wall_pins(1)  // [[0, 1]]
 */
function army_tray_wall_pins(units_x) =
  units_x == 1 ? [[0, 1]] : [for (side = [-1, 1])[side * (army_tray_size([units_x, 1]).x / 2 - KL_ARMY_TRAY_PIN_INSET), side]];

/**
 * 🧲 army_tray_magnet_positions function
 *
 * Returns the magnet pockets for a base. Round bases with several magnets get twice as many, so they can turn in smaller steps.
 */
function army_tray_magnet_positions(base) =
  base.shape == "oval" ? [for (position = oval_base_magnet_positions(base.inner_length, base.inner_width, base.default_magnet_count,
    listed_positions = base.magnet_positions, inner_nub_diameter = base.inner_nub_diameter))[position.y, position.x]]
  : let(
    _layout = magnet_layout(base.inner_diameter, base.default_magnet_count, inner_nub_diameter = base.inner_nub_diameter),
    _spacing = KL_BASE_INSERT_MAGNET_DIAMETER + KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE + KL_BASE_INSERT_MIN_WALL,
    _double = _layout[0] > 1 && 2 * _layout[1] * sin(90 / _layout[0]) >= _spacing
  )
  magnet_positions(_layout[0] * (_double ? 2 : 1), _layout[1]);

// Outline of a base with something added on all sides
function _army_tray_base_path(group, turned, extra) = superellipse(_army_tray_shape(group, turned)[0] + [extra, extra], group.exponent);

// Magnet pockets in the four corners of a grid of feet
module _army_tray_grid_magnets(units) {
  grid_copies(n = 2, spacing = add_scalar(units * GRIDFINITY_BASE_UNIT, KL_GRIDFINITY_MAGNET_HOLE_SPACING - GRIDFINITY_BASE_UNIT))
    down(KL_EPSILON) cyl(d = KL_GRIDFINITY_MAGNET_HOLE_DIAMETER, h = KL_ARMY_TRAY_GRID_MAGNET_DEPTH + KL_EPSILON, anchor = BOTTOM);
}

// Height of a tray with its surface this far above the feet, up to its tallest tip or pedestal
function _army_tray_body_height(floor, groups, placements) =
  BB_HEIGHT + max([floor, KL_ARMY_TRAY_DECK + KL_ARMY_TRAY_ANCHOR_HEIGHT, each [for (place = placements) let(_group = groups[place[0]]) if (!is_undef(_group.mount)) floor + _army_tray_mount_height(_group)]]);

// Everything below and beside a tray's floor: feet with magnet pockets, deck and the blocks for the walls' lock pins
module _army_tray_body(units, grid_magnets, disable_chamfer) {
  assert(in_list(grid_magnets, ["corners", "all", "none"]), "grid_magnets must be corners, all or none");
  _size = army_tray_size(units);
  if (grid_magnets == "all")
    grid_copies(n = units, spacing = GRIDFINITY_BASE_UNIT) difference() {
      binbase_cell();
      _army_tray_grid_magnets([1, 1]);
    }
  else
    difference() {
      binbase(units.x, units.y, anchor = BOTTOM);
      if (grid_magnets == "corners") _army_tray_grid_magnets(units);
    }
  up(BB_HEIGHT - KL_EPSILON) linear_extrude(KL_ARMY_TRAY_DECK + KL_EPSILON) rect(_size, rounding = BB_TOP_PART_ROUNDING);
  for (end = [0, 180], pin = army_tray_wall_pins(units.x)) up(BB_HEIGHT + KL_ARMY_TRAY_DECK - KL_EPSILON) zrot(end)
    translate([pin[0], -_size.y / 2 + KL_ARMY_TRAY_WALL_STRENGTH + KL_ARMY_TRAY_WALL_GAP, 0]) _army_tray_anchor(disable_chamfer);
}

// Floor between the walls, its top this far above the feet. Takes BOSL2 children.
module _army_tray_floor(units, floor, disable_chamfer) {
  _size = army_tray_size(units);
  up(BB_HEIGHT - KL_EPSILON)
    kl_cuboid([_size.x, _size.y - 2 * KL_ARMY_TRAY_ANCHOR_DEPTH, floor + KL_EPSILON], rounding = KL_ARMY_TRAY_EDGE_ROUNDING, chamfer = disable_chamfer ? 0 : KL_ARMY_TRAY_FLOOR_CHAMFER, chamfer_edges = [TOP], anchor = BOTTOM)
      children();
}

/**
 * 🧲 army_tray module
 *
 * BOSL2 attachable. The tray itself, printed feet down.
 *
 * Parameters:
 *   groups (list): see army_tray_group(), army_tray_tip_group() and army_tray_pedestal_group().
 *   layout (object): from army_tray_layout() for the same groups.
 *   recess_depth (number, default=1.6): how deep a base sinks in.
 *   grid_magnets (string, default="corners"): "corners", "all" or "none", pockets for 6x2mm magnets in the feet.
 *
 * Usage:
 *   groups = [army_tray_group(round_base(25), 9)];
 *   army_tray(groups, army_tray_layout(groups, 5));
 */
module army_tray(groups, layout, recess_depth = KL_ARMY_TRAY_RECESS_DEPTH, grid_magnets = "corners",
  debug_colors = false, disable_chamfer = false, anchor = CENTER, spin = 0, orient = UP) {
  _size = army_tray_size(layout.units);
  _floor = KL_ARMY_TRAY_DECK + KL_ARMY_TRAY_MAGNET_DEPTH + recess_depth;
  _height = _army_tray_body_height(_floor, groups, layout.placements);
  _chamfer = disable_chamfer ? 0 : KL_ARMY_TRAY_FLOOR_CHAMFER;

  attachable(anchor, spin, orient, size = [_size.x, _size.y, _height]) {
    down(_height / 2) color(debug_colors ? HR_BLUE : KL_ARMY_TRAY_PRIMARY_COLOR) {
      _army_tray_body(layout.units, grid_magnets, disable_chamfer);
      difference() {
        _army_tray_floor(layout.units, _floor, disable_chamfer);
        for (place = layout.placements) let(_group = groups[place[0]]) if (is_undef(_group.mount)) translate([place[1].x, place[1].y, BB_HEIGHT + _floor]) {
          down(recess_depth) linear_extrude(recess_depth + 1) polygon(_army_tray_base_path(_group, place[2], KL_ARMY_TRAY_RECESS_CLEARANCE));
          if (_chamfer > 0) hull() {
            down(_chamfer) linear_extrude(KL_EPSILON) polygon(_army_tray_base_path(_group, place[2], KL_ARMY_TRAY_RECESS_CLEARANCE));
            linear_extrude(KL_EPSILON) polygon(_army_tray_base_path(_group, place[2], KL_ARMY_TRAY_RECESS_CLEARANCE + _chamfer));
          }
          for (magnet = army_tray_magnet_positions(_group.base)) translate(place[2] ? [magnet.y, magnet.x, 0] : [magnet.x, magnet.y, 0])
            down(recess_depth) _army_tray_magnet_pocket();
        }
        up(BB_HEIGHT + _floor) _army_tray_mount_pockets(groups, layout.placements);
      }
      up(BB_HEIGHT + _floor) _army_tray_mounts(groups, layout.placements, disable_chamfer);
    }
    children();
  }
}

/**
 * 👻 army_tray_ghosts module
 *
 * Shows every base and weapon of a tray as a transparent block with its outline, without their real heights. The tray stands on z = 0.
 * For the preview only, full renders and exports leave it out. Draw it after everything else, so the tray shines through.
 *
 * Parameters:
 *   groups (list), layout (object), recess_depth (number): as for army_tray().
 */
module army_tray_ghosts(groups, layout, recess_depth = KL_ARMY_TRAY_RECESS_DEPTH) {
  _floor = BB_HEIGHT + KL_ARMY_TRAY_DECK + KL_ARMY_TRAY_MAGNET_DEPTH + recess_depth;
  if ($preview) for (place = layout.placements) let(_group = groups[place[0]])
    translate([place[1].x, place[1].y, _floor - (is_undef(_group.mount) ? recess_depth : 0)]) zrot(place[2] ? 90 : 0) _army_tray_ghost(_group);
}

/**
 * 🧪 army_tray_weapon_test module
 *
 * BOSL2 attachable. One tip or pedestal on a plate with the weapon's outline, to try the fit before printing a tray. With the right measurements the weapon stays within the plate.
 *
 * Parameters:
 *   group (object): from army_tray_tip_group() or army_tray_pedestal_group().
 *
 * Usage:
 *   army_tray_weapon_test(army_tray_tip_group(14, 1));
 */
module army_tray_weapon_test(group, debug_colors = false, disable_chamfer = false, anchor = CENTER, spin = 0, orient = UP) {
  _height = KL_ARMY_TRAY_TEST_PLATE + _army_tray_mount_height(group);
  _place = [0, [0, 0], false];
  attachable(anchor, spin, orient, size = [2 * group.semi_axes.x, 2 * group.semi_axes.y, _height]) {
    down(_height / 2) {
      color(debug_colors ? HR_BLUE : KL_ARMY_TRAY_PRIMARY_COLOR) {
        difference() {
          linear_extrude(KL_ARMY_TRAY_TEST_PLATE) if (group.mount == "tip") circle(group.semi_axes.x);
          else rect(2 * group.semi_axes);
          up(KL_ARMY_TRAY_TEST_PLATE) _army_tray_mount_pockets([group], [_place]);
        }
        up(KL_ARMY_TRAY_TEST_PLATE) _army_tray_mounts([group], [_place], disable_chamfer);
      }
      if ($preview) up(KL_ARMY_TRAY_TEST_PLATE) _army_tray_ghost(group);
    }
    children();
  }
}

// Block in place of one base or weapon, standing where it stands on a tray's floor at z = 0
module _army_tray_ghost(group) {
  _weapon = !is_undef(group.mount);
  _top = _weapon ? _army_tray_mount_height(group) + KL_ARMY_TRAY_GHOST_WEAPON_HEIGHT : KL_ARMY_TRAY_GHOST_BASE_HEIGHT;
  // a tip reaches into its weapon with most of the neck
  _bottom = group.mount == "tip" ? KL_ARMY_TRAY_TIP_FOOT + group.neck_length * (1 - KL_ARMY_TRAY_GHOST_TIP_REACH) : _weapon ? _army_tray_mount_height(group) : 0;
  color(group.mount == "tip" ? KL_MARTIAN_RED : _weapon ? KL_PRAETORIAN_GOLD : KL_IVORY_WHITE, KL_ARMY_TRAY_GHOST_ALPHA)
    up(_bottom + KL_ARMY_TRAY_GHOST_LIFT) linear_extrude(_top - _bottom) polygon(_army_tray_base_path(group, false, 0));
}

function _army_tray_mount_height(group) = group.mount == "tip" ? army_tray_tip_height(group.neck_length) : group.pedestal_height;

// Tips and pedestals of all weapons, standing on the floor at z = 0. The floor needs _army_tray_mount_pockets() cut out.
module _army_tray_mounts(groups, placements, disable_chamfer = false) {
  for (place = placements) let(_group = groups[place[0]]) if (!is_undef(_group.mount)) translate(place[1]) zrot(place[2] ? 90 : 0) {
    if (_group.mount == "tip") _army_tray_tip(_group.magnet, _group.neck_length);
    else if (_group.pedestal_height > 0) difference() {
      translate(_group.pedestal_position) down(KL_EPSILON) kl_cuboid([_group.pedestal_size.x, _group.pedestal_size.y, _group.pedestal_height + KL_EPSILON], rounding = KL_ARMY_TRAY_EDGE_ROUNDING,
        chamfer = disable_chamfer ? 0 : min(KL_PRINTING_LAYER_HEIGHT, _group.pedestal_height / 2), chamfer_edges = [TOP], anchor = BOTTOM);
      _army_tray_pedestal_pocket(_group);
    }
  }
}

// Magnet pockets of all pedestals, for pedestals lower than their pocket they reach into the floor
module _army_tray_mount_pockets(groups, placements) {
  for (place = placements) let(_group = groups[place[0]]) if (_group.mount == "pedestal") translate(place[1]) zrot(place[2] ? 90 : 0) _army_tray_pedestal_pocket(_group);
}

module _army_tray_pedestal_pocket(group) {
  translate([group.magnet_position.x, group.magnet_position.y, group.pedestal_height]) _army_tray_magnet_pocket(group.magnet);
}

// Pocket for a magnet, its opening at z = 0
module _army_tray_magnet_pocket(magnet = [KL_BASE_INSERT_MAGNET_DIAMETER, KL_BASE_INSERT_MAGNET_HEIGHT]) {
  _depth = magnet[1] + KL_PRINTING_LAYER_HEIGHT;
  down(_depth) cyl(d = magnet[0] + KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE, h = _depth + KL_EPSILON, anchor = BOTTOM);
}

/**
 * 📏 army_tray_tip_height function
 *
 * Returns the height of a tip above the tray's floor, without the magnet that stands half proud.
 *
 * Usage:
 *   army_tray_tip_height(8)  // 10.8
 */
function army_tray_tip_height(neck_length) = KL_ARMY_TRAY_TIP_FOOT + neck_length + KL_PAINTING_HANDLE_FINE_TIP_NECK_RIM - KL_PAINTING_HANDLE_FINE_TIP_TIP_RIM;

// Neck and tip of the painting handle's fine tip on a foot, standing on z = 0
module _army_tray_tip(magnet, neck_length) {
  _height = army_tray_tip_height(neck_length);
  _neck = painting_handle_fine_tip_radius(magnet[0]);
  _hole = (magnet[0] + KL_TOLERANCE) / 2;
  _pocket = _height - painting_handle_fine_tip_pocket_depth(magnet[1]);
  rotate_sweep(deduplicate([[0, -KL_EPSILON], [_neck + KL_ARMY_TRAY_TIP_FOOT, -KL_EPSILON], [_neck + KL_ARMY_TRAY_TIP_FOOT, 0], [_neck, KL_ARMY_TRAY_TIP_FOOT], [_neck, KL_ARMY_TRAY_TIP_FOOT + neck_length],
    [_hole + KL_PAINTING_HANDLE_FINE_TIP_TIP_RIM, _height], [_hole, _height], [_hole, _pocket], [0, _pocket]]), closed = true);
}

// Block that takes a lock pin along X
module _army_tray_anchor(disable_chamfer) {
  _front = KL_ARMY_TRAY_WALL_STRENGTH + KL_ARMY_TRAY_WALL_GAP;
  difference() {
    kl_cuboid([BASE_UNIT, KL_ARMY_TRAY_ANCHOR_DEPTH - _front, KL_ARMY_TRAY_ANCHOR_HEIGHT + KL_EPSILON], rounding = KL_ARMY_TRAY_EDGE_ROUNDING,
      chamfer = disable_chamfer ? 0 : KL_BASE_CHAMFER, chamfer_edges = [TOP], anchor = BOTTOM + FRONT);
    translate([0, KL_ARMY_TRAY_PIN_Y - _front, KL_ARMY_TRAY_PIN_Z + KL_EPSILON]) yrot(90) lockpin_hole_support(disable_chamfer = disable_chamfer);
  }
}

// [half width, z] of a wall's right side from bottom to top: narrow around the grips, out to the tray's side at 45 degrees, straight past the models, then in at 45 degrees towards the handle's socket
function _army_tray_wall_side(units_x, height, model_height) =
  let(
    _half = army_tray_size([units_x, 1]).x / 2,
    _socket = KL_ARMY_TRAY_SOCKET_SIZE / 2,
    // a single pin sits in the middle and the wall narrows down to its sleeve
    _grip_depth = units_x == 1 ? _half - _socket : KL_ARMY_TRAY_GRIP_DEPTH,
    _grip_height = units_x == 1 ? KL_ARMY_TRAY_SLEEVE_INSIDE + BASE_STRENGTH : KL_ARMY_TRAY_GRIP_HEIGHT,
    _side_bottom = _grip_height + _grip_depth,
    _side_top = max(height - (_half - _socket), KL_ARMY_TRAY_MAGNET_DEPTH + model_height, _side_bottom + KL_ARMY_TRAY_SIDE_MIN)
  )
  [[_half - _grip_depth, 0], [_half - _grip_depth, _grip_height], [_half, _side_bottom],
    [_half, _side_top], [_half - (height - _side_top), height]];

// Outline of a wall seen from the front with rounded bends, moved in by inset and longer at the bottom by extra
function _army_tray_wall_outline(side, inset, extra) =
  let(
    _right = [[side[0].x, -extra - inset], each select(side, 1, -1)],
    _path = offset(concat(_right, reverse(xflip(_right))), delta = -inset, closed = true),
    _turns = [KL_ARMY_TRAY_EDGE_ROUNDING + extra, KL_ARMY_TRAY_BEND_ROUNDING + inset, KL_ARMY_TRAY_BEND_ROUNDING - inset, KL_ARMY_TRAY_BEND_ROUNDING - inset, KL_ARMY_TRAY_EDGE_ROUNDING]
  )
  round_corners(_path, r = concat(_turns, reverse(_turns)), closed = true);

// Solid within a wall's outline from y = 0 back, chamfered around the front and deeper along the tray's sides
module _army_tray_wall_solid(outline, half_width, depth, chamfer, side_chamfer, end_chamfer = 0) {
  _bounds = pointlist_bounds(outline);
  intersection() {
    mirror([0, 1, 0]) xrot(90) offset_sweep(outline, height = depth, bottom = os_chamfer(chamfer), top = os_chamfer(end_chamfer), steps = 1);
    up(_bounds[0].y - 1) linear_extrude(_bounds[1].y - _bounds[0].y + 2)
      polygon([[-half_width, depth + 1], [-half_width, side_chamfer], [-half_width + side_chamfer, 0], [half_width - side_chamfer, 0], [half_width, side_chamfer], [half_width, depth + 1]]);
  }
}

// Opening towards the back with a lead-in, its mouth at y = 0. Reaches down past the bottom by extra.
module _army_tray_opening(depth, height, extra, lead_in) {
  _width = KL_ARMY_TRAY_SOCKET_INSIDE;
  down(extra) cuboid([_width, depth, height + extra], anchor = BOTTOM + BACK);
  if (lead_in > 0) hull() {
    translate([0, -lead_in, -extra]) cuboid([_width, KL_EPSILON, height + extra], anchor = BOTTOM + BACK);
    translate([0, KL_EPSILON, -max(extra, lead_in)]) cuboid([_width + 2 * lead_in, KL_EPSILON, height + max(extra, lead_in) + lead_in], anchor = BOTTOM + BACK);
  }
}

// End of a rib on the inner face of a wall
module _army_tray_stiffener_end() {
  back(KL_ARMY_TRAY_WALL_STRENGTH / 2) cuboid([KL_ARMY_TRAY_STIFFENER, KL_ARMY_TRAY_WALL_STRENGTH / 2 + KL_ARMY_TRAY_STIFFENER, KL_ARMY_TRAY_STIFFENER], anchor = FRONT);
}

// The handle's lock pin holes and their letters, around the middle of the socket
module _army_tray_handle_cuts(disable_chamfer) {
  _surface = KL_ARMY_TRAY_SOCKET_SIZE / 2 - KL_ARMY_TRAY_TEXT_DEPTH;
  _beside = LOCKPIN_HOLE_SIDE_LENGTH / 2 + LOCKPIN_HOLE_CHAMFER + 0.6 + KL_ARMY_TRAY_LETTER_SIZE / 2;
  for (i = idx(KL_ARMY_TRAY_HANDLE_HOLES)) back(KL_ARMY_TRAY_HANDLE_Y + i * KL_ARMY_TRAY_HANDLE_STEP) {
    yrot(i == 1 ? 0 : 90) lockpin_hole(depth = KL_ARMY_TRAY_SOCKET_SIZE, chamfer_top = !disable_chamfer, chamfer_bottom = !disable_chamfer);
    // B on the underside, where its pin goes in
    if (i == 1) xrot(180) translate([_beside, 0, _surface]) _army_tray_letter(KL_ARMY_TRAY_HANDLE_HOLES[i]);
    else for (side = [-90, 90]) up(_beside) rot([90, 0, side]) up(_surface) _army_tray_letter(KL_ARMY_TRAY_HANDLE_HOLES[i]);
  }
}

module _army_tray_letter(letter) {
  linear_extrude(KL_ARMY_TRAY_TEXT_DEPTH + KL_EPSILON) text(letter, size = KL_ARMY_TRAY_LETTER_SIZE, font = KL_ARMY_TRAY_FONT, halign = "center", valign = "center", $fn = KL_ARMY_TRAY_TEXT_FN);
}

// Names the height units, tells walls apart in storage
function _army_tray_height_mark(units_z) = str("H", units_z);

// Recessed in the outer face, its middle at z = 0
module _army_tray_outer_text(text, size, halign = "center") {
  back(KL_ARMY_TRAY_TEXT_DEPTH) xrot(90) linear_extrude(KL_ARMY_TRAY_TEXT_DEPTH + KL_EPSILON)
    text(text, size = size, font = KL_ARMY_TRAY_FONT, halign = halign, valign = "center", $fn = KL_ARMY_TRAY_TEXT_FN);
}

// Recessed in the outer face, its middle at z = 0. One row per tray depth: Gridfinity units, HomeRacker support units and the holes for the handle's two lock pins
module _army_tray_hole_table() {
  _rows = concat([["GF", "HR", "PINS"]], [for (depth = [KL_ARMY_TRAY_UNITS_Y_MIN:KL_ARMY_TRAY_TABLE_DEPTH_MAX])
    [str(depth), str(army_tray_support_units(depth)), str_join([for (hole = army_tray_handle_holes(depth)) KL_ARMY_TRAY_HANDLE_HOLES[hole]], "+")]]);
  _pitch = KL_ARMY_TRAY_TABLE_SIZE.y / len(_rows);
  _columns = [[-KL_ARMY_TRAY_TABLE_SIZE.x / 2, "left"], [-KL_ARMY_TRAY_TABLE_SIZE.x / 12, "center"], [KL_ARMY_TRAY_TABLE_SIZE.x / 2, "right"]];
  for (row = idx(_rows), column = idx(_columns))
    translate([_columns[column][0], 0, ((len(_rows) - 1) / 2 - row) * _pitch])
      _army_tray_outer_text(_rows[row][column], KL_ARMY_TRAY_TABLE_TEXT_SIZE, _columns[column][1]);
}

/**
 * 🧱 army_tray_wall module
 *
 * BOSL2 attachable. One end wall, standing upright with its outer face to the front; print it lying on that face.
 * It reaches around the tray's corners, is pinned to the tray and holds the end of the handle at its top.
 *
 * Parameters:
 *   units_x (int): grid units of the tray along X. The wall fits every depth, see army_tray_handle_holes().
 *   units_z (int): height units of tray and handle, see army_tray_height().
 *   model_height (number): tallest model, the wall slopes in above it.
 *
 * Usage:
 *   army_tray_wall(2, 16, 50);
 */
module army_tray_wall(units_x, units_z, model_height, debug_colors = false, disable_chamfer = false, anchor = CENTER, spin = 0, orient = UP) {
  _width = army_tray_size([units_x, 1]).x;
  _height = army_tray_wall_height(units_z);
  _depth = KL_ARMY_TRAY_SOCKET_DEPTH;
  _side = _army_tray_wall_side(units_x, _height, model_height);
  _half = _width / 2;
  _chamfer = disable_chamfer ? 0 : KL_BASE_CHAMFER;
  _end_chamfer = disable_chamfer ? 0 : KL_ARMY_TRAY_END_CHAMFER;
  _lead_in = disable_chamfer ? 0 : KL_ARMY_TRAY_MOUTH_CHAMFER;
  // the outline's lower end is cut off, which leaves a smaller chamfer on the deck
  _outline = _army_tray_wall_outline(_side, 0, disable_chamfer ? 0 : KL_BASE_CHAMFER - KL_ARMY_TRAY_BOTTOM_CHAMFER);
  _inline = _army_tray_wall_outline(_side, KL_ARMY_TRAY_WALL_STRENGTH, 5);
  _bend = (2 - sqrt(2)) * KL_ARMY_TRAY_WALL_STRENGTH;  // keeps the strength around a chamfer
  _y_edges = [TOP + LEFT, TOP + RIGHT, BOTTOM + LEFT, BOTTOM + RIGHT];
  _table_bottom = units_x == 1 ? _side[2].y : 0;
  _handle_bottom = _height - KL_ARMY_TRAY_SOCKET_SIZE;
  assert(_height >= _side[2].y + max(KL_ARMY_TRAY_SOCKET_SIZE, KL_ARMY_TRAY_SIDE_MIN), str(units_z, " height units leave no room for the handle"));

  attachable(anchor, spin, orient, size = [_width, _depth, _height]) {
    translate([0, -_depth / 2, -_height / 2]) color(debug_colors ? HR_YELLOW : KL_ARMY_TRAY_WALL_COLOR) difference() {
      intersection() {
        _army_tray_wall_solid(_outline, _half, _depth, _chamfer, KL_ARMY_TRAY_WALL_CHAMFER);
        cuboid([_width + 2, 2 * _depth + 2, _height], anchor = BOTTOM);
        union() {
          difference() {
            union() {
              _army_tray_wall_solid(_outline, _half, KL_ARMY_TRAY_HANDLE_RETURN, 0, 0, _end_chamfer);
              intersection() {
                _army_tray_wall_solid(_outline, _half, KL_ARMY_TRAY_WALL_RETURN, 0, 0, _end_chamfer);
                // side view, the returns get lower towards the handle's lock pin
                rot([90, 0, 90]) linear_extrude(_width + 2, center = true) polygon([[-1, -1], [KL_ARMY_TRAY_WALL_RETURN, -1],
                  [KL_ARMY_TRAY_WALL_RETURN, _handle_bottom - KL_ARMY_TRAY_WALL_RETURN + KL_ARMY_TRAY_HANDLE_RETURN], [KL_ARMY_TRAY_HANDLE_RETURN, _handle_bottom], [-1, _handle_bottom]]);
              }
            }
            back(KL_ARMY_TRAY_WALL_STRENGTH)
              _army_tray_wall_solid(_inline, _half - KL_ARMY_TRAY_WALL_STRENGTH, _depth, max(_chamfer - _bend, 0), KL_ARMY_TRAY_WALL_CHAMFER - _bend);
          }
          for (pin = army_tray_wall_pins(units_x)) right(pin[0])
            kl_cuboid([KL_ARMY_TRAY_SOCKET_SIZE, KL_ARMY_TRAY_WALL_RETURN, KL_ARMY_TRAY_SLEEVE_INSIDE + BASE_STRENGTH], rounding = KL_ARMY_TRAY_EDGE_ROUNDING, rounding_edges = _y_edges,
              chamfer = _end_chamfer, chamfer_edges = [BACK], anchor = BOTTOM + FRONT);
          // from the sleeves through the middle of the slope on the other side, the outline trims them
          for (side = [-1, 1]) hull() {
            translate([side * (_side[0].x - BASE_STRENGTH), 0, KL_ARMY_TRAY_SLEEVE_INSIDE + BASE_STRENGTH / 2]) _army_tray_stiffener_end();
            translate([-side * ((_side[3].x + _side[4].x) / 2 + KL_ARMY_TRAY_STIFFENER), 0, (_side[3].y + _side[4].y) / 2 + KL_ARMY_TRAY_STIFFENER]) _army_tray_stiffener_end();
          }
          up(_height) kl_cuboid([KL_ARMY_TRAY_SOCKET_SIZE, _depth, KL_ARMY_TRAY_SOCKET_SIZE], rounding = KL_ARMY_TRAY_EDGE_ROUNDING, rounding_edges = _y_edges,
            chamfer = _end_chamfer, chamfer_edges = [BACK], anchor = TOP + FRONT);
        }
      }
      for (pin = army_tray_wall_pins(units_x)) right(pin[0]) {
        back(KL_ARMY_TRAY_WALL_RETURN) _army_tray_opening(KL_ARMY_TRAY_WALL_RETURN - KL_ARMY_TRAY_WALL_STRENGTH, KL_ARMY_TRAY_SLEEVE_INSIDE, 1, _lead_in);
        translate([0, KL_ARMY_TRAY_PIN_Y, KL_ARMY_TRAY_PIN_Z]) yrot(90) lockpin_hole(depth = KL_ARMY_TRAY_SOCKET_SIZE, chamfer_top = !disable_chamfer, chamfer_bottom = !disable_chamfer);
      }
      translate([0, _depth, _handle_bottom + BASE_STRENGTH]) {
        _army_tray_opening(_depth - KL_ARMY_TRAY_WALL_STRENGTH, KL_ARMY_TRAY_SOCKET_INSIDE, 0, _lead_in);
      }
      up(_height - KL_ARMY_TRAY_SOCKET_SIZE / 2) _army_tray_handle_cuts(disable_chamfer);
      up(_height - KL_ARMY_TRAY_MARK_Z) _army_tray_outer_text(_army_tray_height_mark(units_z), KL_ARMY_TRAY_MARK_SIZE);
      // in the middle of the straight sides
      if (_side[3].y - _table_bottom >= KL_ARMY_TRAY_TABLE_SIZE.y) up((_table_bottom + _side[3].y) / 2) _army_tray_hole_table();
    }
    children();
  }
}

// Middles of the support's units that lie free between the handle's sockets, along Y
function _army_tray_label_slots(units_y) =
  let(
    _count = army_tray_support_units(units_y),
    _reach = army_tray_size([1, units_y]).y / 2 - KL_ARMY_TRAY_SOCKET_DEPTH - BASE_UNIT / 2
  )
  [for (i = [0:_count - 1]) let(_y = _army_tray_handle_shift(units_y) + (i - (_count - 1) / 2) * BASE_UNIT) if (abs(_y) <= _reach) _y];

/**
 * 🏷️ army_tray_label_units_max function
 *
 * Returns the longest label between the handle's sockets in HomeRacker units.
 *
 * Usage:
 *   army_tray_label_units_max(7)  // 16
 */
function army_tray_label_units_max(units_y) = len(_army_tray_label_slots(units_y));

// Middle of a label along Y, as close to the tray's middle as the support's holes allow
function _army_tray_label_y(units_y, units) =
  let(
    _slots = _army_tray_label_slots(units_y),
    _middles = [for (i = [0:len(_slots) - units])(_slots[i] + _slots[i + units - 1]) / 2]
  )
  _middles[min_index([for (middle = _middles) abs(middle)])];

/**
 * 🖼️ army_tray_frame module
 *
 * BOSL2 attachable. Walls, handle, lock pins and label as they stand on a tray. The tray goes to its BOTTOM.
 *
 * Parameters:
 *   units (list): [x, y] grid units of the tray.
 *   units_z (int): height units of tray and handle, see army_tray_height().
 *   model_height (number): tallest model, the walls slope in above it.
 *   label (object, default=undef): see army_tray_label_fit(), undef leaves the handle bare.
 *
 * Usage:
 *   army_tray_frame([1, 7], 14, 50) position(BOTTOM) army_tray(groups, layout, anchor = BOTTOM);
 */
module army_tray_frame(units, units_z, model_height, label = undef, label_font = KL_FONT_HEADING,
  debug_colors = false, disable_chamfer = false, anchor = CENTER, spin = 0, orient = UP) {
  _size = army_tray_size(units);
  _height = units_z * KL_GRIDFINITY_HEIGHT_UNIT;
  _handle_z = _height - KL_ARMY_TRAY_SOCKET_SIZE / 2;

  attachable(anchor, spin, orient, size = [_size.x, _size.y, _height]) {
    down(_height / 2) {
      for (end = [0, 180]) zrot(end) translate([0, -_size.y / 2, BB_HEIGHT + KL_ARMY_TRAY_DECK])
        army_tray_wall(units.x, units_z, model_height, debug_colors, disable_chamfer, anchor = BOTTOM + FRONT);
      translate([0, _army_tray_handle_shift(units.y), _handle_z]) yrot(90) army_tray_support(units.y, debug_colors, disable_chamfer);
      _army_tray_pins(units, units_z, debug_colors);
      if (!is_undef(label)) translate([0, _army_tray_label_y(units.y, label.units), _handle_z]) {
        army_tray_label(label, label_font, debug_colors, disable_chamfer, anchor = "support");
        color(debug_colors ? HR_GREEN : KL_ARMY_TRAY_PIN_COLOR) for (y = army_tray_label_pins(label.units)) back(y) _army_tray_pin(1, LP_GRIP_NO_GRIP);
      }
    }
    children();
  }
}

/**
 * 📦 army_tray_assembly module
 *
 * BOSL2 attachable. Tray with both walls, handle and lock pins, as it stands in a crate.
 * Takes the arguments of army_tray() and army_tray_frame().
 */
module army_tray_assembly(groups, layout, units_z, model_height, recess_depth = KL_ARMY_TRAY_RECESS_DEPTH, grid_magnets = "corners", label = undef, label_font = KL_FONT_HEADING,
  debug_colors = false, disable_chamfer = false, anchor = CENTER, spin = 0, orient = UP) {
  army_tray_frame(layout.units, units_z, model_height, label, label_font, debug_colors, disable_chamfer, anchor, spin, orient) {
    position(BOTTOM) army_tray(groups, layout, recess_depth, grid_magnets, debug_colors, disable_chamfer, anchor = BOTTOM);
    children();
  }
}

/**
 * 🪵 army_tray_support module
 *
 * BOSL2 attachable. The HomeRacker support for a tray's handle as it prints, its holes upright. Turned by 90 degrees around Y in the handle.
 * Depths that use hole B, which takes its pin from below, get holes in both directions.
 */
module army_tray_support(units_y, debug_colors = false, disable_chamfer = false, anchor = CENTER, spin = 0, orient = UP) {
  support(army_tray_support_units(units_y), x_holes = in_list(1, army_tray_handle_holes(units_y)), debug_colors = debug_colors, disable_chamfer = disable_chamfer, anchor = anchor, spin = spin, orient = orient)
    children();
}

/**
 * 📌 army_tray_pin_types function
 *
 * Returns the grip type of every lock pin a tray needs. Pins in walls and handle have a grip, pins in the label don't.
 *
 * Usage:
 *   army_tray_pin_types([1, 7], label)  // 4 with and 2 without a grip
 */
function army_tray_pin_types(units, label = undef) = [
  each repeat(LP_GRIP_STANDARD, 2 * len(army_tray_wall_pins(units.x)) + 2),
  if (!is_undef(label)) each repeat(LP_GRIP_NO_GRIP, len(army_tray_label_pins(label.units)))
];

/**
 * 📌 army_tray_print_pins module
 *
 * BOSL2 attachable. All lock pins of a tray lying flat in two columns, ready to print.
 */
module army_tray_print_pins(units, label = undef, debug_colors = false, anchor = CENTER, spin = 0, orient = UP) {
  _types = army_tray_pin_types(units, label);
  _rows = ceil(len(_types) / 2);
  attachable(anchor, spin, orient, size = [KL_ARMY_TRAY_PRINT_PIN_SPACING.x * 2, KL_ARMY_TRAY_PRINT_PIN_SPACING.y * _rows, LOCKPIN_HOLE_SIDE_LENGTH - KL_TOLERANCE]) {
    color(debug_colors ? HR_GREEN : KL_ARMY_TRAY_PIN_COLOR) for (i = idx(_types))
      translate([(i % 2 - 0.5) * KL_ARMY_TRAY_PRINT_PIN_SPACING.x, ((_rows - 1) / 2 - floor(i / 2)) * KL_ARMY_TRAY_PRINT_PIN_SPACING.y, 0]) lockpin(_types[i]);
    children();
  }
}

// How far the handle sits off the middle along Y, its two holes differ
function _army_tray_handle_shift(units_y) = let(_holes = army_tray_handle_holes(units_y))(_holes[0] - _holes[1]) * KL_ARMY_TRAY_HANDLE_STEP / 2;

// Lock pins in walls and handle
module _army_tray_pins(units, units_z, debug_colors = false) {
  _size = army_tray_size(units);
  _handle_z = units_z * KL_GRIDFINITY_HEIGHT_UNIT - KL_ARMY_TRAY_SOCKET_SIZE / 2;
  color(debug_colors ? HR_GREEN : KL_ARMY_TRAY_PIN_COLOR) for (end = [0, 180]) zrot(end) {
    for (pin = army_tray_wall_pins(units.x))
      translate([pin[0], -_size.y / 2 + KL_ARMY_TRAY_PIN_Y, BB_HEIGHT + KL_ARMY_TRAY_DECK + KL_ARMY_TRAY_PIN_Z]) _army_tray_pin(pin[1]);
    let(_hole = army_tray_handle_holes(units.y)[end / 180])
      translate([0, -_size.y / 2 + KL_ARMY_TRAY_HANDLE_Y + _hole * KL_ARMY_TRAY_HANDLE_STEP, _handle_z])
        // the upright pin goes in from below, so nothing stands above the tray's height
        if (_hole == 1) xrot(-90) lockpin();
        else _army_tray_pin(1);
  }
}

// Lock pin along X with its grip on the given side, standing on edge
module _army_tray_pin(side, grip_type = LP_GRIP_STANDARD) {
  zrot(side > 0 ? -90 : 90) yrot(90) lockpin(grip_type);
}
