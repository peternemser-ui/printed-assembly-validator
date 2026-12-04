// =====================================================================
// ARRIS M900  -  Battery Cradle + Landing Gear Sockets, LITE  (rev 4)
// =====================================================================
// *** THIS IS THE LITE FORK OF battery_cradle_landing_gear.scad rev 11.
// *** It is a SEPARATE PART, not a revision: the parent file stays as it is
// *** and remains the structurally-conservative version.  Everything below
// *** the rev 11 header block is the parent's history, kept VERBATIM because
// *** every locked number in this file was derived there.  The LITE rev 1
// *** blocks (just before PRINT) are the only place this part differs:
// *** rev 1 lists all eight lightening changes with their measured mass
// *** savings, rev 2 adds the solid aft velcro pad, rev 3 extends the
// *** plate 20 mm further aft (battery NOT moved) and grows that pad,
// *** rev 4 deepens the 8 plate-bolt counterbores for an M3x30 stack.
// *** IF YOU ONLY READ ONE THING: this part trades away roughly half of the
// *** reinforcement revs 9-10 added, on purpose, to hit a 20 % mass target.
//
// Integrates the battery exoskeleton platform with FOUR landing-gear
// strut sockets, so the cradle flange doubles as the landing-gear hub.
// Cradle geometry (flange, standoffs, bolt pattern, strap slots, rope
// holes, hex cutouts, branding) is carried over VERBATIM from
// battery_cradle.scad rev 10 -- same dimensions, same hole positions.
// KEEP THIS FILE IN SYNC if battery_cradle.scad is revised: any change
// to the base cradle's bolt/slot/hole layout must be mirrored here by
// hand (this is a separate integrated part, not an include).
//
// Four strut sockets bolt the landing gear to the underside of the
// flange.  A 20 mm OD CF strut tube presses into each socket at 60 deg
// from horizontal and is retained by an M3 pinch clamp -- 2 ear bolts
// closing a full-length split slot around the tube, the same general
// approach as the standalone landing_gear_strut_socket.scad reference
// part, adapted to this socket's different tilt azimuth (see the
// rev 2 (cont.) note and DEVIATIONS below).
//
// rev 2 (user slicer review, 3 requested changes -- mount-designer
// addendum, all numbers locked):
//   1. Battery keep-out: rev 1's root pad + per-corner fins intruded
//      under the flange centre, into the battery envelope.  Replaced
//      with a hard rule -- no added material below Z_FLANGE_BOT with
//      |X| < 55 -- enforced geometrically (keepout_clip(), see
//      DEVIATIONS) so a future parameter tweak can't silently re-
//      invade the battery zone.
//   2. Rev 1's 4 discrete per-corner pads/fins/rails are replaced by
//      ONE CONTINUOUS side rail per side (X-mirrored, running the full
//      flange length +/-94 with a 6 mm tab overshoot to +/-100), so
//      the landing-gear structure builds up into the main cradle frame
//      as one continuous member instead of 4 isolated islands.
//   3. Stronger legs: SOCKET_OD 30 -> 32 (wall 5.8 mm); rev 1's single
//      central fin is replaced by an END WING (fuses the barrel to the
//      rail over 65% of SOCKET_L) + a SECONDARY FIN (triangulates
//      against torsion, anchored on the rail's tab) + an integral
//      OUTBOARD KEEL rib on the barrel itself (no flange anchor).
//      [SUPERSEDED -- see rev 2 (cont.) below: the SECONDARY FIN and
//      OUTBOARD KEEL were removed in the same rev to free the clamp
//      flex zone.  Left here as the historical record of what item 3
//      originally built; item 3's END WING and SOCKET_OD 32 stand.]
//
// rev 2 (cont.) (user follow-up: pinch clamps instead of set screws --
// mount-designer retention addendum, all numbers locked):
//   Deleted: the OUTBOARD KEEL (its local -X azimuth is now the clamp
//   flex zone), the SECONDARY FIN (its barrel attachment crowded the
//   slot's flex buffer), and ALL set-screw geometry (bosses, insert
//   pilots, pass-throughs -- no backup set screw).
//   Added, per socket, in the socket's LOCAL frame: a full-length
//   2.5 mm pinch SLOT on the local -X (up-outboard) wall, FLOOR_T..
//   SOCKET_L; TWO 12 mm dia ear bosses straddling the slot at local
//   z = 20 / 34; M3 ear bolts along local Y (= world Y, a cardinal
//   horizontal axis -- see the slot-direction math note near
//   EAR_Z_POS) with the heat-set insert entering from whichever local
//   +/-Y face points away from the platform centre.
//   "rev 2 (cont.): pinch-clamp retention replaces set screws per
//   user; keel + tab fin deleted to free the clamp flex zone."
//
// rev 3 (user slicer review #3 -- circled all 4 barrel/flange
// junctions: visible reentrant notches between barrel, rail end, and
// corner lobe, plus bare fore/aft barrel faces -- mount-designer
// addendum, all numbers locked):
//   "Root collar wraps each barrel root z 0-14, hulled to a 58-92 x
//   +/-18 pad flush with the rail -- closes the corner notches and
//   fore/aft gaps per user; wing re-anchored onto the collar."
//   The fix is the hull() itself, not just added mass: hulling the
//   barrel's full root circumference (fore AND aft faces, not just a
//   Y-band fin slice) directly against a flat pad flush with the rail
//   eliminates the reentrant notch geometry the slicer flagged, rather
//   than papering over it with more material.
//   END WING re-anchored: its flange-side anchor box now starts INSIDE
//   the collar's own X/Z footprint (was: independently reaching all
//   the way to RAIL_X0) so the wing blends into the collar with no gap
//   between them -- shorter hull, same idea, no seam.
//   bbox growth: root collar's Y half-width (18) wraps 2 mm past the
//   barrel's own Y extent (SOCK_ROOT_Y +/- SOCKET_OD/2 = 94 +/- 16,
//   i.e. 78..110) -- overall part bbox Y grows from ~220 mm (rev 2,
//   set by the barrel's own Y reach) to ~224 mm (rev 3, set by the
//   collar).  Bed footprint line below updated to match.
//   Expected side-benefit (unverified -- check after export): the
//   collar's mass should absorb the non-manifold-edge complaints the
//   slicer raised at the rail-tab / flange-corner "knife" contacts
//   (thin, near-coincident surfaces where the old independent wing
//   anchor, rail tab, and corner lobe all touched near-tangentially).
//   Re-run the slicer's manifold check after export to confirm.
//
// rev 4 (user slicer review #4 -- red-marked screenshot showed a
// visible LEDGE where the rev 3 collar top stopped at Z_FLANGE_BOT
// instead of continuing up to the flange's own top plane; user also
// asked for the gussets to be reinforced -- mount-designer addendum,
// all numbers locked):
//   "Corner build-up raised flush with the flange top plane -- no
//   ledge at the barrel roots, per user; gussets reinforced: rail
//   8->10 deep, collar pad to X 96, wing now a 130-deg x 6 mm wrap
//   over 85% of the barrel."
//   COLLAR_PAD_Z1 now derives as Z_FLANGE_TOP (-22.49) instead of
//   Z_FLANGE_BOT (-28.44) -- the collar pad spans the FULL flange
//   thickness plus the rail band (COLLAR_PAD_Z0..Z1 = -38.44..-22.49,
//   15.95 mm tall) so the corner mass wraps the barrel roots at full
//   plate height, eliminating the rev 3 ledge.  Designer-verified
//   (numbers cross-checked independently below, see corner_collar_pos()
//   and the derived-section comments): the barrel's topmost point
//   anywhere in the collar span is -25.94, safely below (never pokes
//   through) the flange top at -22.49; the collar pad's top face is
//   now EXACTLY coplanar with Z_FLANGE_TOP, the same plane the
//   standoff base fillets sit on -- a clean, flush union, not a
//   separate ledge; the corner counterbore (X 51.5, edge 54.5) stays
//   clear of the pad (X0 = 58); rope holes need no NEW tunneling above
//   the pad top (the flange slab there is already cut through by
//   varied_cutouts()/rope_cuts() regardless -- LITE 1 note: that
//   module is lattice_cutouts() in this file, and the argument is
//   unaffected, the flange there is still cut clean through).
//   END WING rebuilt as a reinforcement, not just re-anchored: was a
//   flat Y-band fin hulled to a flange anchor; now a 130 deg azimuthal
//   WRAP (partial sleeve) standing WING_T = 6 mm proud of the barrel,
//   centred on local +X, running WING_SOCK_FRAC = 0.85 of SOCKET_L
//   from the root -- see corner_wing_pos().  Root end is explicitly
//   hulled into the collar's own pad box (same "hull a barrel slice to
//   a pad anchor" technique corner_fin() used, just angularly clipped
//   instead of Y-band clipped) so there's no step where it meets the
//   collar; the mouth end is hull-tapered down to the bare barrel OD
//   (author's choice over a square cut -- avoids a fresh overhang lip
//   there).  CLAMP SAFETY: the pinch-clamp ear bosses sit at local -X
//   (azimuth 180 deg) occupying roughly +/-20 deg; the wing's 130 deg
//   wrap (azimuth 0 +/-65 deg) leaves a ~95 deg buffer on each side
//   (160 - 65 = 95) -- comfortably clear, no interference with the
//   clamp's flex zone.
//   corner_fin() (the Y-band hull helper the old wing used) is now
//   fully unused -- retired along with WING_FUSE_FRAC, WING_Y_SPAN,
//   and WING_ANCHOR_X0.  angular_wedge() (retired in rev 2 (cont.)
//   when the OUTBOARD KEEL was deleted) is RESURRECTED for the new
//   wing's arc clip -- same helper, same technique, different feature.
//   Rope-hole depth: COLLAR_Z_DEEPEST (the rev 3 global worst-case
//   bound) is UNCHANGED numerically (-54.064) -- its formula depends
//   only on SOCK_ROOT_Z, SOCKET_OD, SOCKET_ANGLE, and COLLAR_Z_MAX,
//   none of which moved this rev, so it remains valid without being
//   re-derived.  Re-verified it still covers the new, deeper pad
//   (COLLAR_PAD_Z0 = -38.44 > -54.064, i.e. still comfortably above/
//   shallower than the bound) AND the new wing (proven NOT to reach
//   the rope-hole XY at all -- see the code comment on rope_cuts()).
//   Mass: root collar (bigger pad + taller Z span) and the new wing
//   wrap both add material -- designer estimate +32-48 g total across
//   all 4 corners combined.  bbox UNCHANGED: the socket mouths still
//   govern the overall part bounding box, not the reinforced gussets.
//
// rev 5 (user request: triangulate each corner standoff into the
// corner block -- mount-designer addendum, all numbers locked):
//   "3x 4 mm buttress fins per corner triangulate the corner standoff
//   into the corner block -- tall (to Z -1.0) at the standoff, linear
//   taper to a 0.4 sliver at the block; azimuths -30/35/60 deg steered
//   around the rope holes; caps 1 mm below the plate seat."
//   This directly answers the open engineering question flagged since
//   rev 1 (see header DEVIATIONS, "Standoff columns"): the 10 mm
//   standoffs react landing-impact bending in an interlaminar-weak
//   direction.  3 flat fins per standoff, radiating across the flange/
//   collar top and fusing to both the standoff stem (flush at r =
//   STANDOFF_D/2 = 5) and the flange/collar top surface (coplanar
//   since rev 4), triangulate the column against that bending without
//   touching the bolt-head/nylock access on top (fins never reach
//   Z = 0, the plate seat, and never enter r < 5).
//   Built as ONE canonical (+X,+Y)-corner module, called from
//   corner_unit_pos() -- four_corners() mirrors the whole rigid
//   assembly (standoff, rope holes, fins, everything) together, so the
//   locked azimuths/clearances verified below for this corner hold,
//   mirrored, at all four corners automatically.  See [Standoff fins]
//   for the full locked spec and the rope-hole clearance math.
//
// rev 6 (user request: extend the fins across the corner blocks +
// rounded organic corners on the blocks -- mount-designer addendum,
// all numbers locked):
//   "Fins extended across the corner blocks -- 20/44/30 mm at
//   -25/35/60 deg, three-zone ridge profile (8 mm plateau) instead of
//   pure taper; pad corners rounded R12, rail edges R3 -- organic
//   corner treatment per user."
//   FIN PROFILE rebuilt: rev 5's pure linear taper (2 hulled slices) is
//   replaced by a three-zone ridge -- tall at the standoff, a
//   FIN_RIDGE_H = 8 mm plateau across the middle, tapering to the
//   FIN_OUTER_SLIVER at the tip.  A single hull() of 4 cross-sections
//   would NOT reproduce this (the hull's inner-to-outer edge would cut
//   straight across ABOVE the plateau, since hulls are convex) -- see
//   standoff_fin() for the linear_extrude-of-a-2D-profile technique
//   used instead, which traces the ridge exactly.
//   FIN_EMBED = 1.5 (rev 5 fix, carried over unchanged): confirmed
//   still correct and still in scope -- fin inner face embeds 1.5 mm
//   into the (solid) standoff column instead of an exact-tangent flat
//   face against the cylinder (a line-contact that produced a non-
//   manifold export in rev 5), giving a true volume overlap.  Still
//   well clear of the M3 bolt bore (r 1.8), leaving ~1.7 mm of solid
//   column wall margin.  The new profile-polygon technique (below)
//   reuses this same embedded inner radius as its innermost point.
//   FINS re-tuned: fin 1 re-aimed -30 -> -25 deg / 17 -> 20 mm (the
//   rounder pad corner and the plateau profile changed its safe
//   envelope); fin 2 extended 30 -> 44 mm to actually reach across the
//   corner block as requested; fin 3 unchanged at 30 mm
//   (rounding-limited -- extending it further would breach the new
//   R12 pad corner).  Rope-hole clearance at the final geometry:
//   6.17 / 7.33 / 11.43 mm (fins 1/2/3), all >= the 5 mm minimum -- see
//   [Standoff fins] for the full re-verification.
//   COLLAR_PAD_R 6 -> 12 (largest radius that still leaves fins 2/3 a
//   landing margin inside the rounded corner -- ~1.7 mm and ~1 mm
//   respectively) and a new RAIL_EDGE_R = 3 cosmetic rounding on the
//   rail's exposed OUTER (outboard, X = RAIL_X1) top/bottom long edges
//   -- see side_rail_pos() for the rounded-profile implementation
//   (the inboard edges at RAIL_X0 stay sharp, they're buried against
//   the corner lobe/collar, never exposed).
//
// rev 7 (user: "all the ears extend out a bit more -- too tight and
// not strong enough" -- mount-designer addendum, applies identically
// to all 8 ear stations (2 per socket x 4 corners), all numbers
// locked):
//   "Ear bosses extended: 4 mm radial standoff, d 12->15, thickness
//   8->10, hull root fillet -- insert now lands with 1.5 mm margin
//   (was ~0), longer clamp lever arm; slot reach 29.5."
//   Boss centre moves off the barrel surface (r = SOCKET_OD/2 = 16)
//   out to r = 20 (EAR_STANDOFF = 4) along the slot azimuth (local
//   -X).  Boss dia 12 -> 15, thickness (axial extent) 8 -> 10.  A
//   plain union of the relocated boss against the barrel would leave
//   a reentrant notch right at the root -- exactly where bending loads
//   from the clamped tube enter the barrel -- so the boss is now
//   hull()ed to a d = EAR_ROOT_FILLET_D = 20 disk at the barrel
//   surface instead (see corner_unit_pos()), same "hull instead of
//   plain union to kill a reentrant notch" principle as the rev 3 root
//   collar.
//   SLOT_REACH re-derived (not just bumped): now
//   SOCKET_OD/2 + EAR_STANDOFF + EAR_BOSS_D/2 + 2 = 16+4+7.5+2 = 29.5,
//   so it stays parametric if EAR_STANDOFF/EAR_BOSS_D are ever retuned
//   again, rather than hardcoding 29.5 -- see the derived section.
//   Through-bore and insert-pilot X centre follow the boss out to
//   -(SOCKET_OD/2 + EAR_STANDOFF); their own lengths/offsets already
//   reference EAR_BOSS_D parametrically (not hardcoded), so bumping
//   EAR_BOSS_D to 15 automatically lengthens them to span the bigger
//   boss -- no separate edit needed there beyond the X recentre.
//   Insert margin re-verified two ways: (1) the addendum's own boss-
//   radius framing (EAR_BOSS_D/2 vs EAR_INSERT_DEPTH): old 6.0 mm vs
//   6.0 mm = ~0 margin, new 7.5 mm vs 6.0 mm = 1.5 mm margin -- matches
//   exactly.  (2) this author's slot-subtracted "lobe thickness"
//   framing (EAR_BOSS_D/2 - SLOT_W/2, the actual Y-thickness of each
//   ear half after the slot cut, which is what determines whether the
//   insert pokes into the open slot gap): old lobe 4.75 mm, insert
//   6.0 mm pokes ~1.25 mm past it into the gap (documented in HARDWARE
//   below, rev 2 (cont.)); NEW lobe 6.25 mm, insert 6.0 mm now stays
//   ENTIRELY WITHIN the lobe with ~0.25 mm to spare -- the insert no
//   longer pokes into the slot gap at all.  HARDWARE note below
//   updated to match.
//   FIN_EMBED and all rev 5/6 geometry (standoff fins, root collar,
//   wing, rail) are untouched by this rev.
//   Not applied here (explicitly out of scope, DO NOT EDIT): the
//   designer recommends the same ear-extension treatment for
//   landing_gear_strut_socket.scad and landing_gear_skid_joint.scad in
//   a future pass -- both still have the old, tighter ear pattern.
//
// rev 8 (user: the corner blocks' inboard faces meet the flange too
// abruptly, wants organic curved (cove) transitions -- mount-designer
// addendum, all numbers locked):
//   "Organic cove transitions: R10 quarter-round sweeps the flange
//   underside into each block's inboard face, wrapping the R12
//   corners, tapering to a continuous R2 cove along the rails --
//   junctions read as one formed piece per user."
//   The step being smoothed: the collar pad's inboard-Y wall (Y = 76,
//   COVE_WALL_Y) drops the underside surface from the plain flange's
//   own bottom (Z_FLANGE_BOT = -28.44) down to the pad's deeper bottom
//   (COLLAR_PAD_Z0 = -38.44) -- a sharp 10 mm step.  A quarter-round
//   concave fillet (COLLAR_COVE_R = 10) now bridges it: material =
//   an R x R corner square minus a quarter disc, tangent to the
//   flange-bottom plane 10 mm inboard of the wall and tangent to the
//   wall at its own bottom -- see cove_profile() for the exact 2D
//   construction and DEVIATIONS below for the general (not just the
//   R=10-happens-to-match-the-step-height) formula.  Same treatment,
//   R2, along the rail's inboard face (RAIL_X0) -- see rail_cove_pos().
//   CRITICAL keep-out interaction: wrapping the (COVE_ARC_X0,
//   COVE_ARC_Y) = (70, 88) pad corner toward the rail side, a full
//   R10 cove would breach |X| >= 55 (hand-verified: at world azimuth
//   180 deg, i.e. pointing straight at the rail, the addendum's own
//   estimate is X ~ 48).  Solved by computing the exact safe sweep
//   limit (COVE_THETA_SAFE, derived section -- hand-verified formula
//   gives ~227 deg, where the full-R10 profile's outer edge, radius
//   22, lands at EXACTLY X = 55.0) and using a PRAGMATIC hull() taper
//   (not a literal continuously-shrinking sweep) from there down to
//   the rail's own R2 cove -- see corner_cove_pos() item 4.  This is
//   an approximation, not an exact radius taper (a hull() of two
//   different-size cove cross-sections is convex-ish across the
//   bridge, not a true evenly-shrinking arc) -- explicitly accepted
//   per the addendum's "your call" latitude.  SAFETY NET (verified):
//   ALL cove geometry -- corner_cove_pos() via corner_unit_pos() /
//   four_corners(), and rail_cove_pos() via two_sides() -- is added
//   inside landing_gear_structure_pos()'s existing union, BEFORE its
//   keepout_clip() intersection, so even an imperfectly-tuned taper
//   cannot invade the battery zone -- confirmed by reading that
//   module, no new wrapper needed.
//   The (COVE_ARC_X1, COVE_ARC_Y) = (84, 88) corner (toward the
//   outboard/X=96 side) needs no taper -- it moves AWAY from the keep-
//   out, and per the addendum that side "isn't part of the complaint"
//   -- so it just sweeps its own full 90 deg and stops, rather than
//   continuing onto the outboard wall (satisfies the "simple clip to
//   nothing" guidance by simply not sweeping further).
//   Manifold safety: every cove wedge overlaps COVE_OVERLAP (0.2 mm,
//   author's choice within the addendum's suggested "e or 0.1" range)
//   past its nominal boundary into the pre-existing wall/flange
//   material on both sides, avoiding the same exact-tangency non-
//   manifold risk class as rev 5's original fin/standoff join (see
//   FIN_EMBED) -- built into cove_profile() once, so it applies
//   uniformly to every straight run AND every rotate_extrude() arc
//   sweep that reuses it.
//   Rope holes (item 5): (+/-65, +/-85) sit at Y = 85, inside the pad
//   (Y > 76) -- clear of the cove zone (Y 66..76) with margin.  No cut
//   changes needed; verified, not just assumed.
//   Mass: +~6-7 g estimate (designer).  PRINT: neutral-to-better --
//   the cove spreads the old 90 deg inside corner into a gradual
//   curve; no new overhang class introduced; existing support plan
//   unchanged (see PRINT section).
//
// rev 9 (user: CG rebalance for the forward sensor proboscis, plus a
// stiffening / clamp-ergonomics pass -- 6 changes, screenshot-marked,
// all numbers locked with the user in-session):
//   "Battery moved 25.4 aft: plate extended aft to Y -133.99, straps
//   re-straddled at +58.6 / -109.4; top spines over both rails + aft
//   cross rib; SOCKET_L 42->60 and RAIL_T 10->14 for leg stiffness;
//   ear bosses re-cut as flat-sided lugs; insert pilots moved inboard."
//
//   1. AFT PLATFORM EXTENSION (battery support only -- NO bolt pattern,
//      nothing else mounts here).  The gradiometer proboscis hangs
//      forward, so the battery slides 25.4 mm aft to counterbalance it.
//      Battery then spans Y +82.55..-133.35 (was +/-107.95), so the
//      plate's aft edge moves from -102.49 out to PLAT_Y_AFT = -133.99
//      (AFT_EXT = 31.5), leaving 0.64 mm of plate proud of the battery's
//      aft face.  Full PLAT_W width so the side rails/spines can run
//      through it; one 22 mm hex at (0,-107) claws back mass.  The
//      FORWARD edge does not move -- PLAT_L is untouched; the flange is
//      now an ASYMMETRIC rrect (see base_flange_and_standoffs()) with
//      PLAT_Y_FWD/PLAT_Y_AFT replacing the old +/-PLAT_L/2.
//   2. STRAP SLOTS re-straddled, NOT translated.  The user asked for
//      "back an inch" on both slots; that is geometrically IMPOSSIBLE at
//      STRAP_X = 52.1 and was renegotiated in-session.  A slot centre on
//      that X line is boxed in by the M3 bolt bosses: the middle row at
//      (52.7, +/-10) and the corner row at (51.5, +/-84.49), each with a
//      d = 18 base fillet, leave only Y in [32, 62.5] (and its mirror)
//      usable.  A literal -25.4 puts the forward slot at +21.84 -- the
//      3 x 24 mm cut would pass straight through the middle standoff's
//      own bolt hole -- and the aft slot at -72.64, undercutting the
//      corner standoff's fillet.  RESOLVED (user picked this option over
//      three alternatives): keep STRAP_X, and re-straddle the pair
//      SYMMETRICALLY about the battery's NEW centre (Y = -25.4) at
//      +/-84 -> STRAP_Y_FWD = +58.6, STRAP_Y_AFT = -109.4.  Each strap
//      then sits 23.95 mm from its own end of the shifted battery
//      (equal, verified), 168 mm apart.  The aft pair lives in the new
//      extension; the forward pair ends up ~11 mm FORWARD of where it
//      was -- deliberate, it is the battery that moved, not the straps.
//      Clearances re-verified by hand at the final numbers: forward slot
//      (Y 46.6..70.6) is 4.9 mm off the corner fillet and 2.9 mm off the
//      (35,45) hex; aft slot (Y -121.4..-97.4) is 3.9 mm off the corner
//      fillet and clear of the aft cross rib by 4.99 mm.
//   3. TOP SPINES (the user's green screenshot lines) -- SPINE_W = 6 x
//      SPINE_H = 14 ribs on the flange TOP face, X 58..64, running the
//      full length.  Route was renegotiated too: the originally-chosen
//      bolt line (X ~ +/-52) is unusable because strap_cuts() only cuts
//      up to Z_FLANGE_TOP, so a rib there would ROOF both strap slots
//      and the webbing could not pass.  X 58..64 instead stacks directly
//      on the existing side rail below, making a full-depth I-beam
//      through the flange (14 rib + 5.95 flange + 14 rail = 33.95 mm of
//      section depth on that line, vs. the bare 5.95 mm plate), clears
//      the strap slots by 4.4 mm, and still overlaps every standoff base
//      fillet (corner fillet reaches X 60.5, middle 61.7) so all 8
//      columns are tied into it.  Forward end tapers over SPINE_TAPER;
//      aft end runs into the cross rib.
//      ROPE-HOLE NOTCH (accepted, not overlooked): the holes at
//      (+/-65, +/-85) span X 62..68 and so clip 2 mm off the spine's
//      6 mm width, leaving 4 mm of rib at those two stations.  rope_cuts()
//      now cuts up THROUGH the spine (top raised from Z_FLANGE_TOP to
//      SPINE_Z1) so the holes stay open.  Judged acceptable because both
//      notches land directly over a root collar, the stiffest part of the
//      whole plate -- do NOT move the spine inboard to dodge them, X 58
//      is already only 4.4 mm off the strap slots.
//   4. AFT CROSS RIB -- keeping the aft sockets at Y = -94 (user's call)
//      leaves the extension cantilevered ~36 mm past them, so a RIB_W = 5
//      transverse rib at the same SPINE_H ties the two side spines
//      together across the aft edge (X +/-65.7, Y -129.99..-124.99).
//      Turns two free-ended tongues into a closed U-frame.  The side
//      RAILS are extended aft to match (RAIL_Y_AFT = -129.99) so the
//      I-beam is continuous under the extension, not just above it.
//   5. LEG STIFFNESS.  SOCKET_L 42 -> 60: tube engagement goes from
//      37.5 mm (1.9x tube dia) to 55.5 mm (2.8x), which is where most of
//      the felt leg flex actually lives -- the tube pivoting in a short
//      socket.  EAR_Z_POS 20/34 -> 22/50 spreads the two clamp stations
//      over the longer barrel (first ear still starts at local z 17, a
//      3 mm buffer past the collar's local z 14 hard stop).  Gussets
//      bulked per user: RAIL_T 10 -> 14, COLLAR_PAD_Y_HALF 18 -> 20, and
//      COLLAR_COVE_R 10 -> 14 so the rev 8 cove still spans the whole
//      (now deeper) step instead of leaving a 4 mm sharp ledge under it.
//      *** SOCKET_OD stays 32.  A thicker barrel wall was offered and
//      the user DECLINED it: at 5.8 mm the split wall is already stiff
//      for an M3 brass ear bolt to flex shut, and 7.8 mm risks a socket
//      that looks stronger but grips the tube worse. ***
//      *** STRUT LENGTH -- ACT ON THIS: the socket now swallows 18 mm
//      more tube, so unless the four CF struts are cut 18 mm LONGER the
//      ride height drops by 18*sin(60) = 15.59 mm.  Check against
//      landing_gear_skid_joint.scad before cutting tube. ***
//   6. EAR CLAMPS re-cut, and INSERTS MOVED INBOARD.  User: "the ear
//      clamps could be improved, I don't like how they are rounded."
//      rev 7's ear was hull(root disk d 20, boss cylinder d 15) -- two
//      circles, so it read as a lollipop.  rev 9 replaces it with
//      ear_lug_2d(), a flat-sided LUG: square outer face at local
//      x = -27.5 (unchanged reach) with only its two outer corners
//      rounded EAR_CORNER_R = 2, held at full EAR_LUG_W = 15 width for
//      EAR_LUG_DEEP = 9.5, then a straight-line FLARE out to
//      EAR_FLARE_HW = 12 half-width where it lands ON the barrel circle
//      (x = -sqrt(16^2 - 12^2) = -10.583, solved, not eyeballed).  The
//      flare is doing exactly the job rev 7's hull() did -- killing the
//      reentrant notch where the lug meets the barrel, right where
//      bending loads from the clamped tube enter -- just with straight
//      edges instead of an arc.  EAR_BOSS_D is renamed EAR_LUG_W and
//      EAR_ROOT_FILLET_D is RETIRED (nothing references it).
//      INSERT PILOTS flipped from the local +Y face to local -Y, i.e.
//      from the face pointing AWAY from the platform centre to the one
//      facing INTO it, per user ("m3 insert on the inside of the legs to
//      improve access").  Consequence, and the actual win: the heat-set
//      insert is a one-time bench operation on the inboard face, while
//      the M3 bolt is now driven from the OUTBOARD face, where a driver
//      can reach it with the gear assembled.  The rev 2 (cont.) mirror
//      proof still holds unchanged -- local -Y is "toward centre" on a
//      front corner (root Y = +94), and four_corners()'s mirror([0,1,0])
//      flips it to world +Y on a back corner, which is again toward
//      centre.  Lobe margin is unaffected (EAR_LUG_W/2 - SLOT_W/2 =
//      6.25 mm vs the 6.0 mm pilot, ~0.25 mm to spare, same as rev 7).
//   NOT changed, deliberately: SOCKET_OD (see item 5), the 8-bolt plate
//   pattern (fixed by the airframe), SOCK_ROOT_X/Y/Z and SOCKET_ANGLE
//   (aft sockets stay at Y = -94 per user), WING_SOCK_FRAC (0.85 of the
//   now-longer socket = 51 mm, same proportion as rev 4-8), ROPE_HOLES,
//   BRAND_POS, and the whole keep-out / cove / standoff-fin apparatus.
//   bbox, MEASURED off the rev 9 export (not estimated):
//      X  -139.32 .. 139.32  = 278.63   (rev 8: 262.44)
//      Y  -133.99 .. 114.00  = 247.99   (rev 8: 227.86)
//      Z   -93.90 ..   0.00  =  93.90   (rev 8:  78.31)
//   X grew because EAR_Z_POS[1] 34 -> 50 walks the outer lug further out
//   along the tilted socket axis -- the ear stations, not the socket
//   mouths, still govern X, exactly as rev 7 flagged.  All three fit the
//   H2D bed the user confirmed (350 x 320 x 325), with ~71 mm spare in X
//   and ~72 mm in Y.  Nothing smaller will do -- see PRINT.
//   MASS, MEASURED: solid volume 440.3 -> 593.4 cm3, i.e. +153.1 cm3 =
//   +194 g of solid PETG (559 -> 754 g solid).  The real print comes in
//   under that, but not far under: most of the added bulk is 5-14 mm
//   ribs and rails that 5 perimeters fill nearly solid whatever the
//   infill is set to.
//   *** HEAVIEST REV IN THIS FILE'S HISTORY, ~+35%.  It buys the
//   stiffness and the CG authority the user asked for, but nobody has
//   checked it against the airframe's hover-to-weight budget -- and
//   adding ~200 g at the landing gear while ALSO hanging a proboscis
//   forward is precisely the combination that eats HWR margin.  Do that
//   check before committing to a 20+ hour print. ***
//
// rev 10 (user: another inch aft, more corner reinforcement carried onto
// the legs, and a thin section circled in a slicer screenshot -- 3
// changes, all numbers confirmed with the user in-session):
//   "Aft extension +25.4 (battery and straps follow); rope holes get
//   full-height d16 eyelet bosses -- 2.7 mm rim was the thin spot;
//   corner fin 2's load path continued onto the barrel as a 40 deg leg
//   rib."
//
//   1. AFT EXTENSION +1" MORE.  AFT_EXT 31.5 -> 56.9, so PLAT_Y_AFT goes
//      -133.99 -> -159.39.  The BATTERY MOVES WITH IT: BAT_Y_SHIFT
//      -25.4 -> -50.8 (50.8 mm total aft of centre), putting the
//      battery's aft face at -158.75 and leaving 0.64 mm of plate proud
//      of it -- the IDENTICAL margin rev 9 had.  That exact coincidence
//      is what flagged the intent; confirmed with the user rather than
//      assumed, since "extend the plate" and "move the battery" are
//      separable requests and only one of them was actually written.
//      STRAPS re-straddle again, same method as rev 9: symmetric about
//      the new battery centre at +/-84, giving STRAP_Y_FWD = +33.2 and
//      STRAP_Y_AFT = -134.8, each 23.95 mm from its own end of the
//      battery -- the same figure rev 9 achieved, so the strap-to-
//      battery geometry is genuinely unchanged, only translated.
//      The +/-84 half-spacing is NOT free: the forward slot must clear
//      the middle bolt boss (usable band Y >= 32) and the aft slot must
//      clear the aft cross rib (usable band Y <= -122.8), which pins the
//      half-spacing into [82.8, 84.6].  84 is the middle of that.
//      Two more lightening hexes' worth of extension to fill, so the
//      single rev 9 hex at (0,-107) is replaced by TWO at (0,-95) and
//      (0,-131) -- see CUTOUTS for the spacing math.
//   2. ROPE-HOLE EYELET BOSSES -- the thin section the user circled.
//      DIAGNOSIS (confirmed with the user against a matched render): the
//      6 mm rope holes at (+/-65, +/-85) span X 62..68 while the plate
//      edge is at X 70.7, so only 2.7 mm of material stood outboard of
//      each hole -- and this was NOT a rev 9 regression, it has been
//      that thin since rev 1.  rev 9 did make it worse in a second way
//      though: the same hole notched the new top spine from 6 mm of
//      width down to 4 mm (documented at the time as an accepted trade;
//      the user has now, reasonably, declined to accept it).
//      FIX: ROPE_BOSS_R = 8 full-height eyelets, Z_FLANGE_BOT up to
//      SPINE_Z1, one per hole.  This fixes BOTH problems with one
//      feature -- the wall around the hole goes 2.7 -> 5.0 mm all the
//      way round, and because the boss (X 57..73) is wider than the
//      spine (X 58..64) it bridges straight across the spine's notch,
//      restoring a continuous load path along the rib.
//      NOT DONE, deliberately: moving the rope holes.  Inboard is
//      blocked (at X 54 the hole would collide with the corner standoff
//      bolt 2.55 mm away), outboard makes the rim worse, and every rev
//      since 2 has warned that moving these holes changes rope routing
//      on a part the user has already fitted rope to.  The boss leaves
//      the hole centres exactly where they have always been.
//      The boss DOES bulge the plate outline to X 73 at four spots (was
//      70.7).  Accepted -- it reads as an eyelet, which is what these
//      holes are, and the X bbox is governed by the ear lugs at 139.32
//      so nothing changes at the bed.
//   3. CORNER REINFORCEMENT CARRIED ONTO THE LEG.  User: "increase the
//      reinforcement spines of the corner bolts down the legs more."
//      Fin 2 could NOT simply be lengthened -- at 44 mm it is already
//      within 0.54 mm of the maximum its 35 deg azimuth allows before
//      its tip breaches the pad's R12 corner (solved: L = 44.54).  And a
//      fin aimed straight at the socket root would sit 14.6 deg off the
//      standoff, which is inside the rope-hole danger band the [Standoff
//      fins] block has warned about since rev 5 (perpendicular clearance
//      would be 2.91 mm against a 5 mm minimum -- it fails).
//      So the reinforcement is CONTINUED rather than extended: fin 2's
//      tip at (87.5, 109.7) already lands on the barrel's own +Y face
//      (the barrel spans Y 78..110 at the root), and the root collar
//      already fills everything between.  corner_leg_rib_pos() picks the
//      path up from there -- a LEG_RIB_ARC = 40 deg wrap standing
//      LEG_RIB_T = 5 mm proud of the barrel at local azimuth 90 (local
//      +Y), running LEG_RIB_FRAC = 0.75 of SOCKET_L from the root.  The
//      bolt column now has a continuous path: standoff -> fin 2 ->
//      collar -> leg rib -> down the barrel.
//      AZIMUTH IS NOT FREE, it is the only gap available: the wing
//      occupies local 0 +/-65 deg and the ear lugs occupy local
//      180 +/-48.6 deg (the lug's flare reaches EAR_FLARE_HW = 12 on a
//      r 16 barrel, asin(12/16) = 48.6 -- wider than the 20 deg the
//      rev 4 note assumed for the old round bosses).  That leaves
//      65..131.4 free; the rib at 70..110 sits inside it with 5 deg of
//      buffer to the wing and 21.4 deg to the lug.  CLAMP SAFETY: the
//      bigger buffer is deliberately on the ear side -- material there
//      stiffens the split barrel against closing, which is the one thing
//      this file has consistently refused to compromise.
//   bbox, MEASURED off the rev 10 export:
//      X  -139.32 .. 139.32  = 278.63  (UNCHANGED -- ear lugs still
//                                       govern; rope bosses reach X 73)
//      Y  -159.39 .. 115.00  = 274.39  (rev 9: 247.99.  Y max 114 -> 115
//                                       is the leg rib's own +Y reach,
//                                       94 + 16 + 5)
//      Z   -93.90 ..   0.00  =  93.90  (UNCHANGED)
//      H2D headroom is now X 71.4 / Y 45.6 / Z 231.1.  *** Y MARGIN HAS
//      HALVED, 72 -> 45.6 mm.  Another inch aft would leave ~20 mm, and
//      the inch after that will not fit at all.  This is the last aft
//      extension this bed will take without re-planning the print. ***
//   MASS, MEASURED: 593.4 -> 638.5 cm3, i.e. +45.1 cm3 = +57 g of solid
//      PETG (754 -> 811 g solid).  Roughly two thirds of that is the
//      extension slab itself, the rest the eyelets and four leg ribs.
//      Cumulative over revs 9-10: +198.2 cm3 = +252 g on a 559 g part,
//      i.e. +45%.  The hover-to-weight check flagged in the rev 9 header
//      has NOT been done and is now overdue -- this is a lot of mass to
//      add at the landing gear while also hanging a proboscis forward.
//
// rev 11 (user slicer screenshot, red marks drawn AFT of both middle
// bolt bosses: "move the forward strap hole behind the two center
// mounts"):
//   FORWARD STRAP STATION MIRRORED ACROSS THE MIDDLE BOLT ROW.
//   STRAP_Y_FWD +33.2 -> -33.2.  That is the whole change: STRAP_X,
//   STRAP_W, STRAP_H and the aft station are untouched, so this moves
//   two slots, it is NOT another re-straddle like revs 9 and 10.
//   -33.2 IS NOT A FREE NUMBER -- it is the exact mirror of where the
//   slot already sat, which is also the closest to the bolt row the
//   slot can get:
//     - middle standoff fillet (52.7, -10, r 9) reaches Y -19; the
//       slot's forward edge lands at -21.2 -> 2.2 mm web, the SAME web
//       rev 10 had on the +Y side.
//     - (35, -45) hex, circumradius 12.70, reaches X 47.70 -> 2.90 mm,
//       again identical to rev 10's clearance against (35, 45).
//     - side spine SPINE_X0 = 58 -> 4.40 mm (X is unchanged, so this
//       one never moved).
//   Every margin is identical to rev 10's by symmetry; nothing was
//   traded away to make room.  Anything further aft than -33.2 only
//   makes the consequence below worse, so the mirror position is both
//   what the marks show and the best available spot.
//   *** CONSEQUENCE, FLAGGED NOT SILENTLY ABSORBED: the two strap
//   stations are no longer straddled on the battery.  The battery spans
//   Y +57.15..-158.75 (centre -50.8); the straps now sit at -33.2 and
//   -134.8, i.e. 90.35 mm from the battery's FORWARD face and 23.95 mm
//   from its aft face.  The forward 90 mm of the pack -- 42% of its
//   length -- is cantilevered ahead of any strap and is held down by
//   nothing but the aft strap's tension.  Revs 9 and 10 both kept the
//   pair symmetric about the battery centre for precisely this reason,
//   and that property is now given up on the user's instruction.  If
//   the nose of the pack lifts or walks in flight, this is why; the
//   remedy is a THIRD strap station forward of the bolt row (the old
//   +33.2 slot can simply be re-cut alongside these), not undoing this
//   move. ***
//   bbox and mass: UNCHANGED.  The slot is a cut of fixed volume moved
//   to a mirror-image patch of the same flat flange, and it stays well
//   inside the existing outline in every axis.
//
// =====================================================================
// LITE rev 4 (user: "i need to modify the 8 bolts - i need to use a
//                    m3x30 bolt and need to recess them another 5mm")
// =====================================================================
// CBORE_H 2.0 -> 7.0 on all 8 plate-mount positions, and the HARDWARE
// stack goes M3x35 -> M3x30.  One parameter; bolt_cuts() itself is
// untouched, it already cut CBORE_D x CBORE_H upward from the flange
// underside and simply cuts deeper now.
//
// THE 5 mm IS EXACTLY RIGHT, which is worth showing rather than just
// asserting.  Stack, measured up from the head's bearing face
// (Z_FLANGE_BOT = -26.99, STANDOFF_H = 22.49, PLATE_T = 3.55):
//                          bearing   grip to     thread proud
//                          face Z    plate top   for the nylock
//   LITE 3, M3x35 (as built) -24.99    28.54        6.46 mm
//   LITE 3, M3x30 (naive)    -24.99    28.54        1.46 mm  <- too short
//   LITE 4, M3x30 +5 mm      -19.99    23.54        6.46 mm  <- identical
// So dropping 5 mm of bolt and burying the head 5 mm deeper lands on
// the SAME 6.46 mm of thread past the drone plate that the M3x35 stack
// had.  An M3 nylock (DIN 985) is 4.0 mm tall, so 2.46 mm -- four or
// five threads -- still shows past the nut.  Nothing else in the stack
// needed adjusting, and no other dimension moved.
//
// TWO THINGS THIS QUIETLY FIXES:
//   The head is now BURIED.  An M3 SHCS head is 3.0 mm tall, so at
//     CBORE_H 2.0 it stood 1.00 mm PROUD of the flange underside -- on
//     the battery side, on all eight bolts.  It now sits 4.00 mm up
//     inside the bore, and the battery face of the plate is clean.
//   The head bears on MORE material, not less.  At 2.0 it seated on a
//     d6/d3.6 annulus of plate, ~18 mm2.  At 7.0 the bearing face is
//     2.5 mm above the flange top, inside the standoff's d18->d10 base
//     fillet, which is 14.67 mm across at that height: a 4.33 mm wide
//     annulus of solid column, ~59 mm2, three times the area.  Plate
//     pull-through stops being a failure mode.
//
// THE TWO CLEARANCES THIS RESTS ON, both checked:
//   Standoff fins.  The bore now overlaps the fins in Z (they run from
//     Z_FLANGE_TOP up, the bore now reaches 2.5 mm above it).  Fin
//     material starts at r 3.5 (FIN_INNER_R - FIN_EMBED); the bore is
//     r 3.0.  0.5 mm apart, solid column in between -- it does not cut
//     them, but it is the tightest thing on this part now, and it is
//     why CBORE_D carries a DO-NOT-ENLARGE note.  Corner standoffs
//     only; the four middle ones have no fins.
//   Column wall.  4.33 mm all round at the bearing face (above), and
//     the counterbore's outer edge is unchanged in plan -- X 54.5 at the
//     corners, X 55.7 at the middle bolts, still 2.3 mm inboard of
//     RAIL_X0 = 58.  The existing HARDWARE "clearance watch" about
//     power-driver collars therefore still stands, and now wants a
//     driver that can also reach 7 mm down a 6 mm bore.  A plain hex
//     key or ball driver is fine.
//
// PRINTING: unchanged and still support-free.  In the flipped print
//   orientation the bore opens upward and the counterbore floor is an
//   upward-facing annulus sitting on solid material -- it is not a
//   bridge, it just starts 5 mm higher up than it used to.
//
// MASS: -0.73 cm3, i.e. nothing.  542.21 -> 541.48 cm3, still -15.2 %
//   against rev 11.  Worth one line because it is also the CHECK: 8
//   bores x 5 mm x (d6 - d3.6 annulus) predicts 0.724 cm3 and the
//   exports differ by 0.73, so the counterbores really did deepen by
//   5 mm through solid material and did not clip anything else on the
//   way.  A section through the middle-bolt row is saved alongside as
//   lite_rev4_bolt_section.png.
//
// NOT APPLIED TO THE PARENT.  battery_cradle_landing_gear.scad rev 11
//   is still M3x35 / CBORE_H 2.0, and its own numbers differ anyway
//   (FLANGE_T 5.95 puts its bearing face at -26.44 and its M3x35 stack
//   5.01 mm proud).  Say the word and it gets the same treatment; until
//   then, KEEP THE TWO BOLT SETS APART.
//
// =====================================================================
// LITE rev 3 (user: "can we extend the rear by another 2 cm")
// =====================================================================
// AFT_EXT 56.9 -> 76.9, so PLAT_Y_AFT goes -159.39 -> -179.39.  The
// rails, the side spines and the aft cross rib all follow it without
// being touched -- they are derived off PLAT_Y_AFT and always have
// been, so the U-frame closes at the new edge exactly as before.
//
// THE BATTERY DOES NOT MOVE.  Revs 9 and 10 grew this plate BECAUSE
// the pack had slid aft, and both landed the edge 0.64 mm past its aft
// face.  Not this time: BAT_Y_SHIFT stays -50.8, and the last 20.64 mm
// of plate now stands past the battery entirely.  It is deck, not
// battery support.  Full reasoning at AFT_EXT itself, including the one
// number to change if the pack was in fact meant to follow.
//
// THE VELCRO PAD GROWS, WHICH TOOK A SECOND CHANGE.  LAT_AFT_SOLID_ROWS
// counts rows up from the aft rib, and the rib moved with the plate --
// so extending alone would have brought lattice row j = -5 back into
// play, put 4 new holes in the new deck, and left the pad SHORTER than
// LITE 2 had it (59.6 mm).  That is the opposite of the point, so the
// count goes 2 -> 3, which pins the aft-most hex where LITE 2 left it:
//   lattice unchanged at 20 cells, aft-most cell centre still Y -86.60
//   VELCRO PAD 61.2 -> 81.2 mm long (Y -98.15 .. -179.39) x 116 mm wide
//     between the spines, still interrupted only by the two aft strap
//     slits at X +/-52.1
//
// MASS, MEASURED: 520.62 -> 542.21 cm3, i.e. +21.59 cm3 (+27.4 g solid
// PETG) for the new deck -- all of it solid slab plus its share of rail
// and spine.  Against rev 11 this part is now -96.27 cm3 = -15.1 %,
// down from -18.5 % at LITE 2 and -20.2 % as first delivered.  Stated
// plainly because the 20 % was the original brief: two functional
// requests have since spent 5 points of it, and nothing was cut
// elsewhere to hide that.  Cheapest way back if the number matters:
// RAIL_T 12 -> 11 with COLLAR_COVE_R following (-7.0) and SPINE_H
// 12 -> 11 (-4.0), or lightening holes in the new deck outboard of
// wherever the velcro actually lands.
//
// *** BED FIT -- THIS IS NOW THE BINDING CONSTRAINT, CHECK IT BEFORE
// *** YOU SLICE.  bbox Y 274.39 -> 294.39 (X and Z unchanged at 278.63
// *** and 93.90).  On the 350 x 320 bed the rev 10 header's headroom
// *** figures imply, Y clearance drops 45.6 -> 25.6 mm, and the PRINT
// *** block below calls for a 12 mm brim: 294.39 + 24 = 318.4 mm on a
// *** 320 mm bed, i.e. 1.6 mm of margin, before any purge or exclusion
// *** zone is counted.  Either shrink the brim on the Y sides or check
// *** your slicer's real usable area.
// *** AND THE PART CAN NO LONGER BE TURNED ON THE BED.  A 278.63 x
// *** 294.39 footprint rotated even 20 deg needs 362.6 mm in X, past
// *** the 350 mm bed -- so it has to sit axis-aligned from here on.
// *** The rev 10 header warned that the inch after that one would not
// *** fit at all; this 2 cm is inside that warning, but only just.
//
// *** CANTILEVER.  The aft sockets are at Y -94 and the plate tip is
// *** now at -179.39: 85.4 mm of unsupported deck hanging off the last
// *** hard point, up from 65.4 mm, on a plate this fork already thinned
// *** to 4.5 mm.  It is a 5 mm-web lattice up to Y -98 and solid slab
// *** after that, braced by the two 12 mm spines and the closing cross
// *** rib -- but it is still a diving board, and the whole reason it
// *** exists is to have gear velcroed to it.  Keep what you stick out
// *** there light, and keep it as far forward on the pad as the job
// *** allows.
//
// =====================================================================
// LITE rev 2 (user: "no need the aft area to be more filled in so i can
//                    attach velcro - fill in the last two lines of
//                    hexagons")
// =====================================================================
// THE AFT TWO LATTICE ROWS ARE GONE; that plate is solid again and is
// now a VELCRO PAD.  One new parameter does it, LAT_AFT_SOLID_ROWS = 2,
// applied in lat_ok() -- see its comment in the derived lattice block.
//   7 cells removed (3 in the aft-most row at Y -129.91, 4 in the row
//     at Y -108.25), 27 -> 20 cells.
//   The solid pad runs Y -98.15 (aft edge of the last surviving row)
//     back to the plate edge at -159.39: 61.2 mm long by 116 mm wide
//     between the side spines, minus the two aft strap slits, which sit
//     at X +/-52.1 near the outer edges of it and are easy to route
//     velcro around (or through).
//   Also solid, and worth knowing about before you lay tape: the aft
//     cross rib stands 12 mm PROUD of the plate TOP at Y -155.4..-150.4
//     -- the pad is flat on the BOTTOM face (the one that faces the
//     battery), which is the side velcro wants anyway.
//
// MASS COST OF THE PAD, and read this before assuming it is still a
// 20 % part: putting those 7 cells back adds 10.9 cm3 (7 x 346.4 mm2 x
// 4.5 mm), so the part goes 509.71 -> 520.62 cm3, i.e. from -20.2 % to
// -18.5 % against rev 11 (661.2 g solid, up from 647.3).  That is the
// honest trade for a velcro landing and it was NOT quietly compensated
// for by cutting somewhere else -- every remaining lever costs
// stiffness, and which one to spend is the user's call.  If the 20 %
// number matters more than the 1.7 points: RAIL_T 12 -> 11 with
// COLLAR_COVE_R following (-7.0) plus SPINE_H 12 -> 11 (-4.0) lands at
// 509.6 cm3, at the price of taking beam section depth to 26.5 mm.
//
// =====================================================================
// LITE rev 1 (user: "lighten this by 20 % -- new scad and stl")
// =====================================================================
// TARGET    638.48 cm3 (rev 11, MEASURED off its own STL) - 20 %
//           = 510.78 cm3.
// ACHIEVED  509.71 cm3 = -128.77 cm3 = -20.2 %, MEASURED off this
//           file's own export.  In solid PETG (1.27 g/cm3) that is
//           810.9 -> 647.3 g, i.e. 163.6 g off the part.
//           (rev 2 gives 10.9 of that back for the velcro pad -- see
//           the rev 2 block above.  Everything else here still holds.)
// Every cm3 quoted in this block is measured off a real export, never
// estimated: each lever was rendered on its own against rev 11 to price
// it before anything was combined.  The per-item figures therefore
// OVERLAP (the wing sits on the collar, the collar sits on the rail),
// which is why they sum to 133.4 and the combined part only saves
// 128.8 -- the difference is shared material counted twice.
//
// WHY IT TAKES EIGHT CHANGES.  The mass is not where it looks like it
// is.  Measured breakdown of rev 11 (each figure = how much of the
// finished part disappears if that feature's positive geometry is
// subtracted; they overlap, so they sum to more than 100 %):
//         four corner leg assemblies ........ 326.9 cm3   51 %
//           of which: end wings ..... 215.3   (the single biggest
//                     root collars ... 143.2    feature in the part)
//                     barrels ........ 117.2
//                     ear lugs ........ 25.4
//                     leg ribs ........ 21.1
//         flange slab ....................... 190.8 cm3   30 %
//         side rails ......................... 87.3 cm3   14 %
//         top spines + aft cross rib ......... 60.0 cm3    9 %
//         8 standoffs + fillets .............. 18.5 cm3    3 %
//         rope eyelets ....................... 13.1 cm3    2 %
//         standoff fins ...................... 11.5 cm3    2 %
// There is no single 128 cm3 lever.  The flange is the obvious place to
// cut and it CANNOT deliver alone: a full honeycomb over every legal
// patch of plate is worth only ~29 cm3 net of the cutouts rev 11
// already has (the usable band is |X| <= 56 minus eight bolt bosses,
// four strap slots and the engraving -- see LAT_* and lat_ok()).  So
// ~100 cm3 has to come out of structure, and that is exactly what the
// eight changes below do.  Read it as: this part gives back most of
// what revs 9 and 10 added.
//
// WHERE THE MASS COMES FROM, and the reasoning for each:
//   1. FLANGE_T 5.95 -> 4.5  .............................. -46.50 cm3
//      THE PREFERRED PLACE TO CUT, and the reason it is first: the
//      cradle's bending section is a deep I -- top spine (14) + plate
//      (5.95) + bottom rail (14) -- and the PLATE SITS ON THE NEUTRAL
//      AXIS.  Material there contributes almost nothing to bending
//      stiffness (I goes as distance-SQUARED from that axis), so
//      1.45 mm off the plate is by far the cheapest 46 cm3 in the part
//      -- more than a third of the whole target, for the least
//      structural consequence of anything on this list.
//      FLOOR ON THIS NUMBER, AS WRITTEN AT LITE 1: CBORE_H was 2.0, so
//      2.5 mm of plate stayed under every M3 socket head (bearing
//      annulus d6/d3.6, ~47 mm2 of shear area per bolt -- roughly 1.4 kN
//      before pull-through, which was not the binding case).  Do not
//      take this below ~4 mm.
//      LITE 4 SUPERSEDES THAT ARGUMENT: CBORE_H is now 7.0, the head
//      bears up inside the standoff base fillet instead of on the plate,
//      and pull-through of the plate is no longer a mode at all.  The
//      ~4 mm floor now comes from the plate's own job (battery bearing
//      surface, strap slot walls, lattice webs), not the bolt heads.
//   2. Honeycomb lattice replacing the 9 hand-placed hexes  -29.58 cm3
//      (priced at rev 11's own 5.95 plate; it is worth less on top of
//      item 1, since there is less plate left to remove.)
//      CUTOUTS and varied_cutouts() are gone, replaced by a generated
//      staggered hex field (LAT_S across flats, LAT_WEB webs) filtered
//      by lat_ok() against the plate outline, the eight bolt bosses,
//      the four strap slots, the aft cross rib and the engraving.  Webs
//      are a uniform 5.00 mm -- verified numerically, edge-to-edge, in
//      both neighbour directions, not just from the centre pitch.
//      This is a real AESTHETIC change: rev 11's cutouts were
//      "hand-placed for visual variety", this is a regular field.  That
//      is deliberate -- hand-placing enough holes to matter would have
//      meant hand-checking every one against thirteen obstacles, and a
//      uniform field is what makes the plate read as lightened rather
//      than randomly drilled.
//      WHAT THE FILTER ACTUALLY PRODUCED, measured off the generated
//      cell list rather than assumed from the rule:
//        27 cells, 9 353 mm2 of plate removed (rev 11's nine hexes
//          removed 4 383 mm2, so this is a bit over twice the hole)
//        4.92 mm minimum from any hex EDGE to any standoff fillet edge
//        9.15 mm minimum from any hex edge to a strap slot wall
//        47.50 mm maximum |X| reached -- 10.5 mm of solid plate still
//          runs down each side under the spine and rail, untouched
//        9.0 mm minimum from the aft-most hex to the cross rib face
//      Every one of those beats its own LAT_CLEAR/LAT_EDGE minimum, so
//      the field is not tight anywhere; there is room for a bigger
//      LAT_S if a later rev wants more, though see the WARNING first.
//   3. RAIL_T 14 -> 12  ................................... -14.34 cm3
//   4. SPINE_H 14 -> 12  ................................... -7.94 cm3
//      These two ARE the I-beam flanges -- the material furthest from
//      the neutral axis, so per cm3 they are the most expensive
//      stiffness on the part.  They are therefore cut LAST and LEAST:
//      2 mm each, not the 4 mm that was on the table (RAIL_T 10 and
//      SPINE_H 10 were both measured and rejected).  Section depth goes
//      33.95 -> 28.50 mm, -16 %, and since bending stiffness follows
//      depth-squared that is roughly a 30 % loss in cradle beam
//      stiffness -- the single biggest concession here, see WARNING.
//      COLLAR_COVE_R follows RAIL_T to 12 (it has had to equal RAIL_T
//      since rev 9 or the cove leaves a sharp ledge -- see its own
//      comment).  COVE_THETA_SAFE re-derives to 180 + acos(15/24) + 2
//      = 233.3 deg, still a valid sweep (the limit is 270), checked.
//   5. WING_T 6 -> 4  ..................................... -17.76 cm3
//   6. WING_SOCK_FRAC 0.85 -> 0.72  ........................ -9.30 cm3
//      (5 and 6 together, measured as one change: -22.86 cm3.)
//      The end wing is the biggest single feature in the whole part
//      (215.3 cm3).  It is a 130 deg wrap standing WING_T proud of a
//      barrel that is ALREADY 5.8 mm thick around a 20 mm tube, so it
//      is reinforcement on top of reinforcement; at WING_T 4 the wrap
//      still stands 4 mm proud over 72 % of the socket and THE BARREL
//      WALL ITSELF IS UNTOUCHED.  WING_ARC is deliberately NOT reduced
//      -- the wrap ANGLE is what stops the barrel ovalising under a
//      side load, and that is worth more than the mass it costs.
//   7. COLLAR_PAD_Y_HALF 20 -> 18  ......................... -7.93 cm3
//   8. COLLAR_PAD_X1 96 -> 92  ............................. -5.01 cm3
//      (7 and 8 together, measured as one change: -12.15 cm3.)
//      Both are straight rollbacks of pad growth, not new territory:
//      rev 9 took Y_HALF 18 -> 20 and rev 4 took X1 92 -> 96, so this
//      is the rev 8 pad, a size this design has actually run.
//      COLLAR_PAD_R = 12 still fits (2R = 24 <= the 36 mm Y span),
//      COVE_WALL_Y moves 74 -> 76 and COVE_ARC_X1 84 -> 80 with it, and
//      every cove derivation follows automatically.
//
// NOT DONE, and why -- these were priced or scoped and then rejected:
//   SOCKET_OD 32 -> 30 (~-25 cm3).  Directly reverses rev 2 item 3
//      ("stronger legs"), thins the clamp barrel from 5.8 to 4.8 mm of
//      wall, and the barrel is the one piece of the load path that
//      meets the landing impact first, with a split slot already
//      running its full length.  Not worth 4 % of mass.
//   RAIL_T -> 10 and SPINE_H -> 10 (-28.4 and -15.8, both measured).
//      Would have hit the target with items 1-2 alone and nothing else
//      touched, which is tempting and wrong: it puts the entire cut
//      into the two members furthest from the neutral axis and takes
//      section depth to 24.5 mm, -28 %.  Spreading the same mass over
//      six smaller changes costs less stiffness in total.
//   Hogging pockets into the four root collars (~-30 cm3 available).
//      This is where a weight-optimised design would go next and it is
//      the obvious next 5 %.  NOT done here because a void inside the
//      strut load path cannot be justified by the hand-checking this
//      file has used for everything else -- it needs FEA, or a test
//      print that gets landed on hard.
//   Shortening SOCKET_L (60 mm = 3 tube diameters of grip) or the aft
//      extension (it exists to hold the battery up, and the battery
//      has not moved).
//   Anything that moves a hole: the bolt pattern, the rope holes, the
//      strap stations and the socket roots are all where rev 11 left
//      them.  This part is a drop-in swap for rev 11 -- same 8 bolts,
//      same 4 struts, same rope routing, same straps.
//
// WHAT DOES NOT CHANGE, verified against the exports:
//   bbox  X -139.32..139.32, Y -159.39..115.00, Z -93.90..0.00 --
//         IDENTICAL to rev 11 to the hundredth of a millimetre, so the
//         bed-fit warning in PRINT below stands unchanged (still
//         marginal on 220, comfortable on 300+).  The ear lugs still
//         govern X; COLLAR_PAD_X1 96 -> 92 does not show up in the
//         bbox because the pad was never the widest thing out there.
//   Manifold: exports Simple/2-manifold, same as rev 11.
//   Interfaces: 8-bolt pattern, 4 socket roots, rope holes, strap
//         stations, engraving -- all untouched.  Drop-in for rev 11.
//
// PRINT IMPACT (this is not a neutral change at the printer):
//   BETTER -- 9 353 mm2 less flange means noticeably less unsupported
//     underside to bridge or support, and ~2.5 hours less print time at
//     typical PETG rates on top of the 128 cm3 of filament.
//   WORSE -- 27 hexagonal openings all the way through a 4.5 mm plate
//     is 27 more perimeters' worth of support interface to break out,
//     and the webs BETWEEN them are only 5.00 mm wide.  Do not pry
//     support out of these with a screwdriver; the web is the part.
//   WATCH -- at 4.5 mm the plate is 19 layers at 0.24 mm.  With 3
//     perimeters and the house 30-40 % gyroid there is barely any
//     infill left in it, which is fine (it is nearly solid either way)
//     but means the top/bottom surface quality IS the part's strength
//     there.  Do not drop to 2 perimeters to save more time.
//
// *** WARNING -- WHAT THIS PART GIVES UP.  A 20 % lighter part is a
// *** MEASURABLY LESS STIFF part, and this one is less stiff in three
// *** specific ways: the cradle beam loses ~16 % of its section depth
// *** and therefore roughly 30 % of its bending stiffness (items 3+4);
// *** the plate is 4.5 mm instead of 5.95 and is now perforated over
// *** most of its area (items 1+2); and the wing and collar each lose
// *** roughly a quarter of their section (items 5-8).  None of this has
// *** been through FEA.  Neither had the parent -- but the parent had
// *** margin thrown at it, and margin is exactly what this fork spends.
// *** TREAT THE FIRST LANDING AS A TEST, and look at the plate under
// *** the battery after it.
// *** EVERY ITEM IS ONE PARAMETER AT THE TOP OF THIS FILE, so this is
// *** a dial, not a decision.  Backing-off order, cheapest stiffness
// *** bought back first:
// ***   plate flexing / battery sag  -> FLANGE_T back to 5.95 (+46.5,
// ***                                   lands at ~13 % lighter)
// ***   legs feel soft on landing    -> WING_T back to 6 (+17.8)
// ***   whole frame feels whippy     -> RAIL_T and SPINE_H back to 14
// ***                                   (+22.3 together)
// *** Going the other way, if 20 % is not enough: the collar pockets
// *** above are the next ~5 %, and they need testing, not arithmetic.
// ***
// *** THE HOVER-TO-WEIGHT CHECK the rev 9 and rev 10 headers have been
// *** asking for STILL HAS NOT BEEN DONE.  This fork improves the
// *** number, it does not make the check unnecessary: 163.6 g back is
// *** real, but it is 163.6 g off a part that gained 252 g over two
// *** revs, and the proboscis is still hanging off the front.
//
// PRINT  Modeled with +Z up (cradle convention) but PRINTED
//        UPSIDE-DOWN -- flip 180 deg in the slicer so the 8 standoff
//        tips sit on the bed and the 4 sockets rise away from the bed
//        at SOCKET_ANGLE (60 deg).  Flange-down (natural) orientation
//        was rejected: it would require raising the model and printing
//        the sockets as free-hanging pendants with support material
//        INSIDE the blind bores -- a critical tube-fit surface --
//        strictly worse than the upside-down orientation below.
//        Bed footprint ~259 x 224 mm (rev 7 CORRECTION: X is governed
//        by the ear bosses' own outboard reach, not the socket mouths
//        as earlier revs' notes assumed -- hand-checked, the ear bosses
//        were ALREADY the true X-bbox driver before this rev too
//        (~252 mm, not the previously-stated 218), this header line
//        just hadn't caught up.  rev 7's boss relocation grows it
//        further, 252 -> ~259, +3.46 mm per side from EAR_STANDOFF's
//        radial push).  MARGINAL ON A 220 MM BED IN BOTH AXES --
//        comfortable on 300+; verify against your actual bed before
//        slicing.  Print height ~78 mm.
//        SUPPORTS (print-checker correction): in the flipped
//        orientation the flange is a ~141 x 205 mm slab at ~22.5 mm
//        print height standing on only the 8 standoff columns --
//        unsupported spans of 70-170 mm, far beyond PETG's ~25 mm
//        bridge limit.  FULL supports required under the entire
//        flange underside between standoffs (slicer set to
//        supports-everywhere; tree supports work well), PLUS supports
//        under each socket's blind-floor cap and under the ear boss
//        undersides -- rev 7: UPGRADED from "recommended" to
//        MANDATORY (same ~30-deg-below-horizontal overhang class as
//        before, but the boss is now bigger (d 15, was 12) and sits
//        farther out on its own standoff, so the unsupported overhang
//        area is larger and the consequence of skipping supports is
//        worse).  Support removal happens through and around the rope,
//        strap, and hex openings -- plan for cleanup time.
//        ADHESION: 78 mm tall, top-heavy, with mass cantilevered
//        outboard of the 8 bed islands -- 12 mm brim (or a full raft),
//        slow first layer, draft shield / enclosure recommended.
//        POST-PRINT (rev 2 (cont.)): the ear pinch-bolt bores are
//        HORIZONTAL, world-Y-axis-aligned through-bores in this print
//        orientation (cardinal horizontal, independent of
//        SOCKET_ANGLE -- see the slot-direction math note near
//        EAR_Z_POS) -- expect crown sag printing them round; ream/
//        drill to the true 3.6 mm ID post-print, 100% bridge fan +
//        slow bridges while printing (same callout as
//        landing_gear_skid_joint.scad's horizontal bores).  The ear
//        bosses protrude ~30 deg BELOW horizontal in the FLIPPED print
//        frame (down-and-outboard; their flat end caps face the bed at
//        ~60 deg from vertical), so supports under the boss undersides
//        are MANDATORY, not optional (print-checker rev 2).  Also add a
//        manual support-BLOCKER over the 2.5 mm pinch slot channel so
//        auto-supports cannot fill it -- support inside the slot is
//        nearly impossible to clean and would mar the clamp surface.
//        PETG 235/80, 0.24 mm layers, 5 perimeters (landing-load
//        part -- bumped from the base cradle's 3), 40-50 % gyroid.
//        rev 2 WATCH-ITEM: footprint / height / orientation / full-
//        flange supports are otherwise UNCHANGED from rev 1 -- check
//        the slicer preview for any new >45 deg overhangs at the END
//        WING's hull-tapered transition and the new pinch-clamp ear
//        bosses before printing (rev 2 (cont.): the OUTBOARD KEEL that
//        originally prompted this watch-item is deleted, but the
//        general "check new hull/boss geometry" advice still applies).
//        rev 3 WATCH-ITEM: the new root collar is a big, mostly-
//        downward-facing hull mass in the same supported region as the
//        rest of the flange underside -- should be well covered by the
//        existing supports-everywhere setting, but re-check the collar
//        underside specifically (it hangs the full RAIL_T = 8 mm below
//        Z_FLANGE_BOT like the rail, but with a larger, less uniform
//        footprint).  Re-run the slicer's manifold check after export
//        -- see the rev 3 header note on the rail-tab/flange-corner
//        non-manifold complaints this collar is expected to resolve.
//        rev 4 NOTE: the collar pad's top now merges directly into the
//        flange slab's own print-Z band (both top out at Z_FLANGE_TOP)
//        instead of stopping a full FLANGE_T short of it -- MORE self-
//        supporting than rev 3, not less; no new overhang class
//        introduced (designer-verified).  Mass +32-48 g estimate
//        across all 4 corners.  Bed footprint / bbox UNCHANGED from
//        rev 3 -- the socket mouths still govern, not the gussets.
//        rev 5 NOTE [SUPERSEDED BY REV 6, see below]: in the flipped
//        print orientation, the standoff fins' sloped taper face (tall
//        end at the standoff down to the sliver end at the block)
//        pointed DOWN at roughly 50 deg from vertical -- just past the
//        usual 45 deg guideline.  Mass +~13 g (12 fins total, 3 per
//        corner).
//        rev 6 NOTE: the rev 5 pure taper is gone -- the new three-zone
//        ridge profile's OUT-taper (plateau down to the sliver, the
//        only sloped face left near the tip) is shorter and shallower,
//        now roughly 38 deg from vertical -- UNDER the 45 deg
//        guideline.  Fins likely need NO supports now; still watch the
//        slicer preview since "likely" isn't "verified," but the rev 5
//        support-dab recommendation is downgraded from "probable" to
//        "unlikely, keep an eye on it."  The fin walls remain fused to
//        the standoff column at every layer regardless (no floating
//        geometry either way).  Mass +~4 g vs rev 5 (ridge profile has
//        more material than the pure taper it replaced, and fin 2 got
//        longer).
//        rev 9 BED / ORIENTATION UPDATE -- SUPERSEDES the rev 7 figures
//        above.  Bed footprint ~279 x 248 mm, print height ~94 mm.  This
//        NO LONGER FITS a 220 or 256 mm bed in either axis; it is sized
//        for the Bambu H2D (350 x 320 x 325) the user confirmed, and
//        that is now a hard requirement, not a "verify before slicing"
//        caveat.  X grew because EAR_Z_POS[1] moved 34 -> 50 along the
//        tilted socket axis (the ear lugs still govern X, not the
//        mouths); Y grew from the aft extension; height from SOCKET_L.
//        rev 9 SUPPORTS: the two top spines and the aft cross rib hang
//        14 mm DOWN from the flange in the flipped print frame, ending
//        8.49 mm above the bed -- thin walls printed from a free bottom
//        edge, so they need support under that edge.  The existing
//        supports-everywhere setting covers them; no separate callout,
//        but check the preview that the slicer actually seeded support
//        under the ribs and not just under the flange.  The rope holes
//        now pass THROUGH the spines (see rev 9 header item 3), so
//        expect a short unsupported bridge at the top of each of those
//        4 holes -- 100% fan, slow bridges, same treatment as the ear
//        bolt bores.
//        rev 9 AFT EXTENSION: 31.5 mm of flange with no standoff under
//        it at all -- it is carried entirely by the two side rails and
//        the cross rib.  In the flipped orientation it is the largest
//        unsupported flange area on the part; do not skimp on support
//        density there or it will droop and the battery will not sit
//        flat.
//        rev 8 NOTE: neutral-to-better -- the cove replaces a sharp
//        90 deg inside corner (flange bottom meets pad/rail wall) with
//        a gradual concave curve; no new overhang class introduced
//        (the cove's own faces are gentler than the vertical walls
//        they're replacing part of).  Existing support plan
//        (supports-everywhere under the flange, MANDATORY under ear
//        bosses/socket floors) is UNCHANGED -- the cove doesn't need
//        its own dedicated support callout.  Mass +~6-7 g estimate
//        (designer).
//
// COORDS  +X drone right, +Y drone forward, +Z up toward the plate
//         (unchanged cradle convention).  Flange spans
//         Z = Z_FLANGE_BOT (-28.44) .. Z_FLANGE_TOP (-22.49).
//         rev 9: the flange is NO LONGER Y-SYMMETRIC -- it runs
//         Y = PLAT_Y_FWD (+102.49) .. PLAT_Y_AFT (-133.99).  Anything
//         that used to assume +/-PLAT_L/2 must use those two instead.
//         Socket roots (blind-floor end centres) at
//         [+/-88, +/-94, -33.94] -- UNCHANGED in rev 9, the sockets did
//         not move with the extension (user's call).  Each socket axis
//         points DOWN and OUTBOARD at SOCKET_ANGLE (60 deg) from
//         horizontal, no Y component -- with rev 9's SOCKET_L = 60 the
//         mouth of the front-right socket now lands at
//         [118, 94, -85.90] (was [109, 94, -70.31] at SOCKET_L = 42).
//
// HARDWARE  ALL fasteners brass / aluminum / nylon -- NO steel, NO
//           zinc-plated hardware anywhere (magnetometer hygiene, per
//           CLAUDE.md, applies to the whole airframe even at the
//           landing gear).
//             8x M3x30 SHCS + nylock, plate mount, ALL 8 positions.
//               *** LITE 4: WAS M3x35.  A 30 does NOT drop into a
//               rev 11 / LITE 1-3 part -- it needs the deeper CBORE_H
//               that came with it, and conversely an M3x35 in THIS part
//               leaves 11.5 mm of thread waving past the nylock.  The
//               two changes are one change; do not mix the hardware
//               between the parent and this fork. ***
//               (carried over from the base cradle, now ALSO reacting
//               landing loads).  rev 2 CORRECTION: rev 1's root pad
//               buried the 4 corner bolts under an extra 6 mm and
//               needed M3x40/M3x45 -- the pad is gone in rev 2 (keep-
//               out rule A keeps |X| < 55 clear below the flange, and
//               the corner bolts sit at X = 51.5), so all 8 positions
//               are back to the base-cradle M3x35 stack.
//               CLEARANCE WATCH: the middle-bolt counterbore (X 52.7,
//               Ø6 recess -> outer edge at X 55.7) sits only 2.3 mm
//               inboard of the new rail (RAIL_X0 = 58) -- clear, but
//               tight.  A hand hex key is fine; a power driver's
//               collar may not clear.  Physically test-fit.
//             8x M3x18 brass pinch bolts + 8x M3 brass heat-set inserts
//               (4.0 mm OD x 5.7 mm), 2 per socket -- rev 2 (cont.):
//               REPLACES the set screws.  Clamps the split barrel wall
//               shut around the tube through the pinch slot; no set-
//               screw backup.  rev 7 UPDATE (was: "insert pilot depth
//               6 mm is slightly more than the ear lobe's own thickness
//               4.75 mm, so the insert pokes ~1.25 mm into the 2.5 mm
//               slot gap"): with EAR_BOSS_D 12 -> 15, the slot-
//               subtracted lobe thickness (EAR_BOSS_D/2 - SLOT_W/2) is
//               now 6.25 mm, MORE than the unchanged 6.0 mm insert
//               pilot depth -- the insert no longer pokes into the
//               slot gap at all, stays entirely within the lobe with
//               ~0.25 mm to spare.  Strictly better than the rev 2-6
//               behaviour (was harmless either way, per
//               landing_gear_skid_joint.scad's same acknowledged
//               detail, but this removes the question entirely).  See
//               also the addendum's own boss-radius framing (EAR_BOSS_D/2
//               vs EAR_INSERT_DEPTH: 7.5 vs 6.0 = 1.5 mm margin) in the
//               rev 7 header note above -- same conclusion, different
//               metric.  NO steel, no zinc.
//               rev 9: unchanged in size and count.  What DID change is
//               which face each one works from -- the heat-set insert
//               now presses into the INBOARD (toward platform centre)
//               ear face and the M3 bolt is driven from the OUTBOARD
//               face, reversed from rev 2-8.  Install the inserts before
//               the struts go in; afterwards the inboard face is hard to
//               reach.  Lobe margin is unchanged (6.25 mm lobe vs 6.0 mm
//               pilot).
//             2x nylon straps, 7/8" -- rev 9: the slots moved (see rev 9
//               header item 2).  The webbing now feeds at Y +58.6 and
//               Y -109.4, NOT +/-47.24; the aft strap crosses the new
//               extension.  Re-cut/re-route both straps, the old lengths
//               and bend points will not transfer.
//
// COMPANION PARTS  20 mm OD CF strut tubes run from these sockets down
//           to landing_gear_skid_joint.scad rev 2 (STRUT_ANGLE = 60,
//           matches SOCKET_ANGLE here -- keep both in sync if either
//           angle changes).
//           rev 9 ACTION REQUIRED: SOCKET_L 42 -> 60 means each socket
//           swallows 18 mm more tube.  Either cut the four struts 18 mm
//           longer, or accept a 15.59 mm lower ride height
//           (18*sin(60)).  landing_gear_skid_joint.scad is NOT edited by
//           this rev -- decide which way you want it before cutting CF.
//
// BRANDING  Carried over on the flange BOTTOM face (faces UP once the
//           part is flipped for printing), mirrored X, same position
//           as battery_cradle.scad rev 10.
//
// DEVIATIONS FROM THE DESIGN MEMO (user-approved)
//   Retention: rev 1 / first rev 2 pass simplified to 2x radial M3 set
//           screws per socket instead of a pinch-ear clamp, reasoning
//           that the cradle's 8-bolt plate mount already reacts most
//           of the side-load.  rev 2 (cont.): user requested pinch
//           clamps after all (slicer review) -- now matches the
//           standalone landing_gear_strut_socket.scad reference part's
//           split-slot pinch-ear approach directly, just re-derived
//           for this socket's different local azimuth (slot/ears on
//           local -X instead of the reference's local +Y -- see the
//           slot-direction math note near EAR_Z_POS).  The set-screw
//           simplification is fully reverted; no backup set screw.
//   Placement: sockets pushed slightly outboard of the memo's first
//           placement -- see GUSSETS section below.
//   Rope holes: the rope holes at (+/-65, +/-85) sit under the rev 2
//           continuous side rail (RAIL_X0..RAIL_X1 = 58..70.7 spans
//           X = 65).  rope_cuts() cuts each hole full depth through
//           the rail/collar, so all four stay open.  rev 3: the depth
//           needed a second increase once the root collar existed --
//           see COLLAR_Z_DEEPEST in the derived section for the hull-
//           membership check (verified by hand: the collar's hull()
//           reaches material down to roughly Z = -42 at (65, 85), well
//           past the rev 2 rail-only depth of -36.44).  Rope holes are
//           now COLLAR_Z_DEEPEST-based tunnels (a global, parametric,
//           deliberately conservative bound, not the tight local
//           minimum -- see the code comment) instead of the base
//           cradle's 5.95 mm.  This further changes rope bend/feed at
//           those four corners versus rev 1/2 -- re-check rope routing
//           against the real part once printed.  rev 4: the coordinator
//           addendum suggested reverting to the simpler parametric
//           FLANGE_T + RAIL_T form (now 15.95) -- DECLINED, kept
//           COLLAR_Z_DEEPEST instead.  FLANGE_T + RAIL_T would UNDER-
//           cut: it only accounts for the pad's own depth, not the
//           barrel-root slice's deeper reach, which is exactly the bug
//           COLLAR_Z_DEEPEST was introduced to fix in rev 3.  Re-
//           verified for rev 4's changes: COLLAR_Z_DEEPEST's formula
//           (SOCK_ROOT_Z, SOCKET_OD, SOCKET_ANGLE, COLLAR_Z_MAX) didn't
//           move this rev, so it's numerically unchanged (-54.064) and
//           still comfortably covers the new, deeper pad floor
//           (COLLAR_PAD_Z0 = -38.44); the new WING wrap was checked
//           separately and proven to never reach the rope-hole XY at
//           all (its own minimum world X is ~69, and its root fillet
//           is a strict subset of the collar's own hull) -- see the
//           code comment on rope_cuts().
//   Battery keep-out (rev 2, item A): HARD RULE -- no added landing-
//           gear material may exist below Z_FLANGE_BOT with |X| < 55
//           (KEEPOUT_X), any Y.  Enforced by keepout_clip() (see the
//           helpers section), which intersects EVERY piece of new
//           positive geometry (rail, wing, ear bosses) before it is
//           unioned into the part.  The rail/wing/ear footprints
//           already stay outboard of X = 58 by construction; the clip
//           is the belt-and-braces guarantee that holds even if a
//           future parameter edit (e.g. shrinking RAIL_X0) would
//           otherwise silently re-invade the battery envelope.
//   Continuous rail vs. per-corner pad (rev 2, item B): rev 1 built 4
//           discrete pads/fins/rails, one per corner, not connected to
//           each other.  Rev 2 replaces them with ONE continuous side
//           rail per side (X-mirrored) that the flange, corner lobes,
//           and both sockets on that side all fuse into directly --
//           the landing-gear structure now builds up into the main
//           cradle frame as intended, instead of 4 separate islands.
//   Rail/wing/clamp/collar geometry (exact dimensions, centring) is
//           this author's engineering judgment filling in the rev 2/3
//           addenda's "roughly" / locked-number language -- flagged
//           inline where a specific number was chosen rather than
//           dictated.  Review before printing.
//   Root collar (rev 3, revised rev 4): the collar's flat pad footprint
//           and the barrel-root slice (local z 0-14) are LOCKED numbers
//           from the addenda.  rev 4: pad top raised to Z_FLANGE_TOP
//           (was Z_FLANGE_BOT) to close the ledge the user flagged, pad
//           bottom re-derived off the new RAIL_T = 10, pad X1 widened
//           to 96 -- all per the rev 4 addendum, all locked.
//   Wing rebuild (rev 4): the flat-fin wing (rev 2/3) is replaced by a
//           130 deg azimuthal wrap -- LOCKED numbers (WING_T = 6,
//           WING_ARC = 130, WING_SOCK_FRAC = 0.85) from the addendum.
//           This author's judgment calls: the 4 mm mouth-end taper
//           length (WING_TAPER, arbitrary short distance, matches the
//           old rev-2/3 keel's taper style) and tapering the mouth end
//           at all rather than ending it square (addendum left this
//           explicitly open -- tapering avoids introducing a fresh
//           overhang lip at the mouth, consistent with this file's
//           general hull-taper practice elsewhere).  The root-end
//           blend is a LOCKED requirement ("hull... so there's no
//           step") implemented as an explicit hull() to the collar's
//           own pad box -- provably a subset of the collar's own hull
//           (see corner_wing_pos()), not just a hope-it-looks-right
//           union.
//   Standoff columns (10 mm dia, carried over unchanged from the base
//           cradle) now react landing-impact bending loads in addition
//           to static battery weight -- the standoff/flange base is an
//           interlaminar-weak (layer-line) direction for that kind of
//           load.  Open engineering question flagged since rev 1:
//           monitor for cracking at the standoff base in field use;
//           consider thicker standoffs or added base fillets if seen.
//           rev 5: PARTIALLY ADDRESSED -- 3 buttress fins per corner
//           standoff (see [Standoff fins] and corner_standoff_fins_pos())
//           triangulate the column against bending, radiating across
//           the flange/collar top.  This is a mitigation, not a full
//           resolution: it stiffens the column's base against the
//           fins' own azimuths specifically, not a uniform all-around
//           reinforcement (fillet or thicker standoff) -- still worth
//           monitoring for cracking in field use, particularly at
//           azimuths NOT covered by a fin.
//   Standoff fins (rev 5, profile rebuilt rev 6): locked numbers
//           (FIN_W, FIN_Z_MAX, FIN_OUTER_SLIVER, FIN_INNER_R, and all
//           FINS entries) are from the mount-designer addenda,
//           including the rope-hole clearance math and the deliberate
//           Fin-1 asymmetry -- see [Standoff fins] for the full locked
//           spec and this author's verification of both addenda's
//           worked endpoints (matched by hand to the mm, rev 5 and
//           rev 6 both).  rev 5's implementation choice (hull() of two
//           thin radial slices, pure linear taper) is SUPERSEDED by
//           rev 6's three-zone ridge, which needs a different
//           technique -- see standoff_fin() and the rev 6 header note.
//   FIN_EMBED = 1.5 (rev 5 non-manifold fix, carried forward unchanged
//           into rev 6): the exact-tangent fin/standoff join (r =
//           FIN_INNER_R = 5, zero embed) produced a line-contact
//           export defect; FIN_EMBED gives the fin's inner face a true
//           1.5 mm volumetric overlap into the (solid) standoff column
//           instead.  Stays well clear of the M3 bolt bore (r 1.8),
//           leaving ~1.7 mm of solid column-wall margin -- does not
//           compromise the bolt/nylock access the original "never
//           enter r < 5" language was protecting.  Rev 6's new
//           profile-polygon technique (see standoff_fin()) reuses this
//           same embedded radius unchanged as its innermost point.
//   Ear bosses (rev 7): all numbers (EAR_STANDOFF, EAR_BOSS_D,
//           EAR_THICK, EAR_ROOT_FILLET_D, the re-derived SLOT_REACH
//           formula) are LOCKED from the addendum -- no author judgment
//           calls on the numbers.  The hull()-to-root-fillet
//           construction (vs. a plain union of the relocated boss) is
//           also locked/specified by the addendum, not this author's
//           choice, but is worth flagging as the SAME "hull instead of
//           plain union" principle used for the rev 3 root collar --
//           consistent practice across this file for any feature that
//           stands proud of the barrel on a stalk.  Bed footprint /
//           bbox X header line corrected this rev (see PRINT) -- the
//           ear bosses, not the socket mouths, have governed the true
//           X bounding box since at least rev 2, a discrepancy this
//           author only caught while re-deriving rev 7's new figure;
//           flagged rather than silently fixed.
//   Cove transitions (rev 8): COLLAR_COVE_R, RAIL_COVE_R, and the R12/
//           R2 sizing constraints (strap-slot margin at R2, keep-out
//           taper trigger at R10) are LOCKED from the addendum.  This
//           author's judgment calls: COVE_OVERLAP = 0.2 mm (addendum
//           suggested "e or 0.1," picked a touch larger for margin);
//           the GENERAL cove-profile formula (arc centre at
//           (wall - r, Z_FLANGE_BOT - r), not "the wall's own physical
//           bottom") -- written this way, rather than hardcoding
//           COLLAR_PAD_Z0, because it's the only form that stays
//           correct for the much smaller RAIL_COVE_R = 2, where the
//           arc doesn't reach anywhere near the rail's actual bottom
//           (verified by hand: at R = 10 the general formula
//           reproduces the addendum's own stated centre, (66, -38.44),
//           exactly -- a coincidence of COLLAR_COVE_R happening to
//           equal RAIL_T, not a property of the formula itself); the
//           taper-bridge technique (hull() of two thin slices, item 4
//           in corner_cove_pos()) -- the addendum explicitly offered
//           this as one of three acceptable pragmatic options and left
//           the choice open; and COVE_THETA_SAFE's +2 deg margin
//           (defensive, on top of the SAFETY NET keepout_clip()
//           wrapper that makes this margin technically unnecessary but
//           cheap to keep).  NOT independently verified (no renderer
//           available to this author): whether the hull() taper bridge
//           produces a visually smooth transition, or whether the
//           corner-arc/straight-run/taper-bridge seams need additional
//           angular overlap beyond what COVE_OVERLAP already provides
//           at the wall/flange boundaries -- reasoned through by hand
//           (matching cross-sections at each seam, verified via
//           coordinate math) but flagged for a visual check after
//           export.
//   Strap slots (rev 9): the user's literal request was "straps should
//           move back an inch."  NOT IMPLEMENTED AS ASKED -- it does not
//           fit; see rev 9 header item 2 for the bolt-boss interference
//           that rules it out and the four options put to the user.  The
//           re-straddle at +58.6 / -109.4 is the user's chosen
//           substitute and serves the actual intent (straps centred on
//           the battery in its new aft position).  Flagged here rather
//           than silently reinterpreted.
//   Top spine route (rev 9): likewise renegotiated.  The user first
//           picked the bolt line (X ~ +/-52); that roofs the strap slots
//           (strap_cuts() stops at Z_FLANGE_TOP), so it was re-put to
//           them and X 58..64 chosen instead.  The rope-hole notch this
//           creates (item 3) is an accepted trade, not an oversight.
//   Aft extension (rev 9): AFT_EXT = 31.5, the hex at (0,-107), RIB_W,
//           SPINE_W/H/TAPER, EAR_LUG_DEEP, EAR_FLARE_HW, and
//           EAR_CORNER_R are all THIS AUTHOR's numbers, not locked by a
//           designer addendum -- there was no mount-designer pass on
//           rev 9.  They are hand-checked against every neighbouring
//           feature (see the inline clearance comments) but have NOT
//           been independently reviewed.  Review before printing,
//           particularly the 4 mm of remaining spine at the rope-hole
//           notches and the unsupported aft extension.
//   Mass (rev 9): +150-190 g is a big jump for a payload aircraft and no
//           one has checked it against the hover-to-weight budget.  That
//           check is outside this file's scope but should happen before
//           this part flies.
//
// AuPt Industries LLC - LITE rev 4 (forked from rev 11) - 2026-08-10
// =====================================================================


/* [Output] */
PART = "main";                 // "main" | "preview"


/* [Battery - reference only] */
BAT_L = 215.9;
BAT_W = 96;
BAT_H = 69;


/* [Drone mount - carried over verbatim from battery_cradle.scad rev 10] */
INNER_DX      = 103;           // corner pair X-spacing  (H-A and E-D)
INNER_Y       = 84.49;         // corner pair Y          (derived from A-B = 74.5)
MIDDLE_DX     = 105.4;         // middle pair X-spacing  (G-B and F-C)
MIDDLE_X      = MIDDLE_DX/2;   // +/-52.7
MIDDLE_Y_HALF = 10;            // middle pair half-Y    (B-C = 20 / 2)
PLATE_T       = 3.55;
BOLT_D        = 3.6;           // M3 shaft clearance
CBORE_D       = 6.0;           // M3 socket head + slop.  DO NOT ENLARGE:
                                // at d 7.0 the bore starts eating the
                                // standoff fins' embedded root (their
                                // inner edge is at r 3.5, this bore is at
                                // r 3.0 -- 0.5 mm apart and now they
                                // overlap in Z, see CBORE_H below)
CBORE_H       = 7.0;           // LITE 4: 2.0 -> 7.0 ("recess them another
                                // 5 mm", user, with the stack moving from
                                // M3x35 to M3x30).  This is no longer a
                                // recess IN THE FLANGE -- 7.0 > FLANGE_T
                                // (4.5), so the bore passes clean through
                                // the plate and 2.5 mm on up into the
                                // standoff's own base fillet, and the head
                                // now bears there rather than on the
                                // plate.  That is deliberate and it is an
                                // improvement -- see the LITE rev 4 header
                                // block for the full stack arithmetic and
                                // the two clearance checks it rests on.
STANDOFF_H    = 22.49;         // wire-cover clearance stem (base cradle rev7)
STANDOFF_D    = 10;


/* [Platform outline - carried over verbatim except AFT_EXT (rev 9)] */
FLANGE_T     = 4.50;           // LITE 1: was 5.95.  The plate sits on
                                // the beam's NEUTRAL AXIS, so this is
                                // the cheapest 46.5 cm3 in the part.
                                // 2.5 mm stays under each M3 head
                                // (CBORE_H = 2.0).  Floor is ~4 mm.
FLANGE_EXT_X = 18;
FLANGE_EXT_Y = 18;
PLAT_R       = 5;              // outer corner rounding
END_LOBE_R   = 18;              // organic lobe around each corner bolt
// rev 9: the battery slides 25.4 mm AFT to counterbalance the forward
// sensor proboscis, so the plate grows aft to keep carrying it.  The
// battery's aft face lands at -(BAT_L/2 + 25.4) = -133.35; AFT_EXT is
// sized to put the plate edge 0.64 mm past that.  FORWARD edge does not
// move -- the flange is asymmetric in Y from this rev on, see
// PLAT_Y_FWD / PLAT_Y_AFT in the derived section.  NOTHING mounts on
// the extension: it is battery support only, no bolt pattern (user).
// rev 10: 31.5 -> 56.9 (another inch aft, user).  The battery moves with
// it -- see BAT_Y_SHIFT.  Sized the same way as rev 9: battery aft face
// at -(BAT_L/2 + 50.8) = -158.75, plate edge 0.64 mm past it.
// LITE 3: 56.9 -> 76.9 ("extend the rear by another 2 cm", user).
// *** THE BATTERY DOES NOT MOVE THIS TIME.  Revs 9 and 10 both grew the
// plate BECAUSE the battery had slid aft, and both kept the plate edge
// 0.64 mm proud of the battery's aft face.  That rule is now broken on
// purpose: BAT_Y_SHIFT stays at -50.8, the battery's aft face stays at
// -158.75, and the plate runs 20.64 mm PAST it to -179.39.  That 20 mm
// of overhang is not battery support -- it is deck, and it exists to
// make the velcro pad LITE 2 added bigger.  Reasoning: this request
// arrived immediately after the velcro one, nothing was said about the
// pack moving, and moving a 2.7 kg battery aft is a CG change nobody
// asked for.  If the battery WAS meant to follow, it is one number --
// BAT_Y_SHIFT to -70.8 -- but the strap stations would have to be
// re-straddled again (see the rev 9/10 header notes on why that is not
// a free translation) and the CG shift wants checking first. ***
AFT_EXT      = 76.9;


/* [Lightening lattice - LITE 2, replaces rev 11's CUTOUTS list] */
// rev 11's nine hand-placed hexes are gone.  In their place: a regular
// staggered hex field over every patch of plate that is legally
// available, generated below and filtered by lat_ok().  The filter, not
// the eye, decides which cells survive -- that is the whole point, since
// hand-placing enough holes to matter would mean hand-checking each one
// against eight bolt bosses, four strap slots and the engraving.
//
// ORIENTATION matches the parent's cutouts exactly (rotate 30 on a
// $fn = 6 cylinder of radius S/sqrt(3)), so a cell is LAT_S across the
// flats in X and 2*LAT_S/sqrt(3) vertex-to-vertex in Y.  The staggered
// pitch below is the regular-tiling pitch plus one web, which puts a
// uniform LAT_WEB of material between every pair of neighbours --
// verified numerically at these numbers, minimum web 5.00 mm.
LAT_S     = 20;                // hex size across the flats
LAT_WEB   = 5;                 // material left between neighbouring hexes
LAT_X_MAX = 56;                // no cell may reach past this in X.  The
                                // side spine's inboard face is at 58 and
                                // the rail is under it -- a hole that
                                // reached either would undercut the one
                                // continuous load path down each side
LAT_EDGE  = 4;                 // clear band inside the plate outline
LAT_CLEAR = 3;                 // clear band around bosses/slots/engraving
LAT_BOSS_R = 9;                // standoff base fillet radius (d 18 / 2)
LAT_BRAND = [-36, 36, 71, 93]; // [x0,x1,y0,y1] reserved for the engraving.
                                // "AuPt Industries" at BRAND_SIZE 7 is
                                // ~52 mm wide centred on BRAND_POS (0,82);
                                // this box is that plus margin


/* [Strap slots - rev 11: forward station moved AFT of the middle bolts] */
STRAP_W      = 24;
STRAP_H      = 3;
STRAP_X      = 52.1;           // UNCHANGED -- the strap has to hug the
                                // battery's 96 mm width (+/-48), so this
                                // cannot move outboard to dodge bolts
// rev 9: the old symmetric +/-STRAP_Y_HALF (47.24) is retired.  The
// battery centre moved to Y = BAT_Y_SHIFT (-25.4); these two put the
// straps SYMMETRICALLY about it, +/-84, so each sits 23.95 mm from its
// own end of the battery.
//
// WHY NOT A LITERAL 25.4 mm SHIFT (the user's first ask): at
// STRAP_X = 52.1 a slot centre is trapped between the middle bolt row
// (52.7, +/-10) and the corner bolt row (51.5, +/-84.49), each carrying
// a d = 18 base fillet.  Usable band is Y in [32, 62.5] and its mirror.
// -25.4 would put the forward slot at +21.84 -- the cut would pass
// through the middle standoff's own bolt hole -- and the aft slot at
// -72.64, undercutting the corner standoff.  See header rev 9 item 2.
// rev 10: everything here moves aft another 25.4 mm.  Same construction
// as rev 9 (straps symmetric about the battery centre, +/-84), just
// translated -- each strap still ends up 23.95 mm from its own end of
// the battery, identical to rev 9.  The +/-84 half-spacing is pinned:
// the forward slot must clear the middle bolt boss (needs Y >= 32) and
// the aft slot must clear the aft cross rib (needs Y <= -122.8), which
// allows only [82.8, 84.6].  84 is the middle of that window.
//
// rev 11: the +/-84 straddle above is RETIRED, on the user's marked-up
// slicer screenshot -- the forward station moves to the OTHER SIDE of
// the middle bolt row.  STRAP_Y_FWD +33.2 -> -33.2, a pure mirror about
// the bolt row, which is the closest to it the slot can legally sit
// (2.2 mm to the (52.7,-10) standoff fillet -- the same web it had at
// +33.2).  STRAP_Y_AFT does NOT move.
// READ THIS BEFORE "fixing" the asymmetry: the straps are deliberately
// no longer symmetric about the battery centre.  At -33.2 / -134.8 they
// sit 90.35 mm from the battery's forward face and 23.95 mm from its
// aft face, leaving the forward 42% of the pack ahead of any strap.
// That was the user's explicit call; see the rev 11 header block for
// the trade and for the third-strap remedy if it proves to be a
// problem in flight.
BAT_Y_SHIFT  = -50.8;          // battery centre offset, aft (reference).
                                // Battery now spans Y +57.15..-158.75
STRAP_Y_FWD  =  -33.2;         // rev 11: was +33.2.  Slot spans
                                // Y -45.2..-21.2, aft of the middle
                                // bolt row
STRAP_Y_AFT  = -134.8;         // slot spans Y -146.8..-122.8 (well into
                                // the extended aft platform)


/* [Rope holes - centres carried over verbatim; rev 10 adds eyelet bosses] */
ROPE_HOLE_D = 6;
ROPE_HOLES = [
    [-65,  85], [ 65,  85],
    [-65, -85], [ 65, -85],
];
// rev 10: the THIN SECTION the user circled in the slicer.  The hole
// spans X 62..68 and the plate edge is X 70.7, so only 2.7 mm of
// material stood outboard of it -- thin since rev 1, not a rev 9
// regression, though rev 9 did compound it by letting the same hole
// notch the new top spine from 6 mm of width to 4 mm.
// ROPE_BOSS_R = 8 gives a 5.0 mm wall all the way round the hole, and
// because the boss (X 57..73) is wider than the spine (X 58..64) it
// also bridges the spine's notch -- one feature, both problems.
// The hole CENTRES do not move: inboard is blocked (at X 54 the hole
// would sit 2.55 mm from the corner standoff bolt), outboard makes the
// rim worse, and every rev since 2 has warned that relocating these
// changes rope routing on a part already fitted with rope.
ROPE_BOSS_R     = 8;            // 5.0 mm wall around a d 6 hole
ROPE_BOSS_TAPER = 3;            // top of the boss cones in over this
                                 // much, to ROPE_BOSS_R - 2.5 = 5.5
                                 // (still a 2.5 mm wall at the very
                                 // top) -- kills the flat d 16 island
                                 // that would otherwise face the bed in
                                 // the flipped print orientation


/* [Landing gear sockets - design-memo numbers, locked] */
SOCKET_ANGLE   = 60;           // deg from HORIZONTAL (not vertical -- see
                                // SOCK_ROT_Y derivation below for why this
                                // matters; landing_gear_strut_socket.scad's
                                // rev 4 note documents the naive-formula bug
                                // this file avoids)
SOCKET_OD      = 32;           // rev 2: 30 -> 32 (wall now 5.8 mm) for a
                                // stronger leg.  Bore, floor, root, and
                                // set-screw geometry all self-adjust off
                                // this value -- no other number to touch.
                                // rev 9: DELIBERATELY LEFT AT 32.  36 was
                                // offered ("thicker barrel wall") and the
                                // user declined -- at 7.8 mm wall an M3
                                // brass ear bolt may not deflect the split
                                // barrel enough to grip the tube, giving a
                                // socket that looks stronger but clamps
                                // worse.  Leg stiffness is bought with
                                // SOCKET_L and the gussets instead.
SOCKET_L       = 60;           // along the socket's own axis.  rev 9:
                                // 42 -> 60 (user).  Tube engagement
                                // SOCKET_L - FLOOR_T goes 37.5 -> 55.5 mm,
                                // i.e. 1.9x -> 2.8x the 20 mm tube dia --
                                // this is the main fix for the leg flex
                                // the user reported (tube pivoting in a
                                // short socket, not the barrel bending).
                                // SEE HEADER: the struts need to be cut
                                // 18 mm longer or the gear sits 15.59 mm
                                // lower.
SOCKET_BORE_D  = 20.4;         // 20 mm CF strut tube + FDM clearance
FLOOR_T        = 4.5;          // blind floor thickness at the root (flange) end
SOCK_ROOT_X    = 88;           // blind-floor centre, |X|  (memo, locked)
SOCK_ROOT_Y    = 94;           // blind-floor centre, |Y|  (memo, locked)
SOCK_ROOT_Z    = -33.94;       // blind-floor centre, Z    (memo, locked)


/* [Pinch clamp - rev 2 (cont.): M3 brass, NO STEEL, NO ZINC -- retention per socket] */
// Replaces the set-screw retention (deleted).  Full-length split slot
// + 2 ear bolts, same general approach as
// landing_gear_strut_socket.scad's reference clamp, re-derived for
// this socket's local -X slot azimuth -- see the slot-direction math
// note next to corner_unit_neg() for the local -> world proof.
SLOT_W   = 2.5;                 // full-length split slot width (= the
                                 // ear bolt clamping/closure direction)
// rev 9: the ear is no longer a round boss.  User: "the ear clamps could
// be improved, I don't like how they are rounded."  rev 7's ear was
// hull(root disk d 20, boss cylinder d 15) -- two circles, so it read as
// a lollipop.  It is now a FLAT-SIDED LUG built by ear_lug_2d(): square
// outer face, only the two outer corners rounded, held at full width for
// EAR_LUG_DEEP, then a straight-line flare into the barrel.  Radial
// reach (27.5 mm from the axis) and the bolt/insert positions are
// UNCHANGED from rev 7 -- only the outline changed.
EAR_LUG_W  = 15;                // rev 9: renamed from EAR_BOSS_D (it is
                                 // a lug width now, not a diameter).
                                 // Value unchanged -- rev 7 set 12 -> 15
                                 // for "too tight and not strong enough"
EAR_LUG_DEEP = 9.5;              // rev 9 (new): local-X depth of the
                                 // full-width, flat-sided outer zone.
                                 // Spans local x -27.5..-18, so the M3
                                 // bolt axis at x = -20 sits inside it
                                 // with 5.7 mm of solid material outboard
                                 // of the hole edge
EAR_CORNER_R = 2;                // rev 9 (new): rounding on the TWO OUTER
                                 // corners only -- everything else stays
                                 // a straight edge.  That is the whole
                                 // point of this rev's ear change
EAR_FLARE_HW = 12;               // rev 9 (new): half-width where the lug
                                 // flares back into the barrel.  Lands ON
                                 // the barrel circle at local x =
                                 // -sqrt(16^2 - 12^2) = -10.583 (solved
                                 // in ear_lug_2d(), not hardcoded), so
                                 // the flare terminates exactly on the
                                 // cylinder with nothing floating off it.
                                 // Does the same job rev 7's hull() did --
                                 // kills the reentrant notch where the lug
                                 // meets the barrel, right where bending
                                 // loads from the clamped tube enter --
                                 // with straight edges instead of an arc.
                                 // EAR_ROOT_FILLET_D is RETIRED with it.
EAR_THICK  = 10;                // rev 7: 8 -> 10 (ear extent along the
                                 // socket axis, local Z)
EAR_STANDOFF = 4;                // rev 7 (new): lug centre stands off the
                                 // barrel surface (r = SOCKET_OD/2 = 16)
                                 // out to r = 20, along the slot azimuth
                                 // (local -X) -- longer clamp lever arm
EAR_Z_POS  = [22, 50];          // ear centres along the socket axis from
                                 // the blind (root) end.  rev 9: was
                                 // [20, 34] -- respread over the longer
                                 // SOCKET_L = 60 barrel so the clamp
                                 // grips near both ends of the engaged
                                 // tube instead of bunching at the root.
                                 // COLLAR SAFETY re-verified: the first
                                 // ear now spans local z 17..27 and the
                                 // collar still hard-stops at local z
                                 // COLLAR_Z_MAX = 14 -- 3 mm buffer, same
                                 // clearance class as rev 2 (cont.).
                                 // The second ear spans 45..55, ending
                                 // 5 mm short of the mouth at 60.
                                 // NOTE this is what grows the part's X
                                 // bbox to ~279 (see PRINT)
EAR_HOLE_D       = 3.6;         // M3 clearance, full through-bolt (both lobes)
EAR_INSERT_D     = 4.2;         // M3 brass heat-set insert pilot
EAR_INSERT_DEPTH = 6.0;         // pilot depth from the ear face --
                                 // rev 7: the slot-subtracted lobe
                                 // thickness (EAR_LUG_W/2 - SLOT_W/2) is
                                 // 6.25 mm, MORE than this 6.0 mm depth,
                                 // so the insert stays within the lobe
                                 // with ~0.25 mm margin.  UNCHANGED by
                                 // rev 9's face flip -- the lobe is
                                 // symmetric about the slot plane, so
                                 // entering from -Y instead of +Y has
                                 // exactly the same margin


/* [Gussets - rev 2: continuous side rails replace the rev 1 pad/fin/rail-per-corner scheme] */
// HARD KEEP-OUT (rev 2, item A): no added landing-gear material may
// exist below Z_FLANGE_BOT with |X| < KEEPOUT_X, any Y -- this is the
// battery envelope directly under the flange centre.  Enforced by
// keepout_clip() intersecting ALL new positive geometry -- see the
// helpers section and header DEVIATIONS.
KEEPOUT_X = 55;

// Continuous side rail (rev 2, item B) -- ONE per side, X-mirrored
// only (NOT the four-corner X/Y mirror pattern: a single rail serves
// both the front and back sockets on that side).
RAIL_X0 = 58;                   // inboard face -- clear of KEEPOUT_X
                                 // with margin, and of the middle-bolt
                                 // counterbore edge (X 55.7, see header
                                 // HARDWARE clearance watch)
// RAIL_X1 (outboard face, flush with the flange edge) is derived from
// PLAT_W and therefore lives in the derived section below -- OpenSCAD
// evaluates top-level assignments in order, so referencing PLAT_W here
// (before it is assigned) would yield undef and kill the rail geometry.
RAIL_Y0 = -SOCK_ROOT_Y;         // -94, matches the socket root Y.
                                 // rev 9: no longer used to build the
                                 // rail (RAIL_Y_AFT supersedes it -- the
                                 // aft end runs out under the extension
                                 // now); kept only as the documented
                                 // aft socket-root Y
RAIL_Y1 =  SOCK_ROOT_Y;         //  94 -- still the base for RAIL_Y_FWD
RAIL_T  = 12;                    // LITE 3: 14 -> 12 (see LITE rev 1
                                 // item 3; COLLAR_COVE_R follows).
                                 // rev 4: 8 -> 10; rev 9: 10 -> 14.  Rail
                                 // hangs this far below Z_FLANGE_BOT.
                                 // The "bigger corner gussets" half of
                                 // the user's leg-stiffness request, and
                                 // the bottom flange of the new I-beam
                                 // (see [Top spines]).  COLLAR_PAD_Z0 and
                                 // RAIL_Z0 both track it automatically;
                                 // COLLAR_COVE_R was bumped to match by
                                 // hand -- see that parameter
RAIL_TAB_OVERSHOOT = 6;         // rail extends past +94 to +100 at the
                                 // FORWARD end (rev 2 (cont.): the
                                 // SECONDARY FIN that anchored on this
                                 // tab is deleted -- tab is kept as
                                 // extra rail length/stiffness, no
                                 // longer load-pathed to anything).
                                 // rev 9: the AFT end no longer uses
                                 // this -- it runs all the way out under
                                 // the extension instead, see
                                 // RAIL_Y_AFT in the derived section
RAIL_AFT_INSET = 4;             // rev 9 (new): how far short of the new
                                 // aft plate edge the rail (and the top
                                 // spines, and the cross rib) stop, so
                                 // there is a clean rim of plain flange
                                 // at the very aft edge rather than a
                                 // rail running out into the PLAT_R
                                 // corner rounding
RAIL_EDGE_R = 3;                // rev 6: cosmetic rounding on the
                                 // rail's exposed OUTER (outboard,
                                 // X = RAIL_X1) top and bottom long
                                 // edges only -- the inboard edges at
                                 // X = RAIL_X0 stay sharp (buried
                                 // against the corner lobe/collar,
                                 // never visually exposed).  See
                                 // side_rail_pos() / rail_profile().

// END WING: rev 2/3's flat Y-band fin (hulled via corner_fin() to a
// flange/rail/collar anchor) is RETIRED in rev 4, replaced by a 130 deg
// azimuthal wrap -- see the new [Root collar] section below for
// WING_T / WING_ARC / WING_SOCK_FRAC and corner_wing_pos().
// WING_FUSE_FRAC, WING_Y_SPAN, and WING_ANCHOR_X0 (rev 2/3 params for
// the old construction) are retired along with it; corner_fin() itself
// is now unused and has been removed from the helpers section.


/* [Root collar - rev 3: closes the barrel/rail/lobe reentrant notches] */
// hull() of a flat pad + the barrel's own root slice (FULL
// circumference, not just a fin's Y-band) -- see corner_collar_pos().
// Locked numbers from the rev 3/4 addenda.  COLLAR_PAD_Z0 / Z1 (the
// pad's Z band) are DERIVED, not literal -- they depend on Z_FLANGE_TOP
// / Z_FLANGE_BOT / RAIL_T, which live in the derived section below, so
// they're declared there too (see the note at RAIL_X0/RAIL_X1 above --
// same forward-reference reasoning applies).
COLLAR_PAD_X0 = RAIL_X0;        // 58 -- shares the rail's inboard face
COLLAR_PAD_X1 = 92;             // LITE 8: was 96, back to the rev 3
                                 // value.
                                 // rev 4: 92 -> 96 (gusset reinforcement
                                 // per user)
COLLAR_PAD_Y_HALF = 18;         // LITE 7: was 20, back to the rev 8
                                 // value.
                                 // rev 9: 18 -> 20 ("bigger corner
                                 // gussets" per user).  Pad now spans
                                 // SOCK_ROOT_Y +/-20 = 74..114.
                                 // Knock-ons, all re-verified by hand:
                                 // COVE_WALL_Y 76 -> 74 and COVE_ARC_Y
                                 // 88 -> 86 (both derived, they follow
                                 // automatically); the rope holes at
                                 // Y = +/-85 are still INSIDE the pad
                                 // (85 > 74) and still clear of the cove
                                 // zone, which moved from Y 66..76 down
                                 // to Y 60..74; and the part's Y bbox
                                 // grows 112 -> 114 on the forward side
COLLAR_PAD_R = 12;               // rev 6: 6 -> 12 (rrect-style corner
                                 // radius) -- "organic corner" per
                                 // user; largest radius that still
                                 // leaves fins 2/3 a landing margin
                                 // inside the rounded corner (~1.7 mm
                                 // and ~1 mm respectively -- see
                                 // [Standoff fins])
COLLAR_Z_MAX = 14;               // barrel-root slice: local Z 0..14
                                 // (~0.333 of SOCKET_L) is hulled into
                                 // the collar.  CLAMP SAFETY: collar
                                 // hard-stops at local z = 14; the
                                 // first ear boss spans local z 16..24
                                 // (EAR_Z_POS[0] +/- EAR_THICK/2 =
                                 // 20 +/-4) -- a 2 mm buffer.  The
                                 // pinch slot's flex span (FLOOR_T =
                                 // 4.5 .. SOCKET_L = 42) is untouched
                                 // by the collar either way, since the
                                 // slot is cut AFTER (in difference())
                                 // regardless of what the collar adds.

// END WING (rev 4: rebuilt as a 130 deg azimuthal wrap -- see
// corner_wing_pos()).  Locked numbers from the rev 4 addendum.
WING_T         = 4;              // LITE 5: was 6.  The wrap still stands
                                 // 4 mm proud of the barrel and the
                                 // BARREL WALL ITSELF IS UNTOUCHED --
                                 // this thins reinforcement that sits on
                                 // top of a 5.8 mm wall, not the wall.
                                 // radial standoff beyond SOCKET_OD/2
WING_ARC       = 130;            // arc width, degrees, centred on local
                                 // +X (azimuth 0) -- 180 deg opposite
                                 // the pinch slot (local -X).  CLAMP
                                 // SAFETY: ear bosses occupy roughly
                                 // azimuth 180 +/-20 deg; this wrap's
                                 // edge sits at azimuth +/-65 deg, a
                                 // ~95 deg buffer from the nearest ear
                                 // boss edge (160 - 65 = 95) -- clear of
                                 // the clamp's flex zone.
WING_SOCK_FRAC = 0.72;           // LITE 6: was 0.85.  Wrap now runs
                                 // 43.2 mm of the 60 mm socket.
                                 // fraction of SOCKET_L, from the root,
                                 // the wrap runs
// LEG RIB (rev 10): carries the corner-bolt reinforcement OFF the plate
// and ONTO the leg, per user ("increase the reinforcement spines of the
// corner bolts down the legs more").  See corner_leg_rib_pos().
//
// This is a CONTINUATION, not an extension, because fin 2 cannot grow:
// at 44 mm it is within 0.54 mm of the longest its 35 deg azimuth allows
// before the tip breaches the pad's R12 corner (solved, L = 44.54), and
// re-aiming a fin straight at the socket root would put it 14.6 deg off
// the standoff -- inside the rope-hole danger band, with 2.91 mm of
// perpendicular clearance against the 5 mm minimum.  It fails.
// Fortunately fin 2's tip at (87.5, 109.7) already lands on the barrel's
// own +Y face (the barrel spans Y 78..110 at the root) and the collar
// fills everything between, so the path standoff -> fin 2 -> collar ->
// leg rib -> barrel is continuous with nothing new needed in between.
//
// AZIMUTH IS FORCED, not chosen.  On the barrel, the wing occupies local
// 0 +/-65 deg and the ear lugs occupy local 180 +/-48.6 deg -- that 48.6
// is asin(EAR_FLARE_HW / (SOCKET_OD/2)) = asin(12/16), the lug's flare
// half-angle, which is WIDER than the ~20 deg the rev 4 notes assumed
// back when the ears were round bosses.  Only 65..131.4 is free.
LEG_RIB_AZ    = 90;              // centred in that gap.  Local +Y, which
                                 // is the same side fin 2 approaches
                                 // from; four_corners() mirrors it to
                                 // the far side on the back corners, so
                                 // it tracks fin 2 at all four legs
LEG_RIB_ARC   = 40;              // 70..110 deg -- 5 deg of buffer to the
                                 // wing, 21.4 deg to the ear lug.  The
                                 // bigger buffer is on the EAR side on
                                 // purpose: material near the slot
                                 // stiffens the split barrel against
                                 // closing, and this file has
                                 // consistently refused to trade clamp
                                 // function for gusset.  Touching the
                                 // wing, by contrast, would be harmless
LEG_RIB_T     = 5;               // radial standoff beyond SOCKET_OD/2 --
                                 // 1 mm less than the wing's own 6, so
                                 // the wing stays the dominant member
LEG_RIB_FRAC  = 0.75;            // fraction of SOCKET_L from the root
                                 // (45 mm at SOCKET_L = 60), ending
                                 // 15 mm short of the mouth
LEG_RIB_TAPER = 5;               // outer end tapers back to the bare
                                 // barrel OD, same reasoning as
                                 // WING_TAPER -- avoids a fresh overhang
                                 // lip at the far end

WING_TAPER     = 4;              // author's choice: mouth-end hull-taper
                                 // length down to the bare barrel OD
                                 // (addendum left the mouth end open --
                                 // "may taper or end square, your
                                 // call" -- tapering avoids a fresh
                                 // overhang lip there, matching this
                                 // file's usual hull-taper practice)


/* [Standoff fins - rev 5: buttress the corner standoff into the corner block] */
// hull()-tapered flat fins radiating from the FRONT-RIGHT corner
// standoff (INNER_DX/2, INNER_Y) = (51.5, 84.49) across the flange/
// collar top, triangulating the standoff column against landing-impact
// bending (see header DEVIATIONS "Standoff columns", open since rev 1
// -- this is the mitigation).  Azimuths measured in degrees from +X,
// standard CCW convention (matches OpenSCAD's rotate([0,0,a]) exactly
// -- verified against the addendum's own worked endpoints, see FINS
// comment below).  four_corners() mirrors the whole canonical corner
// unit (standoff, rope holes, fins, everything) as ONE rigid body, so
// the azimuths/clearances verified here for this corner automatically
// hold, mirrored, at all four corners -- no separate per-corner tuning.
FIN_W            = 4;       // fin width, perpendicular to its azimuth
FIN_Z_MAX        = -1.0;    // inner (tall) end cap -- 1.0 mm below the
                             // plate seat (Z = 0) so the drone plate
                             // seats ONLY on the 8 standoff faces, NOT
                             // on any fin
FIN_OUTER_SLIVER = 0.4;     // outer (far) end height -- one layer, a
                             // clean printable edge tapering to
                             // (near-)nothing at the flange/collar top
FIN_INNER_R      = 5;       // nominal fuse radius at the standoff stem
                             // (STANDOFF_D/2 = 5).  The fin actually
                             // starts FIN_EMBED inside this radius --
                             // an exactly-tangent flat face against the
                             // cylinder is a line contact and produced
                             // a non-manifold export (caught rev 5);
                             // embedding gives a true volume overlap.
FIN_EMBED        = 1.5;      // sideways embed into the (solid) standoff
                             // column; bolt bore is r 1.8, so 1.7 mm of
                             // column wall stays untouched.
                             // NEVER enter r < 5 with full-height
                             // material above Z -1.0, NEVER reach
                             // Z = 0 -- both are hard limits preserving
                             // bolt-head/nylock access on the standoff
                             // top face.
// rev 6: three-zone RIDGE profile, replacing the rev 5 pure linear
// taper -- see standoff_fin() for why a single hull() can't reproduce
// this (a hull's inner-to-outer edge is a straight line that would cut
// above the plateau) and the linear_extrude-of-a-polygon technique
// used instead.
FIN_RIDGE_H   = 8;           // plateau height, held constant across
                             // the fin's middle span
FIN_TAPER_IN  = 6;           // in-taper length, from the standoff
                             // (FIN_INNER_R) out to where the plateau
                             // begins -- height drops FIN_Z_MAX -> 8
                             // over this span
FIN_TAPER_OUT = 6;           // out-taper length, back from the tip
                             // (len) to where the plateau ends --
                             // height drops 8 -> FIN_OUTER_SLIVER over
                             // this span
// FINS = [azimuth_deg, length_mm] per fin, measured from the standoff
// centre.  Azimuths are ROPE-HOLE-DRIVEN: the rope hole at (65, 85)
// sits only 2.2 deg from the standoff (51.5, 84.49); a fin needs
// >= 5 mm perpendicular clearance from the hole (FIN_W/2 + ROPE_HOLE_D/2
// = 2 + 3 = 5) to avoid cutting into it.  rev 6 (final, rounded-corner
// geometry) clearances: 6.17 / 7.33 / 11.43 mm for fins 1/2/3
// respectively, all >= the 5 mm minimum -- DO NOT reroute any fin
// toward the 0-15 deg band, that's the rope-hole danger zone.
//   Fin 1 (-25 deg, 20 mm; rev 6: re-aimed from -30/17): -20 and -22 deg
//     both FAIL the 5 mm rope clearance -- -25 deg is the steepest safe
//     azimuth.  Endpoint (69.6, 76.0), FLOOR-LIMITED by the flange's
//     own outer edge (PLAT_W/2 = 70.7) rather than the corner lobe --
//     do not lengthen without first re-checking that edge.
//   Fin 2 (35 deg, 44 mm; rev 6: extended from 30) and Fin 3 (60 deg,
//     30 mm, unchanged -- rounding-limited, extending it further would
//     breach the new R12 pad corner) land inside the collar pad
//     footprint -- endpoints (87.5, 109.7) and (66.5, 110.5)
//     respectively (verified by hand: standoff + len*[cos, sin] of
//     each azimuth matches the addendum's numbers exactly), landing
//     ~2 mm and ~1 mm inside the rounded (R12) pad corners.
// All three also re-verified clear of: hex cutouts (>= 18 mm), strap
// slots (>= 16.7 mm), the wire-cover clearance envelope (~49 mm), and
// the bolt-head/counterbore annulus on top of the standoff (untouched,
// since fins never enter r < FIN_INNER_R - FIN_EMBED or reach Z = 0).
FINS = [ [-25, 20], [35, 44], [60, 30] ];


/* [Cove transitions - rev 8: organic curved junctions per user] */
// R10 quarter-round cove sweeps the flange underside into each corner
// block's inboard-Y face, wrapping the R12 pad corners (COLLAR_PAD_R),
// tapering down to a continuous R2 cove along the rails.  See
// cove_profile() / corner_cove_pos() / rail_cove_pos() for the
// construction, and the header rev 8 note for the overall picture
// (including the keep-out taper interaction).
COLLAR_COVE_R = 12;              // LITE 3: tracks RAIL_T (must equal it,
                                 // see below).  COVE_THETA_SAFE
                                 // re-derives to 180+acos(15/24)+2 =
                                 // ~230 deg, still a valid sweep.
                                 // quarter-round cove radius at the
                                 // block/flange junction.  rev 8 locked
                                 // this at 10 and noted it "happens to
                                 // equal RAIL_T" -- so when rev 9 took
                                 // RAIL_T to 14 this HAD to follow by
                                 // hand or the cove would span only
                                 // 10 mm of a now-14 mm step, leaving
                                 // exactly the 4 mm sharp ledge rev 8
                                 // existed to remove.  cove_profile()'s
                                 // general formula handles the new radius
                                 // unchanged; COVE_THETA_SAFE re-derives
                                 // itself (180 + acos(15/26) + 2 =
                                 // ~236.8 deg, was ~227) and is still a
                                 // valid sweep since it stays under 270
RAIL_COVE_R = 2.0;                // small cove radius along the rail's
                                 // inboard face -- LOCKED.  Sizing
                                 // constraint (verified by hand):
                                 // minimum X reach = RAIL_X0 -
                                 // RAIL_COVE_R = 56, giving 2.4 mm
                                 // margin to the strap-slot outer edge
                                 // (X 53.6) -- THAT's the binding
                                 // constraint, not the keep-out (which
                                 // only needs 1 mm margin past X 55)
COVE_OVERLAP = 0.2;               // author's choice (addendum suggested
                                 // "e or 0.1"): each cove wedge's wall-
                                 // side and flange-side both extend
                                 // this far PAST their nominal boundary
                                 // into the pre-existing pad/flange
                                 // material, guaranteeing a genuine
                                 // volumetric overlap instead of an
                                 // exact-tangent face contact (same
                                 // non-manifold risk class as rev 5's
                                 // fin, see FIN_EMBED)


/* [Top spines - rev 9: the user's green screenshot lines] */
// Two longitudinal ribs on the flange TOP face, one per side, plus one
// transverse rib closing the aft extension.  Placed with two_sides()
// (X-mirror only -- each spine serves the front and back sockets on its
// own side), see side_spine_pos() / aft_cross_rib_pos() / top_spines().
//
// WHY X 58..64 AND NOT THE BOLT LINE.  The user's first choice was a
// spine on the bolt line (X ~ +/-52).  That is UNBUILDABLE here:
// strap_cuts() only cuts up to Z_FLANGE_TOP, so a rib standing above the
// flange at X ~ 52 would ROOF both strap slots (which sit at X
// 50.6..53.6) and the webbing could not pass through.  Re-put to the
// user, who chose the rail line instead.  X 58..64:
//   - stacks directly on the side rail below (RAIL_X0..RAIL_X1 =
//     58..70.7), so rib + flange + rail is one continuous I-beam:
//     14 + 5.95 + 14 = 33.95 mm of section depth on that line against
//     the bare plate's 5.95 mm.  Bending stiffness goes as depth^3, so
//     this is the whole point of the rev -- not the added mass.
//   - clears the strap slots by 4.4 mm (58 - 53.6).
//   - still overlaps EVERY standoff base fillet, so all 8 columns tie
//     into it: the corner fillet (51.5, r 9) reaches X 60.5, giving
//     2.5 mm of overlap; the middle fillet (52.7, r 9) reaches 61.7,
//     giving 3.7 mm.  Verified by hand at the final numbers.
//   - clears the bolt counterbores (outer edges X 54.5 and 55.7).
//   - stays outboard of the 100 mm wire-cover envelope (r 50).
// ROPE-HOLE NOTCH, accepted: the holes at (+/-65, +/-85) span X 62..68,
// so they clip 2 mm off the spine's 6 mm width, leaving 4 mm of rib at
// those two stations.  rope_cuts() cuts up THROUGH the spine so they
// stay open.  Both notches land directly over a root collar -- the
// stiffest region of the plate -- which is why this is a trade and not a
// defect.  DO NOT move the spine inboard to dodge them; 58 is already
// only 4.4 mm off the strap slots.
SPINE_X0    = 58;               // inboard face -- shares RAIL_X0
SPINE_W     = 6;                // rib thickness in X
SPINE_H     = 12;               // LITE 4: was 14.  Top now lands at
                                 // Z -10.49, still clear of the Z = 0
                                 // plate seat.
                                 // rib height above Z_FLANGE_TOP.  Top
                                 // lands at Z -8.49, i.e. 8.49 mm below
                                 // the Z = 0 plate seat -- the drone
                                 // plate still seats ONLY on the 8
                                 // standoff faces, same hard rule
                                 // FIN_Z_MAX enforces for the fins
SPINE_TAPER = 8;                // forward end tapers over this length
SPINE_TIP_H = 2;                // ...down to this height at the plate's
                                 // forward edge (a clean printable edge
                                 // rather than a square 14 mm cliff)
RIB_W       = 5;                // aft cross rib thickness in Y.  Ties
                                 // the two side spines together across
                                 // the extension, which is cantilevered
                                 // ~36 mm past the aft sockets (those
                                 // stay at Y = -94 per user) -- turns
                                 // two free-ended tongues into a closed
                                 // U-frame


/* [Branding - carried over verbatim] */
BRAND_TEXT  = "AuPt Industries";
BRAND_FONT  = "Helvetica";
BRAND_SIZE  = 7;
BRAND_DEPTH = 1.2;
BRAND_POS   = [0, 82];


/* [Preview] */
SHOW_REF_TUBES = true;         // ghost 20 mm strut tubes in all 4 sockets
REF_TUBE_LEN   = 120;


/* [Rendering] */
$fn = 96;
e = 0.01;


// -------- derived --------
PLAT_W = max(INNER_DX, MIDDLE_DX) + 2*FLANGE_EXT_X;      // ~141.4 mm
PLAT_L = 2*INNER_Y + 2*FLANGE_EXT_Y;                     // ~205 mm

// rev 9: the flange is asymmetric in Y from this rev on.  PLAT_L still
// describes the ORIGINAL (rev 1-8) symmetric plate and is kept because
// the forward edge and the bolt/cutout layout are all still referenced
// off it -- the extension is expressed as an offset on the aft side
// only.  ANY new geometry that needs a plate edge must use these two,
// never +/-PLAT_L/2.
PLAT_Y_FWD =  PLAT_L/2;                  //  102.49 -- UNCHANGED
PLAT_Y_AFT = -(PLAT_L/2 + AFT_EXT);      // -159.39 -- battery's aft face
                                          // is at -158.75, so 0.64 mm of
                                          // plate stands proud of it.
                                          // (rev 11 comment fix: the
                                          // -133.99/-133.35 pair here was
                                          // rev 9's, left behind when
                                          // rev 10 took AFT_EXT to 56.9)

RAIL_X1 = PLAT_W/2;             // rail outboard face, FLUSH with the
                                 // flange edge (70.7 with current
                                 // platform-outline params); declared
                                 // here AFTER PLAT_W -- see note at
                                 // RAIL_X0 in the [Side rail] block

Z_FLANGE_TOP = -STANDOFF_H;
Z_FLANGE_BOT = Z_FLANGE_TOP - FLANGE_T;

// rev 5: standoff fin tall-end height -- MUST be declared after
// Z_FLANGE_TOP (just above).  FIN_OUTER_SLIVER needs no equivalent
// derived value -- it's already an absolute height on its own, with no
// Z_FLANGE_TOP dependency in its own definition.
FIN_TALL_H = FIN_Z_MAX - Z_FLANGE_TOP;   // 21.49 with current params

BOLT_POSITIONS = [
    [-INNER_DX/2,  INNER_Y], [ INNER_DX/2,  INNER_Y],
    [-MIDDLE_X,  MIDDLE_Y_HALF], [ MIDDLE_X,  MIDDLE_Y_HALF],
    [-MIDDLE_X, -MIDDLE_Y_HALF], [ MIDDLE_X, -MIDDLE_Y_HALF],
    [-INNER_DX/2, -INNER_Y], [ INNER_DX/2, -INNER_Y],
];

END_BOLT_POSITIONS = [
    [-INNER_DX/2,  INNER_Y], [ INNER_DX/2,  INNER_Y],
    [-INNER_DX/2, -INNER_Y], [ INNER_DX/2, -INNER_Y],
];

// rev 9: no longer +/- a single half-spacing -- the two strap stations
// are independent now (see [Strap slots] for why a literal aft shift of
// the old symmetric pair is impossible).  Clearances at these exact
// numbers, all hand-checked against the final geometry.
// rev 11: this block had gone STALE -- it still quoted the rev 9 slot
// spans (46.6..70.6 and -121.4..-97.4) after rev 10 translated both
// stations.  Re-derived below at the CURRENT numbers, and the forward
// station re-checked against its new aft-of-the-bolt-row neighbours.
//   forward slot (rev 11), Y -45.2..-21.2 at X 50.6..53.6
//     - middle standoff fillet (52.7, -10,   r 9) reaches Y -19    -> 2.20 mm
//     - (35, -45) hex, circumradius 12.70,         reaches X 47.70 -> 2.90 mm
//     - corner standoff fillet (51.5,-84.49, r 9) reaches Y -75.49 -> 30.3 mm
//     - side spine SPINE_X0 = 58                                   -> 4.40 mm
//     - corner standoff fins: all three radiate AWAY from the plate
//       centre in Y (mirrored fin endpoints Y -76.0 / -109.7 / -110.5),
//       so none of them enters this band at all
//   aft slot (rev 10), Y -146.8..-122.8 at X 50.6..53.6
//     - corner standoff fillet (51.5, -84.49, r 9) reaches Y -93.49 -> 29.3 mm
//     - aft cross rib inboard face RIB_Y1 = -150.39                 -> 3.59 mm
//     - (0, -131) hex, circumradius 12.70, reaches X 12.70          -> 37.9 mm
//     - side spine SPINE_X0 = 58                                    -> 4.40 mm
SLOT_POSITIONS = [
    [-STRAP_X, STRAP_Y_FWD], [ STRAP_X, STRAP_Y_FWD],
    [-STRAP_X, STRAP_Y_AFT], [ STRAP_X, STRAP_Y_AFT],
];

// Canonical (front-right, +X/+Y) socket root, world coords.
SOCK_ROOT = [SOCK_ROOT_X, SOCK_ROOT_Y, SOCK_ROOT_Z];

// Rotation (about world Y) that maps the local socket +Z axis onto the
// world axis direction (cos(SOCKET_ANGLE), 0, -sin(SOCKET_ANGLE)) --
// i.e. SOCKET_ANGLE measured from HORIZONTAL, per the memo.  Derivation:
// rotate([0,th,0]) sends local [0,0,1] -> world [sin(th),0,cos(th)].
// Solving sin(th)=cos(A), cos(th)=-sin(A) gives th = 90+A (NOT th=-A,
// which would measure A from vertical -- the bug flagged in
// landing_gear_strut_socket.scad rev 4's header note).  Sanity check
// against the locked memo numbers: root [88,94,-33.94] + 42 * axis
// (cos60,0,-sin60) = [88+21, 94, -33.94-36.37] = [109, 94, -70.31],
// exactly the memo's stated mouth position.
SOCK_ROT_Y = 90 + SOCKET_ANGLE;

// rev 2: rail replaces the pad as the anchor for every hull-based fin.
RAIL_Z0 = Z_FLANGE_BOT - RAIL_T;   // rail bottom (-42.44 with rev 9's RAIL_T = 14)
RAIL_Z1 = Z_FLANGE_BOT;            // rail top = flange underside

// rev 9: the rail's Y ends are now asymmetric.  FORWARD keeps the rev 2
// tab overshoot; AFT runs all the way out under the new extension so the
// I-beam (spine above / flange / rail below) is continuous for the whole
// length of the plate instead of stopping 30 mm short of the aft edge
// and leaving the extension hanging off a bare 5.95 mm slab.
RAIL_Y_FWD = RAIL_Y1 + RAIL_TAB_OVERSHOOT;   //  100
RAIL_Y_AFT = PLAT_Y_AFT + RAIL_AFT_INSET;    // -155.39 (rev 11: this
                                             // comment said -129.99, a
                                             // rev 9 value AFT_EXT 56.9
                                             // superseded)

// rev 9: top spines share the rail's Y run exactly -- that is what makes
// the two of them read as one beam.  The forward end tapers (SPINE_TAPER)
// because it terminates in open plate; the aft end does not, because it
// runs straight into the cross rib.
SPINE_X1    = SPINE_X0 + SPINE_W;    // 64
SPINE_Y_FWD = PLAT_Y_FWD;            // 102.49 -- runs right to the edge
SPINE_Y_AFT = RAIL_Y_AFT;            // -155.39 (rev 11: was mis-stated
                                     // as -129.99, same stale rev 9 value)
SPINE_Z1    = Z_FLANGE_TOP + SPINE_H;  // -8.49, the ribs' top plane

// Aft cross rib: spans the flat part of the aft edge, stopping PLAT_R
// short in X so it never runs out into the corner rounding.  Y band sits
// immediately forward of the aft rail/spine ends.
RIB_X_HALF = PLAT_W/2 - PLAT_R;      // 65.7
RIB_Y0     = SPINE_Y_AFT;            // -155.39 (rev 11 comment fix)
RIB_Y1     = SPINE_Y_AFT + RIB_W;    // -150.39 -- inboard face, the one
                                     // the aft strap slot is checked
                                     // against (3.59 mm)


// ---------------------------------------------------------------------
// LIGHTENING LATTICE (LITE 2) -- derived values, acceptance test, cells.
// Declared here, not up in the parameter block, because lat_ok() needs
// the plate outline, the bolt pattern, the strap stations and the aft
// rib, all of which are derived above this line.
// ---------------------------------------------------------------------
LAT_R  = LAT_S/sqrt(3);              // circumradius = half the Y reach
LAT_HW = LAT_S/2;                    // half the X reach (a flat, not a vertex)
LAT_PX = LAT_S + LAT_WEB;            // column pitch
LAT_PY = 1.5*LAT_R + 0.866*LAT_WEB;  // row pitch; rows alternate by LAT_PX/2
LAT_NX = ceil(PLAT_W/LAT_PX) + 1;
LAT_NY = ceil((PLAT_Y_FWD - PLAT_Y_AFT)/LAT_PY) + 1;

// Smallest circle that contains one strap slot, used as its keep-out.
LAT_STRAP_ENV = norm([STRAP_H/2, STRAP_W/2]);

// Aft limit: the cross rib must land on solid plate for its whole width
// (same rule the rev 9 header set for the lightening hexes), so no cell
// may reach forward of RIB_Y1 by less than LAT_CLEAR.
LAT_Y_AFT = RIB_Y1 + LAT_CLEAR;

// LITE 2 (rev 2): the VELCRO PAD.  The aft end of the plate is now kept
// solid so there is something to stick hook-and-loop to -- a lattice
// there gives the adhesive maybe half its area and no continuous
// surface, which is the one thing velcro actually needs.
// Expressed as a whole number of ROWS rather than a Y coordinate on
// purpose: rows sit exactly LAT_PY apart, so subtracting N*LAT_PY from
// the aft limit deletes exactly N rows and nothing else, and it stays
// correct if LAT_S or LAT_WEB is ever retuned.
// LITE 3 CAUTION -- this counts rows UP FROM THE AFT RIB, and the rib
// follows the plate edge.  So when AFT_EXT grew by 20 mm the whole
// window slid aft with it and row j = -5 (Y -108.25) came back into
// play, which would have eaten the new deck with lattice instead of
// leaving it solid -- the exact opposite of what the extension is for.
// 2 -> 3 holds the aft-most surviving row where LITE 2 put it (j = -4,
// Y -86.60), so the pad GROWS with the plate: 61.2 -> 81.2 mm.
// If you ever want the pad to stop growing and the lattice to take the
// new plate instead, put this back to 2.
LAT_AFT_SOLID_ROWS = 3;              // rev 2: 0 -> 2.  LITE 3: 2 -> 3
LAT_Y_AFT_CELL = LAT_Y_AFT + LAT_AFT_SOLID_ROWS*LAT_PY;

// A cell is kept only if its full extent clears everything.  The bolt and
// strap tests use the cell's CIRCUMRADIUS against a circular envelope of
// the obstacle, which over-rejects slightly (the cell is not a disc) --
// deliberate, it is the conservative direction.
function lat_ok(x, y) =
       abs(x) + LAT_HW <= LAT_X_MAX
    && y + LAT_R <= PLAT_Y_FWD - LAT_EDGE
    && y - LAT_R >= LAT_Y_AFT_CELL
    && min([for (p = BOLT_POSITIONS) norm([x, y] - p)])
         >= LAT_R + LAT_BOSS_R + LAT_CLEAR
    && min([for (s = SLOT_POSITIONS) norm([x, y] - s)])
         >= LAT_R + LAT_STRAP_ENV + LAT_CLEAR
    && (   x + LAT_HW < LAT_BRAND[0] - LAT_CLEAR
        || x - LAT_HW > LAT_BRAND[1] + LAT_CLEAR
        || y + LAT_R  < LAT_BRAND[2] - LAT_CLEAR
        || y - LAT_R  > LAT_BRAND[3] + LAT_CLEAR);

LAT_CELLS = [ for (j = [-LAT_NY : LAT_NY]) for (k = [-LAT_NX : LAT_NX])
                let (y = j*LAT_PY,
                     x = ((j % 2 == 0) ? k : k + 0.5) * LAT_PX)
                  if (lat_ok(x, y)) [x, y] ];


// rev 4: collar pad Z band -- MUST be declared after Z_FLANGE_TOP /
// Z_FLANGE_BOT (derived just above) and RAIL_T (a Customizer param,
// already in scope regardless, but grouped here for clarity next to
// its sibling RAIL_Z0/Z1).  COLLAR_PAD_Z0 is numerically identical to
// RAIL_Z0 (both track RAIL_T the same way) -- written out separately,
// rather than aliased, so the [Root collar] section's Z band is
// self-explanatory without cross-referencing the rail section.
COLLAR_PAD_Z0 = Z_FLANGE_BOT - RAIL_T;   // -38.44 -- flush with the rail bottom
COLLAR_PAD_Z1 = Z_FLANGE_TOP;            // -22.49 -- rev 4: was Z_FLANGE_BOT;
                                          // raised to the flange TOP so the
                                          // pad spans the full flange
                                          // thickness + rail band and closes
                                          // the rev 3 ledge (see header rev 4
                                          // note for the designer's
                                          // cross-checked numbers: barrel
                                          // topmost point -25.94 < -22.49,
                                          // coplanar clean union with the
                                          // standoff fillets, cbore clearance
                                          // unaffected)

// rev 2 (cont.): pinch-clamp slot radial reach -- from the socket axis
// out past the far edge of the ear bosses, matching the reference
// part's own "SOCKET_OD/2 + EAR_BOSS_D/2 + 2" formula (just applied to
// local -X here instead of the reference's local +Y).
// rev 7: re-derived (not just bumped to the addendum's literal 29.5) --
// the boss centre now sits EAR_STANDOFF further out than the barrel
// surface, so that offset is added in too: boss outer edge is at
// SOCKET_OD/2 + EAR_STANDOFF + EAR_BOSS_D/2 = 16+4+7.5 = 27.5, plus the
// same +2 margin = 29.5.  Matches the addendum's stated number exactly,
// but stays parametric if EAR_STANDOFF / EAR_BOSS_D are ever retuned
// again.  The slot cube in corner_unit_neg() already derives its depth
// from this variable, so it tracks automatically -- no separate edit
// needed there.
// rev 9: EAR_BOSS_D renamed EAR_LUG_W, value unchanged, so SLOT_REACH is
// numerically identical (29.5) -- the lug's outer face is still at 27.5.
SLOT_REACH = SOCKET_OD/2 + EAR_STANDOFF + EAR_LUG_W/2 + 2;

// rev 3: worst-case deepest Z reached by ANY point of the root collar
// hull (flat pad union barrel-root slice) -- see corner_collar_pos().
// The barrel-root slice's own deepest point sits at local radius
// SOCKET_OD/2, local z = COLLAR_Z_MAX (deepest reach along both the
// tilt and the slice length at once); world Z there works out to
// SOCK_ROOT_Z - (SOCKET_OD/2)*cos(SOCKET_ANGLE) - COLLAR_Z_MAX*sin(SOCKET_ANGLE)
// via the same rotate_y algebra as SOCK_ROT_Y above.  This is a GLOBAL
// bound (deepest point anywhere in the collar), used deliberately
// instead of a tighter location-specific number: hand-verifying that
// hull() actually reaches Z ~ -42 at the (65, 85) rope-hole XY (a
// straight hull edge from a shallow pad corner to this deep barrel
// point passes through X=65, Y=85 at roughly that depth -- item 3's
// "deepen only if..." condition IS triggered) is enough to prove the
// rev 2 depth insufficient, but pinning the exact minimum by hand for
// every rope hole is error-prone and breaks if SOCKET_OD / _ANGLE /
// COLLAR_Z_MAX are retuned.  This formula is parametric and always
// safe (over-cutting into open air below the actual collar surface is
// a harmless no-op, same reasoning used throughout this file).
// rev 4 RE-VERIFICATION: this formula depends only on SOCK_ROOT_Z,
// SOCKET_OD, SOCKET_ANGLE, and COLLAR_Z_MAX -- none of which the rev 4
// addendum touched (RAIL_T, COLLAR_PAD_X1, and COLLAR_PAD_Z0/Z1 all
// changed, but none of them feed this formula), so the numeric result
// (-54.064) is unchanged and remains a valid bound: it's still deeper
// than the new COLLAR_PAD_Z0 (-38.44), and the new WING wrap (see
// corner_wing_pos()) never reaches the rope-hole XY at all (checked
// separately -- see the code comment on rope_cuts()), so it can't
// introduce a deeper point there either.
COLLAR_Z_DEEPEST = SOCK_ROOT_Z - (SOCKET_OD/2)*cos(SOCKET_ANGLE)
                                - COLLAR_Z_MAX*sin(SOCKET_ANGLE);

// SLOT-DIRECTION MATH (item 5 sanity check): SOCK_ROT_Y rotates about
// world Y only, so local Y is invariant and maps 1:1 onto world Y (see
// the SOCK_ROT_Y derivation above).  Local -X maps onto world
// (cos(SOCK_ROT_Y), 0, -sin(SOCK_ROT_Y)) = (+0.866*sign(X), 0, +0.5)
// for this corner's sign(X) -- "up-outboard", matching the header's
// stated mapping exactly (cos(150) = -0.866, so -1*cos(150) = +0.866).
// The pinch slot's THIN dimension (SLOT_W, the direction that has to
// flex/close) is built along local Y -- see corner_unit_neg() -- so
// its thin direction maps onto world Y unchanged: the ear bolts clamp
// along a perfectly horizontal, cardinal world-Y axis, regardless of
// SOCKET_ANGLE.  This is also why the ear bolt bores print as
// horizontal round holes (crown-sag caveat, see header PRINT/POST-
// PRINT) rather than at some odd compound angle.

// rev 8: cove geometry -- see corner_cove_pos() / rail_cove_pos().
COVE_WALL_Y = SOCK_ROOT_Y - COLLAR_PAD_Y_HALF;   // 76 -- the collar
                                 // pad's inboard-Y straight wall
COVE_ARC_X0 = COLLAR_PAD_X0 + COLLAR_PAD_R;      // 70
COVE_ARC_X1 = COLLAR_PAD_X1 - COLLAR_PAD_R;      // 84
COVE_ARC_Y  = COVE_WALL_Y + COLLAR_PAD_R;        // 88 -- Y of both R12
                                 // corner-arc centres on the inboard-Y
                                 // side
// Safe sweep limit for the (COVE_ARC_X0, COVE_ARC_Y) corner's full-
// COLLAR_COVE_R wrap, hand-derived: the outer edge of the cove profile
// (radius COLLAR_PAD_R + COLLAR_COVE_R = 22 from the arc centre) must
// stay at world X >= KEEPOUT_X.  Solving
// COVE_ARC_X0 + (COLLAR_PAD_R + COLLAR_COVE_R)*cos(theta) = KEEPOUT_X
// for theta (world azimuth, 0 = local +X from the arc centre) gives
// the formula below, plus 2 deg extra margin so the safe sweep doesn't
// touch the keep-out boundary exactly (defensive -- the SAFETY NET
// keepout_clip() wrapper makes this margin technically unnecessary,
// but it's cheap to keep).  Verified by hand at the locked numbers:
// 180 + acos((70-55)/22) = 180 + acos(0.6818) = 180 + 46.98 = ~227 deg
// -- matches the addendum's own framing exactly (a full-R10 profile at
// this azimuth lands its outer edge right at X = 55.0).
COVE_THETA_SAFE = 180 + acos((COVE_ARC_X0 - KEEPOUT_X)
                              / (COLLAR_PAD_R + COLLAR_COVE_R)) + 2;


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

// four_corners(): places one canonical (+X, +Y) child at all four corners
// via X/Y mirroring, so every socket / wing / clamp comes from ONE
// module -- no copy-paste divergence between corners.
module four_corners() {
    children();
    mirror([1, 0, 0]) children();
    mirror([0, 1, 0]) children();
    mirror([1, 0, 0]) mirror([0, 1, 0]) children();
}

// two_sides(): X-mirror only, for the rev 2 continuous side rail (ONE
// rail serves both the front and back sockets on its side, so it must
// NOT also be Y-mirrored the way four_corners() mirrors per-corner
// geometry).
module two_sides() {
    children();
    mirror([1, 0, 0]) children();
}

// keepout_clip() (rev 2, item A): the space where new landing-gear
// material is allowed to exist.  Anything at/above the flange
// underside (Z >= Z_FLANGE_BOT) is unrestricted; below it, only the
// two outboard slabs |X| >= KEEPOUT_X survive.  Intersecting ALL new
// positive geometry with this clip is the belt backing up the braces
// of keeping every rail/wing/clamp parameter outboard of KEEPOUT_X by
// construction -- see header DEVIATIONS.
module keepout_clip() {
    BIG = 1000;
    union() {
        translate([-BIG, -BIG, Z_FLANGE_BOT])
            cube([2*BIG, 2*BIG, 2*BIG]);
        translate([KEEPOUT_X, -BIG, -BIG])
            cube([BIG - KEEPOUT_X, 2*BIG, 2*BIG]);
        translate([-BIG, -BIG, -BIG])
            cube([BIG - KEEPOUT_X, 2*BIG, 2*BIG]);
    }
}

// angular_wedge(azimuth_centre, arc, big): an over-tall, Z-centred
// pie-slice wedge in the local XY plane, `arc` degrees wide, centred
// on `azimuth_centre` (0 = local +X).  Intersecting a cylinder with
// this keeps only that angular slice.  Originally written for the
// rev 2 OUTBOARD KEEL (retired in rev 2 (cont.) when set screws became
// pinch clamps); RESURRECTED in rev 4 for the new END WING's 130 deg
// wrap.  The two straight edges are exact radial lines through the
// origin (not approximated), so hulling any two cross-sections that
// are each already inside the wedge can never bulge past its boundary
// -- see corner_wing_pos().
module angular_wedge(azimuth_centre, arc, big) {
    a0 = azimuth_centre - arc/2;
    a1 = azimuth_centre + arc/2;
    linear_extrude(height = 2*big, center = true)
        polygon(points = [[0, 0],
                           [big*cos(a0), big*sin(a0)],
                           [big*cos(a1), big*sin(a1)]]);
}

// cove_profile(r) (rev 8): 2D quarter-round concave cove cross-
// section, local (u,v): u in [-COVE_OVERLAP, r] (0 = at the wall, r =
// r inboard from it, negative = overlapping INTO the existing wall
// material), v in [-r, COVE_OVERLAP] (0 = the flange-bottom plane,
// -r = the wall's own bottom that far below it, positive = overlapping
// UP into the existing flange material).  Square minus a quarter disc
// centred at the far (inboard, down) corner (r,-r) -- material stays
// solid at the near (wall, flange-bottom) corner, the actual sharp
// inside corner being smoothed, and tapers away in a concave arc
// tangent to the flange-bottom plane at (r,0) and tangent to the wall
// at (0,-r).  The COVE_OVERLAP margin on both sides guarantees a
// genuine volumetric overlap with the pre-existing material instead of
// an exact-tangent face contact (avoids the same non-manifold risk
// class as rev 5's fin/standoff join, see FIN_EMBED).  See
// cove_wedge_yconst() / cove_wedge_xconst() for how this maps into
// world coordinates for a straight run, and corner_cove_pos() for how
// it's swept around the R12 pad corners via rotate_extrude().
module cove_profile(r) {
    difference() {
        translate([-COVE_OVERLAP, -r])
            square([r + COVE_OVERLAP, r + COVE_OVERLAP]);
        translate([r, -r])
            circle(r = r);
    }
}

// ear_lug_2d() (rev 9): 2D cross-section of ONE pinch-clamp ear, in the
// socket's LOCAL XY plane (the lug points along local -X; local Y is the
// slot/clamping direction).  linear_extrude()d EAR_THICK along local Z
// by corner_unit_pos(), which is what gives the lug its flat, parallel
// top and bottom faces.
//
// Replaces rev 7's hull(root disk d 20, boss cylinder d 15).  That was
// two circles hulled together, so it read as a lollipop -- the thing the
// user asked to be rid of ("I don't like how they are rounded").  Same
// job, straight edges:
//
//        local +Y
//           ^                     _____________
//           |                    /             |
//        12 |   . . . . . . . ./               |  <- flare lands ON
//       7.5 |            ______/                |     the barrel circle
//           |           |                       |
//        0  +-----------|-----------------------|--> local -X
//           |           |___                    |
//      -7.5 |               \______             |
//           |                      \            |
//       -12 |   . . . . . . . . . . \___________|
//           |
//         x=0        -10.583   -18          -27.5
//        (axis)      on barrel  flare      outer face
//                               starts     (R2 corners)
//
// Three facts worth stating explicitly because they are what make this
// safe to swap in for the old hull:
//   1. REACH IS UNCHANGED.  The outer face still sits at local
//      x = -(SOCKET_OD/2 + EAR_STANDOFF + EAR_LUG_W/2) = -27.5, exactly
//      where rev 7's boss rim was, so SLOT_REACH, the bolt bore, and the
//      insert pilot all keep working off their existing formulas with no
//      edit -- only the outline between there and the barrel changed.
//   2. THE FLARE IS THE NOTCH FIX.  A plain rectangular tab butted onto
//      a cylinder leaves a reentrant corner where the flat side face
//      meets the curve, right where bending loads from the clamped tube
//      enter the barrel -- precisely the failure rev 7's hull() was
//      added to prevent.  The straight flare from (x_f, +/-EAR_LUG_W/2)
//      out to (x_b, +/-EAR_FLARE_HW) spreads that junction over ~7.4 mm
//      instead of concentrating it at a point.
//   3. THE FLARE TERMINATES ON THE CYLINDER, NOT NEAR IT.  x_b is SOLVED
//      from the barrel radius (x_b = -sqrt((SOCKET_OD/2)^2 -
//      EAR_FLARE_HW^2) = -10.583 at the locked numbers), so the flare's
//      end points lie exactly on the barrel circle.  Nothing floats off
//      the cylinder the way a hand-guessed rectangle would, and it stays
//      correct if SOCKET_OD or EAR_FLARE_HW are ever retuned.  The
//      profile then closes across local x = 0 -- that part is strictly
//      inside the barrel and unions away to nothing.
module ear_lug_2d() {
    hw  = EAR_LUG_W/2;                                   //   7.5
    x_o = -(SOCKET_OD/2 + EAR_STANDOFF + hw);            // -27.5, outer face
    x_f = x_o + EAR_LUG_DEEP;                            // -18.0, flare starts
    x_b = -sqrt(pow(SOCKET_OD/2, 2) - pow(EAR_FLARE_HW, 2));  // -10.583, on the barrel
    union() {
        // Flat-sided outer lug: square outer face, ONLY the two outer
        // corners rounded.  Same "hull sharp edge + inset circles"
        // technique rrect() and rail_profile() use, here with the inner
        // end left as a bare square edge so it butts flush against the
        // flare below with no bulge.
        hull() {
            for (sy = [-1, 1])
                translate([x_o + EAR_CORNER_R, sy*(hw - EAR_CORNER_R)])
                    circle(r = EAR_CORNER_R);
            translate([x_f - e, -hw]) square([e, EAR_LUG_W]);
        }
        // Straight-line flare into the barrel (see note 2/3 above).
        polygon(points = [
            [x_f,  hw], [x_b,  EAR_FLARE_HW], [0,  EAR_FLARE_HW],
            [0,  -EAR_FLARE_HW], [x_b, -EAR_FLARE_HW], [x_f, -hw],
        ]);
    }
}

// cove_wedge_yconst(x0,x1,wall_y,r) (rev 8): straight cove run filling
// the inside corner where a Y=wall_y wall (inboard = SMALLER Y) meets
// the flange-bottom plane, swept along X from x0 to x1.  Verified by
// hand (two independent profile points, u=r/v=0 and u=0/v=-r): the
// transform translate([x0,wall_y,Z_FLANGE_BOT]) rotate([0,0,90])
// rotate([90,0,0]) mirror([1,0,0]) sends local (u,v,z_extrude) ->
// world (x0+z_extrude, wall_y-u, Z_FLANGE_BOT+v) exactly.
module cove_wedge_yconst(x0, x1, wall_y, r) {
    translate([x0, wall_y, Z_FLANGE_BOT])
        rotate([0, 0, 90])
            rotate([90, 0, 0])
                mirror([1, 0, 0])
                    linear_extrude(height = x1 - x0)
                        cove_profile(r);
}

// cove_wedge_xconst(y0,y1,wall_x,r) (rev 8): straight cove run filling
// the inside corner where an X=wall_x wall (inboard = SMALLER X) meets
// the flange-bottom plane, swept along Y from y0 to y1.  Verified by
// hand (two independent profile points, same technique as
// cove_wedge_yconst()): translate([wall_x,y0,Z_FLANGE_BOT])
// rotate([-90,0,0]) with a 2D rotate([0,0,180]) of the profile before
// extrude sends local (u,v,z_extrude) -> world (wall_x-u,
// y0+z_extrude, Z_FLANGE_BOT+v) exactly.
module cove_wedge_xconst(y0, y1, wall_x, r) {
    translate([wall_x, y0, Z_FLANGE_BOT])
        rotate([-90, 0, 0])
            linear_extrude(height = y1 - y0)
                rotate([0, 0, 180])
                    cove_profile(r);
}


// =====================================================================
// VARIED CUTOUTS  (carried over verbatim)
// =====================================================================
// LITE 2: was varied_cutouts(), which walked the hand-placed CUTOUTS
// list.  Same cut, same orientation, same full-depth prism -- the only
// difference is that the positions now come from LAT_CELLS, which is
// generated and filtered rather than authored.
module lattice_cutouts() {
    for (c = LAT_CELLS)
        translate([c[0], c[1], Z_FLANGE_BOT - e])
            rotate([0, 0, 30])
                cylinder(r = LAT_R, h = FLANGE_T + 2*e, $fn = 6);
}


// =====================================================================
// LANDING GEAR SOCKET + STRENGTHENING -- one canonical (+X,+Y) corner;
// the other three are generated by four_corners() mirroring this
// module, never re-authored by hand.  rev 2: pad replaced by a
// continuous rail + END WING.  rev 2 (cont.): retention is now a
// pinch clamp (slot + 2 ear bosses) on local -X instead of set screws;
// the SECONDARY FIN and OUTBOARD KEEL that briefly lived on/near that
// azimuth are deleted to free the clamp's flex zone.  rev 3: a ROOT
// COLLAR now wraps the barrel's full root circumference and fuses it
// to a flat pad flush with the rail, closing the reentrant notches the
// slicer flagged at the barrel/rail/lobe junction; the END WING is
// re-anchored to blend into the collar instead of independently
// reaching the rail.
// =====================================================================
module corner_unit_pos() {
    // Socket barrel: local Z=0 at the blind (root) floor, local Z=
    // SOCKET_L at the open mouth.
    translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
        cylinder(d = SOCKET_OD, h = SOCKET_L);

    // Pinch-clamp ear LUGS (rev 2 (cont.) introduced them as bosses;
    // rev 7 put them on a radial standoff with a hull() root fillet;
    // rev 9 re-cuts them as flat-sided lugs) -- local -X (world
    // up-outboard), straddling the slot cut in corner_unit_neg().
    // rev 9: the hull-of-two-circles is gone.  Each station is now a
    // single linear_extrude() of ear_lug_2d() -- see that module for the
    // outline and for how the flare replaces rev 7's hull() as the
    // reentrant-notch fix.  Extruding a 2D profile along local Z gives
    // flat, parallel top and bottom faces for free, which is most of
    // what makes the lug read as machined rather than blobby.
    // Unchanged from rev 7: the extrusion axis is local Z (same as the
    // barrel's own axis), the radial reach (27.5 mm), and the fact that
    // each lug straddles local Y = 0 (the slot plane) so the slot cut in
    // corner_unit_neg() splits it into the 2 lobes the ear bolt (along
    // local Y) then clamps back together.
    translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
        for (ez = EAR_Z_POS)
            translate([0, 0, ez - EAR_THICK/2])
                linear_extrude(height = EAR_THICK)
                    ear_lug_2d();

    // ROOT COLLAR (rev 3, pad raised flush with the flange top in
    // rev 4) -- see corner_collar_pos().
    corner_collar_pos();

    // END WING (rev 4: rebuilt as a 130 deg wrap) -- see
    // corner_wing_pos().
    corner_wing_pos();

    // LEG RIB (rev 10) -- see corner_leg_rib_pos().  Continues the
    // corner-bolt reinforcement off the plate and onto the barrel.
    corner_leg_rib_pos();

    // STANDOFF FINS (rev 5) -- see corner_standoff_fins_pos().  Lives
    // entirely above Z_FLANGE_BOT (Z_FLANGE_TOP up to just below Z=0),
    // so keepout_clip()'s below-flange restriction never applies to it
    // regardless -- safe to generate here alongside the rest of the
    // corner unit, same as everything else in this module.
    corner_standoff_fins_pos();

    // COVE TRANSITIONS (rev 8) -- see corner_cove_pos().  Lives at
    // Z COLLAR_PAD_Z0..Z_FLANGE_BOT (below the flange), same as the
    // collar/rail -- generated here so four_corners() mirrors it to
    // all 4 corners, and so it's inside landing_gear_structure_pos()'s
    // keepout_clip() wrapper same as everything else in this module
    // (the taper-to-rail bridge specifically relies on that wrapper as
    // its safety net -- see corner_cove_pos() item 4).
    corner_cove_pos();
}

// standoff_fin(azimuth, len) (rev 5, profile rebuilt rev 6): one
// buttress fin, built as a 2D side-profile polygon (radial distance r
// on the polygon's local X, height-above-Z_FLANGE_TOP on its local Y),
// linear_extrude()d FIN_W wide, then rotated into its final 3D pose.
//
// rev 6 switched from rev 5's 2-slice hull() taper to this polygon
// technique because the new profile is a THREE-ZONE RIDGE (tall at the
// standoff -> FIN_RIDGE_H plateau across the middle -> taper to the
// sliver at the tip), and a single hull() of the 4 relevant cross-
// sections would NOT reproduce it: hull() is convex, so the straight
// edge from the tall inner slice to the far sliver would cut straight
// across ABOVE the plateau, bulging the fin instead of stepping down to
// it.  Tracing the exact profile as a polygon avoids that entirely.
//
// Profile points (r, height): inner face embedded FIN_EMBED into the
// standoff stem at height 0 and again at the full tall height (a
// vertical wall, same non-manifold fix as rev 5 -- see FIN_EMBED);
// diagonal in-taper to the plateau at (FIN_INNER_R + FIN_TAPER_IN,
// FIN_RIDGE_H); flat plateau to (len - FIN_TAPER_OUT, FIN_RIDGE_H);
// diagonal out-taper to the sliver at (len, FIN_OUTER_SLIVER); down to
// (len, 0) -- polygon() closes the loop back along height = 0 (flush
// with the flange/collar top surface).
//
// Local-to-world placement: the polygon lives in local XY (X = r,
// Y = height); linear_extrude(FIN_W, center = true) adds local Z as
// the fin's WIDTH.  rotate([90,0,0]) then sends local Y (height) ->
// world-frame Z and local Z (width) -> world-frame Y, leaving local X
// (r) untouched; rotate([0,0,azimuth]) then spins that local X (r) and
// Y (width) plane to point along the fin's actual azimuth; finally
// translate() places the whole thing at the standoff centre, with a
// Z_FLANGE_TOP offset (the polygon's own height = 0 means "flush with
// the flange/collar top surface", not world Z = 0).
module standoff_fin(azimuth, len) {
    translate([INNER_DX/2, INNER_Y, Z_FLANGE_TOP])
        rotate([0, 0, azimuth])
            rotate([90, 0, 0])
                linear_extrude(height = FIN_W, center = true)
                    polygon(points = [
                        [FIN_INNER_R - FIN_EMBED, 0],
                        [FIN_INNER_R - FIN_EMBED, FIN_TALL_H],
                        [FIN_INNER_R + FIN_TAPER_IN, FIN_RIDGE_H],
                        [len - FIN_TAPER_OUT, FIN_RIDGE_H],
                        [len, FIN_OUTER_SLIVER],
                        [len, 0],
                    ]);
}

// corner_standoff_fins_pos() (rev 5, profile rebuilt rev 6): all 3
// fins for the canonical (+X,+Y) corner standoff, from FINS.  Called
// from corner_unit_pos() so four_corners() mirrors the whole set to
// the other 3 corners automatically -- see the [Standoff fins] header
// comment for why the mirrored azimuths/clearances still hold at every
// corner.
module corner_standoff_fins_pos() {
    for (f = FINS)
        standoff_fin(f[0], f[1]);
}

// corner_collar_pos() (rev 3, pad Z band updated rev 4): hull() of
// (a) a flat pad spanning COLLAR_PAD_Z0..COLLAR_PAD_Z1 -- rev 4: the
// FULL flange thickness + rail band (-38.44..-22.49, flush with the
// flange TOP plane, closing the ledge rev 3 left at Z_FLANGE_BOT) --
// and (b) the barrel's FULL root circumference, local Z 0..
// COLLAR_Z_MAX (no Y-band clip, unlike the old corner_fin() -- this is
// deliberate: wrapping the WHOLE circumference, fore and aft faces
// included, is what eliminates the reentrant notch, not just adding a
// fin's worth of material on one side).  Uses the SAME
// translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0]) frame as the barrel
// itself, so the collar is always concentric with it regardless of any
// future SOCK_ROOT / SOCKET_ANGLE retune.
module corner_collar_pos() {
    hull() {
        translate([(COLLAR_PAD_X0 + COLLAR_PAD_X1)/2, SOCK_ROOT_Y, COLLAR_PAD_Z0])
            rrect(COLLAR_PAD_X1 - COLLAR_PAD_X0, 2*COLLAR_PAD_Y_HALF,
                  COLLAR_PAD_Z1 - COLLAR_PAD_Z0, COLLAR_PAD_R);
        translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
            cylinder(d = SOCKET_OD, h = COLLAR_Z_MAX);
    }
}

// corner_wing_pos() (rev 4): replaces the rev 2/3 flat-fin wing with a
// WING_ARC-degree azimuthal wrap, WING_T mm proud of the barrel,
// centred on local +X (180 deg opposite the pinch slot on local -X --
// see the CLAMP SAFETY note by WING_ARC above), running
// WING_SOCK_FRAC of SOCKET_L from the root.  Two pieces:
//   1. Root-end fillet -- hull()s a COLLAR_Z_MAX-long, arc-clipped
//      slice of the wrap directly against the collar's OWN pad box.
//      This is a strict SUBSET of the collar's own hull (same pad,
//      and the arc-clipped slice is itself a subset of the collar's
//      full-circumference barrel-root slice) -- so it can never
//      introduce a deeper/wider point than the collar already has
//      (relevant to the rope-hole depth check, see rope_cuts()), while
//      still guaranteeing an explicit, provable fuse with zero gap at
//      the root -- the "no step" requirement from the addendum.
//   2. Main wrap body -- straight WING_T-proud wedge for most of its
//      length, hull-tapered down to the bare barrel OD over the last
//      WING_TAPER mm at the mouth end (author's choice, see header
//      DEVIATIONS).
module corner_wing_pos() {
    wing_len = SOCKET_L * WING_SOCK_FRAC;
    wing_d   = SOCKET_OD + 2*WING_T;

    // 1. Root-end fillet -- explicit hull to the collar's pad box.
    hull() {
        translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
            intersection() {
                cylinder(d = wing_d, h = COLLAR_Z_MAX);
                angular_wedge(0, WING_ARC, wing_d + 20);
            }
        translate([COLLAR_PAD_X0, SOCK_ROOT_Y - COLLAR_PAD_Y_HALF, COLLAR_PAD_Z0])
            cube([COLLAR_PAD_X1 - COLLAR_PAD_X0, 2*COLLAR_PAD_Y_HALF,
                  COLLAR_PAD_Z1 - COLLAR_PAD_Z0]);
    }

    // 2. Main wrap body, arc-clipped, tapered at the mouth end.
    translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
        intersection() {
            union() {
                cylinder(d = wing_d, h = max(wing_len - WING_TAPER, e));
                hull() {
                    translate([0, 0, wing_len - WING_TAPER])
                        cylinder(d = wing_d, h = e);
                    translate([0, 0, wing_len])
                        cylinder(d = SOCKET_OD, h = e);
                }
            }
            angular_wedge(0, WING_ARC, wing_d + 20);
        }
}

// corner_leg_rib_pos() (rev 10): the leg rib -- a LEG_RIB_ARC-degree
// azimuthal wrap standing LEG_RIB_T proud of the barrel at local azimuth
// LEG_RIB_AZ, running LEG_RIB_FRAC of SOCKET_L from the root and
// hull-tapered back to the bare OD over the last LEG_RIB_TAPER mm.
//
// Structurally this is the last link in the corner-bolt load path:
// standoff -> fin 2 -> root collar -> THIS -> down the barrel.  See the
// [Root collar] LEG RIB block for why the fin itself could not simply be
// lengthened to do this job, and why azimuth 90 is the only gap the
// wing and the ear lugs leave open.
//
// Construction is deliberately identical to corner_wing_pos()'s main
// body -- same cylinder-intersect-angular_wedge technique, same
// hull-taper at the far end, same local frame -- so the two features
// behave the same way under any future SOCKET_OD / SOCKET_ANGLE /
// SOCKET_L retune, rather than being two different idioms doing the same
// thing.  No root-end fillet is needed here (unlike the wing's): the
// collar already wraps the barrel's FULL circumference to local
// z = COLLAR_Z_MAX, so this rib's own root is buried inside it.
module corner_leg_rib_pos() {
    rib_len = SOCKET_L * LEG_RIB_FRAC;
    rib_d   = SOCKET_OD + 2*LEG_RIB_T;

    translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
        intersection() {
            union() {
                cylinder(d = rib_d, h = max(rib_len - LEG_RIB_TAPER, e));
                hull() {
                    translate([0, 0, rib_len - LEG_RIB_TAPER])
                        cylinder(d = rib_d, h = e);
                    translate([0, 0, rib_len])
                        cylinder(d = SOCKET_OD, h = e);
                }
            }
            angular_wedge(LEG_RIB_AZ, LEG_RIB_ARC, rib_d + 20);
        }
}

// corner_cove_pos() (rev 8): all the collar-side cove geometry for the
// canonical (+X,+Y) corner -- the straight run (X COVE_ARC_X0..
// COVE_ARC_X1 at Y = COVE_WALL_Y), both R12 corner-arc wraps at
// (COVE_ARC_X0, COVE_ARC_Y) and (COVE_ARC_X1, COVE_ARC_Y), and the
// taper-to-rail bridge on the COVE_ARC_X0 side.  See header rev 8 note
// for the overall picture and the keep-out interaction; see DEVIATIONS
// for what's locked vs. this author's judgment calls.
module corner_cove_pos() {
    // 1. Straight run -- small X overlap into both corner arcs (same
    // "avoid exact tangency" reasoning as COVE_OVERLAP, applied here to
    // the cove's OWN internal seams rather than its edges against pre-
    // existing material).
    cove_wedge_yconst(COVE_ARC_X0 - COVE_OVERLAP, COVE_ARC_X1 + COVE_OVERLAP,
                       COVE_WALL_Y, COLLAR_COVE_R);

    // 2. (COVE_ARC_X1, COVE_ARC_Y) corner -- full 90 deg sweep, world
    // theta 270->360.  No taper needed: this corner moves AWAY from the
    // keep-out as it turns toward the outboard (X = COLLAR_PAD_X1) side,
    // which per the addendum "isn't part of the complaint" -- it just
    // stops cleanly at the 90 deg mark instead of continuing onto that
    // other wall (satisfies the "simple clip to nothing" guidance by
    // simply not sweeping further).
    translate([COVE_ARC_X1, COVE_ARC_Y, 0])
        rotate([0, 0, 270])
            rotate_extrude(angle = 90)
                translate([COLLAR_PAD_R, Z_FLANGE_BOT])
                    cove_profile(COLLAR_COVE_R);

    // 3. (COVE_ARC_X0, COVE_ARC_Y) corner -- full COLLAR_COVE_R only for
    // the SAFE portion of the sweep, world theta COVE_THETA_SAFE..270
    // (270 matches the straight run's own end -- verified: at local
    // angle 90 the profile's radial direction is straight -Y, landing
    // at world (COVE_ARC_X0, COVE_ARC_Y - radius), exactly the straight
    // run's own X = COVE_ARC_X0 cross-section).
    translate([COVE_ARC_X0, COVE_ARC_Y, 0])
        rotate([0, 0, COVE_THETA_SAFE])
            rotate_extrude(angle = 270 - COVE_THETA_SAFE)
                translate([COLLAR_PAD_R, Z_FLANGE_BOT])
                    cove_profile(COLLAR_COVE_R);

    // 4. Taper bridge, COLLAR_COVE_R -> RAIL_COVE_R, from the safe
    // sweep's own start (world theta COVE_THETA_SAFE) down toward the
    // rail (world theta 180 = world position (RAIL_X0, COVE_ARC_Y) --
    // confirms the two features share a boundary point: at theta=180
    // the arc's own R12 wall-radius point is exactly (COVE_ARC_X0 -
    // COLLAR_PAD_R, COVE_ARC_Y) = (RAIL_X0, COVE_ARC_Y)).  PRAGMATIC
    // hull() taper (not a literal continuously-shrinking sweep) between
    // a thin slice of the safe sweep's own start and a thin slice of
    // the rail cove's own end -- see header rev 8 note for why a single
    // hull() only approximates a linear radius taper, and why that's an
    // accepted trade-off here.  SAFETY NET: this whole assembly sits
    // inside landing_gear_structure_pos()'s keepout_clip() (see that
    // module), so any imprecision in this taper cannot invade the
    // battery zone regardless.
    hull() {
        translate([COVE_ARC_X0, COVE_ARC_Y, 0])
            rotate([0, 0, COVE_THETA_SAFE])
                rotate_extrude(angle = 3)
                    translate([COLLAR_PAD_R, Z_FLANGE_BOT])
                        cove_profile(COLLAR_COVE_R);
        cove_wedge_xconst(COVE_ARC_Y - 3, COVE_ARC_Y, RAIL_X0, RAIL_COVE_R);
    }
}

// rail_profile() (rev 6): 2D cross-section of the rail, constant along
// its whole length -- a rectangle (RAIL_X0..RAIL_X1 wide,
// RAIL_Z0..RAIL_Z1 tall) with ONLY its two OUTER (outboard, X =
// RAIL_X1) corners rounded to RAIL_EDGE_R.  Same "hull sharp corner(s)
// + inset circle(s)" technique rrect() uses for all 4 corners, here
// applied to just 2 -- the two INNER (X = RAIL_X0) corners stay sharp
// (buried against the corner lobe/collar, never exposed, no cosmetic
// reason to round them).
module rail_profile() {
    hull() {
        translate([RAIL_X0, RAIL_Z0]) square([e, e]);
        translate([RAIL_X0, RAIL_Z1]) square([e, e]);
        translate([RAIL_X1 - RAIL_EDGE_R, RAIL_Z0 + RAIL_EDGE_R])
            circle(r = RAIL_EDGE_R);
        translate([RAIL_X1 - RAIL_EDGE_R, RAIL_Z1 - RAIL_EDGE_R])
            circle(r = RAIL_EDGE_R);
    }
}

// side_rail_pos() (rev 2, item B; rev 6: outer edges rounded): the
// continuous side rail for ONE side, canonical +X.  Placed with
// two_sides() (X-mirror only -- it already spans both +Y and -Y, front
// and back, in one profile).  rev 6 swaps the old plain cube() for
// rail_profile() linear_extrude()d along the rail's length, so the two
// outer long edges (where they'd otherwise be visually exposed, sharp
// 90 deg edges) get the cosmetic R3 rounding.  Placement mirrors
// standoff_fin()'s profile technique: the 2D profile's own two axes
// already carry true world X and world Z values directly (RAIL_X0/X1,
// RAIL_Z0/Z1), so rotate([90,0,0]) alone (converting the extrude's own
// length axis into world Y) gets X and Z right for free; only Y needs
// an explicit translate, shifting the extrude's 0..rail_len range to
// the rail's actual Y span (verified by hand: shifting by the span's
// forward end lands both ends exactly).
// rev 9: the rail's Y span is now asymmetric -- RAIL_Y_FWD/RAIL_Y_AFT
// replace the old symmetric RAIL_Y0/Y1 +/- RAIL_TAB_OVERSHOOT, so the
// rail runs on under the new aft extension instead of stopping 30 mm
// short of it.  The placement algebra is unchanged in kind (the extrude
// still runs 0..rail_len and is shifted so its far end lands on
// RAIL_Y_FWD); only the two end values moved.
module side_rail_pos() {
    rail_len = RAIL_Y_FWD - RAIL_Y_AFT;
    translate([0, RAIL_Y_FWD, 0])
        rotate([90, 0, 0])
            linear_extrude(height = rail_len)
                rail_profile();
}

// side_spine_pos() (rev 9): ONE longitudinal top-face rib, canonical +X.
// Placed with two_sides() (X-mirror only -- it already spans the whole
// Y run, front sockets to aft extension, in one profile), exactly like
// side_rail_pos() it sits directly above.  See [Top spines] for why the
// rib lives at X 58..64 and not on the bolt line the user first picked.
//
// Built as a 2D side-profile polygon (Y position on the polygon's local
// X, height-above-Z_FLANGE_TOP on its local Y) linear_extrude()d
// SPINE_W wide -- the same technique standoff_fin() uses, for the same
// reason: the aft end is square (it runs straight into the cross rib)
// while the forward end tapers, and tracing that profile directly is
// simpler and more exact than hulling cross-sections.
//
// Local-to-world placement, verified by hand: rotate([90,0,90]) is
// Rz(90)*Rx(90), which sends local (u,v,w) -> (w, u, v).  So the
// polygon's own X (u) becomes world Y, its own Y (v) becomes height
// above the translate's Z, and the extrude axis (w) becomes world X
// measured out from SPINE_X0 -- i.e. the profile's two axes carry true
// world Y and true height directly, and the extrude carries thickness.
module side_spine_pos() {
    translate([SPINE_X0, 0, Z_FLANGE_TOP])
        rotate([90, 0, 90])
            linear_extrude(height = SPINE_W)
                polygon(points = [
                    [SPINE_Y_AFT, 0],
                    [SPINE_Y_AFT, SPINE_H],
                    [SPINE_Y_FWD - SPINE_TAPER, SPINE_H],
                    [SPINE_Y_FWD, SPINE_TIP_H],
                    [SPINE_Y_FWD, 0],
                ]);
}

// aft_cross_rib_pos() (rev 9): the transverse rib closing the aft end.
// NOT placed with two_sides() -- it is a single member spanning the full
// width, so it is called once, directly.  Keeping the aft sockets at
// Y = -94 (user's call) leaves the extension cantilevered ~36 mm past
// them; this rib ties the two side spines together across that free end
// so the extension is a closed U-frame rather than two independent
// tongues that can flap out of plane.
// X span stops PLAT_R short of the plate edge so it never runs out into
// the corner rounding; it still overlaps both spines (X 58..64) with
// 1.7 mm to spare at RIB_X_HALF = 65.7.
// The (0,-107) lightening hex is deliberately placed to stop 5.29 mm
// short of RIB_Y1 -- this rib must sit on solid flange, not bridge over
// a hole.  See CUTOUTS.
module aft_cross_rib_pos() {
    translate([-RIB_X_HALF, RIB_Y0, Z_FLANGE_TOP])
        cube([2*RIB_X_HALF, RIB_W, SPINE_H]);
}

// top_spines() (rev 9): all above-flange stiffening in one place.
// Deliberately NOT wrapped in keepout_clip(): every bit of it lives at
// Z >= Z_FLANGE_TOP, and keepout_clip() only restricts material BELOW
// Z_FLANGE_BOT, so the clip would be a no-op here.  (Stated rather than
// left implicit, because every other positive-geometry module in this
// file does go through the clip -- this is the one exception and it is
// intentional.)
module top_spines() {
    two_sides() side_spine_pos();
    aft_cross_rib_pos();
    rope_bosses_pos();
}

// rope_bosses_pos() (rev 10): four full-height eyelets around the rope
// holes -- THE fix for the thin section the user circled.  Each is a
// plain cylinder from the flange underside up to the spines' own top
// plane, coned in over the last ROPE_BOSS_TAPER mm; rope_cuts() then
// drills the d 6 hole straight through it (that cut already ran to
// SPINE_Z1 as of rev 9, so it needs no change here -- verified, not
// assumed).
//
// It solves two separate problems with one feature:
//   1. Wall around the hole goes 2.7 -> 5.0 mm.  The 2.7 came from the
//      hole's outer edge at X 68 against the plate edge at X 70.7, and
//      has been that thin since rev 1.
//   2. The boss spans X 57..73, WIDER than the spine's X 58..64, so it
//      bridges the 2 mm notch the hole cuts in the spine (rev 9's
//      accepted trade, now retired) and restores a continuous rib.
// Not clipped by keepout_clip(): it starts at Z_FLANGE_BOT and goes UP,
// and the clip only restricts material below that plane -- same
// reasoning as the spines it is grouped with.
// The taper matters for printing, not looks: without it the boss ends in
// a flat d 16 disc facing the bed in the flipped orientation, i.e. a
// support island.  Coned to d 11 it still leaves a 2.5 mm wall at the
// very top.
// Interference, checked rather than assumed: standoff fin 1 passes 6.17
// mm from the hole centre (the figure [Standoff fins] has tracked since
// rev 6), so the fin's near edge at 4.17 mm sits INSIDE the boss radius
// and the two simply merge -- both are positive material, and the fin
// fusing into the eyelet is a load path, not a defect.  The fin/hole
// clearance itself is untouched: the fin edge is still 1.17 mm off the
// d 6 bore.
module rope_bosses_pos() {
    h_full = SPINE_Z1 - Z_FLANGE_BOT;
    for (rh = ROPE_HOLES)
        translate([rh[0], rh[1], Z_FLANGE_BOT]) {
            cylinder(r = ROPE_BOSS_R, h = h_full - ROPE_BOSS_TAPER);
            translate([0, 0, h_full - ROPE_BOSS_TAPER])
                cylinder(r1 = ROPE_BOSS_R, r2 = ROPE_BOSS_R - 2.5,
                         h = ROPE_BOSS_TAPER);
        }
}

// rail_cove_pos() (rev 8): the rail's own long straight cove, full Y
// run OUTSIDE the collar corner zones (Y from -COVE_ARC_Y to
// +COVE_ARC_Y -- the region between the two mirrored corners' own
// taper-bridge junctions at Y = +/-COVE_ARC_Y).  Placed with
// two_sides() alongside side_rail_pos() (see
// landing_gear_structure_pos()), NOT four_corners() -- this is one
// continuous run shared by both front and back sockets on its side,
// same reasoning as side_rail_pos() itself.  Slightly overlaps (in Y)
// with each corner's own taper-bridge end slice (corner_cove_pos()
// item 4) -- harmless, both pieces are additive and agree exactly
// where they overlap (same cove_wedge_xconst() call, same numbers).
// rev 9: aft end extended from -COVE_ARC_Y all the way to RAIL_Y_AFT so
// the cove follows the rail out under the new extension -- otherwise the
// lengthened rail would meet the flange in a bare 90 deg inside corner
// for its last ~44 mm, reintroducing exactly what rev 8 removed.  Still
// correct through the aft corner block: the collar pad shares
// COLLAR_PAD_X0 = RAIL_X0, so it is the same wall at the same X, and the
// collar's own R14 cove is on a different wall (the pad's inboard-Y face
// at COVE_WALL_Y).  Forward end is unchanged.
module rail_cove_pos() {
    cove_wedge_xconst(RAIL_Y_AFT, COVE_ARC_Y, RAIL_X0, RAIL_COVE_R);
}

module corner_unit_neg() {
    // Blind bore -- FLOOR_T left solid at the root end (tube stop).
    translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
        translate([0, 0, FLOOR_T])
            cylinder(d = SOCKET_BORE_D, h = SOCKET_L - FLOOR_T + e);

    // Full-length pinch SLOT (rev 2 (cont.), replaces the set-screw
    // holes) -- thin in local Y (SLOT_W, the ear-bolt clamping
    // direction -- see the SLOT-DIRECTION MATH note in the derived
    // section), radial in local -X from the axis out past the ear
    // bosses (SLOT_REACH), full length FLOOR_T..SOCKET_L.  Mirrors the
    // reference part's slot cube with X and Y swapped (its slot is
    // thin in local X, radial in local +Y).
    translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
        translate([-SLOT_REACH, -SLOT_W/2, FLOOR_T])
            cube([SLOT_REACH, SLOT_W, SOCKET_L - FLOOR_T + e]);

    // Ear pinch-bolt holes, axis along local Y (= world Y -- a
    // cardinal horizontal axis regardless of SOCKET_ANGLE).  rev 7: X
    // centre follows the lug out to -(SOCKET_OD/2 + EAR_STANDOFF)
    // (was -SOCKET_OD/2); the hole/pilot lengths and Y start offsets
    // reference the lug width parametrically, so they span it
    // automatically.  rev 9: EAR_BOSS_D renamed EAR_LUG_W (same value,
    // so these cuts are numerically identical to rev 7/8), and the
    // insert pilot moved to the opposite face -- see below.
    translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
        for (ez = EAR_Z_POS) {
            // Through clearance hole, full ear width, both lobes --
            // symmetric about the slot plane, needs no front/back
            // handling.
            translate([-(SOCKET_OD/2 + EAR_STANDOFF), -(EAR_LUG_W/2 + 2), ez])
                rotate([-90, 0, 0])
                    cylinder(d = EAR_HOLE_D, h = EAR_LUG_W + 4);
            // Heat-set insert pilot.  rev 9: enters from the local -Y
            // ear face (was local +Y in rev 2-8).  User: "make m3
            // insert on the inside of the legs to improve access."
            // WHAT THIS ACTUALLY BUYS: the insert is a one-time bench
            // press-fit, so putting it on the awkward inboard face
            // costs nothing; in exchange the M3 bolt is now driven from
            // the OUTBOARD face, where a driver can reach it with the
            // gear assembled.  Rev 2-8 had that backwards.
            // PROOF this is correct for all 4 corners, not just this
            // canonical one (the rev 2 (cont.) argument, re-run with
            // the sign flipped): local Y = world Y 1:1 for this corner
            // (rotation is about world Y, so Y is invariant), and local
            // -Y IS "toward the platform centre" for a FRONT corner
            // (root Y = +94).  four_corners()'s mirror([0,1,0]), used
            // to build the BACK corners, mirrors the ENTIRE
            // already-placed canonical unit -- including this pilot cut
            // -- across world Y = 0, flipping every point's world-Y
            // sign.  So on a back corner (root Y = -94) the same local
            // -Y construction ends up opening toward world +Y, which is
            // AGAIN "toward centre" there.  VERIFIED: the mirror alone
            // gets the front/back asymmetry right; no per-corner
            // parametrization needed.  (mirror([1,0,0]), used for the
            // left corners, never touches Y, so it can't disturb this.)
            // Depth margin is unaffected by the flip -- the lobe is
            // symmetric about the slot plane, so it is the same 6.25 mm
            // lobe vs 6.0 mm pilot either way (see EAR_INSERT_DEPTH).
            translate([-(SOCKET_OD/2 + EAR_STANDOFF), -(EAR_LUG_W/2 + e), ez])
                rotate([-90, 0, 0])
                    cylinder(d = EAR_INSERT_D, h = EAR_INSERT_DEPTH + e);
        }
}

module landing_gear_sockets_pos() { four_corners() corner_unit_pos(); }
module landing_gear_sockets_neg() { four_corners() corner_unit_neg(); }

// landing_gear_structure_pos() (rev 2, item A): ALL new landing-gear
// positive geometry -- both side rails, the rail cove, and all four
// sockets/wings/clamp ear bosses/corner coves -- intersected with
// keepout_clip() here, once, so the battery keep-out guarantee applies
// globally.  rev 8: this is also the SAFETY NET for corner_cove_pos()'s
// taper-to-rail bridge (see that module) -- confirmed both
// rail_cove_pos() and corner_cove_pos() (via landing_gear_sockets_pos())
// are unioned INSIDE this intersection, before keepout_clip() is
// applied, not after.  See header DEVIATIONS.
module landing_gear_structure_pos() {
    intersection() {
        union() {
            two_sides() side_rail_pos();
            two_sides() rail_cove_pos();
            landing_gear_sockets_pos();
        }
        keepout_clip();
    }
}

module ghost_tube_unit() {
    translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
        translate([0, 0, FLOOR_T])
            cylinder(d = SOCKET_BORE_D - 0.4, h = REF_TUBE_LEN);
}


// =====================================================================
// PLATFORM  (base cradle additive geometry, carried over verbatim)
// =====================================================================
module base_flange_and_standoffs() {
    // Main flange with rounded corners.  rev 9: ASYMMETRIC IN Y -- the
    // aft edge moved out to PLAT_Y_AFT to carry the battery in its new
    // aft position, the forward edge did not move.  rrect() centres on
    // the origin, so it is placed at the span's own midpoint
    // (-15.75 with the locked numbers) rather than at Y = 0.
    // The 8-bolt pattern, hex cutouts, rope holes and branding are all
    // still laid out about Y = 0 and are unaffected; only the plate
    // outline and the strap slots moved.
    translate([0, (PLAT_Y_FWD + PLAT_Y_AFT)/2, Z_FLANGE_BOT])
        rrect(PLAT_W, PLAT_Y_FWD - PLAT_Y_AFT, FLANGE_T, PLAT_R);
    // Organic lobes at each corner bolt (front + back)
    for (p = END_BOLT_POSITIONS)
        translate([p[0], p[1], Z_FLANGE_BOT])
            cylinder(r = END_LOBE_R, h = FLANGE_T);
    // 8 standoffs + base fillets.
    for (p = BOLT_POSITIONS) {
        translate([p[0], p[1], Z_FLANGE_TOP])
            cylinder(d = STANDOFF_D, h = STANDOFF_H);
        translate([p[0], p[1], Z_FLANGE_TOP])
            cylinder(d1 = STANDOFF_D + 8, d2 = STANDOFF_D,
                     h = min(6, STANDOFF_H));
    }
}

// Bolt holes + counterbores -- rev 2: back to the SAME simple, single-
// depth cut as battery_cradle.scad for all 8 positions.  Rev 1's root
// pad buried the 4 corner bolts and needed an extended cut; the pad is
// gone in rev 2 and the keep-out rule (item A) guarantees |X| < 55 is
// always clear below the flange, and the corner bolts sit at X = 51.5
// -- so nothing sits below them any more.  See header HARDWARE note.
module bolt_cuts() {
    for (p = BOLT_POSITIONS)
        translate([p[0], p[1], Z_FLANGE_BOT - e]) {
            cylinder(d = BOLT_D,  h = STANDOFF_H + FLANGE_T + 2*e);
            cylinder(d = CBORE_D, h = CBORE_H + e);
        }
}

// Strap slots -- STRAP_X (52.1) stays clear of the rail (RAIL_X0 = 58)
// so this is a no-op safety margin, not a functional necessity, but
// extended down through RAIL_T anyway (cheap, and matches rope_cuts()).
module strap_cuts() {
    GUSSET_Z_BOT = RAIL_Z0;   // rail is the deepest any new material reaches
    for (sp = SLOT_POSITIONS)
        translate([sp[0] - STRAP_H/2, sp[1] - STRAP_W/2, GUSSET_Z_BOT - e])
            cube([STRAP_H, STRAP_W, (Z_FLANGE_BOT + FLANGE_T) - GUSSET_Z_BOT + 2*e]);
}

// rev 2: rope holes at (+/-65, +/-85) are under the continuous side
// rail (RAIL_X0..RAIL_X1 = 58..70.7 spans X = 65).  rev 3: the root
// collar's hull() reaches material well past the rail's own RAIL_Z0
// at that XY (see COLLAR_Z_DEEPEST derivation) -- so the cut floor is
// now COLLAR_Z_DEEPEST, not RAIL_Z0.  (Strap slots at STRAP_X = 52.1
// need no equivalent change: the collar provably never reaches
// X < RAIL_X0 = 58, since both the pad and the barrel-root slice
// individually have X >= 58, and a convex combination of two numbers
// >= 58 is itself >= 58 -- see strap_cuts().)
// rev 4: re-checked after adding the WING wrap.  The wing's root
// fillet is a strict subset of the collar's own hull (same pad, and
// an arc-clipped subset of the collar's barrel-root slice), so it
// cannot introduce a deeper point than COLLAR_Z_DEEPEST already
// covers.  The wing's main body (local x in [0, wing_d/2], local z in
// [0, wing_len]) has world X = SOCK_ROOT_X - cos(SOCKET_ANGLE)*local_x
// + sin(SOCKET_ANGLE)*local_z, minimised at local_z = 0, local_x max
// -- roughly X = 69 with current params -- so it never reaches the
// rope-hole X = 65 at all.  COLLAR_Z_DEEPEST remains sufficient; no
// change to the cut depth needed for rev 4.  See header DEVIATIONS.
// rev 9: the cut TOP moved as well as staying at the same floor.  The
// new side spines run X 58..64 and the rope holes at X = +/-65 span
// X 62..68, so each hole overlaps its spine by 2 mm -- a rib at
// Z_FLANGE_TOP..SPINE_Z1 would roof the hole if the cut still stopped at
// the flange top.  Cutting through to SPINE_Z1 keeps all four holes
// open.  Consequence, accepted and NOT a defect (see [Top spines]): the
// spine is locally notched from 6 mm to 4 mm of width at Y = +/-85.
// Both notches sit directly over a root collar, the stiffest part of the
// plate.  Expect a short unsupported bridge at the top of each of these
// holes when printing flipped -- see PRINT.
module rope_cuts() {
    GUSSET_Z_BOT = COLLAR_Z_DEEPEST;
    for (rh = ROPE_HOLES)
        translate([rh[0], rh[1], GUSSET_Z_BOT - e])
            cylinder(d = ROPE_HOLE_D,
                     h = SPINE_Z1 - GUSSET_Z_BOT + 2*e);
}

module brand_cut() {
    // Mirror X so it reads correctly viewed from the bottom face
    // (which faces UP once the part is flipped for printing).
    translate([BRAND_POS[0], BRAND_POS[1], Z_FLANGE_BOT - e])
        linear_extrude(height = BRAND_DEPTH + e)
            mirror([1, 0, 0])
                text(BRAND_TEXT, size = BRAND_SIZE, font = BRAND_FONT,
                     halign = "center", valign = "center");
}

module platform() {
    difference() {
        union() {
            base_flange_and_standoffs();
            landing_gear_structure_pos();
            top_spines();          // rev 9 -- see that module for why it
                                    // is outside the keepout clip
        }
        lattice_cutouts();
        bolt_cuts();
        strap_cuts();
        rope_cuts();
        landing_gear_sockets_neg();
        brand_cut();
    }
}


// =====================================================================
// PREVIEW
// =====================================================================
module preview() {
    // Drone plate (context)
    color("#3a3a3a")
        translate([-200, -200, 0])
            cube([400, 400, PLATE_T]);
    // Wire cover stand-in (100 mm dia x 7/16" = 11.11 mm drop)
    color("#555555")
        translate([0, 0, -11.11])
            cylinder(d = 100, h = 11.11);
    // Battery in its rev 9 AFT position (context).  Drawn because the
    // whole point of this rev is where this box sits: it hangs below the
    // flange, centred at Y = BAT_Y_SHIFT, and the aft plate edge
    // (PLAT_Y_AFT) exists purely to stay under its aft face.  Eyeball
    // this against the two strap slots -- they should straddle it evenly.
    color([0.2, 0.3, 0.8, 0.25])
        translate([-BAT_W/2, BAT_Y_SHIFT - BAT_L/2, Z_FLANGE_BOT - BAT_H])
            cube([BAT_W, BAT_L, BAT_H]);
    // Platform + sockets
    color("#f2a620") platform();
    // Ghost strut tubes in all four sockets
    if (SHOW_REF_TUBES)
        color([0.6, 0.6, 0.6, 0.4])
            four_corners() ghost_tube_unit();
}


// =====================================================================
if (PART == "main") platform();
else                 preview();
