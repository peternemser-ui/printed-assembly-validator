// =====================================================================
// ARRIS M900  -  Aerodynamic Tube Cap 22 mm  (rev 1-AI)
// =====================================================================
// Streamlined end cap for the 22 mm OD / 20 mm ID round CF tube
// (magnetometer sub-arm / 22 mm payload tube).  Cylindrical plug
// inserts into the 20 mm bore; ellipsoidal dome tapers to a bullet
// nose and blends flush with the 22 mm outer wall.
//
// Scaled down from tube_cap_26_AI.scad (cross-brace cap):
//   TUBE_OD  26 → 22
//   TUBE_ID  24 → 20
//   Plug L   14 → 11 mm
//   Dome H   16 → 14 mm
//   Drains    4 → 3  (smaller tube circumference)
//
// PRINT  Dome DOWN on bed (tip touching bed).  No supports.  5 mm brim.
//        PETG 235/80, 0.24 mm layers, 3 perimeters, 35 % gyroid.
//
// COORDS  +Z = outward from tube end (dome tip direction).
//         Z = 0 at tube end face (plug/dome junction).
//
// Peter Freedman / AuPt Industries - rev 1-AI - 2026-06-26
// =====================================================================


/* [Tube] */
TUBE_OD  = 22;          // DO NOT CHANGE
TUBE_ID  = 20;          // DO NOT CHANGE


/* [Plug] */
PLUG_CLR = 0.4;         // diametral clearance for press/glue fit in bore
PLUG_L   = 11;          // insertion depth into tube
CHAMFER  = 1.0;         // lead-in chamfer so plug starts into bore easily


/* [Dome] */
DOME_H   = 14;          // dome height — tighter = lower drag, blunter = stronger


/* [Drain holes] */
DRAIN_D     = 2.5;      // weep holes so condensation can't pool in the tube
DRAIN_COUNT = 3;
DRAIN_Z     = 2.0;      // centre height above dome base


/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
PLUG_D = TUBE_ID - PLUG_CLR;       // 19.6


// =====================================================================
// CAP
// =====================================================================
module tube_cap() {
    difference() {
        union() {
            // ellipsoidal dome, clipped to a clean base ring at the tube OD
            intersection() {
                resize([TUBE_OD, TUBE_OD, DOME_H * 2])
                    sphere(d = TUBE_OD);
                cylinder(d = TUBE_OD + 1, h = DOME_H + 1);
            }

            // plug: chamfered lead-in, then full-diameter body down the bore
            translate([0, 0, -PLUG_L])
                cylinder(d1 = PLUG_D - 2*CHAMFER, d2 = PLUG_D, h = CHAMFER);
            translate([0, 0, -PLUG_L + CHAMFER])
                cylinder(d = PLUG_D, h = PLUG_L - CHAMFER);
        }

        // radial weep holes just above the tube end face
        for (i = [0 : DRAIN_COUNT - 1])
            rotate([0, 0, i * (360 / DRAIN_COUNT)])
                translate([TUBE_OD/2 - 1, 0, DRAIN_Z])
                    rotate([0, 90, 0])
                        cylinder(d = DRAIN_D, h = 4);
    }
}


// =====================================================================
tube_cap();
