# 📋 Hold loose weapons on tips and pedestals

## 📌 Status

**Accepted**: 2027-01-02

## 🤔 Context

- Some models have magnetized weapons that travel off the model. A robot has four arms and two back weapons.
- The magnet sits inside a cuff or on a flat spot. Parts of a weapon can hang below that spot.
- A new weapon must not need a change in the code.

## 🔧 Decision

- **Same tray**: weapons travel with their model on the [army tray](carry-models-on-trays-with-a-handle.md), and the layout treats them like bases.
- **Two generic holders**, printed as part of the tray:
  - **Tip**: neck and tip of the [painting handle fine tip](painting-handle-fine-tip.md), for a magnet inside a cuff. Magnet size and neck length are parameters.
  - **Pedestal**: 0.2 mm smaller than the flat spot, for everything else. With a height of 0 it is a flush pocket in the floor. The layout reserves the outline of the whole weapon, with the magnet off its middle.
- **Measurements**: entered in the Customizer and counted from the magnet's rim, which a caliper reaches. One section per holder.
- **Magnets**: diameter and height are parameters, 6x2 mm by default on pedestals. Too large a magnet shrinks with a warning.
- **Lying weapons**: back weapons lie flat.
- **Hull tray**: takes the same holders with the same parameters.
- **Test part**: a single holder on a plate with the weapon's outline.
- **Preview**: transparent blocks show bases and weapons, exports leave them out.

Rejected:

- Exchangeable adapters with a magnet of their own: two magnets per weapon and another part to print.
- A tub that holds weapons upright: many parameters, and it saves no space on a robot tray.
- A recess with the weapon's outline: no weapon needs it so far.
- Measurements in a JSON file: every new weapon would need a change in the repo.

## 📊 Consequences

- ✅ Most weapons need only measurements.
- ⚠️ A broken tip means a new tray (or repair).
- ⚠️ One tray takes one kind of pedestal and one kind of tip.
