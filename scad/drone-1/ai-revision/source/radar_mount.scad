// =====================================================================
// ARRIS M900  -  CUAV Istra24 Radar Mount — Body  (rev 3)
// =====================================================================
// Lower clamshell (contoured bore shell + bolt ears + gussets) with an
// integral flat plate below for the CUAV Istra24 radar M3 bolts.
// Pairs with radar_mount_cap.scad.
//
// The radar's antenna face points DOWN.  Radar long axis along Y
// (along the tube).  Cable exits at +Y end through a rounded slot.
//
// rev 3: rectangular riser replaced with contoured tube-following
//        clamshell.  Split into two files for easier printing.
//
// ===== ISTRA24 DIMENSIONS (CUAV manual 2023-5-29 p.4) ===============
//   Body footprint:        81.39 x 50.8 mm (R1.75 corners)
//   Total length w/ tabs:  93.66 mm
//   Body height:           17 mm
//   Tab hole pattern:      ~88 x 35.8 mm c-c (VERIFY WITH CALIPERS)
//   Tab hole size:         ~3.5 mm (M3 clearance)
//   Cable exit:            short end, near one tab pair
// =====================================================================
//
// FASTENERS  2x M4 x 50 mm brass SHCS + nylocks (tube clamp, shared
//            with cap)
//            4x M3 x 12 mm brass SHCS (radar to plate, head on top)
//            MAGNETIC HYGIENE — NO STEEL, NO ZINC-PLATED HARDWARE.
//
// PRINT  Plate face DOWN on bed.  Bore groove faces up and narrows —
//        no supports.  5 mm brim.
//        PETG 235/80, 0.24 mm layers, 3 perimeters, 35 % gyroid.
//
// COORDS  +X drone right, +Y drone forward (along tube axis), +Z up.
//         Z = 0 at tube horizontal midplane (clamshell split plane).
//
// AuPt Industries LLC - rev 3 - 2026-05-27
// =====================================================================


/* [Tube] */
TUBE_OD = 26;           // cross-brace CF tube OD (mm)
BORE_D  = 26.4;         // clamping bore = TUBE_OD + 0.4 mm clearance


/* [Clamp body] */
WALL    = 4.0;          // radial wall thickness around bore
CLAMP_L = 48;           // clamp body length along Y (tube axis)


/* [Bolt-flange ears] */
EAR_XW  = 14;           // ear width in X (radial)
EAR_YW  = 16;           // ear width in Y (along tube)
EAR_R   = 3.0;          // ear corner rounding radius


/* [Tube-clamp fasteners — M4 brass, NO STEEL, NO ZINC] */
BOLT_CX     = 22;       // bolt-centre X offset (± from tube axis)
BOLT_D      = 4.5;      // M4 clearance bore
NUT_AF      = 7.7;      // M4 hex nut across-flats + 0.7 slop
NUT_DEPTH   = 3.5;      // hex-nut pocket depth (plate bottom)


/* [Radar mounting plate] */
PLATE_X = 48;           // plate width (X)
PLATE_Y = 112;          // plate length (Y) — spans radar bolt pattern + cable slot
PLATE_T = 5;            // plate thickness
PLATE_R = 4;            // plate corner rounding radius


/* [Istra24 radar bolts — VERIFY against your unit with calipers] */
RADAR_BOLT_DX    = 88;      // tab hole spacing along radar long axis
RADAR_BOLT_DY    = 35.8;    // tab hole spacing along radar short axis
RADAR_BOLT_D     = 3.5;     // M3 clearance
RADAR_CBORE_D    = 6.0;     // M3 socket head + slop
RADAR_CBORE_H    = 3.0;     // counterbore depth (plate TOP face)


/* [Cable routing] */
CABLE_D   = 8;          // cable slot width (mm) — fits 6-pin pigtail
CABLE_Y   = 48;         // slot starts at this Y (just past last bolt row)


/* [Branding] */
BRAND_SIZE  = 6;
BRAND_DEPTH = 1.0;


/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
BORE_R      = BORE_D / 2;              // 13.2
OUTER_R     = BORE_R + WALL;           // 17.2
LOWER_BOT_Z = -OUTER_R;               // -17.2
PLATE_BOT_Z = -OUTER_R - PLATE_T;     // -22.2

// Radar rotated 90°: long axis (DX=88) along Y, short axis (DY=35.8) along X
RADAR_BOLT_POSITIONS = [
    [-RADAR_BOLT_DY/2, -RADAR_BOLT_DX/2],
    [ RADAR_BOLT_DY/2, -RADAR_BOLT_DX/2],
    [-RADAR_BOLT_DY/2,  RADAR_BOLT_DX/2],
    [ RADAR_BOLT_DY/2,  RADAR_BOLT_DX/2],
];


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

module half_cyl(r, len, sign) {
    intersection() {
        rotate([-90, 0, 0])
            translate([0, 0, -len/2])
                cylinder(r = r, h = len);
        translate([-r - e, -len/2 - e, sign > 0 ? 0 : -r - e])
            cube([2*(r + e), len + 2*e, r + e]);
    }
}


// =====================================================================
// BODY
// =====================================================================
module body() {
    difference() {
        union() {
            half_cyl(OUTER_R, CLAMP_L, -1);

            translate([0, 0, PLATE_BOT_Z])
                rrect(PLATE_X, PLATE_Y, PLATE_T, PLATE_R);

            for (sx = [-1, 1]) {
                translate([sx * BOLT_CX, 0, PLATE_BOT_Z])
                    rrect(EAR_XW, EAR_YW, OUTER_R + PLATE_T, EAR_R);

                hull() {
                    intersection() {
                        half_cyl(OUTER_R, EAR_YW, -1);
                        translate([sx > 0 ? 0 : -(OUTER_R + e),
                                   -EAR_YW/2, -(OUTER_R + e)])
                            cube([OUTER_R + e, EAR_YW, OUTER_R + e]);
                    }
                    translate([sx * BOLT_CX, 0, LOWER_BOT_Z])
                        rrect(EAR_XW, EAR_YW, e, EAR_R);
                }
            }
        }

        rotate([-90, 0, 0])
            translate([0, 0, -CLAMP_L/2 - e])
                cylinder(d = BORE_D, h = CLAMP_L + 2*e);

        for (sx = [-1, 1])
            translate([sx * BOLT_CX, 0, PLATE_BOT_Z - e])
                cylinder(d = BOLT_D, h = OUTER_R + PLATE_T + 2*e);

        for (sx = [-1, 1])
            translate([sx * BOLT_CX, 0, PLATE_BOT_Z - e])
                cylinder(d = NUT_AF / cos(30), h = NUT_DEPTH + e, $fn = 6);

        for (p = RADAR_BOLT_POSITIONS)
            translate([p[0], p[1], PLATE_BOT_Z - e])
                cylinder(d = RADAR_BOLT_D, h = PLATE_T + 2*e);

        for (p = RADAR_BOLT_POSITIONS)
            translate([p[0], p[1], LOWER_BOT_Z - RADAR_CBORE_H])
                cylinder(d = RADAR_CBORE_D, h = RADAR_CBORE_H + e);

        hull() {
            translate([0, CABLE_Y, PLATE_BOT_Z - e])
                cylinder(d = CABLE_D, h = PLATE_T + 2*e);
            translate([0, PLATE_Y/2 + e, PLATE_BOT_Z - e])
                cylinder(d = CABLE_D, h = PLATE_T + 2*e);
        }

        translate([0, PLATE_Y/2 - 16, PLATE_BOT_Z - e])
            linear_extrude(height = BRAND_DEPTH + e)
                mirror([1, 0, 0])
                    text("AuPt Industries", size = BRAND_SIZE * 0.67,
                         font = "Helvetica",
                         halign = "center", valign = "center");
    }
}


// =====================================================================
body();
