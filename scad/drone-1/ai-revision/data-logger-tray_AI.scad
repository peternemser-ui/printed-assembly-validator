// =====================================================================
// ARRIS M900  -  Data-Logger Tray  (rev 1)
// =====================================================================
// Flat lipped tray, 165 × 165 mm, spanning two data-logger-clamp-20_AI
// clamps spaced 130 mm apart on the 20 mm OD sub-arm CF tube.
// Left zone: data logger bolted to four raised bosses (90 × 148 mm M4
// pattern).  Right zone: 140 × 50 mm ancillary battery retained by nylon
// straps through four slots and located by four L-shaped corner blocks.
// No nut pockets in tray — M4 nylocks + washers accessed from below.
//
// FASTENERS  Clamp bolts (shared with clamps):
//              4× M4 × 45 mm brass SHCS + 4× M4 brass nylocks
//              (40 mm leaves only 3.6 mm past the 36.4 mm stack — a
//              nylock needs ~5-6 mm to fully engage its insert)
//            Logger mount:
//              4× M4 × 12 mm brass or nylon SHCS + M4 nuts + washers
//            Battery retention:
//              2× nylon straps to suit 4 mm slots (thread flat through)
//            MAGNETIC HYGIENE — NO STEEL, NO ZINC-PLATED HARDWARE.
//
// PRINT  Base DOWN on bed (bosses, lip, corner blocks all rise up —
//        no overhangs needing support).  5 mm brim.  No supports.
//        PETG 245/80, 0.24 mm layers, 4 perimeters, 40% gyroid.
//        (Large flat part — perimeter count and moderate infill for
//        stiffness-to-mass; clamps carry the high-strength spec.)
//
// COORDS  +X drone right, +Y drone forward (along tube), +Z up.
//         Z = 0 at tray bottom face.
//
// Peter Freedman / AuPt Industries - rev 1 - 2026-06-09
// =====================================================================


/* [Output] */
PART = "main";          // "main" | "preview"


/* [Platform tray] */
PLAT_X = 165;
PLAT_Y = 165;
PLAT_T = 5.0;           // 2× the span of 80 mm tray — 5 mm base instead of
                         // ribs (stiffness scales as t^3, so 5 vs 3 = +4.6×)
PLAT_R = 6.0;
LIP_H  = 6.0;           // perimeter lip doubles as stiffening frame
LIP_W  = 3.0;


/* [Clamp interface — must match data-logger-clamp-20_AI.scad] */
BOLT_CX       = 24.25;  // moved 2.25 mm wider (was 22)
BOLT_D        = 4.5;    // M4 clearance
CLAMP_SPACING = 130;    // clamps at Y = ±65 — 79% of tray length, anti-rock


/* [Logger mount — 90 × 148 mm M4 pattern on raised bosses] */
LOGGER_X0     = -27.5;  // pattern centre X (7 mm margin to left inner lip at -79.5)
LOGGER_DX     = 90;     // hole-centre spacing across X
LOGGER_DY     = 148;    // hole-centre spacing along Y
LOGGER_HOLE_D = 4.5;    // M4 clearance — NYLON or BRASS bolts only
BOSS_OD       = 10;
BOSS_H        = 5.0;    // logger sits proud of tray floor — washer clearance


/* [Battery bay — 140 (Y) × 50 (X) pack, right zone] */
BAT_X0    = 47.5;       // battery centre X (spans X = 22.5 to 72.5)
BAT_W     = 50;
BAT_L     = 140;
SLOT_W    = 4;          // strap slot width in X; straps up to ~20 mm can thread flat
SLOT_L    = 22;         // strap slot length in Y
SLOT_XS   = [19, 74.5]; // slot centre X values:
                         //   x=19: clears logger boss right edge at 22.5 (3.5 mm gap)
                         //   x=74.5: 3.0 mm web to inner lip at 79.5 (76 left only
                         //   1.5 mm — under the 1.6 mm min for a loaded strap web)
SLOT_YS   = [-30, 30];  // two strap rows in Y


/* [Battery corner blocks] */
BLOCK_LEG = 12;         // L-arm length along battery edge
BLOCK_W   = 2.0;        // L-arm wall thickness (outboard of battery face)
BLOCK_H   = 4.0;        // block height above tray floor


/* [Branding] */
BRAND_DEPTH = 1.0;


/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
HALF_SP   = CLAMP_SPACING / 2;      // 65 — bolt Y positions

// Logger boss centres:  x = LOGGER_X0 ± LOGGER_DX/2, y = ± LOGGER_DY/2
//   Left column:  x = -27.5 - 45 = -72.5
//   Right column: x = -27.5 + 45 =  +17.5
//   Rows:         y = ±74

// Battery footprint corners (nominal — blocks hug OUTSIDE):
//   x = BAT_X0 ± BAT_W/2  →  22.5, 72.5
//   y = ± BAT_L/2          →  ±70
// NOTE: boss at (17.5, ±74) has BOSS_OD=10 → right edge at x=22.5, south
//   edge at y=69.  This is flush with the inner-X battery corner (22.5, ±70).
//   Any corner block at x=22.5 would intersect the boss cylinder.  Inner-X
//   corner blocks are therefore OMITTED entirely — the bosses themselves act
//   as the -X locators for the battery.  Outer-X corners get full L-blocks.


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

// Single rectangular arm of an L-block corner, placed in XY at tray top (Z=PLAT_T)
module block_arm(x0, y0, dx, dy) {
    // x0,y0 = corner of rectangle; dx,dy = signed extents
    translate([min(x0, x0+dx), min(y0, y0+dy), PLAT_T])
        cube([abs(dx), abs(dy), BLOCK_H]);
}


// =====================================================================
// PLATFORM TRAY
// =====================================================================
module tray_main() {
    difference() {
        union() {
            // ---- base plate ----
            rrect(PLAT_X, PLAT_Y, PLAT_T, PLAT_R);

            // ---- perimeter lip (stiffening frame) ----
            translate([0, 0, PLAT_T])
                difference() {
                    rrect(PLAT_X, PLAT_Y, LIP_H, PLAT_R);
                    translate([0, 0, -e])
                        rrect(PLAT_X - 2*LIP_W, PLAT_Y - 2*LIP_W,
                              LIP_H + 2*e, max(PLAT_R - LIP_W, 1));
                }

            // ---- logger bosses ----
            // Four bosses at [LOGGER_X0 ± LOGGER_DX/2, ± LOGGER_DY/2]
            for (sx = [-1, 1]) for (sy = [-1, 1])
                translate([LOGGER_X0 + sx * LOGGER_DX/2,
                           sy * LOGGER_DY/2,
                           PLAT_T])
                    cylinder(d = BOSS_OD, h = BOSS_H);

            // ---- battery corner blocks ----
            // Only at outer-X corners (x = +72.5) — inner-X corners omitted
            // because the logger bosses at (17.5, ±74) are flush with x=22.5
            // and would intersect any block placed there (see derived notes).
            // The bosses act as the -X battery locators; the lip closes all sides.

            // Arms lie OUTSIDE the battery outline and run back along its
            // edges from each corner (bx, ±by) = (BAT_X0+BAT_W/2, ±BAT_L/2).
            bx = BAT_X0 + BAT_W/2;   // 72.5
            by = BAT_L / 2;          // 70

            // +Y corner: arm along battery top edge (runs -X), arm along
            // right edge (runs -Y).  Arms overlap in the outer corner square
            // — touching only at a point/edge would be non-manifold.
            block_arm(bx + BLOCK_W,  by, -(BLOCK_LEG + BLOCK_W),  BLOCK_W);
            block_arm(bx,  by + BLOCK_W,  BLOCK_W, -(BLOCK_LEG + BLOCK_W));

            // -Y corner: mirror of the above
            block_arm(bx + BLOCK_W, -by, -(BLOCK_LEG + BLOCK_W), -BLOCK_W);
            block_arm(bx, -by - BLOCK_W,  BLOCK_W,  BLOCK_LEG + BLOCK_W);
        }

        // ---- clamp bolt holes through base ----
        // Four holes at [±BOLT_CX, ±CLAMP_SPACING/2]
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx * BOLT_CX, sy * HALF_SP, -e])
                cylinder(d = BOLT_D, h = PLAT_T + 2*e);

        // ---- logger boss through-holes (boss + base) ----
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([LOGGER_X0 + sx * LOGGER_DX/2,
                       sy * LOGGER_DY/2,
                       -e])
                cylinder(d = LOGGER_HOLE_D, h = PLAT_T + BOSS_H + 2*e);

        // ---- battery strap slots ----
        // 4 slots through base, centred at combinations of SLOT_XS × SLOT_YS
        for (cx = SLOT_XS) for (cy = SLOT_YS)
            translate([cx - SLOT_W/2, cy - SLOT_L/2, -e])
                cube([SLOT_W, SLOT_L, PLAT_T + 2*e]);

        // ---- branding on +Y lip outer wall ----
        // Viewer stands at +Y looking -Y, up = +Z; their screen-right is -X.
        // rotate([90,0,180]) = Rz(180)*Rx(90) maps text right(+X)→-X,
        // up(+Y)→+Z, normal/extrude(+Z)→+Y — glyphs face the viewer (no
        // mirror needed) and the extrusion runs +Y.  The glyph plane is sunk
        // BRAND_DEPTH inside the wall and extruded 1 mm proud, so the
        // difference() engraves BRAND_DEPTH deep into the outer face.
        translate([0,
                   PLAT_Y/2 - BRAND_DEPTH,
                   PLAT_T + LIP_H/2])
            rotate([90, 0, 180])
                linear_extrude(height = BRAND_DEPTH + 1)
                    text("AuPt Industries", size = 4, font = "Helvetica",
                         halign = "center", valign = "center");
    }
}


// =====================================================================
// PREVIEW SCENE (ghost tube, ghost battery, ghost logger)
// =====================================================================
module preview_scene() {
    // The tray bottom (Z=0) sits on top of the upper clamp pad face.
    // Upper clamp TAB_TOP_Z = 16.2 mm; so tube axis is 16.2 mm below
    // tray bottom → tube axis at Z = -16.2 relative to tray Z=0.
    TUBE_AXIS_Z = -16.2;
    TUBE_OD     = 20;

    tray_main();

    // ghost 20 mm sub-arm tube running along Y
    color("#2a2a2a", 0.30)
        translate([0, 0, TUBE_AXIS_Z])
            rotate([-90, 0, 0])
                translate([0, 0, -300])
                    cylinder(d = TUBE_OD, h = 600);

    // ghost battery box (50 × 140 × 40 mm) in right zone
    // centred at (BAT_X0, 0) on tray top face
    color("#3a8fdf", 0.25)
        translate([BAT_X0 - BAT_W/2, -BAT_L/2, PLAT_T])
            cube([BAT_W, BAT_L, 40]);

    // ghost logger plate (95 × 155 × 2 mm) resting on boss tops
    color("#60c060", 0.25)
        translate([LOGGER_X0 - 95/2, -155/2, PLAT_T + BOSS_H])
            cube([95, 155, 2]);
}


// =====================================================================
if (PART == "preview") preview_scene();
else                   tray_main();
