ok// =====================================================================
// ARRIS M900  -  Battery Exoskeleton Platform  (rev 10)
//               Tattu TAA22K6SP25x9  (6S 22000 mAh, 216 x 96 x 69 mm)
// =====================================================================
// SINGLE printed platform bolted to 8 plate holes.  Symmetric hole
// pattern (rev9 remeasure: corners 103 mm, middle 105.4 mm).  Battery
// hangs freely below, retained by TWO 7/8" nylon straps (rev10), each
// routed through a pair of vertical slots placed between a corner bolt
// and its adjacent middle bolt.  Companion strap_plate.scad is glued
// to the battery underside so each strap passes through freely.
//
// Hole pattern (rev 9/10: A-H around perimeter, A,H at front)
//   CORNER pair (A,H / D,E)  X = +/-51.5  Y = +/-84.49  (103 mm apart)
//   MIDDLE pair (B,G / C,F)  X = +/-52.7  Y = +/-10     (105.4 mm apart)
//   Side path A-B = C-D = E-F = G-H = 74.5
//   B-C = F-G = 20 (carried over - not remeasured)
//   Diagonal H-D = 198 (confirmed; consistent with the side measurements)
//
// Strap slots (rev 10):
//   FRONT strap slots at midpoint of A-B and G-H => (+/-52.1, +47.24)
//   BACK  strap slots at midpoint of C-D and E-F => (+/-52.1, -47.24)
//
// Fasteners: 8 x M3 x 35 mm socket head cap screws (2.5 mm hex) +
//            8 x M3 nylock nuts on top of the plate.
//
// PRINT  Lay flat, standoffs up.  Bed footprint ~141 x 205 mm.
//        Print height ~27.4 mm.  5 mm brim.  No supports.
//        PETG 235/80, 0.24 mm layers, 3 perimeters, 40 % gyroid.
//
// COORDS  +X drone right, +Y drone forward, +Z toward plate.
//         Z = 0 is the plate's bottom face.  Platform lives at Z < 0.
//
// AuPt Industries LLC - rev 10 - 2026-04-26
// =====================================================================


/* [Output] */
PART = "platform";             // "platform" | "preview"


/* [Battery - reference only] */
BAT_L = 215.9;
BAT_W = 96;
BAT_H = 69;


/* [Drone mount - MEASURED rev9 (A-H around perimeter)] */
INNER_DX      = 103;           // corner pair X-spacing  (H-A and E-D)
INNER_Y       = 84.49;         // corner pair Y          (derived from A-B = 74.5)
MIDDLE_DX     = 105.4;         // middle pair X-spacing  (G-B and F-C)
MIDDLE_X      = MIDDLE_DX/2;   // ±52.7
MIDDLE_Y_HALF = 10;            // middle pair half-Y    (B-C = 20 / 2)
PLATE_T       = 3.55;
BOLT_D        = 3.6;           // M3 shaft clearance
CBORE_D       = 6.0;           // M3 socket head + slop
CBORE_H       = 2.0;           // shallow recess (rev8)


/* [Wire-cover clearance] */
STANDOFF_H = 22.49;            // rev7: total flange+stem = 28.44 mm (user spec)
STANDOFF_D = 10;


/* [Platform outline] */
FLANGE_T   = 5.95;             // rev5: 15 % thinner than rev4 (was 7)
FLANGE_EXT_X = 18;             // rev9: bumped from 10 so corner lobes
                               //       fit inside the plate edge (no
                               //       OUTER_DX skipped row to lean on)
FLANGE_EXT_Y = 18;             // rev9: bumped from 12, same reason
PLAT_R     = 5;                // outer corner rounding
END_LOBE_R = 18;               // organic lobe around each corner bolt


/* [Cutout pattern - hand-placed for visual variety] */
// Each row: [ X , Y , flat_to_flat_size , rotation_deg ]
// rotation 0  = flats top/bottom (hex is taller in X than Y)
// rotation 30 = flats left/right (hex is taller in Y than X)
CUTOUTS = [
    [  0,    0, 42, 30],       // central large hex
    [-35,   45, 22, 30],       // upper-left medium
    [ 35,   45, 22, 30],       // upper-right medium
    [-35,  -45, 22, 30],       // lower-left medium
    [ 35,  -45, 22, 30],       // lower-right medium
    [  0,   65, 14,  0],       // small accent, upper
    [  0,  -65, 14,  0],       // small accent, lower
];


/* [Strap slots - TWO 7/8" nylon straps, rev10] */
STRAP_W      = 24;             // 22.225 mm (7/8") strap + slop (slot Y dim)
STRAP_H      = 3;              // strap thickness + slop (slot X dim)
STRAP_X      = 52.1;           // midpoint of corner X (51.5) and middle X (52.7)
STRAP_Y_HALF = 47.24;          // midpoint of corner Y (84.49) and middle Y (10)


/* [Rope reinforcement holes] */
ROPE_HOLE_D = 6;               // corner holes for reinforcement cord
ROPE_HOLES = [
    [-65,  85], [ 65,  85],
    [-65, -85], [ 65, -85],
];


/* [Branding] */
BRAND_TEXT  = "AuPt Industries";
BRAND_FONT  = "Helvetica";     // may fall back to system sans (Arial) on Windows
BRAND_SIZE  = 7;               // cap height in mm
BRAND_DEPTH = 1.2;             // rev8: deeper engrave (was 0.6, too shallow)
BRAND_POS   = [0, 82];         // X, Y on flange bottom face


/* [Rendering] */
$fn = 96;


// -------- derived --------
e = 0.01;

PLAT_W = max(INNER_DX, MIDDLE_DX) + 2*FLANGE_EXT_X;      // ~141.4 mm
PLAT_L = 2*INNER_Y + 2*FLANGE_EXT_Y;                     // ~205 mm

Z_FLANGE_TOP = -STANDOFF_H;
Z_FLANGE_BOT = Z_FLANGE_TOP - FLANGE_T;

BOLT_POSITIONS = [
    // Front pair (A, H)
    [-INNER_DX/2,  INNER_Y], [ INNER_DX/2,  INNER_Y],
    // Middle row (B, G  /  C, F)
    [-MIDDLE_X,  MIDDLE_Y_HALF], [ MIDDLE_X,  MIDDLE_Y_HALF],
    [-MIDDLE_X, -MIDDLE_Y_HALF], [ MIDDLE_X, -MIDDLE_Y_HALF],
    // Back pair (D, E)
    [-INNER_DX/2, -INNER_Y], [ INNER_DX/2, -INNER_Y],
];

// Just the four corner bolts (no middle) for organic-lobe placement.
END_BOLT_POSITIONS = [
    [-INNER_DX/2,  INNER_Y], [ INNER_DX/2,  INNER_Y],
    [-INNER_DX/2, -INNER_Y], [ INNER_DX/2, -INNER_Y],
];

SLOT_POSITIONS = [
    // Front strap (between A-B and G-H)
    [-STRAP_X,  STRAP_Y_HALF], [ STRAP_X,  STRAP_Y_HALF],
    // Back strap (between C-D and E-F)
    [-STRAP_X, -STRAP_Y_HALF], [ STRAP_X, -STRAP_Y_HALF],
];


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

// =====================================================================
// VARIED CUTOUTS  (hand-placed hex windows for weight + airframe look)
// =====================================================================
module varied_cutouts() {
    for (c = CUTOUTS) {
        x = c[0]; y = c[1]; fts = c[2]; rot = c[3];
        translate([x, y, Z_FLANGE_BOT - e])
            rotate([0, 0, rot])
                cylinder(r = fts/sqrt(3), h = FLANGE_T + 2*e, $fn = 6);
    }
}


// =====================================================================
// PLATFORM
// =====================================================================
module platform() {
    difference() {
        union() {
            // Main flange with rounded corners
            translate([0, 0, Z_FLANGE_BOT])
                rrect(PLAT_W, PLAT_L, FLANGE_T, PLAT_R);
            // Organic lobes at each corner bolt (front + back)
            for (p = END_BOLT_POSITIONS)
                translate([p[0], p[1], Z_FLANGE_BOT])
                    cylinder(r = END_LOBE_R, h = FLANGE_T);
            // 8 standoffs + base fillets.  Fillet height is capped at
            // STANDOFF_H so the taper cannot overshoot a short stem.
            for (p = BOLT_POSITIONS) {
                translate([p[0], p[1], Z_FLANGE_TOP])
                    cylinder(d = STANDOFF_D, h = STANDOFF_H);
                translate([p[0], p[1], Z_FLANGE_TOP])
                    cylinder(d1 = STANDOFF_D + 8, d2 = STANDOFF_D,
                             h = min(6, STANDOFF_H));
            }
        }
        // Varied hex cutouts
        varied_cutouts();
        // 8 bolt holes + bottom counterbores
        for (p = BOLT_POSITIONS)
            translate([p[0], p[1], Z_FLANGE_BOT - e]) {
                cylinder(d = BOLT_D,  h = STANDOFF_H + FLANGE_T + 2*e);
                cylinder(d = CBORE_D, h = CBORE_H + e);
            }
        // 4 strap slots (two 7/8" straps, each routes under battery)
        for (sp = SLOT_POSITIONS)
            translate([sp[0] - STRAP_H/2, sp[1] - STRAP_W/2,
                       Z_FLANGE_BOT - e])
                cube([STRAP_H, STRAP_W, FLANGE_T + 2*e]);
        // 4 rope reinforcement holes at corners
        for (rh = ROPE_HOLES)
            translate([rh[0], rh[1], Z_FLANGE_BOT - e])
                cylinder(d = ROPE_HOLE_D, h = FLANGE_T + 2*e);
        // Brand text, indented into bottom face.
        // Mirror X so it reads correctly when viewed FROM the bottom face.
        translate([BRAND_POS[0], BRAND_POS[1], Z_FLANGE_BOT - e])
            linear_extrude(height = BRAND_DEPTH + e)
                mirror([1, 0, 0])
                    text(BRAND_TEXT, size = BRAND_SIZE, font = BRAND_FONT,
                         halign = "center", valign = "center");
    }
}


// =====================================================================
// PREVIEW
// =====================================================================
module preview() {
    // Drone plate (context)
    color("#3a3a3a")
        translate([-200, -200, 0])
            cube([400, 400, PLATE_T]);
    // Wire cover stand-in (100 mm dia x 7/16" = 11.11 mm drop)
    color("#555555")
        translate([0, 0, -11.11])
            cylinder(d = 100, h = 11.11);
    // Platform
    color("#f2a620") platform();
}


// =====================================================================
if (PART == "platform") platform();
else                    preview();
