// =====================================================================
// ARRIS M900  -  Internal-Spigot Tube Coupler, 26 mm OD CF  (rev 5)
// =====================================================================
// Straight coupler that joins two 24 mm ID / 26 mm OD cross-brace CF
// tubes end-to-end.  Two spigots (OD 23.8 mm) insert into each tube;
// a central stop ring (OD 25.6 mm) seats against both tube ends and
// acts as a depth stop.  A 21.5 mm centre aperture (rev2) passes
// bundled cabling / connectors through the joint; spigot wall is
// 1.15 mm.  Relief slots removed in rev3 — the wide bore vents air
// during insertion, so the slots were redundant and weakened the
// spigot.  Rev5 removes the full-length radial cable slot added in
// rev4 — the coupler is now a closed ring again, and the signal cable
// threads through the 21.5 mm bore instead of being laid in from
// outside.  Retention by 49 mm-wide tape wrapped around the outside;
// no bolts, no hardware.
//
// PRINT  Stand upright on either spigot end.  No supports required.
//        5 mm brim (mandatory — tall narrow part).
//        PETG 235/80, 0.24 mm layers, 3 perimeters, 40% gyroid.
//
// COORDS  +X drone right, +Y drone forward, +Z up.
//         Z = 0 is the bottom face (tip of the first spigot).
//         Z = 84 is the top face (tip of the second spigot).
//         Midplane / stop-ring centre at Z = 42.
//
// AuPt Industries LLC - rev 5 - 2026-05-31
// =====================================================================


/* [Output] */
PART = "main";                  // "main" | "preview"


/* [Tube interface] */
SPIGOT_OD       = 23.8;        // fits inside 24 mm CF bore (26 mm OD tube)
SPIGOT_L        = 40.0;        // insertion depth per side, mm
STOP_RING_OD    = 25.0;        // 1.0 mm below CF tube OD so tape sits flush
STOP_RING_W     = 4.0;         // axial width of the stop ring, mm
TOTAL_L         = 84.0;        // 40 + 4 + 40 — sanity check only


/* [Cable bore] */
BORE_D          = 21.5;        // rev2: enlarged aperture (was 13.8) — spigot wall now 1.15 mm


// rev5: full-length radial cable slot removed — coupler is a closed
// ring again; the cable threads through the 21.5 mm bore.


/* [Relief slots] */
RELIEF_COUNT    = 0;            // rev3: removed — 21.5 mm bore vents air, slots were weakening the 1.15 mm spigot wall
RELIEF_SLOT_W   = 2.0;         // tangential width of each slot, mm
RELIEF_SLOT_D   = 0.5;         // radial depth — shallow, doesn't compromise wall
RELIEF_SLOT_L   = 38.0;        // axial length: full spigot minus 1 mm at each end
RELIEF_SLOT_Z0  = 1.0;         // offset from spigot tip before slot starts


/* [Branding] */
BRAND_TEXT  = "AuPt Industries";
BRAND_FONT  = "Helvetica";     // may fall back to Arial on Windows
BRAND_SIZE  = 2.5;             // cap height ~2.5 mm — fits within the 25.6 mm ring OD
BRAND_DEPTH = 1.0;             // engraved depth, mm


/* [Rendering] */
$fn = 96;


// -------- derived (not Customizer-visible) --------
e = 0.01;

SPIGOT_R     = SPIGOT_OD / 2;
STOP_RING_R  = STOP_RING_OD / 2;
BORE_R       = BORE_D / 2;

// Z coordinates of key faces
Z_SPIGOT1_BOT = 0;
Z_STOP_BOT    = SPIGOT_L;                          // 40
Z_STOP_TOP    = SPIGOT_L + STOP_RING_W;            // 44
Z_SPIGOT2_TOP = SPIGOT_L + STOP_RING_W + SPIGOT_L; // 84  == TOTAL_L

// Branding sits on the top face of the stop ring (Z = Z_STOP_TOP)
BRAND_Z = Z_STOP_TOP - BRAND_DEPTH;


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}


// =====================================================================
// RELIEF SLOTS
// One spigot's worth of RELIEF_COUNT longitudinal grooves, placed on
// the outer surface of a cylinder centred at the origin.  The caller
// must translate to the spigot's Z base before calling.
// =====================================================================
module relief_slots_for_spigot() {
    for (i = [0 : RELIEF_COUNT - 1]) {
        angle = i * (360 / RELIEF_COUNT);          // 0°, 120°, 240°
        rotate([0, 0, angle])
            // Move outward so the box straddles the spigot surface:
            // centre of the box in X = SPIGOT_R + RELIEF_SLOT_D/2
            // (the inner face of the box is at SPIGOT_R - 0, outer face
            //  protrudes by RELIEF_SLOT_D into the air — but we only
            //  subtract what intersects the spigot solid, so net groove
            //  depth = RELIEF_SLOT_D as intended).
            translate([SPIGOT_R - RELIEF_SLOT_D, -RELIEF_SLOT_W/2,
                       RELIEF_SLOT_Z0])
                cube([RELIEF_SLOT_D + e, RELIEF_SLOT_W,
                      RELIEF_SLOT_L]);
    }
}


// =====================================================================
// TUBE COUPLER
// =====================================================================
module tube_coupler() {
    difference() {
        // --- additive geometry ---
        union() {
            // Lower spigot
            cylinder(d = SPIGOT_OD, h = SPIGOT_L);
            // Stop ring
            translate([0, 0, Z_STOP_BOT])
                cylinder(d = STOP_RING_OD, h = STOP_RING_W);
            // Upper spigot
            translate([0, 0, Z_STOP_TOP])
                cylinder(d = SPIGOT_OD, h = SPIGOT_L);
        }

        // --- subtractive geometry ---

        // Through-bore (rev2: 21.5 mm aperture) — cable threads through here
        translate([0, 0, -e])
            cylinder(d = BORE_D, h = TOTAL_L + 2*e);

        // Lower spigot relief slots (start at Z = RELIEF_SLOT_Z0)
        relief_slots_for_spigot();

        // Upper spigot relief slots (mirror about midplane)
        // Slots run upward from 1 mm above the stop ring face,
        // i.e. from Z = Z_STOP_TOP + RELIEF_SLOT_Z0.
        translate([0, 0, Z_STOP_TOP])
            relief_slots_for_spigot();

        // Brand text engraved into the top face of the stop ring.
        // Mirror on X so the text reads correctly when viewed from above.
        translate([0, 0, BRAND_Z])
            linear_extrude(height = BRAND_DEPTH + e)
                mirror([1, 0, 0])
                    text(BRAND_TEXT, size = BRAND_SIZE, font = BRAND_FONT,
                         halign = "center", valign = "center");
    }
}


// =====================================================================
// PREVIEW  (colour-coded context — not for print)
// =====================================================================
module preview() {
    // Part
    color("#f2a620") tube_coupler();

    // Ghost tubes showing insertion context
    color([0.2, 0.2, 0.2], 0.35) {
        // Lower tube (entering from below)
        translate([0, 0, -60])
            difference() {
                cylinder(d = 26, h = 60);
                translate([0, 0, -e]) cylinder(d = 24, h = 60 + 2*e);
            }
        // Upper tube (entering from above)
        translate([0, 0, TOTAL_L])
            difference() {
                cylinder(d = 26, h = 60);
                translate([0, 0, -e]) cylinder(d = 24, h = 60 + 2*e);
            }
    }
}


// =====================================================================
if (PART == "main") tube_coupler();
else                preview();
