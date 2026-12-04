// =====================================================================
// ARRIS M900  -  Battery Cradle + Landing Gear Strut Sockets  (rev 8)
// =====================================================================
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
//   varied_cutouts()/rope_cuts() regardless).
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
//         Socket roots (blind-floor end centres) at
//         [+/-88, +/-94, -33.94].  Each socket axis points DOWN and
//         OUTBOARD at SOCKET_ANGLE (60 deg) from horizontal, no Y
//         component -- mouth of the front-right socket lands at
//         [109, 94, -70.31] (locked design-memo numbers).
//
// HARDWARE  ALL fasteners brass / aluminum / nylon -- NO steel, NO
//           zinc-plated hardware anywhere (magnetometer hygiene, per
//           CLAUDE.md, applies to the whole airframe even at the
//           landing gear).
//             8x M3x35 SHCS + nylock, plate mount, ALL 8 positions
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
//
// COMPANION PARTS  20 mm OD CF strut tubes run from these sockets down
//           to landing_gear_skid_joint.scad rev 2 (STRUT_ANGLE = 60,
//           matches SOCKET_ANGLE here -- keep both in sync if either
//           angle changes).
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
//
// AuPt Industries LLC - rev 8 - 2026-07-09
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
CBORE_D       = 6.0;           // M3 socket head + slop
CBORE_H       = 2.0;           // shallow recess (base cradle rev8)
STANDOFF_H    = 22.49;         // wire-cover clearance stem (base cradle rev7)
STANDOFF_D    = 10;


/* [Platform outline - carried over verbatim] */
FLANGE_T     = 5.95;
FLANGE_EXT_X = 18;
FLANGE_EXT_Y = 18;
PLAT_R       = 5;              // outer corner rounding
END_LOBE_R   = 18;              // organic lobe around each corner bolt


/* [Cutouts - carried over verbatim, hand-placed for visual variety] */
// Each row: [ X , Y , flat_to_flat_size , rotation_deg ]
CUTOUTS = [
    [  0,    0, 42, 30],       // central large hex
    [-35,   45, 22, 30],       // upper-left medium
    [ 35,   45, 22, 30],       // upper-right medium
    [-35,  -45, 22, 30],       // lower-left medium
    [ 35,  -45, 22, 30],       // lower-right medium
    [  0,   65, 14,  0],       // small accent, upper
    [  0,  -65, 14,  0],       // small accent, lower
];


/* [Strap slots - carried over verbatim, two 7/8" nylon straps] */
STRAP_W      = 24;
STRAP_H      = 3;
STRAP_X      = 52.1;
STRAP_Y_HALF = 47.24;


/* [Rope holes - carried over verbatim] */
ROPE_HOLE_D = 6;
ROPE_HOLES = [
    [-65,  85], [ 65,  85],
    [-65, -85], [ 65, -85],
];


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
SOCKET_L       = 42;           // along the socket's own axis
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
EAR_BOSS_D = 15;                // rev 7: 12 -> 15 (boss diameter) -- "too
                                 // tight and not strong enough" per user
EAR_THICK  = 10;                // rev 7: 8 -> 10 (ear extent along the
                                 // socket axis, local Z)
EAR_STANDOFF = 4;                // rev 7 (new): boss centre moves off the
                                 // barrel surface (r = SOCKET_OD/2 = 16)
                                 // out to r = 20, along the slot azimuth
                                 // (local -X) -- longer clamp lever arm
EAR_ROOT_FILLET_D = 20;           // rev 7 (new): d = 20 disk at the barrel
                                 // surface (r = 16), hull()ed to the
                                 // relocated boss -- a plain union of the
                                 // boss at its new standoff would leave a
                                 // reentrant notch right at the root,
                                 // where bending loads from the clamped
                                 // tube enter the barrel; the hull kills
                                 // it (see corner_unit_pos())
EAR_Z_POS  = [20, 34];          // ear centres along the socket axis from
                                 // the blind (root) end
EAR_HOLE_D       = 3.6;         // M3 clearance, full through-bolt (both lobes)
EAR_INSERT_D     = 4.2;         // M3 brass heat-set insert pilot
EAR_INSERT_DEPTH = 6.0;         // pilot depth from the outer ear face --
                                 // rev 7: the slot-subtracted lobe
                                 // thickness (EAR_BOSS_D/2 - SLOT_W/2) is
                                 // now 6.25 mm, MORE than this 6.0 mm
                                 // depth -- insert stays within the lobe,
                                 // ~0.25 mm margin, no longer pokes into
                                 // the slot gap (was ~1.25 mm poke at the
                                 // old 12 mm boss dia -- see HARDWARE)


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
RAIL_Y0 = -SOCK_ROOT_Y;         // -94, matches the socket root Y
RAIL_Y1 =  SOCK_ROOT_Y;         //  94
RAIL_T  = 10;                    // rev 4: 8 -> 10, rail hangs this far
                                 // below Z_FLANGE_BOT (gusset
                                 // reinforcement per user)
RAIL_TAB_OVERSHOOT = 6;         // rail extends past +/-94 to +/-100 at
                                 // each end (rev 2 (cont.): the
                                 // SECONDARY FIN that anchored on this
                                 // tab is deleted -- tab is kept as
                                 // extra rail length/stiffness, no
                                 // longer load-pathed to anything)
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
COLLAR_PAD_X1 = 96;             // rev 4: 92 -> 96 (gusset reinforcement
                                 // per user)
COLLAR_PAD_Y_HALF = 18;         // pad spans SOCK_ROOT_Y +/-18 = 76..112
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
WING_T         = 6;              // radial standoff beyond SOCKET_OD/2
WING_ARC       = 130;            // arc width, degrees, centred on local
                                 // +X (azimuth 0) -- 180 deg opposite
                                 // the pinch slot (local -X).  CLAMP
                                 // SAFETY: ear bosses occupy roughly
                                 // azimuth 180 +/-20 deg; this wrap's
                                 // edge sits at azimuth +/-65 deg, a
                                 // ~95 deg buffer from the nearest ear
                                 // boss edge (160 - 65 = 95) -- clear of
                                 // the clamp's flex zone.
WING_SOCK_FRAC = 0.85;           // fraction of SOCKET_L, from the root,
                                 // the wrap runs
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
COLLAR_COVE_R = 10;              // quarter-round cove radius at the
                                 // block/flange junction -- LOCKED, and
                                 // (not by definition, just by the
                                 // designer's chosen numbers) exactly
                                 // equal to RAIL_T, so the cove happens
                                 // to span the full COLLAR_PAD_Z0..
                                 // Z_FLANGE_BOT step in one arc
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

SLOT_POSITIONS = [
    [-STRAP_X,  STRAP_Y_HALF], [ STRAP_X,  STRAP_Y_HALF],
    [-STRAP_X, -STRAP_Y_HALF], [ STRAP_X, -STRAP_Y_HALF],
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
RAIL_Z0 = Z_FLANGE_BOT - RAIL_T;   // rail bottom (-38.44 with rev 4's RAIL_T = 10)
RAIL_Z1 = Z_FLANGE_BOT;            // rail top = flange underside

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
SLOT_REACH = SOCKET_OD/2 + EAR_STANDOFF + EAR_BOSS_D/2 + 2;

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
module varied_cutouts() {
    for (c = CUTOUTS) {
        x = c[0]; y = c[1]; fts = c[2]; rot = c[3];
        translate([x, y, Z_FLANGE_BOT - e])
            rotate([0, 0, rot])
                cylinder(r = fts/sqrt(3), h = FLANGE_T + 2*e, $fn = 6);
    }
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

    // Pinch-clamp ear bosses (rev 2 (cont.), replaces the set-screw
    // bosses; rev 7: extended on a radial standoff with a hull() root
    // fillet) -- local -X (world up-outboard), straddling the slot cut
    // in corner_unit_neg().  Each station is a hull() of a root disk
    // (d = EAR_ROOT_FILLET_D, centred at the barrel surface, r =
    // SOCKET_OD/2) and the boss itself (d = EAR_BOSS_D, centred
    // EAR_STANDOFF further out, r = SOCKET_OD/2 + EAR_STANDOFF) -- a
    // PLAIN union of the relocated boss against the barrel would leave
    // a reentrant notch right at the root, exactly where bending loads
    // from the clamped tube enter the barrel, so it's hull()ed instead
    // (same "hull to kill a reentrant notch" principle as the rev 3
    // root collar).  Both cylinders are un-rotated (axis along local Z,
    // same as the barrel's own axis), same technique as the reference
    // part's ear bosses -- only the azimuth (local -X here, vs. the
    // reference's local +Y) and the two-cylinder hull are new.  Each
    // hull straddles local Y = 0 (the slot plane); the slot cut in
    // corner_unit_neg() splits it into the 2 lobes the ear bolt (along
    // local Y) then clamps back together.
    translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
        for (ez = EAR_Z_POS)
            hull() {
                translate([-(SOCKET_OD/2), 0, ez - EAR_THICK/2])
                    cylinder(d = EAR_ROOT_FILLET_D, h = EAR_THICK);
                translate([-(SOCKET_OD/2 + EAR_STANDOFF), 0, ez - EAR_THICK/2])
                    cylinder(d = EAR_BOSS_D, h = EAR_THICK);
            }

    // ROOT COLLAR (rev 3, pad raised flush with the flange top in
    // rev 4) -- see corner_collar_pos().
    corner_collar_pos();

    // END WING (rev 4: rebuilt as a 130 deg wrap) -- see
    // corner_wing_pos().
    corner_wing_pos();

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
// the rail's actual RAIL_Y0-RAIL_TAB_OVERSHOOT..RAIL_Y1+RAIL_TAB_OVERSHOOT
// span (verified by hand: shifting by RAIL_Y1+RAIL_TAB_OVERSHOOT lands
// both ends exactly).
module side_rail_pos() {
    rail_len = (RAIL_Y1 - RAIL_Y0) + 2*RAIL_TAB_OVERSHOOT;
    translate([0, RAIL_Y1 + RAIL_TAB_OVERSHOOT, 0])
        rotate([90, 0, 0])
            linear_extrude(height = rail_len)
                rail_profile();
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
module rail_cove_pos() {
    cove_wedge_xconst(-COVE_ARC_Y, COVE_ARC_Y, RAIL_X0, RAIL_COVE_R);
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
    // centre follows the boss out to -(SOCKET_OD/2 + EAR_STANDOFF)
    // (was -SOCKET_OD/2); the hole/pilot lengths and Y start offsets
    // already reference EAR_BOSS_D parametrically, so bumping
    // EAR_BOSS_D 12 -> 15 lengthens them to span the bigger boss
    // automatically -- only the X recentre needed an explicit edit.
    translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
        for (ez = EAR_Z_POS) {
            // Through clearance hole, full ear width, both lobes --
            // symmetric about the slot plane, needs no front/back
            // handling.
            translate([-(SOCKET_OD/2 + EAR_STANDOFF), -(EAR_BOSS_D/2 + 2), ez])
                rotate([-90, 0, 0])
                    cylinder(d = EAR_HOLE_D, h = EAR_BOSS_D + 4);
            // Heat-set insert pilot -- enters from the local +Y ear
            // face.  PROOF this is correct for all 4 corners, not just
            // this canonical one: local Y = world Y 1:1 for this
            // corner (rotation is about world Y, so Y is invariant),
            // and local +Y IS "away from the platform centre" for a
            // FRONT corner (root Y = +94).  four_corners()'s
            // mirror([0,1,0]), used to build the BACK corners, mirrors
            // the ENTIRE already-placed canonical unit -- including
            // this pilot cut -- across world Y = 0, flipping every
            // point's world-Y sign.  So on a back corner (root
            // Y = -94) the same local +Y pilot construction ends up
            // opening toward world -Y, which is AGAIN "away from
            // centre" there.  VERIFIED: the mirror alone gets the
            // front/back asymmetry right; no per-corner
            // parametrization needed.  (mirror([1,0,0]), used for the
            // left corners, never touches Y, so it can't disturb this.)
            translate([-(SOCKET_OD/2 + EAR_STANDOFF), EAR_BOSS_D/2 + e, ez])
                rotate([90, 0, 0])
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
    // Main flange with rounded corners
    translate([0, 0, Z_FLANGE_BOT])
        rrect(PLAT_W, PLAT_L, FLANGE_T, PLAT_R);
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
module rope_cuts() {
    GUSSET_Z_BOT = COLLAR_Z_DEEPEST;
    for (rh = ROPE_HOLES)
        translate([rh[0], rh[1], GUSSET_Z_BOT - e])
            cylinder(d = ROPE_HOLE_D,
                     h = (Z_FLANGE_BOT + FLANGE_T) - GUSSET_Z_BOT + 2*e);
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
        }
        varied_cutouts();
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
