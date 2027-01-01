# 📋 Flatten parts for MakerWorld

## 📌 Status

**Accepted**: 2026-12-13

## 🤔 Context

- MakerWorld's Parametric Model Maker loads BOSL2 only, no other library, and times out after about 30 seconds on hardware slower than a desktop.
- OpenSCAD reads a file again for every `include`, so a part that pulls a shared library through several models parses it several times.
- `data/bases.json`, `data/hulls.json` and `data/materials.json` reach the libraries through `import()`, a file MakerWorld does not have.

## 🔧 Decision

- Every `models/<model>/parts/` folder flattens into `models/<model>/flattened/` through the `flatten` list in [scadm.json](../../scadm.json).
- `scadm flatten` (0.13 and up) inlines each library once, drops unused definitions and turns JSON imports into OpenSCAD `object()` literals.
- Flattened files are generated and committed; the `flatten-validate` pre-commit hook fails when they are out of date.
- The performance budget in [openscad.md](../../.claude/rules/openscad.md#performance) is measured on the flattened file.

## 📊 Consequences

- MakerWorld uploads take the flattened file as is.
- Every change to a library, part or data file regenerates the flattened files in the same commit.
- Flattening cuts the fine tip bin's 8x8 render from about 24 to 14 seconds; the other bins drop less.
