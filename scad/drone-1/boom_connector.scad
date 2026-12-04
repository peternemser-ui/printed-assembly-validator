// =====================================================================
// ARRIS M900  -  Boom Connector  (rev 1)
// =====================================================================
// 90° cross-junction that clamps a 22 mm OD cross-strut tube (Axis 1,
// along X) and accepts a 25 mm OD sensor-boom tube (Axis 2, along Y).
// Both bores are at the same Z height so they intersect at the body
// centre — this shared cavity is intentional and unavoidable.  The body
// is a rounded rectangular block (60 × 55 × 40 mm XYZ) with three M4
// nylon set-screw pilots: two bearing on the cross-strut (+Z and +X
// face), one bearing on the boom (+Z, offset in Y to avoid the strut
// pilot).  Print 2× total, one per cross-strut end.
//
// FASTENERS  3× M4 × 10 mm NYLON set screws per connector.
//            Side pilot has a Ø8 mm counterbore for hex-key access.
//            NO steel, zinc, or ferrous hardware — magnetometer hygiene.
//
// PRINT  Lay flat with the cross-strut bore (X axis) running vertical
//        so the strut bore is the open cavity on top — this keeps the
//        25.4 mm boom bore horizontal and bridged.  PETG bridges a
//        ~25 mm span reliably without supports.  Alternatively, print
//        at 45° with tree supports if bridging is marginal on your
//        printer.  No brim required (flat base).
//        PETG 235/80, 0.24 mm layers, 3 perimeters, 35 % gyroid.
//
// COORDS  +X = cross-strut axis (strut passes through in X).
//         +Y = boom axis (sensor boom extends in ±Y).
//         +Z up.
//         Origin at body centre; Z = 0 is the body midplane (both bore
//         centrelines are at Z = 0).
//
// AuPt Industries LLC - rev 1 - 2026-05-25
// =====================================================================


/* [Output] */
PART = "main";                 // "main" | "preview"


/* [Cross-strut bore  (Axis 1, along X)  —  22 mm OD tube] */
STRUT_OD         = 22.0;       // nominal tube OD
STRUT_BORE_D     = 22.4;       // OD + 0.4 mm running clearance
STRUT_BODY_L     = 60.0;       // body length along X; ~19 mm engagement
                               // each side of the boom-bore intersection


/* [Boom bore  (Axis 2, along Y)  —  25 mm OD tube] */
BOOM_OD          = 25.0;       // nominal tube OD
BOOM_BORE_D      = 25.4;       // OD + 0.4 mm running clearance
BOOM_BODY_L      = 55.0;       // body length along Y; full through-bore,
                               // boom extends either direction


/* [Body envelope] */
BODY_H           = 40.0;       // Z height; gives 7.3 mm wall above/below
                               // the 25.4 mm boom bore centreline at Z=0
BODY_R           = 5.0;        // outer XY corner rounding radius
MIN_WALL         = 5.0;        // design minimum wall (sanity check only)


/* [Set-screw pilots  —  M4 nylon set screws, non-ferrous only] */
PILOT_D          = 3.5;        // M4 tap-drill for nylon (thread hand-cut
                               // or omit threads — nylon grips at 3.5 mm)
SIDE_CBORE_D     = 8.0;        // counterbore Ø on +X face for hex-key access
SIDE_CBORE_DEPTH = 10.0;       // counterbore depth — reduces effective wall
                               // from 18.8 mm to 8.8 mm for M4×10 set screw
// Cross-strut pilots: one from +Z, one from +X side.
// Both target the strut bore centreline at Z=0, X=0.
// Positions are [X, Y] in the XY plane; the pilot fires along -Z or -X.
STRUT_PILOT_TOP_XY  = [0, 0];  // fires -Z, hits strut bore at Z=0
STRUT_PILOT_SIDE_XY = [0, 0];  // fires -X from +X face, hits strut bore
                               // (Y=0 keeps it centred on the bore)
// Boom pilot: from +Z, offset in Y to clear the strut pilot.
BOOM_PILOT_TOP_Y    = 12.0;    // offset along boom axis so pilot does not
                               // intersect the strut-top pilot hole


/* [Branding] */
BRAND_TEXT  = "AuPt Industries";
BRAND_FONT  = "Helvetica";
BRAND_SIZE  = 6;               // cap height in mm
BRAND_DEPTH = 1.0;             // recess into top face
BRAND_POS   = [0, -10];        // XY on top face, shifted toward -Y to
                               // avoid the boom set-screw pilot crater


/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
BODY_W = STRUT_BODY_L;   // X extent
BODY_L = BOOM_BODY_L;    // Y extent
Z_BOT  = -BODY_H / 2;    // bottom face Z
Z_TOP  =  BODY_H / 2;    // top face Z


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}


// =====================================================================
// BOOM CONNECTOR
// =====================================================================
module boom_connector() {
    difference() {

        // ---- additive geometry ----------------------------------------
        // Rounded rectangular block, centred on origin.
        translate([0, 0, Z_BOT])
            rrect(BODY_W, BODY_L, BODY_H, BODY_R);


        // ---- subtractive geometry -------------------------------------

        // Cross-strut through-bore — runs along X, centred at Y=0, Z=0.
        rotate([0, 90, 0])
            translate([0, 0, -BODY_W/2 - e])
                cylinder(d = STRUT_BORE_D, h = BODY_W + 2*e);

        // Boom through-bore — runs along Y, centred at X=0, Z=0.
        rotate([90, 0, 0])
            translate([0, 0, -BODY_L/2 - e])
                cylinder(d = BOOM_BORE_D, h = BODY_L + 2*e);

        // Set-screw pilot #1: cross-strut lock, fires -Z from top face.
        // Depth: Z_TOP down to bore centreline (Z=0) + 1 mm tip travel.
        translate([STRUT_PILOT_TOP_XY[0], STRUT_PILOT_TOP_XY[1],
                   -1])                    // -1 = 1 mm past bore centreline
            cylinder(d = PILOT_D, h = BODY_H/2 + 1 + e);
            // entry at Z_TOP, exits into bore interior — set screw tip
            // presses down onto the strut OD

        // Set-screw pilot #2: cross-strut anti-rotation, fires -X from
        // +X side face, hits strut bore at (Y=0, Z=0).
        // Counterbore on +X face for hex-key access, then pilot through
        // the remaining 8.8 mm wall to the bore.
        translate([BODY_W/2 + e, STRUT_PILOT_SIDE_XY[1], 0])
            rotate([0, -90, 0])
                cylinder(d = PILOT_D,
                         h = BODY_W/2 - STRUT_BORE_D/2 + e);
        translate([BODY_W/2 + e, STRUT_PILOT_SIDE_XY[1], 0])
            rotate([0, -90, 0])
                cylinder(d = SIDE_CBORE_D, h = SIDE_CBORE_DEPTH + e);

        // Set-screw pilot #3: boom lock, fires -Z from top face, offset
        // in Y to avoid pilot #1.  Depth: Z_TOP to bore centreline + 1 mm.
        translate([0, BOOM_PILOT_TOP_Y, -1])
            cylinder(d = PILOT_D, h = BODY_H/2 + 1 + e);

        // Brand text engraved into top face (Z_TOP), 1.0 mm deep.
        // Mirrored on X so it reads correctly when viewed from above.
        translate([BRAND_POS[0], BRAND_POS[1], Z_TOP - BRAND_DEPTH])
            linear_extrude(height = BRAND_DEPTH + e)
                mirror([1, 0, 0])
                    text(BRAND_TEXT, size = BRAND_SIZE, font = BRAND_FONT,
                         halign = "center", valign = "center");
    }
}


// =====================================================================
// PREVIEW  (colour context: strut tube + boom tube stubs)
// =====================================================================
module preview() {
    // Cross-strut tube stub (22 mm OD, semi-transparent grey)
    color("#404040", 0.4)
        rotate([0, 90, 0])
            translate([0, 0, -80])
                cylinder(d = STRUT_OD, h = 160);

    // Boom tube stubs (25 mm OD, semi-transparent blue)
    color("#204080", 0.4)
        rotate([90, 0, 0])
            translate([0, 0, -120])
                cylinder(d = BOOM_OD, h = 240);

    // Connector body
    color("#f2a620") boom_connector();
}


// =====================================================================
if (PART == "main")    boom_connector();
else                   preview();
