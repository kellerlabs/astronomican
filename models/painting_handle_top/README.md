# 🎨 Painting Handle Top

## 📌 What

A magnetic handle top for round and oval bases that holds a based model by its [base insert](../base_insert/README.md) while you paint. A standard [HomeRacker](https://github.com/kellerlabs/homeracker) support plugs into its socket as the handle. Vehicles on a [hull insert](../base_insert/README.md#-hull-insert) get a [rectangular one](#-hull-handle-top).

## 🔧 How

1. Open `parts/painting_handle_top.scad` in OpenSCAD and pick the same base size and magnet settings as the insert in the **Customizer**.
2. Print magnet face down in PLA, no supports needed.
3. Glue 6x2 mm magnets in flush with CA glue, **North pole up**, so they pull the insert's magnets. The 6.5 mm pockets don't hold a magnet without glue.
4. Plug a 5 to 6 unit HomeRacker support into the socket and secure it with a lockpin through either pair of holes.

| Parameter | Default | Description |
|-----------|---------|-------------|
| `base` | `"25"` | A fully measured base: diameter for round bases, length x width for ovals (`"60x35.5"`, `"105x70"`); looks up the measured values and the oval outline in `bases.json` |
| `inner_diameter` | `0` | Round bases only: measured inner diameter at the deep end; places the magnets. `0` takes the value from `bases.json` |
| `inner_opening_diameter` | `0` | Round bases only: measured inner diameter at the open rim; sets the disc size. `0` takes the value from `bases.json`, `inner_diameter` if unmeasured |
| `magnet_count` | `0` | Same as the insert; capped at what fits, ovals take 2 or 4 and fall back to those with a warning. `0` takes the base default from `bases.json` |
| `magnet_diameter` | `6` | Magnet diameter; the pocket adds 0.5 mm |
| `magnet_height` | `2` | Magnet height, up to 2 mm; the pocket adds one 0.2 mm layer for its sagging ceiling |
| `magnet_ring_fraction` | `0` | Same as the insert; `0` takes the shared 2/3 |
| `debug_colors` | `false` | Color the disc green, the transition blue, and pockets, socket and lockpin holes red |
| `debug_anchors` | `false` | Show the BOSL2 anchors |
| `disable_chamfer` | `false` | Drop the disc and pocket chamfers |

⚠️ Base size and every magnet setting (`magnet_count`, `magnet_diameter`, `magnet_ring_fraction`) must match the insert exactly, or the magnets miss each other. Both parts place magnets with the insert's `magnet_layout()` or `oval_base_magnet_positions()`, which takes a base's listed `magnet_positions` where `bases.json` has them.

### 🚜 Hull handle top

`parts/hull_painting_handle_top.scad` holds a vehicle by its hull insert. Its rectangular disc reaches 2 mm into the hull and rests on the insert, so the hull's walls keep the vehicle from sliding. The other 2.2 mm, the ribs and the socket stay outside, and the rim hangs free to paint. Print and assemble it like the round tops.

| Parameter | Default | Description |
|-----------|---------|-------------|
| `hull` | `"Martian hover tank 65x54"` | Same as the insert; a hull from `hulls.json` |
| `inner_length`, `inner_width` | `0` | Same as the insert; `0` takes the value from `hulls.json` |
| `recess` | `2` | Same as the insert; warns from 4.2 mm, where the whole disc disappears in the hull |
| `fit_clearance` | `0.6` | Gap between handle top and hull walls, both sides together. Raise it if the top binds |

The magnet and debug parameters work as on the round tops. Both parts place their four magnets with `hull_magnet_positions()`.

### Geometry

- The disc is as wide as the insert's tray side; oval discs share the insert's superellipse outline. Its pockets are one layer deeper than the magnet, since the bridged pocket ceiling sags about that much when printed face down, and 2 mm of material separates them from the socket.

  | Without the extra layer | With it |
  |---|---|
  | ![Base sitting on a gap above a proud magnet](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_top/magnet_holes_sagging_no_additional_layer_height.jpg) | ![Base sitting flush on the top](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_top/painting_handle_top_25_flush_with_extra_layer.jpg) |
  | The sagging ceiling pushes the magnet proud and the base sits on a gap | The magnet sits flush and the base rests on the top |
- The socket is a HomeRacker connector arm (19.2 mm square, 15 mm deep) with lockpin holes in both axes.
- Every disc is 4.2 mm thick, whatever the base, so tops of one size are alike in the [handle top bins](../painting_handle_top_bin/README.md); magnets above 2 mm don't fit. A cross of 3 mm wide, 2 mm high ribs runs from the arm to the rim, with rounded ends and a 0.4 mm top chamfer; 25 mm tops have too little room and go without.
- The arm sits inside the disc's footprint wherever it fits, so spray reaches the whole base. Where the arm's corners reach past the disc (25 mm bases), a short round-to-square transition carries the corners at no more than 45°.

### Usage

```scad
include <painting_handle_top/lib/painting_handle_top.scad>

painting_handle_top(inner_diameter = 21.38, inner_opening_diameter = 22.36);
painting_handle_top(inner_diameter = 59.85, inner_opening_diameter = 61.53, magnet_count = 3);
oval_painting_handle_top(inner_length = 54.62, inner_width = 30.16, inner_opening_length = 56.89, inner_opening_width = 31.75, shape_exponent = 2.2);

include <painting_handle_top/lib/hull_painting_handle_top.scad>

hull_painting_handle_top(inner_length = 65, inner_width = 54);
```

## 📸 Catalog

| Part | Socket side | Magnet side |
|------|-------------|-------------|
| 25 mm base | ![Painting Handle Top 25 mm](parts/renders/painting_handle_top_25.png) | ![Painting Handle Top 25 mm magnet side](parts/renders/painting_handle_top_25_bottom.png) |
| 60 mm base | ![Painting Handle Top 60 mm](parts/renders/painting_handle_top_60.png) | ![Painting Handle Top 60 mm magnet side](parts/renders/painting_handle_top_60_bottom.png) |
| 60x35.5 oval | ![Painting Handle Top 60x35.5](parts/renders/painting_handle_top_60x35.png) | ![Painting Handle Top 60x35.5 magnet side](parts/renders/painting_handle_top_60x35_bottom.png) |
| Martian hover tank hull | ![Hull Painting Handle Top](parts/renders/hull_painting_handle_top.png) | ![Hull Painting Handle Top magnet side](parts/renders/hull_painting_handle_top_bottom.png) |

Test prints in PLA for 25, 32 and 60 mm bases:

| Magnet pockets | With supports and lockpins | Magnets glued in |
|---|---|---|
| ![Magnet pockets](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_top/painting_handle_tops_25_32_60_magnet_pockets.jpg) | ![With supports and lockpins](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_top/painting_handle_tops_25_32_60_with_supports_and_lockpins.jpg) | ![Magnets glued in, with a magnet pen](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_top/painting_handle_tops_25_32_60_assembled_with_magnet_pen.jpg) |
| **Setting glued magnets with a magnet pen** | **Upside down on a 25 mm top** | **Rim free to paint** |
| ![Setting glued magnets with a magnet pen](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_top/painting_handle_top_setting_magnets_with_magnet_pen.jpg) | ![Upside down on a 25 mm top](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_top/painting_handle_top_25_martian_lead_infantryman_upside_down.jpg) | ![The base rim stays free to paint](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_top/painting_handle_top_32_undershot_rim_free_to_paint.jpg) |
| **32 mm top next to an unpainted model** | **Mounted** | |
| ![32 mm top next to an unpainted model](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_top/painting_handle_top_32_next_to_unpainted_martian_artisan.jpg) | ![Unpainted model mounted on a 32 mm top](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_top/painting_handle_top_32_unpainted_martian_artisan_mounted.jpg) | |
| **60x35.5 oval top next to a painted model** | **Mounted on the oval top** | **25, 32, 60x35.5 and 60 mm tops** |
| ![60x35.5 oval top next to a painted model](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_top/painting_handle_top_60x35_next_to_painted_martian_marksman.jpg) | ![Painted model mounted on the 60x35.5 oval top](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_top/painting_handle_top_60x35_painted_martian_marksman_mounted.jpg) | ![25, 32, 60x35.5 and 60 mm tops side by side](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_top/painting_handle_tops_25_32_60x35_60_lineup.jpg) |

The hull handle top printed for the Martian hover tank, its size label added in the slicer:

| Socket side | Magnet side | Seated in the hull | Primed tank drying in the stand |
|---|---|---|---|
| ![Hull handle top, socket side](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_top/hull_painting_handle_top_65x54_socket_side.jpg) | ![Hull handle top, magnet side](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_top/hull_painting_handle_top_65x54_magnet_side.jpg) | ![Hull handle top seated in the Martian hover tank](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_top/hull_painting_handle_top_65x54_seated_in_hover_tank.jpg) | ![Primed Martian hover tank drying in the stand](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_stand/painting_handle_stand_primed_hover_tank_drying.jpg) |

To generate or refresh previews:

```sh
scadm export-png models/painting_handle_top/parts/painting_handle_top.scad -D 'base="25"' --camera 0,0,10,55,0,35,80 --output models/painting_handle_top/parts/renders/painting_handle_top_25.png
scadm export-png models/painting_handle_top/parts/painting_handle_top.scad -D 'base="25"' --camera 0,0,10,125,0,35,80 --output models/painting_handle_top/parts/renders/painting_handle_top_25_bottom.png
scadm export-png models/painting_handle_top/parts/painting_handle_top.scad -D 'base="60"' --camera 0,0,10,55,0,35,140 --output models/painting_handle_top/parts/renders/painting_handle_top_60.png
scadm export-png models/painting_handle_top/parts/painting_handle_top.scad -D 'base="60"' --camera 0,0,10,108,0,35,120 --output models/painting_handle_top/parts/renders/painting_handle_top_60_bottom.png
scadm export-png models/painting_handle_top/parts/painting_handle_top.scad -D 'base="60x35.5"' --camera 0,0,10,55,0,35,120 --output models/painting_handle_top/parts/renders/painting_handle_top_60x35.png
scadm export-png models/painting_handle_top/parts/painting_handle_top.scad -D 'base="60x35.5"' --camera 0,0,10,108,0,35,110 --output models/painting_handle_top/parts/renders/painting_handle_top_60x35_bottom.png
scadm export-png models/painting_handle_top/parts/hull_painting_handle_top.scad --camera 0,0,8,55,0,35,190
scadm export-png models/painting_handle_top/parts/hull_painting_handle_top.scad --camera 0,0,8,125,0,35,190 --output models/painting_handle_top/parts/renders/hull_painting_handle_top_bottom.png
```

## 📚 References

- [Painting handle stand](../painting_handle_stand/README.md) and [top bin](../painting_handle_top_bin/README.md): drying and storage
- [Painting handle fine tip](../painting_handle_fine_tip/README.md): the same socket for magnetized parts

- [Base insert](../base_insert/README.md): the magnets this handle top meets
- [magnet-interface-for-painting-handles](../../docs/decisions/magnet-interface-for-painting-handles.md)
- [hull-inserts](../../docs/decisions/hull-inserts.md)
- [HomeRacker core](https://github.com/kellerlabs/homeracker/blob/main/models/core/README.md): supports and lockpins
