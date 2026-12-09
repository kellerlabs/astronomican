# 📋 Oval base inserts

## 📌 Status

**Accepted**: 2026-12-08

## 🤔 Context

- Oval bases need magnet inserts that mate with the same parts as round ones. See [magnet-interface-for-painting-handles](magnet-interface-for-painting-handles.md).
- Only the 60x35.5 oval is measured so far. It has a 5.44 mm wide, 0.82 mm high nub in the centre of its hollow.
- GW publishes no shape definition for its ovals.

## 🔧 Decision

- **Shape**: a superellipse |x/a|ⁿ + |y/b|ⁿ = 1, set by measured length and width at the opening and at the deep end, tapering between them like the round frustum. Each base stores its exponent n; 2 is a true ellipse.
- **Finding n**: a fit gauge prints inserts at several exponents, each labelled on the tray side. The one that sits in the base without rotating sets n.
- **Magnets**: `oval_magnet_layout()` places them on an ellipse at ⅔ of the inner length and width, each axis capped by the wall. 2 sit on the long axis, 4 form a cross. Ovals from 90 mm length default to 4.
- **Nub**: a nub listed in `bases.json` gets a centred recess 0.2 mm larger all round. Round bases take the same fields.
- **Customizer**: one `base` dropdown names round bases by diameter and ovals by length x width.
- **Rejected**:
  - A centre magnet: the nub sits there.
  - Rings of 3 or more on the ellipse: positions spread by angle bunch toward the ends, and no oval needs them yet.
  - A stadium outline: the 60x35.5 shows no straight flanks.
  - A four-arc outline: two more measured radii per base, where one exponent from a gauge print does the job.

## 📊 Consequences

- A true ellipse rotated in the 60x35.5 with gaps at the shoulders, so the base is fuller than an ellipse. A superellipse also matches four-arc outlines within a few hundredths.
- The 60x35.5 fits at n = 2.2: 2.15 leaves gaps at the shoulders, 2.25 is too full. Every other oval assumes 2.2, flagged unverified in `bases.json`.
- Each further oval needs a gauge print to confirm or correct the assumed 2.2.
- Each oval needs five measurements, plus the nub where present, before it renders.
- Handle tops for ovals call `oval_magnet_layout()` and share the insert's outline exponent.
