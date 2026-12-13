# 📋 Painting handle fine tip

## 📌 Status

**Accepted**: 2026-12-13

## 🤔 Context

- Magnetized parts such as weapons and arms get primed and painted off the model, so each needs a handle of its own.
- Their magnets sit flush on a peg or deep in a socket, often behind armour plates; one kit's weapon sockets are 4.12 mm wide.
- Hobby magnets for parts are 2 or 3 mm wide.
- Parts point down, sideways or up, so the handle tops' North-up rule has no fixed meaning on them.

## 🔧 Decision

- **Shape**: the HomeRacker connector socket narrows into a round neck, which tapers at 45° to a single-line tip around the magnet pocket.
- **One height**: the cone takes the 2x1 magnet's 45° cone height for every magnet size, so wider necks meet the socket steeper; with the default neck, every tip fits the default fine tip bin.
- **Tip**: one 0.4 mm line around a pocket 0.2 mm wider than the magnet, 4 mm across for 3 mm magnets, so it reaches into narrow sockets.
- **Neck**: three 0.4 mm lines around the magnet, `neck_length` 0 to 20 mm, 8 mm by default, so the tip reaches past armour around a part's magnet.
- **Pocket**: half the magnet's height, rounded up to whole layers; the magnet stands about half proud and is glued.
- **Print orientation**: socket down, no brim; the cone is hollow with 2 mm walls, so nothing bridges, and keeps three layers under the pocket.
- **Support stop**: ledges in the socket's corners overlap a support's flat end by about 1.5 mm, so it stops at 15 mm and its lockpin holes line up.
- **Magnets**: 2x1, 3x1 and 3x2 by name in the Customizer.
- **Deep sockets**: stacks of magnets on the tip reach past the neck; the docs carry the hint.
- **Polarity**: on magnetized parts each magnet's South pole faces the model's main body, the same across a unit; the tip stands in for the body and is glued North pole up, like every handle top, so one set of tips holds every part.
- **Socket arm**: shared with the painting handle top.
- **Rejected**:
  - A 1 mm rim at the tip: a 3 mm magnet needs 5.2 mm, past the 4.12 mm socket.
  - A cone straight from tip to socket, printed tip down with a three-line rim for bed adhesion: the slope hits armour around the magnet, three stacked magnets had to bridge the gap.
  - A flat ceiling over the socket, printed socket down: it bridges 15 mm and sags.
  - A 45° cone for every magnet size: tips of one neck length differ in height, so the bin height depends on the magnet.
  - Polarity set per part by sticking the tip's magnet to the part first: tips stop being interchangeable, and both poles need their own set.

## 📊 Consequences

- The neck length alone sets the bin height: up to 8 mm fits a 6-unit fine tip bin, for every magnet size.
- Each new magnet size needs a name in `KL_PAINTING_HANDLE_FINE_TIP_MAGNETS`.
- Changes to the socket arm reach handle tops and fine tips alike.
