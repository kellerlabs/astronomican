# 🗃️ Painting Handle Top Bin

## 📌 What

A Gridfinity bin for [painting handle tops](../painting_handle_top/README.md) of one base size, or of one vehicle hull. Each top lies flat, arm up, in a pocket shaped like its disc. Bins of one depth stack with the [painting handle stand](../painting_handle_stand/README.md) on top.

## 🔧 How

1. Open `parts/painting_handle_top_bin.scad` in OpenSCAD, pick the base size in the **Customizer**, and keep `units_y` the same for every bin and the stand.
2. Leave `units_x` at `0` for the [auto width](#-auto-width), or set it.
3. Print feet down. Glue 6x2 mm magnets with CA glue, **North pole up**, into the feet and into the top magnet pockets, so bins stack and the stand holds on top. The 6.5 mm pockets don't hold a magnet without glue.

| Parameter | Default | Description |
|-----------|---------|-------------|
| `base` | `"25"` | A fully measured base: diameter for round bases, length x width for ovals |
| `units_x` | `0` | Grid units along X; `0` picks the [auto width](#-auto-width). A width too narrow for one top widens to the next that fits, with a warning |
| `units_y` | `5` | Grid units along Y, the same for every bin in a stack. A depth too shallow for one top deepens to the next that fits, with a warning |
| `units_z` | `0` | Height units, 7 mm each; `0` picks the lowest that stacks over the tops. Set it to line up with taller bins on the same grid level; a lower bin builds with a warning, below 2 units it rises to 2 to hold the floor |
| `wall_label` | `true` | Press the base size into the back wall |
| `debug_colors` | `false` | Color the bin parts and the pockets |
| `debug_anchors` | `false` | Show the BOSL2 anchors |

Top magnets follow the layout. A row or column whose arms would hit a top magnet is left out. Where the layout leaves a single row or column, an option higher up the table wins when its magnets clear every disc and arm, so a single 60 top gets front and back magnets in a 2x3 bin and corner magnets in a 2x2 one. Where left and right magnets would hit arms and cost tops, front and back magnets take over when they keep more; the bin echoes the overlap.

| Tops | Top magnets | Why |
|------|-------------|-----|
| Several rows and columns | every wall | Tops go in from the middle |
| One column, several rows | front and back | Holds a long bin at both ends |
| One row, several columns | left and right | The front and back stay free, so tops slide in |
| One | none | No room beside a single top |

### 🚜 Hull handle top bin

`parts/hull_painting_handle_top_bin.scad` stores [hull handle tops](../painting_handle_top/README.md#-hull-handle-top) in rectangular pockets.

| Parameter | Default | Description |
|-----------|---------|-------------|
| `hull` | `"Martian hover tank 65x54"` | Same as the handle top; a hull from `hulls.json` |
| `inner_length`, `inner_width` | `0` | Same as the handle top; `0` takes the value from `hulls.json` |
| `fit_clearance` | `0.6` | Same as the handle top |

The grid, label and debug parameters work as above, and so do the top magnet and auto width rules. For the Martian hover tank the smallest bin is 2x2 with one top. Five units deep, set `units_x` to `2` for three tops; the auto width is 3 and holds six. In a 3x5 bin the tops reach up to 8 mm under the top magnets: lower a top beside them, then slide it outward into its pocket.

### 📏 Auto width

`units_x = 0` takes the narrowest width that holds a column of tops, then one unit more when the wider bin leaves less space unused beside its columns. Columns count after the top magnets have taken theirs.

| Base | Depth | Narrowest | Unused | One unit wider | Unused | Auto width |
|------|-------|-----------|--------|----------------|--------|------------|
| 25 | 5 | 1x5, 7 tops | 14.5 mm | 2x5, 21 tops | 5.0 mm | 2 |
| 32 | 5 | 1x5, 6 tops | 8.0 mm | 2x5, 12 tops | 17.7 mm | 1 |
| 60 | 5 | 2x5, 3 tops | 17.4 mm | 3x5, 3 tops | 59.4 mm | 2 |
| 60x35.5 | 5 | 1x5, 3 tops | 5.2 mm | 2x5, 6 tops | 12.0 mm | 1 |
| 60x35.5 | 1 | 2x1, 1 top | 22.0 mm | 3x1, 2 tops | 3.7 mm | 3 |

- 25 in 2x5: the arms of the outer three columns would hit side magnets, so the bin takes front and back magnets, keeps all three and goes 2 wide.
- 60 in 3x5: a second column doesn't fit, so the extra unit only adds unused space.
- 60x35.5 one unit deep: the ovals lie lengthwise, one fits 2 wide, two fit 3 wide.

| 25 in 2x5 | 60 at 5 deep | 60x35.5 at 1 deep |
|-----------|--------------|-------------------|
| ![25 in 2x5, three columns](parts/renders/painting_handle_top_bin_width_25_2x5.png) | ![60, 2 wide](parts/renders/painting_handle_top_bin_width_60.png) | ![60x35.5 one deep, 3 wide](parts/renders/painting_handle_top_bin_width_oval_1_deep.png) |

⚠️ The depth caps the largest top: 4 units (the most an A1 mini prints) hold rounds up to 160 mm, the 170x109 oval needs 5.

### Geometry

- Pockets are as deep as the 4.2 mm disc, so a stored top sits flush, 0.2 mm wider than the disc all round, with a 1 mm lead-in chamfer. Pockets and arms keep 1.2 mm apart.
- The floor is 4.8 mm, three layers under each pocket over the gaps between the Gridfinity feet.
- With `units_z` at `0` the bin is just tall enough for the arms below a stacked bin's feet: four height units for every measured base.
- The size is pressed into every pocket floor, and into the back wall unless `wall_label` is off.

### 🔄 Oval orientation

Ovals lie whichever way holds more tops. A deep bin turns them long side along Y, one column of three in 1x5. A turned 60x35.5 oval doesn't fit a 1 unit deep bin, so there they lie long side along X, two side by side in 3x1.

| 60x35.5 at 5 deep, turned | 60x35.5 at 1 deep, lengthwise |
|---------------------------|-------------------------------|
| ![Ovals turned, one column](parts/renders/painting_handle_top_bin_magnets_front_back.png) | ![Ovals lengthwise, one row](parts/renders/painting_handle_top_bin_width_oval_1_deep.png) |

### Usage

```scad
include <painting_handle_top_bin/lib/painting_handle_top_bin.scad>

_disc = painting_handle_top_disc(round_base(25));
painting_handle_top_bin(_disc[0], _disc[1], label = "25");
```

```scad
include <painting_handle_top_bin/lib/hull_painting_handle_top_bin.scad>

hull_painting_handle_top_bin(inner_length = 65, inner_width = 54);
```

## 📸 Catalog

| Part | Preview |
|------|---------|
| Painting Handle Top Bin (25 mm, auto width 2x5, magnets front and back) | ![Painting Handle Top Bin](parts/renders/painting_handle_top_bin.png) |
| 25 mm, 1x1, no top magnets | ![One top, no top magnets](parts/renders/painting_handle_top_bin_magnets_none.png) |
| 25 mm, 2x1, magnets left and right | ![One row, magnets left and right](parts/renders/painting_handle_top_bin_magnets_sides.png) |
| 60x35.5 oval, 1x5, magnets front and back | ![One column, magnets front and back](parts/renders/painting_handle_top_bin_magnets_front_back.png) |
| Martian hover tank hull, 2x5, magnets along every wall | ![Hull Painting Handle Top Bin](parts/renders/hull_painting_handle_top_bin.png) |
| Martian hover tank hull, auto width 3x5 | ![Hull Painting Handle Top Bin, auto width](parts/renders/hull_painting_handle_top_bin_width_auto.png) |

| **60x35.5 in 2x1, corner magnets** | **Next to a 60x35.5 top** | **Top stored, arm up** |
|---|---|---|
| ![60x35.5 bin in 2x1 with corner magnets](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_top_bin/painting_handle_top_bin_60x35_2x1_empty_top_view.jpg) | ![60x35.5 bin next to a 60x35.5 handle top](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_top_bin/painting_handle_top_bin_60x35_2x1_next_to_oval_top.jpg) | ![60x35.5 handle top stored in its bin, arm up](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_top_bin/painting_handle_top_bin_60x35_2x1_oval_top_stored.jpg) |

To generate or refresh previews:

```sh
scadm export-png models/painting_handle_top_bin/parts/painting_handle_top_bin.scad --camera 0,0,0,50,0,25,480
scadm export-png models/painting_handle_top_bin/parts/painting_handle_top_bin.scad -D units_x=1 -D units_y=1 --camera 0,0,0,50,0,25,150 --output models/painting_handle_top_bin/parts/renders/painting_handle_top_bin_magnets_none.png
scadm export-png models/painting_handle_top_bin/parts/painting_handle_top_bin.scad -D units_x=2 -D units_y=1 --camera 0,0,0,50,0,25,260 --output models/painting_handle_top_bin/parts/renders/painting_handle_top_bin_magnets_sides.png
scadm export-png models/painting_handle_top_bin/parts/painting_handle_top_bin.scad -D 'base="60x35.5"' -D units_x=1 --camera 0,0,0,50,0,25,480 --output models/painting_handle_top_bin/parts/renders/painting_handle_top_bin_magnets_front_back.png
scadm export-png models/painting_handle_top_bin/parts/painting_handle_top_bin.scad -D units_x=2 --camera 0,0,0,50,0,25,480 --output models/painting_handle_top_bin/parts/renders/painting_handle_top_bin_width_25_2x5.png
scadm export-png models/painting_handle_top_bin/parts/painting_handle_top_bin.scad -D 'base="60"' --camera 0,0,0,50,0,25,480 --output models/painting_handle_top_bin/parts/renders/painting_handle_top_bin_width_60.png
scadm export-png models/painting_handle_top_bin/parts/painting_handle_top_bin.scad -D 'base="60x35.5"' -D units_y=1 --camera 0,0,0,50,0,25,260 --output models/painting_handle_top_bin/parts/renders/painting_handle_top_bin_width_oval_1_deep.png
scadm export-png models/painting_handle_top_bin/parts/hull_painting_handle_top_bin.scad -D units_x=2 --camera 0,0,0,50,0,25,480 --output models/painting_handle_top_bin/parts/renders/hull_painting_handle_top_bin.png
scadm export-png models/painting_handle_top_bin/parts/hull_painting_handle_top_bin.scad --camera 0,0,0,50,0,25,480 --output models/painting_handle_top_bin/parts/renders/hull_painting_handle_top_bin_width_auto.png
```

## 📚 References

- [Painting handle stand](../painting_handle_stand/README.md): stacks on top
- [painting-handle-storage](../../docs/decisions/painting-handle-storage.md)
- [hull-inserts](../../docs/decisions/hull-inserts.md)
- [HomeRacker Gridfinity](https://github.com/kellerlabs/homeracker/blob/main/models/gridfinity/README.md): the bin
