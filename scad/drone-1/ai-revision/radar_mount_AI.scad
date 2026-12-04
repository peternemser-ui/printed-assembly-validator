// =====================================================================
// ARRIS M900  -  CUAV Istra24 Radar Mount — Body  (rev 3-AI)
// =====================================================================
// AI-OPTIMIZED weight-reduced version.  Lower clamshell with integral
// flat plate below for the CUAV Istra24 radar M3 bolts.  Pairs with
// radar_mount_cap_AI.scad.
//
// AI CHANGES vs rev 3:
//   Wall thickness       4 → 3 mm
//   Clamp length        48 → 40 mm
//   Plate thickness      5 → 3.5 mm
//   Added 3 lightening holes in plate centreline
//   Est. mass saving:  ~28 %
//
// FASTENERS  2x M4 x 45 mm brass SHCS + nylocks (tube clamp)
//            4x M3 x 10 mm brass SHCS (radar to plate)
//            MAGNETIC HYGIENE — NO STEEL, NO ZINC-PLATED HARDWARE.
//
// PRINT  Plate face DOWN on bed.  No supports.  5 mm brim.
//        PETG 235/80, 0.24 mm layers, 3 perimeters, 35 % gyroid.
//
// COORDS  +X drone right, +Y drone forward (along tube), +Z up.
//         Z = 0 at tube horizontal midplane.
//
// Peter Freedman / AuPt Industries - rev 3-AI - 2026-05-27
// =====================================================================


/* [Tube] */
TUBE_OD = 26;           // DO NOT CHANGE
BORE_D  = 26.4;


/* [Clamp body] */
WALL    = 3.0;          // AI: 4→3
CLAMP_L = 40;           // AI: 48→40


/* [Bolt-flange ears] */
EAR_XW  = 12;           // AI: 14→12
EAR_YW  = 14;           // AI: 16→14
EAR_R   = 3.0;


/* [Tube-clamp fasteners — M4 brass, NO STEEL, NO ZINC] */
BOLT_CX     = 22;
BOLT_D      = 4.5;
NUT_AF      = 7.7;
NUT_DEPTH   = 3.5;


/* [Radar mounting plate] */
PLATE_X = 44;           // AI: 48→44
PLATE_Y = 112;
PLATE_T = 3.5;          // AI: 5→3.5
PLATE_R = 4;


/* [Istra24 radar bolts — VERIFY against your unit] */
RADAR_BOLT_DX    = 88;
RADAR_BOLT_DY    = 35.8;
RADAR_BOLT_D     = 3.5;
RADAR_CBORE_D    = 6.0;
RADAR_CBORE_H    = 3.0;


/* [Cable routing] */
CABLE_D   = 8;
CABLE_Y   = 48;


/* [Lightening holes] */
LIGHT_D   = 10;         // AI: plate lightening holes


/* [Branding] */
BRAND_SIZE  = 6;
BRAND_DEPTH = 1.0;


/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
BORE_R      = BORE_D / 2;
OUTER_R     = BORE_R + WALL;
LOWER_BOT_Z = -OUTER_R;
PLATE_BOT_Z = -OUTER_R - PLATE_T;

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

        // AI: lightening holes between radar bolt rows
        for (gy = [-25, 0, 25])
            translate([0, gy, PLATE_BOT_Z - e])
                cylinder(d = LIGHT_D, h = PLATE_T + 2*e);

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
