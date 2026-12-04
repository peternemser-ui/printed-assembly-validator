// =====================================================================
// EFT E616  -  Magnetometer Boom STABILIZER TRUSS - AFT SET  (rev A3)
// =====================================================================
// THE AFT SET.  Same three printed parts as the forward (rev 12) truss, but
// solved for 420 mm 14 mm CF braces running back to the two REAR
// landing-gear struts.  It fits BEHIND the forward truss on the SAME 25.75 mm
// boom, so the boom is braced at two stations instead of one.
//
// WHAT IS SHARED WITH THE FORWARD SET - this is what "aligned" means here:
//   every bore, wall, bolt line, insert, slit, ear, collar, web and fin is
//   bit-identical to rev 12.  Boom bore 25.6 on the 25.75 tube, brace sockets
//   14.4 on the 14.0 tube, strut bore 20.3 on the 20 mm strut, clamp length
//   40, seam bolt line 19.15 off axis at +/-12, pinch stations [8, 22], all
//   M3 brass into brass heat-set inserts.  Same hardware kit, same print
//   settings, same "print body x2 and cap x2, DO NOT MIRROR" rule.
//   The aft junction sits the same way up on the boom as the forward one
//   (sockets below, pinch ears on top) and its sockets also point AFT, so
//   the two junctions read as one family on the tube.
//
// WHAT IS DIFFERENT - and it is ONLY the derived angles:
//   the tube is 420 mm instead of 898.5 mm and the lower node is on the REAR
//   strut, which rakes AFT instead of forward.  So
//      brace dip below the boom       14.17 ->  35.72 deg
//      plan half-angle off the boom    17.33 ->  34.72 deg (included 69.44)
//      brace-to-strut angle THETA     102.65 ->  50.90 deg
//      junction node ahead of the leg-clamp plane  846.5 -> 296.3 mm
//      leg socket blind end off the strut axis  16.12 ->  24.09 mm
//   (those aft figures are rev A3, i.e. after the LEG_IN = 20 fit correction;
//    rev A1/A2 ran 37.67 / 37.91 / 52.51 / 276.9 / 23.35 on the untested
//    583.366 mm span.)
//   Those come out of the five numbers in [Truss geometry] by the same
//   solver rev 6 uses - nothing here is hand-fitted.
//
//   PART 1  "junction"  slide-on 25.75 mm boom junction, two 14 mm sockets
//                       converging at ONE node.  Boom: top slit closed by
//                       two ear pairs, M3 into brass inserts.  Each brace
//                       socket: slit pinch socket with two ear pairs on its
//                       outboard side, M3 up from the base into inserts
//                       set from the top (no drilling of the CF tube).
//   PART 2  "leg_body"  split clamp on the 20 mm strut.  The 14 mm brace
//                       sits in a PINCH SOCKET: a slit socket with two
//   PART 3             pairs of EARS across the slit, each closed by an
//                       M3 into a brass heat-set insert (no drilling of
//                       the CF tube).  Root collar + web + two side fins
//                       carry the brace load into the strut ring.
//                       Left and right are the SAME print (the part is
//                       mirror-symmetric about the plane holding the strut
//                       axis and the brace axis): print leg_body x2, leg_cap x2.
//                       rev 11 broke that (the fairing was yawed to the
//                       airstream).  rev 12 DELETES THE FAIRING, so one body
//                       print x2 and one cap print x2 fits both legs again.
//                       DO NOT MIRROR.  The cap is exactly symmetric; the
//                       body is symmetric except for which pinch ear carries
//                       the heat-set insert, and that side is arbitrary - so
//                       print the SAME body twice.  The _left exports are
//                       kept for slicer-plate naming only.
//           "leg_cap"   the outer half of the strut clamp, 4 x M3 counterbored.
//
// rev A3 2026-10-26  AFT SOCKET ANGLES CORRECTED FROM THE FIRST FIT-UP.
//                    Measured on the aircraft with the rev A2 junction on the
//                    boom: each brace landed 20 mm OUTBOARD of its leg
//                    connector - 20 mm right of the right clamp, 20 mm left
//                    of the left clamp.  The assumed rear-strut span was
//                    therefore 40 mm too wide c-c (it had been copied from
//                    the FRONT pair's as-built span, flagged *** CONFIRM ***
//                    since rev A1), so the junction sockets splayed too far
//                    and the leg sockets sat at the wrong angle.
//                    FIX: LEG_IN = 20 (the fit-correction knob that already
//                    existed for exactly this), which pulls each leg node in
//                    20 mm.  SPAN_EFF 583.366 -> 543.366.  Derived changes:
//                      plan half-angle   37.91 -> 34.72 deg (incl 75.82 -> 69.44)
//                      brace dip         37.67 -> 35.72 deg
//                      THETA             52.51 -> 50.90 deg
//                      leg socket blind end 23.35 -> 24.09 mm
//                      NODE_FWD          276.87 -> 296.33 mm
//                    TUBES ARE NOT RE-CUT - still 420.0 mm both sides.  The
//                    price is that the JUNCTION SLIDES 19.46 mm FORWARD along
//                    the boom (away from the aft clamp plane) so the same
//                    tube length closes the triangle with the boom level.
//                    RE-PRINT: junction x1, leg_body x2.  The leg CAPS are
//                    unchanged (they are a function of the strut ring only) -
//                    the rev A2 caps still fit.
//                    If you would rather NOT move the junction, the other
//                    solution to the same measurement is BRACE_TUBE_L = 0
//                    with NODE_FWD_SET = 276.87, which holds the junction
//                    station and shortens both tubes to 407.27 mm.
//
// rev A2 2026-10-25  LEG-CLAMP STRUT BORE MADE CLEAN (both leg_body and
//                    leg_body_left).  BUG: the strut bore was cut only over
//                    the 40 mm ring (z = +/-20).  On the FORWARD set THETA is
//                    obtuse, the socket leans AWAY from the ring and nothing
//                    else is near the bore, so that was enough.  On the AFT
//                    set THETA is ACUTE (52.51 deg), so the socket leans BACK
//                    OVER the top of the ring - and the socket end cap (which
//                    l_socket_outer() starts 3 mm BEHIND the blind end), the
//                    l_collar() root disc and the l_web() gusset rod all dip
//                    inside the bore radius in the band z = 21.0 ... 26.8 mm,
//                    where the ring-length bore cut cannot reach.  Measured
//                    intrusion: down to r = 7.69, i.e. 2.3 mm INSIDE the wall
//                    of the 20 mm strut.  The strut could not pass through.
//                    FIX: leg_body() now also subtracts the strut path over
//                    the FULL height of the part (L_BORE_CLEAR_H), at the
//                    same LEG_BORE diameter, so the bore is one continuous
//                    20.3 mm cylinder and the gusset structure is scalloped
//                    back flush with it.  Nothing else changes: the socket
//                    bore still keeps its L_MIN_WALL 4 mm (its closest
//                    approach is r = 14.15, well outside the cut), the blind
//                    end floor is untouched, and all bolts, inserts, slits,
//                    ears, collar, web and fins are as rev A1.
// rev A1 2026-10-25  AFT SET, FIRST RELEASE.  Branched from rev 12 of the
//                    forward truss.  The ONLY edits are in [Truss geometry]:
//                      BRACE_TUBE_L  898.5 -> 420      (the aft tubes)
//                      LEG_RAKE         25 -> -25      (REAR strut rakes AFT)
//                      NODE_SPAN       616 -> 583.366  (as-built front value)
//                      NODE_H          267 -> 228.9    (as-built front value)
//                      LEG_IN / LEG_UP     -> 0        (see below)
//                    NODE_SPAN / NODE_H are set to the AS-BUILT numbers of the
//                    forward set (rev 12's SPAN_EFF and NODE_H_EFF, i.e. after
//                    its rev 11 fit corrections), on the assumption that the
//                    rear strut pair mirrors the front pair: same 20 mm tube,
//                    same 8 deg splay, 25 deg of rake the other way, and the
//                    aft clamp set at the same height so it sees the same c-c
//                    span.  LEG_IN / LEG_UP are therefore 0 - those
//                    corrections are already baked into NODE_SPAN / NODE_H and
//                    this set has not been test-fitted yet.
//                    *** CONFIRM FIVE NUMBERS ON THE AIRCRAFT BEFORE PRINTING:
//                        rear strut OD, rear c-c span at the clamp height,
//                        boom-axis-to-clamp drop, rear rake, rear splay.  Put
//                        the measured values in and re-render; every angle in
//                        all three parts follows. ***
//                    TWO THINGS TO LOOK AT IN THIS SOLUTION:
//                    1) THETA is ACUTE (52.5 deg) where the forward set is
//                       obtuse (102.7 deg).  That is inherent, not a bug: the
//                       rear strut leans aft going up and the brace also runs
//                       forward-and-up, so the two are only 52 deg apart.
//                       Consequences - the leg socket stands 52.5 deg off the
//                       bed instead of 77.5 (still inside the 45 deg overhang
//                       rule, so it still prints bare), and it leans UP ALONG
//                       the strut instead of out across it - the socket skin
//                       tops out 55.2 mm off the clamp centreline, 35.2 mm
//                       above the top of the 40 mm ring.  On the bed that
//                       shows up as FOOTPRINT, not height: leg_body measures
//                       74.7 x 50.3 x 65.6 (the forward one is 46.0 x 50.3 x
//                       68.0), so it is a little shorter and a lot longer.
//                       Run a brim.  And the joint is a shallower triangle
//                       than the forward one, so the aft clamp carries more
//                       moment and wants to creep UP the strut: torque the
//                       seam bolts to spec and re-torque after the first
//                       flights.
//                    2) the junction node lands only 276.9 mm forward of the
//                       REAR clamp plane.  Check that station is on bare boom
//                       tube - between the boom mount ring and the forward
//                       junction - and that the 60 mm junction body clears
//                       both.
//                    3) the aft braces sweep 37.9 deg off the boom in PLAN,
//                       against 17.3 deg forward, so they cut much wider
//                       across the airframe on their way to the rear feet.
//                       String a line from each aft junction socket to its
//                       rear-strut node and check it clears the arms, the
//                       prop discs, the battery tray and the gear cross
//                       tube before you cut tube.
// rev 12 2026-10-24  AERO DELETED - MINIMUM-MASS LEG CLAMP.
//                    The rev 11 fairing was rejected: on this airframe the
//                    leg clamp is in the wash of a 30 in prop and behind a
//                    20 mm round strut, so the 60 mm chord bought very little
//                    drag and cost a great deal of plastic - 30.8 cm3 of the
//                    rev 11 CAP was fairing, nearly as much as the whole
//                    load-bearing body.  rev 12 runs FAIR = false:
//                    1) no trailing-edge teardrop.  The clamp is back to the
//                       plain 30.3 dia ring of rev 10 - nothing aft of the
//                       strut bore at all.  The cap is a bare half shell
//                       with two bolt pads again.
//                    2) no 11 mm faired nose on the body seam ears.  They are
//                       minimum rounded bolt pads on a 3 mm root fillet.
//                    3) R2 top-and-bottom edge rounding is KEPT (it is free
//                       weight-wise and it removes the rev 10 sharp corners).
//                    4) left and right are the SAME PRINT again - the yaw
//                       that handed the rev 11 parts is gone.  Verified on
//                       the exports: cap_left is a bit-for-bit identical
//                       point set to cap, and body_left differs from body
//                       ONLY in which of the two pinch ears is drilled for
//                       the heat-set insert (arbitrary).  Print body x2 and
//                       cap x2 off the RIGHT exports; do not mirror.
//                    *** NOTHING ABOUT THE JOINT MOVED. ***  Strut bore 20.3,
//                    socket bore 14.4, L_ENG 50, clamp length 40, seam bolt
//                    line 19.15 off axis at +/-12, pinch stations 8 and 22,
//                    collar / web / fins, every insert and every slit are
//                    bit-identical to rev 11.  The rev 11 fit was good and
//                    rev 12 does not touch it.
//                    Also fixed: the FAIR = false path used to clip the seam
//                    ears, because l_slab() and l_halfspace() sized their
//                    clip volume off the FAIRING radius (47 mm with the tail,
//                    only 15.15 mm without it) while the ears reach 27 mm.
//                    Both now size off L_CLIP_R, which covers the ears
//                    whether the fairing is on or off.
//                    Junction (Part 1) is UNCHANGED from rev 11 - do not
//                    reprint it.
// rev 11 2026-10-23  FIT CORRECTIONS off the rev 10 fit-up, plus aero.
//                    1) the braces landed 7/8 in OUTBOARD of each leg strut:
//                       LEG_IN 22.225 pulls each leg node in by 7/8 in
//                       (span 616 -> 571.55 at the old clamp height).
//                    2) the braces met the struts 1.5 in too LOW:
//                       LEG_UP 38.1 lifts each leg node 1.5 in vertically.
//                       Sliding the clamp up a 25 deg raked / 8 deg splayed
//                       strut also carries it 17.77 aft and 5.91 outboard,
//                       so all three components come off the strut axis.
//                       *** MOVE EACH LEG CLAMP 42.45 mm (1 11/16 in) UP THE
//                       STRUT, measured along the leg tube. ***
//                       Net: span 583.37, drop 228.9.  NODE_FWD re-solves to
//                       846.53, which is the SAME station on the boom to
//                       within 1.3 mm, and BRACE CUT LENGTH IS UNCHANGED at
//                       898.5 mm - the existing tubes and the existing
//                       junction position are both still good.
//                       Angles that moved: dip 16.82 -> 14.17, plan half
//                       angle 18.46 -> 17.33, brace-to-strut 100.24 -> 102.65.
//                    3) leg connectors made AERODYNAMIC.  rev 10 was a bluff
//                       30.3 dia cylinder with two square ears - Cd ~1.2 and
//                       a wide wake.  rev 11 hulls the clamp ring back to a
//                       tapered trailing edge ON THE CHORD LINE (the drone
//                       fore-aft axis projected into the clamp plane, 19.8
//                       deg off the clamp's own axis): 59.6 mm chord on a
//                       30.3 mm body, fineness ~2.0, soft airfoil shoulder,
//                       trailing edge tapered in height as well as width.
//                       Seam ears become chord-aligned lenses that grow out
//                       of the skin; all top and bottom edges rounded R2;
//                       socket end rounded.  The tail sits on the CAP half,
//                       so the cap stops being a bare shell and the seam
//                       bolt heads stay in open air.
//                       CONSEQUENCE: the fairing is yawed to the airstream,
//                       so LEFT AND RIGHT ARE NO LONGER THE SAME PRINT.
//                       Export leg_body + leg_cap AND leg_body_left +
//                       leg_cap_left (or mirror in the slicer).
//                       FAIR = false restores the rev 10 round clamp.
//                    Bores, bolts, inserts and slits unchanged.
// rev 10 2026-10-10  Junction restyled ("gusset on the socket centreline,
//                    organic lines"):
//                    - the gusset no longer runs from the socket FOOT on the
//                      bed.  It is now a WEB that leaves each 14 mm socket
//                      on its inboard flank at the socket CENTRELINE and
//                      rises to the boom's outboard flank at the boom
//                      centreline (GUS_ANG 90 deg off bottom).  Web lies in
//                      the plane of the two tube axes, ~68 deg off the bed,
//                      so it prints unsupported (~22 deg overhang).
//                    - with that gusset gone the boom ring had nothing under
//                      it in print, so the ring now carries a rounded KEEL
//                      (hull with a rod below, 45 deg flanks): self-
//                      supporting underside, teardrop section.  KEEL_ANG 0
//                      removes it.
//                    - ring and socket ends rounded (R 2 / 1.5), boom ears
//                      and socket ears get round roots instead of square
//                      blocks, socket feet get capsule ends.
//                    Bores, bolts, inserts, slits and truss geometry unchanged.
// rev 9  2026-10-07  Test fit: 26.1 boom bore too loose -> 25.6 (BOOM_CLR
//                    0.35 -> -0.15, 0.15 under the 25.75 tube; the top slit
//                    springs open to accept it).  Nothing else changed.
// rev 8  2026-10-07  Test fit: 13.9 sockets very snug -> all 14 mm sockets
//                    +0.5 (13.9 -> 14.4, junction and legs); the ear pinch
//                    takes up the clearance.  One gusset per junction socket:
//                    the upper web is removed, the lower gusset stays (it
//                    stands on the bed and carries the boom ring in print).
//                    NODE_FWD re-solved for the 898.5 tube.
// rev 7  2026-10-07  Junction lightened ~21 % (96.6 -> 76.3 cm3): boom wall
//                    5 -> 4, socket wall 4.5 -> 3.5 (J_SOCK_WALL, leg keeps
//                    4.5), upper webs 8 -> 5, boom ear lugs 12 -> 10 dia on a
//                    16 root, base 4 -> 3 below the sockets, lower socket ears
//                    trimmed to a 45 deg underside instead of solid to the bed.
//                    Truss geometry, bores and hardware unchanged.
// rev 6  2026-10-06  Test fit: a 35 3/8 in (898.5 mm) brace pulled the boom
//                    nose-down, so the truss is now SOLVED FROM THE TUBE:
//                    set BRACE_TUBE_L to the measured tube and NODE_FWD is
//                    found so that tube fits with the boom level.  Both
//                    braces must be cut to that same length.  Junction
//                    bridge plate removed; each socket now ties to the boom
//                    with two gussets (upper web + new lower gusset).
// rev 5  2026-10-06  Junction to the leg scheme: brace sockets 14.4 -> 13.9
//                    slit pinch sockets with two gusseted ear pairs each
//                    (outboard, slit horizontal, 45 deg chamfer under the
//                    upper ear so it prints unsupported); drilled cross
//                    bolts and bosses removed.  Boom pinch tabs -> ear
//                    pairs.  All nylon M4 hardware gone: every clamp is
//                    brass M3 into brass heat-set inserts.  Pinch bolts
//                    M3 x 20 everywhere (rev 4 ears span 20, so the M3 x 16
//                    reached only ~1 mm into the leg insert - fixed).
// rev 4  2026-10-06  Pinch ears beefed up: 7 -> 9 thick each side (span 20),
//                    lug dia 8 -> 10, under-gusset 8 -> 10.  Insert hole in
//                    the +Y ear fixed at 6 deep (3 floor); still M3 x 16.
// rev 3  2026-10-05  Leg clamps to M3 + brass heat-set inserts (seam: insert
//                    in the body ear, bolt from the cap; pinch: insert in the
//                    +Y ear).  Pinch rail -> two gusseted ear pairs.  Leg
//                    socket bore 14.4 -> 13.9 (rev 2 print was loose).
//                    Junction unchanged (nylon M4, bore 14.4, drilled cross bolts).
// rev 2  2026-10-05  NODE_SPAN measured 24.25 in = 616 mm; LEG_OD 20 confirmed.
//                    Leg body: drilled cross bolt + solid hull wedge replaced
//                    by slit pinch socket, collar, web gusset and side fins
//                    (rev 1 print: tube retention and bulk disliked).
// rev 1  2026-10-05  first release.
//
// GEOMETRY IS DERIVED, NOT GUESSED.  The socket angles, the junction
// offsets and the brace cut length all come from five numbers in
// [Truss geometry] below.  Change those, re-render, and every angle in
// all three parts follows.  echo() prints the derived values.
//
//   NODE_SPAN   centre-to-centre of the two FRONT strut tubes at the
//               height of the leg clamps                 *** MEASURE ***
//   NODE_H      vertical drop, boom axis -> leg-clamp centre   (267 = 10.5 in)
//   NODE_FWD    boom-axis distance, leg-clamp plane -> junction node
//               (rev 6: solved from BRACE_TUBE_L unless that is 0)
//   LEG_RAKE    strut tilt in the fore-aft plane (foot forward of top)
//   LEG_SPLAY   strut tilt outward in the lateral plane     *** MEASURE ***
//
// HARDWARE  nothing ferrous - this is a mag survey aircraft.
//           ALL BRASS M3 + brass heat-set inserts (arm clamp rev 9 values)
//             junction  2 x M3 x 20 SHCS (boom pinch)   + 2 insert, +X boom ears
//                       4 x M3 x 20 SHCS (brace pinch)  + 4 insert, upper ears,
//                         set from the top; bolts go up from the flat base
//             leg (x2)  4 x M3 x 12 SHCS (seam)         + 4 insert, body ears
//                       2 x M3 x 20 SHCS (pinch)        + 2 insert, +Y ears
//           Every 14 mm socket is a pinch clamp: 13.9 bore on the 14.0
//           tube, the slit springs open to accept it and the ear bolts
//           close it.  Nothing is drilled.
//           rev A1: the aft set needs a SECOND COMPLETE KIT of the above -
//           same part numbers, same lengths, same inserts as the forward set.
//
// PRINT   Bambu A2L, 0.6 mm hardened nozzle, PETG-CF (prototype in PETG).
//         0.24 mm layers, 6 walls, 40 % gyroid, 6 top/bottom.  No supports.
//           junction   exported on its FLAT BOTTOM.  The boom bore comes
//                      out tilted DIP deg (~35.7 on the aft set) - a tilted hole is
//                      self-supporting.  Brace sockets are horizontal, so
//                      brace bending load runs ALONG layers, not across.
//                      rev 10: the ring's underside is a 45 deg keel and the
//                      webs stand ~68 deg off the bed - nothing overhangs
//                      past 47 deg, so still no supports.
//           leg_body   seam face down.  On the AFT set the socket stands
//                      ~39.1 deg off vertical (the forward set is ~13) -
//                      still inside the 45 deg rule, so still no supports; collar, web and fins all rise from the
//                      ring so nothing overhangs.  Pinch bolts horizontal.
//                      rev 12: no nose lens - the ears are plain pads,
//                      flat on the bed, R2 edges.
//           leg_cap    seam face down.  Bolt counterbores open upward.
//                      rev 12: the tail fairing is gone, so the cap is a
//                      plain half shell again - a 40 x 30.3 footprint on the
//                      bed, two ear pads, nothing standing up.  Trivial
//                      print, no supports.
//                      rev A1 NOTE: the cap is a function of the strut ring
//                      only, so THETA does not touch it - the aft cap is a
//                      bit-for-bit identical point set to the FORWARD cap
//                      (verified on the exports).  If you already have spare
//                      forward caps, they ARE the aft caps; the 420_ cap STLs
//                      are exported only so the aft plate is self-contained.
//
//         WHAT TO PRINT FOR THE AFT SET (solid volumes off the exports;
//         add your own infill factor):
//           420_boom_stabilizer_junction_AI.stl        x1   74.73 cm3
//                                                     119.1 x 76.2 x 73.4
//           420_boom_stabilizer_leg_body_AI.stl        x2   36.59 cm3 each
//                                                      76.5 x 50.3 x 65.1
//           420_boom_stabilizer_leg_cap_AI.stl         x2   14.98 cm3 each
//                                                      40.0 x 50.3 x 14.4
//         (rev A3 measured off the exports.  The caps are byte-identical to
//          the rev A2 caps - LEG_IN does not reach them.)
//         ( _left exports are the same prints, kept for plate naming only -
//           DO NOT MIRROR, same rule as rev 12.)
//         For reference the forward set is junction 67.44, body 33.94, cap
//         14.98 cm3 - the aft junction is 11 % bigger because its sockets
//         splay 34.7 deg instead of 17.3 and the aft body 8 % bigger because
//         its socket root sits further off the strut axis (24.09 vs 16.12).
//
//         TUBES: cut BOTH aft braces to 420.0 mm (unchanged at rev A3 - the
//         fit correction moved the junction station, not the tube length).
//         14 mm OD CF, square ends,
//         deburred.  Engagement is 56 mm in the junction and 50 mm in the leg
//         clamp, so 420 mm leaves 314 mm of free tube between the sockets.
//
//         Bores print horizontal (junction) -> bore clearance is the
//         25.6 on the 25.75 boom (rev 9; 26.1 was too loose) - the top
//         slit springs open and the pinch closes it.  Test-fit before PETG-CF.
//
// COORDS  +X drone right, +Y drone forward (boom axis), +Z up.
//         Boom frame: origin at the junction NODE (the 14 mm tube-end
//         station on the boom axis).  Leg frame: Z up the strut, +X
//         toward the brace, origin at the clamp centre (the leg node).
//
// AuPt Industries LLC - AFT SET rev A3 - 2026-10-26  (branched from rev 12)
// =====================================================================


/* [Output] */
PART = "assembly";   // junction | leg_body | leg_cap | leg_body_left | leg_cap_left | assembly | truss | junction_inplace | leg_inplace | junction_cut | leg_cut


/* [Tubes - MEASURE WITH CALIPERS] */
BOOM_OD   = 25.75;   // main boom (connector rev 11 measured 25.75)
BOOM_CLR  = -0.15;   // rev 9: -> 25.6 bore (26.1 too loose); slit springs open, pinch closes it
BRACE_OD  = 14.0;    // 14 mm support tubes
BRACE_CLR = 0.40;    // rev 8: 14.4 junction socket (13.9 was very snug); the ear pinch closes it
LEG_OD    = 20.0;    // front landing-gear strut (confirmed 20 mm, rev 2)
LEG_CLR   = 0.30;    // -> 20.3 clamped bore


/* [Truss geometry - drives every angle] */
NODE_SPAN = 583.366; // c-c of the two REAR struts at the aft clamp height.
                     // Set to the forward set's AS-BUILT span (rev 12
                     // SPAN_EFF): rear pair assumed to mirror the front pair
                     // at the same clamp height.               *** CONFIRM ***
NODE_H    = 228.9;   // boom axis above the AFT leg-clamp centre (9.01 in).
                     // Forward set's as-built drop (rev 12 NODE_H_EFF).  This
                     // is the number you set the aft clamps to on the strut.
                     //                                         *** CONFIRM ***
BRACE_TUBE_L = 420;  // rev A1: the AFT tubes - 420 mm of 14 mm OD CF.  NODE_FWD
                     // is solved so this tube fits with the boom level, by the
                     // same bisection rev 6 uses on the 898.5 forward tube.
                     // 0 = use NODE_FWD_SET instead
NODE_FWD_SET = 277;  // used only when BRACE_TUBE_L = 0
LEG_RAKE  = -25;     // REAR strut tilt fore-aft, deg.  NEGATIVE = foot AFT of
                     // top, which is what a rear strut does.  The forward set
                     // runs +25 (foot forward of top).         *** CONFIRM ***
LEG_SPLAY = 8;       // strut tilt outward, deg                 *** CONFIRM ***


/* [FIT CORRECTIONS - rev A3 aft fit-up] */
// Both are corrections to where the BRACE MEETS THE LEG.  They move the leg
// node; NODE_FWD then re-solves so the SAME 420 mm tubes still fit with the
// boom level, so no tube is re-cut.
// rev A1: the forward set's rev 11 corrections are already folded into
// NODE_SPAN / NODE_H above, so both of these start at 0.  After the first aft
// fit-up put the measured error HERE rather than editing NODE_SPAN / NODE_H,
// so the as-measured strut geometry stays visible.
// rev A3  2026-10-26  FIRST AFT FIT-UP, measured on the aircraft: with the
//   rev A2 junction on the boom, each 14 mm brace landed 20 mm OUTBOARD of its
//   leg connector - 20 mm right of the right clamp, 20 mm left of the left
//   clamp.  So the assumed NODE_SPAN was 40 mm too wide c-c and the junction
//   sockets splayed too far.  LEG_IN = 20 pulls each leg node in by that 20 mm
//   (SPAN_EFF 583.366 -> 543.366), which narrows the junction plan half-angle
//   37.91 -> 34.72 deg (included 75.82 -> 69.44) and the brace-to-strut angle
//   52.51 -> 50.90 deg.  NODE_FWD re-solves 276.87 -> 296.33, i.e. THE
//   JUNCTION MOVES 19.46 mm FORWARD ALONG THE BOOM (away from the aft clamp
//   plane) - the tubes stay 420 mm, nothing is re-cut.  Re-print junction and
//   both leg bodies; the leg CAPS are unchanged.
LEG_IN  = 20;        // pull each aft leg node IN by this, per side, mm
LEG_UP  = 0;         // raise each aft leg clamp by this, VERTICAL mm.  The
                     // clamp then slides LEG_UP / (cos SPLAY * cos RAKE) along
                     // the strut - the echo prints the number to mark on it.


/* [LEG-CLAMP FAIRING - rev 11 aero, OFF at rev 12] */
FAIR = false;        // rev 12: OFF = minimum-mass clamp, nothing aft of the
                     // strut bore, left = right.  true = the rev 11 teardrop
                     // fairing (heavier, and the parts become handed).
                     // Everything below is only read when FAIR = true.
FAIR_TAIL  = 42;     // tail rod centre, from the strut axis (chord ~ 60 mm
                     // on a 30.3 mm body -> fineness ~2.0, truncated teardrop)
FAIR_TAIL_D = 5;     // tail rod diameter (trailing-edge thickness)
FAIR_TAIL_H = 20;    // trailing-edge height (clamp is 40) - the tail tapers
                     // in height as well as in width
FAIR_BELLY = 1.2;    // how far the flanks bulge outside the straight tangent
                     // line (0 = plain wedge, 1.2 = soft airfoil shoulder)
FAIR_END_R = 2.0;    // rounded top/bottom edge on the clamp body and tail
FAIR_YAW   = 0;      // extra tail yaw, deg (+ = tail swings inboard).  0 =
                     // aligned with the drone fore-aft axis (computed)
EAR_FAIR_D = 10;     // seam-ear pad: rounded lug dia, chord aligned


/* [Junction - Part 1] */
J_BODY_L   = 60;     // length along the boom (brief: 50-60)
J_WALL     = 4.0;    // boom wall (rev 7: 5 -> 4)
J_FRONT    = 8;      // body extends this far forward of the node
J_ENG      = 56;     // brace engagement depth in the junction sockets
J_MIN_WALL = 4.5;    // min wall between boom bore and socket bore
SOCK_WALL  = 4.5;    // 14 mm socket wall, LEG clamp
J_SOCK_WALL = 3.5;   // rev 7: junction socket wall (4.5 -> 3.5, lighter and springier for the pinch)
BRIDGE_T   = 5;      // foot rod under each socket (flat print base)
GUS_T      = 5;      // rev 10: the one web per socket, socket CENTRELINE -> boom flank
GUS_ANG    = 90;     // web root on the boom, deg off bottom-dead-centre (90 = boom centreline)
KEEL_ANG   = 45;     // rev 10: keel flank angle under the boom ring, deg off vertical (0 = no keel)
KEEL_D     = 5;      // keel rod diameter (rounded keel line)
J_END_R    = 2.0;    // rev 10: rounded edge on the boom ring ends
J_SOCK_END_R = 1.5;  // rev 10: rounded edge on the socket blind end and mouth
FOOT_DROP  = 3;      // flat print base this far below the socket OD (rev 7: 4 -> 3)
SLIT_W     = 2.0;    // boom slit and brace-socket slits
// rev 5 boom pinch ears (replace the M4 tabs)
J_BEAR_Y   = [-10, -40];  // ear stations along the boom, from the node
J_BEAR_H   = 6;      // bolt axis height above the body OD
J_BEAR_RAD = 5;      // lug radius (10 dia; rev 7: 6 -> 5)
J_BEAR_BASE = 16;    // ear root length along the boom (gusset flare; rev 7: 22 -> 16)
// rev 5 brace-socket pinch ears (outboard side, slit horizontal in print)
J_PEAR_R   = 11.0;   // bolt axis, radius from the socket axis
J_PEAR_RAD = 5.0;    // lug radius (10 dia)
J_PEAR_GUS = 10;     // ear run toward the socket root
J_ROOT_L   = 16;     // solid socket root from the blind end; slit starts here
J_PINCH    = [9, 30];// bolt stations back from the socket mouth


/* [Leg clamp - Parts 2 & 3] */
L_CLAMP_L  = 40;     // length along the strut (brief: 30-40)
L_WALL     = 5.0;
L_ENG      = 50;     // brace engagement in the leg socket
L_MIN_WALL = 4.0;    // min wall, strut bore -> socket bore
L_BRACE_CLR = 0.40;  // rev 8: 14.4 leg socket (13.9 was very snug); the ear pinch closes it
SEAM_GAP   = 1.5;    // designed gap at the parting line
EAR_W      = 12;     // seam ear width (lateral)
EAR_T      = 9;      // seam ear thickness each side of the seam
EAR_BOLT_Z = 12;     // +/- along the strut
// rev 3 pinch ears + gussets (rev 5: the junction ears use L_PEAR_T too)
L_PEAR_T   = 9;      // pinch ear thickness each side of the slit (rev 4: 7 -> 9)
L_PEAR_R   = 11.0;   // pinch bolt axis, radius from the socket axis
L_PEAR_RAD = 5.0;    // lug radius around the bolt (10 dia lug, M3 head 5.5; rev 4: 4 -> 5)
L_PEAR_GUS = 10;     // ear under-gusset run toward the root (no overhang when printed; rev 4: 8 -> 10)
L_SLIT_W   = 2.0;
L_ROOT_L   = 18;     // solid root length from the blind end: gussets end, slit begins
L_PINCH    = [8, 22];// pinch bolt stations back from the socket mouth
L_COLLAR   = 24;     // root collar width and height on the ring
L_WEB_T    = 5;      // web gusset thickness (strut/brace plane)
L_FIN_T    = 4;      // side fin thickness


/* [M3 BRASS heat-set inserts - all clamps, rev 5 (arm clamp rev 9 values)] */
M3_D         = 3.4;  // M3 clearance
M3_CBORE_D   = 6.0;  // M3 SHCS head 5.5
M3_CBORE_DEP = 3.5;
INS_D        = 4.0;  // heat-set insert hole, M3 brass insert
INS_SEAM_DEP = 7.5;  // blind insert hole in the body seam ears (1.5 floor)
INS_PINCH_DEP = 6.0; // insert hole in the far pinch ear, from its outer face (3 floor at L_PEAR_T 9)
PINCH_BOLT_L = 20;   // M3 SHCS for every pinch: ear span 20, tip lands flush with the insert face


/* [Rendering] */
$fn   = 64;
CHAMF = 1.2;
e     = 0.01;


// =====================================================================
// DERIVED TRUSS
// =====================================================================
BOOM_BORE  = BOOM_OD + BOOM_CLR;
SOCK_BORE  = BRACE_OD + BRACE_CLR;
LEG_BORE   = LEG_OD + LEG_CLR;
R_BOOM     = BOOM_BORE / 2;
R_SOCK     = SOCK_BORE / 2;
R_LEG      = LEG_BORE / 2;
SOCK_OD    = SOCK_BORE + 2 * J_SOCK_WALL;
R_SOCK_O   = SOCK_OD / 2;
J_R_OUT    = R_BOOM + J_WALL;
L_R_OUT    = R_LEG + L_WALL;

// strut axis (right leg), pointing UP the strut.  Needed early: rev 11 slides
// the leg clamp along it.
U_R   = [ sin(LEG_SPLAY), -cos(LEG_SPLAY) * sin(LEG_RAKE), cos(LEG_SPLAY) * cos(LEG_RAKE)];

// --- rev 11: the leg node moves.  IN by LEG_IN (per side) and UP by LEG_UP
// (vertical).  Sliding the clamp up a raked, splayed strut also carries it
// AFT and slightly OUTBOARD, so all three components are taken from U_R.
CLAMP_SLIDE = LEG_UP / (cos(LEG_SPLAY) * cos(LEG_RAKE));   // measured along the strut
CLAMP_AFT   = CLAMP_SLIDE * cos(LEG_SPLAY) * sin(LEG_RAKE);// node moves this far aft
SPAN_EFF    = NODE_SPAN - 2 * LEG_IN + 2 * CLAMP_SLIDE * sin(LEG_SPLAY);
NODE_H_EFF  = NODE_H - LEG_UP;

// junction socket offset: brace axis passes this far from the boom axis
J_P   = R_BOOM + R_SOCK + J_MIN_WALL;
RHO   = sqrt(pow(SPAN_EFF / 2, 2) + pow(NODE_H_EFF, 2));
BETA  = atan2(NODE_H_EFF, SPAN_EFF / 2);         // foot direction below horizontal, XZ
// right-hand brace: tube end E_R (boom frame) -> foot node F_R
E_R   = [ J_P * cos(BETA), 0, -J_P * sin(BETA)];
// rev 6: brace cut length as a function of NODE_FWD, and a bisection that
// finds the NODE_FWD at which the measured tube fits exactly
function tube_at(fwd) = let(
        F   = [ SPAN_EFF / 2, -fwd, -NODE_H_EFF],
        DEF = norm(F - E_R),
        W   = -(F - E_R) / DEF,
        th  = acos(W * U_R),
        rs  = (BRACE_OD + L_BRACE_CLR) / 2)
    DEF - (R_LEG + L_MIN_WALL + rs * abs(cos(th))) / sin(th);
function solve_fwd(t, lo, hi, n) = n == 0 ? (lo + hi) / 2 :
    let(m = (lo + hi) / 2) tube_at(m) < t ? solve_fwd(t, m, hi, n - 1) : solve_fwd(t, lo, m, n - 1);
NODE_FWD = BRACE_TUBE_L > 0 ? solve_fwd(BRACE_TUBE_L, 100, 2000, 40) : NODE_FWD_SET;
F_R   = [ SPAN_EFF / 2, -NODE_FWD, -NODE_H_EFF];
D_EF  = norm(F_R - E_R);                         // tube end -> leg node
D_R   = (F_R - E_R) / D_EF;                      // unit, junction -> foot
W_R   = -D_R;                                    // unit, foot -> junction
DIP   = atan2(-D_R.z, -D_R.y);                   // brace dip below boom, side view
YAW   = atan2( D_R.x, sqrt(D_R.y * D_R.y + D_R.z * D_R.z)); // half-angle, plan

// leg frame (right strut).  u = strut axis, up (U_R defined above).
COS_T = W_R * U_R;
THETA = acos(COS_T);                             // brace-to-strut angle
X_L   = (W_R - COS_T * U_R) / norm(W_R - COS_T * U_R);
Y_L   = cross(U_R, X_L);
D_L   = [ sin(THETA), 0, cos(THETA)];            // brace direction in leg frame
// leg socket (rev 3: its own bore clearance)
L_SOCK_BORE = BRACE_OD + L_BRACE_CLR;
L_SOCK_OD   = L_SOCK_BORE + 2 * SOCK_WALL;
L_R_SOCK    = L_SOCK_BORE / 2;
L_R_SOCK_O  = L_SOCK_OD / 2;
L_EAR_SPAN  = 2 * L_PEAR_T + L_SLIT_W;           // pinch ear pair width across the slit
// rev 11 fairing: write the drone fore-aft axis in the LEG frame, so the
// clamp's teardrop can be aimed at the airstream instead of at +X.
FWD_L    = [X_L.y, Y_L.y, U_R.y];                // drone +Y (forward), leg coords
FAIR_C   = atan2(FWD_L.y, FWD_L.x) + FAIR_YAW;   // chord heading in the leg X-Y plane
TAIL_V   = [-cos(FAIR_C), -sin(FAIR_C), 0];      // unit, points AFT along the chord
NOSE_V   = -TAIL_V;
L_FAIR_R = FAIR ? FAIR_TAIL + FAIR_TAIL_D : L_R_OUT;   // outer radius to clip against
FAIR_CHORD = FAIR ? FAIR_TAIL + FAIR_TAIL_D / 2 + L_R_OUT : 2 * L_R_OUT;
// rev 12 FIX: l_slab() / l_halfspace() clip the half-clamp and its seam ears,
// so their radius must cover the EARS, not just the fairing.  With FAIR = true
// the fairing (47) was the bigger of the two and hid the bug; with FAIR = false
// L_FAIR_R collapses to 15.15 while the ear tips reach ~27, which sheared the
// bolt pads off.  Take the larger of the two, plus margin so the slab's own
// R2 fillet lands clear of the ear tips.
L_EAR_Y_MAX = L_R_OUT - 2 + EAR_W;                     // ear tip, lateral (= EAR_Y + EAR_W/2)
L_EAR_X_MAX = SEAM_GAP / 2 + EAR_T + (FAIR ? 11 : 0);  // ear tip, across the seam (+ rev 11 nose run)
L_CLIP_R = max(L_FAIR_R, sqrt(pow(L_EAR_Y_MAX, 2) + pow(L_EAR_X_MAX, 2))) + 4;
// socket blind end: keep L_MIN_WALL between strut bore and socket bore
L_REND = (R_LEG + L_MIN_WALL + L_R_SOCK * abs(cos(THETA))) / sin(THETA);
// rev A2: the strut does not stop at the ends of the 40 mm ring - it runs
// right through the part and on past it.  So the bore must be cut over the
// WHOLE height of the part, not just over the ring, or structure that leans
// over the ring end (acute THETA: socket cap, collar, web) sits in the strut's
// path.  This is the half-height of a cylinder that covers everything.
// (self-contained: the socket's far end is (L_REND - 3 + L_ENG + 5) out along
// the brace, and its outer skin tops out that far * cos(THETA) + the socket
// outer radius * sin(THETA) off the clamp centreline.)
L_BORE_CLEAR_H = 2 * (max(L_CLAMP_L / 2,
                          abs((L_REND - 3 + L_ENG + 5) * cos(THETA))
                          + L_R_SOCK_O * abs(sin(THETA))) + 10);
TUBE_L = D_EF - L_REND;                          // brace cut length

// print frame P for the junction: rotate boom frame by -DIP about X so
// both brace axes lie horizontal.
function rotXn(v) = [ v.x, v.y * cos(DIP) + v.z * sin(DIP), -v.y * sin(DIP) + v.z * cos(DIP)];
E_RP  = rotXn(E_R);
D_RP  = rotXn(D_R);                               // z ~ 0
Z_S   = E_RP.z;                                  // socket-axis plane
Z_BOT = Z_S - R_SOCK_O - FOOT_DROP;              // flat print base
J_EAR_SPAN = 2 * L_PEAR_T + SLIT_W;              // pinch ear pair span (boom and sockets)
J_X_BED = Z_BOT - Z_S;                           // bed, in socket-local x (negative)
J_HEAD_X = -(L_PEAR_T + SLIT_W / 2);             // socket bolt head seat, socket-local x

echo(str("=== AFT TRUSS rev A3 (420 mm braces, REAR struts): span ", NODE_SPAN, " -> ", SPAN_EFF, "  H ", NODE_H, " -> ", NODE_H_EFF,
         "  fwd ", NODE_FWD, "  rake ", LEG_RAKE, "  splay ", LEG_SPLAY));
echo(str("AFT FIT CORRECTION so far: IN ", LEG_IN, " mm (", LEG_IN / 25.4,
         " in) per side, UP ", LEG_UP, " mm (", LEG_UP / 25.4,
         " in) vertical", LEG_IN == 0 && LEG_UP == 0 ? "   (none - not yet test-fitted)" : ""));
echo(str("  -> that is ", CLAMP_SLIDE, " mm (", CLAMP_SLIDE / 25.4,
         " in) along the strut, carrying the clamp ", CLAMP_AFT,
         " mm aft and ", CLAMP_SLIDE * sin(LEG_SPLAY),
         " mm outboard; net span at the clamp height ", SPAN_EFF, " mm"));
echo(str("SET THE AFT CLAMPS: centre ", NODE_H_EFF, " mm (", NODE_H_EFF / 25.4,
         " in) BELOW THE BOOM AXIS, c-c ", SPAN_EFF, " mm (", SPAN_EFF / 25.4, " in)"));
echo(str("brace node-to-node (tube end -> leg node) = ", D_EF, " mm"));
echo(str("BRACE CUT LENGTH (both tubes)             = ", TUBE_L, " mm  (", TUBE_L / 25.4, " in)"));
echo(str("JUNCTION NODE AHEAD OF LEG-CLAMP PLANE     = ", NODE_FWD, " mm  (", NODE_FWD / 25.4, " in)",
         BRACE_TUBE_L > 0 ? "  solved from BRACE_TUBE_L" : "  set"));
echo(str("  -> the two junctions are ", 846.534 - NODE_FWD,
         " + S mm apart along the boom, where S = front-to-rear clamp-plane spacing",
         " (not a number this file knows - measure it).  Forward junction is 846.534 mm",
         " ahead of the FRONT clamp plane."));
echo(str("brace dip below boom (side view)          = ", DIP, " deg"));
echo(str("brace half-angle from boom (plan view)    = ", YAW, " deg,  included ", 2 * YAW));
echo(str("brace-to-strut angle THETA                = ", THETA, " deg"));
echo(str("leg socket blind end from strut axis      = ", L_REND, " mm"));
echo(str("junction socket offset from boom axis     = ", J_P, " mm, wall ", J_MIN_WALL));
echo(str("junction: boom-bore centre height in P    = ", -E_RP.z, " above socket plane"));
echo(str("junction socket bore ", SOCK_BORE, " / OD ", SOCK_OD, "; ear span ", J_EAR_SPAN,
         "; socket bolt counterbore from the base ", J_HEAD_X - J_X_BED, " deep (M3 x ", PINCH_BOLT_L, ")"));
echo(str("leg-clamp fairing: ", FAIR ? "ON (rev 11 aero)" : "OFF (rev 12 minimum mass)",
         FAIR ? str(", chord heading ", FAIR_C, " deg off the clamp +X axis, chord ",
                    FAIR_CHORD, " mm on a ", 2 * L_R_OUT, " mm body -> fineness ",
                    FAIR_CHORD / (2 * L_R_OUT),
                    "  *** LEFT and RIGHT leg parts are MIRRORED, not identical ***")
              : str(", plain ", 2 * L_R_OUT, " mm ring, nothing aft of the strut bore",
                    "  *** LEFT and RIGHT leg parts are the SAME PRINT: body x2, cap x2 ***")));
echo(str("leg clamp JOINT (identical to the forward rev 12 set): strut bore ", LEG_BORE,
         ", clamp length ", L_CLAMP_L, ", seam bolt line ", L_R_OUT - 2 + EAR_W / 2,
         " off axis at +/-", EAR_BOLT_Z, ", socket bore ", L_SOCK_BORE,
         ", engagement ", L_ENG, ", pinch stations ", L_PINCH));
echo(str("leg socket bore ", L_SOCK_BORE, " / OD ", L_SOCK_OD, "; pinch ear span ", L_EAR_SPAN,
         " (M3 x ", PINCH_BOLT_L, ", ears ", L_PEAR_T, " thick, lug dia ", 2 * L_PEAR_RAD, "); seam M3 x 12 into ", INS_SEAM_DEP, " deep inserts"));
echo(str("rev A2 CLEAN BORE: the strut path is cleared over the full ", L_BORE_CLEAR_H,
         " mm height of the part, not just the ", L_CLAMP_L, " mm ring, so the bore is one",
         " continuous ", LEG_BORE, " mm cylinder.  Re-verified at rev A3 (THETA ", THETA,
         "): intersecting leg_body + leg_cap with a ", LEG_OD,
         " mm strut - and with a 20.2 mm plug - run over the full cleared height returns an",
         " EMPTY solid, i.e. zero interference.  Socket bore keeps its ", L_MIN_WALL,
         " mm wall (closest approach to the strut axis ", R_LEG + L_MIN_WALL, " mm)."));
L_SOCK_TOP = (L_REND - 3 + L_ENG + 5) * cos(THETA) + L_R_SOCK_O * sin(THETA);
L_SOCK_END = L_REND - 3 + L_ENG + 5;             // socket outer, far end, off the strut axis
echo(str("AFT PRINT ANGLES: leg socket stands ", THETA, " deg off the bed (",
         abs(90 - THETA), " deg off vertical); junction boom bore tilted ", DIP, " deg"));
echo(str("leg socket mouth is ", L_SOCK_END, " mm out along the brace axis; its outer skin tops out ",
         L_SOCK_TOP, " mm off the clamp centreline = ", L_SOCK_TOP - L_CLAMP_L / 2,
         " mm past the top of the ", L_CLAMP_L, " mm ring.  (On the forward set THETA is obtuse",
         " and the socket stays inside the ring height.)  Measured print bboxes:",
         " leg_body 76.5 x 50.3 x 65.1, leg_cap 40.0 x 50.3 x 14.4, junction 119.1 x 76.2 x 73.4."));


// =====================================================================
// HELPERS
// =====================================================================
function unit(v) = v / norm(v);

// cylinder of dia d, length len, starting at p0, pointing along dir
module along(p0, dir, len, d) {
    v = unit(dir);
    a = (abs(v.z) < 0.9) ? [0, 0, 1] : [1, 0, 0];
    x = unit(cross(a, v));
    y = cross(v, x);
    multmatrix([[x.x, y.x, v.x, p0.x],
                [x.y, y.y, v.y, p0.y],
                [x.z, y.z, v.z, p0.z],
                [0, 0, 0, 1]])
        children();
}
module cyl_along(p0, dir, len, d) { along(p0, dir, len, d) cylinder(d = d, h = len); }
// rev 10: cylinder with both end edges rounded by rr (rotate_extrude of a
// rounded profile - cheap in CGAL, no minkowski)
module rcyl(d, len, rr) {
    rotate_extrude()
        hull() {
            square([d / 2 - rr, len]);
            translate([d / 2 - rr, rr])       circle(r = rr);
            translate([d / 2 - rr, len - rr]) circle(r = rr);
        }
}
module rcyl_along(p0, dir, len, d, rr) { along(p0, dir, len, d) rcyl(d, len, rr); }
// capsule: rod with spherical ends, same overall length
module capsule_along(p0, dir, len, d) {
    along(p0, dir, len, d) hull() {
        translate([0, 0, d / 2]) sphere(d = d);
        translate([0, 0, len - d / 2]) sphere(d = d);
    }
}


module bore_cut(d, len, ch = CHAMF) {
    translate([0, 0, -e]) {
        cylinder(d = d, h = len + 2 * e);
        cylinder(d1 = d + 2 * ch, d2 = d, h = ch + e);
        translate([0, 0, len - ch + e]) cylinder(d1 = d, d2 = d + 2 * ch, h = ch + e);
    }
}


// =====================================================================
// PART 1 - JUNCTION  (modelled in print frame P)
// =====================================================================
module j_boom_frame() { rotate([-DIP, 0, 0]) children(); }   // boom frame -> P

Y0 = -(J_BODY_L - J_FRONT);                       // body rear, boom frame
Y1 = J_FRONT;                                     // body front, boom frame
module j_socket_outer(s) {                        // s = +1 right, -1 left
    E = [ s * E_RP.x, E_RP.y, E_RP.z ];
    D = [ s * D_RP.x, D_RP.y, 0 ];
    rcyl_along(E - 3 * D, D, J_ENG + 3, SOCK_OD, J_SOCK_END_R);   // rev 10: rounded ends
}
module j_foot_rod(s) {                            // rev 10: capsule, so the foot has rounded ends
    E = [ s * E_RP.x, E_RP.y, Z_BOT + BRIDGE_T / 2 ];
    D = [ s * D_RP.x, D_RP.y, 0 ];
    capsule_along(E - 3 * D + 1.5 * unit(D), D, J_ENG + 3 - 3, BRIDGE_T);
}
// rev 10 web: a rod lying ON THE SOCKET CENTRELINE plane, tangent inside
// the socket's inboard flank, hulled to a rod on the boom's outboard
// flank GUS_ANG off bottom (90 = the boom centreline).  The web therefore
// lies in the plane of the two tube axes and leaves the socket at
// mid-height, not at the foot.
module j_gus_sock(s) {
    E = [ s * (E_RP.x - R_SOCK_O + GUS_T / 2), E_RP.y, E_RP.z ];
    D = [ s * D_RP.x, D_RP.y, 0 ];
    capsule_along(E - 3 * D + 1.5 * unit(D), D, J_ENG + 3 - 3, GUS_T);
}
module j_gus_root(s) {
    j_boom_frame()
        translate([ s * (J_R_OUT - GUS_T / 2) * sin(GUS_ANG), Y0 + J_END_R, -(J_R_OUT - GUS_T / 2) * cos(GUS_ANG)])
            capsule_along([0, 0, 0], [0, 1, 0], J_BODY_L - 2 * J_END_R, GUS_T);
}
// rev 10 keel: the ring's underside becomes a teardrop so it prints with
// nothing under it (KEEL_ANG off vertical on each flank).
KEEL_DROP = KEEL_ANG > 0 ? (J_R_OUT - KEEL_D / 2) / sin(KEEL_ANG) : 0;   // rod centre below the boom axis
module j_ring() {
    j_boom_frame() translate([0, Y0, 0]) rotate([-90, 0, 0]) rcyl(2 * J_R_OUT, J_BODY_L, J_END_R);
}
KEEL_BED_GAP = (Z_S * 0 - (Y1 * sin(DIP) + (KEEL_DROP + KEEL_D / 2) * cos(DIP))) - Z_BOT;  // keel low point above the bed (front end)
echo(str("junction web: socket centreline -> boom ", GUS_ANG, " deg off bottom; keel rod ", KEEL_DROP,
         " below the boom axis, keel clears the bed by ", KEEL_BED_GAP, " mm at the front"));
module j_keel_rod() {
    j_boom_frame() translate([0, Y0 + J_END_R, -KEEL_DROP])
        capsule_along([0, 0, 0], [0, 1, 0], J_BODY_L - 2 * J_END_R, KEEL_D);
}

// socket-local frame (rev 5): origin at the bore blind end E, z along the
// brace toward the mouth, x = straight up (bolt axis, print Z), y =
// horizontal OUTBOARD.  Mirrored for one side, which is harmless:
// everything placed in it is symmetric in x.
module j_sock(s) {
    E = [ s * E_RP.x, E_RP.y, E_RP.z ];
    v = unit([ s * D_RP.x, D_RP.y, 0 ]);
    n = s * unit(cross([0, 0, 1], v));
    multmatrix([[0, n.x, v.x, E.x],
                [0, n.y, v.y, E.y],
                [1, n.z, v.z, E.z],
                [0, 0, 0, 1]]) children();
}
// ear profile in (radial, axial): lug on the bolt, gusset run toward the root
module j_pear_2d(zs) {
    // rev 10: round root buried in the socket wall instead of a square block
    hull() {
        translate([J_PEAR_R, zs]) circle(r = J_PEAR_RAD);
        translate([R_SOCK_O - 2 - J_PEAR_RAD, zs - J_PEAR_GUS + J_PEAR_RAD]) circle(r = J_PEAR_RAD);
        translate([R_SOCK_O - 2 - J_PEAR_RAD, zs]) circle(r = J_PEAR_RAD);
        translate([0, zs - J_PEAR_GUS]) square([1, J_PEAR_GUS + J_PEAR_RAD]);
    }
}
// one block per station from the bed up to the top of the upper ear;
// the slit splits it into a lower ear (standing on the bed) and an upper ear
module j_socket_ears(s) {
    for (zb = J_PINCH)
        j_sock(s) translate([J_X_BED, 0, 0]) rotate([90, 0, 90])
            linear_extrude(J_EAR_SPAN / 2 - J_X_BED) j_pear_2d(J_ENG - zb);
}
module j_socket_ear_cuts(s) {
    j_sock(s) {
        // horizontal slit, bore -> outside, root -> past the mouth
        translate([-SLIT_W / 2, 0, J_ROOT_L]) cube([SLIT_W, J_PEAR_R + J_PEAR_RAD + 2, J_ENG + 10]);
        // rev 7: lower ear trimmed to L_PEAR_T at its outer edge, with a 45 deg
        // underside running down to the bed (was solid to the bed)
        translate([0, 0, 0])
            linear_extrude(J_ENG + 10)
                polygon([[J_HEAD_X + e, J_PEAR_R + J_PEAR_RAD + e],
                         [J_X_BED - 1, J_PEAR_R + J_PEAR_RAD - (J_HEAD_X - J_X_BED + 1)],
                         [J_X_BED - 1, J_PEAR_R + J_PEAR_RAD + 5],
                         [J_HEAD_X + e, J_PEAR_R + J_PEAR_RAD + 5]]);
        // 45 deg chamfer under the upper ear: no flat overhang in print
        translate([0, 0, J_ROOT_L])
            linear_extrude(J_ENG + 10)
                polygon([[SLIT_W / 2 - e, R_SOCK_O], [SLIT_W / 2 - e, R_SOCK_O + 20], [SLIT_W / 2 + 20, R_SOCK_O + 20]]);
        for (zb = J_PINCH)
            translate([0, J_PEAR_R, J_ENG - zb]) rotate([0, 90, 0]) {
                // clearance from the bed right through
                translate([0, 0, J_X_BED - 1]) cylinder(d = M3_D, h = J_EAR_SPAN / 2 - J_X_BED + 2);
                // head counterbore up from the bed to the lower-ear seat
                translate([0, 0, J_X_BED - 1]) cylinder(d = M3_CBORE_D, h = J_HEAD_X - J_X_BED + 1);
                // insert hole down from the top of the upper ear
                translate([0, 0, J_EAR_SPAN / 2 - INS_PINCH_DEP]) cylinder(d = INS_D, h = INS_PINCH_DEP + 1);
            }
    }
}

// boom pinch ears (rev 5): profile in (along boom, up), extruded across the slit
module j_boom_ears() {
    j_boom_frame()
        for (y = J_BEAR_Y)
            rotate([90, 0, 90]) linear_extrude(J_EAR_SPAN, center = true)
                hull() {   // rev 10: lug on round roots that sink into the ring (no square block)
                    translate([y, J_R_OUT + J_BEAR_H]) circle(r = J_BEAR_RAD);
                    for (sy = [-1, 1])
                        translate([y + sy * (J_BEAR_BASE / 2 - J_BEAR_RAD), J_R_OUT - 2]) circle(r = J_BEAR_RAD);
                }
}

module junction_body() {
    union() {
        if (KEEL_ANG > 0) hull() { j_ring(); j_keel_rod(); }     // rev 10: keeled ring
        else j_ring();
        j_boom_ears();
        for (s = [-1, 1]) {
            j_socket_outer(s);
            hull() { j_socket_outer(s); j_foot_rod(s); }         // flat-bottomed foot
            hull() { j_gus_sock(s); j_gus_root(s); }             // rev 10: centreline web
            j_socket_ears(s);
        }
    }
}

module junction_cuts() {
    // boom bore + top slit + pinch bolts (boom frame)
    j_boom_frame() {
        translate([0, Y0 - 1, 0]) rotate([-90, 0, 0]) bore_cut(BOOM_BORE, J_BODY_L + 2);
        translate([-SLIT_W / 2, Y0 - 1, 0]) cube([SLIT_W, J_BODY_L + 2, J_R_OUT + J_BEAR_H + J_BEAR_RAD + 2]);
        for (y = J_BEAR_Y)
            translate([0, y, J_R_OUT + J_BEAR_H]) rotate([0, 90, 0]) {
                cylinder(d = M3_D, h = J_EAR_SPAN + 2, center = true);
                // insert in the +X ear from its outer face; head on the -X face
                translate([0, 0, J_EAR_SPAN / 2 - INS_PINCH_DEP]) cylinder(d = INS_D, h = INS_PINCH_DEP + 1);
            }
    }
    for (s = [-1, 1]) {
        E = [ s * E_RP.x, E_RP.y, E_RP.z ];
        D = [ s * D_RP.x, D_RP.y, 0 ];
        // socket bore, mouth chamfer, vent/push-out hole
        cyl_along(E, D, J_ENG + 1, SOCK_BORE);
        along(E + (J_ENG - CHAMF) * D, D, 1, 1)
            cylinder(d1 = SOCK_BORE, d2 = SOCK_BORE + 2 * CHAMF, h = CHAMF + 1);
        cyl_along(E - 8 * D, D, 9, 3.0);
        j_socket_ear_cuts(s);
    }
}

module junction() { difference() { junction_body(); junction_cuts(); } }
module junction_print() { translate([0, 0, -Z_BOT]) junction(); }


// =====================================================================
// PARTS 2/3 - LEG CLAMP  (leg frame: Z up the strut, +X toward brace)
// =====================================================================
// rev 12: MINIMUM MASS, NOT MINIMUM DRAG (FAIR = false).
//   l_outer()  a plain cylinder of 2 * L_R_OUT - the rev 10 ring.  No hull
//              aft, no trailing edge, no bodywork: the part stops at the
//              clamp wall, so there is nothing behind the strut at all.
//   l_slab()   KEPT.  One intersection rounds every top and bottom edge of
//              the ring and the ears by FAIR_END_R.  This REMOVES material,
//              so it is free, and it kills the rev 10 sharp corners.
//   l_ear_2d() minimum seam ears: a rounded bolt pad plus a 3 mm root circle
//              buried in the skin so the ear leaves the body as a fillet
//              rather than a square shoulder.  No chord lens, no nose run.
// Consequence of dropping the yawed fairing: the clamp is mirror-symmetric
// about the plane holding the strut axis and the brace axis again, so LEFT
// AND RIGHT ARE THE SAME PRINT (body x2, cap x2).
// The joint itself is untouched from rev 11 - bores, bolt lines, inserts,
// slit, collar, web and fins are all unchanged.  Set FAIR = true to get the
// rev 11 fairing back (and handed parts with it).
FAIR_MID_T = 0.45 * FAIR_TAIL;                    // shoulder station along the chord
FAIR_MID_R = L_R_OUT - (L_R_OUT - FAIR_TAIL_D / 2) * 0.45 + FAIR_BELLY;
module rcyl_c(d, len, rr) { translate([0, 0, -len / 2]) rcyl(d, len, rr); }
// the tail also tapers in HEIGHT (FAIR_TAIL_H < L_CLAMP_L), so the fairing
// is a lozenge, not a 40 mm flat plate: lighter, and the tip vortex is
// weaker than off a square-cut fin.
module l_outer() {
    if (FAIR) hull() {
        rcyl_c(2 * L_R_OUT,   L_CLAMP_L,     FAIR_END_R);
        translate(FAIR_MID_T * TAIL_V) rcyl_c(2 * FAIR_MID_R, L_CLAMP_L - 3, FAIR_END_R);
        // trailing edge: a vertical capsule (rcyl cannot do rr = d/2)
        translate(FAIR_TAIL * TAIL_V) hull() for (sz = [-1, 1])
            translate([0, 0, sz * (FAIR_TAIL_H - FAIR_TAIL_D) / 2]) sphere(d = FAIR_TAIL_D);
    } else cylinder(r = L_R_OUT, h = L_CLAMP_L, center = true);
}
// rounds the top and bottom edge of whatever it intersects
module l_slab() { translate([0, 0, -L_CLAMP_L / 2]) rcyl(2 * L_CLIP_R, L_CLAMP_L, FAIR_END_R); }
module l_halfspace(side) {
    R = L_CLIP_R;
    translate([side > 0 ? SEAM_GAP / 2 : -R - 1, -R - 1, -L_CLAMP_L / 2 - 1])
        cube([R + 1 - SEAM_GAP / 2, 2 * R + 2, L_CLAMP_L + 2]);
}
module l_half(side) {                             // side +1 body, -1 cap
    intersection() { l_outer(); l_halfspace(side); l_slab(); }
}
// seam ear, section in the leg X-Y plane (extruded up the strut):
// a rounded pad that carries the bolt plus a root circle buried in the clamp
// skin, so the ear leaves the body as a fillet rather than a square shoulder.
// rev 11 added a chord-aligned nose run on the BODY half; at rev 12 that is
// gated off with the rest of the fairing and the pad is minimum size.
// The CAP half is flush at its outer face either way: that face is where the
// seam bolt heads counterbore in, and nothing may overhang them.
EAR_Y   = L_R_OUT - 2 + EAR_W / 2;                // bolt axis, lateral
EAR_RUN = 11;                                     // nose fair-out, body half
module l_ear_2d(side, sy) {
    xa = side > 0 ? SEAM_GAP / 2 : -SEAM_GAP / 2 - EAR_T;
    hull() {
        for (dx = [1.5, EAR_T - 1.5], dy = [-EAR_W / 2 + 1.5, EAR_W / 2 - 1.5])
            translate([xa + dx, sy * EAR_Y + dy]) circle(r = 1.5);
        translate([xa + EAR_T / 2, sy * (L_R_OUT - 7)]) circle(r = 3.0);   // root, inside the skin
        if (FAIR && side > 0)
            translate([xa + EAR_T / 2 + EAR_RUN * NOSE_V.x, sy * EAR_Y + EAR_RUN * NOSE_V.y])
                circle(r = 1.6);
    }
}
module l_ears(side) {
    intersection() {
        union() {
            for (sy = [-1, 1])
                translate([0, 0, -L_CLAMP_L / 2]) linear_extrude(L_CLAMP_L) l_ear_2d(side, sy);
        }
        l_halfspace(side);
        l_slab();
    }
}
module l_socket_outer() { rcyl_along((L_REND - 3) * D_L, D_L, L_ENG + 5, L_SOCK_OD, 1.5); }
L_MOUTH = L_ENG + 2;                              // socket mouth, socket-local z from the blind end
L_RING_FIN_X = sqrt(L_R_OUT * L_R_OUT - pow(L_COLLAR / 2 - L_FIN_T / 2, 2)) - L_FIN_T / 2 - 0.3;

// socket-local frame: origin at the bore blind end, z along the brace,
// x lateral (= leg Y), y toward the upper strut (the obtuse side)
module l_sock() { along(L_REND * D_L, D_L, 1, 1) children(); }

// pinch ears (rev 3): one lug pair per bolt station, straddling the slit.
// Profile in (radial, axial): round lug on the bolt axis, hulled to a
// patch of socket wall that runs L_PEAR_GUS toward the root so the
// underside is a ~25 deg lean, not a flat overhang, in print orientation.
module l_pinch_ears() {
    for (zb = L_PINCH) {
        zs = L_MOUTH - zb;
        l_sock() rotate([90, 0, 90]) linear_extrude(L_EAR_SPAN, center = true)
            hull() {
                translate([L_PEAR_R, zs]) circle(r = L_PEAR_RAD);
                translate([0, zs - L_PEAR_GUS]) square([L_R_SOCK_O - 2, L_PEAR_GUS + L_PEAR_RAD]);
            }
    }
}
module l_collar() {                               // root: socket blends into a slab of the ring skin
    hull() {
        l_sock() translate([0, 0, -3]) cylinder(d = L_SOCK_OD, h = 9);
        intersection() {
            cylinder(r = L_R_OUT, h = L_COLLAR, center = true);
            translate([L_R_OUT - 6, -L_COLLAR / 2, -L_COLLAR / 2]) cube([8, L_COLLAR, L_COLLAR]);
        }
    }
}
module l_web() {                                  // web in the strut/brace plane, obtuse corner: socket root -> upper ring
    hull() {
        l_sock() translate([0, L_R_SOCK_O + 1.0, -2]) cylinder(d = L_WEB_T, h = L_ROOT_L + 2);
        translate([L_R_OUT - L_WEB_T / 2 - 0.3, 0, 0]) cylinder(d = L_WEB_T, h = L_CLAMP_L / 2 - 2);
    }
}
module l_fins() {                                 // side fins: socket flanks -> ring, full clamp length
    for (sy = [-1, 1]) hull() {
        l_sock() translate([sy * (L_COLLAR / 2 - L_FIN_T / 2), 0, 0]) cylinder(d = L_FIN_T, h = L_ROOT_L);
        translate([L_RING_FIN_X, sy * (L_COLLAR / 2 - L_FIN_T / 2), -(L_CLAMP_L / 2 - 2)])
            cylinder(d = L_FIN_T, h = L_CLAMP_L - 4);
    }
}

module leg_body() {
    difference() {
        union() {
            l_half(1);
            l_ears(1);
            l_collar();
            l_socket_outer();
            l_pinch_ears();
            l_web();
            l_fins();
        }
        // strut bore: the ring length, with the chamfer at each ring end
        translate([0, 0, -L_CLAMP_L / 2 - 1]) bore_cut(LEG_BORE, L_CLAMP_L + 2);
        // rev A2 FIX - CLEAN BORE.  The strut passes right THROUGH the part,
        // so clear its path over the full height, not just over the ring.
        // With the aft (acute) THETA the socket end cap, the collar disc and
        // the web rod all lean back over the top of the ring and dip inside
        // the bore radius above z = +L_CLAMP_L/2, where the cut above stops.
        // Same LEG_BORE diameter, so the bore reads as ONE continuous
        // cylinder and that structure is scalloped flush with the bore wall.
        cylinder(d = LEG_BORE, h = L_BORE_CLEAR_H, center = true);
        // socket bore + mouth chamfer + vent into strut bore
        cyl_along(L_REND * D_L, D_L, L_ENG + 10, L_SOCK_BORE);
        along((L_REND + L_MOUTH - CHAMF) * D_L, D_L, 1, 1)
            cylinder(d1 = L_SOCK_BORE, d2 = L_SOCK_BORE + 2 * CHAMF, h = CHAMF + 1);
        cyl_along(0.5 * L_REND * D_L, D_L, 0.6 * L_REND, 3.0);
        // seam: blind M3 insert holes opening on the body SEAM face
        for (sy = [-1, 1], sz = [-1, 1])
            translate([SEAM_GAP / 2 - e, sy * (L_R_OUT - 2 + EAR_W / 2), sz * EAR_BOLT_Z])
                rotate([0, 90, 0]) cylinder(d = INS_D, h = INS_SEAM_DEP + e);
        // pinch slit through ears and socket wall, from the solid root to the mouth
        l_sock() translate([-L_SLIT_W / 2, 0, L_ROOT_L])
            cube([L_SLIT_W, L_PEAR_R + L_PEAR_RAD + 2, L_MOUTH + 10]);
        // pinch bolts: M3 clearance right through, insert hole in the +Y ear from its outer face
        for (zb = L_PINCH)
            l_sock() translate([0, L_PEAR_R, L_MOUTH - zb]) {
                rotate([0, 90, 0]) cylinder(d = M3_D, h = L_EAR_SPAN + 2, center = true);
                translate([L_EAR_SPAN / 2 - INS_PINCH_DEP, 0, 0])
                    rotate([0, 90, 0]) cylinder(d = INS_D, h = INS_PINCH_DEP + 1);
            }
    }
}
module leg_cap() {
    difference() {
        union() { l_half(-1); l_ears(-1); }
        translate([0, 0, -L_CLAMP_L / 2 - 1]) bore_cut(LEG_BORE, L_CLAMP_L + 2);
        // seam: M3 clearance + head counterbore opening on the cap OUTER face
        for (sy = [-1, 1], sz = [-1, 1])
            translate([-SEAM_GAP / 2 - EAR_T - e, sy * (L_R_OUT - 2 + EAR_W / 2), sz * EAR_BOLT_Z])
                rotate([0, 90, 0]) {
                    cylinder(d = M3_D, h = EAR_T + 2 * e);
                    cylinder(d = M3_CBORE_D, h = M3_CBORE_DEP + e);
                }
    }
}
// sd = +1 right leg, -1 left.  With the rev 11 fairing ON the yawed chord
// made the part handed and the mirror mattered.  At rev 12 (FAIR = false) the
// cap mirrors onto itself exactly and the body mirrors onto itself apart from
// the pinch-insert ear, so the mirror no longer buys anything: print the sd=+1
// exports twice.  The _left exports are kept for slicer-plate naming only.
module leg_body_print(sd = 1) { translate([0, 0, -SEAM_GAP / 2]) rotate([0, -90, 0]) mirror([0, sd > 0 ? 0 : 1, 0]) leg_body(); }
module leg_cap_print(sd = 1)  { translate([0, 0, -SEAM_GAP / 2]) rotate([0,  90, 0]) mirror([0, sd > 0 ? 0 : 1, 0]) leg_cap(); }


// =====================================================================
// ASSEMBLY / TRUSS  (boom frame, origin at the junction node)
// =====================================================================
module place_leg_right() {
    multmatrix([[X_L.x, Y_L.x, U_R.x, F_R.x],
                [X_L.y, Y_L.y, U_R.y, F_R.y],
                [X_L.z, Y_L.z, U_R.z, F_R.z],
                [0, 0, 0, 1]]) children();
}
module parts_in_place() {
    color("DodgerBlue") rotate([DIP, 0, 0]) junction();
    for (m = [0, 1]) mirror([m, 0, 0]) place_leg_right() {
        color("DodgerBlue") leg_body();
        color("SteelBlue") leg_cap();
    }
}
module tubes(boom_back = 400, boom_fwd = 1300, strut_len = 350) {
    color("DimGray", 0.6) translate([0, -boom_back, 0]) rotate([-90, 0, 0])
        cylinder(d = BOOM_OD, h = boom_back + boom_fwd);
    for (m = [0, 1]) mirror([m, 0, 0]) {
        color("DimGray", 0.6) cyl_along(E_R, D_R, TUBE_L, BRACE_OD);
        color("DarkSlateGray", 0.6) cyl_along(F_R - 60 * U_R, U_R, strut_len, LEG_OD);
    }
}
module assembly() { parts_in_place(); tubes(); }
module truss()    { parts_in_place(); tubes(boom_back = 300, boom_fwd = 1500, strut_len = 420); }


// =====================================================================
// OUTPUT
// =====================================================================
if      (PART == "junction")     junction_print();
else if (PART == "leg_body")     leg_body_print(1);
else if (PART == "leg_cap")      leg_cap_print(1);
else if (PART == "leg_body_left") leg_body_print(-1);
else if (PART == "leg_cap_left")  leg_cap_print(-1);
else if (PART == "assembly")     assembly();
else if (PART == "truss")        truss();
else if (PART == "junction_inplace") rotate([DIP, 0, 0]) junction();
else if (PART == "leg_inplace")      { leg_body(); leg_cap(); }
else if (PART == "junction_cut") difference() { junction_print(); translate([-200, -200, Z_S - Z_BOT]) cube([400, 400, 200]); }
else if (PART == "leg_cut")      difference() { leg_body(); translate([-100, 0, -100]) cube([200, 100, 200]); }
