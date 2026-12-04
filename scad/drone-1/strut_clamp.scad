// =====================================================================
// ARRIS M900  -  Landing Strut to Cross-Brace Clamp  (rev 2)
// =====================================================================
// Two-piece clamshell that captures (a) a round landing strut on top
// and (b) the ROUND 24 ID / 26 OD carbon-fiber cross-brace tube
// passing horizontally below.  Both halves are IDENTICAL.  Print this
// part 2x to make ONE clamp.  Need TWO clamps total (one per landing
// strut), so print 4x.
//
// The two halves mate at a vertical seam plane Y = 0.  When assembling,
// the second half is rotated 180 deg around the Z axis (the strut
// axis), bringing its seam face against the first half's.
//
// FASTENERS  4 x M4 BRASS socket-head cap screws (~40 mm long) per
//            clamp, with brass washers and NYLON nylock nuts.
//            Magnetic hygiene mandatory — NO STEEL, NO ZINC plating.
//
// PRINT  Lay -Y face on the bed.  Seam face (+Y) faces up, with both
//        grooves opening upward — no overhangs, no supports needed.
//        4 mm brim.  Footprint ~50 x 67 mm, height 18 mm.
//        PETG 235/80, 0.24 mm layers, 4 perimeters, 40 % gyroid.
//        Structural part — perimeters and infill bumped above the
//        house default.
//
// COORDS  +X = tube axis (cross-brace runs L-R below the drone)
//         +Y = OUT through the seam face (this half occupies Y <= 0)
//         +Z = UP toward the drone body
//         Z = 0 at the bottom of the block.
//
// rev 2: cross-brace tube switched from rectangular (24 x 26) to ROUND
//        (24 ID / 26 OD).  Half-rectangle tube channel replaced with
//        a half-cylinder cut along X.  Block grew ~3 mm taller because
//        the round tube footprint is square (26 x 26) vs the previous
//        rectangle (26 x 24).
//
// AuPt Industries LLC - rev 2 - 2026-05-22
// =====================================================================


/* [Output] */
PART = "half";              // "half" | "preview"


/* [Round landing strut - VERIFY OD BEFORE PRINTING] */
STRUT_OD     = 25;          // TODO: measure ARRIS M900 strut OD; 22 / 25 typical
STRUT_FIT    = 0.4;         // 0.2 mm clearance per side
STRUT_DEPTH  = 30;          // how far the strut tip seats into the socket


/* [Round cross-brace tube - 3K matte CF 24 ID / 26 OD x 500] */
TUBE_OD  = 26;              // outer diameter (clamp grips this)
TUBE_FIT = 0.4;             // 0.2 mm radial clearance — bolt torque
                            // closes the seam to grip the tube


/* [Block geometry] */
CLAMP_LEN_X     = 50;       // along the tube axis (longer = more grip)
BLOCK_HALF_Y    = 18;       // each half thickness in Y
WALL_BELOW_TUBE = 5;        // material below tube channel
WALL_BETWEEN    = 6;        // material between tube top and strut floor


/* [Bolt pattern - M4 BRASS socket head, no steel / no zinc] */
BOLT_D        = 4.5;        // M4 clearance
COUNTERBORE_D = 8.0;        // M4 brass socket head + slop
COUNTERBORE_H = 4.0;        // recess depth on -Y outer face
BOLT_INSET_X  = 6;          // bolt centre inset from each X edge
BOLT_INSET_Z  = 6;          // bolt centre inset from each Z edge


/* [Branding] */
BRAND_TEXT  = "AuPt Industries";
BRAND_FONT  = "Helvetica";
BRAND_SIZE  = 5;
BRAND_DEPTH = 1.0;


/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
TUBE_OD_FIT   = TUBE_OD + TUBE_FIT;           // 26.4 — bore diameter
STRUT_R_FIT   = (STRUT_OD + STRUT_FIT) / 2;   // 12.7
TUBE_Z_BOT    = WALL_BELOW_TUBE;
TUBE_Z_MID    = TUBE_Z_BOT + TUBE_OD_FIT/2;
TUBE_Z_TOP    = TUBE_Z_BOT + TUBE_OD_FIT;
STRUT_Z_FLOOR = TUBE_Z_TOP + WALL_BETWEEN;
BLOCK_H       = STRUT_Z_FLOOR + STRUT_DEPTH;
STRUT_X       = CLAMP_LEN_X / 2;

BOLT_POSITIONS = [
    [BOLT_INSET_X,               BOLT_INSET_Z],
    [CLAMP_LEN_X - BOLT_INSET_X, BOLT_INSET_Z],
    [BOLT_INSET_X,               BLOCK_H - BOLT_INSET_Z],
    [CLAMP_LEN_X - BOLT_INSET_X, BLOCK_H - BOLT_INSET_Z],
];


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}


// =====================================================================
// HALF  (print 2x to make one clamp; flip the second half 180 deg
//        around the Z axis at X = CLAMP_LEN_X/2 to mate)
// =====================================================================
module half() {
    difference() {
        // Solid block — this half occupies Y in [-BLOCK_HALF_Y, 0]
        translate([0, -BLOCK_HALF_Y, 0])
            cube([CLAMP_LEN_X, BLOCK_HALF_Y, BLOCK_H]);

        // Strut half-socket: cylinder along Z, centred at (STRUT_X, 0).
        // Opens at Z = BLOCK_H, floor at Z = STRUT_Z_FLOOR.
        // The block exists only at Y <= 0 so only the Y < 0 half of
        // the cylinder removes material.
        translate([STRUT_X, 0, STRUT_Z_FLOOR])
            cylinder(r = STRUT_R_FIT,
                     h = BLOCK_H - STRUT_Z_FLOOR + e);

        // Tube half-channel: cylinder along X at (Y=0, Z=TUBE_Z_MID).
        // Same logic — block at Y<=0 means only the Y<0 half cuts.
        translate([-e, 0, TUBE_Z_MID])
            rotate([0, 90, 0])
                cylinder(d = TUBE_OD_FIT,
                         h = CLAMP_LEN_X + 2*e);

        // 4 bolt clearance holes, axis Y, through the half.
        for (p = BOLT_POSITIONS) {
            translate([p[0], -BLOCK_HALF_Y - e, p[1]])
                rotate([-90, 0, 0])
                    cylinder(d = BOLT_D, h = BLOCK_HALF_Y + 2*e);
            // Counterbore on -Y (outer) face for M4 brass socket head.
            translate([p[0], -BLOCK_HALF_Y - e, p[1]])
                rotate([-90, 0, 0])
                    cylinder(d = COUNTERBORE_D, h = COUNTERBORE_H + e);
        }

        // "AuPt Industries" engraved into the -Y outer face.
        // Mirror X so it reads correctly viewed from -Y.
        translate([CLAMP_LEN_X/2, -BLOCK_HALF_Y - e, BLOCK_H/2])
            rotate([-90, 0, 0])
                linear_extrude(height = BRAND_DEPTH + e)
                    mirror([1, 0, 0])
                        text(BRAND_TEXT, size = BRAND_SIZE, font = BRAND_FONT,
                             halign = "center", valign = "center");
    }
}


// =====================================================================
// PREVIEW  (two halves + mock strut + mock round tube)
// =====================================================================
module preview() {
    color("#f2a620") half();
    color("#c98512")
        translate([2*STRUT_X, 0, 0])
            rotate([0, 0, 180])
                half();
    // Mock round strut (vertical, into +Z above the block)
    color("#3a3a3a")
        translate([STRUT_X, 0, STRUT_Z_FLOOR])
            cylinder(d = STRUT_OD, h = STRUT_DEPTH + 60);
    // Mock round cross-brace tube (along X, through the block)
    color("#222")
        translate([-80, 0, TUBE_Z_MID])
            rotate([0, 90, 0])
                cylinder(d = TUBE_OD, h = CLAMP_LEN_X + 160);
}


// =====================================================================
if (PART == "half")    half();
else                   preview();
