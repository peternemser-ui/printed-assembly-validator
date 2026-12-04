// =====================================================================
// ARRIS M900  -  Internal-Spigot Tube Reducer 20→26 mm OD  (rev 1)
// =====================================================================
// Joins the 24 mm ID / 26 mm OD cross-brace CF tube (large spigot,
// Z=0 end) to an 18 mm ID / 20 mm OD sub-arm CF tube (small spigot,
// top end).  10 mm through bore passes DB-9 sensor cable (6–8 mm body).
// Retention by tape only — no hardware (magnetometer hygiene).
//
// HIGH STRENGTH DESIGN: asymmetric spigots — small spigot is 5 mm
// longer (40 vs 35 mm) because the cantilevered sub-arm side sees
// the full sensor bending moment.  A 6.5 mm load-transfer cone in
// the stop ring feeds sub-arm bending into the full ring mass before
// it reaches the cross-brace spigot.  10 mm bore gives 3.9 mm wall
// at both spigots — prints as solid perimeters at 5 walls.
//
// PRINT  Stand upright, LARGE spigot on bed.  No supports required.
//        5 mm brim (mandatory — tall narrow part, 87 mm).
//        HIGH STRENGTH: PETG 245/80, 0.24 mm layers, 5 perimeters,
//        80% gyroid, 6 top/bottom layers.  (3.9 mm walls print as
//        solid perimeters at 5 walls; +10 C for layer adhesion.)
//        Outer perimeter max 35 mm/s; first 15 layers max 25 mm/s.
//        Minimum layer time 2 s.
//
// COORDS  +X drone right, +Y drone forward, +Z up.
//         Z=0 at the bed face (large-spigot end / cross-brace end).
//
// Peter Freedman / AuPt Industries - rev 1 - 2026-06-09
// =====================================================================


/* [Output] */
PART = "main";                 // "main" | "preview"


/* [Bore] */
BORE_D = 10.0;                 // 3.9 mm wall at BOTH spigots; DB-9 cable body is 6–8 mm


/* [Large spigot — fits 26 mm OD / 24 mm ID cross-brace tube] */
LARGE_SPIGOT_OD = 23.8;        // DO NOT CHANGE — 0.2 mm under 24 mm CF bore
LARGE_SPIGOT_L  = 35.0;        // matches tube-coupler-26 rev 3


/* [Small spigot — fits 20 mm OD / 18 mm ID sub-arm tube] */
SMALL_SPIGOT_OD = 17.8;        // DO NOT CHANGE — 0.2 mm under 18 mm CF bore (measure tube first!)
SMALL_SPIGOT_L  = 40.0;        // longer: cantilevered sub-arm side sees the bending


/* [Stop ring / transition] */
STOP_RING_OD   = 26.0;         // flush with cross-brace tube OD — tape lies flat
STOP_RING_W    = 12.0;         // total: chamfer + band + cone
STOP_CHAMFER   = 1.5;          // underside lead-in (23.8→26) — self-supporting print
BRAND_BAND_H   = 4.0;          // cylindrical 26 OD band — branding lives here, visible after assembly
CONE_TOP_OD    = 20.0;         // cone tapers 26→20, flush with sub-arm tube OD


/* [Relief slots] */
RELIEF_COUNT        = 4;
RELIEF_SLOT_W       = 2.5;
RELIEF_SLOT_D_LARGE = 0.8;     // large spigot: 3.9 wall → 3.1 min
RELIEF_SLOT_D_SMALL = 0.5;     // small spigot: shallower for strength (3.9 → 3.4 min); set 0 to delete
RELIEF_SLOT_L_LARGE = 33.0;    // 1 mm shy of each end (35 - 1 - 1)
RELIEF_SLOT_L_SMALL = 38.0;    // 1 mm shy of each end (40 - 1 - 1)


/* [Branding] */
BRAND_TEXT  = "AuPt Industries";
BRAND_FONT  = "Helvetica";
BRAND_SIZE  = 2.5;
BRAND_DEPTH = 1.0;


/* [Rendering] */
$fn = 96;


// -------- derived --------
e = 0.01;

// Verify stop-ring zone geometry is self-consistent
assert(STOP_CHAMFER + BRAND_BAND_H < STOP_RING_W,
       "STOP_CHAMFER + BRAND_BAND_H must be less than STOP_RING_W to leave room for cone");

CONE_H = STOP_RING_W - STOP_CHAMFER - BRAND_BAND_H;  // = 6.5 mm

// Z landmarks (Z=0 = large-spigot bed face)
Z_LARGE_TOP    = LARGE_SPIGOT_L;                        // 35
Z_CHAMFER_BOT  = LARGE_SPIGOT_L;                        // 35
Z_BAND_BOT     = LARGE_SPIGOT_L + STOP_CHAMFER;         // 36.5
Z_CONE_BOT     = LARGE_SPIGOT_L + STOP_CHAMFER + BRAND_BAND_H; // 40.5
Z_SMALL_BOT    = LARGE_SPIGOT_L + STOP_RING_W;          // 47
Z_SMALL_TOP    = LARGE_SPIGOT_L + STOP_RING_W + SMALL_SPIGOT_L; // 87

TOTAL_L = LARGE_SPIGOT_L + STOP_RING_W + SMALL_SPIGOT_L;  // 87

// Branding band centre Z
BRAND_Z_MID = Z_BAND_BOT + BRAND_BAND_H / 2;  // 38.5


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}


// =====================================================================
// RELIEF SLOTS
// =====================================================================
// Parameterised per spigot: caller supplies OD, slot depth, slot
// length, and the Z base of the spigot.  1 mm tip-inset is baked in.
module relief_slots(spigot_od, slot_depth, slot_len, z_base) {
    r = spigot_od / 2;
    for (i = [0 : RELIEF_COUNT - 1]) {
        rotate([0, 0, i * (360 / RELIEF_COUNT)])
            translate([r - slot_depth, -RELIEF_SLOT_W / 2, z_base + 1])
                cube([slot_depth + e, RELIEF_SLOT_W, slot_len]);
    }
}


// =====================================================================
// BRANDING — wrapped character-by-character on the 26 mm OD band
// =====================================================================
// Each character is engraved 1.0 mm deep into the cylindrical surface,
// readable from outside.  Characters run around the circumference,
// string centred on the +X face.
//
// Transform derivation (inside-out application order):
//   1. text() in XY plane: right=+X, up=+Y, readable from +Z.
//   2. linear_extrude in +Z.
//   3. rotate([90,0,90]) = Rz(90)*Rx(90): maps right(+X)→+Y,
//      up(+Y)→+Z, normal(+Z)→+X.  Glyph faces outward (+X) so it
//      reads correctly from outside; extrusion also points +X.
//   4. translate: glyph plane sits BRAND_DEPTH below the band
//      surface, extrusion pokes 1 mm proud — the difference() cut
//      is BRAND_DEPTH deep at glyph centre (curvature sagitta at
//      char edges ~0.04 mm, negligible at r = 13).
//   5. outer rotate([0,0,a]) positions character at azimuth a;
//      a increases with i so the string reads left-to-right for a
//      viewer on +X (whose screen-right is +Y).
module brand_ring() {
    n    = len(BRAND_TEXT);
    step = 8;                  // degrees per character (~1.8 mm arc at r=13 mm)
    for (i = [0 : n - 1]) {
        a = i * step - (n - 1) * step / 2;  // centred on +X face
        rotate([0, 0, a])
            translate([STOP_RING_OD / 2 - BRAND_DEPTH, 0, BRAND_Z_MID])
                rotate([90, 0, 90])
                    linear_extrude(height = BRAND_DEPTH + 1)
                        text(BRAND_TEXT[i], size = BRAND_SIZE, font = BRAND_FONT,
                             halign = "center", valign = "center");
    }
}


// =====================================================================
// TUBE REDUCER  20→26
// =====================================================================
module tube_reducer() {
    difference() {
        // --- additive geometry ---
        union() {
            // Large spigot: inserts into 24 mm ID cross-brace tube
            cylinder(d = LARGE_SPIGOT_OD, h = LARGE_SPIGOT_L);

            // Chamfer: lead-in ramp from spigot OD up to ring OD
            // (self-supporting — d1 < d2, printed large-spigot-down)
            translate([0, 0, Z_CHAMFER_BOT])
                cylinder(d1 = LARGE_SPIGOT_OD, d2 = STOP_RING_OD,
                         h = STOP_CHAMFER);

            // Brand band: full-OD cylinder — branding engraved here
            translate([0, 0, Z_BAND_BOT])
                cylinder(d = STOP_RING_OD, h = BRAND_BAND_H);

            // Load-transfer cone: tapers 26→20, feeding sub-arm bending
            // into ring mass.  CONE_TOP_OD=20 leaves 1.1 mm flat annulus
            // at Z_SMALL_BOT as the sub-arm tube's butt/registration face.
            translate([0, 0, Z_CONE_BOT])
                cylinder(d1 = STOP_RING_OD, d2 = CONE_TOP_OD, h = CONE_H);

            // Small spigot: inserts into 18 mm ID sub-arm tube
            translate([0, 0, Z_SMALL_BOT])
                cylinder(d = SMALL_SPIGOT_OD, h = SMALL_SPIGOT_L);
        }

        // --- through bore (DB-9 cable) ---
        translate([0, 0, -e])
            cylinder(d = BORE_D, h = TOTAL_L + 2 * e);

        // --- relief slots: large spigot ---
        relief_slots(
            spigot_od  = LARGE_SPIGOT_OD,
            slot_depth = RELIEF_SLOT_D_LARGE,
            slot_len   = RELIEF_SLOT_L_LARGE,
            z_base     = 0
        );

        // --- relief slots: small spigot (guarded — set depth=0 to disable) ---
        if (RELIEF_SLOT_D_SMALL > 0)
            relief_slots(
                spigot_od  = SMALL_SPIGOT_OD,
                slot_depth = RELIEF_SLOT_D_SMALL,
                slot_len   = RELIEF_SLOT_L_SMALL,
                z_base     = Z_SMALL_BOT
            );

        // --- branding engraved on 26 mm OD band ---
        brand_ring();
    }
}


// =====================================================================
// PREVIEW — ghost CF tubes on both sides to verify fit
// =====================================================================
module preview() {
    // Part itself
    color("#f2a620") tube_reducer();

    // Ghost: 26 OD / 24 ID cross-brace tube below (large spigot end)
    color([0.2, 0.2, 0.2], 0.35)
        translate([0, 0, -30])
            difference() {
                cylinder(d = 26, h = 30);
                translate([0, 0, -e]) cylinder(d = 24, h = 30 + 2 * e);
            }

    // Ghost: 20 OD / 18 ID sub-arm tube above (small spigot end)
    color([0.2, 0.2, 0.2], 0.35)
        translate([0, 0, Z_SMALL_TOP])
            difference() {
                cylinder(d = 20, h = 30);
                translate([0, 0, -e]) cylinder(d = 18, h = 30 + 2 * e);
            }
}


// =====================================================================
if (PART == "main") tube_reducer();
else                preview();
