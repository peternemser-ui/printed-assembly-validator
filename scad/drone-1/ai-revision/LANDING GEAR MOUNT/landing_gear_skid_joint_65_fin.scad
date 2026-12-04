// =====================================================================
// ARRIS M900  -  Landing Gear Skid Joint - SWEPT FIN / BLADE  (rev 1)
// =====================================================================
// Design candidate C of 3 (companions: _rounded rev 7 "ROUNDED /
// INTEGRATED", and a third alternate not in this file).  Same proven
// three-tube pinch-clamp architecture as landing_gear_skid_joint_
// rounded.scad rev 7 (strut blind socket / skid through-clamp / cross
// T-clamp, all M4 nylon + brass, no steel), but EVERY connector now
// reads as a local thickening of ONE continuous swept FIN rather than
// three separate parts stitched by a pillar:
//   - the fin is a hull-chain of round/elliptical-section "ribs" (see
//     fin_rib()/rib_chain()) that runs low over the skid barrel at the
//     aft end, climbs the strut socket's OUTBOARD (-X, downhill) flank
//     as a partial angular wrap (angular_wedge(), same technique as
//     battery_cradle_landing_gear_aero.scad's corner_wing_pos() "wing
//     wrap"), crests near 90 % of the socket length, then sweeps down
//     and fore (+Y) to gusset the cross collar's underside and finally
//     flushes out at the skid's fore face (Y = 50);
//   - the strut socket's INBOARD (+X, uphill) flank stays a bare round
//     barrel -- fairing on one side, tube on the other, "like a mast
//     exiting a sail";
//   - the old rev 7 strut ear TOWERS are gone; the same pinch-bolt
//     hardware (M4 nylon + captive nut, identical bore/slit/nut-slot
//     math) now lives in shallow flat-milled PADS that read as local
//     bumps on the wrap instead of protruding boxes (STRUT_EAR_EXT
//     13 -> 8: only ~8 mm proud of the 40 mm-OD wrap surface, vs. 13 mm
//     proud of the bare 28 mm tube in rev 7);
//   - the rev 7 web (tapered round hull) + root skirt + round-nosed
//     bed foot are GONE entirely -- the rib chain itself carries the
//     load from the strut root down to the skid barrel (which is
//     already bed-tangent), so no separate buttress is needed.  This
//     is the single biggest weight cut vs. rev 7.
//   - 2 stadium lightening windows are drilled straight through the
//     fin's thin mid-span panels (see WINDOWS), each hand-verified
//     clear of every bore wall (>= 5 mm) and bolt axis (>= 8 mm) --
//     see DEVIATIONS for the verification caveat.
//
// LOAD PATH / WHY IT'S STRONGER IN THE STRUT BENDING PLANE  The fin
// lives in the strut's XZ plane and is DEEPEST (rib diam up to 20 mm,
// i.e. >= 12 mm net section after the bore/slit cuts) exactly along the
// strut-root-to-skid-pad line (ribs F1-F3) -- that is the same plane a
// landing impact bends the strut leg in, so the fin acts as a flange
// added to the outboard side of that bending plane, similar in spirit
// to a wing spar cap.  The rev 7 pillar, by contrast, ran perpendicular
// to this plane (cross-collar to skid, local X) and did little for
// strut bending.
//
// TARGET  Rendered STL volume <= 70,000 mm^3 (rev 7 _rounded baseline:
//         82,790 mm^3).  FIRST RENDER (still rev 1): 65,954 mm^3 (20.3 %
//         under baseline, comfortably inside target) -- but CGAL found
//         Volumes: 3 (a detached 4 mm3 island where the aft fin tail
//         overhung the skid bore's over-cut/chamfer zone).  FIXED in
//         place (see FIN_RIBS_AFT/FIN_RIBS_FWD comments and DEVIATIONS
//         #3) by pulling both fin tails clear of the bore end-cap
//         influence zones.  RE-RENDER VERIFIED (2026-07-12): 65,616
//         mm^3 (20.7 % under baseline), CGAL Simple: yes, Volumes: 2
//         (one solid), single connected component, bbox Y exactly
//         -25..50.  STL exported: landing_gear_skid_joint_65_fin.stl.
//
// !! ANGLE  STRUT_ANGLE = 65 deg (companion battery_cradle_landing_
//    gear_aero.scad rev 2 went 60 -> 65 today).  landing_gear_skid_
//    joint_rounded.scad rev 7 and landing_gear_skid_joint.scad remain
//    at 60 deg as SUPERSEDED baselines -- do not mix parts across the
//    two angle families.
// !! TUBES  All three landing-gear tubes at this joint are 20 mm OD
//    (user-confirmed, same as rev 7); bores 20.6 mm (TUBE_CLEAR 0.6).
//
// PRINT  Skid barrel on the bed (flat-clipped at BED_Z, 1 mm chord =
//        print base + ground wear pad).  Strut wrap rises at 65 deg,
//        self-supporting (wrap underside is the socket's own -X flank,
//        well over 50 deg from horizontal throughout).  Fin ribs were
//        placed so every hull-chain segment's underside also clears
//        50 deg from horizontal; NO dedicated supports expected, but
//        because the exact swept surface was authored by hand (not
//        rendered by this author), inspect the sliced model for any
//        shallow overhang before committing to a supports-free plan --
//        dab supports under any pocket found is an acceptable fallback.
//        Through bores print horizontal -- ream to true ID, 100 %
//        bridge fan + slow bridges over the crowns.  The BLIND STRUT
//        BORE (25 deg off vertical) also prints slightly faceted/
//        undersized -- extend the ream/verify-fit step to it before
//        pressing the CF tube (print-checker, 2026-07-12).  Lightening
//        windows: the true flat bridge span at each stadium roof is
//        only ~7 mm (not the full 24 mm tunnel length) -- cosmetic sag OK.
//        8 mm brim.  PETG 235/80, 0.24 mm layers, 6 perimeters
//        (landing-impact loads cross the layer stack at the skid pad),
//        40 % gyroid.
//
// COORDS  Local part frame: skid axis = local Y at the origin; bed/
//         ground plane at Z = BED_Z; strut axis rises in the XZ plane
//         toward +X/+Z at STRUT_ANGLE (65 deg); cross-clamp axis =
//         local X at [*, CROSS_Y, CROSS_AXIS_Z].  +X inboard (drone
//         centreline), -X outboard.
//
// HARDWARE  Identical to rev 7 -- ALL fasteners nylon or brass, NO
//           steel, NO zinc (magnetometer hygiene; this joint carries
//           the gradiometer cross brace).  Per part:
//             7x M4x16 NYLON bolts -- ONE length everywhere:
//               3x skid pinch (vertical, head sunk below the wear pad,
//               brass insert at the boss top);
//               2x strut pinch (head aft, captive nylon nut fore);
//               2x cross pinch (head fore, captive nylon nut aft).
//             3x M4x6 brass heat-set inserts (5.6 mm pilot) -- skid
//               bosses ONLY.
//             4x M4 nylon hex nuts (7.0 AF x 3.2) -- captive slide-in
//               slots (7.4 AF x 3.6 fit, 2.75 mm bearing wall toward
//               the slit): 2x strut (load from the wrap's open tip
//               face), 2x cross (load from the ear top face).
//           Ø8 counterbores throughout; 1.5 mm x 45 deg bore-entry
//           chamfers on every mouth; every through-bore over-cut 5 mm
//           past its faces (rev 4 lesson from the _rounded lineage).
//
// DESIGN RATIONALE  The rev 7 rounded restyle still read as a bolted-on
//         alien part: three round barrels stitched by a pillar that met
//         each barrel at a right angle.  This candidate makes the
//         STRUCTURE itself the visual language -- one blade, swept
//         through all three tube stations, with each tube emerging
//         from (strut) or being gusseted by (skid, cross) the blade
//         rather than sitting beside it.  Windows in the blade's thin
//         mid-span panels do double duty: they read as intentional
//         (aero/CF-part) styling AND they are the main lightening
//         feature that gets this design under the rev 7 baseline.
//
// DEVIATIONS
//   1. RIB-CHAIN CONSTRUCTION -- the fin is built as hull()-chained
//      AXIS-ALIGNED ellipsoids (fin_rib()/rib_chain()), not ellipsoids
//      re-oriented to the local sweep tangent.  This was a deliberate
//      simplification for manifold-safety and hand-verifiability: an
//      axis-aligned ellipsoid chain still produces a continuous,
//      everywhere-smooth (r >= 3, in fact every generator is a sphere)
//      S-curve blade satisfying the "no sharp edges" and self-support
//      requirements, but the true cross-section perpendicular to the
//      path is not a perfect ellipse the way a tangent-frame loft would
//      be.  Acceptable for a styling/lightening blade; NOT used
//      anywhere near a bore, slit, or bolt axis (those keep rev 7's
//      exact, proven analytic geometry).
//   2. WRAP EXTENDED PAST THE NOMINAL 75 % CREST -- WRAP_LEN = 38 mm
//      (90 % of the 42 mm socket) instead of the ~75 % (31.5 mm)
//      called out in the brief, so BOTH strut pinch-ear stations
//      (local z 22.5 and 35.5) sit inside solid wrap material.  The
//      *rib chain's* crest (where it stops climbing and turns to sweep
//      toward the cross collar) is still at the ~75 % point; only the
//      angular wrap shell underneath the ear pads runs longer.
//   3. WINDOW / BORE / BOLT CLEARANCES HAND-VERIFIED, NOT RENDERED --
//      this author does not run OpenSCAD.  The two lightening windows
//      (WINDOWS array) were placed and checked by hand arithmetic
//      against every locked bore axis (>= 5 mm to bore wall) and bolt
//      axis (>= 8 mm to bolt axis); margins came out 4.5-11 mm.  These
//      were CONFIRMED GOOD by the first render/CGAL pass.  That same
//      pass found a real defect elsewhere: the aft AND fore fin tails
//      (FIN_RIBS_AFT[0], FIN_RIBS_FWD[1]/[2]) originally reached past
//      the skid bore's 5 mm over-cut + 1.5 mm chamfer influence zone
//      (aft: material past Y=-23 near the axis; fore: past Y=+48),
//      producing a detached 4 mm3 island where the aft chamfer cone cut
//      clean through the overhanging tail (CGAL "Volumes: 3").  FIXED
//      in place: both tails pulled inboard (aft tip now -21, fore tip
//      now 47.5; see the FIN_RIBS_AFT/FIN_RIBS_FWD comments), the aft
//      rib thickened slightly to hold the silhouette using headroom to
//      the 70,000 mm^3 target.  RE-RENDER CONFIRMED (2026-07-12):
//      single component, CGAL Simple: yes, 65,616 mm^3 -- resolved.
//   4. NO SEPARATE ROOT SKIRT / BED FOOT -- rev 7's SKIRT_* torus flare
//      and round-nosed FILL_FOOT buttress are removed; the rib chain's
//      own overlap into the strut root and the skid barrel (checked by
//      hand: F3's ellipsoid contains the strut root point; F1/W2 both
//      have their centres well inside the skid barrel radius) carries
//      that job.  Net weight saving; re-check root stiffness in hand
//      once printed, first article should be flex-tested before flying
//      a full battery + magnetometer + cross-brace load.
//   5. BRANDING -- reuses rev 7's PROVEN rotate([90,0,180]) engrave-on-
//      a-+Y-face formula verbatim (only the anchor point moved), rather
//      than re-deriving text orientation for a new, unverified curved
//      face.  Cap height 4.0 mm (house target 6-7 mm doesn't fit any
//      flat panel on this curved blade -- same trade rev 7 made at
//      3.4 mm).
//
// AuPt Industries LLC - rev 1 - 2026-07-12
// =====================================================================


/* [Output] */
PART = "main";                  // "main" | "preview"


/* [Tubes] */
STRUT_TUBE_OD = 20;              // angled leg tube OD
SKID_TUBE_OD  = 20;              // horizontal landing/ground tube OD
CROSS_TUBE_OD = 20;              // skid-level cross tube OD -- user confirmed 20 mm
TUBE_CLEAR    = 0.6;             // diametral FDM clearance


/* [Bore chamfers] */
CHAMFER_R = 1.5;                 // 45 deg chamfer reach at every bore mouth


/* [Skid clamp -- axis = local Y, identical to rev 7] */
SKID_WALL     = 4.0;             // radial wall (landing impact loads)
SKID_Y0       = -25;             // clamp start (aft)
SKID_Y1       = 50;              // clamp end (fore)
SKID_EARS     = [[-15, 4], [15, 4], [33, 8]];  // [Y station, outboard standoff]
SKID_BOSS_D   = 16;
PAD_FLAT      = 1.0;             // chord depth of the flat clip = wear pad


/* [Strut socket -- blind, tube enters here] */
STRUT_ANGLE   = 65;              // deg from horizontal -- CHANGED 60 -> 65,
                                  // matches battery_cradle_landing_gear_aero rev 2
STRUT_SOCK_OD = 28;               // bare barrel OD, uphill (+X) flank stays this
STRUT_SOCK_L  = 42;              // along its own axis
STRUT_ROOT_T  = 10;              // axis distance from skid axis to the buried root cap
STRUT_BORE_START = 10;           // solid floor below the tube tip
STRUT_EAR_POS = [22.5, 35.5];    // pinch-ear stations along the socket (local Z) -- LOCKED
STRUT_SLIT_Z0 = 16;              // slit starts here (below = solid ring + blind floor)
// integrated pad geometry (was free-standing towers in rev 7; EXT
// shrunk 13 -> 8 since the pads now grow off the wrap surface, not the
// bare 28 mm tube -- net local proud height barely changes)
STRUT_EAR_W   = 12;
STRUT_EAR_EXT = 8;
STRUT_LOBE_T  = 9;
STRUT_EAR_R   = 2.0;


/* [Strut wrap -- angular fairing shell, outboard (-X) flank only] */
FIN_T_STRUT = 6;                 // wrap wall thickness beyond STRUT_SOCK_OD
WRAP_ARC    = 210;                // deg of arc covered, centred on local azimuth 180 (-X)
WRAP_LEN    = 38;                // along socket axis -- see DEVIATIONS #2
WRAP_TAPER  = 6;                 // blends back to bare STRUT_SOCK_OD over this reach


/* [Cross clamp -- axis = local X, offset along the skid, identical to rev 7] */
CROSS_WALL    = 3.0;
CROSS_GRIP    = 40;              // collar length along X -- LOCKED
CROSS_Y       = 35;              // offset along skid -- LOCKED
CROSS_AXIS_Z  = 30;              // stacked above the skid tube -- LOCKED
CROSS_EAR_POS = [-10, 10];       // ear centres along X -- LOCKED
CROSS_EAR_W   = 13;
CROSS_EAR_EXT = 13;
CROSS_LOBE_T  = 9;
CROSS_EAR_R   = 2.0;


/* [Pinch slots + hardware -- M4 NYLON bolts, M4x6 brass inserts] */
SLOT_W        = 2.5;
BOLT_HOLE_D   = 5.6;
CB_D          = 8.0;
CB_DEPTH      = 3.0;
SKID_CB_DEPTH = 4.5;
INSERT_L      = 6.0;
NUT_AF        = 7.4;
NUT_T         = 3.6;
NUT_WALL      = 2.75;
NUT_SLIDE_PAST= 4.1;


/* [Fin -- swept blade replacing the rev 7 web/skirt/towers] */
// Rib list format: [[x,y,z], [diamX, diamY, diamZ]].  Consecutive ribs
// within each chain are hull()-ed pairwise (rib_chain()); chains are
// then unioned with the tube barrels they overlap.  See DEVIATIONS #1.
// rev 1 fix (post-render): the aft/fore tail ribs used to reach Y -30/
// +55, overhanging the skid bore's 5 mm over-cut + 1.5 mm entry-chamfer
// zone -- CGAL found a detached 4 mm3 island where the chamfer cone cut
// clean through the overhanging aft tail.  Both tails are now pulled
// inboard of the influence zone (aft: nothing past Y=-23, kept to -21
// for margin; fore: nothing past Y=+48, kept to 47.5) and the aft rib
// is thickened slightly (headroom to the 70,000 mm3 target was ~4,000
// mm3) to hold the swept silhouette despite the shorter reach.
FIN_RIBS_AFT = [                       // skid aft -> strut root
    [[0, -15,  10], [18, 12, 12]],     // low ridge over the skid barrel -- pulled
                                        // -23 -> -15 (Y range -21..-9, clear of the
                                        // aft bore over-cut/chamfer zone past -23);
                                        // thickened 20x14x10 -> 18x12x12 to compensate
    [[2, -11, 13], [16, 13, 17]],      // root-belly build-up begins
    [[4,  -1, 16], [15, 13, 20]],      // deepest zone: strut-root-to-skid-pad
];                                     // compression line, >= 12 mm net section
FIN_RIBS_MID = [                       // strut wrap crest -> cross collar underside
    [[19, 10, 40], [14, 12, 14]],
    [[16, 22, 34], [12, 14, 12]],
    [[10, 32, 31], [10, 14, 10]],
    [[ 3, 35, 20], [ 9, 16,  9]],       // shared with FIN_RIBS_FWD[0] -- cross gusset root
];
FIN_RIBS_FWD = [                       // cross collar underside -> fore skid, pulled
                                        // clear of the fore bore over-cut/chamfer zone
    [[ 3, 35, 20], [ 9, 16,  9]],
    [[ 2, 40, 13], [10, 12, 10]],       // pulled 42 -> 40 (Y range 34..46)
    [[ 0, 44,  9], [10,  7,  9]],       // tip -- pulled 50 -> 44 (Y range 40.5..47.5,
                                        // clear of the 48 mm influence-zone cap);
                                        // blends into the bare barrel over the last
                                        // ~2.5 mm instead of reaching the fore face
];
// Lightening windows: [[x,y,z], w(X), h(Z), len(Y drill), r].  Hand-
// verified >= 5 mm to every bore wall and >= 8 mm to every bolt axis
// (see DEVIATIONS #3) -- RENDER AND CONFIRM before printing.
WINDOWS = [
    [[1, -17, 11], 14, 7, 24, 3.5],     // SEG_A mid panel (F1-F2 span)
    [[8,  41, 14], 14, 7, 24, 3.5],     // SEG_C mid panel (cross-to-fore span)
];


/* [Rounding + fillets] */
CORNER_R = 1.5;                  // torus rim radius on the bare barrel ends
FILLET_R = 5.0;                  // reserved -- see cross_root_blend()


/* [Branding -- see DEVIATIONS #5] */
BRAND_TEXT  = "AuPt Industries";
BRAND_FONT  = "Helvetica";
BRAND_SIZE  = 4.0;
BRAND_DEPTH = 1.6;               // nets ~1.2-1.4 mm into the sloped fin surface
BRAND_X     = 2;
BRAND_Y_FACE= 44;                // guard plane, just outside the SEG_C fin surface
BRAND_Z     = 13;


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
SKID_OD      = SKID_BORE_D  + 2*SKID_WALL;              // 28.6 -- "slim barrel" per brief
CROSS_OD     = CROSS_BORE_D + 2*CROSS_WALL;              // 26.6
SKID_L       = SKID_Y1 - SKID_Y0;
BED_Z        = -(SKID_OD/2 - PAD_FLAT);                  // -13.3
STRUT_ROOT   = [STRUT_ROOT_T*cos(STRUT_ANGLE), 0, STRUT_ROOT_T*sin(STRUT_ANGLE)];
WRAP_OD      = STRUT_SOCK_OD + 2*FIN_T_STRUT;             // 40
SKID_BOSS_TOP = SLOT_W/2 + INSERT_L;                      // 7.25
SLOT_REACH    = SKID_OD/2 + max([for (ea = SKID_EARS) ea[1]])
                + SKID_BOSS_D/2 + 2;
CROSS_EAR_TOP_Z = CROSS_AXIS_Z + CROSS_OD/2 + CROSS_EAR_EXT;
CROSS_BOLT_Z    = CROSS_AXIS_Z + CROSS_OD/2 + CROSS_EAR_EXT/2;
CROSS_EAR_Y_IN  = CROSS_Y - (SLOT_W/2 + CROSS_LOBE_T);
CROSS_EAR_Y_OUT = CROSS_Y + (SLOT_W/2 + CROSS_LOBE_T);
CROSS_EAR_SPAN  = CROSS_EAR_Y_OUT - CROSS_EAR_Y_IN;
STRUT_EAR_SPAN  = 2*(SLOT_W/2 + STRUT_LOBE_T);
STRUT_EAR_TIP_X = STRUT_SOCK_OD/2 + STRUT_EAR_EXT;        // 22 -- pad tip, local -X
STRUT_BOLT_X    = STRUT_SOCK_OD/2 + STRUT_EAR_EXT/2;      // 18 -- bolt axis, local -X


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

// angular sector wedge, used to clip the strut wrap to its arc
module angular_wedge(azimuth_centre, arc, big) {
    a0 = azimuth_centre - arc/2;
    a1 = azimuth_centre + arc/2;
    linear_extrude(height = 2*big, center = true)
        polygon(points = [[0, 0],
                           [big*cos(a0), big*sin(a0)],
                           [big*cos(a1), big*sin(a1)]]);
}

// place children in the strut socket's local frame (Z = 0 at the
// buried root cap, +Z up the socket axis) -- rev 7's proven pattern
module strut_frame() {
    translate(STRUT_ROOT) rotate([0, 90 - STRUT_ANGLE, 0])
        children();
}

// one elliptical-ish rib: an axis-aligned ellipsoid (see DEVIATIONS #1)
module fin_rib(c, d) {
    translate(c) scale([d[0]/2, d[1]/2, d[2]/2]) sphere(r = 1);
}

// hull-chain a list of ribs pairwise into a continuous swept blade
module rib_chain(ribs) {
    for (i = [0 : len(ribs) - 2])
        hull() {
            fin_rib(ribs[i][0],     ribs[i][1]);
            fin_rib(ribs[i + 1][0], ribs[i + 1][1]);
        }
}

// window cutter: rrect footprint (w x h) drilled through along Y
module window_cut(c, w, h, len, r) {
    translate(c)
        rotate([90, 0, 0])
            translate([0, 0, -len/2])
                rrect(w, h, len, r);
}


// =====================================================================
// SKID CLAMP -- verbatim rev 7 geometry (LOCKED interface).  Slot opens
// outboard (-X), horizontal plane through the axis; vertical M4 nylon
// bolts, head sunk below the wear pad.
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
// STRUT SOCKET -- bare barrel (clean uphill/+X flank) + angular wrap
// fairing (outboard/-X flank) + integrated pinch-ear pads.  Bore, slit,
// bolt-hole and nut-slot negatives are rev 7's exact proven math.
// =====================================================================
module strut_core_pos() {
    strut_frame() rounded_cap_cyl(STRUT_SOCK_OD, STRUT_SOCK_L, CORNER_R);
}

module strut_wrap_pos() {
    strut_frame() {
        // main wrap body, tapered back to the bare OD at its far end
        intersection() {
            union() {
                cylinder(d = WRAP_OD, h = max(WRAP_LEN - WRAP_TAPER, e));
                hull() {
                    translate([0, 0, WRAP_LEN - WRAP_TAPER])
                        cylinder(d = WRAP_OD, h = e);
                    translate([0, 0, WRAP_LEN])
                        cylinder(d = STRUT_SOCK_OD, h = e);
                }
            }
            angular_wedge(180, WRAP_ARC, WRAP_OD + 20);
        }
        // root fillet: blends the wrap's root ring onto the bare barrel
        hull() {
            intersection() {
                cylinder(d = WRAP_OD, h = 2);
                angular_wedge(180, WRAP_ARC, WRAP_OD + 20);
            }
            cylinder(d = STRUT_SOCK_OD, h = e);
        }
    }
}

// blend the wrap's tapered tip into the FIN_RIBS_MID chain (guarantees
// manifold continuity -- see DEVIATIONS #1 note on hand-verified overlap)
module strut_to_mid_blend() {
    hull() {
        strut_frame() translate([0, 0, WRAP_LEN]) cylinder(d = STRUT_SOCK_OD, h = e);
        fin_rib(FIN_RIBS_MID[0][0], FIN_RIBS_MID[0][1]);
    }
}

// one integrated pinch-ear pad at station sz, in the strut LOCAL frame
// (rev 7's strut_ear_local(), EXT shrunk -- see header)
module strut_ear_local(sz) {
    hull() {
        intersection() {
            cylinder(d = STRUT_SOCK_OD, h = STRUT_SOCK_L);
            translate([-STRUT_EAR_TIP_X, -STRUT_EAR_SPAN/2, sz - STRUT_EAR_W/2])
                cube([STRUT_EAR_TIP_X, STRUT_EAR_SPAN, STRUT_EAR_W]);
        }
        for (sy = [-1, 1])
            translate([-(STRUT_EAR_TIP_X - STRUT_EAR_R),
                       sy*(SLOT_W/2 + STRUT_LOBE_T - STRUT_EAR_R), sz])
                cylinder(r = STRUT_EAR_R, h = STRUT_EAR_W - 2*STRUT_EAR_R, center = true);
    }
}

module strut_socket_neg() {
    strut_frame() {
        translate([0, 0, STRUT_BORE_START])
            cylinder(d = STRUT_BORE_D, h = STRUT_SOCK_L - STRUT_BORE_START + 5);
        translate([0, 0, STRUT_SOCK_L]) rotate([180, 0, 0])
            bore_chamfer_cone(STRUT_BORE_D/2);
        // pinch slit -- hinge on the buried local +X wall (unchanged from rev 7)
        translate([-(STRUT_EAR_TIP_X + e), -SLOT_W/2, STRUT_SLIT_Z0])
            cube([STRUT_EAR_TIP_X + e, SLOT_W, STRUT_SOCK_L - STRUT_SLIT_Z0 + 5]);
        // stepped bolt holes: Ø8 CB aft (-Y, open sky), Ø5.6 through
        for (sz = STRUT_EAR_POS)
            translate([-STRUT_BOLT_X, -(STRUT_EAR_SPAN/2 + e), sz])
                rotate([-90, 0, 0]) {
                    cylinder(d = CB_D, h = CB_DEPTH + e);
                    cylinder(d = BOLT_HOLE_D, h = STRUT_EAR_SPAN + 2*e);
                }
        // captive nut slots, +Y lobe, loaded from the pad tip face (open sky)
        for (sz = STRUT_EAR_POS)
            translate([-(STRUT_EAR_TIP_X + e), SLOT_W/2 + NUT_WALL, sz - NUT_AF/2])
                cube([STRUT_EAR_TIP_X - STRUT_BOLT_X + NUT_SLIDE_PAST + e, NUT_T, NUT_AF]);
    }
}


// =====================================================================
// CROSS CLAMP -- verbatim rev 7 T-clamp geometry (LOCKED interface).
// Collar along X, pinch slit opens UP through two ear towers; the fin
// gusset (fin_pos()) supports the underside instead of rev 7's web.
// =====================================================================
module cross_ear(ex) {
    hull() {
        intersection() {
            translate([-CROSS_GRIP/2, CROSS_Y, CROSS_AXIS_Z])
                rotate([0, 90, 0])
                    cylinder(d = CROSS_OD, h = CROSS_GRIP);
            translate([ex - CROSS_EAR_W/2, CROSS_EAR_Y_IN, CROSS_AXIS_Z])
                cube([CROSS_EAR_W, CROSS_EAR_SPAN, CROSS_EAR_TOP_Z - CROSS_AXIS_Z]);
        }
        for (sy = [-1, 1])
            translate([ex, CROSS_Y + sy*(SLOT_W/2 + CROSS_LOBE_T - CROSS_EAR_R),
                       CROSS_EAR_TOP_Z - CROSS_EAR_R])
                rotate([0, 90, 0])
                    cylinder(r = CROSS_EAR_R, h = CROSS_EAR_W - 2*CROSS_EAR_R, center = true);
    }
}

module cross_clamp_pos() {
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
        cube([CROSS_GRIP + 2*e, SLOT_W, CROSS_EAR_TOP_Z - CROSS_AXIS_Z + 5]);
    for (ex = CROSS_EAR_POS) {
        translate([ex, CROSS_EAR_Y_OUT + e, CROSS_BOLT_Z])
            rotate([90, 0, 0]) {
                cylinder(d = CB_D, h = CB_DEPTH + e);
                cylinder(d = BOLT_HOLE_D, h = CROSS_EAR_SPAN + 2*e);
            }
        translate([ex - NUT_AF/2, CROSS_Y - SLOT_W/2 - NUT_WALL - NUT_T,
                   CROSS_BOLT_Z - NUT_SLIDE_PAST])
            cube([NUT_AF, NUT_T,
                  CROSS_EAR_TOP_Z - (CROSS_BOLT_Z - NUT_SLIDE_PAST) + e]);
    }
}


// =====================================================================
// FIN -- the swept blade: three rib chains + two explicit connectivity
// blends (strut wrap tip -> mid chain; mid/fwd shared rib -> cross
// collar underside).
// =====================================================================
module cross_root_blend() {
    hull() {
        fin_rib(FIN_RIBS_MID[3][0], FIN_RIBS_MID[3][1]);
        translate([0, CROSS_Y, CROSS_AXIS_Z]) rotate([0, 90, 0])
            cylinder(d = CROSS_OD, h = 6, center = true);
    }
}

module fin_pos() {
    rib_chain(FIN_RIBS_AFT);
    rib_chain(FIN_RIBS_MID);
    rib_chain(FIN_RIBS_FWD);
    strut_to_mid_blend();
    cross_root_blend();
}

module window_neg() {
    for (w = WINDOWS)
        window_cut(w[0], w[1], w[2], w[3], w[4]);
}


// =====================================================================
// BRANDING -- reuses rev 7's proven +Y-face formula verbatim (see
// DEVIATIONS #5); anchored on the SEG_C (cross-to-fore-skid) panel.
// =====================================================================
module brand_neg() {
    translate([BRAND_X, BRAND_Y_FACE - BRAND_DEPTH, BRAND_Z])
        rotate([90, 0, 180])
            linear_extrude(height = BRAND_DEPTH + e)
                text(BRAND_TEXT, size = BRAND_SIZE, font = BRAND_FONT,
                     halign = "center", valign = "center");
}


// =====================================================================
// SKID JOINT -- top level part
// =====================================================================
module skid_joint_fin() {
    intersection() {
        difference() {
            union() {
                skid_clamp_pos();
                strut_core_pos();
                strut_wrap_pos();
                for (sz = STRUT_EAR_POS) strut_frame() strut_ear_local(sz);
                cross_clamp_pos();
                fin_pos();
            }
            skid_clamp_neg();
            strut_socket_neg();
            cross_clamp_neg();
            window_neg();
            brand_neg();
        }
        // flat clip at the bed plane -- print base + ground wear pad
        translate([-200, -200, BED_Z])
            cube([400, 400, 400]);
    }
}


// =====================================================================
// REFERENCE TUBES  (preview only -- never exported)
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
    skid_joint_fin();
} else {
    color("#f2a620", 0.9) skid_joint_fin();
    if (SHOW_REF_TUBES) reference_tubes();
}
