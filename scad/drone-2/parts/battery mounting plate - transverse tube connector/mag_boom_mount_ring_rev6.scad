// =====================================================================
// E616 DRONE  -  Magnetometer Boom Mount, RING-PINCH variant  (rev 6)
// =====================================================================
// ALTERNATIVE B to mag_boom_mount.scad (clamshell).  One-piece closed
// ring per mount: the 25 mm CF boom slides through from the end, then
// two horizontal M3 pinch screws squeeze a 2 mm slit closed.  Stiffest
// option, fewest parts -- but the 2 m tube must be threaded through
// both rings during install, and the printed bore crown may need a
// light sanding (it prints as an unsupported arch).
//
// CHANGE FROM REV 5 -----------------------------------------------
// Rev 6 is rev 5 re-cut for a 25 mm boom.  Rev 5 solved the clamping
// problem (BORE_CLR 1.1 -> 0.5) and that fix is kept verbatim; the
// only change here is the tube the ring is sized around, so the bore
// moves 26.5 -> 25.5.  BORE_CLR stays at the proven 0.5.
//
// The take-up arithmetic rescales with the bore and lands in the same
// place, so the clamp behaves like rev 5:
//
//   slit closure available ........ SLIT_W = 2.0 mm
//   -> max diametral take-up ...... 2.0 * R_BORE / (2*R_BORE + 6.4)
//                                   = 2.0 * 12.75 / 31.9 = ~0.80 mm
//                                   (hinge at crown, pinch at PINCH_Z)
//   rev 6 clearance to take up .... 0.50 mm  -> 0.30 mm of margin left
//                                               for actual preload
//                                   (rev 5 was 0.81 avail / 0.31 left)
//
//   rev 3   tube 25.0   bore 26.1   tube axis Z = -30.05
//   rev 4   tube 26.0   bore 27.1   tube axis Z = -30.55
//   rev 5   tube 26.0   bore 26.5   tube axis Z = -30.25
//   rev 6   tube 25.0   bore 25.5   tube axis Z = -29.75
//
// NOTE rev 3 was also a 25 mm tube but at 1.1 clearance -- it is the
// same part that would not grip on 26.  Rev 6 supersedes it outright.
//
// The ring crown stays at Z = -12.5 and the bore crown at Z = -17.0
// regardless of bore (both are fixed by BASE_T + RING_DROP + WALL), so
// the fairing neck and the plate interface are untouched -- rev 3
// through rev 6 all bolt to the same holes.  Ring OD shrinks 35.5 ->
// 34.5 and the part is 1.00 mm shorter on the bed.  Pinch-tab heights
// are derived from the bore radius (rev 4 change), so the 4.7 mm of
// wall between the pinch screws and the bore tracked the new bore
// automatically -- no hand edit.
//
// If rev 6 will not bite, the next lever is SLIT_W, not BORE_CLR: a
// wider slit buys more take-up.  Do not go below ~0.3 clearance or the
// 2 m boom will bind while threading through both rings.
//
// DO NOT mix revisions on the same tube -- different bore, and the
// boom sits at a different height in each.  Rev 5 and rev 6 differ by
// only 1 mm of ring OD and are not tellable apart by eye, so rev 6
// carries an engraved "REV6 / 25.5" label on the right wing underside.
// ------------------------------------------------------------------
//
// Plate interface identical to the clamshell variant: 4x M3 down
// through the E616 plate's 3 mm vent slots (x = +/-60, rows 20 mm
// apart) into brass inserts.  Install centred at y = +90 and y = -90.
// Verify slot registration with mag_boom_mount_template.stl first.
//
// FASTENERS  (per mount -- brass only, NO STEEL, NO ZINC)
//            6x M3 brass heat-set insert (4.6 OD x 5.7 long)
//              - 4 vertical in the wings, set flush from the TOP face
//              - 2 horizontal in the pinch tab, set from the +x face
//            4x M3 x 8  brass screw + washer  (down thru plate slot)
//            2x M3 x 20 brass SHCS            (pinch, from -x face)
//
// PRINT  Exported pre-flipped: base face on bed, ring up.  Bore prints
//        as a horizontal hole -- the crown sags slightly and rev 6 has
//        the same tight clearance rev 5 does, so EXPECT to dress the
//        bore crown with a half-round file / rolled sandpaper before
//        the boom will thread.  That is intended: sanding a crown is
//        controllable, a bore that cannot clamp is not.
//        No supports, 5 mm brim.
//        PETG-CF 265/75, 0.20 mm layers, 4 perimeters, 40 % gyroid.
//        Rev 6 is 52.90 on the bed (rev 5 53.90, rev 4 54.50).
//
// COORDS  +X drone right, +Y drone forward (tube axis), +Z up.
//         Z = 0 at the battery plate UNDERSIDE.  Modelled as-installed.
//
// AuPt Industries LLC - rev 6 - 2026-10-23  (25 mm tube, bore 26.5 -> 25.5)
// =====================================================================


/* [Output] */
PART = "assembly";      // "ring" | "assembly"


/* [Tube — 25 mm OD round CF boom] */
TUBE_OD  = 25.0;        // boom measured at 25 mm OD
BORE_CLR = 0.5;         // unchanged from rev 5 — 0.5 is the proven


/* [Base — identical to clamshell variant] */
BASE_W   = 136;
BASE_L   = 34;
BASE_T   = 7;
BASE_R   = 8;
FAIR_X   = 36;          // < 39 so the wing brand engraving stays exposed


/* [Plate interface — E616 vent slots] */
PLATE_SCREW_DX = 60;
PLATE_SCREW_DY = 10;
PLATE_T        = 3;


/* [Ring + pinch] */
WALL      = 4.5;
RING_DROP = 10;         // rev 2: ring standoff below the base underside.
                        //   0 = bore crown flush with the base (rev 1).
                        //   The fairing wedge fills the gap as a neck.
SLIT_W    = 2.0;        // pinch slit width — this is the clamp's entire
                        //   travel budget; see the rev 6 note up top
TAB_W     = 24;         // pinch tab width across the slit (x)
PINCH_DY  = 10;         // +/- y pinch screw centres
CHAMFER   = 1.2;


/* [Pinch tab geometry — design intents, not raw heights] */
// rev 4: these were hard-coded offsets through rev 3 and drifted when
// the bore was opened.  They are now the actual design intents and the
// heights below are derived from the bore/ring radii.
PINCH_BELOW_BORE = 6.4; // pinch screw centre below bore bottom
                        //   -> 4.7 mm of wall under the bore (3.4 hole)
TAB_BELOW_RING   = 5.9; // tab bottom clear of the ring outer bottom
TAB_TOP_O        = -10.2;   // tab top, below tube axis — sits inside the
                            // ring silhouette so the tab merges in


/* [M3 hardware] */
BOLT_D    = 3.4;
CBORE_D   = 6.5;
CBORE_DEP = 2.5;
INS_D     = 4.0;
INS_RLF_D = 6.2;
INS_RLF_T = 0.4;


/* [Branding] */
BRAND_FONT  = "Helvetica";
BRAND_DEPTH = 1.0;
REV_LABEL   = "REV6";   // bore figure below it is str(BORE), so the
                        //   engraving cannot drift from the model


/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
BORE   = TUBE_OD + BORE_CLR;        // rev 6: 25.5
R_BORE = BORE / 2;                  //        12.75
R_OUT  = R_BORE + WALL;             //        17.25
AXIS_Z = -(BASE_T + RING_DROP + R_BORE);    // -29.75

// offsets from the tube axis, so the tab rides with RING_DROP and the
// bore size (ring outer bottom = -R_OUT, bore bottom = -R_BORE)
TAB_BOT_O = -(R_OUT  + TAB_BELOW_RING);     // -23.15
PINCH_Z_O = -(R_BORE + PINCH_BELOW_BORE);   // -19.15

TAB_TOP = AXIS_Z + TAB_TOP_O;
TAB_BOT = AXIS_Z + TAB_BOT_O;
PINCH_Z = AXIS_Z + PINCH_Z_O;

SCREW_POS = [for (sx = [-1, 1], sy = [-1, 1]) [sx * PLATE_SCREW_DX, sy * PLATE_SCREW_DY]];


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

module stadium(l, w, h) {
    hull()
        for (sx = [-1, 1])
            translate([sx*(l - w)/2, 0, 0])
                cylinder(d = w, h = h);
}

module half_cyl(r, len, sign) {
    intersection() {
        rotate([-90, 0, 0]) translate([0, 0, -len/2]) cylinder(r = r, h = len);
        translate([-r - e, -len/2 - e, sign > 0 ? 0 : -r - e])
            cube([2*(r + e), len + 2*e, r + e]);
    }
}

module bore_cut(len) {
    rotate([-90, 0, 0]) translate([0, 0, -len/2 - e]) {
        cylinder(d = BORE, h = len + 2*e);
        cylinder(d1 = BORE + 2*CHAMFER, d2 = BORE, h = CHAMFER + e);
        translate([0, 0, len - CHAMFER + e])
            cylinder(d1 = BORE, d2 = BORE + 2*CHAMFER, h = CHAMFER + e);
    }
}


// =====================================================================
// RING — one piece: base wings + dropped ring + pinch tab
// =====================================================================
module ring() {
    difference() {
        union() {
            translate([0, 0, -BASE_T]) rrect(BASE_W, BASE_L, BASE_T, BASE_R);

            // full closed ring around the bore
            translate([0, 0, AXIS_Z]) rotate([-90, 0, 0])
                translate([0, 0, -BASE_L/2]) cylinder(r = R_OUT, h = BASE_L);

            // fairing wedge — hull the UPPER half into the base wings.
            // With RING_DROP > 0 this is also the neck carrying the ring.
            hull() {
                translate([0, 0, AXIS_Z]) half_cyl(R_OUT, BASE_L, 1);
                translate([0, 0, -BASE_T - 1.5]) rrect(2*FAIR_X, BASE_L, 1.5, 6);
            }

            // pinch tab hanging below the ring
            translate([0, 0, TAB_BOT]) rrect(TAB_W, BASE_L, TAB_TOP - TAB_BOT, 4);
        }

        translate([0, 0, AXIS_Z]) bore_cut(BASE_L);

        // pinch slit — bore bottom through tab bottom
        translate([-SLIT_W/2, -BASE_L/2 - e, TAB_BOT - e])
            cube([SLIT_W, BASE_L + 2*e, (AXIS_Z - TAB_BOT) + 2*e]);

        // pinch screws across the slit: clearance + cbore on -x lug,
        // 4.0 insert bore on +x lug (insert sets from the +x OUTER face)
        for (sy = [-1, 1]) translate([0, sy * PINCH_DY, PINCH_Z]) {
            translate([-TAB_W/2 - e, 0, 0]) rotate([0, 90, 0])
                cylinder(d = BOLT_D, h = TAB_W/2 + e);
            translate([-TAB_W/2 - e, 0, 0]) rotate([0, 90, 0])
                cylinder(d = CBORE_D, h = CBORE_DEP + e);
            rotate([0, 90, 0]) cylinder(d = INS_D, h = TAB_W/2 + e);
        }

        // plate-screw insert holes — through the base, mouth at top face
        for (p = SCREW_POS) translate([p[0], p[1], 0]) {
            translate([0, 0, -BASE_T - e]) cylinder(d = INS_D, h = BASE_T + 2*e);
            translate([0, 0, -INS_RLF_T])  cylinder(d = INS_RLF_D, h = INS_RLF_T + e);
        }

        // vent pass-throughs over the plate's y=0-row slots
        for (sx = [-1, 1])
            translate([sx * PLATE_SCREW_DX, 0, -BASE_T - e])
                stadium(26, 3.4, BASE_T + 2*e);

        // brand on the left wing underside
        translate([-47, 0, -BASE_T - e]) linear_extrude(BRAND_DEPTH + e)
            mirror([1, 0, 0]) rotate([0, 0, 90]) {
                translate([0,  3.2, 0]) text("AuPt", size = 4, font = BRAND_FONT,
                                             halign = "center", valign = "bottom");
                translate([0, -3.2, 0]) text("Industries", size = 4, font = BRAND_FONT,
                                             halign = "center", valign = "top");
            }

        // rev + bore label on the RIGHT wing underside.  Rev 5 and
        // rev 6 differ by 1 mm of ring OD and are not tellable apart
        // by eye, so the part carries its own bore size.  Reads along
        // x to stay clear of the vent cut (x >= 47 at |y| < 1.7) and
        // of the x = +/-60 insert holes.
        translate([47, 0, -BASE_T - e]) linear_extrude(BRAND_DEPTH + e)
            mirror([1, 0, 0]) {
                translate([0,  3.2, 0]) text(REV_LABEL, size = 4, font = BRAND_FONT,
                                             halign = "center", valign = "bottom");
                translate([0, -3.2, 0]) text(str(BORE), size = 4, font = BRAND_FONT,
                                             halign = "center", valign = "top");
            }
    }
}


// =====================================================================
// ASSEMBLY PREVIEW
// =====================================================================
module assembly() {
    color("#f2a620") ring();

    color("#666666", 0.35) difference() {
        translate([0, 0, PLATE_T/2]) cube([244, 80, PLATE_T], center = true);
        for (cx = [-60, 0, 60], cy = [-20, -10, 0, 10, 20])
            translate([cx, cy, -e]) stadium(28, 3.0, PLATE_T + 2*e);
    }

    color("#3a3a3a", 0.5) rotate([-90, 0, 0])
        translate([0, -AXIS_Z, -150]) cylinder(d = TUBE_OD, h = 300);
}


// =====================================================================
if (PART == "ring") rotate([180, 0, 0]) ring();
else                assembly();
