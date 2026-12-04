// =====================================================================
// ARRIS M900  -  Data-Logger Clamp — 20 mm sub-arm tube  (rev 1)
// =====================================================================
// Clamshell clamp gripping the 20 mm OD (22 mm wall-to-wall) magnetometer
// sub-arm CF tube.  Architecture is identical to data-platform-clamp_AI.scad
// (26 mm tube version): upper half + saddle half + assembly preview.
// BOLT_CX = 22 mm — intentionally the same as the 26 mm clamp so the
// data-logger tray bolt pattern is interchangeable between both clamp sizes.
//
// FASTENERS  Per clamp (two clamps per tray):
//            2× M4 × 45 mm brass SHCS (45 not 40: stack 36.4 mm —
//            a nylock needs ~5-6 mm of thread past it to engage)
//            2× M4 brass hex nylocks
//            Bolt stack: saddle 13.2 + upper 16.2 + tray 5.0 + washer 2.0
//                      = 36.4 mm → 40 mm bolt gives 3.6 mm thread engagement.
//            MAGNETIC HYGIENE — NO STEEL, NO ZINC-PLATED HARDWARE.
//
// PRINT  2× upper + 2× saddle (two clamps per tray).
//        Upper:  split face (Z=0) DOWN on bed.  5 mm brim.  No supports.
//        Saddle: FLIP so split face is DOWN on bed.  5 mm brim.  No supports.
//        PETG 245/80, 0.24 mm layers, 5 perimeters, 80% gyroid.
//        (High-strength spec — clamps carry full tray + payload load.)
//
// COORDS  +X drone right, +Y drone forward (along tube), +Z up.
//         Z = 0 at tube horizontal midplane (split line).
//
// Peter Freedman / AuPt Industries - rev 1 - 2026-06-09
// =====================================================================


/* [Output] */
PART = "assembly";      // "upper" | "saddle" | "assembly"


/* [Tube] */
TUBE_OD = 20;           // DO NOT CHANGE — sub-arm CF tube OD
BORE_D  = 20.4;         // +0.4 mm clearance, house convention


/* [Clamp body] */
WALL    = 3.0;
CLAMP_L = 32;           // >= 1.5 × tube OD for grip length
PAD_W   = 38;           // half-width 19 overlaps ear inner edge (16) by 3 mm —
                        // pad MUST reach the ear columns; at 30 it only touched
                        // the bore crown along a tangent line (non-manifold, weak)
PAD_T   = 3.0;
PAD_R   = 3.0;


/* [Bolt-flange ears] */
EAR_XW  = 12;
EAR_YW  = 14;
EAR_R   = 3.0;


/* [Fasteners — M4 brass, NO STEEL, NO ZINC] */
BOLT_CX   = 22;         // same as 26 mm clamp — tray holes interchangeable
                         // ear inner edge at 22-6=16 mm > OUTER_R 13.2 ✓
BOLT_D    = 4.5;        // M4 clearance
NUT_AF    = 7.7;        // M4 hex nylock across-flats
NUT_DEPTH = 3.5;


/* [Branding] */
BRAND_DEPTH = 1.0;


/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
BORE_R      = BORE_D / 2;          // 10.2
OUTER_R     = BORE_R + WALL;       // 13.2
TAB_TOP_Z   = OUTER_R + PAD_T;     // 16.2
LOWER_BOT_Z = -OUTER_R;            // -13.2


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


// =====================================================================
// UPPER HALF
// =====================================================================
module clamp_upper() {
    difference() {
        union() {
            // tube-hugging upper semicircle
            half_cyl(OUTER_R, CLAMP_L, 1);

            // flat pad on bore crown — tray contact face
            // sunk 0.3 mm into the crown: a plane exactly tangent to the
            // cylinder meets it along a line, which is non-manifold
            translate([0, 0, OUTER_R - 0.3])
                rrect(PAD_W, CLAMP_L, PAD_T + 0.3, PAD_R);

            // bolt ears + blend hulls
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

        // bore
        rotate([-90, 0, 0])
            translate([0, 0, -CLAMP_L/2 - e])
                cylinder(d = BORE_D, h = CLAMP_L + 2*e);

        // bolt through-holes (clearance only — nut pocket is in saddle)
        for (sx = [-1, 1])
            translate([sx * BOLT_CX, 0, -e])
                cylinder(d = BOLT_D, h = TAB_TOP_Z + 2*e);

        // branding engraved 1 mm into pad top face
        translate([0, 8, TAB_TOP_Z - BRAND_DEPTH])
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
            // tube-hugging lower semicircle
            half_cyl(OUTER_R, CLAMP_L, -1);

            // bolt ears + blend hulls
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

        // bore
        rotate([-90, 0, 0])
            translate([0, 0, -CLAMP_L/2 - e])
                cylinder(d = BORE_D, h = CLAMP_L + 2*e);

        // bolt through-holes
        for (sx = [-1, 1])
            translate([sx * BOLT_CX, 0, LOWER_BOT_Z - e])
                cylinder(d = BOLT_D, h = OUTER_R + 2*e);

        // M4 hex nylock pockets — open at bottom so nut loads from below
        for (sx = [-1, 1])
            translate([sx * BOLT_CX, 0, LOWER_BOT_Z - e])
                cylinder(d = NUT_AF / cos(30), h = NUT_DEPTH + e, $fn = 6);
    }
}


// =====================================================================
// ASSEMBLY PREVIEW
// =====================================================================
module assembly() {
    color("#f2a620") translate([0, 0, 1])  clamp_upper();
    color("#d47f10") translate([0, 0, -1]) clamp_saddle();

    // ghost tube
    color("#2a2a2a", 0.35)
        rotate([-90, 0, 0])
            translate([0, 0, -CLAMP_L * 2])
                cylinder(d = TUBE_OD, h = CLAMP_L * 4);
}


// =====================================================================
if      (PART == "upper")  clamp_upper();
else if (PART == "saddle") clamp_saddle();
else                       assembly();
