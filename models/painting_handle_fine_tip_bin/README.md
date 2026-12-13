# 🗃️ Painting Handle Fine Tip Bin

## 📌 What

A Gridfinity bin for [painting handle fine tips](../painting_handle_fine_tip/README.md) of any magnet size. Each tip stands tip up on a peg that plugs into its socket like a support end. Bins of one depth stack with the [painting handle stand](../painting_handle_stand/README.md) and the [top bins](../painting_handle_top_bin/README.md).

## 🔧 How

1. Open `parts/painting_handle_fine_tip_bin.scad` in OpenSCAD and keep `units_y` the same for every bin and the stand.
2. Leave `units_x` at `0` for the narrowest width that holds a column of tips, or set it.
3. Print feet down. Glue 6x2 mm magnets with CA glue, **North pole up**, into the feet and into the top magnet pockets, so bins stack.
4. A 1-unit bin holds a single column of tips: 9 at the default depth. Set `units_x` to `2` for 27.

| Parameter | Default | Description |
|-----------|---------|-------------|
| `units_x` | `0` | Grid units along X; `0` picks the narrowest width that holds a column of tips, one unit wider when that leaves less width unused |
| `units_y` | `5` | Grid units along Y, the same for every bin in a stack |
| `neck_length` | `8` | Neck length of the longest stored tips; sets the bin height: 6 units up to 8 mm, 8 units for 20 mm |
| `units_z` | `0` | Height units, 7 mm each; `0` picks the lowest that stacks over the tips with `neck_length`. Set it to line up with taller bins on the same grid level; a lower bin builds with a warning, below 2 units it rises to 2 to hold the pegs |
| `debug_colors` | `false` | Color the bin parts and the pegs |
| `debug_anchors` | `false` | Show the BOSL2 anchors |

### Geometry

- Pegs are 15 mm square and 6 mm high, with 2 mm rounded vertical edges and a 1 mm top chamfer, like a support end. They carry no size label, since tips of every magnet size share them.
- The 19.2 mm sockets sit 0.8 to 4 mm apart: each axis fits as many as the 0.8 mm minimum allows, then spreads them to fill the floor. Sockets keep clear of the top magnet islands, so a tip drops in past them. A 1x5 bin holds 9 tips, a 2x5 bin 27.
- Top magnets follow the [top bin rule](../painting_handle_top_bin/README.md): every wall for several rows and columns, front and back for a single column, left and right for a single row, none for a single tip.
- With `units_z` at `0` the bin is just tall enough for the tallest tip with `neck_length`, proud magnet included, so a stacked bin clears it.

### Usage

```scad
include <painting_handle_fine_tip_bin/lib/painting_handle_fine_tip_bin.scad>

painting_handle_fine_tip_bin();
painting_handle_fine_tip_bin(units_x = 3, units_y = 4);
```

## 📸 Catalog

| Part | Preview |
|------|---------|
| Fine tip bin (1x5, default, front and back magnets) | ![Painting Handle Fine Tip Bin 1x5](parts/renders/painting_handle_fine_tip_bin_1x5.png) |
| Fine tip bin (2x5, every wall) | ![Painting Handle Fine Tip Bin 2x5](parts/renders/painting_handle_fine_tip_bin.png) |

To generate or refresh previews:

```sh
scadm export-png models/painting_handle_fine_tip_bin/parts/painting_handle_fine_tip_bin.scad --camera 0,0,0,50,0,25,300 --output models/painting_handle_fine_tip_bin/parts/renders/painting_handle_fine_tip_bin_1x5.png
scadm export-png models/painting_handle_fine_tip_bin/parts/painting_handle_fine_tip_bin.scad -D units_x=2 --camera 0,0,0,50,0,25,330 --output models/painting_handle_fine_tip_bin/parts/renders/painting_handle_fine_tip_bin.png
```

## 📚 References

- [Painting handle fine tip](../painting_handle_fine_tip/README.md): the tips this bin holds
- [Painting handle stand](../painting_handle_stand/README.md): shares the spreading rule
- [painting-handle-storage](../../docs/decisions/painting-handle-storage.md)
- [HomeRacker Gridfinity](https://github.com/kellerlabs/homeracker/blob/main/models/gridfinity/README.md): the bin
