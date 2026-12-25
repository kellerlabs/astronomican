// Astronomican - Base Insert
//
// This file is part of Astronomican by KellerLab.
// It contains the base_insert module: a round magnet insert glued into the hollow underside of a miniature base.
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
include <../../essentials/lib/constants.scad>

KL_BASE_INSERT_PRIMARY_COLOR = KL_SCORCHED_EARTH;
KL_BASE_INSERT_MAGNET_DIAMETER = 6;
KL_BASE_INSERT_MAGNET_HEIGHT = 2;
KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE = 0.5;                     // 6.5mm hole fits 6x2mm disc magnets
KL_BASE_INSERT_MAGNET_RING_FRACTION = 2 / 3;                    // of the measured inner radius; mating parts rely on it
KL_BASE_INSERT_FLOOR_THICKNESS = KL_PRINTING_LAYER_HEIGHT * 2;  // sets the pull force toward the tray
KL_BASE_INSERT_MIN_WALL = KL_PRINTING_LAYER_WIDTH * 3;
KL_BASE_INSERT_CHAMFER = KL_PRINTING_LAYER_HEIGHT * 2;
KL_BASE_INSERT_MARKING_WIDTH = 1;
KL_BASE_INSERT_MARKING_GAP = 1;  // keeps the grooves off the floor that holds the magnets
KL_BASE_INSERT_MARKING_DEPTH = KL_PRINTING_LAYER_HEIGHT * 2;
KL_BASE_INSERT_NUB_CLEARANCE = KL_TOLERANCE;
KL_BASE_INSERT_GRID_CLEARANCE = KL_TOLERANCE;
KL_BASE_INSERT_MARK_CLEARANCE = KL_TOLERANCE;
KL_BASE_INSERT_MARK_RECESS_DEPTH = KL_PRINTING_LAYER_HEIGHT * 2;  // moulded marks in the hollow, some stand slightly proud
KL_BASE_INSERT_OVAL_SHAPE_EXPONENT = 2;                           // a true ellipse; higher values fill the shoulders toward a rounded rectangle
KL_BASE_INSERT_LABEL_SIZE = 5;
KL_BASE_INSERT_LABEL_DEPTH = KL_PRINTING_LAYER_HEIGHT * 2;  // around and above the nub some bases carry inside their hollow
KL_BASES = import("../../../data/bases.json");
KL_MATERIALS = import("../../../data/materials.json");

/**
 * 🔎 material_shrink function
 *
 * Returns the fraction the named material in materials.json shrinks by; "none" shrinks by 0.
 *
 * Usage:
 *   material_shrink("Bambu TPU for AMS (68D)")  // 0.01
 */
function material_shrink(name) =
  name == "none" ? 0 :
  let(_matches = [for (material = KL_MATERIALS.materials) if (material.name == name) material])
  assert(len(_matches) == 1, str("No material named ", name, " in data/materials.json"))
  _matches[0].shrink;

/**
 * 🔎 round_base function
 *
 * Returns the bases.json entry of the round base with the given nominal diameter.
 * Its inner_diameter, inner_opening_diameter and inner_height are undef until measured.
 *
 * Parameters:
 *   diameter (number): nominal base diameter in mm, as listed in the base size guide.
 *
 * Usage:
 *   round_base(32).inner_diameter
 */
function round_base(diameter) =
  let(_matches = [for (base = KL_BASES.bases) if (base.shape == "round" && base.diameter == diameter) base])
  assert(len(_matches) == 1, str("No round base with diameter ", diameter, " in data/bases.json"))
  _matches[0];

/**
 * 🔎 oval_base function
 *
 * Returns the bases.json entry of the oval base with the given nominal length and width.
 *
 * Parameters:
 *   length (number): nominal base length in mm.
 *   width (number): nominal base width in mm.
 *
 * Usage:
 *   oval_base(60, 35.5).inner_length
 */
function oval_base(length, width) =
  let(_matches = [for (base = KL_BASES.bases) if (base.shape == "oval" && base.length == length && base.width == width) base])
  assert(len(_matches) == 1, str("No oval base of ", length, "x", width, " in data/bases.json"))
  _matches[0];

/**
 * 🏷️ base_name function
 *
 * Returns the Customizer name of a bases.json entry: the diameter for round bases, length x width for ovals.
 *
 * Usage:
 *   base_name(oval_base(60, 35.5))  // "60x35.5"
 */
function base_name(base) = base.shape == "round" ? str(base.diameter) : str(base.length, "x", base.width);

/**
 * 🔎 base_by_name function
 *
 * Returns the bases.json entry with the given Customizer name, as base_name() spells it.
 *
 * Usage:
 *   base_by_name("60x35.5").shape  // "oval"
 */
function base_by_name(name) =
  let(_matches = [for (base = KL_BASES.bases) if (base_name(base) == name) base])
  assert(len(_matches) == 1, str("No base named ", name, " in data/bases.json"))
  _matches[0];

/**
 * 🔢 max_magnets_on_ring function
 *
 * Returns how many pockets fit on a ring, 1 for a single centred pocket, 0 if none fits.
 *
 * Parameters:
 *   ring_radius (number): radius of the ring the pockets sit on; negative when even a centred pocket doesn't fit.
 *   pocket_spacing (number): minimum distance between pocket centres, chamfered pocket mouth plus wall.
 *
 * Usage:
 *   max_magnets_on_ring(5.34, 8.5)  // 3
 */
function max_magnets_on_ring(ring_radius, pocket_spacing) =
  ring_radius < 0 ? 0
  : pocket_spacing > 2 * ring_radius ? 1
  : floor(180 / asin(pocket_spacing / (2 * ring_radius)));

// Largest ring radius whose pockets keep the minimum wall to the chamfered edge
function _magnet_max_ring_radius(inner_diameter, magnet_diameter) =
  (inner_diameter - KL_TOLERANCE) / 2 - (magnet_diameter + KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE) / 2 - 2 * KL_BASE_INSERT_CHAMFER - KL_BASE_INSERT_MIN_WALL;

// Ring radius before a nub widens it: the explicit radius, else ring_fraction of the inner radius capped by the wall
function _magnet_ring_radius(inner_diameter, magnet_diameter, magnet_ring_radius, ring_fraction) =
  is_undef(magnet_ring_radius) ? min(ring_fraction * inner_diameter / 2, _magnet_max_ring_radius(inner_diameter, magnet_diameter)) : magnet_ring_radius;

/**
 * 🧲 magnet_layout function
 *
 * Returns [magnet_count, ring_radius] for a base hollow: the shared magnet interface of inserts and every mating part.
 * Depends only on the measured inner diameter and the magnets, never on print tuning, so glued inserts keep matching.
 * The ring sits at ring_fraction of the inner radius, capped where the wall to the chamfered edge gets thinner than the minimum.
 * magnet_count drops to what fits on the ring; one magnet sits centred.
 * A nub moves a single magnet onto a ring of two and widens a ring that sits on it.
 *
 * Parameters:
 *   inner_diameter (number): measured inner diameter of the base hollow, smallest value of the tapered wall.
 *   magnet_count (int): requested number of magnets.
 *   magnet_diameter (number, default=6): magnet diameter.
 *   magnet_ring_radius (number, default=undef): explicit ring radius; every mating part needs the same value.
 *   ring_fraction (number, default=2/3): ring radius as a fraction of the inner radius.
 *   inner_nub_diameter (number, default=undef): diameter of a nub in the hollow's centre; undef for none.
 *
 * Usage:
 *   magnet_layout(59.85, 3)  // [3, 19.95]
 *   magnet_layout(74.1, 1, inner_nub_diameter = 6)  // [2, 24.7]
 */
function magnet_layout(inner_diameter, magnet_count, magnet_diameter = KL_BASE_INSERT_MAGNET_DIAMETER,
  magnet_ring_radius = undef, ring_fraction = KL_BASE_INSERT_MAGNET_RING_FRACTION, inner_nub_diameter = undef) =
  let(
    _hole_diameter = magnet_diameter + KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE,
    _nub_clear_radius = is_undef(inner_nub_diameter) ? 0 : inner_nub_diameter / 2 + KL_BASE_INSERT_NUB_CLEARANCE + _hole_diameter / 2,
    _pocket_spacing = _hole_diameter + 2 * KL_BASE_INSERT_CHAMFER + KL_BASE_INSERT_MIN_WALL,  // wall measured between chamfered pocket mouths
    _max_ring_radius = _magnet_max_ring_radius(inner_diameter, magnet_diameter),
    _ring_radius = max(_nub_clear_radius, _magnet_ring_radius(inner_diameter, magnet_diameter, magnet_ring_radius, ring_fraction)),
    _max_count = _max_ring_radius < 0 ? 0 : max_magnets_on_ring(_ring_radius, _pocket_spacing),
    _count = min(is_undef(inner_nub_diameter) || magnet_count != 1 ? magnet_count : 2, _max_count)
  )
  assert(is_num(inner_diameter), "inner_diameter must be a measured number, add it to data/bases.json")
  assert(_count < 2 || _ring_radius <= _max_ring_radius, str("Magnet pockets don't fit on a ", _ring_radius, "mm ring inside a ", inner_diameter, "mm hollow"))
  assert(_count < 2 || 2 * _ring_radius * sin(180 / _count) >= _pocket_spacing, str(_count, " magnets overlap on a ", _ring_radius, "mm ring"))
  [_count, _count == 1 ? 0 : _ring_radius];

/**
 * ⚠️ magnet_layout_nub_warnings module
 *
 * Echoes a warning for each change a nub makes to magnet_layout(): a single magnet moved onto a ring of two, a ring widened off the nub.
 * Takes the same arguments as magnet_layout().
 *
 * Usage:
 *   magnet_layout_nub_warnings(74.1, 1, inner_nub_diameter = 6);
 */
module magnet_layout_nub_warnings(inner_diameter, magnet_count, magnet_diameter = KL_BASE_INSERT_MAGNET_DIAMETER,
  magnet_ring_radius = undef, ring_fraction = KL_BASE_INSERT_MAGNET_RING_FRACTION, inner_nub_diameter = undef) {
  _plain_ring_radius = _magnet_ring_radius(inner_diameter, magnet_diameter, magnet_ring_radius, ring_fraction);
  _layout = magnet_layout(inner_diameter, magnet_count, magnet_diameter, magnet_ring_radius, ring_fraction, inner_nub_diameter);
  if (!is_undef(inner_nub_diameter) && magnet_count == 1 && _layout[0] > 1)
    echo(str("WARNING: a magnet can't sit on the ", inner_nub_diameter, "mm nub, rendering 2 magnets on a ring instead of 1"));
  if (!is_undef(inner_nub_diameter) && _layout[1] > _plain_ring_radius)
    echo(str("WARNING: a ", _plain_ring_radius, "mm magnet ring sits on the nub, widened to ", _layout[1], "mm"));
}

/**
 * 🥚 superellipse function
 *
 * Returns the outline |x/a|^n + |y/b|^n = 1 as a path, starting on the X axis. Exponent 2 gives a true ellipse.
 *
 * Parameters:
 *   semi_axes ([number, number]): semi-length a and semi-width b.
 *   exponent (number, default=2): n; higher values fill the shoulders.
 *
 * Usage:
 *   superellipse([27.3, 15.1], 2.5)
 */
function superellipse(semi_axes, exponent = KL_BASE_INSERT_OVAL_SHAPE_EXPONENT) =
  let(_segments = segs(max(semi_axes)))
  [for (i = [0:_segments - 1]) let(_angle = 360 * i / _segments, _cos = cos(_angle), _sin = sin(_angle))
    [semi_axes.x * sign(_cos) * pow(abs(_cos), 2 / exponent), semi_axes.y * sign(_sin) * pow(abs(_sin), 2 / exponent)]];

/**
 * 📏 superellipse_radius function
 *
 * Returns the distance from the centre to the superellipse |x/a|^n + |y/b|^n = 1 at the given angle.
 *
 * Parameters:
 *   semi_axes ([number, number]): semi-length a and semi-width b.
 *   exponent (number): n; 2 is a true ellipse, INF a rectangle.
 *   angle (number): angle in degrees from the X axis.
 *   corner_rounding (number, default=0): corner radius of a rectangle; other outlines ignore it.
 *
 * Usage:
 *   superellipse_radius([20, 10], 2, 90)  // 10
 */
function superellipse_radius(semi_axes, exponent, angle, corner_rounding = 0) =
  exponent == INF ? _rounded_rect_radius(semi_axes, [abs(cos(angle)), abs(sin(angle))], corner_rounding) :
  1 / pow(pow(abs(cos(angle)) / semi_axes.x, exponent) + pow(abs(sin(angle)) / semi_axes.y, exponent), 1 / exponent);

// Distance from the centre to a rounded rectangle along a direction in the first quadrant, on the corner arc where the sharp corner would lie outside it
function _rounded_rect_radius(semi_axes, direction, corner_rounding) =
  let(
    _sharp = 1 / max(direction.x / semi_axes.x, direction.y / semi_axes.y),
    _arc_center = semi_axes - [corner_rounding, corner_rounding],
    _along = direction * _arc_center
  )
  _sharp * direction.x > _arc_center.x && _sharp * direction.y > _arc_center.y
  ? _along + sqrt(corner_rounding ^ 2 - _arc_center * _arc_center + _along ^ 2) : _sharp;

/**
 * 🧲 oval_magnet_layout function
 *
 * Returns [magnet_count, [semi_length, semi_width]] for an oval hollow: the shared magnet interface of oval inserts and every mating part.
 * Magnets sit on an ellipse at ring_fraction of the inner length and width, each axis capped where the wall gets thinner than the minimum.
 * Two magnets sit on the long axis, four form a cross: any other count, or four that don't fit, falls to the nearest that fits with a warning.
 * An ellipse that puts magnets on each other or on a nub widens until they clear, with a warning.
 * Depends only on the measured inner size and the magnets, never on print tuning.
 *
 * Parameters:
 *   inner_length (number): measured inner length at the deep end of the base hollow.
 *   inner_width (number): measured inner width at the deep end of the base hollow.
 *   magnet_count (int): requested number of magnets; 4 and above give 4, fewer give 2.
 *   magnet_diameter (number, default=6): magnet diameter.
 *   ring_fraction (number, default=2/3): ellipse size as a fraction of the inner length and width.
 *   inner_nub_diameter (number, default=undef): diameter of a nub in the hollow's centre; undef for none.
 *
 * Usage:
 *   oval_magnet_layout(54.62, 30.16, 2)  // [2, [18.21, 9.73]]
 *   oval_magnet_layout(54.62, 30.16, 2, ring_fraction = 0.05, inner_nub_diameter = 5.44)  // [2, [6.17, 6.17]]
 */
function oval_magnet_layout(inner_length, inner_width, magnet_count, magnet_diameter = KL_BASE_INSERT_MAGNET_DIAMETER,
  ring_fraction = KL_BASE_INSERT_MAGNET_RING_FRACTION, inner_nub_diameter = undef) =
  let(
    _hole_diameter = magnet_diameter + KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE,
    _pocket_spacing = _hole_diameter + 2 * KL_BASE_INSERT_CHAMFER + KL_BASE_INSERT_MIN_WALL,
    _edge_margin = _hole_diameter / 2 + 2 * KL_BASE_INSERT_CHAMFER + KL_BASE_INSERT_MIN_WALL,
    _nub_clear_radius = is_undef(inner_nub_diameter) ? 0 : inner_nub_diameter / 2 + KL_BASE_INSERT_NUB_CLEARANCE + _hole_diameter / 2,
    // Magnets on either axis keep clear of each other and of a nub
    _min_semi_axis = max(_pocket_spacing / 2, _nub_clear_radius),
    _requested_semi_axes = ring_fraction * [inner_length, inner_width] / 2,
    _length_cap = (inner_length - KL_TOLERANCE) / 2 - _edge_margin,
    _width_cap = (inner_width - KL_TOLERANCE) / 2 - _edge_margin,
    _two_semi_length = min(max(_requested_semi_axes.x, _min_semi_axis), _length_cap),
    // Neighbours in a cross sit norm([semi_length, semi_width]) apart, so a long axis stretched far enough keeps the width inside its cap
    _four_semi_length = min(max(_two_semi_length, _pocket_spacing / sqrt(2), sqrt(max(0, _pocket_spacing ^ 2 - _width_cap ^ 2))), _length_cap),
    _four_min_semi_width = max(_min_semi_axis, sqrt(max(0, _pocket_spacing ^ 2 - _four_semi_length ^ 2))),
    _count = magnet_count >= 4 && _four_min_semi_width <= _width_cap + 1e-9 ? 4 : 2,
    _semi_length = _count == 4 ? _four_semi_length : _two_semi_length,
    _semi_width = min(max(_requested_semi_axes.y, _count == 4 ? _four_min_semi_width : _min_semi_axis), _width_cap)
  )
  assert(is_num(inner_length) && is_num(inner_width), "inner_length and inner_width must be measured numbers, add them to data/bases.json")
  assert((inner_width - KL_TOLERANCE) / 2 >= _edge_margin, str("Magnet pockets don't fit across a ", inner_width, "mm wide hollow"))
  assert(_semi_length >= _min_semi_axis, str("Two magnets don't fit in a ", inner_length, "mm long hollow", _nub_clear_radius > _pocket_spacing / 2 ? " beside its nub" : ""))
  let(_warning = _count == magnet_count ? undef : echo(str("WARNING: a ", inner_length, "x", inner_width, "mm oval takes 2 magnets on the long axis or 4 in a cross, rendering ", _count, " instead of ", magnet_count)))
  let(_widened = _semi_length > _requested_semi_axes.x || _count == 4 && _semi_width > _requested_semi_axes.y)
  let(_widen_warning = _widened ? echo(str("WARNING: a ", ring_fraction, " ring fraction puts magnets ", _nub_clear_radius > _pocket_spacing / 2 ? "on the nub" : "on each other", ", widened to ", _count == 4 ? str(_semi_length, " by ", _semi_width) : _semi_length, "mm from the centre")) : undef)
  [_count, [_semi_length, _semi_width]];

/**
 * 📍 magnet_positions function
 *
 * Returns the [x, y] centres of the magnets, evenly spread by angle on an ellipse, starting on the X axis.
 * A single magnet sits centred.
 *
 * Parameters:
 *   magnet_count (int): number of magnets.
 *   semi_axes (number or [number, number]): ring radius, or semi-length and semi-width of the ellipse.
 *
 * Usage:
 *   magnet_positions(2, [18.21, 9.73])  // [[18.21, 0], [-18.21, 0]]
 */
function magnet_positions(magnet_count, semi_axes) =
  let(_semi_axes = is_num(semi_axes) ? [semi_axes, semi_axes] : semi_axes)
  magnet_count == 1 ? [[0, 0]] : [for (i = [0:magnet_count - 1]) let(_angle = 360 * i / magnet_count)[_semi_axes.x * cos(_angle), _semi_axes.y * sin(_angle)]];

/**
 * 📍 oval_base_magnet_positions function
 *
 * Returns the [x, y] magnet centres of an oval: the base's own list from bases.json where it has one, else oval_magnet_layout().
 * Oval inserts and handle tops both call it, so their magnets meet.
 *
 * Parameters:
 *   inner_length (number): measured inner length at the deep end of the base hollow.
 *   inner_width (number): measured inner width at the deep end of the base hollow.
 *   magnet_count (int): requested number of magnets; a base with listed positions takes all of them, with a warning on any other count.
 *   magnet_diameter (number, default=6): magnet diameter.
 *   ring_fraction (number, default=2/3): ellipse size as a fraction of the inner length and width.
 *   listed_positions (list, default=undef): the base's magnet_positions from bases.json; undef for the layout.
 *   inner_nub_diameter (number, default=undef): diameter of a nub in the hollow's centre, which the layout's magnets keep clear of.
 *
 * Usage:
 *   oval_base_magnet_positions(54.62, 30.16, 2)  // [[18.21, 0], [-18.21, 0]]
 */
function oval_base_magnet_positions(inner_length, inner_width, magnet_count, magnet_diameter = KL_BASE_INSERT_MAGNET_DIAMETER,
  ring_fraction = KL_BASE_INSERT_MAGNET_RING_FRACTION, listed_positions = undef, inner_nub_diameter = undef) =
  is_undef(listed_positions) ? let(_layout = oval_magnet_layout(inner_length, inner_width, magnet_count, magnet_diameter, ring_fraction, inner_nub_diameter)) magnet_positions(_layout[0], _layout[1])
  : let(
    _hole_diameter = magnet_diameter + KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE,
    _pocket_spacing = _hole_diameter + 2 * KL_BASE_INSERT_CHAMFER + KL_BASE_INSERT_MIN_WALL,
    _edge_margin = _hole_diameter / 2 + 2 * KL_BASE_INSERT_CHAMFER + KL_BASE_INSERT_MIN_WALL,
    _semi_axes = [inner_length - KL_TOLERANCE, inner_width - KL_TOLERANCE] / 2 - [_edge_margin, _edge_margin]
  )
  let(_warning = magnet_count == len(listed_positions) ? undef : echo(str("WARNING: this base takes its ", len(listed_positions), " listed magnet positions, rendering ", len(listed_positions), " instead of ", magnet_count)))
  assert(min([for (i = [0:len(listed_positions) - 1], j = [i + 1:len(listed_positions) - 1]) norm(listed_positions[i] - listed_positions[j])]) >= _pocket_spacing,
    str("Listed magnet pockets of ", magnet_diameter, "mm magnets overlap"))
  assert(_semi_axes.x > 0 && _semi_axes.y > 0 && max([for (position = listed_positions) pow(position.x / _semi_axes.x, 2) + pow(position.y / _semi_axes.y, 2)]) <= 1,
    str("Listed magnet pockets of ", magnet_diameter, "mm magnets reach the base wall"))
  listed_positions;

/**
 * 📐 base_insert module
 *
 * Public, the module consumers call. BOSL2 attachable.
 * A frustum that fills the tapered hollow underside of a round base, with magnet pockets open toward the model.
 * The wide face sits flush with the base rim on the tray; the floor below the magnets sets the pull force.
 * Without a measured opening the insert is a cylinder of the inner diameter.
 * A floor too thick for the hollow extends the insert straight below the rim, with a warning.
 * Magnet positions come from magnet_layout(); a count above what fits drops to the maximum, with a warning.
 * Both edges and the pocket openings carry a two-layer chamfer.
 * The tray side carries two-layer grooves: a circle around each magnet and spokes from the centre, so users find the magnets.
 * A nub in the hollow's centre gets a recess in the model side, so the insert sits flush.
 *
 * Parameters:
 *   inner_diameter (number): measured inner diameter at the deep end of the base hollow.
 *   inner_height (number): measured depth of the base hollow; the insert has this height unless floor and magnet need more.
 *   inner_opening_diameter (number, default=undef): measured inner diameter at the open rim; undef gives a cylinder.
 *   magnet_count (int, default=1): number of magnets, capped at what fits.
 *   magnet_diameter (number, default=6): magnet diameter.
 *   magnet_height (number, default=2): magnet height.
 *   magnet_ring_radius (number, default=undef): explicit ring radius for magnet_count > 1; undef uses the ring fraction.
 *   magnet_ring_fraction (number, default=2/3): ring radius as a fraction of the inner radius.
 *   floor_thickness (number, default=0.4): material between magnet and tray.
 *   inner_nub_diameter (number, default=undef): diameter of a nub in the hollow's centre; undef for none.
 *   inner_nub_height (number, default=undef): height of that nub; the insert gets a recess over it.
 *   fit_clearance (number, default=KL_TOLERANCE): gap left between insert and hollow wall.
 *   material_shrink (number, default=0): fraction the filament shrinks by; the outline grows so the print keeps fit_clearance.
 *   debug_colors (bool, default=false): color the magnet pockets KL_MARTIAN_RED.
 *   disable_chamfer (bool, default=false): drop the chamfers on both edges and the pocket openings.
 *   anchor (vector, default=BOTTOM): BOSL2 anchor point.
 *   spin (number, default=0): BOSL2 spin rotation.
 *   orient (vector, default=UP): BOSL2 orientation vector.
 *
 * Produces:
 *   The insert in print orientation, tray side down, with children attached to its bounding frustum.
 *
 * Usage:
 *   base_insert(inner_diameter = 21.38, inner_height = 2.5, inner_opening_diameter = 22.36);
 *   base_insert(inner_diameter = 59.85, inner_height = 2.8, inner_opening_diameter = 61.53, magnet_count = 3);
 */
module base_insert(inner_diameter, inner_height, inner_opening_diameter = undef, magnet_count = 1,
  magnet_diameter = KL_BASE_INSERT_MAGNET_DIAMETER, magnet_height = KL_BASE_INSERT_MAGNET_HEIGHT,
  magnet_ring_radius = undef, magnet_ring_fraction = KL_BASE_INSERT_MAGNET_RING_FRACTION,
  floor_thickness = KL_BASE_INSERT_FLOOR_THICKNESS, inner_nub_diameter = undef, inner_nub_height = undef,
  fit_clearance = KL_TOLERANCE, material_shrink = 0,
  debug_colors = false, disable_chamfer = false, anchor = BOTTOM, spin = 0, orient = UP) {

  assert(is_num(inner_diameter) && is_num(inner_height), "inner_diameter and inner_height must be measured numbers");
  assert(is_int(magnet_count) && magnet_count >= 1, "magnet_count must be a positive integer");

  assert(is_num(material_shrink) && material_shrink >= 0 && material_shrink < 1, "material_shrink must be a fraction from 0 to below 1");
  _top_diameter = (inner_diameter - fit_clearance) / (1 - material_shrink);
  _bottom_diameter = ((is_undef(inner_opening_diameter) ? inner_diameter : inner_opening_diameter) - fit_clearance) / (1 - material_shrink);
  _height = max(inner_height, floor_thickness + magnet_height);
  _protrusion = _height - inner_height;
  _hole_diameter = magnet_diameter + KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE;
  _hole_depth = _height - floor_thickness;
  _chamfer = disable_chamfer ? 0 : KL_BASE_INSERT_CHAMFER;
  _nub = !is_undef(inner_nub_diameter) && !is_undef(inner_nub_height);
  _layout = magnet_layout(inner_diameter, magnet_count, magnet_diameter, magnet_ring_radius, magnet_ring_fraction, _nub ? inner_nub_diameter : undef);
  _magnet_count = _layout[0];
  _ring_radius = _layout[1];
  _positions = magnet_positions(_magnet_count, _ring_radius);
  _requested_count = _nub && magnet_count == 1 ? 2 : magnet_count;
  if (_nub) magnet_layout_nub_warnings(inner_diameter, magnet_count, magnet_diameter, magnet_ring_radius, magnet_ring_fraction, inner_nub_diameter);

  assert(_bottom_diameter >= _top_diameter, "inner_opening_diameter must not be smaller than inner_diameter");
  assert(_magnet_count >= 1, str("A ", inner_diameter, "mm hollow is too small for a ", magnet_diameter, "mm magnet"));
  if (_requested_count > _magnet_count)
    echo(str("WARNING: a ", inner_diameter, "mm hollow fits at most ", _magnet_count, " magnets of ", magnet_diameter, "mm on a ", _ring_radius, "mm ring, rendering ", _magnet_count, " instead of ", _requested_count));
  if (_protrusion > 0)
    echo(str("WARNING: floor and magnet need ", _height, "mm, the insert sticks out ", _protrusion, "mm below the base rim"));

  attachable(anchor = anchor, spin = spin, orient = orient, d1 = _bottom_diameter, d2 = _top_diameter, h = _height) {
    recolor(KL_BASE_INSERT_PRIMARY_COLOR)
      diff()
        up(_protrusion / 2)  // the frustum fills the hollow; a protrusion hangs below it inside the same bounding box
          cyl(d1 = _bottom_diameter, d2 = _top_diameter, h = inner_height, chamfer1 = _protrusion > 0 ? 0 : _chamfer, chamfer2 = _chamfer) {
            if (_protrusion > 0)
              attach(BOTTOM, TOP) cyl(d = _bottom_diameter, h = _protrusion, chamfer1 = min(_chamfer, _protrusion))
                _base_insert_markings(_positions, _hole_diameter, debug_colors);
            else
              _base_insert_markings(_positions, _hole_diameter, debug_colors);
            _base_insert_pockets(_positions, _hole_diameter, _hole_depth, _chamfer, debug_colors);
            _base_insert_nub_recess(inner_nub_diameter, inner_nub_height, _height - floor_thickness, _positions, _hole_diameter, _chamfer, debug_colors);
          }
    children();
  }
}

/**
 * 🥚 oval_base_insert module
 *
 * Public, the module consumers call. BOSL2 attachable.
 * A superellipse frustum that fills the tapered hollow underside of an oval base; otherwise the same as base_insert().
 * Magnet positions come from oval_base_magnet_positions(): 2 on the long axis or 4 in a cross, unless the base lists its own.
 * A grid of ribs across the hollow gets grooves in the model side, moulded marks get shallow recesses.
 *
 * Parameters:
 *   inner_length (number): measured inner length at the deep end of the base hollow.
 *   inner_width (number): measured inner width at the deep end of the base hollow.
 *   inner_height (number): measured depth of the base hollow.
 *   inner_opening_length (number, default=undef): measured inner length at the open rim; undef gives straight walls.
 *   inner_opening_width (number, default=undef): measured inner width at the open rim; undef gives straight walls.
 *   shape_exponent (number, default=2): superellipse exponent of the outline; 2 is a true ellipse, more fills the shoulders.
 *   magnet_count (int, default=2): 2 or 4; others fall to the nearest that fits with a warning.
 *   magnet_diameter (number, default=6): magnet diameter.
 *   magnet_height (number, default=2): magnet height.
 *   magnet_ring_fraction (number, default=2/3): magnet ellipse as a fraction of the inner length and width.
 *   floor_thickness (number, default=0.4): material between magnet and tray.
 *   inner_nub_diameter (number, default=undef): diameter of a nub in the hollow's centre; undef for none.
 *   inner_nub_height (number, default=undef): height of that nub; the insert gets a recess over it.
 *   magnet_positions (list, default=undef): [x, y] magnet centres from bases.json, overriding the layout and magnet_count; mating parts need the same list.
 *   inner_grid (struct, default=undef): ribs across the hollow as bases.json lists them: opening_length, opening_width (between the ribs), rib_width, rib_height.
 *   inner_marks (list, default=undef): groups of moulded marks as bases.json lists them, each a diameter and positions; each mark gets a shallow recess.
 *   fit_clearance (number, default=KL_TOLERANCE): gap left between insert and hollow wall.
 *   material_shrink (number, default=0): fraction the filament shrinks by; the outline grows so the print keeps fit_clearance.
 *   label (string, default=undef): text pressed two layers into the tray side, beside the long-axis spoke.
 *   debug_colors (bool, default=false): color pockets, recess and grooves KL_MARTIAN_RED.
 *   disable_chamfer (bool, default=false): drop the chamfers on both edges, the pockets and the recess.
 *   anchor (vector, default=BOTTOM): BOSL2 anchor point.
 *   spin (number, default=0): BOSL2 spin rotation.
 *   orient (vector, default=UP): BOSL2 orientation vector.
 *
 * Produces:
 *   The insert in print orientation, tray side down, long axis along X.
 *
 * Usage:
 *   oval_base_insert(inner_length = 54.62, inner_width = 30.16, inner_height = 2.83, inner_opening_length = 56.89, inner_opening_width = 31.75, shape_exponent = 2.2);
 */
module oval_base_insert(inner_length, inner_width, inner_height, inner_opening_length = undef, inner_opening_width = undef,
  shape_exponent = KL_BASE_INSERT_OVAL_SHAPE_EXPONENT, magnet_count = 2,
  magnet_diameter = KL_BASE_INSERT_MAGNET_DIAMETER, magnet_height = KL_BASE_INSERT_MAGNET_HEIGHT, magnet_ring_fraction = KL_BASE_INSERT_MAGNET_RING_FRACTION,
  floor_thickness = KL_BASE_INSERT_FLOOR_THICKNESS, inner_nub_diameter = undef, inner_nub_height = undef,
  magnet_positions = undef, inner_grid = undef, inner_marks = undef,
  fit_clearance = KL_TOLERANCE, material_shrink = 0, label = undef,
  debug_colors = false, disable_chamfer = false, anchor = BOTTOM, spin = 0, orient = UP) {

  assert(is_num(shape_exponent) && shape_exponent >= 2, "shape_exponent must be 2 (ellipse) or more");
  assert(is_num(inner_length) && is_num(inner_width) && is_num(inner_height), "inner_length, inner_width and inner_height must be measured numbers");

  assert(is_num(material_shrink) && material_shrink >= 0 && material_shrink < 1, "material_shrink must be a fraction from 0 to below 1");
  _top_semi_axes = ([inner_length, inner_width] - [fit_clearance, fit_clearance]) / (2 * (1 - material_shrink));
  _bottom_semi_axes = ([is_undef(inner_opening_length) ? inner_length : inner_opening_length, is_undef(inner_opening_width) ? inner_width : inner_opening_width] - [fit_clearance, fit_clearance]) / (2 * (1 - material_shrink));
  _height = max(inner_height, floor_thickness + magnet_height);
  _protrusion = _height - inner_height;
  _hole_diameter = magnet_diameter + KL_BASE_INSERT_MAGNET_HOLE_CLEARANCE;
  _hole_depth = _height - floor_thickness;
  _chamfer = disable_chamfer ? 0 : KL_BASE_INSERT_CHAMFER;
  _bottom_chamfer = _protrusion > 0 ? min(_chamfer, _protrusion) : _chamfer;
  _positions = oval_base_magnet_positions(inner_length, inner_width, magnet_count, magnet_diameter, magnet_ring_fraction, magnet_positions,
    is_undef(inner_nub_height) ? undef : inner_nub_diameter);
  _chamfer_axes = [_chamfer, _chamfer];
  _label_offset = KL_BASE_INSERT_LABEL_SIZE;  // clears the spoke on the long axis
  _bottom_chamfer_axes = [_bottom_chamfer, _bottom_chamfer];

  // Semi-axes along the taper, which runs from the rim to the top; a protrusion below the rim stays straight
  function _semi_axes_at(z) = _bottom_semi_axes + (_top_semi_axes - _bottom_semi_axes) * (z - _protrusion) / inner_height;

  _levels = [
    [0, _bottom_semi_axes - _bottom_chamfer_axes],
    if (_bottom_chamfer > 0)[_bottom_chamfer, _bottom_chamfer <= _protrusion ? _bottom_semi_axes : _semi_axes_at(_bottom_chamfer)],
    if (_protrusion > _bottom_chamfer)[_protrusion, _bottom_semi_axes],
    if (_chamfer > 0)[_height - _chamfer, _semi_axes_at(_height - _chamfer)],
    [_height, _top_semi_axes - _chamfer_axes],
  ];
  _vnf = skin([for (level = _levels) superellipse(level[1], shape_exponent)], z = [for (level = _levels) level[0] - _height / 2], slices = 0);

  assert(_bottom_semi_axes.x >= _top_semi_axes.x && _bottom_semi_axes.y >= _top_semi_axes.y, "The opening must not be smaller than the deep end");
  if (_protrusion > 0)
    echo(str("WARNING: floor and magnet need ", _height, "mm, the insert sticks out ", _protrusion, "mm below the base rim"));

  attachable(anchor = anchor, spin = spin, orient = orient, vnf = _vnf) {
    recolor(KL_BASE_INSERT_PRIMARY_COLOR)
      diff()
        vnf_polyhedron(_vnf) {
          _base_insert_markings(_positions, _hole_diameter, debug_colors);
          _base_insert_pockets(_positions, _hole_diameter, _hole_depth, _chamfer, debug_colors);
          _base_insert_nub_recess(inner_nub_diameter, inner_nub_height, _hole_depth, _positions, _hole_diameter, _chamfer, debug_colors);
          _base_insert_grid_grooves(inner_grid, 2 * _bottom_semi_axes.x, _hole_depth, _positions, _hole_diameter, _chamfer, debug_colors);
          _base_insert_mark_recesses(inner_marks, _positions, _hole_diameter, _chamfer, debug_colors);
          if (!is_undef(label))
            align(BOTTOM, inside = true, shiftout = KL_EPSILON)
              recolor(debug_colors ? KL_MARTIAN_RED : KL_BASE_INSERT_PRIMARY_COLOR)
                fwd(_label_offset) text3d(label, h = KL_BASE_INSERT_LABEL_DEPTH + KL_EPSILON, size = KL_BASE_INSERT_LABEL_SIZE, atype = "ycenter", anchor = CENTER, spin = 180, orient = DOWN);
        }
    children();
  }
}

// Magnet pockets open toward the model, down to the floor
module _base_insert_pockets(positions, hole_diameter, depth, chamfer, debug_colors) {
  align(TOP, inside = true, shiftout = KL_EPSILON)
    move_copies(positions)
      recolor(debug_colors ? KL_MARTIAN_RED : KL_BASE_INSERT_PRIMARY_COLOR)
        cyl(d = hole_diameter, h = depth + KL_EPSILON, chamfer2 = -chamfer);
}

// Grooves into the tray side: a circle around each magnet and a spoke from the centre to it
module _base_insert_markings(positions, hole_diameter, debug_colors) {
  _inner_radius = hole_diameter / 2 + KL_BASE_INSERT_MARKING_GAP;
  _depth = KL_BASE_INSERT_MARKING_DEPTH + KL_EPSILON;
  align(BOTTOM, inside = true, shiftout = KL_EPSILON)
    recolor(debug_colors ? KL_MARTIAN_RED : KL_BASE_INSERT_PRIMARY_COLOR) {
      move_copies(positions)
        tube(ir = _inner_radius, wall = KL_BASE_INSERT_MARKING_WIDTH, h = _depth);
      for (position = positions)
        let(_length = norm(position) - _inner_radius - KL_BASE_INSERT_MARKING_WIDTH / 2)  // ends in the middle of the circle groove
          if (len(positions) > 1 && _length > 0)
            move_copies([position / norm(position) * _length / 2])
              zrot(atan2(position.y, position.x)) cuboid([_length, KL_BASE_INSERT_MARKING_WIDTH, _depth]);
    }
}

// Grooves over ribs that cross the hollow wall to wall, so the insert sits flush against the base
module _base_insert_grid_grooves(grid, span, max_depth, positions, hole_diameter, chamfer, debug_colors) {
  if (!is_undef(grid)) {
    _width = grid.rib_width + 2 * KL_BASE_INSERT_GRID_CLEARANCE;
    _depth = grid.rib_height + KL_BASE_INSERT_GRID_CLEARANCE;
    _rib_offsets = [grid.opening_length + grid.rib_width, grid.opening_width + grid.rib_width] / 2;
    _clear = hole_diameter / 2 + 2 * chamfer + _width / 2;
    assert(_depth < max_depth, str("A ", grid.rib_height, "mm grid leaves no floor under its grooves"));
    for (position = positions)
      assert(abs(abs(position.x) - _rib_offsets.x) >= _clear && abs(abs(position.y) - _rib_offsets.y) >= _clear, str("The magnet at ", position, " sits under a grid rib"));
    align(TOP, inside = true, shiftout = KL_EPSILON)
      recolor(debug_colors ? KL_MARTIAN_RED : KL_BASE_INSERT_PRIMARY_COLOR) {
        ycopies(spacing = 2 * _rib_offsets.y, n = 2) cuboid([span + 2, _width, _depth + KL_EPSILON], chamfer = -chamfer, edges = TOP);
        xcopies(spacing = 2 * _rib_offsets.x, n = 2) cuboid([_width, span + 2, _depth + KL_EPSILON], chamfer = -chamfer, edges = TOP);
      }
  }
}

// Shallow recesses over moulded marks, so marks standing slightly proud don't lift the insert
module _base_insert_mark_recesses(marks, positions, hole_diameter, chamfer, debug_colors) {
  if (!is_undef(marks)) {
    for (group = marks, mark = group.positions, position = positions)
      assert(norm(mark - position) < KL_EPSILON || norm(mark - position) >= (group.diameter + 2 * KL_BASE_INSERT_MARK_CLEARANCE + hole_diameter) / 2 + 2 * chamfer, str("The mark at ", mark, " overlaps the magnet at ", position));
    align(TOP, inside = true, shiftout = KL_EPSILON)
      recolor(debug_colors ? KL_MARTIAN_RED : KL_BASE_INSERT_PRIMARY_COLOR)
        for (group = marks)
          move_copies(group.positions) cyl(d = group.diameter + 2 * KL_BASE_INSERT_MARK_CLEARANCE, h = KL_BASE_INSERT_MARK_RECESS_DEPTH + KL_EPSILON, chamfer2 = -chamfer);
  }
}

// Recess over a nub in the hollow's centre, so the insert sits flush against the base
module _base_insert_nub_recess(nub_diameter, nub_height, max_depth, positions, hole_diameter, chamfer, debug_colors) {
  if (!is_undef(nub_diameter) && !is_undef(nub_height)) {
    _depth = nub_height + KL_BASE_INSERT_NUB_CLEARANCE;
    _clear_radius = nub_diameter / 2 + KL_BASE_INSERT_NUB_CLEARANCE + hole_diameter / 2;
    assert(min([for (position = positions) norm(position)]) >= _clear_radius, "A magnet sits under the nub, use more magnets so they move onto a ring");
    assert(_depth < max_depth, str("A ", nub_height, "mm nub leaves no floor under its recess"));
    align(TOP, inside = true, shiftout = KL_EPSILON)
      recolor(debug_colors ? KL_MARTIAN_RED : KL_BASE_INSERT_PRIMARY_COLOR)
        cyl(d = nub_diameter + 2 * KL_BASE_INSERT_NUB_CLEARANCE, h = _depth + KL_EPSILON, chamfer2 = -chamfer);
  }
}
