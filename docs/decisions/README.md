# 📋 Decision Records

Lightweight records capturing the **why** behind architecture, tooling and workflow decisions.

## Active Decisions

| Decision | Date | Summary |
|---|---|---|
| [carry-models-on-trays-with-a-handle](carry-models-on-trays-with-a-handle.md) | 2026-12-31 | One Gridfinity tray per unit with mixed base sizes, two pinned end walls and a HomeRacker support as the handle; magnets only in the tray's corners |
| [hold-loose-weapons-on-tips-and-pedestals](hold-loose-weapons-on-tips-and-pedestals.md) | 2027-01-02 | Loose weapons travel with their model, on tips for magnets inside a cuff and on pedestals for magnets on a flat spot; measurements go into the Customizer |
| [seat-hulls-on-trays-by-their-recess](seat-hulls-on-trays-by-their-recess.md) | 2027-01-01 | A plate on the tray reaches into the hull, whose outer size comes from `data/hulls.json`; magnetized weapons stand in front of it |
| [magnet-interface-for-painting-handles](magnet-interface-for-painting-handles.md) | 2026-12-08 | Magnet ring at ⅔ of the measured radius, independent of print tuning; handle tops with open pockets on HomeRacker supports |
| [flatten-parts-for-makerworld](flatten-parts-for-makerworld.md) | 2026-12-13 | `scadm flatten` turns every model's parts into single files with libraries and `bases.json` inlined; budgets are measured on them |
| [painting-handle-fine-tip](painting-handle-fine-tip.md) | 2026-12-13 | A single-line magnet tip on a neck, one height for every magnet size, widening into a hollow HomeRacker socket printed socket down; South toward the body on parts, North up on tips |
| [painting-handle-storage](painting-handle-storage.md) | 2026-12-09 | A Gridfinity stand for drying handles, one-size bins for handle tops lying flat and a bin for fine tips on pegs, stacked on one grid depth |
| [oval-base-inserts](oval-base-inserts.md) | 2026-12-08 | Ovals as superellipses with a per-base exponent from a fit gauge; 2 magnets on the long axis or 4 in a cross at ⅔ size, or listed per base; nub recess, grid grooves, mark recesses |
| [hull-inserts](hull-inserts.md) | 2026-12-25 | Vehicles without a base get a wedge in their recessed underside, 2 mm above the rim so mating parts reach in; hulls measured in `data/hulls.json` |
| [match-colors-to-bambu-lab-pla](match-colors-to-bambu-lab-pla.md) | 2026-12-07 | Shared `KL_` colors use Bambu Lab PLA hex codes; charcoal renders as `#333333` |
| [name-without-gw-trademarks](name-without-gw-trademarks.md) | 2026-12-07 | Names stay free of GW trademarks and faction names; descriptions only state fit and carry a disclaimer |
| [read-material-shrink-from-json](read-material-shrink-from-json.md) | 2026-12-14 | `data/materials.json` holds each filament's measured shrink as a fraction; libs default to none, parts pick a material |
| [read-base-sizes-from-json](read-base-sizes-from-json.md) | 2026-12-07 | `data/bases.json` holds nominal and measured base sizes; OpenSCAD reads it via `import()` |
