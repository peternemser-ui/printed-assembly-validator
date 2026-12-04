// =====================================================================
// ARRIS M900 GRADIOMETER  -  Landing-gear 90 deg cross clamp  (rev 1)
// =====================================================================
// Joins two 20 mm OD carbon-fibre tubes at a right angle. Tube 1 runs
// straight through the solid main sleeve (locked by an M3 grub screw);
// tube 2 is gripped in a side saddle by a removable cap with 3x M3
// self-tapping screws. The two tube centre-lines cross without touching,
// offset by AXIS_OFFSET.
//
// Reverse-engineered from photos of the OEM clamp (IMG_2553/2554) with a
// ruler. Dimensions marked  ***CALIPER***  are photo estimates - confirm
// with calipers before printing the final rev.
//
// PRINT  Base: main-sleeve axis VERTICAL (tube-1 bore prints support-free),
//        brim on. Cap: flat parting face down, no supports.
//        PETG 235/80, 0.24 mm layers, 3 perimeters, 40% gyroid.
//
// COORDS  +X drone right, +Y drone forward, +Z up.
//         Tube 1 axis = X (main sleeve).  Tube 2 axis = Z (side saddle).
//
// AuPt Industries LLC - rev 1 - 2026-07-13
// =====================================================================

/* [What to show] */
SHOW = "both";          // ["base","cap","both","assembled"]

/* [Tube fits] */
BORE1      = 20.4;      // main-tube bore  (20 mm OD tube + ~0.4 slip fit)  ***CALIPER***
BORE2      = 20.4;      // cross-tube bore (20 mm OD tube + ~0.4 slip fit)  ***CALIPER***

/* [Main sleeve - tube 1] */
SLEEVE1_OD  = 26.5;     // main barrel outer dia   ***CALIPER***
SLEEVE1_LEN = 30;       // barrel length along tube 1   ***CALIPER***

/* [Side saddle - tube 2] */
SLEEVE2_OD  = 26.5;     // saddle outer dia
SLEEVE2_LEN = 26;       // saddle length along tube 2
AXIS_OFFSET = 22;       // centre-to-centre distance between the two tubes   ***CALIPER***
SPLIT_SHIFT = 0;        // move cap parting line off the tube-2 centre (+ = smaller cap)

/* [Fasteners - M3] */
BOLT_CLEAR    = 3.4;    // M3 shaft clearance (in cap)
BOLT_PILOT    = 2.5;    // self-tap pilot for M3 (in base)
BOLT_HEAD     = 6.2;    // pan-head dia (seat flat only, no counterbore)
BOSS_R        = 4.4;    // material ear around each bolt
BX            = 13;     // bolt spread across tube 2 (X)   ***CALIPER***
BZ            = 9;      // bolt spread along  tube 2 (Z)   ***CALIPER***
SETSCREW_PILOT= 2.5;    // M3 grub self-tap into tube-1 bore
SETSCREW_X    = 8;      // grub position along tube 1 from centre

/* [Rendering] */
$fn = 96;
e   = 0.01;

// derived
r1 = BORE1/2;   R1 = SLEEVE1_OD/2;
r2 = BORE2/2;   R2 = SLEEVE2_OD/2;
SPLIT = AXIS_OFFSET + SPLIT_SHIFT;         // cap parting plane (Y)
BOLTS = [ [-BX,  BZ], [-BX, -BZ], [ BX, 0] ];   // (x,z) triangle around tube 2

// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

// cylinder whose axis lies along +Y
module ycyl(rad, len, y0=0) {
    translate([0, y0, 0]) rotate([-90, 0, 0]) cylinder(r = rad, h = len);
}

// =====================================================================
// MODULES
// =====================================================================

// solid outer form: barrel + saddle + bolt ears, no bores
module body_solid() {
    union() {
        // main barrel (tube 1) along X
        rotate([0, 90, 0]) cylinder(r = R1, h = SLEEVE1_LEN, center = true);

        // neck: smooth fillet from barrel out to the saddle
        hull() {
            rotate([0, 90, 0]) cylinder(r = R1, h = SLEEVE1_LEN, center = true);
            translate([0, AXIS_OFFSET, 0]) cylinder(r = R2, h = SLEEVE2_LEN, center = true);
        }

        // saddle body (tube 2) + bolt ears
        hull() {
            translate([0, AXIS_OFFSET, 0]) cylinder(r = R2, h = SLEEVE2_LEN, center = true);
            for (b = BOLTS)
                translate([b[0], AXIS_OFFSET, b[1]]) ycyl(BOSS_R, R2 + e, -R2/2);
        }
    }
}

// all the holes shared by base + cap (tube-2 bore)
module bore2() {
    translate([0, AXIS_OFFSET, 0]) cylinder(r = r2, h = SLEEVE2_LEN + 2, center = true);
}

module bolt_holes(dia) {
    for (b = BOLTS)
        translate([b[0], 0, b[1]]) ycyl(dia/2, AXIS_OFFSET + R2 + 2, -1);
}

// recessed nameplate on the -Y crown of the barrel (all subtractive, so
// it is always fully fused to the wall). Text reads along +X.
BRAND_POCKET = 1.0;     // panel recessed into crown
BRAND_DEPTH  = 0.9;     // text engraved into the panel floor

module brand_pocket() {
    translate([0, -(R1 - BRAND_POCKET) - 1.5, 0])
        cube([26, 3, 12], center = true);
}

module brand_text() {
    translate([0, -(R1 - BRAND_POCKET) + BRAND_DEPTH, 0])
        rotate([90, 0, 0]) mirror([1, 0, 0])
            linear_extrude(BRAND_DEPTH) {
                translate([0,  2.6, 0]) text("AuPt", size = 4.6,
                    halign = "center", valign = "center",
                    font = "Liberation Sans:style=Bold");
                translate([0, -2.6, 0]) text("Industries", size = 3.6,
                    halign = "center", valign = "center",
                    font = "Liberation Sans:style=Bold");
            }
}

// ---- the two printed pieces ----
module base() {
    difference() {
        // outer form, minus the cap half
        intersection() {
            body_solid();
            translate([-100, SPLIT - 200, -100]) cube([200, 200, 200]);
        }
        // tube-1 bore
        rotate([0, 90, 0]) cylinder(r = r1, h = SLEEVE1_LEN + 2, center = true);
        // tube-2 bore (inner half)
        bore2();
        // grub screw into tube-1 bore (from underside)
        translate([SETSCREW_X, 0, -(R1 + 1)])
            cylinder(r = SETSCREW_PILOT/2, h = R1 + 1 + e);
        // self-tap pilots for the cap screws
        bolt_holes(BOLT_PILOT);
        // recessed AuPt Industries nameplate
        brand_pocket();
        brand_text();
    }
}

module cap() {
    difference() {
        intersection() {
            body_solid();
            translate([-100, SPLIT, -100]) cube([200, 200, 200]);
        }
        bore2();                    // tube-2 bore (outer half)
        bolt_holes(BOLT_CLEAR);     // clearance for M3 shafts
        // flat head seats
        for (b = BOLTS)
            translate([b[0], AXIS_OFFSET + R2 - 0.6, b[1]])
                ycyl(BOLT_HEAD/2, 3, 0);
    }
}

// =====================================================================
// LAYOUT
// =====================================================================
if (SHOW == "base")      base();
else if (SHOW == "cap")  cap();
else if (SHOW == "assembled") { base(); cap(); }
else {                       // "both" - cap laid out beside base for printing
    base();
    translate([0, AXIS_OFFSET + R2 + 40, 0]) rotate([-90, 0, 0]) cap();
}
