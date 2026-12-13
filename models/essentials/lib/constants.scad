// Astronomican - Essentials Constants
//
// Printing defaults, tolerances and colors shared by every Astronomican model.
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

// Overlap for coincident faces in previews
KL_EPSILON = 0.01;

// KL_TOLERANCE, the fitting tolerance between mating parts
include <homeracker/models/core/lib/constants.scad>

// Printing defaults for a 0.4mm nozzle
KL_PRINTING_LAYER_HEIGHT = 0.2;
KL_PRINTING_LAYER_WIDTH = 0.4;

// Colors matching Bambu Lab PLA filaments
KL_MARTIAN_RED = "#DE4343";      // PLA Matte Scarlet Red
KL_SCORCHED_EARTH = "#333333";   // PLA Matte Charcoal; its #000000 renders without shading
KL_PRAETORIAN_GOLD = "#CEA629";  // PLA Sparkle Classic Gold Sparkle
KL_IVORY_WHITE = "#FFFFFF";      // PLA Matte Ivory White
KL_INFANTRY_GREEN = "#00AE42";   // PLA Basic Bambu Green
KL_SPACE_NAVY_BLUE = "#0078BF";  // PLA Matte Marine Blue
