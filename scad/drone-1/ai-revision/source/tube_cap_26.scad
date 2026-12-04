// =====================================================================
// ARRIS M900  -  Aerodynamic Tube Cap 26 mm  (rev 1)
// =====================================================================
// Streamlined end cap for the 26 mm OD / 24 mm ID round CF cross-brace
// tube.  A cylindrical plug inserts into the bore; an ellipsoidal dome
// sits flush with the tube OD and tapers to a smooth bullet nose.
//
// PRINT  Dome DOWN on bed (tip touching bed).  Layers widen gradually
//        — no overhangs, no supports.  5 mm brim for first-layer grip.
//        PETG 235/80, 0.24 mm layers, 3 perimeters, 35 % gyroid.
//
// COORDS  +Z = outward from tube end (dome tip direction).
//         Z = 0 at tube end face (plug/dome junction).
//
// AuPt Industries LLC - rev 1 - 2026-05-27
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



/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
PLUG_D = TUBE_ID - PLUG_CLR;       // 23.6


// =====================================================================
// CAP
// =====================================================================
module tube_cap() {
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

// =====================================================================
tube_cap();
