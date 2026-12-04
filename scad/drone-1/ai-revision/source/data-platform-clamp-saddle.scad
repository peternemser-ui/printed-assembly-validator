// =====================================================================
// ARRIS M900  -  Data-Platform Tube Clamp — SADDLE HALF  (rev 2)
// =====================================================================
// Lower clamshell saddle that grips the 26 mm OD cross-brace CF tube.
// Body follows tube contour with bolt-flange ear tabs on +/-X.
// Hex-nut pockets on the bottom face capture M4 nylocks.
//
// Pair with data-platform-clamp-upper.scad for the upper half.
// Print 2x upper + 2x saddle (4 parts total).
//
// Each bolt passes through:  tray -> upper half -> saddle half -> nut.
//
// FASTENERS  Per clamp:
//            2x M4 x 50 mm brass SHCS (through tray + both halves)
//            2x M4 brass hex nylocks (bottom of saddle)
//            MAGNETIC HYGIENE — NO STEEL, NO ZINC-PLATED HARDWARE.
//
// PRINT  FLIP upside down, split face (Z = 0) DOWN on bed.  Bore
//        narrows upward — no supports needed.  5 mm brim.
//        PETG 235/80, 0.24 mm layers, 3 perimeters, 35 % gyroid.
//
// COORDS  +X drone right, +Y drone forward (along tube axis), +Z up.
//         Z = 0 at tube horizontal midplane (clamshell split plane).
//
// AuPt Industries LLC - rev 2 - 2026-05-26
// =====================================================================


/* [Tube] */
TUBE_OD = 26;           // cross-brace CF tube OD (mm)
BORE_D  = 26.4;         // clamping bore = TUBE_OD + 0.4 mm clearance


/* [Clamp body] */
WALL    = 4.0;          // radial wall thickness around bore
CLAMP_L = 36;           // body length along Y (tube axis)


/* [Bolt-flange ears] */
EAR_XW  = 14;           // ear width in X (radial, bolt axis)
EAR_YW  = 16;           // ear width in Y (along tube)
EAR_R   = 3.0;          // ear corner rounding radius


/* [Fasteners — M4 brass, NO STEEL, NO ZINC] */
BOLT_CX     = 22;       // bolt-centre X offset (± from tube axis)
BOLT_D      = 4.5;      // M4 clearance bore
NUT_AF      = 7.7;      // M4 hex nut across-flats + 0.7 slop
NUT_DEPTH   = 3.5;      // hex-nut pocket depth (saddle bottom)


/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
BORE_R      = BORE_D / 2;
OUTER_R     = BORE_R + WALL;
LOWER_BOT_Z = -OUTER_R;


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
// SADDLE HALF
// =====================================================================
module clamp_saddle() {
    difference() {
        union() {
            half_cyl(OUTER_R, CLAMP_L, -1);

            for (sx = [-1, 1]) {
                translate([sx * BOLT_CX, 0, LOWER_BOT_Z])
                    rrect(EAR_XW, EAR_YW, OUTER_R, EAR_R);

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
            translate([sx * BOLT_CX, 0, LOWER_BOT_Z - e])
                cylinder(d = BOLT_D, h = OUTER_R + 2*e);

        for (sx = [-1, 1])
            translate([sx * BOLT_CX, 0, LOWER_BOT_Z - e])
                cylinder(d = NUT_AF / cos(30), h = NUT_DEPTH + e, $fn = 6);
    }
}

clamp_saddle();
