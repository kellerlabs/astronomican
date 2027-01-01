# 📋 Seat hull inserts above the rim

## 📌 Status

**Accepted**: 2026-12-25

## 🤔 Context

- Vehicles come without a base, but some have a recessed underside deep enough for magnets.
- The hull floor in that recess can tilt against the ground: 9.6 mm to 11.6 mm deep on the first measured hull.
- Handles, army trays and status markers have to hold a heavy model without it sliding off its magnets.

## 🔧 Decision

- **Shape**: a wedge whose model side follows the hull floor and whose tray side stays parallel to the ground.
- **Recess**: the tray side sits 2 mm above the rim, the height of the 6x2 mm magnet in a mating part. That part reaches into the hull, which locks it sideways.
- **Magnets**: four in a rectangle at ⅔ of the inner length and width, independent of print tuning like the [base insert's](magnet-interface-for-painting-handles.md). They sit at the bottom of shafts open toward the model, North pole up.
- **Handle top**: the round tops' body with a rectangular disc 0.6 mm smaller than the hull. The disc is 4.2 mm thick, so 2 mm reach into the hull while ribs and socket stay outside.
- **Storage**: hull handle tops get the [top bin](painting-handle-storage.md) with rectangular pockets, under the same layout, magnet and width rules.
- **Data**: [data/hulls.json](../../data/hulls.json) holds measured hulls under neutral names, with the kit number in a note.
- **Rejected**:
  - Flush with the rim, like base inserts: nothing stops the model from sliding, and a marker's magnet adds its full height outside.
  - Hulls in `bases.json`: that file lists the official base sizes, and a hull has two depths.

## 📊 Consequences

- A status marker adds only its layers outside the hull; its magnet disappears in the recess.
- Mating parts need the hull's inner size and `hull_magnet_positions()`.
- The insert fits one way round; an arrow on the tray side points to the deep end.
- Each hull needs four measurements, and four more for a [tray](seat-hulls-on-trays-by-their-recess.md).
