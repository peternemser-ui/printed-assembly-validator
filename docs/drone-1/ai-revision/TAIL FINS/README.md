# TAIL FINS — five passive-fin concepts for the 26 mm logger-platform tube (rev 5, 2026-10-27)

Purpose: give the M900 passive yaw stiffness at survey speed so the body-fixed yaw
moment (−180 µs motor split at 5 m/s, ×5.8 at 12 m/s) is carried by air, not by
motor-torque headroom. All five mount on the **26 mm CF cross-brace tube that
carries `data-logger-platform-26_AI`** and all take the **same fin blade**.
Background: `Mission Planner/logs/QUADROTOR/1/Concepts_12ms_Survey_Airframe_2026-08-17.pdf`.

Source: `tail_fin_concepts_AI.scad` (parametric, `CONCEPT` 1–5 + `PART` selector,
`SHOW_ASSEMBLY=true` for a preview). Re-export everything with `export_stls.ps1`.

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

\* PETG, 4 walls, 30–35 % gyroid; blades 25 % gyroid. Std fin blade footprint **335 × 213 mm (rev 5)** — that is *wider than the 330 mm bed in X*, so it only fits the A2L **rotated ~19.6°**, where it lands in 302 × 292 mm with ~14 mm clear on every edge. The 3MFs ship with that rotation baked into the build item; if you re-arrange, leave rotation enabled or it will not fit.
PETG 245/70 per `../config.json`; 5 mm brim on the blades and the tall mounts. Re-torque after first flights (creep).

**Two-colour std blade (rev 3, 2026-08-18).** "AuPt Industries" is 12 mm cap height (~48 pt) at 30 % span,
cut **through the full 4 mm** so the red letters read flush on both faces (correct from the drone's right, mirrored on the left — it's a stencil). Import `fin_blade_std.stl` **and** `fin_blade_std_brand.stl` in
the same drag-and-drop and answer **Yes** to "load as a single object with multiple parts" (Bambu Studio / Orca /
PrusaSlicer) — they are already in the same coordinates. Body → **white** filament, brand part → **red**.
Single-extruder printer: use `fin_blade_std_raised.stl` + `fin_blade_std_raised_brand.stl` (letters stand 1 mm
proud of the top face) and add a filament change (M600) at **Z = 4.0 mm**; everything above that is letters only.
Easiest: open **`stl/fin_blade_std_scadtext_2colour.3mf`** (or `..._scadtext_raised_2colour.3mf`) — one object, two parts
(`fin_body` → extruder 1, `AuPt_brand` → extruder 2) already assigned; regenerate with `python make_fin_3mf.py [raised]` after re-exporting.
(Legacy SCAD-lettered variant — the Illustrator artwork build below is the current design.)
Preview: `preview/fin_blade_std_2colour.png`. Same pair exists for the small blade (`fin_blade_small_brand.stl`, 6 mm text).

**Illustrator artwork pipeline (rev 5, 2026-10-27).** Logo / text are now designed in Illustrator instead of SCAD:
1. `python make_fin_eps.py stl/fin_blade_std_plain.stl [-o out.eps] [--art old.eps] [--art-scale K]` → a 1:1 plan-view
   outline (mm) with the root tab, bolt holes, and — with `--art` — the artwork of an earlier EPS transplanted onto the
   new outline (registered on the 44 mm tab, so a planform change keeps the art in place). Registration is **rigid** —
   the tab never changes size — so art moved onto a bigger blade keeps its old absolute size and bunches up at the root;
   `--art-scale K` scales it about the tab centre. rev 4 → rev 5 used `--art-scale 1.23`, matching the planform growth.
2. Design in Illustrator, save as EPS (live text is fine — embedded Type 1 fonts are rendered; colours: one body
   colour, any number of inlay colours).
3. `python make_fin_3mf_from_eps.py design.eps out.3mf --body stl/fin_blade_std_plain.stl --two-sided 1.5 [--png]`
   → one 3MF, body + one inlay part per colour, cut into the real 3D body (bullnose LE, holes). `--two-sided D`
   pockets the art D mm into the top face as drawn and D mm into the bottom face **mirrored line-by-line in place**
   (solid core between) so it **reads correctly from both sides**; omit it for a through-stencil (mirrored on the
   back). Without `--body` the EPS outline is just extruded 4 mm.
   Current design: **`stl/fin_blade_std_rev5.eps`** (Eye of Horus + FA343F4T9H + AuPt Industries, white on black)
   → **`stl/fin_blade_std_2colour.3mf`** (two-sided, 1.5 mm pockets; preview
   `preview/fin_blade_std_2colour_plan.png`, top and bottom faces). Open the `_rev5.eps` in Illustrator to refine.
   `stl/fin_blade_std_2colour.eps` / `_rev4.eps` / `_rev4.ai` are the rev 4 art, kept for reference.

**The Eye of Horus is real now (2026-10-27).** What the Illustrator EPS actually carried was *not* a wedjat —
the parse left a vertical almond, a loose spiral and a stray stroke, with no brow and no tail in the right
places; transplanting it across revs just carried the mistake forward. `wedjat.py` pulls the genuine
hieroglyph instead — **U+13080 EGYPTIAN HIEROGLYPH D010**, out of `C:\Windows\Fonts\seguihis.ttf`
(Segoe UI Historic, ships with Windows 10/11) — and returns clean closed outlines: brow, almond eye, pupil,
teardrop, spiral tail. `make_fin_art.py` keeps the lettering groups from the existing artwork, drops the
outboard-most group (the broken eye) and places the real one:

```
python make_fin_art.py --art stl/fin_blade_std_rev5.eps -o stl/fin_blade_std_rev5.eps \
       --eye-h 78 --eye-at 0.62 --eye-face fwd --png
```

`--eye-h` is the brow-to-tail height, i.e. the extent along the **span**; the glyph is 1.389 : 1 (w:h), so its
chord extent comes out 1.389× that. It is rotated −90° exactly like `fin_text()`, so with the fin upright and
the tip trailing aft the eye reads upright and **looks forward, toward the leading edge**. Current placement:
78 mm span × 108 mm chord at 62 % span, 9.4 mm clear of the blade edge (lettering 9.6 mm). The script warns if
anything comes within 4 mm of the edge or 6 mm of the lettering.

   Rebuild after any planform change:
   ```
   bash export_stls.sh
   python make_fin_eps.py stl/fin_blade_std_plain.stl -o stl/fin_blade_std_rev<N>.eps \
          --art stl/fin_blade_std_rev<N-1>.eps --art-scale <k>     # transplant lettering
   python make_fin_art.py --art stl/fin_blade_std_rev<N>.eps -o stl/fin_blade_std_rev<N>.eps \
          --eye-h 78 --eye-at 0.62 --png                           # re-place the real eye
   python make_fin_3mf_from_eps.py stl/fin_blade_std_rev<N>.eps stl/fin_blade_std_2colour.3mf \
          --body stl/fin_blade_std_plain.stl --two-sided 1.5 --png
   python make_fin_3mf.py ; python make_fin_3mf.py raised
   ```

**3MF format (fixed 2026-10-27).** All three `.3mf` files are written by `bbl3mf.py` as **Bambu-native**
projects: `Metadata/model_settings.config` pins each part to its own extruder and
`Metadata/project_settings.config` carries the A2L / 0.6 nozzle / PETG-CF presets. Earlier builds shipped a
bare core-spec 3MF (geometry + `<basematerials>` only); Bambu Studio ignores core-spec materials, so it threw
*"The 3mf file has invalid config, load geometry data only"* and merged everything into one black part. If you
add a new multi-colour build, call `bbl3mf.write()` — never hand-roll the XML. Machine presets and the bed size
live at the top of `bbl3mf.py`; change them there if the target printer changes. `write(..., rotate='auto')`
(the default) spins the footprint to find the angle with the most plate clearance and bakes it into the build
item transform — the meshes themselves stay in design coordinates. Pass `rotate=None` for square-on, or a number
of degrees to force one. It prints a WARNING if the result still does not fit.

**Exporting STLs.** Use **`bash export_stls.sh`**. `export_stls.ps1` does the same thing, but Windows PowerShell
5.1 strips the embedded double quotes when it hands `-D 'PART="fin"'` to a native exe, so OpenSCAD sees
`PART=undef` and every render dies on `assert "no part 'undef'"` — the .ps1 now backslash-escapes them, but the
Bash version needs no such care.

**Printing the two-colour blade.** It needs **two filament slots (AMS)** — the inlay pockets are cut into both
faces, so the two colours share layers from Z 0 and a manual M600 swap cannot do it. For a single-extruder
swap, use the `..._raised_2colour` variant instead (art proud of the top face, one change at Z = 4.0 mm).
At the house 0.6 nozzle / 0.62 mm line width, ~21 % of the artwork area is narrower than one extrusion and
will come out soft — that is mostly the **lettering** (the eye alone keeps 83 % of its area above one
extrusion, since the font glyph has fatter strokes than the old traced art). A **0.4 nozzle** renders both
cleanly, and 4 mm of blade at 0.2 mm layers is not a long print — worth the swap for the show face.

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

## The five, in one line each

1. **Aft collar + dorsal fin** — simplest; one standard blade (0.023 m²) on a copy of the platform's own 26 mm collar, anywhere aft of the platform. *Build this first.*
2. **Rim-rider twin fins** — two brackets saddle the platform's 10 mm rim on the ±X sides at the aft end, blades canted 20° outboard; 0.046 m² with no new tube.
3. **Tube-end X-tail** — 40 mm sleeve over the aft tube end, closed wall = tube cap, four small blades at 45/135/225/315° (lower pair clears the ground line); yaw + pitch damping.
4. **V-saddle twin fins** — two-piece pinch clamp anywhere on the bare tube, blades at ±35° dihedral; widest base for a long arm.
5. **Extension coupler + fin** — 26→22 mm step coupler that adds the spare 20 ID/22 OD sub-arm tube as a tail boom, dorsal socket at the joint; buys arm length (fin at 0.9 m+ = smaller fin does the same job).

## Sizing note

Standard blade (rev 5): span **295** / root 172 / tip 110 mm, 20° sweep, convex leading edge (15 mm bulge),
25 mm tip radii, 4 mm flat plate with a full bullnose along LE and tip, square TE and root
(symmetric on purpose — no camber = no built-in yaw trim; trim by moving the fin aft or adding the second one).
Area **0.0416 m²** each (rev 4 was span 240 / 0.0276 m²; rev 1–3 span 200 / 0.023 m²).
One blade now meets the concept sheet's 0.03–0.06 m² total on its own at ~0.6 m.
Fly the speed ladder (6→8→10 m/s) on the current airframe first — the measured yaw-split-vs-speed curve sets the fin area.

**rev 5 is a uniform 1.23× of the rev 4 planform, and nothing else.** `TAB_L` 40, `TAB_C` 44,
`TAB_HOLE_D/P/Z` and `FIN_T` 4.0 are byte-for-byte what they were, so rev 5 blades drop into every
existing C1–C5 socket and rev 4 blades still fit. `TAB_AT` stays a *fraction* of the root chord, so the
tab remains at 32 % chord and the blade simply overhangs the socket further. Verified on the exported
STL: tab 40.000 × 44.000 × 4.000 mm, four Ø3.40 holes at 11.0 / 29.0 mm depth, 24.000 mm chord pitch.

**Two consequences of the growth — read before flying.**
*Mass:* solid volume 184 cm³ per blade, up from 119 cm³; expect roughly **140–165 g** in PETG-CF at the
house settings against ~95–110 g for rev 4. Two of them is ~300 g hung at the tail — recheck CG and HWR.
*Root load:* side force scales with area (k² = 1.51×) and the centre of pressure moves out with span
(k = 1.23×), so the **root bending moment goes up ~1.86×** — carried by the same 44 × 40 mm tab and the
same two M3 **nylon** bolts at the same 24 mm pitch. The nylon bolts are the weak link and they do not
get any stronger. If a flight loads one up, the interface-preserving fix is a thickened root pad outboard
of X = 0 (the socket mouth), not a bigger tab. To dial the blade back instead, scale `FIN_SPAN`,
`FIN_ROOT_C`, `FIN_TIP_C`, `FIN_TIP_R` and `FIN_LE_BULGE` together and leave the tab block alone —
240 / 140 / 90 / 20 / 12 is rev 4, and 270 / 158 / 101 / 23 / 14 is the largest blade that fits the plate
square-on with no rotation (+27 % area).

`preview/assembly_c1..5.png` show each concept with blades fitted on a ghost tube.
