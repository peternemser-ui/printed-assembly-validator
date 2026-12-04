// =====================================================================
// ARRIS M900  -  CUAV Istra24 Radar Mount — Cap  (rev 3-AI)
// =====================================================================
// AI-OPTIMIZED weight-reduced version.  Upper clamshell that mates with
// radar_mount_AI.scad (body).  Contoured bore shell follows the 26 mm
// OD cross-brace tube, with bolt-flange ears and flat crown pad.
//
// AI CHANGES vs rev 3:
//   Wall thickness       4 → 3 mm
//   Clamp length        48 → 40 mm
//   Pad thickness        4 → 3 mm
//   Pad width           40 → 36 mm
//   Ear XW              14 → 12 mm
//   Ear YW              16 → 14 mm
//   Est. mass saving:  ~30 %
//
// FASTENERS  2x M4 x 45 mm brass SHCS (shared with body)
//            MAGNETIC HYGIENE — NO STEEL, NO ZINC-PLATED HARDWARE.
//
// PRINT  Split face (Z=0) DOWN on bed.  No supports.  5 mm brim.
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
PAD_W   = 36;           // AI: 40→36
PAD_T   = 3.0;          // AI: 4→3
PAD_R   = 3.0;


/* [Bolt-flange ears — must match radar_mount_AI.scad] */
EAR_XW  = 12;           // AI: 14→12
EAR_YW  = 14;           // AI: 16→14
EAR_R   = 3.0;


/* [Fasteners — M4 brass, NO STEEL, NO ZINC] */
BOLT_CX     = 22;
BOLT_D      = 4.5;
CBORE_D     = 8.0;
CBORE_H     = 4.0;


/* [Branding] */
BRAND_DEPTH = 1.0;


/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
BORE_R    = BORE_D / 2;
OUTER_R   = BORE_R + WALL;
TAB_TOP_Z = OUTER_R + PAD_T;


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
// CAP
// =====================================================================
module cap() {
    difference() {
        union() {
            half_cyl(OUTER_R, CLAMP_L, 1);

            translate([0, 0, OUTER_R])
                rrect(PAD_W, CLAMP_L, PAD_T, PAD_R);

            for (sx = [-1, 1]) {
                translate([sx * BOLT_CX, 0, 0])
                    rrect(EAR_XW, EAR_YW, TAB_TOP_Z, EAR_R);

                hull() {
                    intersection() {
                        half_cyl(OUTER_R, EAR_YW, 1);
                        translate([sx > 0 ? 0 : -(OUTER_R + e),
                                   -EAR_YW/2, 0])
                            cube([OUTER_R + e, EAR_YW, OUTER_R + e]);
                    }
                    translate([sx * BOLT_CX, 0, 0])
                        rrect(EAR_XW, EAR_YW, e, EAR_R);
                }
            }
        }

        rotate([-90, 0, 0])
            translate([0, 0, -CLAMP_L/2 - e])
                cylinder(d = BORE_D, h = CLAMP_L + 2*e);

        for (sx = [-1, 1])
            translate([sx * BOLT_CX, 0, -e])
                cylinder(d = BOLT_D, h = TAB_TOP_Z + 2*e);

        for (sx = [-1, 1])
            translate([sx * BOLT_CX, 0, TAB_TOP_Z - CBORE_H])
                cylinder(d = CBORE_D, h = CBORE_H + e);

        translate([0, 8, TAB_TOP_Z - BRAND_DEPTH])
            linear_extrude(height = BRAND_DEPTH + e)
                mirror([1, 0, 0])
                    text("AuPt", size = 4, font = "Helvetica",
                         halign = "center", valign = "center");
    }
}


// =====================================================================
cap();
