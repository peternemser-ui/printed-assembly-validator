// =====================================================================
// ARRIS M900  -  Fluxgate Magnetometer Mount, CLAMSHELL  (rev 25-AI)
// =====================================================================
// Mounts the 146 x 32 x 32 mm fluxgate to the END of its own ROUND CF
// sub-arm, now 23 mm ID / 25 mm OD (was 20/22 in rev 22).
//
// rev 25 (2026-09-25, user request): TUBE 22 -> 25 mm OD.  (Rev numbers
//      23-24 skipped so the label matches the 25 mm tube, the same way
//      rev 22 happened to match the 22 mm tube.)  Four values
//      move with it so the design's own wall rules keep holding:
//
//        TUBE_OD      22   -> 25     (TUBE_ID 20 -> 23, informational)
//        SOCKET_OD    30   -> 33     keeps the 4.07 mm clamp wall; at
//                                    OD 30 a 25 mm bore leaves 2.6 mm
//        AXIS_Z       14   -> 15.5   keeps 3.07 mm of floor between the
//                                    bore bottom and the build plate
//        BOLT_Y       23   -> 24.5   keeps the 2 mm wall between the nut
//                                    pocket corner and SOCKET_OD/2
//                                    (now 16.5), same rule as rev 22
//        BOSS_OUTER_Y 31.5 -> 32.5   follows BOLT_Y (+ nut half-corner
//                                    6.0 + 2 mm wall)
//
//      SOCKET_LEN stays 96: grip drops from 4.36x to 3.84x the tube OD
//      (insertion depth 91 mm = 3.64x), still comfortably past the
//      rev 21 target, and growing the socket would eat the remaining
//      bed clearance - the part is already 304 mm on a 330 mm bed.
//      Bolt hardware unchanged (6 x M6 nylon); the M6 x 20 stack-up
//      still fully engages the nut with the axis 1.5 mm higher
//      (18 mm now only just reaches - prefer 20).
//      Everything below the shoulder (butt, keel, cradle, ribs, truss,
//      sensor pattern) is untouched.
//
// PRIOR REVS (kept for context):
//
//   1. CLAMP STABILITY.  rev 19 used a one-piece C-collar with a top
//      pinch slit and a solid bottom wall acting as a "living hinge".
//      A 4 mm PETG/PLA wall at O28 barely ovalises, so the 0.4 mm slip
//      bore was never actually taken up - the tube could rattle and
//      rotate.  rev 20 splits the socket on the HORIZONTAL centreline
//      into a lower half (integral with the mount body) and a separate
//      TOP CAP pulled down by bolts.  Both half-bores are true 180 deg
//      arcs cut 0.15 mm UNDER the tube OD, and the body's bolt bosses
//      stop 0.8 mm SHORT of the split plane (EAR_RELIEF) so the ears
//      can never bottom out before the arcs grip.  Bolt preload goes
//      straight into the tube instead of into flexing a hinge.
//
//   rev 21: SOCKET LENGTHENED 78 -> 90 mm.  The keel and the branding
//      position are DERIVED from SOCKET_LEN rather than hard-coded, so
//      resizing the socket will not leave the keel short or push the
//      engraving off the cradle.
//
//   2. NO-SUPPORT LIGHTENING.  rev 19's Voronoi cells were horizontal
//      through-holes with flat-topped edges, so the slicer packed tree
//      support into all 28 of them - miserable to pick out.  rev 20
//      replaces them with a DIAMOND TRUSS: every opening is a rhombus
//      whose roof is two faces at ~49-50 deg from horizontal, i.e.
//      steeper than the 45 deg support threshold.  Diamond height is
//      computed per column from the local rib depth so nothing is ever
//      clipped into a flat roof near the tapered tip.  SUPPORTS OFF.
//
//   Also in rev 20: cable exits DOWNWARD through the butt.  Cradle
//   3.5 -> 4.0 mm and the old 3.0 mm-deep bolt counterbore in a 3.5 mm
//   plate replaced by a 1.2 mm spotface.
//
//   rev 22 (2026-08-12): CLAMP HARDWARE M4 -> M6 NYLON, and 2 -> 3 bolt
//      stations (6 bolts total, even 30 mm pitch).  Socket lengthened
//      90 -> 96 mm so the third station fits with 5 mm clearance to the
//      stop wall.  Part grew 298 -> 304 mm.
//
// TRADE-OFF  The clamp is still the SOLE tube joint - no internal plug
//   shares the bending load from the cantilevered sensor.  The 96 mm
//   socket (3.84x tube OD) with three bolt stations at 30 mm pitch is
//   what carries it now.  Optional: bed the tube in non-magnetic epoxy
//   (West 105/205 + 406, or DP420) once the baseline is flown - never
//   any iron-filled "metal" epoxy near the fluxgate.
//
// PARTS  Print BOTH:  PART="body"  x1     PART="cap"  x1
//
// FASTENERS  Sensor:     2 x M4 NYLON pan/button head, M4 x 12.
//            Tube clamp: 6 x M6 NYLON SHCS, M6 x 20 (preferred; 18 only
//                        just reaches the nut at the rev 25 axis height)
//                        + 6 x M6 NYLON hex nuts, captive in the body
//                        bosses, loaded from the underside.
//            All non-ferrous - magnetometer hygiene.
//            Nylon torque: snug + 1/4 turn.  Do not gorilla it; the
//            grip comes from the 96 mm span, not from bolt tension.
//
// PRINT  SUNLU PLA 2.0, Bambu Lab A2L 0.4 nozzle, 0.20 mm layers,
//        4 perimeters, 25% gyroid, 6 mm outer brim, SUPPORTS OFF.
//        body: cradle + socket flat on the bed (Z = 0).  304 mm long -
//              fits straight along X on the 330 x 320 bed (13 mm clear
//              each end, 7 mm once the 6 mm brim is added).
//        cap:  split face DOWN on the bed; the shell arches up and the
//              bolt counterbores open upward.  Nothing to support.
//        NOTE: mass/time figures and the ready-to-slice 3mf in this
//        folder are from rev 22 (124 g, ~4 h 20 for both parts).  The
//        rev 25 socket is Ø33 with a taller axis, so expect a few grams
//        more - reslice from the rev 25 STLs before printing.
//
//        PLA CAVEAT  PLA creeps under sustained load.  These six bolts
//        stay under constant tension, so re-check the torque after the
//        first few flights and again after anything left in a hot car.
//
// COORDS  +X = along tube/sub-arm.  Socket open (tube-entry) end at
//              X = 0; cradle outer edge at X = TOTAL_LEN.
//         +Y = perpendicular.  +Z = up; Z = 0 is build plate.
//
// Peter Freedman / AuPt Industries - rev 25-AI - 2026-09-25
// =====================================================================


/* [Output] */
PART = "body";               // "body" | "cap" | "preview"


/* [Fluxgate sensor] */
SENSOR_L            = 146;
SENSOR_W            = 32;
SENSOR_H            = 32;
SENSOR_HOLE_DX      = 50;
SENSOR_HOLE_OFFSET  = 25;
SENSOR_BOLT_D       = 4.4;   // M4 nylon clearance (house standard)
SENSOR_SPOTFACE_D   = 8.0;
SENSOR_SPOTFACE_H   = 1.2;   // spotface only - cradle is too thin to cbore


/* [Sub-arm carbon fiber tube - ROUND 23 ID / 25 OD] */
TUBE_OD   = 25;              // rev25: 22 -> 25 (user request)
TUBE_ID   = 23;              // informational - the clamp grips the OD
TUBE_FIT  = -0.15;           // NEGATIVE = interference.  Both half-bores
                             //   are cut 0.15 mm under nominal so the arcs
                             //   bite the tube before the ears bottom out.
                             //   The tube is MEANT to sit slightly proud of
                             //   the trough before you torque the cap.
                             //   If it will not seat at all (tube measures
                             //   over 25.0, or your bore prints tight) open
                             //   this to 0 or +0.1 and reprint - do not
                             //   force it, PLA will split along a layer.


/* [Tube clamp socket - split clamshell] */
SOCKET_LEN     = 96;         // unchanged at rev25: grip is 3.84x the 25 mm
                             //   tube OD (insertion depth 91 mm = 3.64x);
                             //   lengthening further would eat the last of
                             //   the bed clearance along X.
SOCKET_OD      = 33;         // rev25: 30 -> 33, tracking the +3 mm bore so
                             //   the clamp wall stays 4.07 mm.  At OD 30 a
                             //   25 mm bore would leave only 2.6 mm.
SOCKET_STOP_T  = 5;          // internal back-stop wall; the tube bottoms here
CABLE_BORE_D   = 12;         // cable passes through the stop wall into the butt


/* [Tube clamp - M6 NYLON bolts (non-magnetic)] */
CLAMP_BOLT_X   = [16, 46, 76]; // THREE stations, even 30 mm pitch.
                             //   Front station keeps its 6 mm entry margin.
                             //   Boss footprints 6-26 / 36-56 / 66-86 leave
                             //   a 10 mm web between neighbours, and the
                             //   rear boss ends 5 mm shy of the stop wall
                             //   at 91.
BOLT_Y         = 24.5;       // rev25: 23 -> 24.5.  Same rule as rev22: nut
                             //   across-corners half is 6.0, and the pocket
                             //   must clear SOCKET_OD/2 (now 16.5) with a
                             //   2 mm wall: 24.5 - 6.0 = 16.5 + 2.
BOLT_CLR_D     = 6.6;        // M6 nylon shank clearance
BOLT_CBORE_D   = 11.6;       // M6 nylon SHCS head recess (10.0 head + 1.6)
BOLT_CBORE_H   = 6.0;        // head height, flush
NUT_AF         = 10.4;       // M6 nylon hex nut across-flats (10.0) + slip
NUT_T          = 5.8;        // captive nut pocket depth = 5.0 nut + 0.8
                             //   (boss above the pocket grows to 8.9 mm at
                             //   the rev25 BOSS_TOP_Z of 14.7)
EAR_RELIEF     = 0.8;        // body boss tops sit BELOW the split plane so
                             //   the ears cannot bottom out on the cap
BOSS_LX        = 20;         // saddle-block length along X
BOSS_OUTER_Y   = 32.5;       // rev25: 31.5 -> 32.5 = BOLT_Y 24.5 + nut
                             //   half-corner 6.0 + 2 mm wall
CAP_PAD_T      = 9.5;        // 6.0 cbore + 3.5 mm crown
CAP_PAD_LX     = 20;
CAP_PAD_EDGE   = 9;          // cbore radius 5.8 + 3 mm min wall


/* [Butt section -> cradle blend] */
BUTT_LEN          = 38;      // solid round butt from shoulder to cradle
CRADLE_BLEND_LEN  = 6;


/* [Butt keel] */
// The flat-cut butt only touches the bed over a ~11 mm band - far too
// narrow a footprint at the point of PEAK bending moment, and too narrow
// to pass a cable through.  The keel widens the bed contact to 24 mm and
// costs under 2 g (most of its volume is already inside the cylinder).
KEEL_W    = 24;
KEEL_LEAD = 4;               // how far back inside the socket the keel starts
                             //   (KEEL_X0/X1 are derived - see below - so the
                             //    keel tracks SOCKET_LEN instead of going
                             //    stale every time the socket is resized)


/* [Cable exit (straight down through the keel)] */
CABLE_EXIT_D  = 10;
CABLE_EXIT_X  = 10;          // downstream of the shoulder
CABLE_RUN_X   = 14;          // how far the axial bore runs into the butt


/* [Cradle plate] */
CRADLE_L = 160;
CRADLE_W = 36;
CRADLE_T = 4.0;              // rev20: 3.5 -> 4.0 (spotface, not counterbore)


/* [Reinforcement ribs] */
RIB_W      = 3;
RIB_H      = 17.6;           // rib depth at the shoulder
RIB_TIP_H  = 10;
TIP_TAPER  = 10;


/* [Diamond truss lightening - replaces rev19 Voronoi] */
LAT_HZ_MAX   = 5.5;          // max diamond half-height
LAT_SLOPE    = 1.15;         // half-height / half-width; 1.15 => ~49 deg
                             //   roof, comfortably above the 45 deg
                             //   support threshold.  Raise for steeper.
LAT_HX_MAX   = 4.6;          // max diamond half-width
LAT_VEIN     = 2.8;          // minimum web between diamonds
LAT_MARGIN   = 1.8;          // solid chord kept at the rib top edge
LAT_BASE_GAP = 1.8;          // solid chord kept above the cradle plate
LAT_MIN_H    = 5.0;          // skip a column if the rib is shallower
LAT_START    = 12;           // first column this far past the shoulder
LAT_ROUND    = 1.0;          // tip rounding
LAT_CUT_Y    = 60;           // extrusion depth through both ribs


/* [Branding] */
BRAND_TEXT      = "AuPt Industries";
BRAND_CAP_TEXT  = "AuPt";
BRAND_FONT      = "Helvetica";
BRAND_SIZE      = 4;
BRAND_CAP_SIZE  = 6;
BRAND_DEPTH     = 1.0;
BRAND_OFFSET_X  = 30;        // BRAND_POS_X is derived as CRADLE_X0 + this, so
                             //   the text stays on the plate (between its front
                             //   edge and the first sensor spotface) whatever
                             //   the socket length is


/* [Edge rounding] */
EDGE_R = 1.0;

/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
AXIS_Z          = 15.5;                  // tube axis height = split plane.
                                         //   rev25: 14 -> 15.5 so the floor
                                         //   under the bigger bore stays
                                         //   3.07 mm (bore R is now 12.425)
BORE_D          = TUBE_OD + TUBE_FIT;    // 24.85
RIB_ATTACH_Y    = 12;                    // ribs spring from the socket flank

SHOULDER_X0     = SOCKET_LEN;            // socket ends, solid butt begins
TUBE_STOP_X     = SOCKET_LEN - SOCKET_STOP_T;
BUTT_BODY_LEN   = BUTT_LEN - CRADLE_BLEND_LEN;
BUTT_BODY_END   = SHOULDER_X0 + BUTT_BODY_LEN;
CRADLE_X0       = SHOULDER_X0 + BUTT_LEN;
CRADLE_X_CENTRE = CRADLE_X0 + CRADLE_L/2;
TOTAL_LEN       = CRADLE_X0 + CRADLE_L;

BOSS_TOP_Z      = AXIS_Z - EAR_RELIEF;
CAP_LEN         = SOCKET_LEN;
KEEL_X0         = SHOULDER_X0 - KEEL_LEAD;
KEEL_X1         = CRADLE_X0;
BRAND_POS_X     = CRADLE_X0 + BRAND_OFFSET_X;
CAP_PAD_W       = 2 * (BOLT_Y + CAP_PAD_EDGE);

SENSOR_BOLT_POSITIONS = [
    [-SENSOR_HOLE_DX/2, 0],
    [+SENSOR_HOLE_DX/2, 0],
];

SENSOR_MID_HOLE_OFFSET = (SENSOR_HOLE_OFFSET + SENSOR_HOLE_DX/2)
                         - SENSOR_L/2;

// ---- diamond truss derived ----
LAT_Z0 = CRADLE_T + LAT_BASE_GAP;                // bottom of the truss band
LAT_PX = 2*LAT_HX_MAX + LAT_VEIN;                // column pitch
LAT_X0 = SHOULDER_X0 + LAT_START;
LAT_N  = floor((TOTAL_LEN - LAT_X0) / LAT_PX);

// Rib top edge: flat over the butt, then tapering to the cradle tip.
function rib_top(x) =
    x <= CRADLE_X0
        ? RIB_H
        : RIB_H - (RIB_H - RIB_TIP_H)
                  * (x - CRADLE_X0) / (TOTAL_LEN - CRADLE_X0);

// Usable truss depth at a column centred on x (evaluated at the column's
// trailing edge, where the rib is shallowest, so nothing gets clipped).
function lat_avail(x) = rib_top(x + LAT_HX_MAX) - LAT_MARGIN - LAT_Z0;


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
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

// Horizontal bore with a 45 deg peak on top so it needs no support.
module teardrop_x(x0, z, d, len) {
    translate([x0, 0, z])
        rotate([0, 90, 0])
            linear_extrude(height = len)
                union() {
                    circle(d = d);
                    rotate([0, 0, 45])
                        square([d/2, d/2]);
                }
}


// =====================================================================
// SOLID RIBS
// =====================================================================
module ribs_solid() {
    for (sy = [-1, 1]) {
        hull() {
            // spring off the socket flank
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
// DIAMOND TRUSS CUTOUTS  (every roof >= 45 deg -> zero support)
// =====================================================================
module lattice_cutouts() {
    for (i = [0 : LAT_N - 1]) {
        xc    = LAT_X0 + LAT_PX*(i + 0.5);
        avail = lat_avail(xc);
        if (avail >= LAT_MIN_H) {
            hz = min(LAT_HZ_MAX, avail/2);
            hx = min(LAT_HX_MAX, hz/LAT_SLOPE);
            zc = LAT_Z0 + avail/2;
            rotate([90, 0, 0])
                linear_extrude(height = LAT_CUT_Y, center = true)
                    offset(r = LAT_ROUND, $fn = 24)
                        offset(r = -LAT_ROUND)
                            polygon([[xc - hx, zc],
                                     [xc,      zc - hz],
                                     [xc + hx, zc],
                                     [xc,      zc + hz]]);
        }
    }
}


// =====================================================================
// CLAMP BOSSES  (body side: full-width saddle blocks, captive nuts below)
// =====================================================================
// Full width rather than two separate pads: isolated pads only touch the
// socket over a ~6 mm band high on its flank, leaving a tunnel underneath
// and no direct path for bolt load into the bore.  Bridging the gap costs
// about 2 g and turns each station into a solid saddle.
module clamp_bosses() {
    for (bx = CLAMP_BOLT_X)
        translate([bx, 0, 0])
            rrect(BOSS_LX, 2*BOSS_OUTER_Y, BOSS_TOP_Z, EDGE_R);
}

module clamp_boss_cuts() {
    for (bx = CLAMP_BOLT_X)
        for (sy = [-1, 1]) {
            // bolt clearance, all the way through
            translate([bx, sy*BOLT_Y, -e])
                cylinder(d = BOLT_CLR_D, h = BOSS_TOP_Z + 2*e);
            // captive hex nut pocket, opening onto the build plate.
            // Rotated so a FLAT lands square to X - easier nut drop-in.
            translate([bx, sy*BOLT_Y, -e])
                rotate([0, 0, 30])
                    cylinder($fn = 6, d = NUT_AF/cos(30), h = NUT_T + e);
        }
}


// =====================================================================
// BODY  (lower clamp half + butt + cradle + trussed ribs)
// =====================================================================
module body() {
    difference() {
        union() {
            // ---- round body, flat-cut along the bottom (Z = 0) ----
            intersection() {
                union() {
                    // clamp socket (upper half removed further down)
                    translate([0, 0, AXIS_Z])
                        rotate([0, 90, 0])
                            cylinder(d = SOCKET_OD, h = SOCKET_LEN);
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
                    clamp_bosses();
                    // keel: widens the bed footprint under the butt and
                    // gives the cable exit somewhere to pass through
                    translate([(KEEL_X0 + KEEL_X1)/2, 0, 0])
                        rrect(KEEL_X1 - KEEL_X0, KEEL_W, AXIS_Z, EDGE_R);
                }
                translate([-e, -200, 0])
                    cube([CRADLE_X0 + 2*e, 400, 200]);
            }

            // ---- cradle plate ----
            translate([CRADLE_X_CENTRE, 0, 0])
                rrect(CRADLE_L, CRADLE_W, CRADLE_T, EDGE_R);

            // ---- trussed reinforcement ribs ----
            difference() {
                ribs_solid();
                lattice_cutouts();
            }
        }

        // ---- split the socket on the horizontal centreline ----
        translate([-e, -200, AXIS_Z])
            cube([SOCKET_LEN + e, 400, 200]);

        // ---- lower half of the tube bore ----
        translate([-e, 0, AXIS_Z])
            rotate([0, 90, 0])
                cylinder(d = BORE_D, h = TUBE_STOP_X + e);

        // ---- cable: axial teardrop through the stop wall into the butt,
        //      then straight down and out the underside of the butt ----
        teardrop_x(TUBE_STOP_X - e, AXIS_Z, CABLE_BORE_D,
                   SOCKET_STOP_T + CABLE_RUN_X + e);
        translate([SHOULDER_X0 + CABLE_EXIT_X, 0, -e])
            cylinder(d = CABLE_EXIT_D, h = AXIS_Z + 2*e);

        // ---- clamp bolt clearance + captive nut pockets ----
        clamp_boss_cuts();

        // ---- sensor bolt holes + spotfaces ----
        for (p = SENSOR_BOLT_POSITIONS) {
            translate([CRADLE_X_CENTRE + p[0], p[1], -e])
                cylinder(d = SENSOR_BOLT_D, h = CRADLE_T + 2*e);
            translate([CRADLE_X_CENTRE + p[0], p[1],
                       CRADLE_T - SENSOR_SPOTFACE_H])
                cylinder(d = SENSOR_SPOTFACE_D,
                         h = SENSOR_SPOTFACE_H + e);
        }

        // ---- branding engraved into the cradle top (read from +Z) ----
        translate([BRAND_POS_X, 0, CRADLE_T - BRAND_DEPTH])
            linear_extrude(height = BRAND_DEPTH + e)
                text(BRAND_TEXT, size = BRAND_SIZE, font = BRAND_FONT,
                     halign = "center", valign = "center");
    }
}


// =====================================================================
// CAP  (upper clamp half - print split face DOWN)
// =====================================================================
// Local Z = 0 is the split plane AND the tube axis, so the cap's bore is
// a true 180 deg arc.  Printed as modelled: flat face on the bed.
// Shave a shallow plateau off the crown for the branding.  1.5 mm deep
// leaves ~2.6 mm of shell there (bore R 12.43 vs plateau at 15.0), and
// the engraving takes only 0.6 of that.  The plateau is a lens ~14 mm
// wide - "AuPt" at 6 mm cap height clears it with margin.
CAP_FLAT_Z    = SOCKET_OD/2 - 1.5;
CAP_FLAT_LX   = 30;
CAP_FLAT_W    = 14;
CAP_BRAND_DEPTH = 0.6;

module cap() {
    difference() {
        union() {
            // half shell
            intersection() {
                rotate([0, 90, 0])
                    cylinder(d = SOCKET_OD, h = CAP_LEN);
                translate([-e, -200, 0])
                    cube([CAP_LEN + 2*e, 400, 200]);
            }
            // bolt pads
            for (bx = CLAMP_BOLT_X)
                translate([bx, 0, 0])
                    rrect(CAP_PAD_LX, CAP_PAD_W, CAP_PAD_T, EDGE_R);
        }

        // upper half of the tube bore
        translate([-e, 0, 0])
            rotate([0, 90, 0])
                cylinder(d = BORE_D, h = CAP_LEN + 2*e);

        // bolt clearance + head counterbores (open upward - no support)
        for (bx = CLAMP_BOLT_X)
            for (sy = [-1, 1]) {
                translate([bx, sy*BOLT_Y, -e])
                    cylinder(d = BOLT_CLR_D, h = CAP_PAD_T + 2*e);
                translate([bx, sy*BOLT_Y, CAP_PAD_T - BOLT_CBORE_H])
                    cylinder(d = BOLT_CBORE_D, h = BOLT_CBORE_H + e);
            }

        // crown branding plateau (cut UPWARD only) + engraving
        translate([CAP_LEN/2 - CAP_FLAT_LX/2, -CAP_FLAT_W/2, CAP_FLAT_Z])
            cube([CAP_FLAT_LX, CAP_FLAT_W, SOCKET_OD]);
        translate([CAP_LEN/2, 0, CAP_FLAT_Z - CAP_BRAND_DEPTH])
            linear_extrude(height = CAP_BRAND_DEPTH + e)
                text(BRAND_CAP_TEXT, size = BRAND_CAP_SIZE,
                     font = BRAND_FONT, halign = "center",
                     valign = "center");
    }
}


// =====================================================================
// PREVIEW
// =====================================================================
module preview() {
    color("#f2a620") body();
    color("#d98c10") translate([0, 0, AXIS_Z]) cap();

    // sub-arm tube, bottomed against the socket stop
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
if      (PART == "body") body();
else if (PART == "cap")  cap();
else                     preview();
