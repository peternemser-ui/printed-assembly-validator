// =====================================================================
// ARRIS M900 GRADIOMETER  -  Inline tube clamp connector  (rev 2)
// =====================================================================
// Joins two carbon-fibre tubes END-TO-END. The connector is an external
// split sleeve: both tube ends slip in from either side, butt against a
// central internal stop ring, and a clamp lug at each end squeezes the
// split closed onto the tube OD.  Covers the three round 3K tubes on this
// build:  26 mm cross-brace, 22 & 20 mm magnetometer sub-arms.
//
// rev 2 - LOCKED OPTIMAL DESIGNS (one per connector):
//   26 mm cross-brace ........ SOLID  - primary structure (whole payload
//                              hangs off the cross brace); a few extra
//                              grams is cheap insurance.
//   22 / 20 mm sub-arms ...... RIBBED - thin skin + full-OD longitudinal
//                              ribs (I-beam logic: material kept at max
//                              radius for bending) + hoop ring for clamp
//                              load. Mass sits at the end of a lever arm,
//                              so lightening here helps CG & resonance.
//   ASSUMPTION: clamp-only joints. If the tubes are ALSO epoxy-bonded the
//   bond carries the load and these could be lightened further (helix /
//   hex). Say the word and I'll drop a bonded-optimised variant.
//
// The lighter treatments from the rev 1 study (hex / helix / Voronoi) are
// retained behind the VARIANT override for experimentation; VARIANT = 0
// (default) auto-selects the locked optimal design for each size.
//
// MAGNETIC HYGIENE  Use ONLY non-ferrous clamp bolts (nylon / brass /
//        aluminium M4). NO steel / zinc-plated hardware - critical for
//        the 20 & 22 mm sub-arm couplers that sit near the fluxgate.
//
// PRINT  Axis VERTICAL (bore up): clean self-supporting bore, layers wrap
//        the hoop = best clamping. Lugs may want a touch of support.
//        TRADE-OFF: if the joint sees mostly bending, print axis-
//        HORIZONTAL (layers along the tube) for better bend strength, at
//        the cost of bore supports + slight ovality.
//        PETG 235/80, 0.24 mm layers, 3 perimeters, 30-40% gyroid.
//
// COORDS  +X drone right, +Y drone forward, +Z up. Split + lugs on +X.
//
// AuPt Industries LLC - rev 2 - 2026-06-29
// =====================================================================

/* [Output] */
// 0 = all three connectors, each in its optimal design, side by side
// 1 = single connector chosen by SIZE below
SHOW    = 0;            // [0:All three optimal, 1:Single]
SIZE    = 0;            // [0:26 mm, 1:22 mm, 2:20 mm]   (used when SHOW=1)
SPACING = 14;          // gap between parts in the "All" layout

/* [Variant override] */
// 0 = auto (locked optimal per size). Force a treatment for study only.
VARIANT = 0;           // [0:Auto, 1:Solid, 2:Ribbed, 3:Hex, 4:Helix, 5:Voronoi]

/* [Fit] */
BORE_CLEAR = 0.30;     // diametral slip clearance before clamping
WALL       = 4.0;      // solid baseline wall thickness
SKIN       = 1.6;      // thin inner skin for ribbed/helix variants
LINER      = 1.6;      // solid liner kept under Voronoi pockets
STOP_H     = 1.5;      // radial height of central tube-stop ring
STOP_W     = 4.0;      // axial width of stop ring

/* [Length] */
ENGAGE_F   = 1.7;      // tube engagement per side as multiple of tube OD
CENTER     = 9;        // solid mid band width (max bending moment)

/* [Clamp] */
SPLIT_W    = 1.6;      // longitudinal split gap
LUG_EXT    = 8.0;      // how far lugs stand off the OD
LUG_TH     = 6.0;      // lug ear thickness (Y)
BOLT_D     = 4.3;      // M4 clearance

/* [Lightening] */
RIB_N      = 6;        // longitudinal ribs (ribbed)
HEX_D      = 6.0;      // hex hole across-flats (hex)
HELIX_TW   = 120;      // helix twist over the part, deg (helix)
HELIX_N    = 6;        // helical ribs per family (helix)
RIB_T      = 2.2;      // rib / lattice / Voronoi-wall thickness
NV         = 14;       // Voronoi seed count (override only)
VSEED      = 42;       // Voronoi RNG seed (deterministic)

/* [Branding] */
BRAND_H      = 6.0;    // cap height of "AuPt" engraving
ENGRAVE      = 1.1;    // engrave depth
BRAND_MIRROR = false;  // per [[branding-mirror-rule]]: extrude faces the
                       // viewer here, so default NO mirror.

/* [Rendering] */
$fn = 96;
e   = 0.01;

// ---------- per-size derived geometry (functions of tube OD) ----------
TUBE_ODS = [26, 22, 20];
function f_bore(to)    = to + BORE_CLEAR;
function f_od(to)      = f_bore(to) + 2*WALL;
function f_skin_od(to) = f_bore(to) + 2*SKIN;
function f_len(to)     = 2 * ENGAGE_F * to;
function f_collar(to)  = max(9, 0.45*f_od(to));                       // clamp band
function f_win0(to)    = [f_collar(to),               f_len(to)/2 - CENTER/2];
function f_win1(to)    = [f_len(to)/2 + CENTER/2,     f_len(to) - f_collar(to)];
function f_rfloor(to)  = f_bore(to)/2 + LINER;                        // Voronoi floor
function optimal(to)   = (to >= 24) ? 1 : 2;   // big -> solid, sub-arms -> ribbed
function constrain(x,a,b) = max(a, min(b, x));

// ---------- helpers ----------
module rrect(w, l, h, r) {                 // house rounded-rect helper
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

module hollow(to, od, len) {               // open tube of given OD
    difference() {
        cylinder(d = od, h = len);
        translate([0,0,-e]) cylinder(d = f_bore(to), h = len + 2*e);
    }
}

module zclip(to, z0, z1) {                 // keep only z in [z0,z1]
    intersection() {
        children();
        translate([0,0,z0]) cylinder(d = f_od(to)*3, h = z1 - z0);
    }
}

module windows_only(to) {                  // keep only the two lighten windows
    w0 = f_win0(to); w1 = f_win1(to); OD = f_od(to);
    intersection() {
        children();
        union() {
            translate([0,0,w0[0]]) cylinder(d = OD*3, h = w0[1]-w0[0]);
            translate([0,0,w1[0]]) cylinder(d = OD*3, h = w1[1]-w1[0]);
        }
    }
}

// =====================================================================
// COMMON STRUCTURE
// =====================================================================
module solid_zones(to) {                   // collars + centre band, always solid
    L = f_len(to); C = f_collar(to); OD = f_od(to);
    zclip(to, 0,            C)               hollow(to, OD, L);
    zclip(to, L-C,          L)               hollow(to, OD, L);
    zclip(to, L/2-CENTER/2, L/2+CENTER/2)    hollow(to, OD, L);
}

module stop_ring(to) {                     // central inward shoulder both tubes butt on
    L = f_len(to); B = f_bore(to);
    translate([0,0, L/2 - STOP_W/2])
    difference() {
        cylinder(d = B, h = STOP_W);
        translate([0,0,-e]) cylinder(d = B - 2*STOP_H, h = STOP_W + 2*e);
    }
}

module lugs(to) {                          // clamp ears at each collar
    L = f_len(to); C = f_collar(to); OD = f_od(to);
    for (zc = [C/2, L - C/2])
        for (sy = [-1, 1])
            translate([OD/2 - 1, sy*(SPLIT_W/2 + LUG_TH/2), zc - C/2])
                cube([LUG_EXT + 1, LUG_TH, C]);
}

module bolt_holes(to) {                    // M4 cross-holes through the lug pairs
    L = f_len(to); C = f_collar(to); OD = f_od(to);
    for (zc = [C/2, L - C/2])
        translate([OD/2 + LUG_EXT/2, -(SPLIT_W/2 + LUG_TH + 2), zc])
            rotate([-90,0,0])
                cylinder(d = BOLT_D, h = 2*(SPLIT_W/2 + LUG_TH + 2));
}

module split_slot(to) {                    // full-length split on +X
    L = f_len(to); OD = f_od(to);
    translate([0, -SPLIT_W/2, -e])
        cube([OD/2 + LUG_EXT + 2, SPLIT_W, L + 2*e]);
}

module branding(to) {                      // "AuPt" engraved on -X centre band
    L = f_len(to); OD = f_od(to);
    translate([0,0, L/2])
    rotate([0,0,180])                      // -X face (opposite lugs)
    translate([OD/2 - ENGRAVE, 0, 0])
    rotate([90,0,90])
    mirror(BRAND_MIRROR ? [1,0,0] : [0,0,0])
        linear_extrude(height = ENGRAVE + 1)
            text("AuPt", size = BRAND_H, halign = "center", valign = "center",
                 font = "Liberation Sans:style=Bold");
}

// =====================================================================
// WALL TREATMENTS  (mid-span windows only)
// =====================================================================
module v_solid(to) {
    windows_only(to) hollow(to, f_od(to), f_len(to));
}

module v_ribbed(to) {
    L = f_len(to); OD = f_od(to); SK = f_skin_od(to);
    w0 = f_win0(to); w1 = f_win1(to);
    windows_only(to) hollow(to, SK, L);                  // thin skin
    for (a = [0 : RIB_N-1])                              // longitudinal ribs
        rotate([0,0, a*360/RIB_N])
            windows_only(to)
                translate([(SK/2 + OD/2)/2, 0, L/2])
                    cube([OD/2 - SK/2, RIB_T, L], center = true);
    for (zc = [(w0[0]+w0[1])/2, (w1[0]+w1[1])/2])         // hoop ring per window
        translate([0,0, zc])
            difference() {
                cylinder(d = OD, h = RIB_T, center = true);
                translate([0,0,-RIB_T]) cylinder(d = SK, h = 2*RIB_T);
            }
}

module v_hex(to) {
    difference() {
        windows_only(to) hollow(to, f_od(to), f_len(to));
        windows_only(to) hex_holes(to);
    }
}
module hex_holes(to) {
    L = f_len(to); C = f_collar(to); B = f_bore(to);
    for (row = [0 : 5])
        for (a = [0 : 9]) {
            ang = a*36 + (row % 2 ? 18 : 0);
            zz  = C + 4 + row*((L - 2*C - 8)/5);
            rotate([0,0, ang])
                translate([B/2 - 1, 0, zz])
                    rotate([0,90,0])
                        cylinder(d = HEX_D, h = WALL + 2, $fn = 6);
        }
}

module v_helix(to) {
    windows_only(to) hollow(to, f_skin_od(to), f_len(to));
    windows_only(to) helix_family(to, +1);
    windows_only(to) helix_family(to, -1);
}
module helix_family(to, dir) {
    L = f_len(to); OD = f_od(to); SK = f_skin_od(to);
    linear_extrude(height = L, twist = dir*HELIX_TW, convexity = 10)
        for (a = [0 : HELIX_N-1])
            rotate(a*360/HELIX_N)
                translate([(SK/2 + OD/2)/2, 0])
                    square([OD/2 - SK/2, RIB_T], center = true);
}

// ----- Voronoi (override only) -----------------------------------------------
// CLOSED CELLS ONLY: pockets cut from the floor radius outward (liner never
// breached), inset half-space cells (rib walls between neighbours), clipped to
// the windows so collars/centre band close every boundary cell. No open cells.
function vseeds(to) =
    let (L = f_len(to), C = f_collar(to), R = f_rfloor(to),
         th = rands(0, 360, NV, VSEED),
         zz = rands(C + 3, L - C - 3, NV, VSEED + 7))
    [ for (k = [0:NV-1]) [ R*cos(th[k]), R*sin(th[k]), zz[k] ] ];

module orient_z(u) {                       // rotate local +Z onto unit vector u
    ax = cross([0,0,1], u);
    if (norm(ax) < 1e-9) {
        if (u[2] >= 0) children(); else rotate([180,0,0]) children();
    } else {
        rotate(a = acos(constrain(u[2], -1, 1)), v = ax) children();
    }
}
module keep_side(to, i, j) {               // half-space nearer seed i (inset)
    s = vseeds(to); d = s[j] - s[i]; u = d / norm(d);
    pp = (s[i] + s[j])/2 - u*(RIB_T/2); big = 4*f_len(to);
    translate(pp) orient_z(u)
        translate([0,0,-big/2]) cube([big, big, big], center = true);
}
module vcell(to, i) {
    intersection() { for (j = [0:NV-1]) if (j != i) keep_side(to, i, j); }
}
module shell_band(to) {
    L = f_len(to); R = f_rfloor(to);
    difference() {
        cylinder(d = f_od(to) + 4, h = L);
        translate([0,0,-e]) cylinder(d = 2*R, h = L + 2*e);
    }
}
module voronoi_pockets(to) {
    windows_only(to)
        intersection() {
            union() { for (i = [0:NV-1]) vcell(to, i); }
            shell_band(to);
        }
}

// =====================================================================
// ASSEMBLY
// =====================================================================
module connector(to, v) {
    vv = (v == 0) ? optimal(to) : v;
    difference() {
        union() {
            solid_zones(to);
            stop_ring(to);
            if      (vv == 1) v_solid(to);
            else if (vv == 2) v_ribbed(to);
            else if (vv == 3) v_hex(to);
            else if (vv == 4) v_helix(to);
            else if (vv == 5) v_solid(to);     // solid windows, carved below
            lugs(to);
        }
        if (vv == 5) voronoi_pockets(to);
        split_slot(to);
        bolt_holes(to);
        branding(to);
    }
}

if (SHOW == 0)
    for (i = [0:2])
        translate([i*(f_od(26) + SPACING), 0, 0]) connector(TUBE_ODS[i], 0);
else
    connector(TUBE_ODS[SIZE], VARIANT);
