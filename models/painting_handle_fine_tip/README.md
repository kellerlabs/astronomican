# 🖌️ Painting Handle Fine Tip

## 📌 What

A magnetic fine tip that holds one magnetized part, such as a weapon or an arm, while you prime and paint it. A standard [HomeRacker](https://github.com/kellerlabs/homeracker) support plugs into its socket as the handle, the same as on the [painting handle top](../painting_handle_top/README.md).

## 🔧 How

1. Open `parts/painting_handle_fine_tip.scad` in OpenSCAD and pick the magnet size and neck length in the **Customizer**.
2. Print socket down in PLA, no supports or brim needed. Print the whole tip in its pole's colour, red for North and blue for South: a coloured neck alone disappears under a few coats of primer.
3. Glue the magnet into the pocket with CA glue, **North pole up**, so it stands half proud. The tip stands in for the model's main body, see [polarity](#-magnetizing-parts).
4. Plug a HomeRacker support into the socket until it stops, and secure it with a lockpin through either pair of holes.

| Parameter | Default | Description |
|-----------|---------|-------------|
| `magnet` | `"3x2"` | Magnet size as diameter x height: `"2x1"`, `"3x1"` or `"3x2"` |
| `neck_length` | `8` | Straight neck between cone and tip, 0 to 20 mm, so the tip reaches past armour around a part's magnet. Up to 8 mm fits a 6-unit [fine tip bin](../painting_handle_fine_tip_bin/README.md) |
| `debug_colors` | `false` | Color the body blue, the support ledges green, and pocket, hollow, socket and lockpin holes red |
| `debug_anchors` | `false` | Show the BOSL2 anchors |

> [!TIP]
> One set of North-up tips holds every part, as long as every part follows the [polarity rule](#-magnetizing-parts); no second set for the other pole. For a magnet deeper than the neck reaches, stack more magnets on the glued one; they line up their poles themselves and come off for the next part.

### Geometry

- The tip is a single 0.4 mm line around a pocket 0.2 mm wider than the magnet: 4 mm across for 3 mm magnets, 3 mm for 2 mm ones. The pocket takes half the magnet's height, rounded up to whole layers, so the magnet stands about half proud.
- Below the tip a 45° taper widens to the neck, three lines around the magnet: 5.6 mm for 3 mm magnets, 4.6 mm for 2 mm ones. The neck then runs straight for `neck_length`.
- A cone widens from the neck into the HomeRacker connector arm (19.2 mm square, 15 mm deep) with lockpin holes in both axes. It is as tall as the 2x1 magnet's cone with 45° corners, so tips of every magnet size are the same height; wider necks meet the socket steeper. It is hollow with 2 mm walls, so nothing bridges when printed socket down, and leaves three layers under the pocket.
- Ledges in the socket's four corners stop a support at 15 mm, so its lockpin holes line up. Each overlaps the support's flat end by about 1.5 mm.

### Usage

```scad
include <painting_handle_fine_tip/lib/painting_handle_fine_tip.scad>

painting_handle_fine_tip();
painting_handle_fine_tip(magnet_diameter = 2, magnet_height = 1, neck_length = 0);
```

## 🧲 Magnetizing parts

Plastic kit parts take 3x2 mm magnets in a 3 mm hole. Cut a ball joint or peg flush first, mark the centre with a hobby knife, then drill. A rotary tool drills by melting the plastic, so go slow.

Glue every magnet with its **South pole toward the model's main body**, whether the part points down, sideways or up, and keep it the same across a unit. A detached part then shows South, the body's sockets and the fine tip show North, and any part fits any tip.

| Disk cut off for the hole | Part cut for a magnet | Arm and weapon magnetized |
|---|---|---|
| ![Cut-off disk ready for drilling](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_fine_tip/cut_off_disk_ready_for_drilling_magnet_hole.jpg) | ![Part cut for a magnet](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_fine_tip/magnetizing_part_to_cut_slash_behead.jpg) | ![Arm and weapon magnetized](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_fine_tip/magnitized-arm-and-weapon.png) |
| **All weapons magnetized** | **Weapons on the robots** | **Magnets pulling** |
| ![All weapons magnetized and ready to mount](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_fine_tip/all_weapons_magnetized_and_ready_to_mount.jpg) | ![Robots with attached magnetized weapons](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_fine_tip/robots_with_attached_magnetized_weapons.jpg) | ![A weapon snapping onto an arm](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_fine_tip/magnetic_attraction_demo.gif) |

## 📸 Catalog

| Part | Tip side | Socket side |
|------|-------------|----------|
| Fine tip (3x2 magnet, 8 mm neck) | ![Painting Handle Fine Tip](parts/renders/painting_handle_fine_tip.png) | ![Painting Handle Fine Tip socket side](parts/renders/painting_handle_fine_tip_bottom.png) |

The neck reaches past armour that the neckless cone hits, red North up and blue South up:

| Neckless and neck tips | Claw held by the neck | Cone and neck side by side |
|---|---|---|
| ![Fine tips with and without a neck in front of a drying stand](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_fine_tip/painting_handle_fine_tips_cone_and_neck_north_red_south_blue_at_drying_stand.jpg) | ![A claw on a neck tip on the stand](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_fine_tip/painting_handle_fine_tip_neck_holding_claw_on_stand.jpg) | ![A claw on the cone tip and on the neck tip](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_fine_tip/painting_handle_fine_tip_cone_vs_neck_holding_claw.jpg) |

Test prints of the first, neckless version, the 3x2 magnet glued North up in red and South up in blue:

| North and South up | Armour around the magnet | Three stacked magnets reach past it |
|---|---|---|
| ![Fine tips with North and South up](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_fine_tip/painting_handle_fine_tips_3x2_north_red_south_blue.jpg) | ![A claw on a fine tip on the stand](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_fine_tip/painting_handle_fine_tip_holding_claw_on_stand.jpg) | ![A magnet stack reaching into a claw](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_fine_tip/painting_handle_fine_tip_magnet_stack_reaching_into_claw.jpg) |

To generate or refresh previews:

```sh
scadm export-png models/painting_handle_fine_tip/parts/painting_handle_fine_tip.scad --camera 0,0,17,55,0,35,95 --output models/painting_handle_fine_tip/parts/renders/painting_handle_fine_tip.png
scadm export-png models/painting_handle_fine_tip/parts/painting_handle_fine_tip.scad --camera 0,0,17,125,0,35,95 --output models/painting_handle_fine_tip/parts/renders/painting_handle_fine_tip_bottom.png
```

## 📚 References

- [Painting handle top](../painting_handle_top/README.md): the same socket for based models
- [Painting handle stand](../painting_handle_stand/README.md) and [fine tip bin](../painting_handle_fine_tip_bin/README.md): drying and storage
- [painting-handle-fine-tip](../../docs/decisions/painting-handle-fine-tip.md)
- [HomeRacker core](https://github.com/kellerlabs/homeracker/blob/main/models/core/README.md): supports and lockpins
