// =====================================================================
// ARRIS M900  -  Internal-Spigot Tube Reducer 22→26 mm OD  (rev 2-AI)
// =====================================================================
// STRENGTH REVISION.  Joins a 22 mm OD (20 mm ID) sub-arm CF tube to a
// 26 mm OD (24 mm ID) cross-brace CF tube via two press-fit spigots.
// Solid core — no axial bore.  DB-9 sensor cable must route OUTSIDE the
// tubes past this joint.  Tape retention only.  No hardware — non-ferrous.
//
// rev 2-AI:  STRENGTH REVISION (user request) —
//   Cable bore REMOVED — solid core; DB-9 cable now routes outside.
//   Spigots 30 → 40 mm, stop ring 3 → 4 mm (rev 1-AI weight cuts reversed).
//   Branding moved from ring top face (was cutting hidden voids into
//   the small-spigot base at the junction) to the ring outer wall.
//
// PRINT  Stand upright: large spigot on bed.  5 mm brim.  No supports.
//        PETG 235/80, 0.24 mm layers, 5 perimeters, 60% gyroid.
//
// COORDS  +X drone right, +Y drone forward, +Z up.
//
// Peter Freedman / AuPt Industries - rev 2-AI - 2026-06-10
// =====================================================================


/* [Output] */
PART = "main";                 // "main" | "preview"


/* [Large spigot — fits 26 mm OD / 24 mm ID cross-brace tube] */
LARGE_SPIGOT_OD = 23.8;        // DO NOT CHANGE — 0.2 mm under 24 mm CF bore
LARGE_SPIGOT_L  = 40.0;        // rev 2-AI: back to 40 — max glue/press engagement


/* [Small spigot — fits 22 mm OD / 20 mm ID sub-arm tube] */
SMALL_SPIGOT_OD = 19.8;        // DO NOT CHANGE — 0.2 mm under 20 mm CF bore
SMALL_SPIGOT_L  = 40.0;        // rev 2-AI: back to 40 — max glue/press engagement


/* [Stop ring] */
STOP_RING_OD = 25.0;           // 1.0 mm below 26 mm CF OD so tape sits flush
STOP_RING_W  = 4.0;            // rev 2-AI: back to 4


/* [Relief slots] */
RELIEF_SLOT_W     = 2.5;       // glue/press relief; negligible strength cost
RELIEF_SLOT_D     = 0.8;
RELIEF_SLOT_L     = 38.0;      // rev 2-AI: tip_inset 1 + 38 + 1 root = 40 mm spigot
RELIEF_SLOT_COUNT = 4;


/* [Branding] */
// Wrapped char-by-char on stop-ring outer wall (OD 25, band 4 mm).
// Flat top-face engraving removed — it cut hidden voids into the
// small-spigot base at the highest-stress junction cross-section.
BRAND_CHARS = ["A","u","P","t"," ","I","n","d","u","s","t","r","i","e","s"];
BRAND_FONT  = "Helvetica";
BRAND_SIZE  = 2.5;             // fits 4 mm ring band
BRAND_DEPTH = 1.0;
BRAND_N     = 15;              // 15 chars in "AuPt Industries"
BRAND_STEP  = 14;              // ° per char — 14° × ~3.05 mm at r 12.5 → 196° arc
BRAND_AZ_CTR = 270;            // centred on -Y face


/* [Rendering] */
$fn = 96;


// -------- derived --------
e = 0.01;

TOTAL_L = LARGE_SPIGOT_L + STOP_RING_W + SMALL_SPIGOT_L;  // 84

Z_LARGE_TOP  = LARGE_SPIGOT_L;
Z_RING_BOT   = LARGE_SPIGOT_L;
Z_RING_TOP   = LARGE_SPIGOT_L + STOP_RING_W;
Z_SMALL_BOT  = Z_RING_TOP;
Z_SMALL_TOP  = Z_RING_TOP + SMALL_SPIGOT_L;

BRAND_Z_MID  = Z_RING_BOT + STOP_RING_W / 2;  // mid-height of stop-ring band


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

module relief_slots(spigot_od, slot_len, z_base, tip_inset = 1) {
    r = spigot_od / 2;
    for (i = [0 : RELIEF_SLOT_COUNT - 1]) {
        rotate([0, 0, i * (360 / RELIEF_SLOT_COUNT)])
            translate([
                -RELIEF_SLOT_W / 2,
                r - RELIEF_SLOT_D,
                z_base + tip_inset
            ])
                cube([RELIEF_SLOT_W, RELIEF_SLOT_D + e, slot_len]);
    }
}


// Branding wrapped char-by-char on stop-ring outer wall.
// Transform order (inside-out, mirrors gps_brand_ring() in gps-base-20_AI.scad):
//   1. text() in XY plane, readable from +Z.
//   2. linear_extrude in +Z (depth + 1 mm ensures clean boolean cut).
//   3. rotate([90,0,90]) maps glyph face to outward +X, extrusion also +X.
//   4. translate: place glyph plane at r − BRAND_DEPTH so cut is 1.0 mm deep.
//   5. outer rotate([0,0,a]) positions each char at its azimuth.
module brand_ring() {
    for (i = [0 : BRAND_N - 1]) {
        a = BRAND_AZ_CTR + i * BRAND_STEP - (BRAND_N - 1) * BRAND_STEP / 2;
        rotate([0, 0, a])
            translate([STOP_RING_OD/2 - BRAND_DEPTH, 0, BRAND_Z_MID])
                rotate([90, 0, 90])
                    linear_extrude(height = BRAND_DEPTH + 1)
                        text(BRAND_CHARS[i], size = BRAND_SIZE, font = BRAND_FONT,
                             halign = "center", valign = "center");
    }
}


// =====================================================================
// TUBE REDUCER
// =====================================================================
module tube_reducer() {
    difference() {
        // additive geometry — solid core, no bore
        union() {
            cylinder(d = LARGE_SPIGOT_OD, h = LARGE_SPIGOT_L);
            translate([0, 0, Z_RING_BOT])
                cylinder(d = STOP_RING_OD, h = STOP_RING_W);
            translate([0, 0, Z_SMALL_BOT])
                cylinder(d = SMALL_SPIGOT_OD, h = SMALL_SPIGOT_L);
        }

        // relief slots — glue/press fit only, negligible strength cost
        relief_slots(
            spigot_od = LARGE_SPIGOT_OD,
            slot_len  = RELIEF_SLOT_L,
            z_base    = 0,
            tip_inset = 1
        );

        relief_slots(
            spigot_od = SMALL_SPIGOT_OD,
            slot_len  = RELIEF_SLOT_L,
            z_base    = Z_SMALL_BOT,
            tip_inset = 1
        );

        // branding on stop-ring outer wall (see brand_ring() above)
        brand_ring();
    }
}


// =====================================================================
// PREVIEW
// =====================================================================
module preview() {
    color("#f2a620") tube_reducer();

    color("#333333", 0.4)
        translate([0, 0, -30])
            difference() {
                cylinder(d = 26, h = 30);
                translate([0, 0, -e]) cylinder(d = 24, h = 30 + 2*e);
            }

    color("#333333", 0.4)
        translate([0, 0, Z_SMALL_TOP])
            difference() {
                cylinder(d = 22, h = 30);
                translate([0, 0, -e]) cylinder(d = 20, h = 30 + 2*e);
            }
}


// =====================================================================
if (PART == "main")    tube_reducer();
else                   preview();
