# 📋 Seat hulls on trays by their recess

## 📌 Status

**Accepted**: 2027-01-01

## 🤔 Context

- Vehicles with a [hull insert](hull-inserts.md) have no base that a recess in an [army tray](carry-models-on-trays-with-a-handle.md) could hold.
- The hull reaches far past its recess, and not equally far at both ends.
- Some weapons are magnetized and travel off the vehicle.

## 🔧 Decision

- **Plate**: it reaches into the recess below the insert, with magnets at `hull_magnet_positions()`. At 2.6 mm it is higher than the recess, so the vehicle stands on its insert and the painted rim stays off the tray.
- **Direction**: an arrow on the plate points the same way as the one on the insert.
- **Weapons**: plain 6x2 mm magnet pockets in front of the hull, two by default, spread across the width so that weapons don't knock together.
- **Data**: outer size and overhang are in [data/hulls.json](../../data/hulls.json) only. The number of weapons is a parameter.
- **Martian hover tank**: one per tray of 3x5 units. Two on one tray save no space.

Rejected:

- Sockets that hold the weapons sideways: a magnet alone holds them upside down and shaken.
- Overhang as a parameter: it belongs to the vehicle.

## 📊 Consequences

- ✅ Walls, handle, lock pins and label are those of the army tray.
- ⚠️ A hull needs four more measurements before a tray takes it.
