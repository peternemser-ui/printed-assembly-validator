# TAIL FINS — six passive-fin concepts for the M900 survey airframe — **rev 6**, 2026-10-26

> **VERSION STAMPING — house rule.** Every page, preview and printed part in this
> project carries its revision. `REV` / `REV_DATE` at the top of
> `tail_fin_concepts_AI.scad` are the single source: they drive the engraving on the
> parts (`C6A BASE rev 6`, `C6 CAP rev 6`), the title block that
> `render_previews.ps1` burns into every PNG in `preview/`, and this title. Bump
> `REV`, re-run `export_stls.ps1` then `render_previews.ps1`, and everything
> re-labels itself. The stamping tool is shared across all part projects:
> `..\..\stamp_pages.py` — see `..\..\VERSIONING.md`.

| rev | date | what changed |
|---|---|---|
| **6** | 2026-10-26 | **Concept 6 split into two parts** (`c6a`/`c6b` cage base + `c6` fin cap) — the rev 5 brass insert was unreachable. New **Voronoi cage** variant. Version stamping on parts and pages. |
| 5 | 2026-10-24 | Concept 6 added: Zeee 3300 4S pack cage + dorsal fin on a 25 mm tube, one part (**superseded — do not print**). |
| 4 | 2026-08-19 | Std blade span 200 → 240 mm, convex LE, 20 mm tip radii, full bullnose; Illustrator artwork pipeline. |
| 3 | 2026-08-18 | Two-colour fin branding (`fin_brand` part, through-cut letters, tail number). |
| 2 | 2026-08-17 | Concept 1 fin socket takes M3 brass heat-set inserts (+X wall 4 → 7.5 mm). |
| 1 | 2026-08-17 | First issue, concepts 1–5. |

2026-11-02 (within rev 6, no geometry change): tail number **FA343F4T9H → N000AB** on the std blade — `TAIL_TEXT` in the
.scad, the Illustrator EPS artwork, and every blade STL / 3MF / preview that carries it were regenerated.

2026-11-07 (within rev 6, no geometry change): the tail number's Arial Bold Italic outlines were replaced with the
custom blocky letterforms from **`lettering.svg`** (same N000AB registration, lowercase stencil style; x-height
set to the old 12 mm cap height, left-aligned with the AuPt Industries line, f/l/k ascenders reach ~17 mm).
`stl/fin_blade_std_2colour.eps`, `stl/fin_blade_std_2colour.3mf`, `stl/fin_blade_std_rev4.eps` and the plan /
eps-check previews were regenerated; the Arial versions are kept in `stl/superseded/`. The legacy SCAD-lettered
variant (`fin_blade_std.stl` + `_brand`, the `_scadtext_` 3MFs) still carries the SCAD `TAIL_TEXT` font — it cannot
use the SVG letterforms and remains superseded by this build.

Purpose: give the M900 passive yaw stiffness at survey speed so the body-fixed yaw
moment (−180 µs motor split at 5 m/s, ×5.8 at 12 m/s) is carried by air, not by
motor-torque headroom. Concepts 1-5 mount on the **26 mm CF cross-brace tube that
carries `data-logger-platform-26_AI`** and all take the **same fin blade**.
Background: `Mission Planner/logs/QUADROTOR/1/Concepts_12ms_Survey_Airframe_2026-08-17.pdf`.

Source: `tail_fin_concepts_AI.scad` (parametric, `CONCEPT` 1–6 + `PART` selector,
`SHOW_ASSEMBLY=true` for a preview). Re-export everything with `export_stls.ps1`
(`-C6Only` for just the concept 6 set), then re-render and re-stamp the pages with
`render_previews.ps1`.

## What to print

| STL (`stl/`) | Concept | Qty | Print orientation | ≈ mass* |
|---|---|---|---|---|
| `fin_blade_std.stl` + `fin_blade_std_brand.stl` | 1, 2, 4, 5 | 1 (C1, C5) / 2 (C2, C4) | flat on bed, no support — **two-colour**, see below | ~75 g |
| `fin_blade_small.stl` | 3 | 4 | flat on bed, no support | ~35 g |
| `c1_collar_dorsal_mount.stl` | **1 — aft collar + dorsal fin** (rev 2: brass-insert socket) | 1 | stand on tube-axis end (bore vertical), no support | ~30 g |
| `c2_rim_rider_bracket_R.stl` / `_L.stl` | **2 — rim-rider twin fins** | 1 each | lay on a Y end face (all faces coplanar at ±26), no support | ~21 g each |
| `c3_tube_end_xtail_sleeve.stl` | **3 — tube-end X-tail** | 1 | stand on the open end (closed wall up), no support | ~71 g |
| `c4_v_saddle_base.stl` + `c4_v_saddle_cap.stl` | **4 — V-saddle twin fins** | 1 + 1 | base on one socket face (35° lean, inside 45°) or tree support; cap flat face down | ~44 + 10 g |
| `c5_extension_coupler.stl` | **5 — 26→22 extension coupler + fin** | 1 | stand on the 26 mm end (bore vertical), no support | ~40 g |
| `c6a_cage_base_25.stl` | **6 — Zeee 3300 4S pack cage, walled** (rev 6) | 1 | cage floor down, bore channel **up**, no support | ~85 g |
| `c6b_cage_base_voronoi_25.stl` | **6 — same cage, Voronoi rib net** (rev 6) | 1 (instead of `c6a`) | cage floor down, bore channel **up**, no support | ~76 g |
| `c6_fin_cap_25.stl` | **6 — upper half shell + dorsal fin socket** (rev 6) | 1 | **joint face down** on the bed, socket up, no support | ~46 g |

\* PETG, 4 walls, 30–35 % gyroid; blades 25 % gyroid. Std fin blade footprint **280 × 174 mm (rev 4)** — needs the A2L's 330 × 320 bed (or lay it diagonally on a 256).
PETG 245/70 per `../config.json`; 5 mm brim on the blades and the tall mounts. Re-torque after first flights (creep).

**Two-colour std blade (rev 3, 2026-08-18).** "AuPt Industries" is 12 mm cap height (~48 pt) at 30 % span,
cut **through the full 4 mm** so the red letters read flush on both faces (correct from the drone's right, mirrored on the left — it's a stencil). Import `fin_blade_std.stl` **and** `fin_blade_std_brand.stl` in
the same drag-and-drop and answer **Yes** to "load as a single object with multiple parts" (Bambu Studio / Orca /
PrusaSlicer) — they are already in the same coordinates. Body → **white** filament, brand part → **red**.
Single-extruder printer: use `fin_blade_std_raised.stl` + `fin_blade_std_raised_brand.stl` (letters stand 1 mm
proud of the top face) and add a filament change (M600) at **Z = 4.0 mm**; everything above that is letters only.
Easiest: open **`stl/fin_blade_std_scadtext_2colour.3mf`** (or `..._scadtext_raised_2colour.3mf`) — one object, two parts
(`fin_body_white`, `AuPt_brand_red`) already on filaments 1 / 2; regenerate with `python make_fin_3mf.py [raised]` after re-exporting.
**All three `.3mf` files are Bambu Studio 2.8 project files** (written by `bambu3mf.py`, 2026-11-04): one object, one part per
colour, part 1 → filament 1 (body), part 2 → filament 2 (letters / inlay), A2L 0.6 nozzle presets from `bambu_project_settings_A2L.json`
(a genuine Bambu Studio save; per-filament lists are widened to two slots). Open with **File → Open project** (or drag in and choose
*load as project*): the fin appears black with white letters, filament 1 = PETG-CF black, filament 2 = PETG white — just map
the two slots to your AMS. A plain core-spec 3MF opens single-colour in Bambu Studio, and a project 3MF with a trimmed settings
block crashes 2.8 (both verified with `bambu-studio.exe --export-3mf`), which is why the writer carries the full block.
(Legacy SCAD-lettered variant — the Illustrator artwork build below is the current design.)
Preview: `preview/fin_blade_std_2colour.png`. Same pair exists for the small blade (`fin_blade_small_brand.stl`, 6 mm text).

**Illustrator artwork pipeline (rev 4, 2026-08-19).** Logo / text are now designed in Illustrator instead of SCAD:
1. `python make_fin_eps.py stl/fin_blade_std_plain.stl [--art old.eps]` → `fin_blade_std_plain.eps`, a 1:1 plan-view
   outline (mm) with the root tab, bolt holes, and — with `--art` — the artwork of an earlier EPS transplanted onto the
   new outline (registered on the 44 mm tab, so a planform change keeps the art in place).
2. Design in Illustrator, save as EPS (live text is fine — embedded Type 1 fonts are rendered; colours: one body
   colour, any number of inlay colours).
3. `python make_fin_3mf_from_eps.py design.eps out.3mf --body stl/fin_blade_std_plain.stl --two-sided 1.5 [--png]`
   → one 3MF, body + one inlay part per colour, cut into the real 3D body (bullnose LE, holes). `--two-sided D`
   pockets the art D mm into the top face as drawn and D mm into the bottom face **mirrored line-by-line in place**
   (solid core between) so it **reads correctly from both sides**; omit it for a through-stencil (mirrored on the
   back). Without `--body` the EPS outline is just extruded 4 mm.
   Current design: `stl/fin_blade_std_2colour.eps` (Eye of Horus + n000ab + AuPt Industries, white on black;
   the tail number is set 2026-11-07 in the custom letterforms from `lettering.svg` — edit that SVG and re-run the
   swap if the number changes again, and note `stl/fin_blade_std_rev4.ai` still carries the old FA343F4T9H in Arial)
   → **`stl/fin_blade_std_2colour.3mf`** (two-sided, 1.5 mm pockets; preview `preview/fin_blade_std_2colour_plan.png`,
   top and bottom faces); `stl/fin_blade_std_rev4.eps` is that art already on the rev 4 outline, ready to refine.

**Insert every blade with the swept tip trailing AFT** (leading edge toward the drone).
The sockets are Y-symmetric so nothing stops you fitting a blade backwards — the sweep tells you.

## Fasteners (all non-ferrous — same magnetic-hygiene rule as the platform)

| Where | Hardware |
|---|---|
| every fin blade → socket (C2–C5) | 2× M3 × 16 NYLON SHCS + 2× M3 NYLON nuts (hex trap on the +X socket face) |
| C1 fin socket (rev 2) | 2× M3 × 16 SHCS (brass or nylon) into 2× M3 × 5.7 BRASS heat-set inserts, seated from the +X socket face (4.0 mm holes, 6.2 deep; +X wall is 7.5 mm). No nuts — blade swaps from the −X side |
| C1, C5 collar stations (1 per bore) | 1× M3 × 16 BRASS SHCS + 1× M3 × 5.7 BRASS heat-set insert (identical to the platform collar kit) |
| C2 rim rider (each) | 1× M3 × 16 NYLON SHCS + nut through the platform rim — **drill the rim wall 3.4 mm** at the bracket hole (rim mid-height, bracket centred at Y = −60 recommended) |
| C3 tube-end sleeve | 1× M3 × 40 NYLON SHCS + nut cross-bolted through sleeve **and tube — drill the CF tube 3.4 mm across, 20 mm from its end** |
| C4 saddle | 4× M3 × 20 NYLON SHCS + 4× M3 NYLON nuts (traps in the cap) |
| C6 clamp, cap → base (rev 6) | **4×** M3 × 16 BRASS SHCS down through the cap flanges into **4×** M3 × 5.7 BRASS heat-set inserts in the base joint face (X = ±21.45, Y = ±18) |
| C6 fin socket (rev 6) | 2× M3 × 16 SHCS into 2× M3 × 5.7 BRASS inserts in the cap's +X socket wall, as C1 |

## The six, in one line each

1. **Aft collar + dorsal fin** — simplest; one standard blade (0.023 m²) on a copy of the platform's own 26 mm collar, anywhere aft of the platform. *Build this first.*
2. **Rim-rider twin fins** — two brackets saddle the platform's 10 mm rim on the ±X sides at the aft end, blades canted 20° outboard; 0.046 m² with no new tube.
3. **Tube-end X-tail** — 40 mm sleeve over the aft tube end, closed wall = tube cap, four small blades at 45/135/225/315° (lower pair clears the ground line); yaw + pitch damping.
4. **V-saddle twin fins** — two-piece pinch clamp anywhere on the bare tube, blades at ±35° dihedral; widest base for a long arm.
5. **Extension coupler + fin** — 26→22 mm step coupler that adds the spare 20 ID/22 OD sub-arm tube as a tail boom, dorsal socket at the joint; buys arm length (fin at 0.9 m+ = smaller fin does the same job).
6. **Battery pack + fin, two parts (25 mm tube)** — a Zeee 3300 mAh 4S pack in a strapped cage under the tube with the standard blade on the crown; the pack is the aft ballast. The only concept with a **25 mm** bore. *See the concept 6 section below.*

## Concept 6 — battery pack + fin, **two parts** (rev 6, 2026-10-26, **25 mm tube**)

Concept 1 grown into a pack mount: a **Zeee 3300 mAh 4S** pack slung under the tube,
the **same dorsal fin socket** on the crown, and a clamp for a **25 mm OD** carbon
tube between them. The blade is unchanged — a `fin_blade_std` printed for concept 1
drops straight into this socket.

**rev 6 splits it into two printed parts** — a cage **base** and a fin **cap** —
because rev 5 could not be assembled. Pick one base style and print it with the cap:

| | base | cap |
|---|---|---|
| walled cage | `c6a_cage_base_25.stl` | `c6_fin_cap_25.stl` |
| Voronoi cage | `c6b_cage_base_voronoi_25.stl` | `c6_fin_cap_25.stl` (same cap) |

```
  Z +58.4  fin socket top    ──┐  fin blade (fin_blade_std, 240 mm span, 0.028 m²)
  Z +15.4  socket floor        │  2× M3 × 16 into brass inserts, +X wall
  Z  +0.4  CAP joint face    ══╧══ upper half shell  ┐
  Z   0    TUBE AXIS         ═════ Ø24.9 bore        │ 4× M3 × 16 brass SHCS,
  Z  -0.4  BASE joint face   ══╤══ lower half shell  ┘ X = ±21.45, Y = ±18
  Z -12.5  deck top          ──┤  4 mm deck — the one member between pack and tube
  Z -16.5  pack top          ──┤
  Z -47.0  pack bottom         │  cage: 141.5 × 45.5 × 30.5 cavity, open aft mouth
  Z -50.0  floor bottom      ──┘  3 mm floor + 10 mm strap flanges
```

### WHY IT IS NOW TWO PARTS — the rev 5 flaw

rev 5 was one part with a **side-split** collar: a 1.2 mm pinch slot running out of
the bore to −X at axis height, two vertical M3 bolts, and brass heat-set inserts in
the **lower lip**. **That part cannot be assembled.** The insert pocket's mouth faces
*into* the pinch slot — from above it is covered by the upper lip, which offers only a
3.4 mm bolt hole, and from below the cage deck sits 2.1 mm under the lip. There is no
path for a heat-set tool from any direction. The flaw is intrinsic to "insert pocket
faces a pinch slot"; no amount of local relief fixes it while the fin owns the crown
and the pack owns the belly.

**Splitting the clamp at the tube axis fixes it outright.** All four insert pockets now
sit in the base's joint face and open **straight up at open sky** with the cap off —
heat-set them in 30 seconds with the base flat on the bench. Three things come free:

- **Both halves print with no horizontal bore crown**, so no droop anywhere. The base's
  bore is a channel opening upward; the cap's bore is a self-supporting arch springing
  off the bed. (rev 5 needed a sanding note for its droopy crown — gone.)
- **Two half shells on four M3 bolts grip a polished CF tube far better** than one hoop
  flexing about a slot — four load paths instead of one, and real normal force.
- **The fin + cap lift off as a unit** without disturbing the pack, the straps, or the
  collar's position along the tube.

`C6_BORE_D = 24.9` is **0.1 mm under** the nominal 25.0 OD on purpose, so the shells
actually pinch; `C6_JOINT_GAP = 0.8` is the closure travel left between the flange
faces. The joint is **not** meant to close flush — a 0.3–0.6 mm residual gap is correct,
exactly like a split shaft collar. If your tube measures over 25.0 and the bolts bottom
out before gripping, set `C6_BORE_D = 25.1` and re-export.

### Concept 6b — the Voronoi cage

`c6b_cage_base_voronoi_25.stl` replaces the rectangular lightening windows with a
Voronoi rib network across **both side walls and the floor**. The deck, the aft mouth
band, the forward end wall and the strap flanges stay solid — the deck bridges the
cavity and carries the whole clamp, the end wall is the pack's fore stop and holds the
lead notch, and the flanges are only 3 mm thick with the strap slots already through
them.

The cells come from a **jittered grid**, not pure random, and that is the point: equal
cell area means equal rib length everywhere, so there are no thin slivers (which print
badly and crack) and no fat solid patches (which carry no load for their mass). The
result is a closed, roughly isotropic rib truss with no weak direction — unlike the
rev 5 rectangular windows, which hinge about their long axis.

Dial it in the `[Concept 6 — Voronoi cage]` block:

```scad
VOR_CELL = 13;     // mean cell pitch, mm
VOR_RIB  = 2.6;    // rib width between cells  (the assert refuses < 2.0)
VOR_R    = 2.0;    // cell corner radius — no stress risers, no sliver tips
VOR_JIT  = 0.34;   // jitter as a fraction of pitch; 0 = plain grid, >0.45 = slivers
VOR_SEED = 42;     // different pattern, same statistics
```

Measured, not estimated: the Voronoi net removes **23 cm³** of cage wall against a plain
unlightened cage. `c6a`'s rectangular windows already take out 14.3 cm³ of that, so the
real choice between them is the remaining **8.8 cm³ — 78.8 → 70.0 cm³, about 9.5 g** off
the tail, where every gram sits on a 0.6 m arm. It costs ~50 s of CGAL time to render
(the solid cage is ~45 s) and a slightly fussier first layer.

If you want more off it, raise `VOR_CELL` before you drop `VOR_RIB`: removal goes as
`((cell - rib)/cell)²`, so 13 → 16 mm cells buy another ~1.5 cm³ with the ribs unchanged,
while thinning the ribs buys the same gram at the cost of the thing carrying the load. Choose it for the lower mass and the much better airflow over the pack; choose
`c6a` if you would rather have the solid walls bearing on the pack or a faster print.

### MEASURE YOUR PACK FIRST

The fit is three numbers at the top of the `[Concept 6 — THE PACK]` block:

```scad
BATT_L = 139; BATT_W = 43; BATT_H = 29;   // Zeee 3300 mAh 4S, nominal
```

Those are the catalogue figures. Zeee shrink-wrap runs 1–2 mm over nominal and varies
between batches, so **put calipers on the actual pack** (over the wrap, at its fattest)
and edit these three lines before exporting. `BATT_CLR_*` adds 2.5 / 2.5 / 1.5 mm of
slop on top. Nothing else in the file depends on them.

### How it goes together

1. Heat-set **4× M3 × 5.7 brass inserts** into the **base's joint face** — the four
   pockets at X = ±21.45, Y = ±18, 4.0 mm holes 6.2 deep with a 4.6 mm lead-in mouth.
   The base sits flat on the bench and every pocket points at the ceiling. There is a
   blind Ø3.4 relief under each one so an M3 × 16 cannot bottom out.
2. Heat-set **2× M3 × 5.7 brass inserts** into the **cap's +X fin-socket wall** (as
   concept 1), seated from the +X face.
3. Drop the blade into the cap's socket, **swept tip trailing aft**, 2× M3 × 16 into
   those inserts. Easier now than with the cap on the tube.
4. Lay the base's bore channel onto the tube at the station you want, put the cap over
   it, and run the **4× M3 × 16 brass SHCS** down through the cap flanges into the base
   inserts. Tighten in a cross pattern, a little at a time. **Re-torque after the first
   flights** — PETG creeps.
5. Slide the pack in through the **open aft mouth, leads first**; the leads come out of
   the notch in the forward end wall, which is also the fore stop.
6. Two **25 mm velcro straps**, one fore and one aft of the collar: up through the
   floor-flange slot on one side, over the pack, down through the slot on the other.

### Print

**Base — cage floor down on the bed, bore channel up, no supports.** One thing to know:
the 4 mm deck **bridges 45.5 mm** across the cavity roof. PETG handles it; if your
slicer sags, turn on "bridge over infill" or paint supports under the deck only.
On `c6b`, the floor's Voronoi holes mean the first layer is a rib net — give it a 5 mm
brim and make sure the bed is clean.

**Cap — joint face down on the bed, socket pointing up, no supports.** All of the cap's
flat faces (half-shell joint, four flange undersides) are coplanar at the joint plane,
so it sits dead flat. The bore becomes a self-supporting arch and the fin slot a
vertical channel.

PETG 245/70 per `../config.json`, 0.20 mm layers, 4 walls, 35 % gyroid, 5 mm brim.

### Fasteners (concept 6 rev 6, all non-ferrous)

| Where | Hardware |
|---|---|
| fin blade → socket (cap) | 2× M3 × 16 brass or nylon SHCS into 2× M3 × 5.7 **brass inserts** (+X socket wall) |
| clamp, cap → base | **4×** M3 × 16 **brass** SHCS, vertical, into **4×** M3 × 5.7 brass inserts in the base joint face |
| pack retention | 2× 25 mm velcro straps (≈ 200 mm each) |

### Before you fly it

A 3300 mAh 4S Zeee is **≈ 400 g**. Hung off the tail it is a large aft moment — 400 g at
a 0.6 m arm is 0.24 kg·m — so re-level the airframe and re-check CG after fitting, and
expect more yaw/pitch inertia (`ATC_ANG_*` / `ATC_RAT_*` may want a look). If that aft
shift is the point — ballasting a nose-heavy survey payload — it is doing two jobs at
once. Also give the clamp some grip: a strip of 0.4 mm silicone or a wrap of grip tape
in the bore stops the 400 g from walking along a polished CF tube. The two-shell clamp
needs this less than rev 5 did, but it is still 400 g on carbon.

Pages: `preview/c6a_base.png`, `c6a_base_joint.png` and `c6a_base_inserts.png`
(**the four insert pockets, open to the sky — this is the fix**),
`c6a_base_side.png`, `c6a_base_front.png`,
`c6a_base_bottom.png`, `c6_cap.png`, `c6_cap_underside.png`,
`c6b_base_voronoi.png`, `c6b_base_voronoi_side.png`, `c6b_base_voronoi_bottom.png`,
`assembly_c6.png`, `assembly_c6_voronoi.png`. All stamped `rev 6`.

## Sizing note

Standard blade (rev 4): span **240** / root 140 / tip 90 mm, 20° sweep, convex leading edge (12 mm bulge),
20 mm tip radii, 4 mm flat plate with a full bullnose along LE and tip, square TE and root
(symmetric on purpose — no camber = no built-in yaw trim; trim by moving the fin aft or adding the second one).
Area 0.028 m² each (rev 1–3 was span 200 / 0.023 m²). At 12 m/s and 5° sideslip ≈ 0.4 N side force ≈ 0.25 N·m at 0.6 m arm.
Concept sheet recommendation for this airframe: 0.03–0.06 m² total at ~0.6 m, or less area on a longer arm (concept 5).
Fly the speed ladder (6→8→10 m/s) on the current airframe first — the measured yaw-split-vs-speed curve sets the fin area.

`preview/assembly_c1..5.png` show each concept with blades fitted on a ghost tube.
