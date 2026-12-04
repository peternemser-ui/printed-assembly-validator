// =====================================================================
// E616 DRONE  -  Magnetometer Boom Mount, STRAP-CRADLE variant  (rev 1)
// =====================================================================
// ALTERNATIVE C to mag_boom_mount.scad (clamshell).  Lightest option:
// a one-piece open-top U cradle per mount.  The 25 mm CF boom slides
// in from the end and is held down by TWO nylon zip ties (or 10 mm
// velcro straps) threaded through printed slots in the cradle walls,
// passing OVER the tube and closing under the cradle.  No cap, no
// clamp screws, tool-free tube swap — but the least rigid grip:
// add a wrap of grip tape on the tube under each cradle to stop
// axial creep, and re-check tie tension after the first flights.
//
// Plate interface identical to the clamshell variant: 4x M3 down
// through the E616 plate's 3 mm vent slots (x = +/-60, rows 20 mm
// apart) into brass inserts.  Install centred at y = +90 and y = -90.
// Verify slot registration with mag_boom_mount_template.stl first.
//
// FASTENERS  (per mount — magnetic hygiene: NO STEEL, NO ZINC)
//            4x M3 brass heat-set insert (4.6 OD x 5.7 long)
//            4x M3 x 8 brass screw + washer  (down thru plate slot)
//            2x nylon zip tie, 4.8 mm wide (or 10 mm velcro strap)
//
// PRINT  Exported pre-flipped: base face on bed, cradle up, tube
//        channel opens... walls up, bore arch self-supports.  Tie
//        slots print as short bridges.  No supports, 5 mm brim.
//        PETG-CF 265/75, 0.20 mm layers, 4 perimeters, 40 % gyroid.
//
// COORDS  +X drone right, +Y drone forward (tube axis), +Z up.
//         Z = 0 at the battery plate UNDERSIDE.  Modelled as-installed.
//
// AuPt Industries LLC - rev 1 - 2026-09-14
// =====================================================================


/* [Output] */
PART = "assembly";      // "cradle" | "assembly"


/* [Tube — 25 mm OD round CF boom] */
TUBE_OD  = 25.0;
BORE_CLR = 0.6;         // slide-in fit; ties press the tube into the seat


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


/* [Cradle] */
WALL      = 4.5;
TIE_GAP   = 4.5;        // clearance between plate underside and tube top,
                        //   so the tie can pass over the tube
TIE_W     = 12;         // tie slot length along the tube (fits 10 mm velcro)
TIE_H     = 2.5;        // tie slot height
TIE_DY    = 10;         // +/- y tie slot centres
CHAMFER   = 1.2;


/* [M3 hardware] */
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
AXIS_Z = -(BASE_T + TIE_GAP + R_BORE);          // tube axis, dropped for tie room
TUBE_TOP = AXIS_Z + TUBE_OD/2;
TIE_Z  = TUBE_TOP + 0.1;                        // slot floor rides the tube top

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

module bore_cut(len) {
    rotate([-90, 0, 0]) translate([0, 0, -len/2 - e]) {
        cylinder(d = BORE, h = len + 2*e);
        cylinder(d1 = BORE + 2*CHAMFER, d2 = BORE, h = CHAMFER + e);
        translate([0, 0, len - CHAMFER + e])
            cylinder(d1 = BORE, d2 = BORE + 2*CHAMFER, h = CHAMFER + e);
    }
}


// =====================================================================
// CRADLE — one piece: base wings + hanging U channel
// =====================================================================
module cradle() {
    difference() {
        union() {
            translate([0, 0, -BASE_T]) rrect(BASE_W, BASE_L, BASE_T, BASE_R);

            // body: round-bottomed block faired into the base wings
            hull() {
                translate([0, 0, AXIS_Z]) rotate([-90, 0, 0])
                    translate([0, 0, -BASE_L/2]) cylinder(r = R_OUT, h = BASE_L);
                translate([0, 0, -BASE_T - 1.5]) rrect(2*FAIR_X, BASE_L, 1.5, 6);
            }
        }

        // tube seat
        translate([0, 0, AXIS_Z]) bore_cut(BASE_L);

        // open the throat: bore-width channel from the axis up to the
        // base underside — leaves two walls that fuse into the base
        translate([-BORE/2, -BASE_L/2 - e, AXIS_Z])
            cube([BORE, BASE_L + 2*e, -AXIS_Z - BASE_T + e]);

        // tie slots through both walls, floor level with the tube top
        for (sx = [-1, 1], sy = [-1, 1])
            translate([sx * (R_BORE + WALL/2), sy * TIE_DY, TIE_Z]) {
                w = R_OUT - R_BORE + 4;
                translate([-w/2, -TIE_W/2, 0]) cube([w, TIE_W, TIE_H]);
            }

        // vertical tie trenches down through the fairing wedge just
        // outboard of each wall, so the tie can drop from the slot to
        // below the body and close around it.  Open through the
        // fairing underside and out the y edge.
        for (sx = [-1, 1], sy = [-1, 1])
            translate([sx * (R_OUT + 3) - 3, sy * 11 - 7, -36])
                cube([6, 14, 36 + TIE_Z + TIE_H - 0.1]);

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
    color("#f2a620") cradle();

    color("#666666", 0.35) difference() {
        translate([0, 0, PLATE_T/2]) cube([244, 80, PLATE_T], center = true);
        for (cx = [-60, 0, 60], cy = [-20, -10, 0, 10, 20])
            translate([cx, cy, -e]) stadium(28, 3.0, PLATE_T + 2*e);
    }

    color("#3a3a3a", 0.5) rotate([-90, 0, 0])
        translate([0, -AXIS_Z, -150]) cylinder(d = TUBE_OD, h = 300);

    // mock zip ties
    color("#111111", 0.8) for (sy = [-1, 1])
        translate([0, sy * TIE_DY, AXIS_Z]) rotate([90, 0, 0])
            rotate_extrude(angle = 360)
                translate([TUBE_OD/2 + 0.6, -2.4]) square([1.4, 4.8]);
}


// =====================================================================
if (PART == "cradle") rotate([180, 0, 0]) cradle();
else                  assembly();
