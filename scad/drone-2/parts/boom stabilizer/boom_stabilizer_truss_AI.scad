// =====================================================================
// EFT E616  -  Magnetometer Boom STABILIZER TRUSS  (rev 19)
// =====================================================================
// Three printed parts that brace the 2 m, 25.75 mm CF magnetometer boom
// with two 14 mm CF tubes running back to the FEET of the two FRONT
// landing-gear struts.  Replaces the blue-tape mock-up.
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
//                       Left and right are mechanically the SAME print (the
//                       part is mirror-symmetric about the plane holding the
//                       strut axis and the brace axis).  rev 15: the exports
//                       carry engraved R / L labels - print leg_body AND
//                       leg_body_left one each, and leg_cap x2.
//                       rev 11 broke that (the fairing was yawed to the
//                       airstream).  rev 12 DELETES THE FAIRING, so one body
//                       print x2 and one cap print x2 fits both legs again.
//                       DO NOT MIRROR.  The cap is exactly symmetric; the
//                       body is symmetric except for which pinch ear carries
//                       the heat-set insert, and that side is arbitrary.
//                       rev 15: the _left export is the SAME geometry but
//                       carries the 'R15 L' engraving - use one of each.
//                       rev 16: leg socket turned 3 deg STEEPER (THETA_L =
//                       THETA + LEG_THETA_ADJ); labels read 'R16 R' /
//                       'R16 L' on the bodies and 'R16' on the caps.
//                       rev 17: leg socket turned 5 deg back UP (THETA_L =
//                       THETA + LEG_THETA_ADJ - LEG_THETA_UP); labels read
//                       'R17 R' / 'R17 L' on the bodies and 'R17' on the caps.
//                       rev 19: rev 17 was the WRONG DIRECTION - socket turned
//                       10 deg back DOWN (THETA_L = THETA + LEG_THETA_ADJ -
//                       LEG_THETA_UP + LEG_THETA_DOWN); labels read 'R19 R' /
//                       'R19 L' on the bodies and 'R19' on the caps.
//           "leg_cap"   the outer half of the strut clamp, 4 x M3 counterbored.
//
// rev 19 2026-11-07  LEG SOCKET 10 deg BACK DOWN - LEG PARTS ONLY.
//                    Peter: "the last adjustments to the feet were 5 degrees
//                    in the wrong direction - so we will have to adjust 10
//                    degrees in the opposite direction."  The last feet
//                    adjustment was rev 17's LEG_THETA_UP = 5 (brace 5 deg
//                    more UPWARD in the ground frame).  rev 19 swings the
//                    leg socket 10 deg the OPPOSITE way: it undoes that 5
//                    and puts 5 more in the rev 16 sense (socket DOWN the
//                    strut, brace shallower off the foot).  Done with ONE
//                    NEW NUMBER, LEG_THETA_DOWN = 10, the same lever with
//                    its own number (the BOOM_UP / BOOM_DOWN convention):
//                      THETA_L = THETA + LEG_THETA_ADJ - LEG_THETA_UP
//                                      + LEG_THETA_DOWN
//                      brace-to-strut THETA_L  99.069 -> 109.069 deg (+10.00)
//                        = 19.07 deg off the clamp's perpendicular plane
//                          (was 9.07; rev 16 was 14.07, the rev 15 solved
//                          line is 11.07)
//                      ground-frame brace rise off the foot  17.10 -> 7.10 deg
//                      leg socket blind end    15.478 -> 17.460 mm off the
//                                              strut axis
//                    Nothing is re-solved: NODE_FWD, DIP, YAW, the tube length
//                    and the JUNCTION are exactly rev 18 (solved THETA still
//                    101.069; the junction keeps the rev 18 bore pinch).  The
//                    leg socket now sits a net 8 deg off the solved brace
//                    line in the rev 16 direction (rev 17 was 2 deg off the
//                    other way).
//                    GROUND-FRAME CHECK, so the sign can be caught if it is
//                    wrong: a bigger THETA_L points the brace further DOWN
//                    THE STRUT, so the brace leaves the foot SHALLOWER -
//                    rise 17.10 -> 7.10 deg.  If a 898.5 tube followed the
//                    new leg socket exactly, its junction end would land
//                    125.0 mm LOWER and 24.8 mm further FORWARD than the
//                    rev 15 junction socket (the rev 17 socket aimed it
//                    30.7 HIGHER / 8.4 aft; rev 16 aimed it 46.5 LOWER).
//                    Numbers re-derived independently of the OpenSCAD solve
//                    (bisection replicated, matches rev 15..17 headers to
//                    0.01 deg / 0.1 mm).
//                    *** BRACE CUT LENGTH IS UNCHANGED AT 898.5 mm - DO NOT
//                    RE-CUT THE TUBES.  THE LEG CLAMPS DO NOT MOVE on the
//                    strut.  THE JUNCTION IS NOT CHANGED - do not reprint it
//                    (its rev 19 export differs from rev 18 ONLY in the
//                    engraving reading R19; the rev 18 bore pinch stands). ***
//                    LABELS: LABEL_REV is "R19", so the bodies read 'R19 R' /
//                    'R19 L' and the caps 'R19'.  The cap carries no socket
//                    and no angle, so the rev 19 cap is the rev 15..18 cap
//                    with a new engraving; reprint caps for the label only.
//                    REPRINT: leg_body AND leg_body_left ONE EACH, plus
//                    leg_cap x2 if the R19 brand is wanted on the caps.
//                    Nothing about any JOINT moved: boom bore 25.5 (rev 18),
//                    brace socket bore 14.4, strut bore 20.3, L_ENG 50,
//                    J_ENG 56, clamp length 40, every ear, slit, bolt,
//                    insert and edge round is unchanged from rev 18.  Only
//                    the LEG socket DIRECTION differs.
//                    The 420 series (aft truss) is untouched by this rev.
// rev 18 2026-11-06  JUNCTION BOOM BORE PINCHED 0.1 - JUNCTION ONLY.
//                    Fit report on the printed junction: "slightly loose on
//                    the 25 od cf tube - we need to shrink the main aperture
//                    a hair."  (The boom measures 25.75; the rev 9 bore was
//                    25.6, 0.15 under the tube.)  ONE NEW NUMBER,
//                    J_BOOM_PINCH = 0.1, shrinks the JUNCTION's boom bore
//                    cut alone:
//                      junction boom bore  25.60 -> 25.50  (0.25 under the
//                      25.75 tube; the top slit springs open to accept it
//                      and the two boom ear pairs close it, as at rev 9)
//                    DELIBERATELY NOT done through BOOM_CLR: R_BOOM feeds
//                    J_P (the socket offset off the boom axis) and through
//                    it the whole truss solve, so a BOOM_CLR change would
//                    microscopically move every angle and every leg part.
//                    J_BOOM_PINCH is applied to the bore CUT only - J_P
//                    stays 24.5, NODE_FWD stays 839.409, THETA / THETA_L /
//                    DIP / YAW are bit-identical to rev 17, the ring OD
//                    stays 33.6 (the 0.05 per side goes into the wall,
//                    4.0 -> 4.05), and the LEG PARTS ARE UNCHANGED POINT
//                    SETS except for the engraving reading R18.
//                    If 25.5 is still loose on the tube, bump J_BOOM_PINCH
//                    by another 0.1 and re-export the junction; if it will
//                    not seat with the pinch bolts out, back off to 0.05.
//                    0 = the rev 9..17 bore (25.6).
//                    REPRINT: junction x1 ONLY.  Do not reprint any leg
//                    part - a printed R17 body / cap is current (the rev 18
//                    leg exports differ from rev 17 only in the engraving).
//                    (rev 19: superseded for the LEG BODIES - the leg socket
//                    turns 10 deg back down, reprint them.  See above.)
//                    Tubes (898.5), stations and clamp positions all stand.
//                    The 420 series (aft truss) is untouched by this rev.
// rev 17 2026-11-06  LEG SOCKET 5 deg MORE UPWARD - LEG PARTS ONLY.
//                    Peter: "the boom stabilizer legs need to angle 5 degrees
//                    more upward."  Read against the CURRENT (rev 16) build:
//                    the brace must CLIMB 5 deg more steeply from the foot
//                    toward the junction, in the GROUND frame - the opposite
//                    sense of the rev 16 trim (rev 16's +3 pointed the socket
//                    further DOWN the strut and its header flagged exactly
//                    this case: "if Peter meant the brace should CLIMB more
//                    steeply, set LEG_THETA_ADJ = -3").  Done with ONE NEW
//                    NUMBER, LEG_THETA_UP = 5, the same lever as LEG_THETA_ADJ
//                    pulled the other way (the BOOM_UP / BOOM_DOWN convention:
//                    each request keeps its own number):
//                      THETA_L = THETA + LEG_THETA_ADJ - LEG_THETA_UP
//                      brace-to-strut THETA_L  104.069 -> 99.069 deg (-5.00)
//                        = 9.07 deg off the clamp's perpendicular plane
//                          (was 14.07; the rev 15 solved line is 11.07)
//                      ground-frame brace rise off the foot  12.10 -> 17.10 deg
//                      leg socket blind end    16.392 -> 15.478 mm off the
//                                              strut axis
//                    Nothing is re-solved: NODE_FWD, DIP, YAW, the tube length
//                    and the JUNCTION are exactly rev 15 (solved THETA still
//                    101.069).  The leg socket now sits a net 2 deg off the
//                    solved brace line the OTHER way (rev 16 was +3 off).
//                    GROUND-FRAME CHECK, so the sign can be caught if it is
//                    wrong: a smaller THETA_L points the brace further UP THE
//                    STRUT, so the brace leaves the foot STEEPER - rise 12.10
//                    -> 17.10 deg.  If a 898.5 tube followed the new leg
//                    socket exactly, its junction end would land 30.7 mm
//                    HIGHER and 8.4 mm further AFT than the rev 15 junction
//                    socket (the rev 16 socket aimed it 46.5 LOWER / 10.7
//                    forward).  IF the 5 deg was meant relative to the rev 15
//                    / solved geometry rather than the rev 16 build, set
//                    LEG_THETA_UP = 8 (net -5 off the solved line).  0 =
//                    rev 16 angles.
//                    (rev 19: this 5 deg proved to be the WRONG DIRECTION -
//                    LEG_THETA_DOWN = 10 swings the socket back the other
//                    way, past the rev 16 build.  See above.)
//                    *** BRACE CUT LENGTH IS UNCHANGED AT 898.5 mm - DO NOT
//                    RE-CUT THE TUBES.  THE LEG CLAMPS DO NOT MOVE on the
//                    strut.  THE JUNCTION IS NOT CHANGED - do not reprint it
//                    (its rev 17 export differs from rev 16 ONLY in the
//                    engraving reading R17). ***  (rev 18: the junction IS
//                    reprinted after all - its boom bore pinches 25.6 ->
//                    25.5 for the loose fit.  Its angles are still rev 15.)
//                    LABELS: LABEL_REV is "R17", so the bodies read 'R17 R' /
//                    'R17 L' and the caps 'R17'.  The cap carries no socket
//                    and no angle, so the rev 17 cap is the rev 15/16 cap with
//                    a new engraving; reprint caps for the label only.
//                    REPRINT: leg_body AND leg_body_left ONE EACH, plus
//                    leg_cap x2 if the R17 brand is wanted on the caps.
//                    Nothing about any JOINT moved: boom bore 25.6, brace
//                    socket bore 14.4, strut bore 20.3, L_ENG 50, J_ENG 56,
//                    clamp length 40, every ear, slit, bolt, insert and edge
//                    round is unchanged from rev 16.  Only the LEG socket
//                    DIRECTION differs.
//                    The 420 series (aft truss) is untouched by this rev.
// rev 16 2026-11-02  LEG SOCKET 3 deg STEEPER - LEG PARTS ONLY.
//                    Peter asked for the left and right leg to be "3 degrees
//                    steeper: the angle towards the junction needs to be 3
//                    degrees higher than its current angle".  The angle he
//                    is reading is the brace-to-strut angle THETA that the
//                    echo and the blueprint report for the leg socket, and
//                    "steeper" is the rev 15 sense of the word (rev 15 called
//                    THETA 98.65 -> 101.07 "the LEG socket STEEPENS").  So:
//                      brace-to-strut THETA_L  101.069 -> 104.069 deg (+3.00)
//                        = 14.07 deg off the clamp's perpendicular plane
//                          (was 11.07)
//                      leg socket blind end    15.827 -> 16.392 mm off the
//                                              strut axis
//                    It is done with ONE NEW NUMBER, LEG_THETA_ADJ = 3, that
//                    turns the LEG socket alone about the clamp centre, in
//                    the strut/brace plane.  Nothing is re-solved: NODE_FWD,
//                    DIP, YAW, the tube length and the JUNCTION are exactly
//                    rev 15 (THETA, the solved angle, is still 101.069; the
//                    leg is BUILT to THETA_L = THETA + LEG_THETA_ADJ).  The
//                    leg socket is therefore 3 deg off the solved brace line
//                    BY DESIGN, and the assembly / truss views show it so.
//                    GROUND-FRAME CHECK, so the sign can be caught if it is
//                    wrong: a bigger THETA points the brace further DOWN THE
//                    STRUT, so in the ground frame the brace leaves the foot
//                    SHALLOWER - its rise goes 15.10 -> 12.10 deg.  If a
//                    898.5 tube followed the new leg socket exactly, its
//                    junction end would land 46.5 mm LOWER and 10.7 mm further
//                    forward than the rev 15 junction socket.  If Peter meant
//                    the brace should CLIMB more steeply toward the junction,
//                    set LEG_THETA_ADJ = -3 instead (THETA_L 98.07, rise 18.10,
//                    junction end 45.9 mm HIGHER).  0 = rev 15 angles.
//                    (rev 17: the legs were asked back UP 5 deg - carried in
//                    its own number LEG_THETA_UP, net trim now -2.  See above.)
//                    *** BRACE CUT LENGTH IS UNCHANGED AT 898.5 mm - DO NOT
//                    RE-CUT THE TUBES.  THE LEG CLAMPS DO NOT MOVE on the
//                    strut.  THE JUNCTION IS NOT CHANGED - do not reprint it
//                    (its rev 16 export differs from rev 15 ONLY in the
//                    engraving reading R16). ***
//                    LABELS: LABEL_REV is "R16", so the bodies read 'R16 R' /
//                    'R16 L' and the caps 'R16' ("brand the feet too").  The
//                    cap carries no socket and no angle, so the rev 16 cap is
//                    the rev 15 cap with a new engraving; reprint caps for
//                    the label only.
//                    REPRINT: leg_body AND leg_body_left ONE EACH, plus
//                    leg_cap x2 if the R16 brand is wanted on the caps.
//                    Nothing about any JOINT moved: boom bore 25.6, brace
//                    socket bore 14.4, strut bore 20.3, L_ENG 50, J_ENG 56,
//                    clamp length 40, every ear, slit, bolt, insert and edge
//                    round is unchanged from rev 15.  Only the LEG socket
//                    DIRECTION differs.
//                    The 420 series (aft truss) is untouched by this rev.
// rev 15 2026-11-01  FOOT MISS CORRECTION - BRACE TRIANGLE 1.5 in SHORTER.
//                    Fitted up with the rev 13 junction at its station and
//                    the boom held LEVEL: the brace tube came off the junction
//                    socket and landed 1.5 in (38.1 mm) BELOW the leg socket
//                    at the FOOT end.  The rev 13 raise OVERSHOT - the real
//                    node-to-foot drop is 254.3 mm, not 292.4.  rev 15 adds
//                    one number, BOOM_DOWN = 38.1, which takes the measured
//                    miss straight back off the vertical leg of the brace
//                    triangle (net boom raise vs rev 12 is now exactly
//                    1.0 in).  THE LEG CLAMPS DO NOT MOVE - still 42.45 mm
//                    up the strut, where rev 11 put them.  As at rev 13 the
//                    whole correction is carried in the ANGLES.
//                    NODE_H_EFF 292.4 -> 254.3, and with the 898.5 mm tubes
//                    held fixed NODE_FWD re-solves 827.22 -> 839.41:
//                      brace dip below boom  18.3923 -> 15.8424 deg (-2.55)
//                        = the JUNCTION socket angle REDUCES
//                      plan half-angle       17.4712 -> 17.3865 deg  (incl
//                                            34.9425 -> 34.7731)
//                      brace-to-strut THETA  98.6546 -> 101.069 deg (+2.41)
//                        = the LEG socket STEEPENS, 8.65 -> 11.07 deg off
//                          the clamp's perpendicular plane (clamp frame;
//                          in the GROUND frame the brace leaves the foot
//                          shallower - one tube, one axis, both true)
//                      leg socket blind end   15.409 -> 15.827 mm off the
//                                             strut axis
//                    *** BRACE CUT LENGTH IS UNCHANGED AT 898.5 mm (35 3/8 in)
//                    - DO NOT RE-CUT THE TUBES. ***  The only assembly change
//                    is that the junction clamps 12.19 mm (0.48 in) further
//                    FORWARD on the boom than the rev 13 station - it gives
//                    back 12.19 of the 19.32 mm that rev 13 moved it aft.
//                    Mark the new station before you slide the old junction
//                    off.
//                    Why the net raise is 1.0 in when rev 12 measured 2.5:
//                    the rev 12 figure was a loaded ATTITUDE reading out at
//                    the boom (longer lever arm, plus compliance); the
//                    rev 15 figure is a direct static fit at the feet of a
//                    hard interference the tubes cannot seat through.  The
//                    direct measurement governs.  After assembly, re-check
//                    boom attitude under load before trimming further.
//                    REPRINT: junction x1, plus leg_body AND leg_body_left
//                    ONE EACH (see LABELS below).  The leg CAP carries no
//                    socket and no angle - verified on the export before the
//                    labels went on, the rev 15 cap was an identical point
//                    set to the rev 14 cap - so the printed rev 14 caps are
//                    still mechanically current, and reprinting them buys
//                    the R15 label ONLY.
//                    LABELS (also rev 15): every part carries an engraved
//                    revision mark and the leg bodies carry their SIDE -
//                    'R15 R' / 'R15 L' on the +Y seam-ear pad (0.6 deep, the
//                    pad faces up in print), 'R15' on the cap pad between
//                    the seam counterbores, 'R15' along the crown of the
//                    junction's right socket (0.8 deep).  Labels are cut in
//                    the PRINT frame, after the export mirror, so no text
//                    prints backwards.  The bodies stay MIRROR-EQUIVALENT
//                    mechanically (the rev 12 rule stands - either fits
//                    either strut), but from rev 15 print ONE OF EACH export
//                    and fit them as labelled; caps never carry a side.
//                    Nothing about any JOINT moved: boom bore 25.6, brace
//                    socket bore 14.4, strut bore 20.3, L_ENG 50, J_ENG 56,
//                    clamp length 40, every ear, slit, bolt, insert and edge
//                    round is unchanged from rev 14.  Only the socket
//                    DIRECTIONS and the junction's print tilt differ.
//                    The 420 series (aft truss) is untouched by this rev.
// rev 14 2026-10-30  LEG-CLAMP EDGES ROUNDED FOR REAL.
//                    The clamp sits in the downwash of a 30 in prop with its
//                    axis along the strut, so the flow arrives ON THE END of
//                    the clamp - the top face is the leading edge, and up to
//                    rev 13 it met the 30.3 skin at a square 90 deg shoulder.
//                    *** rev 12 claimed "R2 top-and-bottom edge rounding is
//                    KEPT".  IT WAS NOT.  *** l_slab() applies FAIR_END_R at
//                    radius L_CLIP_R, and the rev 12 fix pushed L_CLIP_R 4 mm
//                    CLEAR of the ear tips (26.97 -> 30.97) so the fillet
//                    would stop shearing the bolt pads.  That also put it
//                    clear of the 30.3 ring, so from rev 12 to rev 13 the
//                    fillet rounded nothing at all.  Measured on the rev 13
//                    export: material reached the FULL radius 15.150 right at
//                    z = +/-20 on both ends.  Square edges, top and bottom.
//                    rev 14 rounds them properly, two places:
//                    1) the ring.  l_outer() at FAIR = false was a plain
//                       cylinder; it is now rcyl_c(..., L_EDGE_R) - a true
//                       R3 bullnose on both ends.  Verified: the crown radius
//                       at z = +/-20 is now 12.150, i.e. 15.150 - 3.000, which
//                       leaves a 2.0 mm flat rim before the 20.3 strut bore.
//                    2) the four seam-ear bolt pads, via prism_round_z(), a
//                       new helper that extrudes a CONVEX 2D profile with its
//                       top and bottom edges rounded (hull of a fan of offset
//                       extrusions walking the fillet arc).  Ear tip radius at
//                       the end plane goes 26.546 -> 23.156.
//                    THE SEAM IS UNTOUCHED.  The ear rounding envelope is
//                    built from a SEAM-SYMMETRIC footprint (l_ear_env_2d
//                    spans both halves), so it never pulls back from the
//                    parting line: verified on the export, seam-plane material
//                    still runs the full -20.000 .. +20.000 on both the ring
//                    and the pads, so body and cap mate flush as before.
//                    COST: NEGATIVE.  Unlike the rev 11 fairing this removes
//                    material - body 33.57 -> 33.22 cm3, cap 14.98 -> 14.63,
//                    the pair 48.55 -> 47.85 cm3 (-1.5 %), about 1 g off the
//                    aircraft for the two legs.
//                    *** REPRINT ALL FOUR LEG PARTS - THE CAPS TOO. ***  This
//                    SUPERSEDES the rev 13 line "DO NOT REPRINT THE CAPS":
//                    the cap is built from l_half() and l_ears(), which are
//                    exactly the two modules rev 14 changes.
//                    Nothing else moved.  Every bore, bolt, insert, slit and
//                    socket angle is identical to rev 13, and the JUNCTION is
//                    untouched (it shares no module with the leg clamp) -
//                    print the rev 13 junction, it is still current.
//                    The 420 series (aft truss) is untouched by this rev.
// rev 13 2026-10-30  BOOM ATTITUDE CORRECTION - BOOM RAISED 2.5 in.
//                    Measured on the rev 12 print, in place: the truss held
//                    the boom NOSE-DOWN.  At the junction station the boom
//                    axis sat 2.5 in (63.5 mm) BELOW level.  rev 13 adds one
//                    number, BOOM_UP = 63.5, which raises the JUNCTION end of
//                    the brace triangle.  THE LEG CLAMPS DO NOT MOVE - they
//                    stay exactly where rev 11 put them (42.45 mm up the
//                    strut).  The whole correction is carried in the ANGLES.
//                    NODE_H_EFF 228.9 -> 292.4, and with the 898.5 mm tubes
//                    held fixed NODE_FWD re-solves 846.53 -> 827.22:
//                      brace dip below boom  14.1726 -> 18.3923 deg  (+4.22)
//                      plan half-angle       17.3279 -> 17.4712 deg  (incl
//                                            34.6558 -> 34.9425)
//                      brace-to-strut THETA 102.6522 -> 98.6546 deg  (-4.00)
//                      leg socket blind end   16.118 -> 15.409 mm off the
//                                             strut axis
//                    *** BRACE CUT LENGTH IS UNCHANGED AT 898.5 mm (35 3/8 in)
//                    - DO NOT RE-CUT THE TUBES. ***  The only assembly change
//                    is that the junction clamps 19.32 mm (0.76 in) FURTHER
//                    AFT on the boom than the rev 12 print did, i.e. 19.32 mm
//                    closer to the leg-clamp plane.  Mark the new station
//                    before you slide the old junction off.
//                    REPRINT: junction x1, leg_body x2.  The leg CAP carries
//                    no socket and no angle - l_half/l_ears/LEG_BORE only -
//                    so cap and cap_left come out an IDENTICAL POINT SET to
//                    rev 12 (verified on the export: same 1406 vertices, same
//                    facet count; only the facet enumeration order differs).
//                    The printed caps are still good - DO NOT REPRINT THEM,
//                    and the rev 12 cap STLs are left in place untouched.
//                    Nothing about any JOINT moved: boom bore 25.6, brace
//                    socket bore 14.4, strut bore 20.3, L_ENG 50, J_ENG 56,
//                    clamp length 40, every ear, slit, bolt and insert is
//                    unchanged from rev 12.  Only the socket DIRECTIONS and
//                    the junction's print tilt differ.
//                    The 420 series (aft truss) is untouched by this rev.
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
//
// PRINT   Bambu A2L, 0.6 mm hardened nozzle, PETG-CF (prototype in PETG).
//         0.24 mm layers, 6 walls, 40 % gyroid, 6 top/bottom.  No supports.
//           junction   exported on its FLAT BOTTOM.  The boom bore comes
//                      out tilted DIP deg (~16) - a tilted hole is
//                      self-supporting.  Brace sockets are horizontal, so
//                      brace bending load runs ALONG layers, not across.
//                      rev 10: the ring's underside is a 45 deg keel and the
//                      webs stand ~68 deg off the bed - nothing overhangs
//                      past 47 deg, so still no supports.
//           leg_body   seam face down.  The socket stands ~11 deg off
//                      vertical; collar, web and fins all rise from the
//                      ring so nothing overhangs.  Pinch bolts horizontal.
//                      rev 12: no nose lens - the ears are plain pads,
//                      flat on the bed, R2 edges.
//           leg_cap    seam face down.  Bolt counterbores open upward.
//                      rev 12: the tail fairing is gone, so the cap is a
//                      plain half shell again - a 40 x 30.3 footprint on the
//                      bed, two ear pads, nothing standing up.  Trivial
//                      print, no supports.
//         Bores print horizontal (junction) -> bore clearance is the
//         25.5 on the 25.75 boom (rev 18; 25.6 was slightly loose, 26.1
//         much too loose) - the top slit springs open and the pinch closes
//         it.  Test-fit before PETG-CF.
//
// COORDS  +X drone right, +Y drone forward (boom axis), +Z up.
//         Boom frame: origin at the junction NODE (the 14 mm tube-end
//         station on the boom axis).  Leg frame: Z up the strut, +X
//         toward the brace, origin at the clamp centre (the leg node).
//
// AuPt Industries LLC - rev 19 - 2026-11-07
// =====================================================================


/* [Output] */
PART = "assembly";   // junction | leg_body | leg_cap | leg_body_left | leg_cap_left | assembly | truss | junction_inplace | leg_inplace | junction_cut | leg_cut


/* [Tubes - MEASURE WITH CALIPERS] */
BOOM_OD   = 25.75;   // main boom (connector rev 11 measured 25.75)
BOOM_CLR  = -0.15;   // rev 9: -> 25.6 bore (26.1 too loose); slit springs open, pinch closes it
                     // (rev 18: the junction bore pinches a further 0.1 via
                     // J_BOOM_PINCH below.  DO NOT retune the fit here -
                     // R_BOOM feeds J_P and the truss solve, so changing
                     // BOOM_CLR ripples into every leg angle.)
BRACE_OD  = 14.0;    // 14 mm support tubes
BRACE_CLR = 0.40;    // rev 8: 14.4 junction socket (13.9 was very snug); the ear pinch closes it
LEG_OD    = 20.0;    // front landing-gear strut (confirmed 20 mm, rev 2)
LEG_CLR   = 0.30;    // -> 20.3 clamped bore


/* [Truss geometry - drives every angle] */
NODE_SPAN = 616;     // c-c of the two front struts at clamp height (measured 24.25 in)
NODE_H    = 267;     // boom axis above leg-clamp centre  (10.5 in)
BRACE_TUBE_L = 898.5;  // rev 6: MEASURED brace tube, 35 3/8 in.  NODE_FWD is solved so this tube holds the boom level. 0 = use NODE_FWD_SET
NODE_FWD_SET = 850;  // used only when BRACE_TUBE_L = 0
LEG_RAKE  = 25;      // strut tilt fore-aft, deg (0 = vertical)  *** MEASURE ***
LEG_SPLAY = 8;       // strut tilt outward, deg                  *** MEASURE ***


/* [rev 11 FIT CORRECTIONS - measured on the rev 10 print, in place] */
// Both are corrections to where the BRACE MEETS THE LEG.  They move the leg
// node; NODE_FWD then re-solves so the SAME 898.5 mm tubes still fit with the
// boom level, so no tube is re-cut.
LEG_IN  = 22.225;    // 7/8 in: rev 10 brace landed 7/8 in OUTBOARD of each
                     // strut.  Pull the leg node IN by this, per side
                     // (= NODE_SPAN 616 -> 571.55 at the old clamp height).
LEG_UP  = 38.1;      // 1.5 in: rev 10 brace met the strut 1.5 in too low.
                     // VERTICAL rise of the leg clamp.  The clamp slides
                     // LEG_UP / (cos SPLAY * cos RAKE) = 42.45 along the
                     // strut - see the echo for the number to mark on the leg.
                     // IF THE 1.5 in WAS MEASURED ALONG THE LEG TUBE rather
                     // than vertically, set LEG_UP = 34.19 instead and the
                     // clamp slides exactly 38.1 (1.5 in) up the strut.


/* [rev 13 FIT CORRECTION - boom attitude, measured on the rev 12 print] */
// LEG_IN / LEG_UP above move the LEG end of the brace (they are corrections to
// where the brace meets the strut, and LEG_UP physically re-positions the
// clamp on the leg tube).  BOOM_UP is different: it moves the BOOM end.  The
// leg clamps stay exactly where rev 11 put them; the junction's socket angles
// change so that the same brace tubes stand the boom BOOM_UP mm higher above
// the leg-clamp plane than rev 12 did.
BOOM_UP = 63.5;      // 2.5 in: the rev 12 truss held the boom NOSE-DOWN - the
                     // junction station sat 2.5 in BELOW level.  Raise the
                     // junction node by this, VERTICAL mm, leg clamps unmoved.
                     // Effect: NODE_H_EFF 228.9 -> 292.4, so the brace
                     // triangle gets taller and the sockets dip harder:
                     //   brace dip below boom   14.17 -> 18.39 deg
                     //   plan half-angle        17.33 -> 17.47 deg (incl 34.94)
                     //   brace-to-strut THETA  102.65 -> 98.65 deg
                     // NODE_FWD re-solves 846.53 -> 827.22, i.e. THE JUNCTION
                     // MOVES 19.32 mm (0.76 in) AFT ALONG THE BOOM, toward the
                     // leg-clamp plane.  BRACE CUT LENGTH IS STILL 898.5 mm -
                     // nothing is re-cut, the existing tubes are still good.
                     // Re-print the JUNCTION and BOTH LEG BODIES.  The leg CAPS
                     // carry no socket and no angle, so they are UNCHANGED.
                     // 0 = back to the rev 12 angles (only with BOOM_DOWN
                     // also 0).
                     // (rev 15: the measured miss at the FOOT pulls part of
                     // this back out again - see BOOM_DOWN below.)


/* [rev 15 FIT CORRECTION - brace missed the foot, measured on the rev 13/14 print] */
// Same lever as BOOM_UP, pulled the other way, off a new measurement.  With
// the rev 13 junction mounted at its station and the boom held LEVEL, the
// brace tube landed 1.5 in BELOW the leg socket at the FOOT end: rev 13's
// 2.5 in raise overshot.  BOOM_DOWN takes the measured miss straight off the
// vertical leg of the brace triangle (the node really stands 254.3 mm above
// the leg clamps, not 292.4).  THE LEG CLAMPS DO NOT MOVE and the tubes are
// NOT re-cut; NODE_FWD re-solves and the junction slides 12.19 mm (0.48 in)
// FORWARD along the boom vs the rev 13 station.
BOOM_DOWN = 38.1;    // 1.5 in: the brace tube end fell this far below the leg
                     // socket, measured VERTICALLY at the foot, junction
                     // mounted, boom level.  Effect: NODE_H_EFF 292.4 -> 254.3
                     // and the sockets relax:
                     //   brace dip below boom   18.39 -> 15.84 deg (junction
                     //                          socket angle REDUCED)
                     //   plan half-angle        17.47 -> 17.39 deg (incl 34.77)
                     //   brace-to-strut THETA   98.65 -> 101.07 deg (leg
                     //                          socket STEEPER off the clamp)
                     // Re-print the JUNCTION and BOTH LEG BODIES; the caps
                     // are unchanged (rev 15 adds only the engraved label
                     // to the cap export).  IF THE 1.5 in WAS MEASURED ALONG THE
                     // STRUT rather than vertically, set BOOM_DOWN = 34.19
                     // instead (38.1 * cos RAKE * cos SPLAY).  The 898.5
                     // tube sags ~1 mm cantilevered and the unsnugged
                     // socket adds slop - measure with the pinch SNUG and
                     // the tube supported, and re-set this if it reads
                     // differently.  0 = back to the rev 13/14 angles.


/* [rev 16 - LEG SOCKET ANGLE TRIM, leg parts only] */
// Turns the LEG socket about the clamp centre, in the strut/brace plane,
// WITHOUT re-solving the truss.  Positive = THETA bigger = the socket points
// further DOWN THE STRUT (the rev 15 sense of "steeper": more degrees off the
// clamp's perpendicular plane; in the ground frame the brace leaves the foot
// shallower).  NODE_FWD, DIP, YAW, tube length and the JUNCTION do not change.
LEG_THETA_ADJ = 3;   // deg.  rev 16: Peter asked for the legs "3 degrees
                     // steeper - the angle towards the junction 3 degrees
                     // higher": THETA_L 101.07 -> 104.07, 14.07 deg off the
                     // clamp's perpendicular (was 11.07).  Leg socket blind
                     // end 15.83 -> 16.39 off the strut axis.  A 898.5 tube
                     // following this socket puts its junction end 46.5 mm
                     // LOWER than the rev 15 junction socket - if the brace
                     // was meant to CLIMB more steeply, use -3.  0 = rev 15.
                     // (rev 17: that is what was asked - see LEG_THETA_UP
                     // below, which pulls 5 deg back the other way.  This
                     // number is left at 3 as the rev 16 record.)


/* [rev 17 - LEG SOCKET BACK UP 5 deg, leg parts only] */
// Same lever as LEG_THETA_ADJ, pulled the OTHER way (the BOOM_UP / BOOM_DOWN
// convention: each request keeps its own number).  Positive = THETA_L smaller
// = the socket points further UP the strut = the brace CLIMBS more steeply
// from the foot toward the junction in the GROUND frame.  NODE_FWD, DIP, YAW,
// tube length and the JUNCTION do not change.
LEG_THETA_UP = 5;    // deg.  rev 17: Peter asked for the legs to "angle 5
                     // degrees more upward" - read against the rev 16 build:
                     // THETA_L 104.07 -> 99.07, 9.07 deg off the clamp's
                     // perpendicular (was 14.07; rev 15 solved line 11.07).
                     // Ground-frame brace rise off the foot 12.10 -> 17.10
                     // deg.  Blind end 16.39 -> 15.48 off the strut axis.
                     // A 898.5 tube following this socket puts its junction
                     // end 30.7 mm HIGHER / 8.4 mm AFT of the rev 15 junction
                     // socket (rev 16 aimed it 46.5 LOWER).  If the 5 deg was
                     // meant vs the rev 15 geometry instead, use 8.
                     // 0 = rev 16 angles.
                     // (rev 19: this proved to be the WRONG DIRECTION - see
                     // LEG_THETA_DOWN below, which pulls 10 deg back the
                     // other way.  This number is left at 5 as the rev 17
                     // record.)


/* [rev 19 - LEG SOCKET BACK DOWN 10 deg, leg parts only] */
// rev 17's 5 deg "more upward" was the WRONG DIRECTION: "the last adjustments
// to the feet were 5 degrees in the wrong direction - so we will have to
// adjust 10 degrees in the opposite direction."  Same lever once more, with
// its own number (the BOOM_UP / BOOM_DOWN convention).  Positive = THETA_L
// bigger = the socket points further DOWN the strut = the brace leaves the
// foot SHALLOWER in the ground frame.  NODE_FWD, DIP, YAW, tube length and
// the JUNCTION do not change.
LEG_THETA_DOWN = 10; // deg.  rev 19: undoes rev 17's 5 up and adds 5 more in
                     // the rev 16 sense: THETA_L 99.07 -> 109.07, 19.07 deg
                     // off the clamp's perpendicular (was 9.07; rev 16 was
                     // 14.07, solved line 11.07).  Ground-frame brace rise
                     // off the foot 17.10 -> 7.10 deg.  Blind end 15.48 ->
                     // 17.46 off the strut axis.  A 898.5 tube following
                     // this socket puts its junction end 125.0 mm LOWER /
                     // 24.8 mm FORWARD of the rev 15 junction socket (rev 17
                     // aimed it 30.7 HIGHER, rev 16 46.5 LOWER).
                     // 0 = rev 17/18 angles.


/* [rev 18 - JUNCTION BOOM BORE PINCH, junction only] */
// The printed junction was slightly loose on the boom.  This shrinks the
// JUNCTION's boom bore cut and nothing else: J_P (socket offset), the truss
// solve, the ring OD and every leg part are bit-identical to rev 17 - the
// 0.05 per side goes into the boom wall (4.0 -> 4.05).
J_BOOM_PINCH = 0.10; // mm off the bore DIAMETER.  rev 18: 25.60 -> 25.50 on
                     // the 25.75 tube (0.25 under; the top slit springs open
                     // and the ear bolts close it).  Still loose: +0.1 more.
                     // Won't seat with the pinch bolts out: back off to 0.05.
                     // 0 = the rev 9..17 bore.


/* [rev 15 - PART LABELS, engraved] */
// Every part now carries its revision, and the leg BODIES carry their side.
// The side labels make the arbitrary rev 12 choice explicit: the bodies are
// still MIRROR-EQUIVALENT mechanically, but from rev 15 you print leg_body
// (R) and leg_body_left (L) ONE EACH and fit them as labelled.  Caps are NOT
// handed - either cap fits either leg - so they carry the rev only.  Labels
// are cut in the PRINT frame, after the export mirror, so no text ever
// prints backwards.  All three label faces point UP in print (seam-ear pads
// on the legs, socket crown on the junction): crisp top-surface engraving,
// no support impact, and no label touches a bore, slit, seat or insert.
LABEL_REV    = "R19"; // bump with the revision
LABEL_H      = 5;     // letter height, mm
LABEL_DEEP   = 0.6;   // engraving depth on the flat leg-ear pads (the seam
                      // inserts stop 1.5 below that face; the text stays
                      // inside x +/-9.5, clear of the insert stations +/-12)
LABEL_DEEP_J = 0.8;   // junction socket crown (curved: 0.8 on the crown line
                      // thins to ~0.5 at the letter edges)
LABEL_FONT   = "Liberation Sans:style=Bold";


/* [rev 14 - ROUNDED CLAMP EDGES, aero] */
// The leg clamp sits in the downwash of a 30 in prop with its axis along the
// strut, so the flow arrives roughly ON THE END of the clamp: the top face is
// the leading edge.  Up to rev 13 that face met the Ø30.3 skin at a square
// 90 deg shoulder.  (rev 12's note says R2 edge rounding was "kept" - it was
// not: l_slab() applies FAIR_END_R at radius L_CLIP_R = 30.97, and the rev 12
// fix pushed that 4 mm CLEAR of the ear tips at 26.97, which put it clear of
// the Ø30.3 ring too.  The fillet has been cutting fresh air ever since.
// Verified on the rev 13 export: material reached the full radius right at
// z = +/-20.)  rev 14 rounds the edges for real.
L_EDGE_R     = 3.0;  // top/bottom edge round on the Ø30.3 clamp ring.  The
                     // ring wall is 5.0 (bore r 10.15 -> OD r 15.15), so this
                     // leaves a 2 mm flat rim at each end.  Keep <= 3.5 or the
                     // round breaks through into the strut bore.
L_EAR_EDGE_R = 3.0;  // same, on the four seam-ear bolt pads.  The pads are
                     // 9 thick x 12 wide, so 3 leaves 3 mm of flat.  The seam
                     // bolts sit at +/-12, i.e. 8 mm in from each end, so the
                     // round never reaches a counterbore.
EDGE_FN      = 6;    // arc stations used to build the ear round (hull of
                     // offset extrusions).  6 is smooth at this size.

/* [LEG-CLAMP FAIRING - rev 11 aero, OFF at rev 12] */
FAIR = false;        // rev 12: OFF = minimum-mass clamp, nothing aft of the
                     // strut bore, left = right.  true = the rev 11 teardrop
                     // fairing (heavier, and the parts become handed).
                     // Everything below is only read when FAIR = true -
                     // EXCEPT FAIR_END_R, which l_slab() reads either way.
                     // At FAIR = false the real edge rounding is L_EDGE_R /
                     // L_EAR_EDGE_R in the rev 14 block above; FAIR_END_R only
                     // rounds the rev 11 fairing body.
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
// rev 18: the junction's ACTUAL bore.  BOOM_BORE still sizes the structure
// (R_BOOM -> ring OD, J_P -> truss solve); only the cut uses this.
J_BOOM_BORE = BOOM_BORE - J_BOOM_PINCH;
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
// rev 13: BOOM_UP raises the BOOM end of the brace without touching the clamp.
// It enters ONLY here - it is a pure change to the vertical leg of the brace
// triangle, so it does not appear in CLAMP_SLIDE / CLAMP_AFT / SPAN_EFF (the
// clamps do not move) and NODE_FWD re-solves around it for the same tube.
// rev 15: BOOM_DOWN is the same lever pulled the other way - the 1.5 in miss
// measured at the FOOT comes straight back off the vertical leg.
NODE_H_EFF  = NODE_H - LEG_UP + BOOM_UP - BOOM_DOWN;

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
THETA = acos(COS_T);                             // brace-to-strut angle, SOLVED
X_L   = (W_R - COS_T * U_R) / norm(W_R - COS_T * U_R);
Y_L   = cross(U_R, X_L);
// rev 16: the leg socket is BUILT to THETA_L, the solved angle plus a trim.
// It pivots about the clamp centre (the socket axis passes through it), in
// the same strut/brace plane, so only D_L and L_REND see it.
// rev 17: LEG_THETA_UP pulls the same lever the other way (socket UP the
// strut, brace climbs steeper toward the junction).  Net trim +3 - 5 = -2.
// rev 19: rev 17 was the wrong direction - LEG_THETA_DOWN pulls 10 deg back
// the rev 16 way.  Net trim +3 - 5 + 10 = +8 off the solved line.
THETA_L = THETA + LEG_THETA_ADJ - LEG_THETA_UP + LEG_THETA_DOWN;  // brace-to-strut angle, AS BUILT
D_L   = [ sin(THETA_L), 0, cos(THETA_L)];        // brace direction in leg frame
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
L_REND0 = (R_LEG + L_MIN_WALL + L_R_SOCK * abs(cos(THETA))) / sin(THETA);      // on the solved line
L_REND  = (R_LEG + L_MIN_WALL + L_R_SOCK * abs(cos(THETA_L))) / sin(THETA_L);  // as built (rev 16)
TUBE_L = D_EF - L_REND0;                         // brace cut length (solved line - the tubes are not re-cut)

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

echo(str("=== TRUSS rev 19: span ", NODE_SPAN, " -> ", SPAN_EFF, "  H ", NODE_H, " -> ", NODE_H_EFF,
         "  fwd ", NODE_FWD, "  rake ", LEG_RAKE, "  splay ", LEG_SPLAY));
echo(str("rev 11 FIT CORRECTION: brace pulled IN ", LEG_IN, " mm (", LEG_IN / 25.4,
         " in) per side and UP ", LEG_UP, " mm (", LEG_UP / 25.4, " in) vertical"));
echo(str("rev 13 FIT CORRECTION: boom raised at the junction by BOOM_UP = ", BOOM_UP,
         " mm (", BOOM_UP / 25.4, " in) VERTICAL - rev 12 held the boom nose-down by that much"));
echo(str("  -> LEG CLAMPS DO NOT MOVE for rev 13.  The correction is entirely in the",
         " junction socket angles (dip 18.3923 deg vs 14.1726 at rev 12)"));
echo(str("rev 15 FIT CORRECTION: boom end back DOWN by BOOM_DOWN = ", BOOM_DOWN,
         " mm (", BOOM_DOWN / 25.4, " in) VERTICAL - the rev 13/14 brace landed that far below the leg socket"));
echo(str("  -> LEG CLAMPS STILL DO NOT MOVE.  Junction dip RELAXES to ", DIP,
         " deg (18.3923 at rev 13) and the leg socket STEEPENS to THETA ", THETA, " deg (98.6546 at rev 13)"));
echo(str("  -> MOVE EACH LEG CLAMP ", CLAMP_SLIDE, " mm (", CLAMP_SLIDE / 25.4,
         " in) UP THE STRUT, measured along the leg tube  [rev 11 number - already done]"));
echo(str("  -> that also carries the clamp ", CLAMP_AFT, " mm aft and ",
         CLAMP_SLIDE * sin(LEG_SPLAY), " mm outboard; net span at the new clamp height ", SPAN_EFF, " mm"));
echo(str("brace node-to-node (tube end -> leg node) = ", D_EF, " mm"));
echo(str("BRACE CUT LENGTH (both tubes)             = ", TUBE_L, " mm  (", TUBE_L / 25.4, " in)"));
echo(str("JUNCTION NODE AHEAD OF LEG-CLAMP PLANE     = ", NODE_FWD, " mm  (", NODE_FWD / 25.4, " in)",
         BRACE_TUBE_L > 0 ? "  solved from BRACE_TUBE_L" : "  set"));
echo(str("  same station measured from the OLD (rev 10) clamp plane = ", NODE_FWD - CLAMP_AFT,
         " mm  -> junction slides ", NODE_FWD - CLAMP_AFT - 830.026, " mm along the boom vs rev 10"));
echo(str("  *** rev 13: junction slid -19.316 mm along the boom vs the rev 12 print",
         " (-0.76 in).  Negative = AFT, toward the leg-clamp plane.  [historical] ***"));
echo(str("  *** rev 15: junction slides ", NODE_FWD - 827.218, " mm along the boom vs the rev 13 print",
         " (", (NODE_FWD - 827.218) / 25.4, " in).  Positive = FORWARD, away from the leg-clamp plane. ***"));
echo(str("rev 16 LEG SOCKET TRIM: LEG_THETA_ADJ = ", LEG_THETA_ADJ, " deg (socket turned DOWN the strut)  [historical - rev 17 pulls 5 deg back]"));
echo(str("rev 17 LEG SOCKET TRIM: LEG_THETA_UP = ", LEG_THETA_UP, " deg MORE UPWARD  [historical - WRONG DIRECTION, rev 19 pulls 10 deg back]"));
echo(str("rev 19 LEG SOCKET TRIM: LEG_THETA_DOWN = ", LEG_THETA_DOWN, " deg BACK DOWN -> leg socket built to THETA_L ", THETA_L,
         " deg (solved THETA ", THETA, "), ", THETA_L - 90, " deg off the clamp's perpendicular (9.07 at rev 17, 14.07 at rev 16, 11.07 at rev 15)"));
echo(str("  -> ground-frame brace rise off the foot 17.10 -> 7.10 deg (solved line 15.10; net trim +8 off the solved line)"));
echo(str("  -> JUNCTION, NODE_FWD, DIP, YAW and TUBE LENGTH UNCHANGED from rev 18.  Leg clamps do not move.  Reprint leg bodies (and caps for the R19 brand)"));
echo(str("rev 18 JUNCTION BORE PINCH: J_BOOM_PINCH = ", J_BOOM_PINCH, " -> junction boom bore ", J_BOOM_BORE,
         " on the ", BOOM_OD, " tube (", BOOM_OD - J_BOOM_BORE, " under).  J_P, the solve and ALL LEG PARTS unchanged from rev 17",
         " - REPRINT THE JUNCTION ONLY"));
echo(str("rev 19 LABELS: '", LABEL_REV, "' engraved on every part; bodies carry R / L",
         " - print leg_body AND leg_body_left ONE EACH and fit as labelled; caps are not handed"));
echo(str("brace dip below boom (side view)          = ", DIP, " deg"));
echo(str("brace half-angle from boom (plan view)    = ", YAW, " deg,  included ", 2 * YAW));
echo(str("brace-to-strut angle THETA (solved)       = ", THETA, " deg;  LEG SOCKET AS BUILT THETA_L = ", THETA_L, " deg"));
echo(str("leg socket blind end from strut axis      = ", L_REND, " mm as built  (", L_REND0, " on the solved line)"));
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
                    "  *** mechanically LEFT = RIGHT; rev 19 labels: print body R + body L one each, cap x2 ***")));
echo(str("leg clamp JOINT (unchanged rev 11 -> rev 12): strut bore ", LEG_BORE,
         ", clamp length ", L_CLAMP_L, ", seam bolt line ", L_R_OUT - 2 + EAR_W / 2,
         " off axis at +/-", EAR_BOLT_Z, ", socket bore ", L_SOCK_BORE,
         ", engagement ", L_ENG, ", pinch stations ", L_PINCH));
echo(str("rev 14 CLAMP EDGES: ring bullnose R", L_EDGE_R, " (crown radius at each end ",
         L_R_OUT - L_EDGE_R, ", leaving a ", L_R_OUT - L_EDGE_R - R_LEG,
         " mm flat rim before the strut bore); seam-ear pads R", L_EAR_EDGE_R,
         ".  Seam face stays flat and full height - body and cap still mate."));
echo(str("leg socket bore ", L_SOCK_BORE, " / OD ", L_SOCK_OD, "; pinch ear span ", L_EAR_SPAN,
         " (M3 x ", PINCH_BOLT_L, ", ears ", L_PEAR_T, " thick, lug dia ", 2 * L_PEAR_RAD, "); seam M3 x 12 into ", INS_SEAM_DEP, " deep inserts"));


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
        translate([0, Y0 - 1, 0]) rotate([-90, 0, 0]) bore_cut(J_BOOM_BORE, J_BODY_L + 2);   // rev 18: pinched bore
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
// rev 15: engraved labels.  Cut in the PRINT frame (after any export mirror)
// so the text always reads correctly on the bed.  p = label centre, top face;
// ang = plan rotation of the reading direction.
module label_cut(p, ang, txt, deep) {
    translate([p.x, p.y, p.z - deep]) rotate([0, 0, ang])
        linear_extrude(deep + 2)
            text(txt, size = LABEL_H, font = LABEL_FONT,
                 halign = "center", valign = "center");
}
J_LAB_A = atan2(D_RP.y, D_RP.x);                  // right socket plan heading, node -> mouth
J_LAB_P = [ E_RP.x + 26 * cos(J_LAB_A), E_RP.y + 26 * sin(J_LAB_A),
            (Z_S - Z_BOT) + R_SOCK_O ];           // mid-engagement, on the crown
module junction_print() {
    difference() {
        translate([0, 0, -Z_BOT]) junction();
        // crown of the RIGHT socket, reading from root toward the mouth.
        // The ears sit 6..16 outboard of the axis; the text spans +/-2.5
        // across the crown, so it never reaches them.
        label_cut(J_LAB_P, J_LAB_A, LABEL_REV, LABEL_DEEP_J);
    }
}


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
// rev 14: take a CONVEX 2D profile and extrude it with its top and bottom
// edges rounded to rr.  Built as the hull of a fan of offset extrusions whose
// (radial inset, axial inset) pairs walk a quarter circle:
//     inset_r = rr (1 - sin a),  inset_z = rr (1 - cos a),  a = 0 .. 90
// so every station sits on the fillet arc and the hull is the rounded prism.
// The profile MUST be convex (hull would fill any concavity) - every caller
// here passes a hull() of circles, which is convex by construction.
module prism_round_z(len, rr, n = EDGE_FN) {
    hull() for (i = [0 : n]) {
        a  = i * 90 / n;
        dz = rr * (1 - cos(a));
        dr = rr * (1 - sin(a));
        linear_extrude(len - 2 * dz, center = true) offset(r = -dr) children();
    }
}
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
    } else rcyl_c(2 * L_R_OUT, L_CLAMP_L, L_EDGE_R);   // rev 14: rounded ends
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
// rev 14: the envelope that rounds the ear pads.  Note it spans BOTH sides of
// the seam (x from -(SEAM_GAP/2 + EAR_T) to +(SEAM_GAP/2 + EAR_T)) where
// l_ear_2d() covers only its own half.  That is deliberate: a seam-symmetric
// envelope never pulls back from the seam face, so body and cap both stay
// FLAT and FULL HEIGHT where they meet, and only the outside edges round off.
// Convex (a hull of circles), as prism_round_z() requires.
module l_ear_env_2d(sy) {
    hull() {
        for (dx = [-(SEAM_GAP / 2 + EAR_T) + 1.5, (SEAM_GAP / 2 + EAR_T) - 1.5],
             dy = [-EAR_W / 2 + 1.5, EAR_W / 2 - 1.5])
            translate([dx, sy * EAR_Y + dy]) circle(r = 1.5);
        translate([0, sy * (L_R_OUT - 7)]) circle(r = 3.0);   // root, inside the skin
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
        // rev 14: round the pad top and bottom edges
        union() {
            for (sy = [-1, 1]) prism_round_z(L_CLAMP_L, L_EAR_EDGE_R) l_ear_env_2d(sy);
        }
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
        // strut bore
        translate([0, 0, -L_CLAMP_L / 2 - 1]) bore_cut(LEG_BORE, L_CLAMP_L + 2);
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
module leg_body_print(sd = 1) {
    difference() {
        translate([0, 0, -SEAM_GAP / 2]) rotate([0, -90, 0]) mirror([0, sd > 0 ? 0 : 1, 0]) leg_body();
        // rev 15: side + rev on a seam-ear pad (12 x 40 flat, faces UP in
        // print at z = EAR_T).  Reads along the strut.
        label_cut([0, EAR_Y, EAR_T], 0, str(LABEL_REV, " ", sd > 0 ? "R" : "L"), LABEL_DEEP);
    }
}
module leg_cap_print(sd = 1)  {
    difference() {
        translate([0, 0, -SEAM_GAP / 2]) rotate([0,  90, 0]) mirror([0, sd > 0 ? 0 : 1, 0]) leg_cap();
        // rev only - caps are NOT handed.  Sits between the two seam
        // counterbores (at x +/-12, dia 6; the text stays inside +/-6).
        label_cut([0, EAR_Y, EAR_T], 0, LABEL_REV, LABEL_DEEP);
    }
}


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
module truss()    { parts_in_place(); tubes(boom_back = 600, boom_fwd = 1100, strut_len = 420); }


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
