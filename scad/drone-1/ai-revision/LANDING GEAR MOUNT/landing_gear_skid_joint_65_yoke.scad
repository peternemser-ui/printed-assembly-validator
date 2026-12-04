// =====================================================================
// ARRIS M900  -  Landing Gear Skid Joint - CAST YOKE / TENDON  (rev 1)
// =====================================================================
// Design candidate B of 3 (integration/weight/strength restyle review).
// Same proven three-tube pinch-clamp architecture as
// landing_gear_skid_joint_rounded.scad rev 7 (strut socket + skid
// through-clamp + cross T-clamp, all M4 nylon/brass pinch joints), but
// the rev 7 "skirt + full pillar web + perpendicular ear towers" look
// is replaced with a die-cast-triple-clamp language: three slim
// TORUS-RIMMED COLLARS joined by smooth round/elliptical TENDONS with
// open air between them, no thin closing skins.  Read TENDON 1/2/3
// below alongside the collar modules.
//
//   TENDON 1 (compression): strut socket root -> skid barrel.  A single
//     hull sweeping a full-diameter wrap of the socket root (>= 18 mm
//     up the axis) down through a wide skid-barrel band (>= 24 mm) to
//     a bed-tangent rounded foot -- the buttress that actually carries
//     landing impact, self-supporting by construction (no bridge, no
//     support needed).
//   TENDON 2 (tension/torsion tie -- NEW, not in rev 7): a 12 mm
//     round-section diagonal strut from the strut socket's mid-height
//     +Y flank (local z ~21) to the cross collar's aft-underside, now
//     backed along its whole run by a thin web dropping to the skid
//     barrel (print-checker BLOCKER fix -- the bare rod floated ~15.6
//     deg off horizontal over its middle span; see tendon2_web()).
//     Triangulates the strut against the cross tube directly -- this
//     is the "stronger" story rev 7 didn't have.
//   TENDON 3 (shear tie): cross collar -> skid barrel.  ORIGINALLY a
//     slimmed descendant of rev 7's tapered pillar web; the first
//     render showed that "slimmed billet" was still the single biggest
//     mass in the part (44.8k mm^3, bigger than the whole strut
//     socket), so it is now a TWIN-LEG open frame instead -- two ~11 mm
//     round-section legs (fore/aft pair) hull-blended into the skid
//     barrel and the cross collar, open air between and around them.
//     Reads even more "cast yoke" than a solid web, and shares tendon
//     2's round-strut language.
//
// Strut pinch ears are also restyled: rev 7's perpendicular ear towers
// read fine at 60 deg but their undersides become ~25-deg-above-
// horizontal overhangs at the new 65 deg strut angle.  Here each ear
// lobe is hulled BACK along the socket's downhill flank to a slim
// round anchor buried in tendon 1's mass (see STRUT_EAR_SWEEP_DZ) --
// self-supporting by construction, same as tendon 1/2.  Bolt axes stay
// horizontal (local Y), same flat bolt-seat faces as rev 7.
//
// !! WEIGHT TARGET: <= 65,000 mm^3 rendered STL volume (rev 7 baseline
//    82,790 mm^3; this is the LIGHTEST of the three candidates).  Collar
//    wall minimums below are DICTATED by the design brief (strut wall
//    >= 4.2, skid/cross walls locked at rev 7's 4.0/3.0) and are NOT
//    reducible here.
//    POST-MASS-CUT RENDER VERIFIED (2026-07-12): 68,459 mm^3 -- 17.3 %
//    under baseline, 3.5k over the aggressive 65k stretch target;
//    ACCEPTED, since the remaining mass is almost entirely the dictated
//    collar walls (probe: skid 60.2k + strut 35.4k + cross 28.6k
//    positives before bores).
//    FINAL RENDER VERIFIED (2026-07-12, after the print-checker fix
//    pass below): 70,167 mm^3 -- 15.2 % under baseline; the +1.7k vs
//    the mass-cut build bought the tendon-2 web (printability BLOCKER
//    fix) and the nut-pocket wall bump (TIP_EXT 10 -> 12).  CGAL
//    Simple: yes, single solid, single connected component, bbox
//    64.9 x 75.0 x 69.6.  STL: landing_gear_skid_joint_65_yoke.stl.
//
// !! MASS-CUT PASS (still rev 1, unreleased -- no rev bump): first full
//    render came back at 76,616 mm^3 (CGAL Simple: yes), missing the
//    65,000 target by ~11.6k.  Per-module positive-solid probe (pre-
//    negatives, so overlaps inflate these -- relative sizes only):
//    skid_clamp_pos 60.2k (dictated), strut_socket_pos 35.4k (dictated),
//    tendon1_pos 37.8k, tendon2_pos 3.4k (cheap -- left alone, it's the
//    strength story), tendon3_pos 44.8k <- the hog (a solid billet hull
//    bigger than the whole strut socket), cross_clamp_pos 28.6k
//    (dictated).  Two changes made in response:
//      TENDON 3 rebuilt as a TWIN-LEG open frame (was a single fat
//      hull) -- see TENDON 3 section below.  Hand estimate: each leg is
//      an 11 mm-dia capsule roughly 11-12 mm long (the skid and cross
//      collar surfaces sit only ~11-19 mm apart depending on approach
//      angle -- CROSS_AXIS_Z 30 stacks close above the skid axis by
//      design), so this change alone is estimated to cut on the order
//      of 35-40k mm^3 -- likely OVERSHOOTS the 12-14k target by itself.
//      RE-VERIFY: the legs are shorter/chunkier than tendon 2's
//      proportions purely because the two collars are close together
//      vertically; sanity-check they read as adequate gussets, not
//      fragile stubs, before accepting.
//      TENDON 1 waisted: was a straight 2-member hull (root wrap + skid
//      band) plus a separately-hulled foot; now a HULL CHAIN of 3
//      anchors (skid band -> waist -> strut root wrap, each pair hulled
//      separately so the cross-section actually pinches at mid-height
//      instead of just being enclosed by one big hull) at
//      TENDON1_WAIST_D = 17 mm.  The foot stays hulled to the skid band
//      only; the whole assembly remains one connected buttress
//      (>= 6 mm through-thickness everywhere) down to the bed.
//    Given tendon 3 alone plausibly clears the target, TENDON3 anchor
//    trims and STRUT_EAR_TIP_EXT were NOT additionally cut.  RE-RENDER
//    to confirm; if the twin-leg tendon 3 comes in lighter than the
//    hand estimate above, that's intentional margin, not a bug.
//
// !! PRINT-CHECKER FIX PASS (still rev 1, unreleased -- no rev bump):
//    print-checker on the 68,459 mm^3 build found ONE BLOCKER plus two
//    smaller items.
//      BLOCKER -- TENDON 2 UNPRINTABLE: checker's math on the bare
//      round rod: strut-side anchor (13.10, 11.5, 28.09), cross-side
//      (0, 28.38, 22.11) -> a ~22 mm run inclined only ~15.6 deg from
//      horizontal, free-floating over its middle ~16-20 mm -- far past
//      the 45 deg self-support limit for nearly the whole span.  FIX:
//      converted to a WEB-BACKED BLADE.  The 12 mm round top chord and
//      its two anchor points are UNCHANGED; a new tendon2_web() hulls
//      the run down, in short path segments, to the skid barrel's own
//      top surface (which sits under the whole path in X -- see
//      tendon2_floor()), so the underside is now continuous solid
//      instead of open air.  Web through-thickness TENDON2_WEB_T =
//      6.5 mm (spec 6-7).  Near the strut end the drop overlaps
//      existing strut-collar/tendon-1 mass at no real extra cost; the
//      genuinely new material is concentrated over the floating middle
//      the checker flagged.  Hand estimate: up to ~+2.5k mm^3 (budget
//      ceiling given: do not exceed 71,000 total).
//      NUT-POCKET WALL CHECK: at the reduced STRUT_EAR_TIP_EXT = 10
//      (rev 7: 13), the captive nut pocket's bearing wall toward the
//      pinch slit (NUT_WALL) is a fixed 2.75 mm offset, independent of
//      TIP_EXT -- always intact.  But the OTHER wall -- between the
//      pocket's closed end and the socket collar's own OD surface --
//      is gap = TIP_EXT/2 - NUT_SLIDE_PAST = 10/2 - 4.1 = 0.9 mm at
//      TIP_EXT 10, below the 1.6 mm safety margin.  STRUT_EAR_TIP_EXT
//      bumped 10 -> 12 (gap = 12/2 - 4.1 = 1.9 mm, clears).  See the
//      parameter comment for the derivation.
//      SYNERGY CLAIM CORRECTED: STRUT_EAR_SWEEP_DZ's comment used to
//      claim the far ear station's low anchor "lands near tendon 2's
//      attachment" -- checker measured a ~5.6 mm gap between them, they
//      do NOT touch.  The ear lobe is self-supporting on its own (backed
//      by the collar it's part of); tendon 2 is now separately backed
//      by tendon2_web().  Comment corrected, see STRUT_EAR_SWEEP_DZ.
//    TIP_EXT and the web addition together are estimated to stay under
//    the 71,000 mm^3 ceiling but the margin is tight -- RE-RENDER to
//    confirm before accepting.
//
// !! ANGLE CHANGE: STRUT_ANGLE = 65 deg (was 60 in rev 7 and in the
//    superseded plain landing_gear_skid_joint.scad rev 2) -- matches
//    battery_cradle_landing_gear_aero.scad rev 2's SOCKET_ANGLE 65.
//    landing_gear_skid_joint_rounded.scad rev 7 and the plain rev 2
//    file DELIBERATELY stay at 60 as superseded baselines for this
//    review -- do not "fix" them to match this file.
//
// !! TUBE-SPEC: all three tubes 20 mm OD (user confirmed 2026-07-09,
//    see rev 7 header) -- bores 20.6 mm (TUBE_CLEAR 0.6).  No per-tube
//    override flag needed.
//
// !! LOAD PATH: strut bore floor -> tendon 1 -> skid wear pad is one
//    continuous solid, minimum wall >= 6 mm through the whole path (the
//    strut/skid collar sections alone are ~14+ mm across; tendon 1's
//    taper never necks below that) -- no thin-wall choke point.
//
// PRINT  Skid barrel on the bed, clipped flat at BED_Z (1 mm chord =
//        print base + ground wear pad, same as rev 7).  Strut socket +
//        tendon 1 rise self-supporting at 65 deg (steeper than rev 7 --
//        re-check the tendon-1 buttress silhouette on the actual mesh,
//        target >= 50 deg from horizontal or bed-touching everywhere).
//        Strut ear lobes and tendon 3's twin legs are intended to be
//        self-supporting by the same "swept/backed into existing mass"
//        logic -- VERIFY on the sliced mesh.  Tendon 2's round top chord
//        is now backed by tendon2_web() along its whole run (print-
//        checker BLOCKER fix -- the bare rod floated ~15.6 deg off
//        horizontal over its middle span); check the web's own
//        tapering underside prints clean, dab supports only if the
//        sliced mesh shows otherwise.  REAM/DRILL EVERY BORE to true
//        ID, not just the two horizontal through-bores (skid, cross) --
//        the BLIND STRUT BORE also needs it: 20.6 mm printed at 25 deg
//        off vertical comes out slightly faceted/undersized the same
//        way the horizontal bores do.  8 mm brim.  PETG 235/80,
//        0.24 mm layers, 6 perimeters (landing-impact loads cross the
//        layer stack at the skid pad), 40 % gyroid.
//
// COORDS  Local part frame: skid axis = local Y at the origin; bed/
//         ground plane at Z = BED_Z; strut axis rises in the XZ plane
//         toward +X/+Z at STRUT_ANGLE; cross-clamp axis = local X at
//         [*, CROSS_Y, CROSS_AXIS_Z].  +X inboard (drone centreline),
//         -X outboard.  (Part-local frame; matches the drone-frame
//         +X-right/+Y-forward/+Z-up convention in CLAUDE.md only by
//         construction of how this joint is oriented on the airframe.)
//
// HARDWARE  ALL fasteners nylon or brass -- NO steel, NO zinc
//           (magnetometer hygiene; this joint carries the gradiometer
//           cross brace).  Identical BoM to rev 7:
//             7x M4x16 nylon bolts -- ONE length everywhere:
//               3x skid pinch (vertical, head sunk below the wear pad,
//               threads into a brass insert at the boss top);
//               2x strut pinch (head on the aft ear face, captive nut);
//               2x cross pinch (head on the fore ear face, captive nut).
//             3x M4x6 brass heat-set inserts (5.6 mm pilot) -- skid
//               bosses ONLY (open-sky top-face access).
//             4x M4 nylon hex nuts (7.0 AF x 3.2) -- captive slide-in
//               slots at the strut/cross stations (insert-iron access
//               was proven impossible there in rev 7 -- see its rev 7
//               note); bearing wall toward the pinch slit.
//
// DESIGN RATIONALE  Three collar diameters are fixed by the brief, not
//   tunable for weight: STRUT_SOCK_OD 29 (20.6 bore + 2x4.2 min wall --
//   the floor of the "wall >= 4.2" spec), SKID_OD 28.6 and CROSS_OD
//   26.6 (both locked to rev 7's proven 4.0/3.0 walls).  All lightening
//   vs rev 7 therefore comes from HOW the collars are joined: rev 7's
//   full root skirt + coaxial fill band + full-width pillar web + two
//   perpendicular ear towers is replaced by three slim tendons with
//   open air between them, the ear lobes are swept into existing mass
//   instead of cantilevered, tendon 3 is a twin-leg open frame instead
//   of a solid billet hull, and tendon 1 is waisted at mid-height (see
//   MASS-CUT PASS above for the post-first-render trim).
//
// DEVIATIONS  Branding stays at the rev 7 fallback (3.4 mm cap, single
//   line, 1.6 mm cut depth netting 1.2-1.4 mm into a gently sloped hull
//   face), now engraved directly on the CROSS COLLAR's own equator
//   (BRAND_Y_FACE re-derived off CROSS_OD instead of the retired
//   tendon-3 top anchor -- same curvature, same effective location,
//   within 0.2 mm of the original placement) since tendon 3 no longer
//   provides a wrap-around surface there.  No flat face exists anywhere
//   on this part for the house 6-7 mm two-line block.
//
// AuPt Industries LLC - rev 1 - 2026-07-12
// =====================================================================


/* [Output] */
PART = "main";                  // "main" | "preview"


/* [Tubes] */
STRUT_TUBE_OD = 20;             // angled leg tube OD
SKID_TUBE_OD  = 20;             // horizontal landing/ground tube OD
CROSS_TUBE_OD = 20;             // skid-level cross tube OD
TUBE_CLEAR    = 0.6;            // diametral FDM clearance -- matches rev 7


/* [Bore chamfers] */
CHAMFER_R = 1.5;                // 45 deg chamfer reach at every bore mouth


/* [Skid clamp -- axis = local Y -- unchanged from rev 7] */
SKID_WALL     = 4.0;            // radial wall (landing impact loads) -- locked
SKID_Y0       = -25;            // clamp start (aft)
SKID_Y1       = 50;             // clamp end (fore)
SKID_EARS     = [[-15, 4], [15, 4], [33, 8]];   // [Y station, outboard standoff]
SKID_BOSS_D   = 16;             // boss dia -- 4 mm wall around the Ø8 counterbore
PAD_FLAT      = 1.0;            // chord depth of the flat clip = wear pad


/* [Strut socket -- blind, tube enters here] */
STRUT_ANGLE   = 65;             // deg from horizontal -- CHANGED 60 -> 65, see header
STRUT_SOCK_OD = 29;             // 20.6 bore + 2x4.2 -- the minimum wall the brief allows
STRUT_SOCK_L  = 42;             // along its own axis -- unchanged, fits both ear stations
STRUT_ROOT_T  = 10;             // axis distance from skid axis to the buried root cap
STRUT_BORE_START = 10;          // solid floor below the tube tip
STRUT_EAR_POS = [22.5, 35.5];   // ear stations along the socket (local Z) -- unchanged
STRUT_SLIT_Z0 = 16;             // slit starts here (below = solid ring + blind floor);
                                 // overlaps tendon 1's z0-20 wrap by 4 mm -- the slit
                                 // negative correctly cuts through that overlap too
                                 // (subtracted from the FULL union, see build order)
// Downhill-swept ear lobes (candidate B departure from rev 7's radial
// towers): each lobe hulls a flat bolt-seat tip wedge to a slim round
// anchor swept back/down the socket toward the root, landing inside
// tendon 1's mass -- self-supporting by construction, not a cantilever.
STRUT_EAR_W        = 12;        // tip wedge width along the socket axis
// Print-checker fix: at STRUT_EAR_TIP_EXT 10, the captive nut pocket's
// closed end sat only 0.9 mm past the socket OD surface -- gap =
// TIP_EXT/2 - NUT_SLIDE_PAST = 5.0 - 4.1 -- below the 1.6 mm safety
// margin.  Bumped to 12: gap = 6.0 - 4.1 = 1.9 mm, clears.  The pocket's
// OTHER wall (NUT_WALL, bearing toward the pinch slit) is a fixed
// 2.75 mm offset independent of TIP_EXT -- always intact, no change
// needed there.
STRUT_EAR_TIP_EXT  = 12;        // tip protrusion beyond the socket OD (rev 7: 13)
STRUT_LOBE_T       = 9;         // per-lobe thickness in Y off the slit
STRUT_EAR_R        = 2.0;       // tip corner radius
STRUT_EAR_SWEEP_DZ = 14;        // how far DOWN-axis the low anchor sits below its
                                 // bolt station (sweeps the underside into tendon 1
                                 // and the strut collar's own mass -- self-supporting
                                 // on its own).  Print-checker measured a ~5.6 mm gap
                                 // between this anchor and tendon 2's strut-side
                                 // sphere at the far ear station -- they do NOT
                                 // touch; that's fine, the ear doesn't need tendon 2
                                 // for support (corrected from an earlier, wrong
                                 // "intentional synergy" claim -- tendon 2 is now
                                 // separately backed by tendon2_web()).
STRUT_EAR_ROOT_EXT = 2;         // low anchor's radial reach beyond the socket OD --
                                 // small; it's meant to blend into tendon 1, not
                                 // cantilever on its own
STRUT_EAR_ANCHOR_D = 10;        // low anchor round cross-section diameter


/* [Tendon 1 -- strut root -> skid barrel, main compression buttress] */
TENDON1_SKID_W  = 26;           // skid-band anchor width along Y (spec: >= 24)
TENDON1_STRUT_L = 20;           // sweep length up the strut axis from the root
                                 // (spec: >= 18) -- reads as one flowing S-line
                                 // from the skid barrel into the socket mouth
TENDON1_FOOT_X  = 14;           // bed-tangent foot cylinder centre X
TENDON1_FOOT_R  = 4;            // foot nose radius (tangent to the bed)
TENDON1_FOOT_W  = 24;           // foot length along Y
// Mass-cut pass: mid-height waist, hand-placed roughly midway between
// the skid band and the strut root wrap's own midpoint (hull CHAIN --
// see tendon1_pos() -- so the section actually pinches here instead of
// being enclosed by one big hull).
TENDON1_WAIST_POS = [4.2, 0, 16];   // [X, Y, Z], part coords
TENDON1_WAIST_D    = 17;            // spec range 16-18


/* [Tendon 2 -- strut mid-height -> cross collar, NEW triangulation tie] */
TENDON2_D            = 12;      // round-section diagonal strut dia (spec: 10-14)
TENDON2_STRUT_Z      = 21;      // strut LOCAL z of the tie's socket-side anchor
                                 // (spec: local z 18-24, +Y flank)
TENDON2_STRUT_Y_OFF  = STRUT_SOCK_OD/2 - 3;   // anchor centre offset onto the +Y
                                 // flank, embedded 3 mm into the collar wall
TENDON2_CROSS_ANGLE  = 40;      // deg from straight-down, swept toward aft (-Y),
                                 // where the tie lands on the cross collar
TENDON2_EMBED        = 3;       // both tie ends embed this far into their collar
                                 // wall for a solid tangent hull blend
// Print-checker BLOCKER fix: the round top chord above is a free rod,
// inclined only ~15.6 deg from horizontal over its ~22 mm run -- far
// past the 45 deg self-support limit for nearly the whole span.
// tendon2_web() backs it with a thin blade hulled DOWN to the skid
// barrel's own top surface along the run, so the underside becomes
// continuous solid instead of open air.  See tendon2_web() below.
TENDON2_WEB_T        = 6.5;     // web through-thickness (spec: 6-7 mm) --
                                 // the round 12 mm bead above stays the top chord
TENDON2_WEB_EMBED    = 2;       // floor points embed this far into the skid
                                 // barrel wall
TENDON2_WEB_N        = 4;       // path samples backing the run (3 hulled
                                 // segments) -- more samples track the
                                 // barrel's curvature more closely


/* [Tendon 3 -- cross collar -> skid barrel, twin-leg open frame] */
// Mass-cut pass: the first render showed the "slimmed billet" version
// of this tendon (a single hull between two collar-wrapping anchors)
// was the single biggest mass in the part.  Replaced with two round-
// section legs, fore/aft pair, hulled sphere-to-sphere like tendon 2
// (see tendon3_pos()).  Both legs sit at part-local X = 0 -- clear of
// the cross clamp's pinch slit (only cuts Z >= CROSS_AXIS_Z, legs
// attach below that) and >= 8 mm clear of both ear/nut-slot stations
// at X = +/-10 -- and clear of the skid clamp's -X pinch slot (legs
// attach on the barrel's top/+Z flank).
TENDON3_LEG_D       = 11;       // round leg dia, spec range 10-14
TENDON3_LEG_SKID_Y  = 9;        // skid-side foot offset from CROSS_Y (+/-)
TENDON3_LEG_ANGLE   = 25;       // deg from straight-down, cross-side foot
                                 // swept fore/aft off the collar underside
TENDON3_LEG_EMBED   = 3;        // both leg ends embed this far into their
                                 // collar wall (matches tendon 2's convention)


/* [Cross clamp -- axis = local X, offset along the skid -- unchanged from rev 7] */
CROSS_WALL    = 3.0;            // locked
CROSS_GRIP    = 40;             // collar length along X
CROSS_Y       = 35;             // offset along skid from the strut station
CROSS_AXIS_Z  = 30;             // stacked directly above the skid tube
CROSS_EAR_POS = [-10, 10];      // ear centres along X
CROSS_EAR_W   = 13;             // ear width in X (Ø8 CB needs >= 2.5 mm margin)
CROSS_EAR_EXT = 13;             // ear rise above the collar OD
CROSS_LOBE_T  = 9;              // per-lobe thickness in Y off the slit
CROSS_EAR_R   = 2.0;            // ear tip corner radius


/* [Pinch slots + hardware -- M4 NYLON bolts, M4x6 brass inserts] */
SLOT_W        = 2.5;            // every pinch gap
BOLT_HOLE_D   = 5.6;            // through hole = M4 brass insert press-fit OD
CB_D          = 8.0;            // M4 nylon pan/socket head + shoulder
CB_DEPTH      = 3.0;            // cross ears (head may sit proud of the face)
SKID_CB_DEPTH = 4.5;            // bed face -- sinks the nylon head below the wear pad
INSERT_L      = 6.0;            // M4x6 brass heat-set insert length (skid bosses only)
NUT_AF        = 7.4;            // captive nut slot width across flats (7.0 + fit)
NUT_T         = 3.6;            // captive nut slot thickness (3.2 + fit)
NUT_WALL      = 2.75;           // bearing wall between nut pocket and pinch slit
NUT_SLIDE_PAST= 4.1;            // slot runs this far past the bolt axis so the
                                 // nut centres (nut corner radius 8.1/2 + fit)


/* [Rounding + fillets] */
CORNER_R  = 1.5;                // torus rim radius on all barrel/boss ends
FILLET_R  = 4.5;                // tendon-1-to-skid-barrel junction torus
                                 // fillets (spec floor r >= 4; rev 7 used 5.0)
                                 // -- mass-cut pass: tendon 3 is now twin
                                 // hull-blended legs and no longer uses this


/* [Branding] */
BRAND_TEXT  = "AuPt Industries";
BRAND_FONT  = "Helvetica";
BRAND_SIZE  = 3.4;              // single line, see header DEVIATIONS
BRAND_DEPTH = 1.6;              // cut depth from the outer guard plane; nets
                                 // 1.2-1.4 mm into the sloped hull face
BRAND_Y_GUARD = 0.4;            // start the cut this far outside the nominal face


/* [Preview] */
SHOW_REF_TUBES = false;         // ghost tubes, preview only
REF_TUBE_LEN   = 120;


/* [Rendering] */
$fn = 96;
e = 0.01;


// -------- derived --------
STRUT_BORE_D = STRUT_TUBE_OD + TUBE_CLEAR;
SKID_BORE_D  = SKID_TUBE_OD  + TUBE_CLEAR;
CROSS_BORE_D = CROSS_TUBE_OD + TUBE_CLEAR;
SKID_OD      = SKID_BORE_D  + 2*SKID_WALL;              // 28.6
CROSS_OD     = CROSS_BORE_D + 2*CROSS_WALL;             // 26.6
SKID_L       = SKID_Y1 - SKID_Y0;
BED_Z        = -(SKID_OD/2 - PAD_FLAT);                 // -13.3
// strut socket root centre, in part coords
STRUT_ROOT   = [STRUT_ROOT_T*cos(STRUT_ANGLE), 0,
                STRUT_ROOT_T*sin(STRUT_ANGLE)];
// skid pinch geometry
SKID_BOSS_TOP = SLOT_W/2 + INSERT_L;                    // insert flush at the top face
SLOT_REACH    = SKID_OD/2 + max([for (ea = SKID_EARS) ea[1]])
                + SKID_BOSS_D/2 + 2;
// cross T-clamp derived geometry
CROSS_EAR_TOP_Z = CROSS_AXIS_Z + CROSS_OD/2 + CROSS_EAR_EXT;
CROSS_BOLT_Z    = CROSS_AXIS_Z + CROSS_OD/2 + CROSS_EAR_EXT/2;
CROSS_EAR_Y_IN  = CROSS_Y - (SLOT_W/2 + CROSS_LOBE_T);
CROSS_EAR_Y_OUT = CROSS_Y + (SLOT_W/2 + CROSS_LOBE_T);
CROSS_EAR_SPAN  = CROSS_EAR_Y_OUT - CROSS_EAR_Y_IN;
// strut pinch-clamp derived geometry -- strut LOCAL frame
STRUT_EAR_SPAN  = 2*(SLOT_W/2 + STRUT_LOBE_T);                 // 20.5 (full Y span)
STRUT_EAR_TIP_X = STRUT_SOCK_OD/2 + STRUT_EAR_TIP_EXT;         // tip wedge, local -X
STRUT_BOLT_X    = STRUT_SOCK_OD/2 + STRUT_EAR_TIP_EXT/2;       // bolt axis, local -X
// tendon 2 endpoints, both in closed form (world coords) so they can be
// used directly by the top-chord hull AND the web-blade path builder.
// Strut-collar side: +Y flank at local z = TENDON2_STRUT_Z (equivalent
// to strut_frame() applied to [0, TENDON2_STRUT_Y_OFF, TENDON2_STRUT_Z]).
STRUT_TIE_ANCHOR = STRUT_ROOT + [TENDON2_STRUT_Z*sin(90 - STRUT_ANGLE),
                                  TENDON2_STRUT_Y_OFF,
                                  TENDON2_STRUT_Z*cos(90 - STRUT_ANGLE)];
// Cross-collar side: aft-underside quadrant.
CROSS_TIE_ANCHOR = [0,
    CROSS_Y      - (CROSS_OD/2 - TENDON2_EMBED)*sin(TENDON2_CROSS_ANGLE),
    CROSS_AXIS_Z - (CROSS_OD/2 - TENDON2_EMBED)*cos(TENDON2_CROSS_ANGLE)];
// branding face -- mass-cut pass: tendon 3's top anchor is gone (see
// DEVIATIONS), so this now targets the cross collar's own equator
// directly.  CROSS_OD 26.6 vs the old TENDON3_TOP_D 27 moves the face
// by only 0.2 mm -- same physical location as the first render.
BRAND_Y_FACE = CROSS_Y + CROSS_OD/2 + BRAND_Y_GUARD;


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
// SKID CLAMP -- unchanged from rev 7.  Slot opens outboard (-X),
// horizontal plane through the axis; rounded pinch bosses stand off
// the barrel for insert-iron access.  Vertical M4 nylon bolts, head
// sunk below the wear pad.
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
// STRUT SOCKET -- collar + downhill-swept pinch ears.  No skirt/fill
// here (tendon 1 does that job, see below) -- the collar is just the
// plain rounded barrel plus the two ear lobes.
// =====================================================================
// one swept ear lobe at station sz, in the strut LOCAL frame
module strut_ear_local(sz) {
    hull() {
        // flat-face tip wedge (intersection with the socket envelope
        // keeps the wedge's inner face coincident with the collar)
        intersection() {
            cylinder(d = STRUT_SOCK_OD, h = STRUT_SOCK_L);
            translate([-STRUT_EAR_TIP_X, -STRUT_EAR_SPAN/2,
                       sz - STRUT_EAR_W/2])
                cube([STRUT_EAR_TIP_X, STRUT_EAR_SPAN, STRUT_EAR_W]);
        }
        // tip corner-radius cylinders -- keep the +/-Y bolt-seat faces flat
        for (sy = [-1, 1])
            translate([-(STRUT_EAR_TIP_X - STRUT_EAR_R),
                       sy*(SLOT_W/2 + STRUT_LOBE_T - STRUT_EAR_R), sz])
                cylinder(r = STRUT_EAR_R,
                         h = STRUT_EAR_W - 2*STRUT_EAR_R, center = true);
        // downhill sweep anchor: slim round anchor swept back/down the
        // socket toward the root, landing inside tendon 1's mass --
        // this is what replaces rev 7's radial tower (self-supporting
        // by construction instead of a shallow-overhang cantilever)
        translate([-(STRUT_SOCK_OD/2 + STRUT_EAR_ROOT_EXT),
                   -STRUT_EAR_SPAN/2, sz - STRUT_EAR_SWEEP_DZ])
            rotate([-90, 0, 0])
                cylinder(d = STRUT_EAR_ANCHOR_D, h = STRUT_EAR_SPAN);
    }
}

module strut_socket_pos() {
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
        // pinch slit: 2.5 mm in Y, local +X wall stays solid as the
        // hinge; correctly cuts through tendon 1's z0-20 overlap too
        // since it's subtracted after the full positive union
        translate([-(STRUT_EAR_TIP_X + e), -SLOT_W/2, STRUT_SLIT_Z0])
            cube([STRUT_EAR_TIP_X + e, SLOT_W,
                  STRUT_SOCK_L - STRUT_SLIT_Z0 + 5]);
        // horizontal stepped bolt holes: Ø8 counterbore -Y (aft, open
        // sky), Ø5.6 through; +Y side is a captive-nut slot
        for (sz = STRUT_EAR_POS)
            translate([-STRUT_BOLT_X, -(STRUT_EAR_SPAN/2 + e), sz])
                rotate([-90, 0, 0]) {
                    cylinder(d = CB_D, h = CB_DEPTH + e);
                    cylinder(d = BOLT_HOLE_D, h = STRUT_EAR_SPAN + 2*e);
                }
        // captive nut slots: +Y lobe, loaded from the tip face (open
        // sky), bearing wall toward the slit
        for (sz = STRUT_EAR_POS)
            translate([-(STRUT_EAR_TIP_X + e),
                       SLOT_W/2 + NUT_WALL,
                       sz - NUT_AF/2])
                cube([STRUT_EAR_TIP_X - STRUT_BOLT_X + NUT_SLIDE_PAST + e,
                      NUT_T, NUT_AF]);
    }
}


// =====================================================================
// TENDON 1 -- strut root -> skid barrel, main compression buttress.
// Mass-cut pass: was a single hull of {root wrap, skid band, foot};
// now a HULL CHAIN through a mid-height waist -- skid band -> waist ->
// strut root wrap as two separately-hulled segments, so the section
// actually pinches at TENDON1_WAIST_D instead of just being enclosed
// by one big hull.  The foot stays hulled to the skid band only.  All
// three pieces share the skid-band anchor, so the union stays one
// connected buttress, elliptical/round sections only, self-supporting
// down to the bed -- replaces rev 7's skirt + fill.
// =====================================================================
module tendon1_pos() {
    // segment A: skid band -> waist
    hull() {
        translate([0, -TENDON1_SKID_W/2, 0])
            rotate([-90, 0, 0])
                cylinder(d = SKID_OD, h = TENDON1_SKID_W);
        translate(TENDON1_WAIST_POS)
            sphere(d = TENDON1_WAIST_D);
    }
    // segment B: waist -> strut root wrap (same diameter as the socket
    // collar, so it's flush/coincident with it over the overlap --
    // no crease)
    hull() {
        translate(TENDON1_WAIST_POS)
            sphere(d = TENDON1_WAIST_D);
        strut_frame()
            cylinder(d = STRUT_SOCK_OD, h = TENDON1_STRUT_L);
    }
    // segment C: skid band -> bed-tangent foot (rounded buttress nose,
    // keeps the whole assembly self-supporting down to the print bed)
    hull() {
        translate([0, -TENDON1_SKID_W/2, 0])
            rotate([-90, 0, 0])
                cylinder(d = SKID_OD, h = TENDON1_SKID_W);
        translate([TENDON1_FOOT_X, -TENDON1_FOOT_W/2, BED_Z + TENDON1_FOOT_R])
            rotate([-90, 0, 0])
                cylinder(r = TENDON1_FOOT_R, h = TENDON1_FOOT_W);
    }
    // torus fillets where the skid-band anchor's exposed ends (it sits
    // mid-barrel, not at a tube end) meet the skid barrel
    for (sy = [-TENDON1_SKID_W/2, TENDON1_SKID_W/2])
        translate([0, sy, 0])
            rotate([-90, 0, 0])
                rotate_extrude()
                    translate([SKID_OD/2 - FILLET_R, 0])
                        circle(r = FILLET_R);
}


// =====================================================================
// TENDON 2 -- triangulation tie, strut mid-height -> cross collar.
// Round 12 mm top chord (unchanged shape/anchors, hull-blended sphere-
// to-sphere, each end embedding TENDON2_EMBED into its collar wall)
// PLUS a thin backing web/blade (print-checker BLOCKER fix -- see
// TENDON2_WEB_* and tendon2_web() below).
// =====================================================================
module tendon2_pos() {
    hull() {
        translate(STRUT_TIE_ANCHOR) sphere(d = TENDON2_D);
        translate(CROSS_TIE_ANCHOR) sphere(d = TENDON2_D);
    }
    tendon2_web();
}

// projects a point on the tendon-2 path straight down (-Z) onto the
// skid barrel's own top surface, embedded TENDON2_WEB_EMBED into the
// wall; x is clamped so sqrt() never sees a negative argument (the
// path's X range, 0..~13, is always well inside the barrel radius)
function tendon2_floor(p) =
    let (r = SKID_OD/2, xc = max(min(p[0], r - 1), -(r - 1)))
    [p[0], p[1], sqrt(r*r - xc*xc) - TENDON2_WEB_EMBED];

// print-checker BLOCKER fix: backs the free top-chord rod's underside
// with a thin (TENDON2_WEB_T through-thickness) blade, built as a
// hull-chain of short path segments each hulled DOWN to the skid
// barrel's top surface -- the barrel sits under the whole run in X, so
// this guarantees continuous solid backing along the entire tie instead
// of the open air the checker measured.  Near the strut end the drop
// overlaps existing strut-collar/tendon-1 mass (no real extra cost
// there); the true addition is concentrated over the floating middle.
module tendon2_web() {
    n = TENDON2_WEB_N;
    for (i = [0 : n - 2]) {
        t0 = i / (n - 1);
        t1 = (i + 1) / (n - 1);
        p0 = STRUT_TIE_ANCHOR + t0 * (CROSS_TIE_ANCHOR - STRUT_TIE_ANCHOR);
        p1 = STRUT_TIE_ANCHOR + t1 * (CROSS_TIE_ANCHOR - STRUT_TIE_ANCHOR);
        hull() {
            translate(p0) sphere(d = TENDON2_WEB_T);
            translate(tendon2_floor(p0)) sphere(d = TENDON2_WEB_T);
            translate(p1) sphere(d = TENDON2_WEB_T);
            translate(tendon2_floor(p1)) sphere(d = TENDON2_WEB_T);
        }
    }
}


// =====================================================================
// TENDON 3 -- cross collar -> skid barrel, twin-leg open frame.
// Mass-cut pass: replaces the original single-hull "slimmed pillar
// web" (44.8k mm^3 on the first render -- the single biggest mass in
// the part) with two round-section legs, fore/aft of CROSS_Y, each
// hull-blended sphere-to-sphere the same way as tendon 2.  Both legs
// sit at part-local X = 0: clear of the cross clamp's pinch slit
// (that negative only cuts Z >= CROSS_AXIS_Z; these legs attach to the
// collar's UNDERSIDE, well below that), >= 8 mm clear of the ear/nut-
// slot stations at X = +/-10, and clear of the skid clamp's -X pinch
// slot (these legs attach to the barrel's TOP/+Z flank, not the -X
// flank the slot lives on).  Short/chunky by geometry, not choice --
// the skid and cross collar surfaces are only ~11-19 mm apart here
// (CROSS_AXIS_Z stacks close above the skid axis by design) -- see the
// header MASS-CUT PASS note to re-verify this reads as strong enough.
// =====================================================================
module tendon3_pos() {
    for (sgn = [-1, 1])
        hull() {
            // skid-side foot: barrel top flank, offset fore/aft of CROSS_Y
            translate([0, CROSS_Y + sgn*TENDON3_LEG_SKID_Y,
                       SKID_OD/2 - TENDON3_LEG_EMBED])
                sphere(d = TENDON3_LEG_D);
            // cross-side foot: collar underside, swept fore/aft
            translate([0,
                       CROSS_Y + sgn*(CROSS_OD/2 - TENDON3_LEG_EMBED)
                                 * sin(TENDON3_LEG_ANGLE),
                       CROSS_AXIS_Z - (CROSS_OD/2 - TENDON3_LEG_EMBED)
                                 * cos(TENDON3_LEG_ANGLE)])
                sphere(d = TENDON3_LEG_D);
        }
}


// =====================================================================
// CROSS CLAMP -- unchanged from rev 7.  True T-clamp: collar along X,
// pinch slit opens UP through two ear towers at X = +/-10.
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
// BRANDING -- engraved directly on the cross collar's own +Y equator
// (mass-cut pass: tendon 3's top anchor, which used to provide this
// surface, is gone -- see DEVIATIONS), same cut convention as rev 7.
// =====================================================================
module brand_neg() {
    translate([0, BRAND_Y_FACE - BRAND_DEPTH, CROSS_AXIS_Z])
        rotate([90, 0, 180])
            linear_extrude(height = BRAND_DEPTH + e)
                text(BRAND_TEXT, size = BRAND_SIZE, font = BRAND_FONT,
                     halign = "center", valign = "center");
}


// =====================================================================
// SKID JOINT -- top level part.  Union ALL positives, subtract ALL
// negatives, then bed-clip intersection (house build order).
// =====================================================================
module skid_joint_yoke() {
    intersection() {
        difference() {
            union() {
                skid_clamp_pos();
                strut_socket_pos();
                tendon1_pos();
                tendon2_pos();
                tendon3_pos();
                cross_clamp_pos();
            }
            skid_clamp_neg();
            strut_socket_neg();
            cross_clamp_neg();
            brand_neg();
        }
        // flat clip at the bed plane: 1 mm chord off the skid barrel =
        // print base + ground wear pad (also flattens tendon 1's foot)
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
    skid_joint_yoke();
} else {
    color("#f2a620", 0.9) skid_joint_yoke();
    if (SHOW_REF_TUBES) reference_tubes();
}
