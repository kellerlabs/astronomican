# 🎨 Painting Plateau

## 📌 What

A magnetic plateau that holds a based model by its [base insert](../base_insert/README.md) while you paint. A standard [HomeRacker](https://github.com/kellerlabs/homeracker) support plugs into its socket as the handle.

## 🔧 How

1. Open `parts/painting_plateau.scad` in OpenSCAD and pick the same base size and magnet settings as the insert in the **Customizer**.
2. Print magnet face down in PLA, no supports needed.
3. Glue 6x2 mm magnets in flush, **North pole up**, so they pull the insert's magnets.
4. Plug a 5 to 6 unit HomeRacker support into the socket and secure it with a lockpin through either pair of holes.

| Parameter | Default | Description |
|-----------|---------|-------------|
| `base_diameter` | `25` | Nominal base diameter; looks up the measured values in `bases.json` |
| `inner_diameter` | `0` | Measured inner diameter at the deep end; places the magnets. `0` takes the value from `bases.json` |
| `inner_opening_diameter` | `0` | Measured inner diameter at the open rim; sets the disc size. `0` takes the value from `bases.json`, `inner_diameter` if unmeasured |
| `magnet_count` | `0` | Same as the insert; capped at what fits. `0` takes the base default from `bases.json` |
| `magnet_diameter` | `6` | Magnet diameter; the pocket adds 0.5 mm |
| `magnet_height` | `2` | Magnet height, also the pocket depth |
| `magnet_ring_fraction` | `0` | Same as the insert; `0` takes the shared 2/3 |
| `debug_colors` | `false` | Color the magnet pockets, socket and lockpin holes red |
| `debug_anchors` | `false` | Show the BOSL2 anchors |
| `disable_chamfer` | `false` | Drop the disc and pocket chamfers |

⚠️ Plateau and insert only meet when base size and every magnet setting match. Magnet positions come from the insert's `magnet_layout()`.

### Geometry

- The disc is as wide as the insert's tray side and magnet height plus 2 mm thick, which leaves 2 mm between a centred magnet and the socket.
- The socket is a HomeRacker connector arm (19.2 mm square, 15 mm deep) with lockpin holes in both axes.
- The arm sits inside the disc's footprint wherever it fits, so spray reaches the whole base. On discs narrower than the arm's corners (25 mm bases), a short round-to-square transition carries the corners at no more than 45°.

### Usage

```scad
include <painting_plateau/lib/painting_plateau.scad>

painting_plateau(inner_diameter = 21.38, inner_opening_diameter = 22.36);
painting_plateau(inner_diameter = 59.85, inner_opening_diameter = 61.53, magnet_count = 3);
```

## 📸 Catalog

| Part | Preview |
|------|---------|
| Painting Plateau (25 mm base) | ![Painting Plateau](parts/renders/painting_plateau.png) |

To generate or refresh previews:

```sh
scadm export-png models/painting_plateau/parts/painting_plateau.scad
```

## 📚 References

- [Base insert](../base_insert/README.md): the magnets this plateau meets
- [magnet-interface-for-painting-handles](../../docs/decisions/magnet-interface-for-painting-handles.md)
- [HomeRacker core](https://github.com/kellerlabs/homeracker/blob/main/models/core/README.md): supports and lockpins
