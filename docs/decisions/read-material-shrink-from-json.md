# 📋 Read material shrink from JSON

## 📌 Status

**Accepted**: 2026-12-14

## 🤔 Context

- Printed inserts come out smaller than modelled, by a share of their size: Bambu TPU for AMS (68D) shrinks about 1 % on the 80 round and the 105x70.
- A fixed offset fits one base size only; on large bases it leaves a loose insert.
- Shrink belongs to the filament, base sizes to the base.

## 🔧 Decision

- [data/materials.json](../../data/materials.json) lists each filament by `name` with its measured `shrink` as a fraction and a `shrink_note` on where it was measured.
- Lib modules take `material_shrink`, default 0, and model each outline as `(measured - fit_clearance) / (1 - material_shrink)`.
- Parts files offer a `material` dropdown, defaulting to Bambu TPU for AMS (68D), plus `shrink_percent` for an unlisted filament; `"none"` prints at size and is the default for hull inserts: the first one, a block about 9 mm thick, shrank only 0.3 %.
- Only measured filaments go in the JSON.
- Rejected: a fixed mm offset (wrong on every size but the one it was measured on); shrink per base in `bases.json` (mixes filament with base data).

## 📊 Consequences

- One measured print per filament sets its shrink for every base size.
- The material dropdown repeats the JSON's names and must stay in sync.
- Magnet positions ignore shrink, so mating parts still meet.
