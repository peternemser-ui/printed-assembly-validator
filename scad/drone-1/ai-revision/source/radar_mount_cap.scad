// =====================================================================
// ARRIS M900  -  CUAV Istra24 Radar Mount — Cap  (rev 3)
// =====================================================================
// Upper clamshell that mates with radar_mount.scad (body).  Contoured
// bore shell follows the 26 mm OD cross-brace tube, with bolt-flange
// ears and a flat pad on the bore crown.
//
// Two M4 brass bolts pass through cap -> body -> nut to clamp the tube.
//
// FASTENERS  2x M4 x 50 mm brass SHCS (shared with body)
//            MAGNETIC HYGIENE — NO STEEL, NO ZINC-PLATED HARDWARE.
//
// PRINT  Split face (Z = 0) DOWN on bed.  Bore groove faces up and
//        narrows — no supports.  5 mm brim.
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
PAD_W   = 40;           // pad width on bore crown (X)
PAD_T   = 4.0;          // pad thickness above bore crown
PAD_R   = 3.0;          // pad corner rounding radius


/* [Bolt-flange ears — must match radar_mount.scad] */
EAR_XW  = 14;           // ear width in X (radial)
EAR_YW  = 16;           // ear width in Y (along tube)
EAR_R   = 3.0;          // ear corner rounding radius


/* [Fasteners — M4 brass, NO STEEL, NO ZINC] */
BOLT_CX     = 22;       // bolt-centre X offset (± from tube axis)
BOLT_D      = 4.5;      // M4 clearance bore
CBORE_D     = 8.0;      // M4 socket-head counterbore diameter
CBORE_H     = 4.0;      // counterbore depth (cap top face)


/* [Branding] */
BRAND_DEPTH = 1.0;


/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
BORE_R    = BORE_D / 2;            // 13.2
OUTER_R   = BORE_R + WALL;         // 17.2
TAB_TOP_Z = OUTER_R + PAD_T;      // 21.2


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

        translate([0, 10, TAB_TOP_Z - BRAND_DEPTH])
            linear_extrude(height = BRAND_DEPTH + e)
                mirror([1, 0, 0])
                    text("AuPt", size = 4, font = "Helvetica",
                         halign = "center", valign = "center");
    }
}


// =====================================================================
cap();
