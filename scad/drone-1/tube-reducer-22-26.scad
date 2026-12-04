// =====================================================================
// ARRIS M900  -  Internal-Spigot Tube Reducer 22→26 mm OD  (rev 2)
// =====================================================================
// Joins a 22 mm OD (20 mm ID) magnetometer sub-arm CF tube to a 26 mm
// OD (24 mm ID) cross-brace CF tube, end-to-end, via two press-fit
// spigots.  A 13.2 mm axial bore + a 7.25 mm radial cable slot (rev2)
// route a 6.25 mm signal cable through the joint.  The cable is laid
// into the slot from outside BEFORE the 26 mm tube is slid on; the
// tube wall then caps the slot.  Cable exits the slot at the top of
// the stop ring and runs along the OUTSIDE of the 22 mm tube.
// A stop ring between the spigots sets insertion depth and sits ~0.4 mm
// below the outer CF tube surfaces so 49 mm-wide retention tape sits
// flush.  No hardware — tape retention only.  No ferrous material.
//
// PRINT  Stand upright: large spigot on bed (Z=0), small spigot up.
//        5 mm brim (mandatory — tall narrow part).  No supports needed.
//        PETG 235/80, 0.24 mm layers, 3 perimeters, 40% gyroid.
//
// COORDS  +X drone right, +Y drone forward, +Z up.
//         Z = 0 is the base face of the large spigot (bed face).
//         Z = 40 is the underside of the stop ring.
//         Z = 44 is the top face of the stop ring / base of small spigot.
//         Z = 84 is the tip of the small spigot.
//
// AuPt Industries LLC - rev 2 - 2026-05-28
// =====================================================================


/* [Output] */
PART = "main";                 // "main" | "preview"


/* [Bore] */
BORE_D = 13.2;                 // axial pass-through (now redundant with cable slot but retained for assembly flex)


/* [Cable slot — rev2: slip-in radial channel through large spigot + stop ring] */
CABLE_OD          = 6.25;      // outer diameter of the signal cable
CABLE_SLOT_CLEAR  = 0.5;       // clearance per side around the cable, mm
CABLE_SLOT_W      = CABLE_OD + 2 * CABLE_SLOT_CLEAR;  // tangential width (7.25 mm)
CABLE_SLOT_FLOOR  = -2.0;      // inner X face of the slot, mm (negative = past centreline)


/* [Large spigot — fits 26 mm OD / 24 mm ID cross-brace tube] */
LARGE_SPIGOT_OD = 23.8;        // 0.2 mm under the 24 mm CF bore for slip fit
LARGE_SPIGOT_L  = 40.0;        // insertion depth


/* [Small spigot — fits 22 mm OD / 20 mm ID sub-arm tube] */
SMALL_SPIGOT_OD = 19.8;        // 0.2 mm under the 20 mm CF bore for slip fit
SMALL_SPIGOT_L  = 40.0;        // insertion depth


/* [Stop ring — butts both tube ends, tape-wrap lands here] */
STOP_RING_OD = 25.0;           // 1.0 mm below 26 mm CF OD so tape sits flush
STOP_RING_W  = 4.0;            // axial width; branding engraved on top face


/* [Relief slots — one set per spigot, air-escape during insertion] */
RELIEF_SLOT_W     = 2.0;       // tangential width of each groove
RELIEF_SLOT_D     = 0.5;       // radial depth — shallow, wall integrity preserved
RELIEF_SLOT_L     = 38.0;      // 1 mm inset from each end of the spigot
RELIEF_SLOT_COUNT = 3;         // 120° apart


/* [Branding] */
BRAND_TEXT  = "AuPt Industries";
BRAND_FONT  = "Helvetica";     // may fall back to Arial on Windows
BRAND_SIZE  = 2.5;             // cap height in mm — fits within the 25.6 mm ring OD
BRAND_DEPTH = 1.0;             // engraved 1.0 mm into the top face of stop ring


/* [Rendering] */
$fn = 96;


// -------- derived --------
e = 0.01;

TOTAL_L = LARGE_SPIGOT_L + STOP_RING_W + SMALL_SPIGOT_L;  // 84 mm

// Z extents of each feature (Z=0 at bed / large-spigot base)
Z_LARGE_TOP  = LARGE_SPIGOT_L;                            // 40
Z_RING_BOT   = LARGE_SPIGOT_L;                            // 40
Z_RING_TOP   = LARGE_SPIGOT_L + STOP_RING_W;              // 44
Z_SMALL_BOT  = Z_RING_TOP;                                // 44
Z_SMALL_TOP  = Z_RING_TOP + SMALL_SPIGOT_L;               // 84


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

// relief_slots: subtract longitudinal grooves from the outer surface of
// a cylindrical spigot.  Call this INSIDE a difference() block.
//   spigot_od  — outer diameter of the spigot being grooved
//   slot_len   — axial length of each groove
//   z_base     — Z of the spigot's bottom face
//   tip_inset  — gap between spigot tip and start of groove (1 mm)
module relief_slots(spigot_od, slot_len, z_base, tip_inset = 1) {
    r = spigot_od / 2;
    for (i = [0 : RELIEF_SLOT_COUNT - 1]) {
        rotate([0, 0, i * (360 / RELIEF_SLOT_COUNT)])
            // Position the box so its inner face sits at the spigot
            // radius; the box extends outward by RELIEF_SLOT_D.
            // X is tangential (width), Y is radial (depth), Z is axial.
            translate([
                -RELIEF_SLOT_W / 2,          // centre on the slot width
                r - RELIEF_SLOT_D,           // inner face at spigot surface
                z_base + tip_inset           // 1 mm from spigot tip
            ])
                cube([RELIEF_SLOT_W, RELIEF_SLOT_D + e, slot_len]);
    }
}


// =====================================================================
// TUBE REDUCER
// =====================================================================
module tube_reducer() {
    difference() {
        // --- additive geometry ---
        union() {
            // Large spigot
            cylinder(d = LARGE_SPIGOT_OD, h = LARGE_SPIGOT_L);
            // Stop ring disc
            translate([0, 0, Z_RING_BOT])
                cylinder(d = STOP_RING_OD, h = STOP_RING_W);
            // Small spigot
            translate([0, 0, Z_SMALL_BOT])
                cylinder(d = SMALL_SPIGOT_OD, h = SMALL_SPIGOT_L);
        }

        // --- subtractive geometry ---

        // Through-bore, full length
        translate([0, 0, -e])
            cylinder(d = BORE_D, h = TOTAL_L + 2*e);

        // Cable slot (rev2) — opens radially in +X.  Runs from the bed
        // face (Z=0) up through the entire large spigot and stop ring
        // (Z = Z_RING_TOP).  Cable is laid in before the 26 mm tube is
        // slid on; the tube wall caps the slot from outside.  The slot
        // does NOT extend into the small spigot — cable exits over the
        // stop-ring lip and runs along the outside of the 22 mm tube.
        translate([CABLE_SLOT_FLOOR, -CABLE_SLOT_W / 2, -e])
            cube([
                STOP_RING_OD / 2 - CABLE_SLOT_FLOOR + e,
                CABLE_SLOT_W,
                Z_RING_TOP + 2*e
            ]);

        // Relief slots on large spigot (3 × 120°, start 1 mm from tip)
        relief_slots(
            spigot_od = LARGE_SPIGOT_OD,
            slot_len  = RELIEF_SLOT_L,
            z_base    = 0,
            tip_inset = 1
        );

        // Relief slots on small spigot (3 × 120°, start 1 mm from tip)
        // Slots begin at the tip (Z = 84) and run back toward the ring.
        // We model them running from tip_inset above z_base, where z_base
        // is the top of the small spigot and tip_inset counts downward.
        // Easier: place z_base at the small-spigot bottom face (Z=44),
        // inset 1 mm from the far tip means slot starts at Z=44+1=45
        // and runs for 38 mm to Z=83.
        relief_slots(
            spigot_od = SMALL_SPIGOT_OD,
            slot_len  = RELIEF_SLOT_L,
            z_base    = Z_SMALL_BOT,
            tip_inset = 1
        );

        // Branding — engraved 1.0 mm into the top face of the stop ring
        // (the face at Z = Z_RING_TOP, visible from the small-spigot side).
        // Mirror X so "AuPt Industries" reads left-to-right when the small
        // spigot faces you (i.e. looking down −Z onto that face).
        translate([0, 0, Z_RING_TOP - BRAND_DEPTH])
            linear_extrude(height = BRAND_DEPTH + e)
                mirror([1, 0, 0])
                    text(BRAND_TEXT, size = BRAND_SIZE, font = BRAND_FONT,
                         halign = "center", valign = "center");
    }
}


// =====================================================================
// PREVIEW  (coloured context — not printed)
// =====================================================================
module preview() {
    // Reducer itself
    color("#f2a620") tube_reducer();

    // 26 mm OD cross-brace tube stub (semi-transparent)
    color("#333333", 0.4)
        translate([0, 0, -30])
            difference() {
                cylinder(d = 26, h = 30);
                translate([0, 0, -e]) cylinder(d = 24, h = 30 + 2*e);
            }

    // 22 mm OD sub-arm tube stub (semi-transparent)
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
