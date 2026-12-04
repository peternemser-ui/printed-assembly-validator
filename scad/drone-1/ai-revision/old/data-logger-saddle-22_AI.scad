// =====================================================================
// ARRIS M900  -  Data-Logger Clamp Saddle  (22 mm, rev 2)
// =====================================================================
// 22 mm OD tube variant of data-logger-saddle_AI.scad (20 mm parent).
// Lower clamp half for the data-logger platform.  Pairs with the upper
// jaws that are integral to data-logger-platform-22_AI.scad: each saddle
// bolts up to one of the two clamp stations to grip the 22 mm OD CF tube.
// PRINT 2 (one per station).
//
// DERIVED FROM 20 mm parent.  Changes: TUBE_OD 20->22, BORE_D 20.4->22.4,
//   BOLT_CX 20->21 (matches platform-22; OUTER_R grew 13.2 -> 14.2).
//
// rev 2  (2026-06-27)  Tube clamp now uses M3 x 5 mm BRASS heat-set THREADED
//   INSERTS instead of the rev-1 captive hex nylock nuts.  The hex pocket is
//   replaced by a round insert bore with a FUNNEL lead-in chamfer so the
//   insert self-centres and presses in square (fixes poor acceptance / cocked
//   inserts), at correct depth with displaced-plastic clearance.  Platform is
//   UNAFFECTED — same bolt + head counterbore; only the nut->insert changes.
//
// COMPANION FILE  data-logger-platform-22_AI.scad.  The clamp params here
//   MUST stay identical to that file or the halves will not mate:
//   BORE_D, WALL, CLAMP_L, EAR_XW/YW/R, BOLT_CX, CB_BOLT_D.
//
// FASTENERS  Per saddle:
//              2x M3 x 30 mm brass SHCS (head counterbored in plate top),
//                threading into a brass insert at the bottom of each ear.
//              2x M3 x 5 mm BRASS threaded inserts (heat-set; non-magnetic).
//            MAGNETIC HYGIENE — brass/nylon only, NO STEEL, NO ZINC.
//
// PRINT  Split face (Z = 0) DOWN on the bed so the bore prints as a clean
//        upward valley and the insert bores open upward (clean walls for the
//        heat-set inserts).  5 mm brim.  No supports.
//        PETG 245/80, 0.24 mm layers, 5 perimeters, 80% gyroid.
//        (Clamp carries full tray + payload load — high-strength spec.)
//
// COORDS  +X drone right, +Y drone forward (along tube), +Z up.
//         Z = 0 at the tube axis / clamp split plane.
//
// Peter Freedman / AuPt Industries - 22 mm rev 2 - 2026-06-27
// =====================================================================


/* [Tube] */
TUBE_OD = 22;           // CF tube OD this saddle clamps to
BORE_D  = 22.4;         // +0.4 mm clearance, house convention   (MUST MATCH PLATFORM)


/* [Clamp body] */
WALL    = 3.0;          // MUST MATCH PLATFORM
CLAMP_L = 30;           // grip length (~1.4x tube OD)           (MUST MATCH PLATFORM)
EAR_XW  = 11;           // bolt-ear width in X   (MUST MATCH PLATFORM)
EAR_YW  = 14;           // bolt-ear width in Y   (MUST MATCH PLATFORM)
EAR_R   = 3.0;          // MUST MATCH PLATFORM


/* [Fasteners — M3 brass, NO STEEL, NO ZINC] */
BOLT_CX   = 21;         // ear centres in X      (MUST MATCH PLATFORM)
CB_BOLT_D = 3.4;        // M3 bolt clearance     (MUST MATCH PLATFORM)


/* [M3 threaded insert — heat-set BRASS, non-magnetic] */
INSERT_LEN     = 5.0;   // your M3 x 5 mm insert length
INSERT_HOLE_D  = 4.0;   // bore for the insert — SET TO YOUR INSERT:
                        //   heat-set = knurl OD minus ~0.1-0.2 mm (melted
                        //   plastic flows into the knurls); press-fit = exact
                        //   knurl OD.  4.0 mm suits a typical M3 heat-set.
INSERT_DEPTH   = 5.7;   // bore depth = insert + 0.7 mm so it seats flush/below
                        //   and gives displaced plastic somewhere to go
INSERT_CHAMFER = 0.8;   // FUNNEL lead-in at the mouth — squares and centres
                        //   the insert as it presses in (the acceptance fix)


/* [Branding] */
BRAND_DEPTH = 1.0;


/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
BORE_R      = BORE_D / 2;          // 11.2
OUTER_R     = BORE_R + WALL;       // 14.2
LOWER_BOT_Z = -OUTER_R;            // -14.2 — saddle bottom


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

        // bolt clearance + M3 heat-set insert bore (open at the bottom face)
        for (sx = [-1, 1]) {
            // bolt shank clearance, all the way up to the split plane
            translate([sx * BOLT_CX, 0, LOWER_BOT_Z - e])
                cylinder(d = CB_BOLT_D, h = OUTER_R + 2*e);
            // M3 x 5 insert bore at the bottom of the ear
            translate([sx * BOLT_CX, 0, LOWER_BOT_Z - e])
                cylinder(d = INSERT_HOLE_D, h = INSERT_DEPTH + e);
            // funnel lead-in so the insert presses in square and self-centred
            translate([sx * BOLT_CX, 0, LOWER_BOT_Z - e])
                cylinder(d1 = INSERT_HOLE_D + 2*INSERT_CHAMFER,
                         d2 = INSERT_HOLE_D, h = INSERT_CHAMFER + e);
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
