# 📋 Read base sizes from JSON

## 📌 Status

**Accepted**: 2026-12-07

## 🤔 Context

- Inserts, transport plates and the configurator all need the same base dimensions.
- Nominal sizes come from the Warhammer Event Companion's Base Size Guide; inner hollow dimensions only from measuring real bases.
- The pinned OpenSCAD nightly reads JSON with `import()` natively.

## 🔧 Decision

- [data/bases.json](../../data/bases.json) is the single source: one entry per round and oval base with `type`, `shape`, nominal size and measured inner size, `null` until measured.
- Each entry carries `default_magnet_count` and `default_floor_thickness`: 1 magnet on 0.4 mm up to 32 mm, 1 on 0.6 mm at 40 mm, 2 on 0.6 mm at 50 mm, 3 on 0.6 mm from 60 mm, 2 on 0.6 mm for ovals. Larger bases carry heavier models and take the thicker floor.
- Inner diameter is the smallest value of the tapered wall.
- OpenSCAD libraries read it via `import()`; the web configurator will read the same file.
- Flying and unique bases stay out, they have no hollow to fill. Vehicle hulls live in `data/hulls.json`, see [hull-inserts](hull-inserts.md).
- Rejected: a SCAD constants table (duplicate data or a generator step).

## 📊 Consequences

- One edit to `bases.json` reaches every model.
- Customizer dropdowns repeat the size list and must stay in sync with the JSON.
- Older OpenSCAD releases without JSON `import()` cannot load the file; [flattened parts](flatten-parts-for-makerworld.md) carry its data inline for MakerWorld.
