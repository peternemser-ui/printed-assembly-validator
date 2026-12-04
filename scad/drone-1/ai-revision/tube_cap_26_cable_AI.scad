// =====================================================================
// ARRIS M900  -  Aerodynamic Tube Cap 26 mm — Cable  (rev 1-AI)
// =====================================================================
// AI-OPTIMIZED weight-reduced version.  Same bullet-nose end cap as
// tube_cap_26_AI.scad but with a central cable pass-through hole.
//
// AI CHANGES vs rev 1:
//   Plug length        18 → 14 mm
//   Dome height        20 → 16 mm
//   Added 4 drain holes near dome base
//   Est. mass saving:  ~22 %
//
// PRINT  Dome DOWN on bed (tip touching bed).  No supports.  5 mm brim.
//        PETG 235/80, 0.24 mm layers, 3 perimeters, 35 % gyroid.
//
// COORDS  +Z = outward from tube end (dome tip direction).
//         Z = 0 at tube end face (plug/dome junction).
//
// Peter Freedman / AuPt Industries - rev 1-AI - 2026-05-27
// =====================================================================


/* [Tube] */
TUBE_OD  = 26;          // DO NOT CHANGE
TUBE_ID  = 24;          // DO NOT CHANGE


/* [Plug] */
PLUG_CLR = 0.4;
PLUG_L   = 14;          // AI: 18→14
CHAMFER  = 1.0;


/* [Dome] */
DOME_H   = 16;          // AI: 20→16


/* [Cable hole] */
CABLE_D  = 10;


/* [Drain holes] */
DRAIN_D     = 3.0;
DRAIN_COUNT = 4;
DRAIN_Z     = 2.0;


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
            intersection() {
                resize([TUBE_OD, TUBE_OD, DOME_H * 2])
                    sphere(d = TUBE_OD);
                cylinder(d = TUBE_OD + 1, h = DOME_H + 1);
            }

            translate([0, 0, -PLUG_L])
                cylinder(d1 = PLUG_D - 2*CHAMFER, d2 = PLUG_D, h = CHAMFER);
            translate([0, 0, -PLUG_L + CHAMFER])
                cylinder(d = PLUG_D, h = PLUG_L - CHAMFER);
        }

        translate([0, 0, -PLUG_L - e])
            cylinder(d = CABLE_D, h = PLUG_L + DOME_H + 2*e);

        for (i = [0 : DRAIN_COUNT - 1])
            rotate([0, 0, i * (360 / DRAIN_COUNT) + 45])
                translate([TUBE_OD/2 - 1, 0, DRAIN_Z])
                    rotate([0, 90, 0])
                        cylinder(d = DRAIN_D, h = 4);
    }
}


// =====================================================================
tube_cap_cable();
