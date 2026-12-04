// =====================================================================
// ARRIS M900  -  Data-Platform Tray  (rev 1)
// =====================================================================
// Flat 80 x 160 mm tray with raised lip that spans two data-platform
// tube clamps (data-platform-clamp.scad) bolted 120 mm apart on the
// 26 mm OD cross-brace CF tube.
//
// The same M4 bolts that clamp the tube halves together pass through
// this tray first — 4 clearance holes (2 per clamp) at +/-BOLT_CX
// in X and +/-CLAMP_SPACING/2 in Y.
//
// FASTENERS  Shared with clamps — no additional hardware.
//            Bolt holes at X = +/-22, Y = +/-60 (matching clamp ears).
//            MAGNETIC HYGIENE — NO STEEL, NO ZINC-PLATED HARDWARE.
//
// PRINT  Lip face DOWN on bed (flipped).  No supports.  5 mm brim.
//        PETG 235/80, 0.24 mm layers, 3 perimeters, 35 % gyroid.
//
// COORDS  +X drone right, +Y drone forward (along tube axis), +Z up.
//         Z = 0 at tray bottom face (sits on clamp pad tops).
//
// AuPt Industries LLC - rev 1 - 2026-05-26
// =====================================================================


/* [Platform tray] */
PLAT_X  = 80;           // platform width (X)
PLAT_Y  = 160;          // platform length (Y)
PLAT_T  = 4.0;          // plate thickness
PLAT_R  = 5.0;          // corner rounding radius
LIP_H   = 6;            // raised-lip height above plate
LIP_W   = 2.5;          // lip wall thickness


/* [Bolt holes — must match data-platform-clamp.scad] */
BOLT_CX       = 22;     // bolt-centre X offset (± from tube axis)
BOLT_D        = 4.5;    // M4 clearance bore
CLAMP_SPACING = 120;    // centre-to-centre Y distance between clamps


/* [Strap slots] */
SLOT_W = 4;             // zip-tie slot width (Y)
SLOT_L = 20;            // zip-tie slot length (X)


/* [Branding] */
BRAND_SIZE  = 6;        // cap height (mm)
BRAND_DEPTH = 1.0;      // engrave depth


/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}


// =====================================================================
// PLATFORM TRAY
// =====================================================================
module platform() {
    half_sp = CLAMP_SPACING / 2;

    difference() {
        union() {
            rrect(PLAT_X, PLAT_Y, PLAT_T, PLAT_R);

            translate([0, 0, PLAT_T])
                difference() {
                    rrect(PLAT_X, PLAT_Y, LIP_H, PLAT_R);
                    translate([0, 0, -e])
                        rrect(PLAT_X - 2*LIP_W, PLAT_Y - 2*LIP_W,
                              LIP_H + 2*e, max(PLAT_R - LIP_W, 1));
                }
        }

        // Bolt clearance holes — 4 total (2 per clamp position)
        for (sx = [-1, 1])
            for (cy = [-half_sp, half_sp])
                translate([sx * BOLT_CX, cy, -e])
                    cylinder(d = BOLT_D, h = PLAT_T + 2*e);

        // Strap slots — 3 rows between the clamp positions
        for (cy = [-40, 0, 40])
            for (sx = [-1, 1])
                translate([sx * 25 - SLOT_L/2, cy - SLOT_W/2, -e])
                    cube([SLOT_L, SLOT_W, PLAT_T + 2*e]);

        // Branding on top face
        translate([0, PLAT_Y/2 - 12, PLAT_T - BRAND_DEPTH])
            linear_extrude(height = BRAND_DEPTH + e)
                mirror([1, 0, 0])
                    text("AuPt Industries", size = BRAND_SIZE,
                         font = "Helvetica",
                         halign = "center", valign = "center");
    }
}


// =====================================================================
platform();
