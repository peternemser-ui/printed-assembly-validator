// =====================================================================
// AuPt Industries  -  Pattern Showcase  (Voronoi / Aerospace Variants)
// =====================================================================
// Five candidate cutout patterns for the magnetometer mount's side
// ribs.  Each is rendered on a 200 x 4 x 30 mm flat panel (the same
// outer-face footprint the rib will actually present), stacked along
// +Y so you can compare them side-by-side in the OpenSCAD preview.
//
//   A  Hex Honeycomb        — classic Nomex pattern, uniform cells.
//   B  Elongated Hex        — hex cells stretched 1.6x along the load
//                             axis (anisotropic stress flow look).
//   C  Irregular Voronoi    — random positions, random sizes, mixed
//                             5/6/7-sided polygons.  Most organic.
//   D  Isogrid Truss        — equilateral-triangle tessellation,
//                             standard rocket / pressure-vessel lattice.
//   E  Gradient Voronoi     — cell size grows from X=0 (root, more
//                             material) to X=PANEL_L (tip, less
//                             material).  Topology-optimised look.
//
// COORDS  +X = panel length (= rib's X axis when ported)
//         +Y = stacking direction across panels
//         +Z = panel height (= rib's vertical axis)
//
// Once chosen, the corresponding variant_<X>() module is what
// gets ported into magnetometer_mount.scad as voronoi_cutouts().
//
// AuPt Industries LLC - 2026-05-23
// =====================================================================


/* [Output] */
SHOW = "all";          // "all" | "A" | "B" | "C" | "D" | "E"


/* [Panel] */
PANEL_L = 200;
PANEL_H = 30;
PANEL_T = 4;
GAP     = 14;          // Y gap between stacked panels


/* [Rendering] */
$fn = 96;
e   = 0.01;


// =====================================================================
// Helpers
// =====================================================================
module solid_panel() {
    translate([0, -PANEL_T/2, 0])
        cube([PANEL_L, PANEL_T, PANEL_H]);
}

// Drop-in hex prism cutout (axis along Y, pointy-top in XZ).
module hex_cut(x, z, r) {
    translate([x, 0, z])
        rotate([90, 0, 0])
            rotate([0, 0, 90])
                cylinder(r = r, h = PANEL_T + 2*e,
                         center = true, $fn = 6);
}


// =====================================================================
// VARIANT A — Regular Hex Honeycomb
// =====================================================================
module variant_A_honeycomb() {
    HEX_R  = 3.5;
    SP_X   = 10;
    SP_Z   = 8.66;
    Z_BASE = 5.5;
    COLS   = 21;
    ROWS   = 3;
    difference() {
        solid_panel();
        for (col = [0 : COLS - 1])
            for (row = [0 : ROWS - 1]) {
                x = SP_X/2 + col * SP_X
                    + (row % 2 == 1 ? SP_X/2 : 0);
                z = Z_BASE + row * SP_Z;
                hex_cut(x, z, HEX_R);
            }
    }
}


// =====================================================================
// VARIANT B — Elongated Hex (stretched along X)
// =====================================================================
module variant_B_elongated() {
    HEX_R   = 4;
    STRETCH = 1.6;
    SP_X    = 14;
    SP_Z    = 10;
    Z_BASE  = 6;
    COLS    = 15;
    ROWS    = 3;
    difference() {
        solid_panel();
        for (col = [0 : COLS - 1])
            for (row = [0 : ROWS - 1]) {
                x = SP_X/2 + col * SP_X
                    + (row % 2 == 1 ? SP_X/2 : 0);
                z = Z_BASE + row * SP_Z;
                translate([x, 0, z])
                    rotate([90, 0, 0])
                        linear_extrude(height = PANEL_T + 2*e,
                                       center = true)
                            scale([STRETCH, 1])
                                rotate([0, 0, 90])
                                    circle(r = HEX_R, $fn = 6);
            }
    }
}


// =====================================================================
// VARIANT C — Irregular Voronoi (random seed cloud, polygons 5–7 sides)
// =====================================================================
module variant_C_irregular() {
    SEED_COUNT = 38;
    XS    = rands(8,  PANEL_L - 8, SEED_COUNT, 41);
    ZS    = rands(5,  PANEL_H - 5, SEED_COUNT, 43);
    RS    = rands(2.8, 4.8, SEED_COUNT, 47);
    SIDES = rands(0,  2.99, SEED_COUNT, 51);  // floor + 5 → 5, 6, or 7
    ROTS  = rands(0,  60,   SEED_COUNT, 53);

    difference() {
        solid_panel();
        for (i = [0 : SEED_COUNT - 1])
            translate([XS[i], 0, ZS[i]])
                rotate([90, 0, 0])
                    rotate([0, 0, ROTS[i]])
                        cylinder(r = RS[i],
                                 h = PANEL_T + 2*e,
                                 center = true,
                                 $fn = floor(5 + SIDES[i]));
    }
}


// =====================================================================
// VARIANT D — Isogrid Triangular Truss
// =====================================================================
module variant_D_isogrid() {
    TRI_R  = 4.5;        // triangle circumradius
    SP_X   = 8;          // horizontal spacing (= triangle side ~ R*sqrt(3))
    SP_Z   = 6.9;        // vertical row spacing
    Z_BASE = 5;
    COLS   = 26;
    ROWS   = 4;
    difference() {
        solid_panel();
        // Up-pointing triangles
        for (col = [0 : COLS - 1])
            for (row = [0 : ROWS - 1]) {
                x = col * SP_X + (row % 2 == 1 ? SP_X/2 : 0);
                z = Z_BASE + row * SP_Z;
                translate([x, 0, z])
                    rotate([90, 0, 0])
                        rotate([0, 0, 90])
                            cylinder(r = TRI_R,
                                     h = PANEL_T + 2*e,
                                     center = true, $fn = 3);
            }
        // Down-pointing triangles, offset to interlock
        for (col = [0 : COLS - 1])
            for (row = [0 : ROWS - 1]) {
                x = col * SP_X + SP_X/2
                    + (row % 2 == 1 ? SP_X/2 : 0);
                z = Z_BASE + row * SP_Z + SP_Z/2;
                translate([x, 0, z])
                    rotate([90, 0, 0])
                        rotate([0, 0, -90])
                            cylinder(r = TRI_R,
                                     h = PANEL_T + 2*e,
                                     center = true, $fn = 3);
            }
    }
}


// =====================================================================
// VARIANT E — Gradient Voronoi (cells grow toward the tip)
// =====================================================================
// Cell radius scales linearly with X position — small cells at X=0
// (high-moment root, more material left between veins) growing to
// large cells at X=PANEL_L (low-moment tip, less material).  Mimics
// the output of a topology-optimised cantilever.
module variant_E_gradient() {
    R_MIN  = 2.4;
    R_MAX  = 4.6;
    SP_X   = 11;
    SP_Z   = 9.5;
    Z_BASE = 5.5;
    COLS   = 19;
    ROWS   = 3;
    difference() {
        solid_panel();
        for (col = [0 : COLS - 1])
            for (row = [0 : ROWS - 1]) {
                x = SP_X/2 + col * SP_X
                    + (row % 2 == 1 ? SP_X/2 : 0);
                z = Z_BASE + row * SP_Z;
                t = x / PANEL_L;            // 0 at root → 1 at tip
                r = R_MIN + t * (R_MAX - R_MIN);
                translate([x, 0, z])
                    rotate([90, 0, 0])
                        rotate([0, 0, 90])
                            cylinder(r = r,
                                     h = PANEL_T + 2*e,
                                     center = true, $fn = 6);
            }
    }
}


// =====================================================================
// LABELS  (3D text in the XY plane, sitting at -X of each panel)
// =====================================================================
module label(s) {
    translate([-95, 0, 1])
        linear_extrude(height = 1)
            text(s, size = 5.5, font = "Helvetica",
                 halign = "left", valign = "center");
}


// =====================================================================
// RENDER
// =====================================================================
LABELS = [
    "A: Hex Honeycomb (Nomex-style)",
    "B: Elongated Hex (stretched 1.6x)",
    "C: Irregular Voronoi (5/6/7-sided)",
    "D: Isogrid Triangular Truss",
    "E: Gradient Voronoi (root-to-tip)",
];

module render_one(idx) {
    translate([0, idx * (PANEL_T + GAP), 0]) {
        if      (idx == 0) variant_A_honeycomb();
        else if (idx == 1) variant_B_elongated();
        else if (idx == 2) variant_C_irregular();
        else if (idx == 3) variant_D_isogrid();
        else if (idx == 4) variant_E_gradient();
        label(LABELS[idx]);
    }
}

if (SHOW == "all")
    for (i = [0 : 4]) render_one(i);
else if (SHOW == "A") render_one(0);
else if (SHOW == "B") render_one(1);
else if (SHOW == "C") render_one(2);
else if (SHOW == "D") render_one(3);
else if (SHOW == "E") render_one(4);
