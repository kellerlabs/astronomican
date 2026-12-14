# 📋 Magnet interface for painting handles

## 📌 Status

**Accepted**: 2026-12-08

## 🤔 Context

- Base inserts get glued into bases, so their magnet layout can't change afterwards.
- Painting handles, transport plates and a drying tray all have to meet those magnets exactly.
- Bambu TPU for AMS (68D) prints inserts about 1 % under size, and other filaments differ.
- Base hollows taper by 11° to 17° from vertical, so one shared angle fits no base well.

## 🔧 Decision

- **Ring position**: a shared lib function places the magnet ring at ⅔ of the measured `inner_diameter` radius, capped where the wall gets too thin. The cap always counts the chamfers.
  - Only base data and magnet size and count go in. Material shrink, `fit_clearance` and `disable_chamfer` never move a magnet.
  - An explicit `magnet_ring_radius` overrides it and has to be set on every mating part.
- **Polarity**: North pole up on every part. Magnetized model parts follow [painting-handle-fine-tip](painting-handle-fine-tip.md): South toward the main body.
- **Insert shape**: a frustum from `inner_opening_diameter` on the tray side to `inner_diameter` toward the model, each measured per base in `bases.json`. Bases without an opening value get a straight cylinder.
- **Material tuning**: the insert grows by the filament's measured shrink so the 0.2 mm `KL_TOLERANCE` gap holds after printing, see [read-material-shrink-from-json](read-material-shrink-from-json.md).
- **Painting handle**: a handle top per base size, as wide as the insert, with magnet pockets open on top and a HomeRacker connector underneath. A standard 5 to 6 unit HomeRacker support plugs in as the handle, secured with a lockpin.
- **Dependency**: homeracker joins `scadm.json` as a pinned GitHub dependency, bumped by Renovate. MakerWorld uploads get flattened.
- **Rejected**:
  - One 25 mm handle top gripping a centre magnet in every insert: large bases wobble and turn on a single magnet.
  - One 25 mm handle top with three support arms out to 160 mm: one magnet holds the whole load, the handle is clumsy on small bases, and spray reaches the TPU underside.
  - A wall angle shared by all bases: the measured angles differ too much.
  - Magnets sealed under a handle top skin: they need a print pause and hold less.

## 📊 Consequences

- Inserts printed before this decision have their magnets out at the wall and don't match handle tops; reprint them.
- Every mating part calls the shared ring function. A test asserts insert and handle top pockets match.
- Each new base needs three measurements (`inner_diameter`, `inner_opening_diameter`, `inner_height`) before handle tops and tapered inserts exist for it.
- Astronomican builds depend on homeracker's connector, support and lockpin API.
- Other filaments need a test print to find their shrink.
