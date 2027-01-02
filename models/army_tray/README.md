# 🚚 Army Tray

## 📌 What

A Gridfinity tray that carries one unit of magnetized models in a [HomeRacker crate](https://github.com/kellerlabs/homeracker/blob/main/models/crates/README.md), on round and oval bases of mixed sizes, together with their [loose weapons](#-weapons). Two end walls hold a HomeRacker support as the handle, so the whole unit comes out without touching a model. The [hull tray](#-hull-tray) does the same for a vehicle without a base.

> [!NOTE]
> Test-printed as a 1x7 tray, the tray itself in TPU. With ten models aboard it stands firmly on its magnets in a 5x7 crate and lifts out by the handle. A crate stacked on top of it is not tested yet. Also test-printed as a 2x3 tray for a Martian warlord on a 105x70 mm base.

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
| `show_models` | `true` | Blocks in place of models and weapons in the previews of `assembly` and `tray`. They never get exported |
| `units_y_max` | `5` | Largest depth in 42 mm units. A 256 mm bed prints crates up to 5 units, larger ones up to 7. Trays of 8 and 9 stand on a baseplate, crates end at 7 |
| `count_<size>` | `0` | Number of models on this base size |
| `clearance_<size>` | `2` | Space around each base of this size, also to the sides of the tray; `0` puts them base to base |
| [Weapon parameters](#-weapons) | | Magnetized weapons that travel off their model |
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

- Between two neighbours the larger clearance counts, 2 mm by default. The same space stays free to the sides of the tray, so models don't catch on the crate.
- 🔄 Turn models so that weapons point into a gap or along the tray, also away from trays next to it. Models on a single magnet turn freely. Round bases with several magnets get twice as many pockets, so a 60 mm base turns in steps of 60°. Only fill the pockets you use.
- Ovals only turn by 180°. Point weapons that reach past the base away from the wall.
- Raise the clearance when turning isn't enough: measure from the base's rim to the tip that reaches out furthest. With that value the model turns freely past its neighbours' bases. Where two weapons can point into the same gap, enter the sum of both distances.

### 🧮 Tray sizes

With 2 mm of clearance:

| Unit | Up to 5 deep | Up to 7 deep |
|---|---|---|
| 9 on 25 mm and 1 on 60x35.5 mm | 2x4 | 1x7 |
| 10 on 25 mm | 2x3 | 1x7 |
| 20 on 25 mm | 2x5 | 2x5 |
| 5 on 32 mm | 1x5 | 1x5 |
| 10 on 32 mm | 2x5 | 2x5 |
| 2 on 60 mm and 1 on 32 mm | 2x5 | 2x5 |
| 4 on 60 mm | 3x5 | 2x7 |
| 1 on 105x70 mm | 2x3 | 2x3 |
| 2 on 60 mm, 8 arms and 4 back weapons | 2x5 | 2x5 |
| The same with 1 on 32 mm and 8 mm of clearance | 3x4 | 2x6 |

The tray takes the fewest units along X, then the fewest along Y. All ovals lie along X or all along Y, whichever gives the smaller tray.

### 🦾 Weapons

Magnetized weapons travel on the same tray as their model, on the army tray and on the [hull tray](#-hull-tray). The army tray places them in the gaps between the bases, and the preview shows a block for each one:

![Preview of a tray with bases, arms and back weapons](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/army_tray/army_tray_preview_with_weapons.png)

| | Tip | Pedestal |
|---|---|---|
| **For** | A magnet inside a cuff, such as arms and fists | A magnet on a flat spot, also when parts of the weapon hang below it |
| **Holds** | Neck and tip of the [painting handle fine tip](../painting_handle_fine_tip/README.md) | A block slightly smaller than the flat spot |
| **Magnet** | `3x2` by default, half proud | 6x2 mm by default, flush |

Glue the magnets in **North pole up**. Print a single holder with `parts/weapon_holder_test.scad` first. It takes the same parameters, and the weapon has to stay within its plate.

> [!NOTE]
> Test-printed with a back weapon, an arm and a hover tank cannon. All of them stay on their magnets when shaken hard, but a weapon can turn around its magnet and touch its neighbour. Raise its clearance when that matters.

| **Magnets in pedestals and tip** | **Weapons on their holders** | **After shaking** |
|---|---|---|
| ![Three weapons next to their holders](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/army_tray/weapon_holders_next_to_their_weapons.jpg) | ![Side view of three weapons on their holders](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/army_tray/weapon_holders_with_weapons_side_view.jpg) | ![The back weapon turned, all weapons still hold](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/army_tray/weapon_holders_after_shaking_top_view.jpg) |

#### 💾 Preset

`Robots with handler, 7 deep` in the Customizer's preset list fills in all values for two robots, their handler, eight arms and four back weapons. The tray takes 2x6 units and 17 height units. OpenSCAD keeps presets in [army_tray.json](parts/army_tray.json).

#### 📌 Tip

| Parameter | Default | Description |
|---|---|---|
| `count_tips`, `clearance_tips` | `0`, `2` | Number of weapons and the space around each |
| `tip_weapon_width` | `14` | The narrower side of the weapon seen from above |
| `tip_magnet` | `3x2` | `2x1`, `3x1` or `3x2` |
| `tip_neck_length` | `8` | Straight neck, reaches past the cuff around the magnet |

These arms are 14 mm wide. The magazine points into a gap, so it doesn't count:

![Arm with a gun and a fist](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/army_tray/arm_gun_and_fist.jpg)

#### 🧱 Pedestal

Look at the weapon from above, with the end nearest to its magnet towards you. Measure from the **rim** of the magnet. A distance of `0` puts the magnet in the middle.

| Parameter | Default | Measure | Back weapon below |
|---|---|---|---|
| `count_pedestals`, `clearance_pedestals` | `0`, `2` | | `4`, `2` |
| `weapon_width`, `weapon_length` | `20`, `40` | The whole weapon | `17.3`, `40` |
| `weapon_to_side` | `0` | Magnet to the left side of the weapon | `2.7` |
| `weapon_to_end` | `0` | Magnet to the end of the weapon | `5.7` |
| `weapon_magnet_diameter` | `6` | The weapon's own magnet | `2` |
| `flat_width`, `flat_length` | `10`, `12` | The flat spot, with the magnet in the middle of its width | `7`, `12` |
| `flat_to_end` | `0` | Magnet to the edge of the flat spot, towards the same end | `2.8` |
| `pedestal_height` | `4` | More than what hangs below the flat spot. `0` leaves a flush magnet pocket in the floor | `4` |
| `pedestal_magnet_diameter`, `pedestal_magnet_height` | `6`, `2` | The magnet in the tray. It shrinks with a warning when the pedestal is too small | `4`, `2` |

| **The red plate is the flat spot, with the small magnet above the hole** | **The ammo box hangs 3 mm below it** |
|---|---|
| ![Magnets on the flat spot of two back weapons](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/army_tray/back_weapon_magnet_positions.jpg) | ![Ammo box below the flat spot](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/army_tray/back_weapon_ammo_box_hangs_below_mount.jpg) |

- Weapons of similar size share one set of values: take the larger one of each.
- Weapons don't count towards `model_height`. Enter it yourself when a weapon on its holder is taller than every model.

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

The outer face of each wall shows this table: `GF` is the tray's depth in Gridfinity units, `HR` the support's length in HomeRacker units. Walls with less than 51 mm of straight side have no room for it. Every wall carries its height units at the top, such as `H17`, so you can tell stored walls apart.

![Handle hole table on the outer face of a wall](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/army_tray/army_tray_wall_handle_hole_table.jpg)

The support needs holes in one direction, turned sideways in the handle. Depths 3, 6 and 8 use hole B, which takes its pin from below, so theirs has holes in both directions (`x_holes` in HomeRacker).

### 🏷️ Label

A [HomeRacker sleeve](https://github.com/kellerlabs/homeracker/blob/main/models/sleeve/README.md) with the unit's name clips onto the handle from above and ends flush with the sockets. Two headless lock pins hold it, one on a label of one unit.

- It grows with the text in steps of two support units, up to the space between the sockets. The same number of support holes stays free on both sides:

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

### 🚜 Hull tray

`parts/hull_tray.scad` carries one vehicle with a [hull insert](../base_insert/README.md#-hull-insert) and its magnetized weapons. A plate with four magnets reaches into the hull and keeps it from sliding. It is 2.6 mm high and carries the vehicle by its insert, so the rim hangs about 0.3 mm above the tray and doesn't rub. Walls, handle, lock pins and label are those of the army tray.

> [!NOTE]
> Test-printed for the hover tank. With the tank and both cannons aboard, it fits into a 5x7 crate next to a 1x7 army tray.

1. Pick the hull in the Customizer. Its size comes from [hulls.json](../../data/hulls.json) and sets the tray's: the hover tank takes 3x5 units and 17 height units.
2. Print and assemble it like the army tray. Glue 6x2 mm magnets, **North pole up**, into the plate, the pedestals and the four corner pockets of the feet.
3. Put the vehicle on with the arrow on its insert pointing the same way as the arrow on the plate.
4. Put the weapons on their holders in the front row.

| Parameter | Default | Description |
|-----------|---------|-------------|
| `hull` | `Martian hover tank 65x54` | A hull from `hulls.json` |
| [Weapon parameters](#-weapons) | 2 pedestals | Loose weapons in one row in front of the hull. The defaults fit the hover tank's cannons, set both counts to `0` for a hull without loose weapons |

`part`, `show_models`, `height_clearance`, `grid_magnets`, the label and the debug parameters work as on the army tray.

#### 📐 Add a hull

Besides the recess for the [hull insert](../base_insert/README.md#-hull-insert), the tray needs four measurements in `hulls.json`:

| Value | Measure |
|---|---|
| `outer_width`, `outer_length`, `outer_height` | The whole vehicle standing on the table, with everything that stays on: guns at the sides, antennas |
| `deep_end_overhang` | From the end of the vehicle to the edge of the recess, on the side the insert's arrow points to |

The other side follows from the total length. Across its width, the recess has to sit in the middle.

<details>
<summary>📏 Tips for measuring the overhang</summary>

- Turn the vehicle upside down on something soft.
- Push a book against its end as a stop and measure from the book to the edge of the recess.
- For the total length, put a book against each end and measure between them.

</details>

### Geometry

- Base sizes with a section in the Customizer have a measured outer size in [bases.json](../../data/bases.json). A recess is 0.5 mm wider than the base.
- The magnet pockets in the feet are 2.4 mm deep, so 2 mm magnets stay flush when the pocket's ceiling sags.
- Magnets per base follow the [base insert](../base_insert/README.md) defaults. ⚠️ Inserts with another `magnet_count` don't match.
- Tray and handle together are a multiple of 7 mm high, rounded up. The console's height units are the lowest crate that takes them. In a crate of exactly that height, the handle sockets touch the crate or lid above, which keeps the tray down.
- Each wall holds the tray with two lock pins, on trays of one unit width with one in the middle. All walls narrow toward the pins, so a finger gets to the grips outside a crate.
- The walls slope at 45° from the handle's socket down to the sides, at most down to the height of the tallest model. Walls too wide for that end in a flat top.
- Sleeves and sockets have a 0.8 mm lead-in for the blocks on the tray and for the support.
- The holes are HomeRacker lock pin holes with 2 mm of material around them. Crossed ribs keep the 1.2 mm walls from twisting.
- The hull stands 3 mm in front of the lock pin blocks at the back. At least 20 mm stay free in front of it for the weapons, 28 mm with the hover tank.
- The support ends up to 6.1 mm before each wall and sits at least 13.5 mm deep in the sockets. The handle is up to 3 mm off the middle.

### Usage

```scad
include <army_tray/lib/army_tray.scad>

groups = [army_tray_group(round_base(25), 9), army_tray_group(oval_base(60, 35.5), 1)];
army_tray_assembly(groups, army_tray_layout(groups, units_y_max = 7), army_tray_height(50), 50);
```

```scad
include <army_tray/lib/hull_tray.scad>

hull_tray(hull_by_name("Martian hover tank 65x54"), [army_tray_pedestal_group([20, 20], [9.2, 9.2], 2)]);
```

## 📸 Catalog

| Part | Preview |
|------|---------|
| Army Tray for 9 models on 25 mm bases and 1 on a 60x35.5 mm oval | ![Army Tray](parts/renders/army_tray.png) |
| Hull Tray for the Martian hover tank | ![Hull Tray](parts/renders/hull_tray.png) |
| Weapon Holder Test for a back weapon | ![Weapon Holder Test](parts/renders/weapon_holder_test.png) |

To refresh the previews:

```sh
scadm export-png models/army_tray/parts/army_tray.scad -D count_25=9 -D count_60x35=1 -D units_y_max=7 -D 'label_text="Martian Infantry"' --colorscheme Metallic --camera 0,0,45,60,0,35,650
scadm export-png models/army_tray/parts/hull_tray.scad -D 'label_text="Hover Tank"' --colorscheme Metallic --camera 0,0,50,45,0,115,620
scadm export-png models/army_tray/parts/weapon_holder_test.scad -D weapon_width=17.3 -D weapon_to_side=2.7 -D weapon_to_end=5.7 -D weapon_magnet_diameter=2 -D flat_width=7 -D flat_to_end=2.8 -D pedestal_magnet_diameter=4 --colorscheme Metallic --camera 0,0,3,50,0,25,130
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

| **Martian warlord on a 2x3 tray** |
|---|
| ![Martian warlord on a 2x3 tray](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/army_tray/army_tray_2x3_martian_warlord_aboard.jpg) |

| **Two robots, their handler and loose weapons on a 2x6 tray** | **From above** |
|---|---|
| ![Two robots, their handler and loose weapons on a 2x6 tray](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/army_tray/army_tray_2x6_robots_aboard.jpg) | ![Robot tray from above, with its handle next to it](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/army_tray/army_tray_2x6_robots_top_view.jpg) |

| **Magnets in tips and pedestals** | **Three trays in a 5x7 crate** |
|---|---|
| ![Empty robot tray with magnets in tips and pedestals](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/army_tray/army_tray_2x6_robots_empty.jpg) | ![Robot tray next to a hull tray and a warlord tray in a 5x7 crate](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/army_tray/army_tray_2x6_robots_in_crate_5x7.jpg) |

| **Hover tank and cannons on a 3x5 hull tray** | **Next to an army tray in a 5x7 crate** |
|---|---|
| ![Hover tank and cannons on a 3x5 hull tray](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/army_tray/hull_tray_3x5_hover_tank_aboard.jpg) | ![Hull tray next to an army tray in a 5x7 crate](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/army_tray/hull_tray_next_to_army_tray_in_crate_5x7.jpg) |

| **Hover tank next to its magnetized cannons** | **Magnets in the cannons** |
|---|---|
| ![Hover tank next to its magnetized cannons](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/army_tray/hover_tank_beside_its_magnetized_cannons.jpg) | ![Magnets in the cannons](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/army_tray/hover_tank_cannon_magnets.jpg) |

## 💡 Ideas

- A web configurator that lays out a whole army and picks the crates

## 📚 References

- [carry-models-on-trays-with-a-handle](../../docs/decisions/carry-models-on-trays-with-a-handle.md)
- [seat-hulls-on-trays-by-their-recess](../../docs/decisions/seat-hulls-on-trays-by-their-recess.md)
- [hold-loose-weapons-on-tips-and-pedestals](../../docs/decisions/hold-loose-weapons-on-tips-and-pedestals.md)
- [Base insert](../base_insert/README.md): the magnets in bases and hulls
- [HomeRacker core](https://github.com/kellerlabs/homeracker/blob/main/models/core/README.md): support and lock pins

## ™️ Trademarks

See the [root README](../../README.md#%EF%B8%8F-trademarks).
