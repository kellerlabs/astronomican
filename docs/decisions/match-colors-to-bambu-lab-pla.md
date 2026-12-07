# 📋 Match colors to Bambu Lab PLA

## 📌 Status

**Accepted**: 2026-12-07

## 🤔 Context

- Renders and Customizer previews should show what the print looks like.
- Prints run on Bambu Lab X1C and H2C, mostly with Bambu PLA Basic, PLA Matte and PLA Sparkle.
- Bambu publishes its filament hex codes in Bambu Studio's [filaments_color_codes.json](https://github.com/bambulab/BambuStudio/blob/master/resources/profiles/BBL/filament/filaments_color_codes.json).

## 🔧 Decision

- Shared colors live in [models/essentials/lib/constants.scad](../../models/essentials/lib/constants.scad), each named after the army look and annotated with its filament:
  - `KL_MARTIAN_RED`: PLA Matte Dark Red `#BB3D43`
  - `KL_SCORCHED_EARTH`: PLA Matte Charcoal, rendered as `#333333`
  - `KL_PRAETORIAN_GOLD`: PLA Sparkle Classic Gold Sparkle `#CEA629`
  - `KL_IVORY_WHITE`: PLA Matte Ivory White `#FFFFFF`
- Hex values come from Bambu's file. Charcoal is the exception: its `#000000` renders as a flat silhouette without shading.
- Rejected: PLA Matte Scarlet Red `#DE4343`, PLA Basic Gold `#E4BD68` and PLA Silk Gold `#E5B03D`; Dark Red and Classic Gold Sparkle sit closer to the painted army colors.

## 📊 Consequences

- A new color starts from a Bambu PLA filament and names it in a comment.
- Black-ish filaments need a render-safe stand-in.
- Other filament brands match only roughly.
