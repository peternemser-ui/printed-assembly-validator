// =====================================================================
// ARRIS M900  -  Battery Strap Anchor Plate  (rev 4)
//               Companion to battery_cradle.scad rev 10
// =====================================================================
// Glues to the underside of the Tattu battery (face away from drone)
// and spans BOTH 7/8" (22.225 mm) nylon webbing straps in one piece.
// Two parallel raised tunnels at +/-47.24 mm match the cradle's
// strap-slot pairs at Y = +/-47.24.  Each tunnel is 24 x 4 mm so the
// strap passes through and slides freely for tensioning.
//
//                       (installed orientation, looking along +Y)
//
//      +----------------------------------------------+ <- bridge ceiling
//      |                                              |    (visible below)
//      | wall | tunnel | wall ... | tunnel | wall     |  <- 4 mm clearance
//      |______|        |__________|        |______    |     under each
//      ============== battery underside ==============      strap
//
//      Two straps travel through the tunnels along +Y, free to slide.
//      Side walls + the bar between tunnels glue to the battery; the
//      battery itself closes the top of each tunnel.
//
// PRINT ORIENTATION
//   Print with the BRIDGE CEILING on the bed (Z=0 down, glue face Z=6
//   up).  The two tunnel openings face UP at Z=6, no bridging needed.
//   After printing, apply the (already-up) glue face directly to the
//   battery's underside; the bridge ceiling face ends up facing the
//   floor.  No flip required.
//
// PRINT  Lay flat, no supports, 3 mm brim.
//        PETG 235/80, 0.24 mm layers, 3 perimeters, 30 % gyroid.
//
// COORDS  Z = 0 is the bridge ceiling outer face (visible from below
//         after install).  Z = PLATE_H is the glue face (against
//         battery).  +Y is strap travel direction (= cradle's X axis).
//         X separates the two tunnels (= cradle's Y axis).
//
// AuPt Industries LLC - rev 3 - 2026-04-26
// =====================================================================


/* [Plate] */
PLATE_L = 50;          // along strap direction (Y)
PLATE_W = 130;         // across straps (X) - spans both tunnels + margin
PLATE_H = 6;           // total height (= ceiling + tunnel)
PLATE_R = 3;           // outer corner radius


/* [Strap tunnels (two 7/8" nylon webbing straps)] */
TUNNEL_W      = 24;    // X dim per tunnel - strap width 22.225 + slop
TUNNEL_H      = 4;     // Z dim - clearance for strap thickness + slide
TUNNEL_X_HALF = 47.24; // tunnel centre X (matches cradle's STRAP_Y_HALF)


/* [Branding - single large mark centred between the two tunnels] */
BRAND_TEXT  = "AuPt Industries";
BRAND_FONT  = "Helvetica";
BRAND_SIZE  = 6;       // cap height (mm) - fits in the ~70 mm gap
BRAND_DEPTH = 1.0;     // recess depth into the 2 mm bridge ceiling


/* [Rendering] */
$fn = 96;
e = 0.01;


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}


// =====================================================================
// STRAP PLATE
// =====================================================================
module strap_plate() {
    difference() {
        rrect(PLATE_W, PLATE_L, PLATE_H, PLATE_R);

        // Two tunnels at X = +/-TUNNEL_X_HALF, running along Y, open at
        // both Y ends and at +Z (top of print = glue face = battery).
        for (sx = [-1, 1])
            translate([sx*TUNNEL_X_HALF - TUNNEL_W/2,
                       -PLATE_L/2 - e,
                       PLATE_H - TUNNEL_H])
                cube([TUNNEL_W, PLATE_L + 2*e, TUNNEL_H + e]);

        // Brand recessed into the bridge ceiling outer face (Z=0,
        // visible from below the drone after install).  Single large
        // mark centred between the two tunnels.  Mirror X so it reads
        // correctly when viewed from below.
        translate([0, 0, -e])
            linear_extrude(height = BRAND_DEPTH + e)
                mirror([1, 0, 0])
                    text(BRAND_TEXT, size = BRAND_SIZE, font = BRAND_FONT,
                         halign = "center", valign = "center");
    }
}


strap_plate();
