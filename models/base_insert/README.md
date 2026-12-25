# 🧲 Base Insert

## 📌 What

A round or oval insert that fills the hollow underside of a miniature base and holds 6x2 mm magnets, so the model sticks to a magnetized transport plate or other accessories. Vehicles without a base get a [hull insert](#-hull-insert) in their recessed underside.

## 🔧 How

1. Measure the base hollow: inner diameter (ovals: length and width) at the deep end and at the open rim, the inner height, any nub in the centre, ribs across the hollow and moulded marks. Add them to [data/bases.json](../../data/bases.json); round values also go into the Customizer.
2. Open `parts/base_insert.scad` in OpenSCAD, pick the base size in the **Customizer**. Magnet count and floor follow the base defaults unless you set them.
3. Print tray side down. Drop the magnets in **North pole up** and glue them with CA gel.
4. Dry-fit the insert into the base without glue. It has to sit flat. If it rocks, a moulding spike in the centre of the base hollow holds it up: cut it off with flush cutters, level the rest with a craft knife, and fit again.
5. Glue the insert into the base.

| Moulding spike in the base hollow | Cut flush |
|---|---|
| ![Moulding spike in the centre of a base hollow](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/injection_modling_spike.jpg) | ![Flush cutters after trimming the spike](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/base_insert_moulding_spike_trimmed_with_flush_cutters.jpg) |

| Parameter | Default | Description |
|-----------|---------|-------------|
| `base` | `"25"` | A fully measured base: diameter for round bases, length x width for ovals (`"60x35.5"`, `"105x70"`); looks up the measured values in `bases.json` |
| `inner_diameter` | `0` | Round bases only: measured inner diameter at the deep end; `0` takes the value from `bases.json` |
| `inner_opening_diameter` | `0` | Round bases only: measured inner diameter at the open rim; `0` takes the value from `bases.json`. Unmeasured gives a cylinder |
| `inner_height` | `0` | Measured inner height, also the insert height; `0` takes the value from `bases.json` |
| `material` | `"Bambu TPU for AMS (68D)"` | Filament from [materials.json](../../data/materials.json); the insert grows by its measured shrink so the print keeps a 0.2 mm gap. `"none"` prints at size |
| `shrink_percent` | `0` | Shrink of another filament, measured on a test print; `0` takes the material's value |
| `magnet_count` | `0` | Round: one magnet sits centred, more spread evenly on a ring, capped at what fits. Oval: 2 on the long axis or 4 in a cross; a base with `magnet_positions` takes exactly that many. `0` takes the base default from `bases.json` |
| `magnet_diameter` | `6` | Magnet diameter; the pocket adds 0.5 mm |
| `magnet_height` | `2` | Magnet height |
| `magnet_ring_fraction` | `0` | Ring radius as a fraction of the inner radius; `0` takes the shared 2/3. Mating parts need the same value |
| `floor_thickness` | `0` | Material between magnet and tray; each extra 0.2 mm layer weakens the pull. Floor plus magnet taller than the hollow makes the insert stick out below the rim. `0` takes the base default from `bases.json` |
| `debug_colors` | `false` | Color the magnet pockets red |
| `debug_anchors` | `false` | Show the BOSL2 anchors |
| `disable_chamfer` | `false` | Drop the chamfers on both edges and the pocket openings |

Base defaults: one magnet on a 0.4 mm floor up to 32 mm, then a 0.6 mm floor with one magnet at 40 mm, two at 50 mm and three from 60 mm. Ovals take a 0.6 mm floor with two magnets, four from 90 mm length.

⚠️ A [painting handle top](../painting_handle_top/README.md) or other mating part needs the same base size and magnet settings (`magnet_count`, `magnet_diameter`, `magnet_ring_fraction`), or the magnets miss each other.

> [!WARNING]
> Only two oval outline exponents are measured: 2.2 on the 60x35.5 and 2.1 on the 105x70. Every other oval assumes 2.2 and stays unverified until someone runs the fit gauge on it, see `inner_shape_exponent_note` in `bases.json`. The 105x70's nub height is assumed too, see `inner_nub_height_note`. Print one test insert before a batch.

### 🥚 Find an oval's outline

For developers measuring a new oval base; users take the exponent from `bases.json`. Measure the base's inner sizes into `bases.json` first: the gauge lists only ovals that have them. Print `parts/oval_fit_gauge.scad` for the oval base: five inserts from exponent 2 to 2.4, each labelled on its tray side. Press each into the base; the one that sits without rotating is the base's `inner_shape_exponent`.

Narrow down with `exponent_start`, `exponent_end` and `exponent_step` in the Customizer, for example 2.15 to 2.2 in steps of 0.05 once 2 rotates and 2.25 is too tight. The 60x35.5 settled at 2.2:

| Gauge set for 60x35.5 | 2: shoulders gap | 2.25: slightly too full | 2.75: doesn't fit |
|---|---|---|---|
| ![Gauge inserts from exponent 2 to 3](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/oval_fit_gauge_60x35_exponents_2_to_3.jpg) | ![Exponent 2 in the base](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/oval_fit_gauge_60x35_exponent_2_in_base.jpg) | ![Exponent 2.25 in the base](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/oval_fit_gauge_60x35_exponent_2_25_in_base.jpg) | ![Exponent 2.75 on the base](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/oval_fit_gauge_60x35_exponent_2_75_on_base.jpg) |
| **2.15: still a gap** | **2.2: fits** | | |
| ![Exponent 2.15 in the base](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/oval_fit_gauge_60x35_exponent_2_15_in_base.jpg) | ![Exponent 2.2 in the base](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/oval_fit_gauge_60x35_exponent_2_2_in_base.jpg) | | |

The 105x70 settled at 2.1:

| 2.2: binds at the shoulders | 2.15: fits, slightly full | 2.1: fits |
|---|---|---|
| ![Exponent 2.2 in the 105x70 base](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/oval_fit_gauge_105x70_exponent_2_2_in_base.jpg) | ![Exponent 2.15 in the 105x70 base](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/oval_fit_gauge_105x70_exponent_2_15_in_base.jpg) | ![Exponent 2.1 in the 105x70 base](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/oval_fit_gauge_105x70_exponent_2_1_in_base.jpg) |

### 🎯 Fit in your filament

Print one insert with `material` set to `"none"` and `disable_chamfer` ticked, then measure its wide face. Its shortfall against the modelled size (`inner_opening_diameter` minus 0.2 mm), divided by that size, is the shrink: times 100 it goes into `shrink_percent`, as a fraction into `materials.json`. A large base gives the most precise value.

⚠️ Check the console for warnings:

- A magnet count above what fits on the ring renders the maximum instead: 3 on a 25 mm base, 5 on a 32 mm base, 8 on a 40 mm base, 10 on a 50 mm base, 14 on a 60 mm base, 18 on an 80 mm base.
- Floor plus magnet taller than the hollow sticks out below the base rim, so the model stands on the insert. The 25 mm base (2.5 mm hollow) takes at most a 0.4 mm floor under a 2 mm magnet.

An unmeasured base stops with an error naming the missing value.

### 🚜 Hull insert

`parts/hull_insert.scad` prints a wedge for a vehicle with a recessed underside. Its model side follows the hull floor, which may tilt; its tray side stays parallel to the ground, 2 mm above the rim. Mating parts reach into that recess, which stops the vehicle from sliding off its magnets. The heights in the drawing are an example, measured on a Martian hover tank:

```text
        shallow end                       deep end
   hull floor ______________________________
             |  [6x2]   hull insert  [6x2]  |   9.6 mm to 11.6 mm above the rim
             |______________________________|   tray side
             |       2 mm for mating parts  |
   ==========+==============================+== rim, on the ground
```

1. Turn the vehicle upside down and measure the recess: width, the length to cover, and the depth from the rim to the hull floor at both ends. Measure the width at its narrowest, between ledges on the walls. Enter the values in the Customizer or add the hull to [data/hulls.json](../../data/hulls.json).
2. Print tray side down. Drop the magnets **North pole up** to the bottom of their shafts and glue them with CA gel.
3. Dry-fit with the arrow on the tray side pointing to the deep end, then glue the insert to the hull floor.

| Parameter | Default | Description |
|-----------|---------|-------------|
| `hull` | `"Martian hover tank 65x54"` | A hull from `hulls.json` (kit 59-20) |
| `inner_length`, `inner_width` | `0` | Measured recess size; `0` takes the value from `hulls.json` |
| `inner_height_deep`, `inner_height_shallow` | `0` | Measured depth from the rim to the hull floor at each end; `0` takes the value from `hulls.json` |
| `recess` | `2` | Distance from the rim up to the tray side. One that leaves too little height for floor and magnet shrinks with a warning |
| `floor_thickness` | `0` | Material between magnet and tray; `0` takes the hull default from `hulls.json`, 0.6 mm |
| `material` | `"none"` | Filament shrink as on the base insert. The first print came out at 54.40 mm from a 54.55 mm model, 0.3 % under size, so the hull insert prints at size by default |

`shrink_percent`, the magnet and the debug parameters work as on the base insert. The vertical edges are rounded by 2 mm, so the corners don't bulge in print. The four magnets sit in a rectangle at 2/3 of the inner length and width; mating parts take their positions from `hull_magnet_positions()`, like the [hull handle top](../painting_handle_top/README.md#-hull-handle-top). See [hull-inserts](../../docs/decisions/hull-inserts.md).

### Geometry

- The insert tapers from the opening to the deep end, each measured diameter minus `KL_TOLERANCE` (0.2 mm), scaled up by the material's shrink. Both edges and the pocket openings carry a two-layer (0.4 mm) chamfer: the top eases the insert into the base, the bottom counters elephant foot, the pockets guide the magnets in.
- Oval outlines are superellipses: exponent 2 is a true ellipse, higher values fill the shoulders. Each base stores its exponent as `inner_shape_exponent` in `bases.json`, 2 when unset, with `inner_shape_exponent_note` saying whether it was measured. Ovals taper from the measured opening to the deep end. Their magnets sit on an ellipse at 2/3 of the inner length and width, through `oval_magnet_layout()`.
- Magnet pockets open toward the model and reach down to the floor, so magnets sit as close to the tray as `floor_thickness` allows.
- A nub in the hollow's centre, listed in `bases.json`, gets a recess 0.2 mm larger all round, so the insert sits flush. Magnets keep clear of it and of each other: a single magnet becomes two on a ring, and a ring or oval ellipse too small for them widens, both with a warning. The handle top places its magnets the same way.
- Ribs across the hollow (`inner_grid`: the opening between them, rib width and height) get grooves 0.2 mm larger all round, running wall to wall. Magnets under a rib stop the render with an error.
- Moulded marks (`inner_marks`, groups of one diameter each) get two-layer recesses 0.2 mm larger all round, so marks standing slightly proud don't lift the insert. A mark may share its centre with a magnet; the 105x70 lists its 6 mm marks so they stay recessed under magnets smaller than the marks.
- A base with `magnet_positions` puts its magnets there in place of the ellipse. The 105x70 lists its four 6 mm moulded marks beside the grid, clear of the ribs; its two 8.5 mm marks get recesses.
- The tray side carries 1 mm wide, two-layer grooves: a circle around each magnet with a 1 mm gap, and spokes from the centre, so you find the magnets on a finished base. The floor under each magnet stays intact.
- ⚠️ Magnet positions are the interface for painting handles and other mating parts: `magnet_layout()` derives them from `inner_diameter` and the magnets only, so print tuning never moves them. See [magnet-interface-for-painting-handles](../../docs/decisions/magnet-interface-for-painting-handles.md).

### Usage

```scad
include <base_insert/lib/base_insert.scad>

base_insert(inner_diameter = 21.38, inner_height = 2.5, inner_opening_diameter = 22.36);
base_insert(inner_diameter = 59.85, inner_height = 2.8, inner_opening_diameter = 61.53, magnet_count = 3);
echo(magnet_layout(59.85, 3));  // [3, 19.95]: magnet count and ring radius for mating parts
oval_base_insert(inner_length = 54.62, inner_width = 30.16, inner_height = 2.83, inner_opening_length = 56.89, inner_opening_width = 31.75, shape_exponent = 2.2, inner_nub_diameter = 5.44, inner_nub_height = 0.82);
echo(oval_magnet_layout(54.62, 30.16, 2));  // [2, [18.21, 9.73]]: magnet count and ellipse semi-axes for mating parts
```

## 📸 Catalog

| Part | Preview |
|------|---------|
| Base Insert (25 mm base) | ![Base Insert](parts/renders/base_insert.png) |
| Base Insert (60x35.5 oval) | ![Base Insert oval](parts/renders/base_insert_60x35.png) |
| Base Insert (105x70 oval, model side with grid grooves) | ![Base Insert 105x70](parts/renders/base_insert_105x70.png) |
| Oval Fit Gauge (60x35.5, tray side) | ![Oval Fit Gauge](parts/renders/oval_fit_gauge.png) |
| Hull Insert (Martian hover tank) | ![Hull Insert](parts/renders/hull_insert.png) |

The Martian hover tank and its recessed underside:

| Martian hover tank | Underside, deep end at the bottom | Recess with the tilted hull floor |
|---|---|---|
| ![Martian hover tank](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/hull_insert_hover_tank.jpg) | ![Underside of the Martian hover tank](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/hull_insert_hover_tank_underside.jpg) | ![Recess of the Martian hover tank](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/hull_insert_hover_tank_recess.jpg) |

The insert printed in Bambu TPU for AMS slides in smoothly, its tray side 2.24 to 2.26 mm above the rim at every corner:

| Fitted in the hull, arrow to the deep end | Tray side | Model side with the magnet shafts | Wedge from the side |
|---|---|---|---|
| ![Hull insert fitted in the hull](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/hull_insert_hover_tank_fitted.jpg) | ![Tray side of the hull insert](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/hull_insert_hover_tank_tray_side.jpg) | ![Model side of the hull insert](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/hull_insert_hover_tank_model_side.jpg) | ![Hull insert from the side](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/hull_insert_hover_tank_wedge_side_view.jpg) |

Test prints in Bambu TPU for AMS for 60, 32 and 25 mm bases:

| Underside markings | Magnet pockets | Fitted in the bases |
|---|---|---|
| ![Underside markings](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/base_inserts_25_32_60_underside_markings.jpg) | ![Magnet pockets](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/base_inserts_25_32_60_magnet_pockets.jpg) | ![Fitted in the bases](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/base_inserts_25_32_60_fitted_in_bases.jpg) |
| **Magnets set** | **Under a Martian lead infantryman** | **Hanging from steel** |
| ![Magnets set](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/base_inserts_25_32_60_magnets_set.jpg) | ![Under a Martian lead infantryman](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/base_insert_25_under_martian_lead_infantryman.jpg) | ![Hanging from steel](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/base_insert_25_martian_lead_infantryman_hanging_from_steel.jpg) |
| **Grooves on a 60 mm insert** | **Nub in a 60x35.5 oval base** | **Oval insert with its nub recess** |
| ![Grooves on a 60 mm insert](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/base_insert_60_magnet_markings.jpg) | ![Nub in a 60x35.5 oval base](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/base_60x35_hollow_with_nub.jpg) | ![Oval insert with its nub recess](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/base_insert_60x35_nub_recess_next_to_martian_lead_infantryman.jpg) |
| **105x70 insert next to the base underside** | **105x70 insert in its base, marks on top** | |
| ![105x70 insert next to the base underside](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/base_insert_105x70_magnets_set_next_to_base_underside.jpg) | ![105x70 insert in its base](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/base_insert_105x70_in_base_with_markings.jpg) | |
| **80 mm insert with 1 % shrink compensation in its base** | **Same insert, turned** | |
| ![80 mm insert in its base](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/base_insert_80_shrink_compensated_in_base.jpg) | ![80 mm insert in its base, turned](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/base_insert/base_insert_80_shrink_compensated_in_base_turned.jpg) | |

To generate or refresh previews:

```sh
scadm export-png models/base_insert/parts/base_insert.scad --colorscheme Metallic
scadm export-png models/base_insert/parts/base_insert.scad --colorscheme Metallic -D 'base="60x35.5"' --camera 0,0,0,55,0,25,110 --output models/base_insert/parts/renders/base_insert_60x35.png
scadm export-png models/base_insert/parts/base_insert.scad --colorscheme Metallic -D 'base="105x70"' --camera 0,0,0,0,0,0,130 --output models/base_insert/parts/renders/base_insert_105x70.png
scadm export-png models/base_insert/parts/oval_fit_gauge.scad --colorscheme Metallic --camera 0,0,0,180,0,0,260
scadm export-png models/base_insert/parts/hull_insert.scad --colorscheme Metallic --camera 0,0,4,60,0,20,220
```

## 📚 References

- [bases.json](../../data/bases.json): base sizes from the Warhammer Event Companion's Base Size Guide, plus measured inner dimensions
- [hulls.json](../../data/hulls.json): measured vehicle hulls
- [materials.json](../../data/materials.json): measured filament shrink
- [read-base-sizes-from-json](../../docs/decisions/read-base-sizes-from-json.md)
- [magnet-interface-for-painting-handles](../../docs/decisions/magnet-interface-for-painting-handles.md)
- [oval-base-inserts](../../docs/decisions/oval-base-inserts.md)
- [hull-inserts](../../docs/decisions/hull-inserts.md)

Citadel is a trademark of Games Workshop Limited. Not affiliated with Games Workshop.
