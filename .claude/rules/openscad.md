---
paths: ["**/*.scad"]
---

# OpenSCAD Guidelines

Follows HomeRacker's [OpenSCAD rules](https://github.com/kellerlabs/homeracker/blob/main/.claude/rules/openscad.md); the points below matter most here.

## Composing Geometry

- Use [BOSL2](https://github.com/BelfrySCAD/BOSL2/wiki) and check its wiki before writing custom geometry.
- Build a part as a parent with attached children (`attach`/`align`/`position`). No `union()`, `difference()` or `intersection()` around siblings: cutters go into `diff()` with tags.
- Position with anchors. A bare `move()` only places geometry inside its own `attachable()` box; any other offset is a named directional shift (`up`, `right`) after an `attach`/`position`.
- Model modules are attachables with a correct bounding box and `anchor`/`spin`/`orient` parameters.

## Data

- Base dimensions come from [data/bases.json](../../data/bases.json) via `import()`. Customizer base dropdowns list only fully measured bases, sorted by size; add a base once its measurements land in the JSON.
- Vehicle hulls without a base come from [data/hulls.json](../../data/hulls.json), under neutral names that the parts dropdowns repeat.
- Filament shrink comes from [data/materials.json](../../data/materials.json). Libs default to no shrink; parts files pick a material in a dropdown that repeats the JSON's names.
- Unmeasured values are `null` (OpenSCAD `undef`); modules assert on them with a message naming what to measure.

## Constants and Colors

- Shared values (`KL_TOLERANCE`, `KL_PRINTING_LAYER_HEIGHT`, `KL_PRINTING_LAYER_WIDTH`, `KL_EPSILON`) and colors come from [essentials/lib/constants.scad](../../models/essentials/lib/constants.scad). Derive chamfers, floors and walls from the layer constants.
- Each lib sets its primary color from those colors and wraps its parts in `recolor(...)`, which also colors the faces cut by `diff()`. Parts files never color a lib module from outside.

## Debug Parameters

- Every parts file has a `/* [Debug Parameters] */` section with `debug_colors`, `debug_anchors` and `disable_chamfer`, passed to the lib module or, for anchors, as a `show_anchors()` child.

## Naming

- Descriptive names (`inner_diameter`, `ring_radius`), loop counters excepted. Locals in modules and functions carry a leading underscore.
- Every constant carries the `KL_` prefix plus the library name (`KL_BASE_INSERT_FIT_CLEARANCE`).
- No GW trademarks or faction names in identifiers, file or folder names. See [AGENTS.md](../../AGENTS.md#%EF%B8%8F-trademarks-and-ip).

## Formatting

- The `scadfmt` pre-commit hook formats every `.scad` file. Use `// fmt: off` / `// fmt: on` only for hand-aligned tables.

## Performance

- Budget: a model's extreme case (largest grid, every feature on) previews and renders in under 15 seconds each. Models built on HomeRacker's Gridfinity bin get 16 seconds, since the bin alone takes most of that; their Customizer caps the grid where they still fit (painting handle stand 9x9, top bin 8x8, fine tip bin 8x8).
- Measure the flattened file in `models/<model>/flattened/`, built by `scadm flatten --all`: MakerWorld runs that file. Flattened files are generated, never edited by hand.
- Apply HomeRacker's [known improvements](https://github.com/kellerlabs/homeracker/blob/main/.claude/skills/model-refactor/references/known-improvements.md) while building, and measure with its [model-refactor skill](https://github.com/kellerlabs/homeracker/blob/main/.claude/skills/model-refactor/SKILL.md) and benchmark script. Fetch them first: `curl -sS https://raw.githubusercontent.com/kellerlabs/homeracker/main/.claude/skills/model-refactor/references/known-improvements.md`
- Repeated cutters are the usual cost: build one copy as a VNF, move it to every position and join them into a single `vnf_polyhedron()`. Many separate cutters also push the preview past OpenSCAD's normalization limit, which then shows nothing: check the preview log for `Aborting normalization`.

## Quality and Customizer

- `$fn = 100` in parts files, lower in tests.
- Group parameters with `/* [Section] */`, internals under `/* [Hidden] */`.
- Assert on critical parameters (sizes that don't fit, too-shallow pockets) with a message the user can act on.
- **Test the rule itself.** When a rule picks the outcome across parameter ranges, assert it for every combination when that runs in seconds; otherwise for every extreme against every other, one normal case, and the values on either side of each threshold in the rule.

## File Organization

- Printable models: `models/<model>/parts/`. Library modules: `models/<model>/lib/`. Tests: `models/<model>/test/`.
- `include <BOSL2/std.scad>` for BOSL2, relative paths for same-model includes.

## Catalog Render PNGs

- Regenerate a part's PNG with `scadm export-png models/<model>/parts/<file>.scad` (full F6 render). It lands in `parts/renders/`.
- Dark models use `--colorscheme Metallic`.
- Update the model's README 📸 Catalog and [models/README.md](../../models/README.md).
