// =====================================================================
// ARRIS M900  -  Fluxgate Magnetometer Mount  (rev 18-AI)
// =====================================================================
// AI-OPTIMIZED weight-reduced version.  Mounts the 146 x 32 x 32 mm
// fluxgate to the END of its own ROUND CF sub-arm: 18 mm ID x 20 mm OD.
//
// rev 18-AI: sensor attach bolts BRASS → NYLON M4 (magnetic hygiene;
//   holes/clearances unchanged — 4.5 mm clearance already fits nylon M4).
//
// rev 17-AI: sub-arm tube 22 → 20 mm OD (18 mm ID) to match the new
//   sub-arm spec / T-clamp rev 6-AI.  Plug → 17.6, clamp bore → 20.4;
//   tube axis drops 1 mm, all geometry rescales from TUBE_OD/TUBE_ID.
//
// rev 16-AI (bolted tube clamp + max-length engagement):
//   Plug length   100 → 140 mm  (deeper engagement; part ~338 mm, printed
//                 DIAGONALLY on a 256 mm bed — Bambu A1-class).
//   Tube joint    glue-only → split-collar TOP-PINCH CLAMP with 2 NYLON M5
//                 bolts (non-magnetic).  Collar 35 → 45 mm; the socket is
//                 slit along the top into two jaws that cantilever from the
//                 solid butt and pinch shut on the tube.  Captive nylon nuts.
//                 Glue now optional.
//   Brand X       163 → 210 mm  (shifted to the new cradle position).
//
// AI CHANGES vs rev 15:
//   Plug length         127 → 100 mm  (4" engagement, still robust)
//   Plug bore            10 → 12 mm   (larger cable bore, less material)
//   Collar length        45 → 35 mm   (adequate overlap)
//   Cradle thickness      5 → 3.5 mm
//   Cradle width         40 → 36 mm
//   Rib width             4 → 3 mm
//   Blend length          8 → 6 mm
//   Voronoi shrink    2.775 → 2.5     (thinner cell walls)
//   Voronoi round R     1.5 → 1.3
//   Brand position adjusted for shifted cradle
//   Est. mass saving:  ~20 %  (largest single-part saving on the drone)
//
// FASTENERS  Sensor: 2 x M4 NYLON pan/button head (M4 x 12).
//            Tube clamp: 2 x M5 NYLON SHCS + 2 x M5 NYLON nuts (captive).
//            All non-ferrous — magnetometer hygiene.
//
// RETENTION  Split-collar nylon pinch clamp grips the tube OD; plug slip-fit
//            aligns.  Glue optional once the baseline is final.
//
// PRINT  Lay flat — cradle bottom on bed (Z = 0).  Part is ~338 mm long;
//        place it DIAGONALLY on a 256 mm bed.  6-10 mm brim along plug.
//        Clamp ears + horizontal bolt holes self-support.  4 perimeters min.
//        PETG 220-225 / 70, 0.24 mm layers.
//
// COORDS  +X = along tube/sub-arm.  Plug tip at X = 0; cradle outer
//              edge at X = TOTAL_LEN.
//         +Y = perpendicular.  +Z = up; Z = 0 is build plate.
//
// Peter Freedman / AuPt Industries - rev 18-AI - 2026-07-03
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


/* [Sub-arm carbon fiber tube - ROUND 18 ID / 20 OD] */
TUBE_OD     = 20;           // AI rev17: 22→20 (sub-arm OD swap)
TUBE_ID     = 18;           // AI rev17: 20→18 (1 mm wall)
PLUG_FIT    = 0.4;


/* [Plug (cylindrical insert)] */
PLUG_LEN     = 140;         // AI: 127→100→140 — max engagement for the bed
PLUG_CHAMFER = 3;
PLUG_BORE_D  = 12;          // AI: 10→12 — larger bore, less material


/* [Collar — outer tube socket] */
COLLAR_LEN        = 45;     // AI: 45→35→45 (longer split-clamp socket)
COLLAR_CHAMFER    = 4;


/* [Tube clamp — split collar, NYLON bolts (non-magnetic)] */
CLAMP_JOIN    = 8;          // socket length left un-slit at the butt end (hinge)
CLAMP_SLIT_W  = 2.0;        // top pinch-slit width
CLAMP_EAR_W   = 7;          // ear width each side of the slit (Y)
CLAMP_EAR_H   = 9;          // ear height above the socket OD
CLAMP_BOLT_X  = [13, 32];   // X of the two pinch bolts, from the socket entry
NYLON_BOLT_D  = 5.4;        // M5 nylon bolt shank clearance
NYLON_NUT_AF  = 8.0;        // M5 nylon nut across-flats (captive pocket)
NYLON_NUT_T   = 4.0;        // nut pocket depth

/* [Butt section] */
SHOULDER_T        = 38.1;
BUTT_OD           = 28;
CRADLE_BLEND_LEN  = 6;      // AI: 8→6


/* [Cable access (angled)] */
CABLE_ACCESS_D      = 10;
CABLE_ACCESS_OVER   = 15;
CABLE_SLOPE_OFFSET  = 25;


/* [Cradle plate] */
CRADLE_L = 160;
CRADLE_W = 36;               // AI: 40→36
CRADLE_T = 3.5;              // AI: 5→3.5


/* [Reinforcement ribs] */
RIB_W     = 3;               // AI: 4→3
RIB_TIP_H = 10;
TIP_TAPER = 10;


/* [Voronoi exoskeleton] */
VEIN_SHRINK  = 2.5;          // AI: 2.775→2.5 — thinner cell walls
ROUND_R      = 1.3;          // AI: 1.5→1.3
ROUND_FN     = 36;
CELL_EXTRUDE_Y = 60;
FRAME_MARGIN = 2.0;
END_EXTEND   = 6;


/* [Branding] */
BRAND_TEXT  = "AuPt Industries";
BRAND_FONT  = "Helvetica";
BRAND_SIZE  = 4;
BRAND_DEPTH = 1.0;
BRAND_POS_X = 210;          // AI: 190→163→210 — shifted for longer plug/cradle


/* [Edge rounding] */
EDGE_R = 1.0;

/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
PLUG_D = TUBE_ID - PLUG_FIT;
PLUG_R = PLUG_D / 2;

SHOULDER_X0     = PLUG_LEN;
COLLAR_X0       = SHOULDER_X0 - COLLAR_LEN;
COLLAR_ID       = TUBE_OD + PLUG_FIT;
BUTT_BODY_LEN   = SHOULDER_T - CRADLE_BLEND_LEN;
BUTT_BODY_END   = SHOULDER_X0 + BUTT_BODY_LEN;
CRADLE_X0       = PLUG_LEN + SHOULDER_T;
CRADLE_X_CENTRE = CRADLE_X0 + CRADLE_L/2;
TOTAL_LEN       = CRADLE_X0 + CRADLE_L;

// ---- tube-clamp derived ----
CLAMP_OPEN_LEN = COLLAR_LEN - CLAMP_JOIN;       // slit (open) length from entry
SOCKET_TOP_Z   = PLUG_R + BUTT_OD/2;            // top of the collar OD
BORE_TOP_Z     = PLUG_R + COLLAR_ID/2;          // top of the tube bore
EAR_TOTAL_W    = CLAMP_SLIT_W + 2*CLAMP_EAR_W;  // combined ear block width (Y)
EAR_TOP_Z      = SOCKET_TOP_Z + CLAMP_EAR_H;    // top of the ears
CLAMP_BOLT_Z   = (BORE_TOP_Z + EAR_TOP_Z) / 2;  // pinch-bolt height

SENSOR_BOLT_POSITIONS = [
    [-SENSOR_HOLE_DX/2, 0],
    [+SENSOR_HOLE_DX/2, 0],
];

SENSOR_MID_HOLE_OFFSET = (SENSOR_HOLE_OFFSET + SENSOR_HOLE_DX/2)
                         - SENSOR_L/2;

RIB_OUTLINE = [
    [SHOULDER_X0, 0],
    [TOTAL_LEN,   0],
    [TOTAL_LEN,   RIB_TIP_H],
    [CRADLE_X0,   PLUG_D],
    [SHOULDER_X0, PLUG_D],
];

RIB_MASK = [
    [SHOULDER_X0 - END_EXTEND, FRAME_MARGIN],
    [TOTAL_LEN,                FRAME_MARGIN],
    [TOTAL_LEN,                RIB_TIP_H - FRAME_MARGIN],
    [CRADLE_X0,                PLUG_D    - FRAME_MARGIN],
    [SHOULDER_X0 - END_EXTEND, PLUG_D    - FRAME_MARGIN],
];

// ---------- Voronoi cell data ----------
// scipy.spatial.Voronoi (seed=7, n=28, 3 Lloyd's, panel = 0..200 X by 5.5..22.5 Z).
// Translated by [SHOULDER_X0, 0, 0] at render time.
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
// SOLID RIBS
// =====================================================================
module ribs_solid() {
    for (sy = [-1, 1]) {
        hull() {
            intersection() {
                translate([SHOULDER_X0,
                           sy*(PLUG_R + RIB_W/2) - RIB_W/2,
                           0])
                    cube([e, RIB_W, PLUG_D]);
                translate([SHOULDER_X0 - e, 0, PLUG_R])
                    rotate([0, 90, 0])
                        cylinder(d = BUTT_OD, h = 2*e);
            }
            rib_cs(CRADLE_X0,
                   sy*(CRADLE_W/2 - RIB_W/2) - RIB_W/2,
                   RIB_W, PLUG_D);
            rib_cs(TOTAL_LEN - e,
                   sy*(CRADLE_W/2 - RIB_W/2) - RIB_W/2,
                   RIB_W, RIB_TIP_H);
        }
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
// VORONOI CUTOUTS
// =====================================================================
module voronoi_cutouts() {
    bevel = EDGE_R;
    intersection() {
        union() {
            for (cell = VORONOI_CELLS_EXT) {
                translate([SHOULDER_X0, 0, 0])
                    rotate([90, 0, 0])
                        linear_extrude(height = CELL_EXTRUDE_Y,
                                       center = true)
                            offset(r = ROUND_R, $fn = ROUND_FN)
                                offset(r = -VEIN_SHRINK)
                                    polygon(cell);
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
// TUBE CLAMP  (split-collar top-pinch ears, nylon bolts)
// =====================================================================
// Positive: two ears on top of the collar (split by the slit cut later).
module clamp_ears() {
    translate([COLLAR_X0 + CLAMP_OPEN_LEN/2, 0, BORE_TOP_Z])
        rrect(CLAMP_OPEN_LEN, EAR_TOTAL_W, EAR_TOP_Z - BORE_TOP_Z, EDGE_R);
}

// Negative: top pinch slit + nylon bolt clearances + captive nut pockets.
module clamp_cuts() {
    // Top slit — splits the socket+ears into two jaws over the open length;
    // left joined for CLAMP_JOIN at the butt end so the jaws cantilever.
    translate([COLLAR_X0 - e, -CLAMP_SLIT_W/2, BORE_TOP_Z - 1])
        cube([CLAMP_OPEN_LEN + e, CLAMP_SLIT_W,
              (EAR_TOP_Z - BORE_TOP_Z) + 2]);

    for (bx = CLAMP_BOLT_X) {
        // M5 nylon bolt shank clearance through both ears (Y axis)
        translate([COLLAR_X0 + bx, EAR_TOTAL_W/2 + e, CLAMP_BOLT_Z])
            rotate([90, 0, 0])
                cylinder(d = NYLON_BOLT_D, h = EAR_TOTAL_W + 2*e);
        // Captive hex nut pocket on the −Y ear
        translate([COLLAR_X0 + bx, -(EAR_TOTAL_W/2 + e), CLAMP_BOLT_Z])
            rotate([-90, 0, 0])
                cylinder($fn = 6, d = NYLON_NUT_AF / cos(30),
                         h = NYLON_NUT_T + e);
    }
}


// =====================================================================
// MOUNT
// =====================================================================
module mount() {
    difference() {
        union() {
            hull() {
                xcyl(0,
                     PLUG_R,
                     PLUG_D - 2*PLUG_CHAMFER,
                     e);
                xcyl(PLUG_CHAMFER, PLUG_R, PLUG_D, e);
            }
            xcyl(PLUG_CHAMFER, PLUG_R, PLUG_D,
                 PLUG_LEN - PLUG_CHAMFER);

            intersection() {
                union() {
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
                    translate([SHOULDER_X0, 0, PLUG_R])
                        rotate([0, 90, 0])
                            cylinder(d = BUTT_OD,
                                     h = BUTT_BODY_LEN);
                    hull() {
                        translate([BUTT_BODY_END - e, 0, PLUG_R])
                            rotate([0, 90, 0])
                                cylinder(d = BUTT_OD, h = e);
                        translate([CRADLE_X0, -CRADLE_W/2, 0])
                            cube([e, CRADLE_W, CRADLE_T]);
                    }
                }
                translate([COLLAR_X0 - e, -200, 0])
                    cube([COLLAR_LEN + SHOULDER_T + 2*e, 400, 200]);
            }

            clamp_ears();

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

            difference() {
                ribs_solid();
                voronoi_cutouts();
            }
        }

        for (p = SENSOR_BOLT_POSITIONS) {
            translate([CRADLE_X_CENTRE + p[0], p[1], -e])
                cylinder(d = SENSOR_BOLT_D, h = CRADLE_T + 2*e);
            translate([CRADLE_X_CENTRE + p[0], p[1], -e])
                cylinder(d = SENSOR_BOLT_HEAD_D,
                         h = SENSOR_BOLT_HEAD_H + e);
        }

        translate([-e, 0, PLUG_R])
            rotate([0, 90, 0])
                cylinder(d = PLUG_BORE_D, h = PLUG_LEN + 2*e);

        clamp_cuts();

        translate([SHOULDER_X0, 0, -e])
            cylinder(d = CABLE_ACCESS_D,
                     h = PLUG_R + 2*e);
        hull() {
            translate([SHOULDER_X0, 0, PLUG_R])
                cylinder(d = CABLE_ACCESS_D, h = e);
            translate([SHOULDER_X0 + CABLE_SLOPE_OFFSET, 0,
                       PLUG_D + CABLE_ACCESS_OVER])
                cylinder(d = CABLE_ACCESS_D, h = e);
        }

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

    color("#222")
        translate([PLUG_LEN - 330, 0, PLUG_R])
            rotate([0, 90, 0])
                difference() {
                    cylinder(d = TUBE_OD, h = 330);
                    translate([0, 0, -e])
                        cylinder(d = TUBE_ID, h = 330 + 2*e);
                }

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
