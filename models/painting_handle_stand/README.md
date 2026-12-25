# 🧺 Painting Handle Stand

## 📌 What

A Gridfinity bin with a solid floor full of support holes, so [painting handles](../painting_handle_top/README.md) on [HomeRacker](https://github.com/kellerlabs/homeracker) supports stand upright to dry. Spare supports lie flat inside between paint jobs.

## 🔧 How

1. Open `parts/painting_handle_stand.scad` in OpenSCAD and set the grid in the **Customizer**. Keep `units_y` at the depth of your [handle top bins](../painting_handle_top_bin/README.md) (5 by default) so they stack.
2. Print feet down. Glue 6x2 mm magnets with CA glue, **North pole up**, into the feet, which hold the stand on top of a handle top bin (turn `magnet_holes` off for plain feet), and into the top magnet pockets along every wall for a bin on top. The 6.5 mm pockets don't hold a magnet without glue.
3. Drop a support into a hole. A painted model on its handle stands there to dry.

| Parameter | Default | Description |
|-----------|---------|-------------|
| `units_x` | `5` | Grid units along X, 42 mm each, at least 2 |
| `units_y` | `5` | Grid units along Y, at least 2 |
| `units_z` | `0` | Height units, 7 mm each; `0` picks 6, the lowest with room for supports lying flat. Set it to line up with taller bins on the same grid level; a lower stand builds with a warning, below 3 units it rises to 3 to hold the floor |
| `magnet_holes` | `true` | 6x2 mm magnet pockets in each cell's bottom corners |
| `debug_colors` | `false` | Color the bin parts and the holes |
| `debug_anchors` | `false` | Show the BOSL2 anchors |
| `disable_chamfer` | `false` | Drop the hole chamfers |

### Geometry

- The stand is a HomeRacker Gridfinity bin with walls, stacking lip, optional magnet feet and perimeter top magnets. Its floor is 15.6 mm thick, so every hole sits above the Gridfinity feet, wherever it falls.
- Holes are 15.3 mm square, 0.3 mm looser than HomeRacker's fit so supports glide in and out, 15 mm deep over three layers, with a 2 mm funnel chamfer.
- Each axis takes as many holes as fit with 0.8 mm between neighbouring funnels, then widens the gaps up to 2 mm to fill the floor between the top magnets. Neighbouring 19.2 mm handle top arms never touch; models on bases wider than about 20 mm skip a hole. A 2x2 stand takes 4 handles, 3x3 takes 25, the default 5x5 takes 81.
- ⚠️ Neighbouring handle tops collide when their centres sit closer than one disc width: 60 mm tops (61.3 mm discs) need three holes between centres along a row or column, 63.9 mm.

### Usage

```scad
include <painting_handle_stand/lib/painting_handle_stand.scad>

painting_handle_stand(5, 5);
```

## 📸 Catalog

| Part | Preview |
|------|---------|
| Painting Handle Stand (5x5) | ![Painting Handle Stand](parts/renders/painting_handle_stand.png) |

A printed 5x5 stand with handles and tops:

| Front | Top view | Loaded with tops |
|---|---|---|
| ![5x5 stand from the front](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_stand/painting_handle_stand_5x5_front_with_models.jpg) | ![5x5 stand from above](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_stand/painting_handle_stand_5x5_top_view_with_models_and_tops.jpg) | ![5x5 stand loaded with tops](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_stand/painting_handle_stand_5x5_loaded_with_tops.jpg) |
| **Primed Martian hover tank drying** | | |
| ![Primed Martian hover tank drying in the stand](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_stand/painting_handle_stand_primed_hover_tank_drying.jpg) | | |

To generate or refresh previews:

```sh
scadm export-png models/painting_handle_stand/parts/painting_handle_stand.scad --camera 0,0,0,50,0,25,450
```

## 📚 References

- [Painting handle top bin](../painting_handle_top_bin/README.md): stores the tops below the stand
- [painting-handle-storage](../../docs/decisions/painting-handle-storage.md)
- [HomeRacker Gridfinity](https://github.com/kellerlabs/homeracker/blob/main/models/gridfinity/README.md): the bin
