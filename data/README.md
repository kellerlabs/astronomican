# 📏 Base Data

## 📌 What

[bases.json](bases.json) lists every round and oval base size with its nominal size and the inner hollow measured from real bases, `null` until measured. The outer size (`outer_diameter`, or `outer_length` and `outer_width`) is measured at the bottom rim, for the recesses of the [army tray](../models/army_tray/README.md). See [read-base-sizes-from-json](../docs/decisions/read-base-sizes-from-json.md).

## 📚 Sources

| Checked | Source | Result |
|---|---|---|
| 2026-12-09 | [Warhammer Event Companion, Base Size Guide (June 2026)](https://assets.warhammer-community.com/eng_wh40k_event_companion-pl87i44rzn-a7ieny8i9x.pdf) | Rounds 25, 28.5, 32, 40, 50, 60, 80, 90, 100, 120, 130 and 160 mm; ovals 60x35.5, 75x42, 90x52.5, 105x70, 120x92, 150x95 and 170x109 mm; beyond those only small and large flying bases and hull. `bases.json` lists every round and oval size. |
| 2026-12-09 | [Litko base size guide](https://litko.net/pages/warhammer-base-sizes-guide), [Spikey Bits reference guide](https://spikeybits.com/2024/01/warhammer-40k-base-size-reference-guide.html) | Agree on 160 mm as the largest round and 170x109 mm as the largest oval. |

[hulls.json](hulls.json) lists vehicle hulls by a neutral name, with the recess in their underside measured by caliper, see [hull-inserts](../docs/decisions/hull-inserts.md).

[materials.json](materials.json) lists each filament's shrink as a fraction, measured from printed inserts, see [read-material-shrink-from-json](../docs/decisions/read-material-shrink-from-json.md).

Ovals may also list `inner_grid` (ribs across the hollow), `inner_marks` (moulded marks, grouped by diameter) and `magnet_positions`, see the [base insert geometry](../models/base_insert/README.md#geometry). Inner dimensions come from measuring bases with a caliper; the base insert README describes the [fit check](../models/base_insert/README.md#-fit-in-your-filament) and the oval [fit gauge](../models/base_insert/README.md#-find-an-ovals-outline).
