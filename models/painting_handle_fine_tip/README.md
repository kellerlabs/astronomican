# 🖌️ Painting Handle Fine Tip

## 📌 What

A magnetic fine tip that holds one magnetized part, such as a weapon or an arm, while you prime and paint it. A standard [HomeRacker](https://github.com/kellerlabs/homeracker) support plugs into its socket as the handle, the same as on the [painting handle top](../painting_handle_top/README.md).

## 🔧 How

1. Open `parts/painting_handle_fine_tip.scad` in OpenSCAD and pick the magnet size in the **Customizer**.
2. Print tip down in PLA with a brim, no supports needed.
3. Stick a magnet onto the part's magnet, then glue it flush into the pocket with CA glue, so the poles attract.
4. Plug a HomeRacker support into the socket and secure it with a lockpin through either pair of holes.

| Parameter | Default | Description |
|-----------|---------|-------------|
| `magnet` | `"3x2"` | Magnet size as diameter x height: `"2x1"`, `"3x1"` or `"3x2"` |
| `debug_colors` | `false` | Color the cone blue, and pocket, socket and lockpin holes red |
| `debug_anchors` | `false` | Show the BOSL2 anchors |

> [!TIP]
> For a part whose magnet sits deep in a socket, stack more magnets on the glued one until the stack reaches it. Stacked magnets line up their poles themselves and come off for the next part.

### Geometry

- The pocket is 0.2 mm wider than the magnet and as deep, so the magnet sits flush. Three 0.4 mm lines of rim surround it: a 5.6 mm tip for 3 mm magnets, 4.6 mm for 2 mm ones.
- From the tip a cone widens into the HomeRacker connector arm (19.2 mm square, 15 mm deep) with lockpin holes in both axes. Its corners rise at 45°, so it prints tip down without supports.

### Usage

```scad
include <painting_handle_fine_tip/lib/painting_handle_fine_tip.scad>

painting_handle_fine_tip();
painting_handle_fine_tip(magnet_diameter = 2, magnet_height = 1);
```

## 🧲 Magnetizing parts

Plastic kit parts take 3x2 mm magnets in a 3 mm hole. Cut a ball joint or peg flush first, mark the centre with a hobby knife, then drill. A rotary tool drills by melting the plastic, so go slow.

| Disk cut off for the hole | Part cut for a magnet | Arm and weapon magnetized |
|---|---|---|
| ![Cut-off disk ready for drilling](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_fine_tip/cut_off_disk_ready_for_drilling_magnet_hole.jpg) | ![Part cut for a magnet](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_fine_tip/magnetizing_part_to_cut_slash_behead.jpg) | ![Arm and weapon magnetized](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_fine_tip/magnitized-arm-and-weapon.png) |
| **All weapons magnetized** | **Weapons on the robots** | **Magnets pulling** |
| ![All weapons magnetized and ready to mount](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_fine_tip/all_weapons_magnetized_and_ready_to_mount.jpg) | ![Robots with attached magnetized weapons](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_fine_tip/robots_with_attached_magnetized_weapons.jpg) | ![A weapon snapping onto an arm](https://raw.githubusercontent.com/kellerlabs/assets/main/astronomican/models/painting_handle_fine_tip/magnetic_attraction_demo.gif) |

## 📸 Catalog

| Part | Socket side | Tip side |
|------|-------------|----------|
| Fine tip (3x2 magnet) | ![Painting Handle Fine Tip](parts/renders/painting_handle_fine_tip.png) | ![Painting Handle Fine Tip tip side](parts/renders/painting_handle_fine_tip_bottom.png) |

To generate or refresh previews:

```sh
scadm export-png models/painting_handle_fine_tip/parts/painting_handle_fine_tip.scad --camera 0,0,12,55,0,35,90 --output models/painting_handle_fine_tip/parts/renders/painting_handle_fine_tip.png
scadm export-png models/painting_handle_fine_tip/parts/painting_handle_fine_tip.scad --camera 0,0,12,125,0,35,90 --output models/painting_handle_fine_tip/parts/renders/painting_handle_fine_tip_bottom.png
```

## 📚 References

- [Painting handle top](../painting_handle_top/README.md): the same socket for based models
- [Painting handle stand](../painting_handle_stand/README.md): drying
- [painting-handle-fine-tip](../../docs/decisions/painting-handle-fine-tip.md)
- [HomeRacker core](https://github.com/kellerlabs/homeracker/blob/main/models/core/README.md): supports and lockpins
