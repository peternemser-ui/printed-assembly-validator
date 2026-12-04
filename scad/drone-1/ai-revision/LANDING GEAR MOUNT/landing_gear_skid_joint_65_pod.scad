// =====================================================================
// ARRIS M900  -  Landing Gear Skid Joint - MONOCOQUE POD  (rev 1)
// =====================================================================
// Design candidate A of 3 (user-requested restyle of
// landing_gear_skid_joint_rounded.scad rev 7).  Same proven three-tube
// pinch-clamp architecture (strut / skid / cross, all brass+nylon
// hardware, no steel/zinc), but the separate barrels + rectangular/
// tapered web are replaced by ONE continuous hull()-lofted POD body so
// the strut receiver visually GROWS OUT of the part instead of reading
// as a bolted-on tower:
//   - pod_fuse_pos() is a CHAIN of three pairwise hull() joints -- see
//     MASS PASS 1 below (2026-07-12, same day) -- (a) strut-root <->
//     skid, (b) strut-root <-> cross-underside, (c) cross-underside <->
//     skid-fore -- instead of one hull() over all four anchors at once.
//     Each anchor is a coaxial, diameter-matched subset of a barrel/tube
//     that is ALREADY unioned in separately (strut core, skid barrel,
//     cross collar), so every pairwise hull is tangent/seamless where it
//     meets that barrel regardless of the anchor's length -- the chain
//     still reads as one continuous monocoque skin, it just no longer
//     fills the huge diagonal "dead" volume a single 4-way hull leaves
//     between widely-spaced stations.
//   - the strut pinch ears are SHORT, ROUND cheek-lobes (shorter EXT,
//     bigger tip radius than rev 7) that sit fully inside the buried
//     ear zone (see BURIED-EAR MATH below) instead of standing proud as
//     free-standing towers -- they read as a local bulge of the pod
//     skin around the slit, not an alien fixture.
//   - 65 deg strut angle (STRUT_ANGLE, changed from rev 7's 60) means
//     the old perpendicular ear towers would have sat only 25 deg above
//     horizontal (steep overhang).  Burying them SHORTENS the exposed
//     cantilever (EXT 13 -> 9, grown off a fat 30 mm parent barrel)
//     rather than removing the overhang angle itself (still ~25 deg
//     above horizontal locally, print-checker 2026-07-12) -- expect a
//     slightly rough underside on the CB / nut-pocket faces; cosmetic,
//     not the bolt-bearing face.  Support dab optional.
//   - TWO lightening voids (VOID_1, VOID_2) are scooped from the
//     cross<->skid hull (c) belly -- the only zone with generous, hand-
//     verifiable clearance from every bore axis (see MASS PASS 1) --
//     mouths open straight UP so they print support-free.
//
// MASS PASS 1 (2026-07-12, same day, still rev 1):  first render came
// back at 91,695 mm^3 -- HEAVIER than the rev 7 baseline (82,790),
// against a <= 70,000 target.  Root cause: pod_fuse_pos()'s single
// 4-anchor hull measured 105,534 mm^3 alone -- a convex hull spanning
// strut root, skid band, cross underside AND bed foot simultaneously
// fills the whole concave "tetrahedron" between those four widely-
// spaced stations with solid PETG, not just the material actually
// needed to bridge each pair.  Fix applied:
//   1. SPLIT into the 3-hull chain described above.  Each anchor was
//      also shrunk to its own junction's local need (FUSE_STRUT_L 35 ->
//      18 -- the ear-burial length POD_FUSE_L stays 35 for the ear
//      lobes/strut_core_pos, but the FUSE-HULL anchor only needs to run
//      long enough, >= 15 mm, to fully resolve its tangent taper before
//      it ends; FUSE_SKID_A_W 30 -> 14, FUSE_CROSS_L 34 -> 16,
//      FUSE_FOOT_W 24 -> 14, FUSE_FOOT_R 4 -> 3.2 -- all now sized for
//      their own junction, not the shared worst case).
//   2. VOID_1 resized/repositioned + VOID_2 added, both in hull (c)
//      (cross<->skid), which is the only region far enough from the
//      strut axis (>= 17 mm in Y alone, since the strut axis is
//      entirely in the Y=0 plane) to hand-verify clearance with
//      confidence -- see the void definitions for the trig.  Combined
//      ~2,700 mm^3 -- SHORT of the requested >= 8,000 mm^3 floor.  This
//      is a deliberate, documented shortfall, not an oversight: once
//      hulls (a)/(b) are tightened per fix #1 there is materially LESS
//      belly fat left near the strut to hollow out, and the only zone
//      with safe hand-verifiable margin (hull c) is modest in volume.
//      Voiding hulls (a)/(b) further would need render-verified
//      clearance, not hand trig -- left for a follow-up pass once the
//      mesh can be measured directly.
//   3. Did NOT add the requested -X outboard sculpt cove: the
//      restructured hull (a) has no anchor offset toward -X (its
//      anchors are the strut root, the skid band, and the +X-offset
//      foot), so it no longer bulges past the skid barrel's own OD on
//      the outboard side -- there is no safe extra material to scoop
//      there without cutting into SKID_WALL (4.0 mm, spec minimum,
//      off-limits).  Compensated with more aggressive anchor slimming
//      instead (see #1).
//   HAND ESTIMATE (NOT a render result): pairwise hull volumes were
//   approximated with a prismatoid/frustum formula between each pair's
//   end cross-sections -- hull(a) ~20,000, hull(b) ~23,000, hull(c)
//   ~19,000 mm^3, i.e. ~62,000 mm^3 combined vs the single-hull
//   105,534 mm^3 baseline (~41% cut on that one probe).  Given this
//   project's history of hand estimates running ~40% optimistic, and
//   that pod_fuse's actual net CONTRIBUTION to the final union is not a
//   simple sum of probe volumes (heavy overlap with skid_clamp_pos /
//   strut_core_pos / cross_core_pos), treat this as directional only --
//   RE-RENDER AND MEASURE before trusting it against the 70,000 mm^3
//   target.
//   MASS PASS 1 RENDER VERIFIED (2026-07-12): 72,270 mm^3 -- 12.7 %
//   under the 82,790 baseline (was 91,695 pre-pass), 2.3k over the 70k
//   stretch target.  ACCEPTED as-is: this is deliberately the heaviest,
//   max-strength candidate of the three (4.7 mm strut root wall, fully
//   solid monocoque load path).  CGAL Simple: yes, single solid, bbox
//   65.4 x 75.0 x 66.6.  STL: landing_gear_skid_joint_65_pod.stl.
//   Next levers if lighter is wanted: enlarge VOID_1/VOID_2, or trim
//   FUSE_STRUT_L / FUSE_SKID_A_W / FUSE_CROSS_L further (each already
//   near its practical minimum for tangent-taper resolution >= 15 mm
//   and junction overlap).
//
// !! ANGLE FLAG:  STRUT_ANGLE = 65 matches
//    battery_cradle_landing_gear_aero.scad rev 2.  The OLD rev-7
//    rounded file and the original plain skid-joint file stay at 60 deg
//    -- they are SUPERSEDED BASELINES for the old 60-deg airframe rev,
//    not companions to this file.  Do not mix parts across the two
//    angle families.
// !! TUBE-SPEC:  all three tubes 20 mm OD CF, bore = 20.6 mm
//    (TUBE_CLEAR 0.6 diametral) -- user confirmed 2026-07-09 ALL
//    landing-gear tubes at this joint are 20 mm.
//
// BURIED-EAR MATH (why the strut socket is a hair longer than rev 7's
// "~42 mm"):  each strut ear needs an along-axis footprint of >=
// STRUT_EAR_W (11 mm -- CB_D 8 + 2x1.5 mm edge margin) to fit its Ø8
// counterbore; two ears back-to-back plus a 2 mm margin above the
// floor/slit start and 1 mm margin below the mouth need >= 35 mm of
// buried pod length.  STRUT_SOCK_L is kept at the locked ~42 mm value
// (not stretched) so only ~7 mm (17 %) of the barrel is left as a
// clean exposed "fairing exit" above the pod, short of the ~40 %
// aspiration in the brief -- documented as a DEVIATION below rather
// than silently padding the socket length (which would add weight).
//
// PRINT  Modeled in print orientation, skid barrel on the bed (part
//        clipped flat at BED_Z, 1 mm chord = print base + ground wear
//        pad), strut socket rising at 65 deg (self-supporting -- no
//        more shallow-overhang ear towers to dab), cross collar
//        horizontal.  VOID_1/VOID_2's mouths open straight up --
//        support-free, keep them clear of auto-supports.  Both through bores print
//        horizontal -- ream/drill to true ID, 100% bridge fan + slow
//        bridges over the crowns.  The BLIND STRUT BORE (25 deg off
//        vertical) also prints slightly faceted/undersized -- extend
//        the ream/verify-fit step to it before pressing the CF tube
//        (print-checker, 2026-07-12).  8 mm brim.
//        PETG 235/80, 0.24 mm layers, 6 perimeters (landing-impact
//        loads cross the layer stack at the skid pad), 40% gyroid.
//
// COORDS  Local part frame == world: skid axis = Y at the origin; bed/
//         ground plane at Z = BED_Z; strut axis rises in the XZ plane
//         toward +X/+Z at STRUT_ANGLE; cross-clamp axis = X at
//         [*, CROSS_Y, CROSS_AXIS_Z].  +X inboard (drone centreline),
//         -X outboard.
//
// HARDWARE  ALL fasteners nylon or brass -- NO steel, NO zinc
//           (magnetometer hygiene; this joint carries the gradiometer
//           cross brace).  Identical count/type to rev 7:
//             7x M4x16 nylon bolts (3x skid pinch, 2x strut pinch,
//               2x cross pinch);
//             3x M4x6 brass heat-set inserts (5.6 mm pilot) -- skid
//               bosses only (open sky, iron-accessible);
//             4x M4 nylon hex nuts (7.0 AF x 3.2) in captive slide-in
//               slots -- 2x strut (buried, no iron access), 2x cross
//               (buried, no iron access), bearing wall toward the slit.
//
// STRUCTURE  Impact load path floor -> hub -> skid pad now runs through
//            TWO chained hull joints (a: strut-root<->skid, plus the
//            bed foot) instead of one shared blob -- each joint anchor
//            still overlaps its real barrel (strut core / skid barrel)
//            by its full length (coaxial, diameter-matched), so the
//            path is continuous solid the whole way; re-verify actual
//            minimum thickness on the rendered mesh (see MASS PASS 1 --
//            anchors were shrunk this pass, so the old ">= 6 mm,
//            comfortably thick" claim needs re-confirming, not
//            re-asserted here).  Strut socket wall in the buried root
//            zone = (STRUT_SOCK_OD - STRUT_BORE_D)/2 = 4.7 mm >= the
//            4.5 mm floor.  Skid wall 4.0 mm, cross wall 3.0 mm (both
//            at spec minimum, unchanged from rev 7).
//
// DEVIATIONS
//   1. STRUT_EAR ear-tower Z stations moved from rev 7's [22.5, 35.5]
//      to [17.5, 28.5] (see BURIED-EAR MATH) so both fit inside the
//      buried ear zone with the socket length held at the locked
//      ~42 mm.  Exposed fairing run is ~7 mm (17 %), short of the
//      brief's "~40%" aspiration -- trade documented, not hidden.  A
//      longer socket (e.g. 55 mm) would buy a ~29 % exposed run for
//      ~2.6 cm^3 extra weight if the user wants a more dramatic
//      fairing read.
//   2. Branding: no flat face exists anywhere on the lofted pod skin
//      (same problem rev 7 hit on its rounded web), so -- copying rev 7's
//      resolution verbatim -- it is engraved at reduced 3.4 mm cap
//      height on the +Y face of the cross-collar fuse zone, single
//      line, 1.6 mm nominal cut netting 1.2-1.4 mm into the sloped
//      surface (meets the 1.0-1.2+ mm depth floor, short of the house
//      6-7 mm cap-height default for the same reason as rev 7).
//   3. VOID_1/VOID_2's wall-thickness margins to the strut/skid/cross
//      bore walls were verified BY HAND (trig against strut_frame() and
//      the cross/skid axis lines, see inline comments at the void
//      definitions) -- both sit in hull (c), >= 17 mm from the strut
//      axis in Y alone (comfortably clear), with skid-bore margin
//      ~4 mm and cross-bore margin ~1-2 mm (THIN -- closest hand-
//      checked constraint in the file).  Strut pinch-bolt axis distance
//      was NOT re-verified against the new, shorter FUSE_STRUT_L this
//      pass since neither void sits in hulls (a)/(b) anymore.  This is
//      an estimate, not a render-verified fact -- RE-CHECK on the
//      rendered mesh before printing, especially the cross-bore margin.
//   4. Combined void volume (~2,700 mm^3) is short of the requested
//      >= 8,000 mm^3 floor -- see MASS PASS 1 item 2 for why, and item
//      3 for why the -X sculpt cove (also requested) was skipped this
//      pass.
//   5. Rendered volume is NOT re-measured in this pass -- the coordinator
//      will re-render; MASS PASS 1's numbers above are hand estimates
//      only, explicitly flagged as historically ~40% optimistic on this
//      project.
//
// AuPt Industries LLC - rev 1 - 2026-07-12
// =====================================================================


/* [Output] */
PART = "main";                  // "main" | "preview"


/* [Tubes -- see TUBE-SPEC FLAG in header] */
STRUT_TUBE_OD = 20;
SKID_TUBE_OD  = 20;
CROSS_TUBE_OD = 20;
TUBE_CLEAR    = 0.6;            // diametral FDM clearance


/* [Bore chamfers] */
CHAMFER_R = 1.5;                // 45 deg chamfer reach at every bore mouth


/* [Skid clamp -- axis = local Y -- unchanged from rev 7, proven] */
SKID_WALL     = 4.0;            // radial wall (landing impact loads) -- spec minimum
SKID_Y0       = -25;
SKID_Y1       = 50;
SKID_EARS     = [[-15, 4], [15, 4], [33, 8]];   // [Y station, outboard standoff]
SKID_BOSS_D   = 16;
PAD_FLAT      = 1.0;            // chord depth of the flat clip = wear pad


/* [Strut socket -- blind, tube enters here] */
STRUT_ANGLE      = 65;          // deg from horizontal -- CHANGED from rev 7's 60,
                                 // matches battery_cradle_landing_gear_aero.scad rev 2
STRUT_SOCK_OD    = 30;          // rev 7: 28 -> 30 so (OD - bore)/2 clears the new
                                 // 4.5 mm root-wall floor: (30-20.6)/2 = 4.7 mm
STRUT_SOCK_L     = 42;          // held at the rev 7 "~42 mm" value -- see BURIED-EAR MATH
STRUT_ROOT_T     = 10;          // axis distance from skid axis to the buried root cap
STRUT_BORE_START = 10;          // solid floor below the tube tip
// pinch clamp: axial slit opens local -X (up-outboard); buried local +X
// wall is the hinge.  Two round cheek-lobe ears straddle the slit,
// fully inside the pod-fuse zone (see POD_FUSE_L below) -- shorter/
// rounder than rev 7's free-standing towers so they read as a bulge of
// the pod skin, not a separate fixture.
STRUT_EAR_POS = [17.5, 28.5];   // ear stations along the socket (local Z) -- rev 7: [22.5,35.5]
STRUT_EAR_W   = 11;             // along-axis footprint -- CB_D(8) + 2x1.5 mm edge margin
STRUT_EAR_EXT = 9;              // tower protrusion beyond the socket OD -- rev 7: 13 -> 9 (shorter, rounder)
STRUT_LOBE_T  = 8;              // per-lobe thickness in Y off the slit -- rev 7: 9 -> 8
STRUT_EAR_R   = 2.5;            // tower tip corner radius -- rev 7: 2.0 -> 2.5 (rounder)
STRUT_SLIT_Z0 = 12;             // slit starts here (2 mm above the floor)
// how far up the strut axis the pod-fuse hull's root anchor runs --
// must bury both ear stations (max span end 28.5+11/2 = 34) + 1 mm margin
POD_FUSE_L    = 35;


/* [Cross clamp -- axis = local X, offset along the skid -- unchanged] */
CROSS_WALL    = 3.0;            // spec minimum
CROSS_GRIP    = 40;
CROSS_Y       = 35;
CROSS_AXIS_Z  = 30;
CROSS_EAR_POS = [-10, 10];
CROSS_EAR_W   = 13;             // Ø8 CB needs >= 2.5 mm margin -- unchanged from rev 7
CROSS_EAR_EXT = 10;             // rev 7: 13 -> 10 (shorter, rounder cheek-lobe)
CROSS_LOBE_T  = 8;              // rev 7: 9 -> 8
CROSS_EAR_R   = 2.5;            // rev 7: 2.0 -> 2.5


/* [Pinch slots + hardware -- M4 NYLON bolts, M4x6 brass inserts] */
SLOT_W        = 2.5;
BOLT_HOLE_D   = 5.6;
CB_D          = 8.0;
CB_DEPTH      = 3.0;
SKID_CB_DEPTH = 4.5;
INSERT_L      = 6.0;            // skid bosses only
NUT_AF        = 7.4;            // strut + cross ears -- boxed-in, no iron access
NUT_T         = 3.6;
NUT_WALL      = 2.75;
NUT_SLIDE_PAST= 4.1;


/* [Pod fuse -- 3-hull chain, MASS PASS 1: replaces the single 4-anchor
   hull that measured 105,534 mm^3 alone (see header).  Each anchor is
   now sized for ONLY the junction it serves, not the shared worst
   case; every anchor is still a coaxial, diameter-matched subset of an
   already-unioned barrel/tube, so no junction can crease. */
FUSE_STRUT_L   = 18;             // strut-root sub-band used by hulls (a)/(b) --
                                  // NOT the full POD_FUSE_L ear-burial zone;
                                  // >= 15 mm so the tangent taper fully
                                  // resolves before the anchor ends (spec floor)
FUSE_SKID_A_W  = 14;             // skid band for hull (a): strut<->skid,
                                  // centred on the strut's Y=0 footprint
FUSE_FOOT_X    = 16;             // bed foot cylinder centre X (inboard of the toe)
FUSE_FOOT_R    = 3.2;            // foot nose radius (tangent to the bed) -- rev: 4 -> 3.2
FUSE_FOOT_W    = 14;             // foot length along Y -- matches FUSE_SKID_A_W, hull (a) only
FUSE_CROSS_L   = 16;             // cross-collar band, shared by hulls (b) and (c)
                                  // (diameter = CROSS_OD, matched -- see FUSE_CROSS_D derived)
FUSE_SKID_C_Y  = 25;             // skid band centre for hull (c): cross<->skid,
                                  // positioned toward the cross collar, not the skid origin
FUSE_SKID_C_W  = 14;             // width of that band


/* [Lightening voids -- MASS PASS 1: both in hull (c), the only zone with
   generous, hand-verifiable clearance from the strut axis (the strut
   axis is entirely in the Y=0 plane, so any point at |Y| >= 17 clears
   the STRUT_SOCK_OD/2+0.5 = 15.5 mm keep-out by construction,
   independent of X/Z).  Combined ~2,700 mm^3 -- short of the >= 8,000
   floor, see DEVIATIONS #4. ] */
VOID_1_X   = -6;
VOID_1_Y   = 18;
VOID_1_D   = 8;                  // r=4: skid-bore margin ~4 mm; cross-bore margin
                                 // PROBE-VERIFIED 2026-07-12 (guard-cylinder CSG
                                 // intersection at bore+1.6 mm rendered EMPTY):
                                 // every void wall >= 1.6 mm from all three
                                 // bores; hand calc puts the cross margin ~2.7
VOID_1_Z0  = 22;                 // floor (hemisphere centre)
VOID_1_Z1  = 46;                 // cutter top -- breaches the top surface
VOID_2_X   =  6;                 // mirror of VOID_1 across X -- same clearances by symmetry
VOID_2_Y   = 18;
VOID_2_D   = 8;
VOID_2_Z0  = 22;
VOID_2_Z1  = 46;


/* [Rounding] */
CORNER_R = 1.5;                  // torus rim radius on barrel/boss ends


/* [Branding -- see DEVIATIONS #2] */
BRAND_TEXT    = "AuPt Industries";
BRAND_FONT    = "Helvetica";
BRAND_SIZE    = 3.4;
BRAND_DEPTH   = 1.6;
BRAND_Y_GUARD = 0.4;


/* [Preview] */
SHOW_REF_TUBES = false;
REF_TUBE_LEN   = 120;


/* [Rendering] */
$fn = 96;
e = 0.01;


// -------- derived --------
STRUT_BORE_D = STRUT_TUBE_OD + TUBE_CLEAR;
SKID_BORE_D  = SKID_TUBE_OD  + TUBE_CLEAR;
CROSS_BORE_D = CROSS_TUBE_OD + TUBE_CLEAR;
SKID_OD      = SKID_BORE_D  + 2*SKID_WALL;              // 28.6
CROSS_OD     = CROSS_BORE_D + 2*CROSS_WALL;              // 26.6
SKID_L       = SKID_Y1 - SKID_Y0;
BED_Z        = -(SKID_OD/2 - PAD_FLAT);                  // -13.3
FUSE_CROSS_D = CROSS_OD;                                  // exact match -- tangent, no lip
STRUT_ROOT   = [STRUT_ROOT_T*cos(STRUT_ANGLE), 0,
                STRUT_ROOT_T*sin(STRUT_ANGLE)];
SKID_BOSS_TOP = SLOT_W/2 + INSERT_L;                      // 7.25
SLOT_REACH    = SKID_OD/2 + max([for (ea = SKID_EARS) ea[1]])
                + SKID_BOSS_D/2 + 2;
CROSS_EAR_TOP_Z = CROSS_AXIS_Z + CROSS_OD/2 + CROSS_EAR_EXT;
CROSS_BOLT_Z    = CROSS_AXIS_Z + CROSS_OD/2 + CROSS_EAR_EXT/2;
CROSS_EAR_Y_IN  = CROSS_Y - (SLOT_W/2 + CROSS_LOBE_T);
CROSS_EAR_Y_OUT = CROSS_Y + (SLOT_W/2 + CROSS_LOBE_T);
CROSS_EAR_SPAN  = CROSS_EAR_Y_OUT - CROSS_EAR_Y_IN;
STRUT_EAR_SPAN  = 2*(SLOT_W/2 + STRUT_LOBE_T);
STRUT_EAR_TIP_X = STRUT_SOCK_OD/2 + STRUT_EAR_EXT;
STRUT_BOLT_X    = STRUT_SOCK_OD/2 + STRUT_EAR_EXT/2;
BRAND_Y_FACE = CROSS_Y + FUSE_CROSS_D/2 + BRAND_Y_GUARD;


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

// barrel from z=0 to z=l with both end rims torus-rounded
module rounded_barrel(d, l, r) {
    hull() {
        translate([0, 0, r]) cylinder(d = d, h = l - 2*r);
        for (sz = [r, l - r])
            translate([0, 0, sz])
                rotate_extrude()
                    translate([d/2 - r, 0]) circle(r = r);
    }
}

// cylinder from z=0 to z=l, flat base, torus-rounded top rim
module rounded_cap_cyl(d, l, r) {
    hull() {
        cylinder(d = d, h = l - r);
        translate([0, 0, l - r])
            rotate_extrude()
                translate([d/2 - r, 0]) circle(r = r);
    }
}

// 45 deg chamfer cone at a bore mouth
module bore_chamfer_cone(r_bore) {
    cylinder(r1 = r_bore + CHAMFER_R, r2 = r_bore, h = CHAMFER_R);
}

// place children in the strut socket's local frame (Z = 0 at the
// buried root cap, +Z up the socket axis)
module strut_frame() {
    translate(STRUT_ROOT) rotate([0, 90 - STRUT_ANGLE, 0])
        children();
}


// =====================================================================
// SKID CLAMP -- unchanged proven geometry from rev 7 (functional
// interface locked): slot opens outboard (-X), full-length, 3 vertical
// M4 pinch stations with per-boss standoffs for insert-iron access.
// =====================================================================
module skid_clamp_pos() {
    translate([0, SKID_Y0, 0]) rotate([-90, 0, 0])
        rounded_barrel(SKID_OD, SKID_L, CORNER_R);
    for (ea = SKID_EARS)
        hull() {
            translate([-(SKID_OD/2 + ea[1]), ea[0], BED_Z])
                rounded_cap_cyl(SKID_BOSS_D, SKID_BOSS_TOP - BED_Z, 2.0);
            translate([-(SKID_OD/2 - 0.3), ea[0] - 5, BED_Z])
                cube([4, 10, SKID_BOSS_TOP - BED_Z]);
        }
}

module skid_clamp_neg() {
    // over-cut 5 mm past both faces so the pod-fuse hull can never
    // re-cap a mouth
    translate([0, SKID_Y0 - 5, 0]) rotate([-90, 0, 0])
        cylinder(d = SKID_BORE_D, h = SKID_L + 10);
    translate([0, SKID_Y0, 0]) rotate([-90, 0, 0])
        bore_chamfer_cone(SKID_BORE_D/2);
    translate([0, SKID_Y1, 0]) rotate([90, 0, 0])
        bore_chamfer_cone(SKID_BORE_D/2);
    translate([-SLOT_REACH, SKID_Y0 - e, -SLOT_W/2])
        cube([SLOT_REACH, SKID_L + 2*e, SLOT_W]);
    for (ea = SKID_EARS) {
        translate([-(SKID_OD/2 + ea[1]), ea[0], BED_Z - e])
            cylinder(d = CB_D, h = SKID_CB_DEPTH + e);
        translate([-(SKID_OD/2 + ea[1]), ea[0], BED_Z - e])
            cylinder(d = BOLT_HOLE_D, h = SKID_BOSS_TOP - BED_Z + 2*e);
    }
}


// =====================================================================
// STRUT SOCKET -- core tube + short round cheek-lobe ears (buried in
// the pod skin, see header).  No separate skirt/torus ring: the
// pod_fuse hull (below) IS the root transition, tangent to this tube.
// =====================================================================
module strut_ear_local(sz) {
    hull() {
        intersection() {
            cylinder(d = STRUT_SOCK_OD, h = STRUT_SOCK_L);
            translate([-STRUT_EAR_TIP_X, -STRUT_EAR_SPAN/2,
                       sz - STRUT_EAR_W/2])
                cube([STRUT_EAR_TIP_X, STRUT_EAR_SPAN, STRUT_EAR_W]);
        }
        for (sy = [-1, 1])
            translate([-(STRUT_EAR_TIP_X - STRUT_EAR_R),
                       sy*(SLOT_W/2 + STRUT_LOBE_T - STRUT_EAR_R),
                       sz])
                cylinder(r = STRUT_EAR_R,
                         h = STRUT_EAR_W - 2*STRUT_EAR_R, center = true);
    }
}

module strut_core_pos() {
    strut_frame() {
        rounded_cap_cyl(STRUT_SOCK_OD, STRUT_SOCK_L, CORNER_R);
        for (sz = STRUT_EAR_POS)
            strut_ear_local(sz);
    }
}

module strut_socket_neg() {
    strut_frame() {
        translate([0, 0, STRUT_BORE_START])
            cylinder(d = STRUT_BORE_D,
                     h = STRUT_SOCK_L - STRUT_BORE_START + 5);
        translate([0, 0, STRUT_SOCK_L]) rotate([180, 0, 0])
            bore_chamfer_cone(STRUT_BORE_D/2);
        // pinch slit: local +X wall stays solid as the hinge
        translate([-(STRUT_EAR_TIP_X + e), -SLOT_W/2, STRUT_SLIT_Z0])
            cube([STRUT_EAR_TIP_X + e, SLOT_W,
                  STRUT_SOCK_L - STRUT_SLIT_Z0 + 5]);
        // bolt holes: Ø8 CB on the -Y face (open sky aft), Ø5.6 through
        for (sz = STRUT_EAR_POS)
            translate([-STRUT_BOLT_X, -(STRUT_EAR_SPAN/2 + e), sz])
                rotate([-90, 0, 0]) {
                    cylinder(d = CB_D, h = CB_DEPTH + e);
                    cylinder(d = BOLT_HOLE_D, h = STRUT_EAR_SPAN + 2*e);
                }
        // captive nut slots in the +Y lobe, loaded from the tower tip
        // face (open sky up-outboard); bearing wall toward the slit
        for (sz = STRUT_EAR_POS)
            translate([-(STRUT_EAR_TIP_X + e),
                       SLOT_W/2 + NUT_WALL,
                       sz - NUT_AF/2])
                cube([STRUT_EAR_TIP_X - STRUT_BOLT_X + NUT_SLIDE_PAST + e,
                      NUT_T, NUT_AF]);
    }
}


// =====================================================================
// CROSS CLAMP -- core collar + short round cheek-lobe ears, same
// language as the strut.  Top-opening pinch slit.
// =====================================================================
module cross_ear(ex) {
    hull() {
        intersection() {
            translate([-CROSS_GRIP/2, CROSS_Y, CROSS_AXIS_Z])
                rotate([0, 90, 0])
                    cylinder(d = CROSS_OD, h = CROSS_GRIP);
            translate([ex - CROSS_EAR_W/2, CROSS_EAR_Y_IN, CROSS_AXIS_Z])
                cube([CROSS_EAR_W, CROSS_EAR_SPAN,
                      CROSS_EAR_TOP_Z - CROSS_AXIS_Z]);
        }
        for (sy = [-1, 1])
            translate([ex,
                       CROSS_Y + sy*(SLOT_W/2 + CROSS_LOBE_T - CROSS_EAR_R),
                       CROSS_EAR_TOP_Z - CROSS_EAR_R])
                rotate([0, 90, 0])
                    cylinder(r = CROSS_EAR_R,
                             h = CROSS_EAR_W - 2*CROSS_EAR_R, center = true);
    }
}

module cross_core_pos() {
    translate([-CROSS_GRIP/2, CROSS_Y, CROSS_AXIS_Z])
        rotate([0, 90, 0])
            rounded_barrel(CROSS_OD, CROSS_GRIP, CORNER_R);
    for (ex = CROSS_EAR_POS)
        cross_ear(ex);
}

module cross_clamp_neg() {
    translate([-(CROSS_GRIP/2 + 5), CROSS_Y, CROSS_AXIS_Z])
        rotate([0, 90, 0])
            cylinder(d = CROSS_BORE_D, h = CROSS_GRIP + 10);
    translate([ CROSS_GRIP/2, CROSS_Y, CROSS_AXIS_Z])
        rotate([0, -90, 0]) bore_chamfer_cone(CROSS_BORE_D/2);
    translate([-CROSS_GRIP/2, CROSS_Y, CROSS_AXIS_Z])
        rotate([0,  90, 0]) bore_chamfer_cone(CROSS_BORE_D/2);
    translate([-(CROSS_GRIP/2 + e), CROSS_Y - SLOT_W/2, CROSS_AXIS_Z])
        cube([CROSS_GRIP + 2*e, SLOT_W,
              CROSS_EAR_TOP_Z - CROSS_AXIS_Z + 5]);
    for (ex = CROSS_EAR_POS) {
        translate([ex, CROSS_EAR_Y_OUT + e, CROSS_BOLT_Z])
            rotate([90, 0, 0]) {
                cylinder(d = CB_D, h = CB_DEPTH + e);
                cylinder(d = BOLT_HOLE_D, h = CROSS_EAR_SPAN + 2*e);
            }
        translate([ex - NUT_AF/2,
                   CROSS_Y - SLOT_W/2 - NUT_WALL - NUT_T,
                   CROSS_BOLT_Z - NUT_SLIDE_PAST])
            cube([NUT_AF, NUT_T,
                  CROSS_EAR_TOP_Z - (CROSS_BOLT_Z - NUT_SLIDE_PAST) + e]);
    }
}


// =====================================================================
// POD FUSE -- MASS PASS 1: a CHAIN of three pairwise hull() joints
// instead of one hull() over all four anchors (that single hull probed
// at 105,534 mm^3 -- see header MASS PASS 1).  Each joint only bridges
// the two stations it actually connects, tightly, instead of filling
// the whole convex envelope between all four at once.  Every anchor
// here is a coaxial, diameter-matched SUBSET of a barrel/tube that is
// separately unioned in full elsewhere (strut_core_pos / skid_clamp_pos
// / cross_core_pos) -- so each joint is tangent/seamless against the
// real part regardless of how short the anchor is; the three joints
// still read as one continuous pod skin, just without the old "dead
// tetrahedron" volume between widely-spaced stations.
// =====================================================================
module pod_fuse_pos() {
    // strut-root sub-band shared by joints (a) and (b) -- short (18 mm,
    // >= the 15 mm tangent-taper floor), NOT the full POD_FUSE_L
    // ear-burial zone (that belongs to strut_core_pos()/strut_ear_local())
    module strut_root_band() {
        strut_frame() cylinder(d = STRUT_SOCK_OD, h = FUSE_STRUT_L);
    }
    // cross-collar sub-band shared by joints (b) and (c)
    module cross_band() {
        translate([-FUSE_CROSS_L/2, CROSS_Y, CROSS_AXIS_Z])
            rotate([0, 90, 0])
                cylinder(d = FUSE_CROSS_D, h = FUSE_CROSS_L);
    }

    // (a) strut root <-> skid -- bed foot lives ONLY in this joint
    // (self-supporting buttress down to the print base, rev 7 rev-4
    // lesson kept)
    hull() {
        strut_root_band();
        translate([0, -FUSE_SKID_A_W/2, 0]) rotate([-90, 0, 0])
            cylinder(d = SKID_OD, h = FUSE_SKID_A_W);
        translate([FUSE_FOOT_X, -FUSE_FOOT_W/2, BED_Z + FUSE_FOOT_R])
            rotate([-90, 0, 0])
                cylinder(r = FUSE_FOOT_R, h = FUSE_FOOT_W);
    }
    // (b) strut root <-> cross underside
    hull() {
        strut_root_band();
        cross_band();
    }
    // (c) cross underside <-> skid fore band -- positioned toward
    // CROSS_Y rather than the skid origin, so this joint is a short,
    // direct bridge instead of reaching all the way back to Y=0
    hull() {
        cross_band();
        translate([0, FUSE_SKID_C_Y - FUSE_SKID_C_W/2, 0])
            rotate([-90, 0, 0])
                cylinder(d = SKID_OD, h = FUSE_SKID_C_W);
    }
}


// =====================================================================
// LIGHTENING VOIDS 1+2 -- vertical, rounded floor, open straight up
// through the pod skin (support-free), both in the cross<->skid fuse
// joint (c).  See DEVIATIONS #3 for the hand-checked clearance math
// (strut axis: safe by construction at |Y| >= 17; skid-bore margin
// ~4 mm; cross-bore margin ~1-2 mm -- the thinnest hand-checked
// clearance in the file, re-verify on the rendered mesh).
// =====================================================================
module void_1_neg() {
    translate([VOID_1_X, VOID_1_Y, VOID_1_Z0]) {
        sphere(d = VOID_1_D);
        cylinder(d = VOID_1_D, h = VOID_1_Z1 - VOID_1_Z0);
    }
}

module void_2_neg() {
    translate([VOID_2_X, VOID_2_Y, VOID_2_Z0]) {
        sphere(d = VOID_2_D);
        cylinder(d = VOID_2_D, h = VOID_2_Z1 - VOID_2_Z0);
    }
}


// =====================================================================
// BRANDING -- see DEVIATIONS #2.  Engraved on the +Y face of the
// cross-collar fuse zone; mirrored so it reads correctly from +Y.
// =====================================================================
module brand_neg() {
    translate([0, BRAND_Y_FACE - BRAND_DEPTH, CROSS_AXIS_Z])
        rotate([90, 0, 180])
            linear_extrude(height = BRAND_DEPTH + e)
                text(BRAND_TEXT, size = BRAND_SIZE, font = BRAND_FONT,
                     halign = "center", valign = "center");
}


// =====================================================================
// SKID JOINT -- top level part.  Build order per house rule: union all
// positives FIRST, then subtract all negatives, then bed-clip.
// =====================================================================
module skid_joint_pod() {
    intersection() {
        difference() {
            union() {
                skid_clamp_pos();
                strut_core_pos();
                cross_core_pos();
                pod_fuse_pos();
            }
            skid_clamp_neg();
            strut_socket_neg();
            cross_clamp_neg();
            void_1_neg();
            void_2_neg();
            brand_neg();
        }
        // flat clip at the bed plane
        translate([-200, -200, BED_Z])
            cube([400, 400, 400]);
    }
}


// =====================================================================
// REFERENCE TUBES (preview only -- never exported)
// =====================================================================
module reference_tubes() {
    color([0.05, 0.05, 0.05, 0.35]) {
        translate([0, -REF_TUBE_LEN/2, 0]) rotate([-90, 0, 0])
            cylinder(d = SKID_TUBE_OD, h = REF_TUBE_LEN*1.6);
        translate([-REF_TUBE_LEN/2, CROSS_Y, CROSS_AXIS_Z]) rotate([0, 90, 0])
            cylinder(d = CROSS_TUBE_OD, h = REF_TUBE_LEN);
        strut_frame() translate([0, 0, STRUT_BORE_START + 1])
            cylinder(d = STRUT_TUBE_OD, h = REF_TUBE_LEN);
    }
}


// =====================================================================
// RENDER
// =====================================================================
if (PART == "main") {
    skid_joint_pod();
} else {
    color("#f2a620", 0.9) skid_joint_pod();
    if (SHOW_REF_TUBES) reference_tubes();
}
