# 📋 Painting handle fine tip

## 📌 Status

**Accepted**: 2026-12-13

## 🤔 Context

- Magnetized parts such as weapons and arms get primed and painted off the model, so each needs a handle of its own.
- Their magnets sit flush on a peg or deep in a socket; one kit's weapon sockets are 4.12 mm wide.
- Hobby magnets for parts are 2 or 3 mm wide; magnet polarity varies per part.

## 🔧 Decision

- **Shape**: a round tip with a flush magnet pocket widens straight into the HomeRacker connector arm, its corners at 45°.
- **Pocket**: magnet diameter plus 0.2 mm, as deep as the magnet.
- **Rim**: three 0.4 mm lines, so the tip stands on the bed with a brim; printed tip down.
- **Magnets**: 2x1, 3x1 and 3x2 by name in the Customizer.
- **Deep sockets**: stacks of magnets on the tip reach them; the docs carry the hint.
- **Polarity**: set per part by sticking the magnet to the part's magnet before gluing; the North-up rule of the handle tops doesn't apply.
- **Socket arm**: shared with the painting handle top.
- **Rejected**:
  - A 1 mm rim: a 3 mm magnet needs 5.2 mm, past the 4.12 mm socket, and a 2 mm magnet needs 4.2 mm.
  - A straight neck sized to reach into sockets: it caps the rim at one line for 3 mm magnets.
  - A one-line rim: the tip barely holds to the bed.

## 📊 Consequences

- The tip doesn't fit narrow sockets by itself; stacked magnets do the reaching.
- Each new magnet size needs a name in `KL_PAINTING_HANDLE_FINE_TIP_MAGNETS`.
- Changes to the socket arm reach handle tops and fine tips alike.
