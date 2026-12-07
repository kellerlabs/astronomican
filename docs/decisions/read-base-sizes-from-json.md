# 📋 Read base sizes from JSON

## 📌 Status

**Accepted**: 2026-12-07

## 🤔 Context

- Inserts, transport plates and the configurator all need the same base dimensions.
- Nominal sizes come from the Warhammer Event Companion's Base Size Guide; inner hollow dimensions only from measuring real bases.
- The pinned OpenSCAD nightly reads JSON with `import()` natively.

## 🔧 Decision

- [data/bases.json](../../data/bases.json) is the single source: one entry per round and oval base with `type`, `shape`, nominal size and measured inner size, `null` until measured.
- Inner diameter is the smallest value of the tapered wall.
- OpenSCAD libraries read it via `import()`; the web configurator will read the same file.
- Flying, hull and unique bases stay out, they have no hollow to fill.
- Rejected: a SCAD constants table (duplicate data or a generator step).

## 📊 Consequences

- One edit to `bases.json` reaches every model.
- Customizer dropdowns repeat the size list and must stay in sync with the JSON.
- Older OpenSCAD releases without JSON `import()` and MakerWorld's customizer may not load the file; MakerWorld uploads may need a flattened table.
