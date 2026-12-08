# 🧰 Essentials

Shared building blocks for every Astronomican model.

## 📐 Constants

[lib/constants.scad](lib/constants.scad) holds the printing defaults and colors. Include it instead of redefining values.

| Constant | Value | Use |
|---|---|---|
| `KL_EPSILON` | `0.01` | Overlap for coincident faces |
| `KL_TOLERANCE` | `0.2` | Fit clearance between mating parts |
| `KL_PRINTING_LAYER_HEIGHT` | `0.2` | Layer height; chamfers and floors come in multiples of it |
| `KL_PRINTING_LAYER_WIDTH` | `0.4` | Line width; walls come in multiples of it |

`KL_TOLERANCE` shares its name and value with HomeRacker, so models including both stay consistent.

## 🎨 Colors

Colors match Bambu Lab PLA filaments, so a render shows what the print looks like. See [match-colors-to-bambu-lab-pla](../../docs/decisions/match-colors-to-bambu-lab-pla.md).

| Constant | Hex | Filament |
|---|---|---|
| `KL_MARTIAN_RED` | `#DE4343` | PLA Matte Scarlet Red |
| `KL_SCORCHED_EARTH` | `#333333` | PLA Matte Charcoal |
| `KL_PRAETORIAN_GOLD` | `#CEA629` | PLA Sparkle Classic Gold Sparkle |
| `KL_IVORY_WHITE` | `#FFFFFF` | PLA Matte Ivory White |
| `KL_INFANTRY_GREEN` | `#00AE42` | PLA Basic Bambu Green |
| `KL_SPACE_NAVY_BLUE` | `#0078BF` | PLA Matte Marine Blue |
