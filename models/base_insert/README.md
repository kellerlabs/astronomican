# 🧲 Base Insert

## 📌 What

A round insert that fills the hollow underside of a miniature base and holds 6x2 mm magnets, so the model sticks to a magnetized transport plate or other accessories.

## 🔧 How

1. Measure the base hollow: inner diameter at the deep end, inner diameter at the open rim, and inner height. Add them to [data/bases.json](../../data/bases.json), or enter them in the Customizer.
2. Open `parts/base_insert.scad` in OpenSCAD, pick the base size in the **Customizer**. Magnet count and floor follow the base defaults unless you set them.
3. Print tray side down. Drop the magnets in **North pole up**, glue them with CA gel, then glue the insert into the base.

| Parameter | Default | Description |
|-----------|---------|-------------|
| `base_diameter` | `25` | Nominal base diameter; looks up the measured values in `bases.json` |
| `inner_diameter` | `0` | Measured inner diameter at the deep end; `0` takes the value from `bases.json` |
| `inner_opening_diameter` | `0` | Measured inner diameter at the open rim; `0` takes the value from `bases.json`. Unmeasured gives a cylinder |
| `inner_height` | `0` | Measured inner height, also the insert height; `0` takes the value from `bases.json` |
| `shrink_compensation` | `0.25` | Added to the diameter against filament shrink. `0.25` fits Bambu TPU for AMS (68D); other filaments need a test print |
| `magnet_count` | `0` | One magnet sits centred, more spread evenly on a ring; capped at what fits. `0` takes the base default from `bases.json` |
| `magnet_diameter` | `6` | Magnet diameter; the pocket adds 0.5 mm |
| `magnet_height` | `2` | Magnet height |
| `magnet_ring_fraction` | `0` | Ring radius as a fraction of the inner radius; `0` takes the shared 2/3. Mating parts need the same value |
| `floor_thickness` | `0` | Material between magnet and tray; each extra 0.2 mm layer weakens the pull. Floor plus magnet taller than the hollow makes the insert stick out below the rim. `0` takes the base default from `bases.json` |
| `debug_colors` | `false` | Color the magnet pockets red |
| `debug_anchors` | `false` | Show the BOSL2 anchors |
| `disable_chamfer` | `false` | Drop the chamfers on both edges and the pocket openings |

Base defaults: one magnet on a 0.4 mm floor up to 32 mm, three magnets on a 0.6 mm floor above, two on a 0.6 mm floor for ovals.

⚠️ A [painting handle top](../painting_handle_top/README.md) or other mating part needs the same base size and magnet settings (`magnet_count`, `magnet_diameter`, `magnet_ring_fraction`), or the magnets miss each other.

### 🎯 Fit in your filament

Print one insert with `disable_chamfer` ticked, measure its wide face and compare it with `inner_opening_diameter` minus 0.2 mm. Raise `shrink_compensation` by the shortfall, or lower it by the excess. The value stays the same for every base size.

⚠️ Check the console for warnings:

- A magnet count above what fits on the ring renders the maximum instead: 3 on a 25 mm base, 5 on a 32 mm base, 14 on a 60 mm base.
- Floor plus magnet taller than the hollow sticks out below the base rim, so the model stands on the insert. The 25 mm base (2.5 mm hollow) takes at most a 0.4 mm floor under a 2 mm magnet.

An unmeasured base stops with an error naming the missing value.

### Geometry

- The insert tapers from the opening to the deep end, each measured diameter minus `KL_TOLERANCE` (0.2 mm) plus `shrink_compensation`. Both edges and the pocket openings carry a two-layer (0.4 mm) chamfer: the top eases the insert into the base, the bottom counters elephant foot, the pockets guide the magnets in.
- Magnet pockets open toward the model and reach down to the floor, so magnets sit as close to the tray as `floor_thickness` allows.
- The tray side carries 1 mm wide, two-layer grooves: a circle around each magnet with a 1 mm gap, and spokes from the centre, so you find the magnets on a finished base. The floor under each magnet stays intact.
- ⚠️ Magnet positions are the interface for painting handles and other mating parts: `magnet_layout()` derives them from `inner_diameter` and the magnets only, so print tuning never moves them. See [magnet-interface-for-painting-handles](../../docs/decisions/magnet-interface-for-painting-handles.md).

### Usage

```scad
include <base_insert/lib/base_insert.scad>

base_insert(inner_diameter = 21.38, inner_height = 2.5, inner_opening_diameter = 22.36);
base_insert(inner_diameter = 59.85, inner_height = 2.8, inner_opening_diameter = 61.53, magnet_count = 3);
echo(magnet_layout(59.85, 3));  // [3, 19.95]: magnet count and ring radius for mating parts
```

## 📸 Catalog

| Part | Preview |
|------|---------|
| Base Insert (25 mm base) | ![Base Insert](parts/renders/base_insert.png) |

Test prints in Bambu TPU for AMS for 60, 32 and 25 mm bases:

| Underside markings | Magnet pockets | Fitted in the bases |
|---|---|---|
| ![Underside markings](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/base_inserts_25_32_60_underside_markings.jpg) | ![Magnet pockets](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/base_inserts_25_32_60_magnet_pockets.jpg) | ![Fitted in the bases](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/base_inserts_25_32_60_fitted_in_bases.jpg) |
| **Magnets set** | **Under a Martian lead infantryman** | **Hanging from steel** |
| ![Magnets set](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/base_inserts_25_32_60_magnets_set.jpg) | ![Under a Martian lead infantryman](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/base_insert_25_under_martian_lead_infantryman.jpg) | ![Hanging from steel](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/base_insert_25_martian_lead_infantryman_hanging_from_steel.jpg) |

To generate or refresh previews:

```sh
scadm export-png models/base_insert/parts/base_insert.scad --colorscheme Metallic
```

## 📚 References

- [bases.json](../../data/bases.json): base sizes from the Warhammer Event Companion's Base Size Guide, plus measured inner dimensions
- [read-base-sizes-from-json](../../docs/decisions/read-base-sizes-from-json.md)
- [magnet-interface-for-painting-handles](../../docs/decisions/magnet-interface-for-painting-handles.md)

Citadel is a trademark of Games Workshop Limited. Not affiliated with Games Workshop.
