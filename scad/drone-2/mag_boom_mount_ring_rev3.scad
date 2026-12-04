// =====================================================================
// E616 DRONE  -  Magnetometer Boom Mount, RING-PINCH variant  (rev 2)
// =====================================================================
// ALTERNATIVE B to mag_boom_mount.scad (clamshell).  One-piece closed
// ring per mount: the 25 mm CF boom slides through from the end, then
// two horizontal M3 pinch screws squeeze a 2 mm slit closed.  Stiffest
// option, fewest parts — but the 2 m tube must be threaded through
// both rings during install, and the printed bore crown may need a
// light sanding (it prints as an unsupported arch).
//
// CHANGE FROM REV 1 -----------------------------------------------
// The ring is dropped 10 mm further below the battery plate, so the
// boom (and the magnetometers on it) sit 1 cm further from the
// airframe.  New parameter RING_DROP controls the standoff; set it to
// 0 to get the rev 1 geometry back exactly.
//
//   rev 1   tube axis  Z = -19.8   tube crown  Z = - 7.3  (flush)
//   rev 2   tube axis  Z = -29.8   tube crown  Z = -17.3
//
// The existing fairing wedge spans the new gap as a solid tapered
// neck between the base wings and the ring — nothing is cantilevered
// and the wedge still narrows as it rises off the bed, so the print
// stays support-free.  The pinch tab and its screws ride down with
// the ring (their heights are now relative to the tube axis).
// Everything else — plate interface, bore, slit, branding — is
// unchanged from rev 1 and the two revs are print-interchangeable
// EXCEPT for the 10 mm boom height, so do not mix a rev 1 and a
// rev 2 mount on the same tube.
// ------------------------------------------------------------------
//
// Plate interface identical to the clamshell variant: 4x M3 down
// through the E616 plate's 3 mm vent slots (x = +/-60, rows 20 mm
// apart) into brass inserts.  Install centred at y = +90 and y = -90.
// Verify slot registration with mag_boom_mount_template.stl first.
//
// FASTENERS  (per mount — brass only, NO STEEL, NO ZINC)
//            6x M3 brass heat-set insert (4.6 OD x 5.7 long)
//              - 4 vertical in the wings, set flush from the TOP face
//              - 2 horizontal in the pinch tab, set from the +x face
//            4x M3 x 8  brass screw + washer  (down thru plate slot)
//            2x M3 x 20 brass SHCS            (pinch, from -x face)
//
// PRINT  Exported pre-flipped: base face on bed, ring up.  Bore prints
//        as a horizontal hole — crown sags slightly, bore clearance is
//        opened to +0.6 to compensate.  No supports, 5 mm brim.
//        PETG-CF 265/75, 0.20 mm layers, 4 perimeters, 40 % gyroid.
//        Rev 2 is 10 mm taller on the bed than rev 1.
//
// COORDS  +X drone right, +Y drone forward (tube axis), +Z up.
//         Z = 0 at the battery plate UNDERSIDE.  Modelled as-installed.
//
// AuPt Industries LLC - rev 3 - 2026-10-01  (bore 25.6 -> 26.1, else = rev 2)
// =====================================================================


/* [Output] */
PART = "assembly";      // "ring" | "assembly"


/* [Tube — 25 mm OD round CF boom] */
TUBE_OD  = 25.0;
BORE_CLR = 1.1;         // rev 3: bore opened 0.5 mm (25.6 -> 26.1); pinch takes it up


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
SLIT_W    = 2.0;        // pinch slit width
TAB_W     = 24;         // pinch tab width across the slit (x)
PINCH_DY  = 10;         // +/- y pinch screw centres
CHAMFER   = 1.2;


/* [Pinch tab heights — measured DOWN from the tube axis] */
// Relative so the tab rides with RING_DROP.  Ring outer bottom is at
// -R_OUT = -17.3; bore bottom at -R_BORE = -12.8.
TAB_TOP_O = -10.2;      // tab top — inside the ring silhouette, merges in
TAB_BOT_O = -23.2;      // tab bottom — 5.9 clear of the ring
PINCH_Z_O = -19.2;      // pinch screws — 6.4 below the bore, 4.7 mm of wall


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


/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
BORE   = TUBE_OD + BORE_CLR;
R_BORE = BORE / 2;
R_OUT  = R_BORE + WALL;
AXIS_Z = -(BASE_T + RING_DROP + R_BORE);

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
