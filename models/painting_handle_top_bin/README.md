# 🗃️ Painting Handle Top Bin

## 📌 What

A Gridfinity bin for [painting handle tops](../painting_handle_top/README.md) of one base size. Each top lies flat, arm up, in a pocket shaped like its disc. Bins of one depth stack with the [painting handle stand](../painting_handle_stand/README.md) on top.

## 🔧 How

1. Open `parts/painting_handle_top_bin.scad` in OpenSCAD, pick the base size in the **Customizer**, and keep `units_y` the same for every bin and the stand.
2. Leave `units_x` at `0` for the width that stores the most tops per unit, or set it.
3. Print feet down. Press 6x2 mm magnets into the feet and into the top magnet pockets, so bins stack and the stand holds on top.

| Parameter | Default | Description |
|-----------|---------|-------------|
| `base` | `"25"` | A fully measured base: diameter for round bases, length x width for ovals |
| `units_x` | `0` | Grid units along X; `0` picks the width that stores the most tops per unit. A width too narrow for one top widens to the next that fits, with a warning |
| `units_y` | `5` | Grid units along Y, the same for every bin in a stack. A depth too shallow for one top deepens to the next that fits, with a warning |
| `debug_colors` | `false` | Color the bin parts and the pockets |
| `debug_anchors` | `false` | Show the BOSL2 anchors |

| Base | Auto width | Tops | Top magnets |
|------|------------|------|-------------|
| 25 | 5x5 | 49 | perimeter |
| 32 | 1x5 | 5 | front and back |
| 60 | 2x5 | 2 | front and back |
| 60x35.5 | 1x5 | 3 | front and back |

Top magnets follow the layout, and pockets keep clear of them:

| Tops | Top magnets | Why |
|------|-------------|-----|
| One | none | No room beside a single top |
| One row, several columns | left and right | The front and back stay free, so tops slide in |
| One column, several rows | front and back | Holds a long bin at both ends; tops still go in at an angle |
| Several rows and columns | every wall | Tops go in from the middle |

⚠️ The depth caps the largest top: 4 units (the most an A1 mini prints) hold rounds up to 160 mm, the 170x109 oval needs 5.

### Geometry

- Pockets are as deep as the 4.2 mm disc, so a stored top sits flush, 0.2 mm wider than the disc all round, with a 1 mm lead-in chamfer. Pockets and arms keep 1.2 mm apart. Ovals turn by 90° when that fits more.
- The floor is 4.8 mm, three layers under each pocket over the gaps between the Gridfinity feet.
- The bin is just tall enough for the arms below a stacked bin's feet: four height units for every measured base.
- The size is pressed into the front wall and into every pocket floor.

### Usage

```scad
include <painting_handle_top_bin/lib/painting_handle_top_bin.scad>

_disc = painting_handle_top_disc(round_base(25));
painting_handle_top_bin(_disc[0], _disc[1], label = "25");
```

## 📸 Catalog

| Part | Preview |
|------|---------|
| Painting Handle Top Bin (25 mm, 5x5, magnets on every wall) | ![Painting Handle Top Bin](parts/renders/painting_handle_top_bin.png) |
| 25 mm, 1x1, no top magnets | ![One top, no top magnets](parts/renders/painting_handle_top_bin_magnets_none.png) |
| 25 mm, 2x1, magnets left and right | ![One row, magnets left and right](parts/renders/painting_handle_top_bin_magnets_sides.png) |
| 60x35.5 oval, 1x5, magnets front and back | ![One column, magnets front and back](parts/renders/painting_handle_top_bin_magnets_front_back.png) |

To generate or refresh previews:

```sh
scadm export-png models/painting_handle_top_bin/parts/painting_handle_top_bin.scad --camera 0,0,0,50,0,25,450
scadm export-png models/painting_handle_top_bin/parts/painting_handle_top_bin.scad -D units_x=1 -D units_y=1 --camera 0,0,0,50,0,25,150 --output models/painting_handle_top_bin/parts/renders/painting_handle_top_bin_magnets_none.png
scadm export-png models/painting_handle_top_bin/parts/painting_handle_top_bin.scad -D units_x=2 -D units_y=1 --camera 0,0,0,50,0,25,260 --output models/painting_handle_top_bin/parts/renders/painting_handle_top_bin_magnets_sides.png
scadm export-png models/painting_handle_top_bin/parts/painting_handle_top_bin.scad -D 'base="60x35.5"' --camera 0,0,0,50,0,25,480 --output models/painting_handle_top_bin/parts/renders/painting_handle_top_bin_magnets_front_back.png
```

## 📚 References

- [Painting handle stand](../painting_handle_stand/README.md): stacks on top
- [painting-handle-storage](../../docs/decisions/painting-handle-storage.md)
- [HomeRacker Gridfinity](https://github.com/kellerlabs/homeracker/blob/main/models/gridfinity/README.md): the bin
