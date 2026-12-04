// =====================================================================
// ARRIS M900  -  Data-Platform Tray  (rev 1-AI)
// =====================================================================
// AI-OPTIMIZED weight-reduced version.  Flat tray with raised lip
// spanning two data-platform tube clamps bolted 120 mm apart on the
// 26 mm OD cross-brace CF tube.
//
// AI CHANGES vs rev 1:
//   Plate thickness      4 → 3 mm
//   Lip height           6 → 5 mm
//   Lip wall             2.5 → 2.0 mm
//   Added 5 lightening holes along plate centreline
//   Est. mass saving:  ~30 %
//
// FASTENERS  Shared with clamps — no additional hardware.
//            Bolt holes at X = +/-22, Y = +/-60.
//            MAGNETIC HYGIENE — NO STEEL, NO ZINC-PLATED HARDWARE.
//
// PRINT  Lip face DOWN on bed (flipped).  No supports.  5 mm brim.
//        PETG 235/80, 0.24 mm layers, 3 perimeters, 35 % gyroid.
//
// COORDS  +X drone right, +Y drone forward (along tube), +Z up.
//         Z = 0 at tray bottom face.
//
// Peter Freedman / AuPt Industries - rev 1-AI - 2026-05-27
// =====================================================================


/* [Platform tray] */
PLAT_X  = 80;
PLAT_Y  = 160;
PLAT_T  = 3.0;          // AI: 4→3
PLAT_R  = 5.0;
LIP_H   = 5;            // AI: 6→5
LIP_W   = 2.0;          // AI: 2.5→2.0


/* [Bolt holes — must match data-platform-clamp.scad] */
BOLT_CX       = 22;
BOLT_D        = 4.5;
CLAMP_SPACING = 120;


/* [Strap slots] */
SLOT_W = 4;
SLOT_L = 20;


/* [Lightening holes] */
LIGHT_D = 12;           // AI: centreline lightening holes


/* [Branding] */
BRAND_SIZE  = 6;
BRAND_DEPTH = 1.0;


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

        for (sx = [-1, 1])
            for (cy = [-half_sp, half_sp])
                translate([sx * BOLT_CX, cy, -e])
                    cylinder(d = BOLT_D, h = PLAT_T + 2*e);

        for (cy = [-40, 0, 40])
            for (sx = [-1, 1])
                translate([sx * 25 - SLOT_L/2, cy - SLOT_W/2, -e])
                    cube([SLOT_L, SLOT_W, PLAT_T + 2*e]);

        // AI: lightening holes along centreline — clear of bolts and slots
        for (gy = [-40, -20, 0, 20, 40])
            translate([0, gy, -e])
                cylinder(d = LIGHT_D, h = PLAT_T + 2*e);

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
