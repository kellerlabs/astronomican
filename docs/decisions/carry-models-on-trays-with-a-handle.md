# 📋 Carry models on trays with a handle

## 📌 Status

**Accepted**: 2026-12-31

## 🤔 Context

- Models travel in [HomeRacker crates](https://github.com/kellerlabs/homeracker/blob/main/models/crates/README.md), held by magnets in their bases. Pulling on a model to get it out of a crate risks breaking it.
- A unit can mix base sizes, for example nine 25 mm rounds and one 60x35.5 mm oval.
- A crate of 5x5 units is the largest that prints on a 256 mm bed, 6 units are 272 mm outside.

## 🔧 Decision

- **One unit, one tray**: a Gridfinity tray by default up to 5 units deep, up to 7 for larger printers and up to 9 on a baseplate. It grows along Y first, then along X.
- **Handle**: a HomeRacker support between two 1.2 mm end walls. The walls reach around the tray's corners and slope from the handle's socket down to the sides, which saves material. Their raised edge stiffens them and guides the tray past its neighbours. The slope is 45° and ends at the height of the tallest model, so the sides cover the models. Walls too wide to reach the socket that way end in a flat top. Beside the handle the edge is lower, so its lock pin passes over it. Crossed ribs add stiffness against twisting. They print lying on the outer face: edges that stand upright on the bed are rounded, edges along bed and top are chamfered.
- **Lock pins**: each pin sits in a block on the tray inside a sleeve of the wall, with the holes and 2 mm walls of HomeRacker support and connector. With two pins the grips end flush with the tray's sides, and the open middle leaves room to push a stuck pin out. The wall is narrower around the grips and 15 mm above them for a finger, then widens at 45°. A 22 mm pin fits only once across a tray of one unit, so it sits in the middle and the wall narrows down to it at 45°.
- **One wall for every depth**: a support of whole 15 mm units leaves 0, 3, 6, 9 or 12 mm between the walls. Each socket has three lock pin holes 3 mm apart, and two of them, one per wall, add up to each of these. Neighbouring holes need 2 mm of material between them, so the middle one runs upright. Its pin goes in from below, from above its grip would stand over the tray's height. The sockets are 20.75 mm deep, with 4 mm of material between the last hole and the open end. Letters at the holes and a table on the outer face, where no ribs cross it, show which ones to use and how long the support is. The height units at the top of that face identify walls in storage.
- **Label**: a HomeRacker sleeve on the handle, as wide as the sockets, so it adds no height. It leaves the same number of support holes free on both sides. A unit gets renamed without a new tray. Text shrinks to size 5, where strokes are still a line wide, then loses letters with a warning, so a long name never stops the model from rendering.
- **Height**: follows the tallest model of the unit plus 20 mm. The total is rounded up to whole Gridfinity height units, so in a crate of the same height the crate or lid above holds the tray down. Units in a crate change over time, and wall extensions raise the crate when a taller one moves in.
- **Grid magnets**: only in the tray's four corners. A 2x7 tray has 56 pockets in its feet and a 25 mm base a single magnet, so a fully magnetized tray comes loose with a jolt.
- **Recess**: 1.6 mm deep and 0.5 mm wider than the base's measured outer size in [bases.json](../../data/bases.json). A 60 mm base measures 64.4 mm.
- **Clearance**: one value per base size, 2 mm by default, the same in all directions. Between two neighbours the larger value counts, so the same space stays free between models and to the sides of the tray, where a model could catch on the crate. Models stand base to base in a game too, and weapons that reach further point into gaps once the model is turned. Nine 25 mm bases and a 60x35.5 mm oval fit on 1x7 units that way, with 5 mm around the rounds and 8 mm around the oval they need 2x5.
- **Magnet pockets**: twice as many as magnets on round bases with several, for finer turning steps.
- **Layout**: largest bases first, each at the frontmost free spot of evenly spaced columns. The shortest result over several column counts and both oval directions wins.

Rejected:

- HomeRacker connectors and supports as the whole frame: they take almost 40 mm of depth.
- Walls made for one depth, with the hole where the support ends: a unit that grows needs new walls.
- Five hole positions for a centred handle: they take sockets of about 33 mm.
- Adding up the clearances of two neighbours: models end up twice as far from each other as from the sides of the tray.
- Overhang per side of every model: too many parameters, and turning models solves most of it.
- Several angled recesses per oval: they merge into a star that no longer holds the base sideways.
- One height for all trays of a crate: every change of units would mean new walls.

## 📊 Consequences

- ✅ Models get touched only outside the crate.
- ✅ Walls of the same width and height swap between trays.
- ⚠️ The handle sits up to 3 mm off the middle.
- ⚠️ Handle and finger room take about 40 mm of crate height above the tallest model.
- ⚠️ On a tray of one unit width, about 13 mm stay free between handle and crate wall.
- ⚠️ Each base needs its outer size measured before a tray takes it.
- ⚠️ The layout is a rule of thumb and can miss a slightly smaller tray.
