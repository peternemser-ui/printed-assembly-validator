// =====================================================================
// ARRIS M900  -  Aerodynamic Tube Cap 26 mm — Cable  (rev 2)
// =====================================================================
// Same bullet-nose end cap as tube_cap_26.scad but with a central hole
// for routing cables through the cross-brace tube.
//
// Rev2: cable aperture enlarged from 10 mm to 21.5 mm to match the
// tube-coupler-26 through-bore (BORE_D), so the same cable bundle /
// connector that passes the coupler also passes this end cap.
//
// PRINT  Dome DOWN on bed (tip touching bed).  Layers widen gradually
//        — no overhangs, no supports.  5 mm brim for first-layer grip.
//        PETG 235/80, 0.24 mm layers, 3 perimeters, 35 % gyroid.
//
// COORDS  +Z = outward from tube end (dome tip direction).
//         Z = 0 at tube end face (plug/dome junction).
//
// AuPt Industries LLC - rev 2 - 2026-05-31
// =====================================================================


/* [Tube] */
TUBE_OD  = 26;          // tube outer diameter
TUBE_ID  = 24;          // tube inner diameter (bore)


/* [Plug] */
PLUG_CLR = 0.4;         // diametral clearance for snug fit
PLUG_L   = 18;          // insertion depth into tube bore
CHAMFER  = 1.0;         // lead-in chamfer on plug tip


/* [Dome] */
DOME_H   = 20;          // dome height (bullet nose profile)


/* [Cable hole] */
CABLE_D  = 21.5;        // cable pass-through diameter — matches tube-coupler-26 BORE_D



/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
PLUG_D = TUBE_ID - PLUG_CLR;       // 23.6


// =====================================================================
// CAP WITH CABLE HOLE
// =====================================================================
module tube_cap_cable() {
    difference() {
        union() {
            // Ellipsoidal dome: base = TUBE_OD, height = DOME_H
            intersection() {
                resize([TUBE_OD, TUBE_OD, DOME_H * 2])
                    sphere(d = TUBE_OD);
                cylinder(d = TUBE_OD + 1, h = DOME_H + 1);
            }

            // Plug — inserts into tube bore
            translate([0, 0, -PLUG_L])
                cylinder(d1 = PLUG_D - 2*CHAMFER, d2 = PLUG_D, h = CHAMFER);
            translate([0, 0, -PLUG_L + CHAMFER])
                cylinder(d = PLUG_D, h = PLUG_L - CHAMFER);
        }

        // Cable hole through entire part
        translate([0, 0, -PLUG_L - e])
            cylinder(d = CABLE_D, h = PLUG_L + DOME_H + 2*e);

    }
}


// =====================================================================
tube_cap_cable();
