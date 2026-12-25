# 📋 Painting handle storage

## 📌 Status

**Accepted**: 2026-12-09

## 🤔 Context

- Painted models dry on their handles and need to stand upright; handle tops of every base size need storage.
- The official base size guide tops out at 160 mm rounds and the 170x109 oval (checked 2026-12-09, see [data/README.md](../../data/README.md)); a 1u Gridfinity cell is 42 mm.
- A handle top's arm reaches about 15 to 17 mm out of its disc, and 25 and 32 mm tops are smaller than the arm is long.

## 🔧 Decision

- **Three models on HomeRacker's [Gridfinity bin](https://github.com/kellerlabs/homeracker/blob/main/models/gridfinity/README.md)**, stacked on one grid depth (5 units by default, 4 on an A1 mini):
  - **Stand**: a square bin, 5x5 by default, with a 15.6 mm solid floor and 15 mm deep support holes, 15.3 mm wide so supports glide, with a 2 mm funnel and 0.8 to 2 mm between neighbouring funnels: each axis fits as many holes as the 0.8 mm minimum allows, then spreads them to fill the floor, so a 5x5 stand takes 9x9. Neighbouring arms never touch; models on wider bases skip a hole anyway. Walls and stacking lip tall enough for supports lying flat, magnets in the feet, perimeter top magnets with the holes kept clear of them.
  - **Top bin**: one base size or [vehicle hull](hull-inserts.md) per bin, tops lying flat, arm up, in pockets as deep as the disc with a 1 mm lead-in chamfer and the size pressed in; unless set, the narrowest width that holds a column of tops, one unit wider when that leaves less width unused beside the columns, a set size too small growing with a warning; magnets in the feet, top magnets following the layout: none for a single top, left and right for one row, front and back for one column, every wall for several of both, or, for a single row or column, a higher option or the corners whose magnets clear every disc and arm; rows and columns whose arms would hit a magnet are left out; where left and right magnets would cost tops, front and back magnets take over when they keep more.
  - **Fine tip bin**: tips of every magnet size stand tip up on 15 mm pegs, 6 mm high with rounded vertical edges and a chamfered top, that plug into the socket like a support end, without size labels; the 19.2 mm sockets sit 0.8 to 4 mm apart, spread like the stand's holes, clear of the top magnet islands so tips drop in past them; top magnets follow the top bin rule for the grid that fits without them; auto width as for the top bin, tall enough for the tallest tip with the neck length set.
- **Height**: every bin takes `units_z`; `0` picks the lowest height whose contents clear a stacked bin's feet, a set height fixes it, so bins with different contents line up on one grid level. A height too low for the contents builds anyway, with a warning; one too low for the bin's floor or pegs rises to the lowest that holds them, with a warning.
- **Fixed disc thickness**: every handle top disc is 4.2 mm, so tops of one size are alike; magnets above 2 mm fail an assertion.
- **Ribs**: handle tops keep a cross of 3 mm ribs from arm to rim, ready for storing tops on edge later.
- **Rejected**:
  - A flat tray with storage slits across all cells: a stored top's arm hits the plate below 35 mm tops and collides with a drying handle in the same cell.
  - Arm bays and guide rails around the slits: more geometry for each size, and the collisions remain.
  - Mixed-size bins: buying one more top of a size leaves no free pocket.

## 📊 Consequences

- Users stack only the bins for the sizes they own; a stacking planner across bins is a follow-up.
- Neighbouring 60 mm handles collide in the stand; users keep them three holes apart.
- A single row or column keeps the walls along it free of magnets, so tops slide in; with several of both, tops come in from the middle.
- The front and back, side and corner magnet options come from HomeRacker's bin, which needs them first.
- A fine tip is always narrower than its socket, so the socket alone sets the fine tip bin pitch.
- A bin set too low carries the bin above on its contents; the warning names the height the contents need.
- Handle tops printed before the ribs and the fixed thickness still work in both models.

## 📚 References

- [Warhammer Event Companion, Base Size Guide (June 2026)](https://assets.warhammer-community.com/eng_wh40k_event_companion-pl87i44rzn-a7ieny8i9x.pdf): largest bases, checked 2026-12-09
- [data/README.md](../../data/README.md): base data sources and coverage check
- [HomeRacker Gridfinity bin](https://github.com/kellerlabs/homeracker/blob/main/models/gridfinity/README.md): bin, stacking lip, top magnets
- [Painting handle stand](../../models/painting_handle_stand/README.md), [painting handle top bin](../../models/painting_handle_top_bin/README.md) and [painting handle fine tip bin](../../models/painting_handle_fine_tip_bin/README.md)
- [magnet-interface-for-painting-handles](magnet-interface-for-painting-handles.md): the handle tops these models hold
