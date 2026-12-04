// =====================================================================
// ARRIS M900  -  Data-Platform Tube Clamp  (rev 2)
// =====================================================================
// Compact clamshell clamp that grips the 26 mm OD cross-brace CF tube.
// Body follows the tube contour with bolt-flange ear tabs on +/-X,
// fused to the bore shell by hull gussets.  A flat pad on the bore
// crown provides a platform contact surface.
//
// Print 2x upper + 2x saddle (4 parts).  Slide onto tube ~120 mm
// apart and bolt through the matching data-platform-tray.scad tray.
//
// Each bolt passes through:  tray -> upper half -> saddle half -> nut.
// Two bolts per clamp — they clamp the tube AND pin the tray.
//
// FASTENERS  Per clamp:
//            2x M4 x 50 mm brass SHCS (through tray + both halves)
//            2x M4 brass hex nylocks (bottom of saddle)
//            MAGNETIC HYGIENE — NO STEEL, NO ZINC-PLATED HARDWARE.
//
// PRINT  Upper:  split face (Z = 0) DOWN on bed.  Bore groove faces
//                up and narrows — no supports.  5 mm brim.
//        Saddle: FLIP upside down, split face DOWN on bed.  Same
//                benefit — bore narrows upward.  5 mm brim.
//        PETG 235/80, 0.24 mm layers, 3 perimeters, 35 % gyroid.
//
// COORDS  +X drone right, +Y drone forward (along tube axis), +Z up.
//         Z = 0 at tube horizontal midplane (clamshell split plane).
//
// AuPt Industries LLC - rev 2 - 2026-05-26
// =====================================================================


/* [Output] */
PART = "assembly";      // "upper" | "saddle" | "assembly"


/* [Tube] */
TUBE_OD = 26;           // cross-brace CF tube OD (mm)
BORE_D  = 26.4;         // clamping bore = TUBE_OD + 0.4 mm clearance


/* [Clamp body] */
WALL    = 4.0;          // radial wall thickness around bore
CLAMP_L = 36;           // body length along Y (tube axis)
PAD_W   = 40;           // flat pad width on bore crown (X)
PAD_T   = 4.0;          // flat pad thickness above bore crown
PAD_R   = 3.0;          // pad corner rounding radius


/* [Bolt-flange ears] */
EAR_XW  = 14;           // ear width in X (radial, bolt axis)
EAR_YW  = 16;           // ear width in Y (along tube)
EAR_R   = 3.0;          // ear corner rounding radius


/* [Fasteners — M4 brass, NO STEEL, NO ZINC] */
BOLT_CX     = 22;       // bolt-centre X offset (± from tube axis)
BOLT_D      = 4.5;      // M4 clearance bore
NUT_AF      = 7.7;      // M4 hex nut across-flats + 0.7 slop
NUT_DEPTH   = 3.5;      // hex-nut pocket depth (saddle bottom)


/* [Branding] */
BRAND_DEPTH = 1.0;      // engrave depth


/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
BORE_R      = BORE_D / 2;          // 13.2
OUTER_R     = BORE_R + WALL;       // 17.2
TAB_TOP_Z   = OUTER_R + PAD_T;    // 21.2
LOWER_BOT_Z = -OUTER_R;           // -17.2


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
// UPPER HALF
// =====================================================================
module clamp_upper() {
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

        translate([0, 10, TAB_TOP_Z - BRAND_DEPTH])
            linear_extrude(height = BRAND_DEPTH + e)
                mirror([1, 0, 0])
                    text("AuPt", size = 4, font = "Helvetica",
                         halign = "center", valign = "center");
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


// =====================================================================
// ASSEMBLY PREVIEW — both halves + mock tube
// =====================================================================
module assembly() {
    color("#f2a620") translate([0, 0, 1]) clamp_upper();
    color("#d47f10") translate([0, 0, -1]) clamp_saddle();

    color("#2a2a2a", 0.35)
        rotate([-90, 0, 0])
            translate([0, 0, -CLAMP_L * 2])
                cylinder(d = TUBE_OD, h = CLAMP_L * 4);
}


// =====================================================================
if      (PART == "upper")  clamp_upper();
else if (PART == "saddle") clamp_saddle();
else                       assembly();
