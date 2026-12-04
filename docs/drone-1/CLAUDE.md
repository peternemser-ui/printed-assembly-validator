# 3D Printed Parts — ARRIS M900 Magnetometer Drone

This folder holds OpenSCAD source and STL output for parts that bolt onto an
**ARRIS M900** octocopter being built up as an airborne **fluxgate gradiometer**
platform. The mission: hang two fluxgate magnetometers, a data logger, and a
radar altimeter from a **cross brace fitted to the landing struts**.

Author / brand: **AuPt Industries LLC** — my own company. These designs and this code are my own work; no employer or client has any claim on them.

---

## Airframe context (won't change between conversations)

- **Frame**: ARRIS M900, 8-arm hex layout, carbon fiber plate.
- **Battery**: Tattu TAA22K6SP25x9 — 6S 22000 mAh, **215.9 × 96 × 69 mm**.
- **Battery cradle**: already designed (`battery_cradle.scad` rev 10 + `strap_plate.scad` rev 4). Bolts to 8 plate holes — corners 103 mm apart in X / 168.98 mm in Y, middle row 105.4 mm in X / 20 mm in Y.
- **Drone plate hole patterns** (from `placement.pdf`):
  - 131.44 mm spacing (outer), 106.60 mm (inner), 69.52 mm pair, 26.05 mm tight pair, 26.64 mm diag.
- **Landing struts**: standard ARRIS M900 round carbon tube. *OD to be measured before designing — ask the user.*
- **Cross-brace tube**: 3K matte CF, **ROUND 24 mm ID / 26 mm OD × 500 mm**, 1 mm wall. (User's spec "24mm x 26mm x 500mm" = ID × OD × L, NOT a rectangular section. Same convention applies to any other CF tube on the build — two-number "AxB" dimensions are ID×OD for round 3K tubes.)
- **Magnetometer sub-arm tube**: 3K matte CF, **ROUND 20 mm ID / 22 mm OD × 330 mm**, 1 mm wall. Two of these (one per magnetometer) hold the gradiometer pair away from drone EMI.
- **Coordinate convention** (used by every SCAD file): `+X` drone right, `+Y` drone forward, `+Z` up toward the plate.

## Mission-critical constraints

1. **Magnetometer hygiene** — per the vendor reference doc (`Installation of fluxgate magnetometer on drone reference.pdf`):
   - Material near the sensor must have **near-zero magnetic permeability**: carbon fiber, 100 % aluminum, brass, nylon, or PETG. **No steel, no zinc-plated hardware, no neodymium magnets, no ferrous nuts/bolts.**
   - Vendor wants **≥ 2 m** between sensor and drone body. The landing-strut cross brace can't deliver 2 m — the workaround is a **gradiometer pair** (two sensors with a fixed baseline) so the drone's signature subtracts out. Note this trade-off whenever it's relevant.
2. **CG / balance** — every payload mount should consider total mass and lever arm from the drone's center of gravity. Symmetric mounting on the cross brace is the default.
3. **Vibration** — sensors will see strut vibration. Mounts should be stiff enough not to resonate, but the design choice (rubber isolators vs. rigid) is the user's call — surface the trade.

## File / revision conventions

- Each part lives in **one `.scad` file**. Revisions bump the `rev N` number in the header comment block; do not fork to `_v2.scad`. STL exports are named `<part>.stl` with version suffix only when an old STL must be kept for reference.
- The fluxgate magnetometer the user has on hand: **146 × 32 × 32 mm**, **2 × M4** mounting holes on the long face, 25 mm from one end, 50 mm apart (see `Screw holes at back.png`). DB-9 connector on the opposite face.
- Primary mission reference: `UAV mounted gradiometer-1.doc` (binary Word file — read with Bash + `antiword`/`pandoc` if available, or ask the user to paste relevant sections).

## OpenSCAD coding conventions (mirror `battery_cradle.scad`)

Every new SCAD file must follow this skeleton:

```scad
// =====================================================================
// <PROJECT NAME>  -  <Part description>  (rev N)
// =====================================================================
// <2-4 line description of what this part does and how it mounts>
//
// PRINT  <orientation, brim, supports>
//        PETG 235/80, 0.24 mm layers, 3 perimeters, <infill>% gyroid.
//
// COORDS  +X drone right, +Y drone forward, +Z up.
//
// AuPt Industries LLC - rev N - YYYY-MM-DD
// =====================================================================

/* [Section name] */
PARAM_NAME = value;     // inline comment if non-obvious

/* [Rendering] */
$fn = 96;
e = 0.01;

// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

// =====================================================================
// MODULES
// =====================================================================
module part_name() { ... }

part_name();
```

Required elements:

- Header block with **rev number, date, author**, print orientation, print settings, coord convention.
- Parameters grouped into `/* [Section] */` blocks so OpenSCAD Customizer picks them up.
- `$fn = 96` and `e = 0.01` are the standing defaults.
- `rrect(w, l, h, r)` helper for rounded rectangles (paste it in — don't import).
- **"AuPt Industries"** branding engraved on at least one visible face, 1.0–1.2 mm deep, mirrored on X so it reads correctly from the visible side. Cap height ~6–7 mm.
- Print settings comment: PETG 235/80, 0.24 mm layers, 3 perimeters, 30–40 % gyroid is the house default.

## Slash commands available in this project

Type these in the prompt to start a workflow:

- `/new-cross-brace` — design the landing-strut cross brace that everything else hangs from.
- `/new-sensor-mount` — design a hanger for one specific sensor (mag / data logger / radar).
- `/new-bracket` — generic catch-all bracket for anything not covered above.
- `/revise-part` — bump an existing `.scad` to the next rev and apply a specific change.

Each command will route to the right specialist subagent (`scad-author`, `mount-designer`, `print-checker`).

## File inventory (as of 2026-05-22)

| File | Purpose |
|------|---------|
| `battery_cradle.scad` / `.stl` | rev 10 platform, 8-bolt mount, 2× nylon strap routing |
| `strap_plate.scad` | rev 4 anchor plate glued to battery underside |
| `placement.pdf` | annotated photo of M900 plate with hole-pattern dimensions |
| `IMG_2171.jpeg` | M900 plate photo (cleaner, no annotations) |
| `Screw holes at back.png` | fluxgate sensor mounting drawing (146×32×32, 2×M4) |
| `Installation of fluxgate magnetometer on drone reference.pdf` | vendor mounting advice |
| `UAV mounted gradiometer-1.doc` | mission/methodology reference (binary .doc) |
