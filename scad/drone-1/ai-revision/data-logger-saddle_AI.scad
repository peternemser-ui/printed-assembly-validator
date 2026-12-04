// =====================================================================
// ARRIS M900  -  Data-Logger Clamp Saddle  (rev 1)
// =====================================================================
// Lower clamp half for the data-logger platform.  Pairs with the upper
// jaws that are integral to data-logger-platform_AI.scad: each saddle
// bolts up to one of the two clamp stations to grip the 20 mm OD CF tube.
// PRINT 2 (one per station).
//
// COMPANION FILE  data-logger-platform_AI.scad.  The clamp params here
//   MUST stay identical to that file or the halves will not mate:
//   BORE_D, WALL, CLAMP_L, EAR_XW/YW/R, BOLT_CX, CB_BOLT_D.
//
// FASTENERS  Per saddle:
//              2x M3 x 30 mm brass SHCS (head counterbored in plate top)
//              2x M3 brass hex nylocks (trapped in this saddle's pockets)
//            MAGNETIC HYGIENE — NO STEEL, NO ZINC-PLATED HARDWARE.
//
// PRINT  Split face (Z = 0) DOWN on the bed so the bore prints as a clean
//        upward valley and the nylock pockets open upward.  5 mm brim.
//        No supports.
//        PETG 245/80, 0.24 mm layers, 5 perimeters, 80% gyroid.
//        (Clamp carries full tray + payload load — high-strength spec.)
//
// COORDS  +X drone right, +Y drone forward (along tube), +Z up.
//         Z = 0 at the tube axis / clamp split plane.
//
// Peter Freedman / AuPt Industries - rev 1 - 2026-06-21
// =====================================================================


/* [Tube] */
TUBE_OD = 20;           // DO NOT CHANGE — sub-arm CF tube OD
BORE_D  = 20.4;         // +0.4 mm clearance, house convention   (MUST MATCH PLATFORM)


/* [Clamp body] */
WALL    = 3.0;          // MUST MATCH PLATFORM
CLAMP_L = 30;           // grip length (1.5x tube OD)            (MUST MATCH PLATFORM)
EAR_XW  = 11;           // bolt-ear width in X   (MUST MATCH PLATFORM)
EAR_YW  = 14;           // bolt-ear width in Y   (MUST MATCH PLATFORM)
EAR_R   = 3.0;          // MUST MATCH PLATFORM


/* [Fasteners — M3 brass, NO STEEL, NO ZINC] */
BOLT_CX   = 20;         // ear centres in X      (MUST MATCH PLATFORM)
CB_BOLT_D = 3.4;        // M3 clearance          (MUST MATCH PLATFORM)
CN_AF     = 5.5;        // M3 hex nylock across-flats
CN_DEPTH  = 4.0;        // nylock pocket depth (insert needs room)


/* [Branding] */
BRAND_DEPTH = 1.0;


/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
BORE_R      = BORE_D / 2;          // 10.2
OUTER_R     = BORE_R + WALL;       // 13.2
LOWER_BOT_Z = -OUTER_R;            // -13.2 — saddle bottom


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

// half-cylinder along Y axis, sign > 0 = upper (+Z) half, sign < 0 = lower
module half_cyl(r, len, sign) {
    intersection() {
        rotate([-90, 0, 0])
            translate([0, 0, -len/2])
                cylinder(r = r, h = len);
        translate([-r - e, -len/2 - e, sign > 0 ? 0 : -r - e])
            cube([2*(r + e), len + 2*e, r + e]);
    }
}

// tube bore (full cylinder along Y)
module bore(len) {
    rotate([-90, 0, 0])
        translate([0, 0, -len/2 - e])
            cylinder(d = BORE_D, h = len + 2*e);
}


// =====================================================================
// SADDLE  (lower clamp half — print 2)
// =====================================================================
module saddle() {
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

        bore(CLAMP_L);

        // bolt through-holes + hex nylock pockets (open at bottom)
        for (sx = [-1, 1]) {
            translate([sx * BOLT_CX, 0, LOWER_BOT_Z - e])
                cylinder(d = CB_BOLT_D, h = OUTER_R + 2*e);
            translate([sx * BOLT_CX, 0, LOWER_BOT_Z - e])
                cylinder(d = CN_AF / cos(30), h = CN_DEPTH + e, $fn = 6);
        }

        // branding engraved into the +Y end face
        translate([0, CLAMP_L/2 - BRAND_DEPTH, LOWER_BOT_Z/2])
            rotate([90, 0, 180])
                linear_extrude(height = BRAND_DEPTH + 1)
                    text("AuPt", size = 4, font = "Helvetica",
                         halign = "center", valign = "center");
    }
}


// =====================================================================
saddle();
