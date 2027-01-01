# 🚚 Army Tray

## 📌 What

A Gridfinity tray that carries one unit of magnetized models in a [HomeRacker crate](https://github.com/kellerlabs/homeracker/blob/main/models/crates/README.md), on round and oval bases of mixed sizes. Two end walls hold a HomeRacker support as the handle, so the whole unit comes out without touching a model.

> [!NOTE]
> Test-printed as a 1x7 tray, the tray itself in TPU. With ten models aboard it stands firmly on its magnets in a 5x7 crate and lifts out by the handle. A crate stacked on top of it is not tested yet.

## 🔧 How

1. Open `parts/army_tray.scad` in OpenSCAD. In the **Customizer**, enter the tallest model and the number of models per base size. The console shows the tray's size, the support and the lock pins it needs.
2. Set `part` to `print` before you export. It lays out everything you need: tray, walls, handle support, lock pins and label. The tray prints feet down, the walls lie on their outer face. If you have HomeRacker supports and lock pins, export `tray`, `wall` (print it twice) and `label` on their own. Use a rigid filament such as PLA or PETG, a tray in TPU bends too much.
3. Glue 6x2 mm magnets with CA glue, **North pole up**, into the recesses and into the four corner pockets of the feet.
4. Put a wall on one end of the tray and push the lock pins in from the sides until they stop.
5. Slide the support into the wall's socket, put the second wall on and secure the support with a lock pin at each end. The console and the table on the walls show the hole for each end, see [handle holes](#-handle-holes). Push a pin into B from below.

| Parameter | Default | Description |
|-----------|---------|-------------|
| `part` | `assembly` | `assembly`, `print` (all parts laid out), `tray`, `wall`, `support`, `lockpins` or `label` |
| `model_height` | `50` | Tallest model of the unit, base included |
| `height_clearance` | `20` | Room between the tallest model and the handle, for fingers and for lifting a model off its magnets |
| `units_y_max` | `5` | Largest depth in 42 mm units. A 256 mm bed prints crates up to 5 units, larger ones up to 7. Trays of 8 and 9 stand on a baseplate, crates end at 7 |
| `count_<size>` | `0` | Number of models on this base size |
| `clearance_<size>` | `1` | Space around each base of this size; `0` puts them base to base |
| `recess_depth` | `1.6` | How deep a base sinks in |
| `grid_magnets` | `corners` | Magnet pockets in the feet: `corners`, `all` or `none` |
| `label_text` | empty | Name of the unit on a [label](#%EF%B8%8F-label) on the handle |
| `label_font` | `Orbitron` | `Orbitron` or `Source Code Pro` |
| `label_text_size` | `8` | Shrinks where the text is too long for the handle |
| `debug_colors` | `false` | Color the parts |
| `debug_anchors` | `false` | Show the BOSL2 anchors |
| `disable_chamfer` | `false` | Drop the chamfers |

⚠️ Keep `grid_magnets` on `corners`. With magnets in every cell a tray holds much harder than its models do, and they can fall over when it lets go.

### 📏 Clearance

- The gap between two bases is the sum of their clearances, 2 mm by default.
- 🔄 Turn models so that weapons point into a gap or along the tray, also away from trays next to it. Models on a single magnet turn freely. Round bases with several magnets get twice as many pockets, so a 60 mm base turns in steps of 60°. Only fill the pockets you use.
- Ovals only turn by 180°. Point weapons that reach past the base away from the wall.
- Raise the clearance when turning isn't enough.

### 🧮 Tray sizes

With 1 mm of clearance:

| Unit | Up to 5 deep | Up to 7 deep |
|---|---|---|
| 9 on 25 mm and 1 on 60x35.5 mm | 2x4 | 1x7 |
| 10 on 25 mm | 2x3 | 1x6 |
| 20 on 25 mm | 2x5 | 2x5 |
| 5 on 32 mm | 1x5 | 1x5 |
| 10 on 32 mm | 2x5 | 2x5 |
| 2 on 60 mm and 1 on 32 mm | 2x5 | 2x5 |
| 4 on 60 mm | 3x5 | 2x7 |

The tray takes the fewest units along X, then the fewest along Y. All ovals lie along X or all along Y, whichever gives the smaller tray.

### 📍 Handle holes

Both walls are the same part and fit trays of any depth. They depend on the tray's width and height. Each socket has three lock pin holes, A, B and C:

| Depth | Support units | One wall | Other wall |
|---|---|---|---|
| 2 | 5 | A | C |
| 3 | 8 | A | B |
| 4 | 11 | A | A |
| 5 | 13 | C | C |
| 6 | 16 | B | C |
| 7 | 19 | A | C |
| 8 | 22 | A | B |
| 9 | 25 | A | A |

The outer face of each wall shows this table: `GF` is the tray's depth in Gridfinity units, `HR` the support's length in HomeRacker units. Walls with less than 51 mm of straight side have no room for it.

![Handle hole table on the outer face of a wall](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/army_tray/army_tray_wall_handle_hole_table.jpg)

The support needs holes in one direction, turned sideways in the handle. Depths 3, 6 and 8 use hole B, which takes its pin from below, so theirs has holes in both directions (`x_holes` in HomeRacker).

### 🏷️ Label

A [HomeRacker sleeve](https://github.com/kellerlabs/homeracker/blob/main/models/sleeve/README.md) with the unit's name clips onto the handle from above and ends flush with the sockets. Two headless lock pins hold it, one on a label of one unit.

- It grows with the text in 15 mm steps, up to the space between the sockets:

  | Depth | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
  |---|---|---|---|---|---|---|---|---|
  | Longest label in support units | 2 | 4 | 7 | 11 | 13 | 16 | 18 | 21 |

- Text that is too long shrinks down to size 5. ⚠️ Letters that still don't fit are cut off, and the console shows a warning.
- The uppercase letters sit in the middle of its width.
- It prints text down without supports.
- Two ways to a second color:
  - **3MF**: Bambu Studio asks for a filament per color. OpenSCAD exports the text as colored faces, and the slicer colors 3 layers of its 1 mm depth. ⚠️ Set walls and infill by hand.
  - **STL**: the sleeve comes out blank, in the length the text needs. Add the text in the slicer, where you choose its depth.
- `scadm install` downloads both fonts. OpenSCAD replaces a missing font without a warning.

### Geometry

- Base sizes with a section in the Customizer have a measured outer size in [bases.json](../../data/bases.json). A recess is 0.5 mm wider than the base.
- The magnet pockets in the feet are 2.4 mm deep, so 2 mm magnets stay flush when the pocket's ceiling sags.
- Magnets per base follow the [base insert](../base_insert/README.md) defaults. ⚠️ Inserts with another `magnet_count` don't match.
- Tray and handle together are a multiple of 7 mm high, rounded up. The console's height units are the lowest crate that takes them. In a crate of exactly that height, the handle sockets touch the crate or lid above, which keeps the tray down.
- Each wall holds the tray with two lock pins, on trays of one unit width with one in the middle. All walls narrow toward the pins, so a finger gets to the grips outside a crate.
- The walls slope at 45° from the handle's socket down to the sides, at most down to the height of the tallest model. Walls too wide for that end in a flat top.
- Sleeves and sockets have a 0.8 mm lead-in for the blocks on the tray and for the support.
- The holes are HomeRacker lock pin holes with 2 mm of material around them. Crossed ribs keep the 1.2 mm walls from twisting.
- The support ends up to 6.1 mm before each wall and sits at least 13.5 mm deep in the sockets. The handle is up to 3 mm off the middle.

### Usage

```scad
include <army_tray/lib/army_tray.scad>

groups = [army_tray_group(round_base(25), 9), army_tray_group(oval_base(60, 35.5), 1)];
army_tray_assembly(groups, army_tray_layout(groups, units_y_max = 7), army_tray_height(50), 50);
```

## 📸 Catalog

| Part | Preview |
|------|---------|
| Army Tray for 9 models on 25 mm bases and 1 on a 60x35.5 mm oval | ![Army Tray](parts/renders/army_tray.png) |

To refresh the preview:

```sh
scadm export-png models/army_tray/parts/army_tray.scad -D count_25=9 -D count_60x35=1 -D units_y_max=7 -D 'label_text="Martian Infantry"' --colorscheme Metallic --camera 0,0,45,60,0,35,650
```

| **Ten Martian infantry models on a 1x7 tray** | **Turned so that weapons point into gaps** |
|---|---|
| ![Ten Martian infantry models on a 1x7 tray](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/army_tray/army_tray_1x7_martian_infantry_aboard.jpg) | ![Turned so that weapons point into gaps](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/army_tray/army_tray_1x7_martian_infantry_top_view.jpg) |

| **With handle and label** | **Side view with the lock pins** |
|---|---|
| ![With handle and label](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/army_tray/army_tray_1x7_martian_infantry_with_label.jpg) | ![Side view with the lock pins](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/army_tray/army_tray_1x7_martian_infantry_handle_side_view.jpg) |

| **In a 5x7 crate** | **From above** |
|---|---|
| ![Army tray in a 5x7 crate](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/army_tray/army_tray_1x7_in_crate_5x7.jpg) | ![Army tray in a 5x7 crate from above](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/army_tray/army_tray_1x7_in_crate_5x7_top_view.jpg) |

## 🗺️ Planned

- A pedestal for vehicles with a [hull insert](../base_insert/README.md#-hull-insert)
- Places for magnetized weapons and arms

### 💡 Ideas

- A web configurator that lays out a whole army and picks the crates

## 📚 References

- [carry-models-on-trays-with-a-handle](../../docs/decisions/carry-models-on-trays-with-a-handle.md)
- [Base insert](../base_insert/README.md): the magnets in the bases
- [HomeRacker core](https://github.com/kellerlabs/homeracker/blob/main/models/core/README.md): support and lock pins

## ™️ Trademarks

See the [root README](../../README.md#%EF%B8%8F-trademarks).
