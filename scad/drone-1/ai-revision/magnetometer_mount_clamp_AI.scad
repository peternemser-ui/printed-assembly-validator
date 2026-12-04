// =====================================================================
// ARRIS M900  -  Fluxgate Magnetometer Mount, CLAMP-ON  (rev 19-AI)
// =====================================================================
// Mounts the 146 x 32 x 32 mm fluxgate to the END of its own ROUND CF
// sub-arm (18 mm ID / 20 mm OD).  NEW connection vs rev 17:
//
//   rev 17 used a 140 mm cylindrical PLUG that slid INSIDE the tube ID
//   (slip-fit) PLUS an outer split collar.  That long precision plug was
//   miserable to print at 0.4 mm clearance — any warp over 140 mm binds.
//
//   rev 18 DELETES the plug entirely.  The mount now connects with ONE
//   simple part: a 65 mm CLOSED-BORE TUBE SOCKET with a single TOP pinch-
//   slot and clamp ears (bike-stem / shaft-collar style).  The tube slides
//   axially into a fully-enclosed Ø20.4 bore (+0.4 slip clearance — no
//   tight fit) and bottoms on an internal stop shoulder for repeatable
//   depth.  2 nylon M5 bolts pull the top slot shut; the solid bottom wall
//   acts as the hinge, ovalising the bore onto the tube.  No long internal
//   plug to print; part shrinks ~338 -> ~263 mm.
//
//   rev 18b: tube axis raised 8.8 -> 13 mm so the bore clears the bed and
//   the socket bottom is CLOSED (was an open ~10 mm slot).  Ribs re-anchored
//   to the tube flank (RIB_ATTACH_Y) instead of the old axis height.
//
//   rev 18c: clamp hardware M5 -> M3 nylon to suit the user's bolts
//   (Ø3.26 x 22.35, head Ø6.30, nut 6.45 AF).  Holes/nut pocket resized,
//   ears widened to 20 mm to match the bolt length.
//
//   Voronoi veins thickened ~15% (VEIN_SHRINK 2.5 -> 2.68; wall 2.4 ->
//   2.76 mm) — the rev-17 exoskeleton was too thin/flexy.
//
//   rev 19: sensor attach bolts brass -> NYLON M4 (magnetic hygiene;
//   holes unchanged).
//
// TRADE-OFF  The clamp is now the SOLE tube joint (no plug to share the
//   bending load from the cantilevered sensor).  Socket lengthened to
//   65 mm (3.25x OD) with the pinch bolts spread along it to compensate.
//   Glue still optional once the baseline is final.
//
// FASTENERS  Sensor: 2 x M4 NYLON pan/button head (M4 x 12).
//            Tube clamp: 2 x M3 NYLON bolts (Ø3.26 x 22.35, head Ø6.30)
//              + 2 x M3 NYLON nuts (6.45 AF, captive in the −Y ear).
//            All non-ferrous — magnetometer hygiene.
//
// PRINT  Lay flat — cradle bottom + socket flat on bed (Z = 0).  Part is
//        ~263 mm long; place it DIAGONALLY on a 256 mm bed.  6-10 mm brim
//        along the socket.  Clamp ears + horizontal bolt holes self-
//        support.  4 perimeters min.  PETG 220-225 / 70, 0.24 mm layers.
//
// COORDS  +X = along tube/sub-arm.  Socket open (tube-entry) end at X = 0;
//              cradle outer edge at X = TOTAL_LEN.
//         +Y = perpendicular.  +Z = up; Z = 0 is build plate.
//
// Peter Freedman / AuPt Industries - rev 19-AI - 2026-07-03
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
TUBE_OD   = 20;
TUBE_ID   = 18;             // informational — the clamp grips the OD
TUBE_FIT  = 0.4;           // socket bore clearance over the tube OD (slip-in)


/* [Tube clamp socket — slip-over external clamp, replaces rev17 plug] */
SOCKET_LEN     = 65;        // grip length over the tube OD (3.25x OD)
SOCKET_OD      = 28;        // outer diameter of the clamp body
SOCKET_CHAMFER = 4;         // lead-in chamfer at the open (tube-entry) end
SOCKET_STOP_T  = 4;         // internal back-stop wall; the tube bottoms here
CABLE_BORE_D   = 12;        // cable passes through the stop wall into the butt


/* [Tube clamp — split collar, M3 NYLON bolts (non-magnetic)] */
// User's hardware: M3 nylon bolt Ø3.26 x 22.35 mm, head Ø6.30, nut 6.45 AF.
CLAMP_JOIN    = 8;          // socket length left un-slit at the butt end (hinge)
CLAMP_SLIT_W  = 2.0;        // top pinch-slit width
CLAMP_EAR_W   = 9;          // ear width each side of the slit (Y); 2*9+2 = 20 mm
                            //   bolt span ~ the 22.35 mm bolt (≈2 mm protrusion)
CLAMP_EAR_H   = 9;          // ear height above the socket OD
CLAMP_BOLT_X  = [16, 46];   // X of the two pinch bolts, from the socket entry
NYLON_BOLT_D  = 3.6;        // Ø3.26 bolt + 0.34 slip clearance through both ears
NYLON_NUT_AF  = 6.6;        // 6.45 mm nut across-flats + 0.15 drop-in clearance
NYLON_NUT_T   = 4.0;        // captive nut pocket depth


/* [Butt section -> cradle blend] */
BUTT_LEN          = 38;     // solid round butt from shoulder to cradle
CRADLE_BLEND_LEN  = 6;


/* [Cable access (angled)] */
CABLE_ACCESS_D      = 10;
CABLE_ACCESS_OVER   = 15;
CABLE_SLOPE_OFFSET  = 25;


/* [Cradle plate] */
CRADLE_L = 160;
CRADLE_W = 36;
CRADLE_T = 3.5;


/* [Reinforcement ribs] */
RIB_W     = 3;
RIB_TIP_H = 10;
TIP_TAPER = 10;


/* [Voronoi exoskeleton] */
VEIN_SHRINK  = 2.68;        // rev18: 2.5->2.68 — veins ~15% thicker (2.4->2.76 mm)
ROUND_R      = 1.3;
ROUND_FN     = 36;
CELL_EXTRUDE_Y = 60;
FRAME_MARGIN = 2.0;
END_EXTEND   = 6;


/* [Branding] */
BRAND_TEXT  = "AuPt Industries";
BRAND_FONT  = "Helvetica";
BRAND_SIZE  = 4;
BRAND_DEPTH = 1.0;
BRAND_POS_X = 135;          // on the cradle, clear of the sensor bolt pads


/* [Edge rounding] */
EDGE_R = 1.0;

/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
// Exoskeleton height system (was driven by the old plug Ø; now standalone
// so the validated cradle/rib/voronoi geometry is preserved unchanged).
RIB_H        = 17.6;             // rib/exoskeleton height at the shoulder
AXIS_Z       = 13;               // tube/socket axis height; >= bore R + wall so
                                  // the bore clears the bed (closed bottom)
RIB_ATTACH_Y = TUBE_OD / 2;      // ribs spring from the tube flank at the shoulder

SHOULDER_X0     = SOCKET_LEN;            // bore ends, solid butt begins
SOCKET_BORE     = TUBE_OD + TUBE_FIT;    // 20.4 — slip clearance, clamp closes it
TUBE_STOP_X     = SOCKET_LEN - SOCKET_STOP_T;   // tube bottoms here
BUTT_BODY_LEN   = BUTT_LEN - CRADLE_BLEND_LEN;
BUTT_BODY_END   = SHOULDER_X0 + BUTT_BODY_LEN;
CRADLE_X0       = SHOULDER_X0 + BUTT_LEN;
CRADLE_X_CENTRE = CRADLE_X0 + CRADLE_L/2;
TOTAL_LEN       = CRADLE_X0 + CRADLE_L;

// ---- tube-clamp derived ----
CLAMP_OPEN_LEN = SOCKET_LEN - CLAMP_JOIN;      // slit (open) length from entry
SOCKET_TOP_Z   = AXIS_Z + SOCKET_OD/2;         // top of the collar OD
BORE_TOP_Z     = AXIS_Z + SOCKET_BORE/2;       // top of the tube bore
EAR_TOTAL_W    = CLAMP_SLIT_W + 2*CLAMP_EAR_W; // combined ear block width (Y)
EAR_TOP_Z      = SOCKET_TOP_Z + CLAMP_EAR_H;   // top of the ears
CLAMP_BOLT_Z   = (BORE_TOP_Z + EAR_TOP_Z) / 2; // pinch-bolt height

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
    [CRADLE_X0,   RIB_H],
    [SHOULDER_X0, RIB_H],
];

RIB_MASK = [
    [SHOULDER_X0 - END_EXTEND, FRAME_MARGIN],
    [TOTAL_LEN,                FRAME_MARGIN],
    [TOTAL_LEN,                RIB_TIP_H - FRAME_MARGIN],
    [CRADLE_X0,                RIB_H     - FRAME_MARGIN],
    [SHOULDER_X0 - END_EXTEND, RIB_H     - FRAME_MARGIN],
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
                           sy*(RIB_ATTACH_Y + RIB_W/2) - RIB_W/2,
                           0])
                    cube([e, RIB_W, RIB_H]);
                translate([SHOULDER_X0 - e, 0, AXIS_Z])
                    rotate([0, 90, 0])
                        cylinder(d = SOCKET_OD, h = 2*e);
            }
            rib_cs(CRADLE_X0,
                   sy*(CRADLE_W/2 - RIB_W/2) - RIB_W/2,
                   RIB_W, RIB_H);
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
// Positive: two ears on top of the socket (split by the slit cut later).
module clamp_ears() {
    translate([CLAMP_OPEN_LEN/2, 0, BORE_TOP_Z])
        rrect(CLAMP_OPEN_LEN, EAR_TOTAL_W, EAR_TOP_Z - BORE_TOP_Z, EDGE_R);
}

// Negative: top pinch slit + nylon bolt clearances + captive nut pockets.
module clamp_cuts() {
    // Top slit — splits the socket+ears into two jaws over the open length,
    // from the tube-entry end (X=0); left joined for CLAMP_JOIN at the butt
    // end so the jaws cantilever from the solid back.
    translate([-e, -CLAMP_SLIT_W/2, BORE_TOP_Z - 1])
        cube([CLAMP_OPEN_LEN + e, CLAMP_SLIT_W,
              (EAR_TOP_Z - BORE_TOP_Z) + 2]);

    for (bx = CLAMP_BOLT_X) {
        // M5 nylon bolt shank clearance through both ears (Y axis)
        translate([bx, EAR_TOTAL_W/2 + e, CLAMP_BOLT_Z])
            rotate([90, 0, 0])
                cylinder(d = NYLON_BOLT_D, h = EAR_TOTAL_W + 2*e);
        // Captive hex nut pocket on the −Y ear
        translate([bx, -(EAR_TOTAL_W/2 + e), CLAMP_BOLT_Z])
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
            // ---- round body: clamp socket + solid butt + cradle blend,
            //      flat-cut along the bottom (Z = 0) so it prints flat ----
            intersection() {
                union() {
                    // tube clamp socket (over-bored, internal stop)
                    translate([0, 0, AXIS_Z])
                        rotate([0, 90, 0])
                            difference() {
                                cylinder(d = SOCKET_OD, h = SOCKET_LEN);
                                // lead-in chamfer at the open end + tube bore
                                translate([0, 0, -e])
                                    cylinder(d1 = SOCKET_BORE
                                                  + SOCKET_CHAMFER,
                                             d2 = SOCKET_BORE,
                                             h  = SOCKET_CHAMFER + e);
                                translate([0, 0, SOCKET_CHAMFER])
                                    cylinder(d = SOCKET_BORE,
                                             h = TUBE_STOP_X
                                                 - SOCKET_CHAMFER + e);
                                // cable bore through the stop wall
                                translate([0, 0, TUBE_STOP_X - e])
                                    cylinder(d = CABLE_BORE_D,
                                             h = SOCKET_LEN
                                                 - TUBE_STOP_X + 2*e);
                            }
                    // solid butt
                    translate([SHOULDER_X0, 0, AXIS_Z])
                        rotate([0, 90, 0])
                            cylinder(d = SOCKET_OD, h = BUTT_BODY_LEN);
                    // blend butt -> cradle
                    hull() {
                        translate([BUTT_BODY_END - e, 0, AXIS_Z])
                            rotate([0, 90, 0])
                                cylinder(d = SOCKET_OD, h = e);
                        translate([CRADLE_X0, -CRADLE_W/2, 0])
                            cube([e, CRADLE_W, CRADLE_T]);
                    }
                }
                translate([-e, -200, 0])
                    cube([CRADLE_X0 + 2*e, 400, 200]);
            }

            clamp_ears();

            // ---- cradle plate (rounded) ----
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

            // ---- voronoi-lightened reinforcement ribs ----
            difference() {
                ribs_solid();
                voronoi_cutouts();
            }
        }

        // ---- sensor bolt holes + head counterbores ----
        for (p = SENSOR_BOLT_POSITIONS) {
            translate([CRADLE_X_CENTRE + p[0], p[1], -e])
                cylinder(d = SENSOR_BOLT_D, h = CRADLE_T + 2*e);
            translate([CRADLE_X_CENTRE + p[0], p[1], -e])
                cylinder(d = SENSOR_BOLT_HEAD_D,
                         h = SENSOR_BOLT_HEAD_H + e);
        }

        // ---- tube clamp slit / bolts / nut pockets ----
        clamp_cuts();

        // ---- cable access: vertical bore at the shoulder + angled slot ----
        translate([SHOULDER_X0, 0, -e])
            cylinder(d = CABLE_ACCESS_D,
                     h = AXIS_Z + 2*e);
        hull() {
            translate([SHOULDER_X0, 0, AXIS_Z])
                cylinder(d = CABLE_ACCESS_D, h = e);
            translate([SHOULDER_X0 + CABLE_SLOPE_OFFSET, 0,
                       RIB_H + CABLE_ACCESS_OVER])
                cylinder(d = CABLE_ACCESS_D, h = e);
        }

        // ---- branding engraved into the cradle top (read from +Z) ----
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

    // sub-arm tube, bottomed against the socket stop at TUBE_STOP_X
    color("#222")
        translate([TUBE_STOP_X - 330, 0, AXIS_Z])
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
