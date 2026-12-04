// =====================================================================
// ARRIS M900  -  Fluxgate Magnetometer Mount  (rev 15)
// =====================================================================
// Mounts the 146 x 32 x 32 mm fluxgate to the END of its own
// ROUND carbon-fiber sub-arm:  20 mm ID  x  22 mm OD  x  330 mm long.
//
//   PLUG      5" (127 mm) HOLLOW cylindrical tongue (19.6 mm OD)
//             that slides INTO the tube's 20 mm bore (~0.2 mm radial
//             slop).  Centre bore PLUG_BORE_D = 8 mm so the sensor's
//             cable passes through.
//   COLLAR    (rev 14) Outer socket that wraps around the OUTSIDE
//             of the tube for the last COLLAR_LEN (25 mm).  ID =
//             22.4 (tube OD + 0.4 clearance), OD = BUTT_OD = 28.
//             Chamfered entry bore for easy tube insertion.  Creates
//             a double-walled joint: plug inside + collar outside.
//   BUTT      Constant-OD cylinder of BUTT_OD = 28 mm.  Continues
//             the collar OD forward past the shoulder, solid (no
//             tube inside).  Tube (22 mm OD) butts against the
//             internal shoulder wall between the plug and the butt.
//   BLEND     Short hull (CRADLE_BLEND_LEN long) blending the butt
//             cylinder to the cradle plate's rectangular section.
//             BUTT + BLEND together span SHOULDER_T = 1.5".
//             The whole butt section is truncated at Z = 0 so it
//             sits flat on the cradle plate's bottom plane — flat
//             bottom for printing, no conflict with the sensor.
//   ACCESS    (rev 15) Angled 10 mm bore from the plug bore exit
//             upward through the butt section, sloped toward the
//             sensor (+X) by CABLE_SLOPE_OFFSET (25 mm default).
//             Cable bends ~45° instead of 90°.  A short vertical
//             segment below the bore keeps the through-hole for
//             clean printing.
//   CRADLE    160 x 40 x 5 mm plate; sensor bolts up with 2 x M4
//             brass into its underside.
//   RIBS      True Voronoi tessellation (28 cells, scipy-generated)
//             framed on TOP/BOTTOM and the BUTT face; cells break
//             through the TIP face only via END_EXTEND.  RIB_TIP_H
//             raised to 10 mm so the tip aperture survives VEIN_SHRINK.
//
// FASTENERS  2 x M4 BRASS pan / button head (M4 x 12).  Non-ferrous.
//
// RETENTION  Plug is a slip fit, ~0.2 mm radial clearance.  Glue
//            (CA / epoxy) once the gradiometer baseline is final.
//
// PRINT  Lay flat — cradle plate bottom on the bed (Z = 0).  The
//        cylindrical plug is tangent to the bed (single line of
//        contact), so a 6-10 mm brim along the plug is essential.
//        4 perimeters minimum.  The annular plug wall at the
//        chamfered tip is ~1.8 mm thick (PLUG_CHAMFER=4 with
//        PLUG_BORE_D=8) so 4 perimeters at 0.45 mm width is
//        non-negotiable.  PETG 220-225 / 70, 0.24 mm layers.
//        Total length ~325 mm — long-bed printer required.
//
// COORDS  +X = along the tube / sub-arm.  Plug tip at X = 0; cradle
//              outer edge at X = TOTAL_LEN.
//         +Y = perpendicular (across width when laid flat for print).
//         +Z = up; Z = 0 is the build plate.
//
// rev 2:  switched from clamp-on cross-brace to plug-on sub-arm.
// rev 3:  lengthened the taper from 10 → 40 mm.
// rev 4:  rectangular plug → cylindrical; added solid rib ribs.
// rev 5:  ribs converted to regular hex honeycomb cutouts.
// rev 6:  gradient hex (cell radius grows root-to-tip).
// rev 7:  switched to TRUE Voronoi tessellation (scipy + Lloyd's).
// rev 8:  added FRAME_MARGIN intersection — closes the rib's edges.
// rev 9:  hollow plug + 1" tube socket + cable access.
// rev 10: removed the tube socket.  Tube now BUTTS against the mount
//         (no socket).  PLUG_LEN dropped 200→127 (5"), taper
//         SHOULDER_T 40→38.1 (1.5").  Added BUTT_FACE_D for the
//         visible rim where the tube butts.  Brand moved to
//         X = 190 to stay clear of the new bolt positions.
// rev 11: butt redesigned per user reference image.  Smooth taper
//         replaced with a STEPPED cylinder: plug (19.6 OD) → smooth
//         conical fillet (FILLET_LEN) → constant-OD butt cylinder
//         (BUTT_OD = 25) → short blend (CRADLE_BLEND_LEN) → cradle
//         plate.  Whole butt section truncated at Z = 0 so it sits
//         flat on the cradle plate's bottom plane — flat bottom for
//         printing, no Z conflict with the sensor underneath.
// rev 12: opened the X-ends — Voronoi cells at X=0 / X=200 panel
//         edges get pushed outward by END_EXTEND so the cut
//         breaks through the rib's short faces.  Custom RIB_MASK
//         keeps the top slope and bottom edge framed.
// rev 13: closed the BUTT-end cap (kept it framed for torsion
//         load path); only the TIP face stays open.  Raised
//         RIB_TIP_H 5 → 10 mm so tip-cell offset math survives.
// rev 14: added COLLAR — outer tube socket that wraps around the
//         tube exterior for COLLAR_LEN = 45 mm.  Provides an
//         integrated double-walled joint (plug inside + collar
//         outside).  Removed fillet cone (collar provides OD
//         continuity at the shoulder).  BUTT_OD raised 25 → 28
//         to match collar OD.  Opened butt-end Voronoi cells
//         (both _ext_v and RIB_MASK) so the rib pattern blends
//         visually into the collar/tube and cable-access hole.
// rev 15: angled cable access — bore tilted toward sensor (+X)
//         so the cable exits at ~45° instead of a vertical 90°
//         turn.  CABLE_SLOPE_OFFSET = 25 mm default.  Vertical
//         segment kept below the bore for clean through-cut.
//
// AuPt Industries LLC - rev 15 - 2026-05-26
// =====================================================================


/* [Output] */
PART = "mount";              // "mount" | "preview"


/* [Fluxgate sensor] */
SENSOR_L           = 146;
SENSOR_W           = 32;
SENSOR_H           = 32;
SENSOR_HOLE_DX     = 50;
SENSOR_HOLE_OFFSET = 25;
SENSOR_BOLT_D      = 4.5;
SENSOR_BOLT_HEAD_D = 8.0;
SENSOR_BOLT_HEAD_H = 3.0;


/* [Sub-arm carbon fiber tube - ROUND 20 ID / 22 OD] */
TUBE_OD     = 22;
TUBE_ID     = 20;
PLUG_FIT    = 0.4;


/* [Plug (cylindrical insert)] */
PLUG_LEN     = 127;          // rev 10: 5" insertion depth into tube
PLUG_CHAMFER = 3;            // reduced from 4 to keep 1.8 mm tip wall
PLUG_BORE_D  = 10;           // cable bore through the plug (was 8)


/* [Collar — outer tube socket (rev 14)] */
COLLAR_LEN        = 45;      // how far the collar wraps back along the tube
COLLAR_CHAMFER    = 4;       // entry bore chamfer for easy tube insertion

/* [Butt section] */
SHOULDER_T        = 38.1;    // 1.5" total: BUTT + BLEND
BUTT_OD           = 28;      // OD of the butt cylinder AND collar
                             // (matched for flush transition at the
                             // shoulder).  Larger than TUBE_OD (22)
                             // by 6 mm = 3 mm visible rim.
CRADLE_BLEND_LEN  = 8;       // hull length (butt → cradle plate)
// derived: BUTT_BODY_LEN = SHOULDER_T − CRADLE_BLEND_LEN
//                        = 38.1 − 8 = 30.1 mm


/* [Cable access (rev 10, angled rev 15)] */
CABLE_ACCESS_D      = 10;    // access hole diameter
CABLE_ACCESS_OVER   = 15;    // extra height above butt top for
                             // clean cut-through
CABLE_SLOPE_OFFSET  = 25;    // how far toward sensor (+X) the top
                             // exit shifts; 0 = vertical (legacy)


/* [Cradle plate] */
CRADLE_L = 160;
CRADLE_W = 40;
CRADLE_T = 5;


/* [Reinforcement ribs] */
RIB_W     = 4;
RIB_TIP_H = 10;
TIP_TAPER = 10;   // aerodynamic taper past tip: ribs narrow to a
                   // knife edge over this length


/* [Voronoi exoskeleton] */
VEIN_SHRINK  = 2.775;          // adjusted to keep 2.55 mm walls with
                               // larger ROUND_R (wall = 2*(VS-RR))
ROUND_R      = 1.5;            // rev 14: was 1.0; organic rounded cells
ROUND_FN     = 36;             // smoother curves at larger radius
CELL_EXTRUDE_Y = 60;
FRAME_MARGIN = 2.0;
END_EXTEND   = 6;   // mm; cell vertices at the X=0/X=200 panel
                    // edges get pushed outward by this much so
                    // the cell cut visibly breaks through the
                    // rib's X-end faces (must be > VEIN_SHRINK).


/* [Branding] */
BRAND_TEXT  = "AuPt Industries";
BRAND_FONT  = "Helvetica";
BRAND_SIZE  = 4;
BRAND_DEPTH = 1.0;
BRAND_POS_X = 190;           // rev 10: shifted to fit the shorter
                             // cradle (cradle X = 165.1..325.1,
                             // bolt 1 at X = 220.1).  Brand
                             // (~33 mm wide) sits in X = 174..207,
                             // leaving ~13 mm clear of the bolt.


/* [Edge rounding] */
EDGE_R = 1.0;              // global edge rounding radius (mm)

/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
PLUG_D = TUBE_ID - PLUG_FIT;
PLUG_R = PLUG_D / 2;

SHOULDER_X0     = PLUG_LEN;                       // 127
COLLAR_X0       = SHOULDER_X0 - COLLAR_LEN;       // 82
COLLAR_ID       = TUBE_OD + PLUG_FIT;             // 22.4
BUTT_BODY_LEN   = SHOULDER_T - CRADLE_BLEND_LEN;  // 30.1
BUTT_BODY_END   = SHOULDER_X0 + BUTT_BODY_LEN;    // 157.1
CRADLE_X0       = PLUG_LEN + SHOULDER_T;          // 165.1
CRADLE_X_CENTRE = CRADLE_X0 + CRADLE_L/2;         // 245.1
TOTAL_LEN       = CRADLE_X0 + CRADLE_L;           // 325.1

SENSOR_BOLT_POSITIONS = [
    [-SENSOR_HOLE_DX/2, 0],
    [+SENSOR_HOLE_DX/2, 0],
];

SENSOR_MID_HOLE_OFFSET = (SENSOR_HOLE_OFFSET + SENSOR_HOLE_DX/2)
                         - SENSOR_L/2;

// 2D outline of the rib in the X-Z plane (kept for reference).
RIB_OUTLINE = [
    [SHOULDER_X0, 0],
    [TOTAL_LEN,   0],
    [TOTAL_LEN,   RIB_TIP_H],
    [CRADLE_X0,   PLUG_D],
    [SHOULDER_X0, PLUG_D],
];

// rev 14: butt end open, tip end CLOSED.  Butt-end mask
// extends past SHOULDER_X0 so cells blend into the collar.
// Tip-end mask stops at TOTAL_LEN — cells are clipped flush,
// giving a solid closed face for the aerodynamic taper.
RIB_MASK = [
    [SHOULDER_X0 - END_EXTEND, FRAME_MARGIN],
    [TOTAL_LEN,                FRAME_MARGIN],
    [TOTAL_LEN,                RIB_TIP_H - FRAME_MARGIN],
    [CRADLE_X0,                PLUG_D    - FRAME_MARGIN],
    [SHOULDER_X0 - END_EXTEND, PLUG_D    - FRAME_MARGIN],
];

// ---------- Voronoi cell data ----------
// Generated by scipy.spatial.Voronoi (seed=7, n=28, 3 Lloyd's
// iterations, panel = 0..200 X by 5.5..22.5 Z).  Translated by
// [SHOULDER_X0, 0, 0] at render time.
VORONOI_CELLS = [
    [[6.10,5.50], [0.00,5.50], [0.00,14.00], [0.00,22.50], [12.03,22.50], [15.68,22.50]],
    [[82.95,17.84], [91.26,18.82], [91.63,14.94], [85.93,11.64], [85.34,11.74]],
    [[184.33,18.72], [200.00,5.50], [200.00,14.00], [200.00,22.50], [186.55,22.50]],
    [[96.30,11.39], [100.22,14.40], [108.53,12.59], [111.63,5.50], [100.00,5.50], [98.03,5.50], [94.31,5.50]],
    [[60.76,13.67], [52.60,15.32], [46.28,5.50], [47.64,5.50], [56.80,5.50], [62.11,9.62]],
    [[157.10,22.50], [157.97,22.50], [135.56,22.50], [128.15,22.50], [129.40,22.50], [135.44,14.97], [150.63,20.58]],
    [[74.08,11.11], [62.11,9.62], [56.80,5.50], [64.44,5.50], [76.96,5.50], [77.53,5.50]],
    [[60.76,13.67], [52.60,15.32], [44.58,22.50], [44.76,22.50], [64.44,22.50], [65.02,22.50], [64.67,20.47]],
    [[23.00,5.50], [28.89,5.50], [47.64,5.50], [46.28,5.50], [38.48,16.16], [29.55,12.02]],
    [[165.16,5.50], [171.11,5.50], [200.00,5.50], [184.33,18.72], [170.26,5.50]],
    [[110.75,22.50], [111.81,17.31], [122.21,13.49], [129.40,22.50], [128.15,22.50]],
    [[52.60,15.32], [46.28,5.50], [38.48,16.16], [44.58,22.50]],
    [[170.26,5.50], [184.33,18.72], [186.55,22.50], [171.11,22.50], [157.97,22.50], [157.10,22.50]],
    [[110.75,22.50], [100.00,22.50], [98.63,22.50], [96.20,22.50], [100.22,14.40], [108.53,12.59], [111.81,17.31]],
    [[149.73,5.50], [135.30,13.02], [135.44,14.97], [150.63,20.58]],
    [[23.00,5.50], [29.55,12.02], [15.68,22.50], [6.10,5.50]],
    [[74.21,13.80], [64.67,20.47], [60.76,13.67], [62.11,9.62], [74.08,11.11]],
    [[79.82,20.72], [77.73,22.50], [65.02,22.50], [64.67,20.47], [74.21,13.80]],
    [[165.16,5.50], [170.26,5.50], [157.10,22.50], [150.63,20.58], [149.73,5.50], [155.69,5.50]],
    [[122.21,13.49], [125.83,5.50], [121.88,5.50], [111.63,5.50], [108.53,12.59], [111.81,17.31]],
    [[91.63,14.94], [96.30,11.39], [94.31,5.50], [85.93,11.64]],
    [[155.69,5.50], [135.56,5.50], [121.88,5.50], [125.83,5.50], [135.30,13.02], [149.73,5.50]],
    [[91.63,14.94], [96.30,11.39], [100.22,14.40], [96.20,22.50], [91.26,18.82]],
    [[82.95,17.84], [91.26,18.82], [96.20,22.50], [98.63,22.50], [77.73,22.50], [79.82,20.72]],
    [[29.55,12.02], [38.48,16.16], [44.58,22.50], [44.76,22.50], [28.89,22.50], [12.03,22.50], [15.68,22.50]],
    [[82.95,17.84], [85.34,11.74], [77.53,5.50], [74.08,11.11], [74.21,13.80], [79.82,20.72]],
    [[129.40,22.50], [135.44,14.97], [135.30,13.02], [125.83,5.50], [122.21,13.49]],
    [[85.34,11.74], [85.93,11.64], [94.31,5.50], [98.03,5.50], [76.96,5.50], [77.53,5.50]],
];

// rev 14: butt end open, tip end CLOSED for aerodynamic shape.
// Butt-end vertices (X≈0) pushed backward so cells blend into
// the collar/tube.  Tip-end vertices stay put — the rib face
// is closed and capped with TIP_TAPER for streamlining.
function _ext_v(v) = [
    v[0] <= 0.1 ? v[0] - END_EXTEND : v[0],
    v[1]
];
function _ext_cell(c) = [for (v = c) _ext_v(v)];
VORONOI_CELLS_EXT = [for (c = VORONOI_CELLS) _ext_cell(c)];


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

module xcyl(x0, z, d, h) {
    translate([x0, 0, z])
        rotate([0, 90, 0])
            cylinder(d = d, h = h);
}

// Rounded rib cross-section for hull anchors: 4 corner cylinders
// (radius EDGE_R) + flat bottom strip.  Flat at Z = 0 for printing.
module rib_cs(x, y, w, h) {
    for (dy = [EDGE_R, w - EDGE_R])
        for (dz = [EDGE_R, h - EDGE_R])
            translate([x, y + dy, dz])
                rotate([0, 90, 0])
                    cylinder(r = EDGE_R, h = e, $fn = 16);
    translate([x, y, 0])
        cube([e, w, e]);
}


// =====================================================================
// SOLID RIBS  (before Voronoi cutouts are subtracted)
// =====================================================================
module ribs_solid() {
    for (sy = [-1, 1]) {
        // Main rib hull — rounded cross-sections at cradle + tip
        hull() {
            // Butt end: trimmed to butt-cylinder contour
            intersection() {
                translate([SHOULDER_X0,
                           sy*(PLUG_R + RIB_W/2) - RIB_W/2,
                           0])
                    cube([e, RIB_W, PLUG_D]);
                translate([SHOULDER_X0 - e, 0, PLUG_R])
                    rotate([0, 90, 0])
                        cylinder(d = BUTT_OD, h = 2*e);
            }
            // Cradle: rounded cross-section
            rib_cs(CRADLE_X0,
                   sy*(CRADLE_W/2 - RIB_W/2) - RIB_W/2,
                   RIB_W, PLUG_D);
            // Tip: rounded cross-section
            rib_cs(TOTAL_LEN - e,
                   sy*(CRADLE_W/2 - RIB_W/2) - RIB_W/2,
                   RIB_W, RIB_TIP_H);
        }
        // Aerodynamic tip taper — narrows to knife edge
        hull() {
            rib_cs(TOTAL_LEN - e,
                   sy*(CRADLE_W/2 - RIB_W/2) - RIB_W/2,
                   RIB_W, RIB_TIP_H);
            translate([TOTAL_LEN + TIP_TAPER,
                       sy*(CRADLE_W/2) - e/2,
                       0])
                cube([e, e, RIB_TIP_H]);
        }
    }
}


// =====================================================================
// VORONOI CUTOUTS  (rev 12: X-ends open; top/bottom framed by RIB_MASK)
// =====================================================================
module voronoi_cutouts() {
    bevel = EDGE_R;
    intersection() {
        union() {
            for (cell = VORONOI_CELLS_EXT) {
                // Sharp through-cut (covers both ribs at all X)
                translate([SHOULDER_X0, 0, 0])
                    rotate([90, 0, 0])
                        linear_extrude(height = CELL_EXTRUDE_Y,
                                       center = true)
                            offset(r = ROUND_R, $fn = ROUND_FN)
                                offset(r = -VEIN_SHRINK)
                                    polygon(cell);
                // Beveled edges at each rib face — hull of
                // normal cell (rib thickness) and enlarged cell
                // (rib + 2*bevel), centered on the rib Y position.
                for (sy = [-1, 1])
                    translate([SHOULDER_X0,
                               sy*(CRADLE_W/2 - RIB_W/2), 0])
                        rotate([90, 0, 0])
                            hull() {
                                linear_extrude(
                                    height = RIB_W,
                                    center = true)
                                    offset(r = ROUND_R,
                                           $fn = ROUND_FN)
                                        offset(r = -VEIN_SHRINK)
                                            polygon(cell);
                                linear_extrude(
                                    height = RIB_W + 2*bevel,
                                    center = true)
                                    offset(r = ROUND_R + bevel,
                                           $fn = ROUND_FN)
                                        offset(r = -VEIN_SHRINK)
                                            polygon(cell);
                            }
            }
        }
        rotate([90, 0, 0])
            linear_extrude(height = CELL_EXTRUDE_Y, center = true)
                polygon(RIB_MASK);
    }
}


// =====================================================================
// MOUNT
// =====================================================================
module mount() {
    difference() {
        union() {
            // ---- PLUG ----  X = 0 .. PLUG_LEN  (=127 mm)
            hull() {
                xcyl(0,
                     PLUG_R,
                     PLUG_D - 2*PLUG_CHAMFER,
                     e);
                xcyl(PLUG_CHAMFER, PLUG_R, PLUG_D, e);
            }
            xcyl(PLUG_CHAMFER, PLUG_R, PLUG_D,
                 PLUG_LEN - PLUG_CHAMFER);

            // ---- COLLAR + BUTT SECTION ----
            // Rev 14: outer collar wraps around the tube for the
            // last COLLAR_LEN (25 mm) behind the shoulder.  Plug
            // remains inside the tube; collar is outside.  Butt
            // cylinder continues at the same OD (28 mm) past the
            // shoulder.  Whole section truncated at Z = 0.
            intersection() {
                union() {
                    // (a) Collar — hollow annular socket around
                    //     tube exterior, chamfered entry bore.
                    translate([COLLAR_X0, 0, PLUG_R])
                        rotate([0, 90, 0])
                            difference() {
                                cylinder(d = BUTT_OD,
                                         h = COLLAR_LEN);
                                union() {
                                    translate([0, 0, -e])
                                        cylinder(d1 = COLLAR_ID
                                                      + COLLAR_CHAMFER,
                                                 d2 = COLLAR_ID,
                                                 h  = COLLAR_CHAMFER + e);
                                    translate([0, 0, COLLAR_CHAMFER])
                                        cylinder(d = COLLAR_ID,
                                                 h = COLLAR_LEN
                                                     - COLLAR_CHAMFER + e);
                                }
                            }
                    // (b) Butt cylinder body — solid, constant
                    //     BUTT_OD from shoulder to blend zone.
                    translate([SHOULDER_X0, 0, PLUG_R])
                        rotate([0, 90, 0])
                            cylinder(d = BUTT_OD,
                                     h = BUTT_BODY_LEN);
                    // (c) Cradle blend — hull from butt cylinder
                    //     to the cradle plate's rectangular face
                    hull() {
                        translate([BUTT_BODY_END - e, 0, PLUG_R])
                            rotate([0, 90, 0])
                                cylinder(d = BUTT_OD, h = e);
                        translate([CRADLE_X0, -CRADLE_W/2, 0])
                            cube([e, CRADLE_W, CRADLE_T]);
                    }
                }
                // Truncate everything at Z = 0 — flat bottom.
                translate([COLLAR_X0 - e, -200, 0])
                    cube([COLLAR_LEN + SHOULDER_T + 2*e, 400, 200]);
            }

            // ---- CRADLE PLATE (rounded edges, flat bottom) ----
            intersection() {
                translate([CRADLE_X0 + EDGE_R,
                           -(CRADLE_W/2 - EDGE_R), 0])
                    minkowski() {
                        cube([CRADLE_L - 2*EDGE_R,
                              CRADLE_W - 2*EDGE_R,
                              CRADLE_T - EDGE_R]);
                        sphere(r = EDGE_R, $fn = 24);
                    }
                translate([CRADLE_X0 - 1, -CRADLE_W, 0])
                    cube([CRADLE_L + 2, CRADLE_W*2, CRADLE_T]);
            }

            // ---- RIBS WITH VORONOI EXOSKELETON ----
            difference() {
                ribs_solid();
                voronoi_cutouts();
            }
        }

        // Sensor mounting holes (M4 brass, counterbore on bottom).
        for (p = SENSOR_BOLT_POSITIONS) {
            translate([CRADLE_X_CENTRE + p[0], p[1], -e])
                cylinder(d = SENSOR_BOLT_D, h = CRADLE_T + 2*e);
            translate([CRADLE_X_CENTRE + p[0], p[1], -e])
                cylinder(d = SENSOR_BOLT_HEAD_D,
                         h = SENSOR_BOLT_HEAD_H + e);
        }

        // ===== Cable routing =====

        // Plug bore — hollow centre, X = -e..PLUG_LEN.
        translate([-e, 0, PLUG_R])
            rotate([0, 90, 0])
                cylinder(d = PLUG_BORE_D, h = PLUG_LEN + 2*e);

        // Cable access (rev 15: angled toward sensor).
        // Vertical below the bore — clean through-cut for printing.
        translate([SHOULDER_X0, 0, -e])
            cylinder(d = CABLE_ACCESS_D,
                     h = PLUG_R + 2*e);
        // Sloped channel from bore exit upward, angled toward +X
        // (sensor side) so the cable bends ~45° instead of 90°.
        hull() {
            translate([SHOULDER_X0, 0, PLUG_R])
                cylinder(d = CABLE_ACCESS_D, h = e);
            translate([SHOULDER_X0 + CABLE_SLOPE_OFFSET, 0,
                       PLUG_D + CABLE_ACCESS_OVER])
                cylinder(d = CABLE_ACCESS_D, h = e);
        }

        // Brand on cradle TOP face — shifted to BRAND_POS_X, clear
        // of both M4 bolt counterbores.
        translate([BRAND_POS_X, 0, CRADLE_T - BRAND_DEPTH])
            linear_extrude(height = BRAND_DEPTH + e)
                text(BRAND_TEXT, size = BRAND_SIZE, font = BRAND_FONT,
                     halign = "center", valign = "center");
    }
}


// =====================================================================
// PREVIEW
// =====================================================================
module preview() {
    color("#f2a620") mount();

    // Mock 330 mm CF tube — butted against the mount's shoulder
    // face at X = PLUG_LEN.  Plug is inside the last 127 mm of
    // the tube (X = 0..127).
    color("#222")
        translate([PLUG_LEN - 330, 0, PLUG_R])
            rotate([0, 90, 0])
                difference() {
                    cylinder(d = TUBE_OD, h = 330);
                    translate([0, 0, -e])
                        cylinder(d = TUBE_ID, h = 330 + 2*e);
                }

    // Mock sensor under the cradle.
    color("#1a1a1a") {
        sensor_x0 = CRADLE_X_CENTRE + SENSOR_MID_HOLE_OFFSET
                    - SENSOR_L/2;
        translate([sensor_x0, -SENSOR_W/2, -SENSOR_H])
            cube([SENSOR_L, SENSOR_W, SENSOR_H]);
    }
}


// =====================================================================
if (PART == "mount")  mount();
else                  preview();
