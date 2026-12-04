// =====================================================================
// ARRIS M900  -  Cradle + Landing Gear + BOOM CLAMP, AERO BRACED (rev 2)
// =====================================================================
// PRINT  Modeled +Z up, PRINTED UPSIDE-DOWN (flip 180 deg in the slicer):
//        Z 0 goes on the bed, so the 8 standoff tips and the 4 tie-plate
//        top faces are the bed contact.  Supports everywhere.
//        PETG 235/80, 0.24 mm layers, 3 perimeters, 30-40 % gyroid.
//        !! rev 2 ADDS A SUPPORT ISLAND.  The aft extension's flange TOP
//        face is a downward-facing 141 x 59 mm slab 22.49 mm off the bed
//        with NO bed contact of its own under it -- the aftmost tie plate
//        only reaches Y -118 and the deck now runs to -177.5.  It will
//        build fine on the supports the part already needs, but check the
//        support preview there before you send it.
//
// COORDS  +X drone right, +Y drone forward, +Z up toward the plate.
//
// AuPt Industries LLC - rev 2 - 2026-08-01
//
// =====================================================================
// rev 2 (user request, marked up on a slicer screenshot):  ONE BOOM, THE
// AREA AROUND IT MORE CONNECTED, AND THE TRAY EXTENDED THE OTHER WAY SO
// THE PACK CAN SHIFT BACK TO BALANCE IT.
// =====================================================================
//   1. ONE CLAMP, NOT TWO.  boom_pair() is gone; boom_place() puts a single
//      clamp on the BOOM_END nose (+1 = forward, the user's choice) and
//      mirrors the whole assembly if that is flipped to -1.  The clamp,
//      pylon and bore are otherwise the rev 1 geometry, untouched.
//   2. "MORE CONNECTED" -- two separate fixes, because there were two
//      separate problems:
//      a. THE NOSE WAS NARROWER THAN IT LOOKED.  rev 1 hulled the core
//         rrect straight to the tip rect, and the core rrect is only
//         PLAT_W wide out to Y 92.5 -- PLAT_R 10 rounds its own corner off
//         from there.  So the deck was already down to X 60.75 by Y 102.5,
//         BEFORE the nose taper even started, and it kept shrinking:
//         58.1 at Y 114, 48.3 at Y 128.  That is the tongue the user drew
//         a wedge over.  rev 2 adds a THIRD hull generator, a full-width
//         rect 2*FORE_FULL_L2 long, which holds +/-70.7 out to Y 104 --
//         past the corner blocks (collar pads span Y 80..108) -- so the
//         nose now leaves the corners at full width and only then tapers,
//         to +/-58 (was 34) at the 132.5 tip.  Measured deck edge:
//         70.7 at 104, 66.8 at 112, 63.5 at 116, 60.3 at 120, 54.0 at 128.
//      b. THE CLAMP HAD NO LOAD PATH TO THE LEGS.  Everything it carried
//         went out through 5.95 mm of flange skin.  rev 2 adds BOOM_STAYS:
//         two ribs on the tray underside, 5 wide x 9 deep, from the pylon
//         flank [13, 120] to [61.5, 94] -- the rail / collar-pad inboard
//         face, directly over each socket root.  Read the keep-out note on
//         BOOM_STAYS before changing BAT_SHIFT: these ribs are only legal
//         because the pack moved aft.
//   3. AFT EXTENSION.  AFT_EXT 30 -> 75, tip at Y -177.5, built with the
//      same three-generator hull so +/-70.7 is held out to Y -128 (that is
//      what backs the relocated aft strap slot) before tapering to +/-46.
//      The aft SIDE RAILS run on to Y -126 with one extra spar window, so
//      the aft strap pulls on a 10 mm spar and not on bare skin.
//   4. STRAPS RE-SITED, +/-47.24 -> [+33, -123].  This one is not cosmetic
//      -- see the arithmetic on STRAP_Y.  A strap crosses the tray TOP, so
//      its slot centre has to clear the middle-standoff cone (Y -19..19)
//      and the corner-standoff cone (75.49..93.49) by 12 mm.  The obvious
//      "just move both back 45" lands one slot inside each.  [+33, -123]
//      is symmetric about the SHIFTED pack centre (Y -45) at +/-78, grips
//      30 mm inboard of each pack end, and is a much wider stance than
//      rev 1's 94.5 mm.
//
// VERIFIED ON THE EXPORTED STL (rev 2, measured, not estimated):
//   volume  473,100 mm3 = 473.1 cm3.
//             vs boom rev 1                454.4  ->  +18.7 (+4.1 %)
//             vs the PRE-AERO rev 8 original 440.3 ->   +7.4 %
//           That +18.7 buys 45 mm more tray, a full-width nose shoulder,
//           two stays and a longer aft rail, and it is NET of deleting a
//           whole clamp + pylon.  The "aero lightweight" name still does
//           not describe this part -- rev 1's warning stands.  Levers, in
//           order of effect: AFT_EXT down (~0.5 cm3/mm, but BAT_SHIFT has
//           to follow it), FORE_FULL_L2 back to 102.5 (-6, and it undoes
//           fix 2a), TIE_BUTTRESS = false (-20), bigger AFT_CUTOUTS.
//   bed     262.21 x 324.94 x 78.77 mm.  !! Y GREW 294.89 -> 324.94.
//           Deleting the aft clamp gave back 15 mm; the 45 mm of extra
//           tray then spent it and more.  The Y limit at the fore end is
//           still the barrel RIM at the mouth (147.44); at the aft end it
//           is now the tray tip (-177.49).  BOOM_CLAMP_L is still the
//           cheap lever at the fore end (0.866 mm of bed per mm of grip);
//           AFT_EXT is a 1:1 lever at the other.
//           CHECK THIS AGAINST YOUR BED BEFORE SLICING -- 325 mm in Y
//           needs a 350 x 320-class machine and leaves no brim margin.
//   mesh    OpenSCAD/CGAL "Simple: yes".  71,900 tris, 107,818 edges at
//           multiplicity 2, 16 at multiplicity 4, ZERO boundary edges.
//           All 16 sit at |X| 74.9..85.7 / |Y| 79..108.6 / Z -41..-61 --
//           i.e. every one of them is an inherited wing<->collar pinch
//           line in a corner block (rev 1 had 14 of the same family).
//           The boom stays, the asymmetric flange plan and the aft rail
//           extension contribute NONE.
//   plan margins, measured off the flange bottom face at 0.25 mm/px:
//     fore bay outer frame  4.0 mm min (at Y 124); bay-to-stay web 6.3 mm
//     aft bay 1 to strap slot inner face  8.6 mm
//     aft bay 2 outer frame 9.9 mm min;  ribs between aft bays 7 / 6 mm
//     aft strap slot backed by the rail over its full 24 mm length
//
// =====================================================================
// Inherited header from boom rev 1 (its volume / bed / mesh figures below
// describe THAT file, and its "two clamps, symmetric tray" description is
// superseded by the rev 2 block above)
// =====================================================================
// FORKED FROM  battery_cradle_landing_gear_aero_braced.scad rev 7 (which is
// left untouched, as is its own parent battery_cradle_landing_gear_aero.scad
// rev 7).  THIS FILE = that part, plus a 3 cm tray extension at each end and
// a pair of angled 14 mm CF boom clamps.  Everything in the inherited header
// below still applies; the boom work is described in the BOOM block first.
//
// =====================================================================
// BOOM rev 1 (user request): 14 mm CF TUBE CLAMPS ON THE TRAY CENTRELINE
// =====================================================================
//   a. TRAY 3 cm LONGER AT EACH END.  PLAT_L 205 -> 265 via NOSE_EXT 30.
//      The extension is NOT a straight rectangle: base_flange_and_standoffs
//      now hulls the original 141.4 x 205 rounded rect with a narrower
//      2*NOSE_HALF_W x 265 one, so each end tapers in plan from +/-70.7 at
//      Y 102.5 to +/-NOSE_HALF_W at Y 132.5.  That is 3 cm of extra length
//      as asked, at roughly half the mass of a full-width slab, and it
//      keeps the aero silhouette.  Two lightening bays per end
//      (NOSE_CUTOUTS) take out more, leaving a centre spine for the clamp
//      and a continuous perimeter frame.
//      END SCALLOPS ARE SWITCHED OFF (END_SCALLOPS = false).  They cut
//      deepest exactly at X = 0 -- SCALLOP_SAG 14 mm of it -- which is
//      precisely the centreline material the clamp needs.  Any non-zero
//      sagitta eats it, so there is no "smaller scallop" compromise.
//   b. TWO CLAMPS, one per end, on the centreline X = 0, each gripping a
//      14 mm OD CF tube with its axis 30 deg BELOW horizontal, splaying
//      outward (fore clamp points +Y and down, aft clamp mirrors).
//      Split-C: through bore, one radial pinch slot, two ears, one M3
//      bolt per ear station.  Tube slides in axially.
//      Local frame: BOOM_ANGLE feeds rotate([-(90 + BOOM_ANGLE), 0, 0]),
//      then a -90 spin about the tube axis.  That spin is what puts the
//      EARS pointing inboard-and-down (world (0, -0.5, -0.866)) and makes
//      the PINCH BOLT HORIZONTAL along world X -- reachable with a driver
//      from the side of the aircraft rather than at some diagonal.
//   c. PLACEMENT, checked rather than eyeballed:
//        root [0, 112, -36], mouth [0, 141.4, -53.0], grip length 34
//        - battery clearance: the battery ends at Y 107.95, so the clamp
//          root at Y 112 is 4.05 mm clear of it.  See the BATTERY note.
//        - the barrel's top rises 10.39 mm above its own axis (r * sqrt(1
//          - uz^2) for a tilted cylinder, NOT r), so at the root the top
//          sits at Z -25.61: it EMBEDS 2.83 mm into the flange and leaves
//          3.12 mm of tray skin above it.  A solid merge, deliberately --
//          the clamp is not perched on a stalk.
//        - the BORE top at the root is Z -29.76, i.e. 1.32 mm below the
//          flange underside, so the tube bore never breaks through the
//          tray floor.  Nothing to seal, nothing to bridge.
//        - a short pylon (boom_pylon_pos) hulls the barrel root slice to a
//          pad let into the tray underside, filling the wedge between them.
//   !! BATTERY -- CORRECTION TO THE INHERITED rev 6 HEADER.  That note says
//      the battery "sits on the flange top" and that this is what limits
//      the tie plate inboard to X0 53.  BOTH ARE WRONG.  STANDOFF_H is only
//      22.49 mm and the battery is 69 mm tall, so it cannot sit on top --
//      it HANGS BELOW the tray.  Corroborated three ways: KEEPOUT_X 55
//      forbids material BELOW Z_FLANGE_BOT at |X| < 55 (that IS the battery
//      envelope), the strap slots at |X| 52.1 wrap just outside the 96 mm
//      battery, and keepout_clip() only ever clips below the flange.
//      So the battery occupies Z -28.44 down to -97.44, |X| <= 48,
//      |Y| <= 107.95.  Consequences: (1) the tie plate at Z -5..0 was never
//      constrained by the battery at all -- its inboard limit is wiring /
//      the drone's wire cover, not the pack; (2) the boom clamps, which DO
//      hang below the tray, must clear |Y| 107.95, which is exactly why
//      BOOM_Y0 is 112 and not less.
//
// VERIFIED ON THE EXPORTED STL (boom rev 1, not estimated):
//   volume  454,439 mm3 = 454.4 cm3.
//             vs its parent braced rev 7   398.9  ->  +55.5 cm3
//             vs the aero rev 7 grandparent 326.7  -> +127.7 cm3
//             vs the PRE-AERO rev 8 original 440.3 ->   +3.2 %
//           !! THAT LAST LINE IS THE HEADLINE.  This part is now HEAVIER
//           than the un-lightened original the whole aero exercise started
//           from.  It was flagged as one step away at braced rev 7 and this
//           rev crosses it.  Nothing here is wasted material -- it is a
//           3 cm longer tray plus two boom clamps -- but the "aero
//           lightweight" name no longer describes the part.  Levers, in
//           order of effect: NOSE_HALF_W down (the taper is already doing a
//           lot -- a full-width extension would have cost ~12 cm3 more),
//           bigger NOSE_CUTOUTS, TIE_PLATE_Y back to [78, 110] (-13),
//           TIE_PLATE_X back to [60, 88] (-9), TIE_BUTTRESS = false (-20).
//   bed     262.2 x 294.89 x 78.77 mm.  !! THE Y FOOTPRINT GREW A LOT:
//           236 -> 295 mm.  Two separate causes, so trim the right one:
//             - the tray itself is now 265 long (+/-132.5), unavoidable
//               given "3 cm on each end";
//             - the clamps then add 15 mm per end.  The bbox limit 147.44
//               is the barrel RIM at the mouth: mouth Y 141.4 plus 6, since
//               a tilted cylinder's rim reaches r*sqrt(1-uz^2) = 6 in Y.
//           BOOM_CLAMP_L is the lever: every 1 mm of grip length costs
//           0.866 mm of bed.  Dropping 34 -> 28 gives back 5.2 mm and still
//           leaves 2x tube diameter of grip.  CHECK THIS AGAINST YOUR BED
//           BEFORE SLICING -- with a brim, 295 will not fit a 300 mm bed.
//   mesh    OpenSCAD/CGAL "Simple: yes".  Volumes: 14, identical to braced
//           rev 7 -- the boom work adds no new enclosed cavity.
//           72,398 tris, 108,569 edges at multiplicity 2, 14 at
//           multiplicity 4, ZERO boundary edges.  Those 14 are the
//           inherited wing<->collar pinch lines at |Z| 45..55; the boom
//           contributes NONE.  Getting there took the BOOM_HULL_INSET fix
//           -- before it the count was 65.
//
// =====================================================================
// Inherited header from battery_cradle_landing_gear_aero_braced rev 7
// (its volume/mesh figures below describe THAT file, not this one)
// =====================================================================
// FORKED FROM  battery_cradle_landing_gear_aero.scad rev 7 (that file is
// left untouched).  ONE functional change: FOUR NEW UPPER TIE STRUCTURES,
// one standing directly over each landing-gear socket root, carrying the
// leg load straight up into the drone plate.  Everything else -- flange,
// rails, sockets, collar, wings, fins, gusset fan, clamp ears, strap and
// rope holes, branding -- is verbatim rev 7.
//
// rev 2 (user request): THE TIE IS NOW A FLAT DRILLABLE PLATE ON GUSSET
//   WEBS, not the rev 1 bolted post.  The user could not get at the rev 1
//   bolt: its head sat in a counterbore on the corner block's BOTTOM face
//   at Z -36.44, i.e. a 45 mm bolt fed blind up a 6 mm bore from deep
//   inside the corner block, then aligned with the frame hole by feel.
//   Bad ask -- withdrawn.  rev 2 instead presents a FLAT PLATE whose TOP
//   FACE lies on Z = 0, flat against the drone plate underside, braced
//   down to the collar pad by gusset webs.
//   NO HOLE IS MODELLED (TIE_PILOT_D = 0): the user drills it in situ,
//   which also retires the rev 1 open item -- the frame hole coordinate no
//   longer has to be known in advance, because anywhere in the footprint
//   is backed by solid PETG.  The rev 1 lean machinery (TIE_TOP_POS /
//   tie_frame) is deleted along with the bolt bore; the plate makes it
//   pointless.
//
// rev 3 (user request): PLATE THINNER AND WIDER -- the user intends to
//   drill this one on the aircraft and measure the real hole positions off
//   it, so a bigger target that is quicker to drill is worth more than
//   thread depth right now.  26 x 28 x 8 -> 28 x 32 x 5: plan area
//   697 -> 865 mm2 (+24 %), each slab 5577 -> 4325 mm3 (-22 %).
//   Footprint is now X 60..88 / Y 78..110.  Both new limits were set
//   against real obstructions, not rounded off:
//     X0 60  -- the corner standoff at [51.5, 84.49] is D 10 and rises to
//               Z 0 as well, reaching X 56.5.  60 keeps a clean 3.5 mm gap.
//               58 would leave a 1.5 mm slot that prints badly.  Merging
//               into the standoff outright would tie the plate straight to
//               the nearest airframe bolt -- structurally the best move
//               available -- but would bury that bolt's access, so no.
//     Y1 110 -- exactly the part's existing Y bbox limit, set by the D 32
//               socket barrel at the collar (Y 94 +/- 16).  The plate got
//               4 mm longer for FREE: bed footprint does not change.
//   FOURTH WEB ADDED (WM).  At 5 mm thick the rev 2 three-web set left
//   X 60..72 -- a 12 mm strip, 32 mm long -- cantilevered on nothing,
//   exactly where a drilled screw is most likely to land.  WM runs inboard
//   to X 64 along Y 94: the socket axis plane, the most useful web
//   orientation on this corner.  It splits the under-plate bay in two
//   WITHOUT closing either half inboard, so the under-plate bays stay
//   vented -- nothing there becomes a sealed cell.
//   BUT NOTE, measured not assumed: WM's KEEP-OUT (the plug that makes the
//   web bear on solid material, way down at Z -41.6..-27.2) cuts straight
//   through the rev 7 corner void's pre-existing sealed lobe.  So the
//   enclosed-cavity count goes 4 -> 8 per part.  It is a subdivision, not
//   new voids, and it is a net FILL:
//        rev 7   4 lobes x 411.4 mm3            = 1.65 cm3 enclosed
//        rev 3   4 x 228.1 + 4 x 3.8 mm3        = 0.93 cm3 enclosed
//   i.e. 179.5 mm3 per corner of that old lobe is now solid material, and
//   what is left is one 228 mm3 pocket plus one 3.8 mm3 sliver.  Same
//   character as the lobes the rev 7 header already documents as
//   deliberate: buried in the corner block below the pad floor, never
//   reaching a surface, no support can enter, the slicer just walls them
//   off.  CGAL reports Simple: yes, Volumes: 10 (1 solid + 1 unbounded +
//   8 cavities).
//   Mass is a wash: the plates lose 5.0 cm3, and the extra web plus the
//   taller webs (17.49 vs 15.49, since the plate is thinner) put it back.
//   See the VERIFIED block for the measured figure.
//
// rev 4 (user request): BIGGER GUSSETS, EXTENDED TOWARD THE LEG CLAMPS.
//   a. TIE_WEB_T 4.5 -> 6.5 (rev 5 then took it to 4.875 -- the numbers
//      quoted through the rest of this rev 4 note are the rev 5 ones).
//      Inboard ends pulled back 1 mm (WA 72 -> 73, WM 64 -> 65) so the
//      half-width could grow without eating the clearances; at rev 5's
//      narrower web those pull-backs simply buy extra margin.
//   b. NEW OUTBOARD BUTTRESSES (tie_buttress_pos).  Each X-running web is
//      carried on past the collar pad and down the leg as a flat triangular
//      gusset in its own X-Z plane, hulled A -> B -> C: the web's outboard
//      end at the plate, the collar pad's outboard top corner, and a
//      touchdown ON the socket barrel TIE_REACH_Z along the axis.  Outboard
//      reach goes X 83.5 -> ~104-106, about 22 mm further out, finishing
//      roughly 8 mm short of ear 1's boss centre at X 114.6.
//      The touchdown is computed PER WEB (tie_but_C): the socket axis lies
//      in the plane Y 94, so at Y 85 / 103 only sqrt(16^2 - 9^2) = 13.23 mm
//      of radius is available in the ear direction, not 16.  Using 16 for
//      all three would leave those two buttresses floating 2.4 mm off the
//      barrel.
//   THIS DELIBERATELY OVERRIDES THE rev 7 "DO NOT PUT MATERIAL ON THE
//   BARREL" FINDING, and here is the justification, measured:
//     - not buried: rev 7's objection was that a fin hugging the barrel is
//       inside the existing collar/wing envelope and adds zero volume.
//       These stand clear ABOVE the collar shoulder from X 83.5 to ~88 and
//       only meet the barrel at C.  Measured cost +20.7 cm3, so they are
//       plainly not buried.
//     - clamp grip barely touched: the collar ALREADY wraps and rigidly
//       ties both barrel halves to the pad over local z 0..10, so today's
//       free clamping length is z 10..42.  The touchdown patch is a
//       TIE_WEB_T coin spanning z = REACH +/- 2.4375 = 6.56..11.44, so the
//       free length becomes ~11.44..42 -- 1.4 mm off a 32 mm grip.
//     - the pinch slot still runs clean: VERIFIED on the STL, zero material
//       lies inside the slot band (Y 92.75..95.25) anywhere at local
//       z >= 4.5.  The centre buttress at Y 94 sits in the slot plane and
//       IS cut in two by it, leaving 1.19 mm of wall each side -- exactly
//       how the slot already splits the collar.  See the rev 5 note: this
//       is the one number the narrowing made WORSE.  The only vertices found in
//       the slot band sit exactly at z = 4.50, i.e. on the slot's own end
//       face, behind the blind floor where the barrel is solid regardless.
//     - ear 1 cleared by 2.56 mm (patch ends z 11.44, fillet starts z 14).
//     - azimuths cleared: Y 85 / 103 touch down at barrel azimuth 214.2 /
//       145.8 deg, both 10 deg outside the ear zone (180 +/- 24.2) and far
//       from the wing wrap (312.5..47.5).
//
// rev 5 (user request): GUSSETS 25 % NARROWER.  TIE_WEB_T 6.5 -> 4.875
//   (the literal 25 %).  Nothing else moved -- the web plan positions, the
//   buttress geometry and TIE_REACH_Z 9 are all rev 4's.  Half-width goes
//   3.25 -> 2.4375, so every clearance on the part IMPROVES:
//     WA inboard end   reaches X 70.56, now 2.56 mm off the rope bore
//                      (was 1.75)
//     WM inboard end   reaches X 62.56, 1.56 mm inside the pad edge 61
//     web outboard end reaches X 85.94, now 0.06 mm INSIDE the pad edge 86.
//                      At rev 4's 6.5 it reached 86.75 and hung 0.75 mm
//                      over that edge -- not floating, because the buttress
//                      hull fills that region down to the barrel, but rev 5
//                      removes the overhang entirely.
//     ear 1 clearance  patch now ends at local z 11.44 -> 2.56 mm clear,
//                      so the TIE_REACH_Z ceiling relaxes from 10 to 11.
//   !! THE ONE THING IT MAKES WORSE, and it is the reason to keep an eye on
//      this: the centre buttress at Y 94 lies in the pinch-slot plane and is
//      cut in two by the 2.5 mm slot, so each surviving wall is now
//      (4.875 - 2.5)/2 = 1.19 mm, down from 2.00 mm at rev 4.  That is
//      2-3 perimeters of PETG.  It is loaded in-plane, where a thin wall is
//      perfectly stiff, so this is about handling/robustness rather than
//      strength -- but if it bothers you, the fixes in order of least
//      disruption are: give that one web its own thickness, drop 94 from
//      TIE_BUTTRESS_Y (keeping its plate-to-pad web WM), or put TIE_WEB_T
//      back up.  4.5 would leave only 1.00 mm each side, so do not go
//      narrower than this without doing one of those.
//
// rev 6 (user request): ATTACHMENT PLATFORM 50 % WIDER, same thickness.
//   TIE_PLATE_X [60, 88] -> [53, 95]: 28 -> 42 mm, exactly 1.5x, kept on the
//   same centre X 74 so the webs and buttresses stay symmetric about it.
//   TIE_PLATE_Y (32) and TIE_PLATE_T (5) are untouched, as asked.  Plan area
//   865 -> 1313 mm2 (+52 %); each slab 4325 -> 6560 mm3.
//   a. INBOARD EDGE X 53 -- THE PLATE NOW MERGES WITH THE CORNER STANDOFF.
//      The standoff at [51.5, 84.49] is D 10 (X 46.5..56.5) and also rises to
//      Z 0, so the plate's inboard edge cuts through it and the two union
//      into one body.  THIS IS DELIBERATE and it is the best structural
//      thing in this rev: the drill platform is now tied directly to the
//      nearest airframe bolt, not just to the collar pad.
//      !! CORRECTION TO THE rev 3 HEADER.  rev 3 gave X0 = 60 partly to
//      avoid merging, on the grounds that it "would bury that bolt's
//      access".  That was WRONG, and the geometry says so plainly: the M3
//      head is counterbored into the FLANGE UNDERSIDE at Z -28.44 and the
//      nylock goes ON TOP of the drone plate.  Neither is anywhere near
//      Z -5..0, which is the only band the plate occupies.  Merging costs
//      no access at all.  The real rev 3 constraint was the 1.5 mm
//      unprintable slot you get by stopping just short of the standoff --
//      going past it, as rev 6 does, avoids that too.
//      Battery clearance is now the binding limit inboard: the battery is
//      |X| <= 48 and sits on the flange top through this whole Z band, so
//      X0 53 leaves 5.0 mm.  DO NOT go below about X0 51.
//   b. OUTBOARD EDGE X 95 -- 7 mm past the socket root at X 88.  Nothing of
//      ours is up there (the barrel's highest point in the collar span is
//      Z -27.17, i.e. 22 mm below the plate), so this is free space as far
//      as the model is concerned.  See the OPEN ITEM: whether the DRONE
//      plate actually extends this far outboard at Y ~ 94 is unverified,
//      and rev 6 spends most of its new width in that direction.
//   c. BUTTRESSES RE-ANCHORED.  Each buttress hull gains a fourth point at
//      TIE_BUT_X1 (92.56) on the plate underside, so its top edge now runs
//      flat along the plate from X 83.5 out to the plate's edge before
//      turning down to the barrel.  Without this the widened plate would
//      cantilever 11.5 mm past the last web.
//   d. WHAT IS STILL CANTILEVERED: at the fore and aft ends there is no
//      collar pad inboard of X 61 to stand a web on (the flange itself ends
//      at Y 102.5), so between the plate's new inboard edge at 53 and the
//      webs' inboard ends at 62.56 there is a 9.6 mm unbraced strip at
//      Y 103 and Y 78.  On a 5 mm plate that is acceptable, and at Y 85 the
//      merged standoff supports it directly.  Drill toward the middle of
//      the plate rather than into those two corners if you have the choice.
//
// rev 7 (user request, marked in red on a slicer screenshot): WIDER AGAIN,
//   THIS TIME IN Y.  rev 6 grew X; the two red patches were on the plate's
//   fore and aft flanks -- the +/-Y faces, i.e. the direction the three
//   buttress ridges are separated along.  TIE_PLATE_Y [78, 110] ->
//   [70, 118]: 32 -> 48 mm, +50 %, centre Y 94 kept so everything stays
//   symmetric about the socket axis.  X (42) and T (5) untouched.
//   Plate is now 42 x 48; plan area 1313 -> 1949 mm2, slab 6560 -> 9856 mm3.
//   a. NOTHING IS IN THE WAY.  Y 70..78 passes over the flange (which spans
//      |Y| <= 102.5, |X| <= 70.59) with 17.5 mm of air beneath; Y 110..118
//      is past the collar entirely, free air.  The battery is bounded by X
//      (|X| <= 48 vs the plate's 53), so growing Y does not touch it.  The
//      strap slots are at |Y| 47.24, nowhere near.
//   b. !! THE ONE REAL COST -- BED FOOTPRINT.  The part's Y bbox was
//      +/-110, set by the D 32 socket barrel at the collar (94 +/- 16).
//      The plate now reaches 118, so the bbox becomes +/-118 and the bed
//      footprint goes 262.2 x 220 -> 262.2 x 236 mm.  Every rev up to 6
//      had kept the footprint unchanged; this one does not.  Check it
//      against your bed before slicing.  If it does not fit, TIE_PLATE_Y =
//      [70, 110] gives 40 mm of plate for free (the fore side has the room,
//      the aft side is what costs bbox) at the price of losing symmetry
//      about Y 94.
//   c. WHAT IS NOW CANTILEVERED.  The webs stay at Y 85 / 94 / 103 because
//      they have to land on the collar pad (Y 80..108), so the plate now
//      overhangs 12.56 mm unbraced at BOTH the fore and aft edges.  On a
//      5 mm plate that is a real amount of overhang.  It is deliberate:
//      the load path that matters (leg -> buttresses -> plate -> frame)
//      lives in the middle where the webs and buttresses are, and these
//      lips exist to give you drilling reach, not to carry the leg.  Drill
//      the middle band in preference to the lips where you have the choice;
//      if a hole HAS to land on a lip, it is worth adding a web under it
//      once the real hole position is known (which is the whole point of
//      the drill-and-measure exercise).
//   FASTEN IT BY THREADING INTO THE PLATE -- do NOT plan on a nut
//   underneath.  The webs do leave a U-channel open on the inboard (-X)
//   side, but the rev 7 gusset fan sprays straight through that space and
//   leaves no room for a nut and driver.  Measured, rib by rib (the three
//   ribs' X spans where they cross the under-plate footprint):
//        Y= 88   ribA 50.9..62.9   ribC 51.4..67.4   ribB 51.1..78.1
//        Y= 94   ribA 60.2..72.1   ribC 64.9..80.9   ribB  ends Y 93.4
//        Y= 97   ribA 64.8..76.7   ribC 71.6..87.6
//        Y=100   ribA 69.4..81.4
//   The widest genuinely clear strip anywhere in the bay is X 61..69.4 at
//   Y ~ 98..100.7 -- 8.4 x 2.7 mm in plan.  Useless for a nut, and rev 3's
//   WM web crosses Y 94 which narrows it further.  So:
//     USE  at rev 3's TIE_PLATE_T 5 the PREFERRED fastener is an M3 BRASS
//          heat-set insert -- a standard one is 4.0-5.0 mm long, so it fits
//          the 5 mm plate almost exactly.  Press it in from below on the
//          bench before the cradle goes on the aircraft, then run a machine
//          screw down through the frame.  Brass is explicitly allowed by the
//          magnetic-hygiene rules, and nothing has to be reached once the
//          cradle is bolted up.  An M4 thread-forming screw driven straight
//          into the PETG still works, but 5 mm is only 1.25x diameter of
//          engagement where rev 2's 8 mm gave 2x.  If you would rather have
//          the thread than the thin plate, TIE_PLATE_T is one line.
//     AVOID a through-bolt with a nut under the plate.
//   TIE_PLATE_T guidance: 5 leaves a 5.49 mm open slot over the fan ridges
//   (they top out at Z -10.49), which prints as a short bridge.  Going past
//   10 closes that slot onto the ribs and starts making sealed pockets --
//   do not, without re-checking.
//   The rev 7 fan itself is NOT touched: raising the ribs to fuse with the
//   plate would add a parallel load path but would partition the bay into
//   6 mm slots and disturb geometry this file has kept verbatim.
//   Print bonus: the plate's flat top face lands ON THE BED in the flipped
//   orientation with the webs rising off it -- better first-layer anchor
//   than the rev 1 post pads, and still no new supports.
//
// WHY  (user report): the rev 7 cradle only touches the airframe at the
//   8 inboard plate bolts (|X| <= 52.7).  Each 65 deg leg cantilevers off
//   a corner at [+/-88, +/-94] -- 35 mm outboard of the nearest bolt and
//   below the flange plane -- so every landing load has to travel inboard
//   through the flange as a bending moment.  That is the flex the user
//   feels.  Tying the corner block up to the plate at |X| ~74 turns each
//   leg from a cantilever into a near-propped beam: the reaction is taken
//   about 1.5 cm from the socket instead of 3.5 cm away, and the flange
//   stops being the spring.  8 attachment points -> 12.
//
// HOW  (see [Upper tie plates] for all the numbers):
//   1. TIE PLATE -- a flat 42 x 48 x TIE_PLATE_T 5 slab per corner
//      (rev 7), centred [+/-74, +/-94], spanning X 53..95 / Y 70..118,
//      merged into the corner standoff at its inboard end,
//      TOP FACE ON Z = 0 so it lies flat against
//      the drone plate underside.  It reaches that plane because the collar
//      pad deck is already at Z_FLANGE_TOP (COLLAR_PAD_Z1 = Z_FLANGE_TOP,
//      the rev 4 ledge fix), so the whole structure is exactly STANDOFF_H
//      22.49 tall -- the same span as the 8 existing standoffs, no new Z
//      reference anywhere.  No hole is modelled: drilled in situ.
//   2. GUSSET WEBS -- four walls of TIE_WEB_T 4.875 (TIE_WEBS), full height
//      (17.49) from the pad deck to the plate underside, rounded in plan at
//      both ends.  The THREE X-running webs (Y 85, Y 94, Y 103) lie in the
//      leg's own bending plane -- the leg travels down-outboard in X-Z at
//      Y 94 -- so they carry the work, and WM at Y 94 sits right on the
//      socket axis.  The Y-running web at X 82 closes their outboard ends
//      directly over the socket root and takes the compression.  WA stops
//      at X 72 because the rope hole at [65, 85] is in its lane -- its
//      rounded end reaches X 70.56, 2.56 mm clear of the D 6 bore.
//      Load path: plate <-> webs <-> collar pad <-> socket, in parallel
//      with the rev 7 fan's pad <-> standoff path.
//   2b. OUTBOARD BUTTRESSES (rev 4) -- the three X-running webs continue
//      past the pad as triangular gussets down the leg to the barrel,
//      ending 2.56 mm short of the first pinch-clamp ear.  This is the
//      deep moment connection: instead of dying at the pad edge, the plate
//      now reacts against the leg itself.  All the clearance and
//      clamp-interaction numbers are in the rev 4 note above and in the
//      [Upper tie plates] parameter block.
//   3. LOAD PATH DOWN -- webs standing on the rev 7 corner shell would be
//      sitting on a 2.8 mm deck skin over a hollow, so tie_web_keepout()
//      adds each web's footprint (+1 mm a side) as a new keep-out inside
//      corner_void_neg(), from below the pad floor (COLLAR_PAD_Z0 -38.44)
//      up to the deck.  Every web now bears on a continuous plug that ties
//      into the socket collar itself, not onto a skin.
//   4. DECK PORTS DELETED -- DECK_PORT_POS was [77, 88], i.e. straight
//      under the new tie structure.  The ports only existed to service the
//      corner void, which the web keep-outs largely displace, so they are
//      switched off rather than bored through the new structure.  Set
//      DECK_PORTS = true to get them back (not recommended -- see the
//      NOTE further down: they were never through-ports anyway).
//
// VERIFIED ON THE EXPORTED STL (not estimated):
//   volume  rev 7  398,878 mm3 = 398.9 cm3.  The aero rev 7 parent
//           re-rendered from source for a like-for-like number:
//           326,662 = 326.7 cm3, so the whole upper tie costs +72.2 cm3
//           (+22.1 %), about +92 g of solid-equivalent PETG for the set of
//           four.  The rev 7 widening alone is +13.4 cm3 on rev 6's 385.5,
//           essentially all of it plate area.
//           Only 9.4 % lighter than the pre-aero rev 8 baseline (440.3) --
//           the aero lightening is very nearly spent now.  Worth a decision
//           before the next growth request: at this rate the next one puts
//           the part ABOVE the un-lightened original.
//           The aero lightening is now largely spent: this part has gone
//           from a weight-target exercise to a stiffness-first one, which
//           is the user's stated priority, but it is worth saying plainly
//           that the trend is one-way.  Running tally of the upper tie:
//              rev 2  359.0   rev 3  358.8   rev 4  379.5
//              rev 5  369.5   rev 6  385.5   rev 7  398.9
//           Cheapest reversals if you ever want the mass back, in order:
//           TIE_PLATE_Y in to [78, 110] (-13 cm3, also restores the 220 mm
//           bed footprint), TIE_PLATE_X in to [60, 88] (-9 cm3 plus
//           buttress), TIE_BUTTRESS = false (-20 cm3).
//           Cheapest trims, in order: TIE_BUTTRESS = false (-20.7 cm3,
//           back to rev 3), TIE_WEB_T down again (but see the rev 5 note on
//           the slot-split wall), drop WM
//           from TIE_WEBS (-6 cm3, but see why it exists), TIE_PLATE_X/_Y
//           in by 2 mm a side (-2.6 cm3).
//   mesh    OpenSCAD/CGAL reports "Simple: yes" -- a valid 2-manifold
//           solid.  Volumes: 14 = 1 unbounded + 1 solid + 12 buried
//           cavities; see the rev 3 note for why the count moves at all.
//           The count tracks how much of the rev 7 corner void the web
//           keep-outs displace, so narrowing the webs pushes it back up:
//              rev 7  4 lobes            1.65 cm3 enclosed
//              rev 3  4 + 4              0.93
//              rev 4  4 + 4              0.80
//              rev 5  4 x 238.0 + 4 x 2.8 + 4 x 0.1 mm3   0.96
//              rev 6  identical to rev 5 -- the plate widening happens at
//                     Z -5..0 and never touches the corner void
//              rev 7  identical again, same reason
//           All of it is buried at Z -41.6..-27.2, below the pad floor,
//           never reaching a surface.  The four 0.1 mm3 members are
//           0.35 x 0.24 x 4 mm slivers -- less than one extrusion bead, the
//           slicer will not even resolve them.  Still well under rev 7's
//           own figure, and rev 7 documents these as deliberate.
//           For reference the STL the user has already printed
//           (battery_cradle_landing_gear_aero_65degree.stl) measures
//           320.5 cm3 -- that export is the TRUE rev 6, before rev 7
//           widened the gusset fan.
//   why the webs are nearly free: the barrel keep-out inside corner_void_neg() is drawn
//           30 mm BACK up the socket axis, so the block under the collar
//           pad at Y ~ 94 was already solid in rev 7 out to X ~ 66 -- the
//           webs are landing on existing material, so the keep-outs in
//           tie_web_keepout() are mostly a guarantee rather than new mass.
//           At rev 7 the +72.2 cm3 breaks down as roughly: plate slabs
//           4 x 9856 = 39.4 cm3, the four 4.875 mm webs per corner, and the
//           three outboard buttresses per corner -- less where the webs
//           merge into the rev 7 fan ribs and the keep-out fill above.
//           closed and watertight: 62,044 tris, 93,026 edges at
//           multiplicity 2, 20 at multiplicity 4, ZERO boundary edges,
//           zero degenerate triangles.  The 14 are self-touching "pinch"
//           lines in the pre-existing wing<->collar tangency at
//           |Z| 45..55, i.e. down the leg, nowhere near the new posts;
//           the aero rev 7 file has 16 of them and the already-printed
//           65degree export has 20; this rev has 20 as well.  RE-CHECKED at
//           this rev: all 20 are still at |Z| 45..55 on the wing/collar
//           tangency, NONE on the tie plate or buttresses.  A slicer will
//           report these (the user's shows "9 non-manifold edges", counting
//           them differently) and auto-repair them; the already-printed
//           STL carries the same thing.  Re-checked at rev 4:
//           every one is at |Z| 45..55 on the wing/collar tangency, NONE on
//           the buttresses (which live at |Z| 5..40).  Slices fine; this is
//           a long-standing characteristic of this part, not a new defect.
//   NOTE on item 4: at [77, 88] the rev 7 "deck port" was in fact a blind
//           3.81 mm-deep pocket, not a through-port -- that XY is inside
//           the barrel keep-out, so there was no void underneath it to
//           open into.  Switching it off loses nothing structural, and
//           leaving it on would undercut the new tie plate's fore web
//           (the pocket spans Y 83.5..92.5, web WA sits at Y 82.75..87.25).
//
// !! REMAINING OPEN ITEM -- CLEARANCE, not position.  rev 2 retires the
//    rev 1 frame-hole-coordinate problem: you drill the plate wherever the
//    hole is.  What is still UNVERIFIED is whether the drone plate has
//    usable material and clear space over the whole 42 x 48 footprint at
//    [+/-74, +/-94] -- the photos show an arm clamp and a wiring run near
//    there, and every rev since 2 has spent margin on a bigger target:
//    26 x 28 -> 28 x 32 -> 42 x 32 -> 42 x 48, now reaching X 95 (7 mm PAST
//    the socket root) and Y 70..118.  This is the one thing most likely to
//    bite, and there is less margin left every rev.
//    Offer one up before printing four.  If it fouls something,
//    TIE_PLATE_X / TIE_PLATE_Y shrink the footprint and TIE_WEBS follows
//    by hand; nothing else in the file depends on those numbers.
//    ALSO NOTE  STANDOFF_H is there as wire-cover clearance.  The plate's
//    inboard half now sits over the flange (X 60..70.6), leaving 17.5 mm of
//    that clearance locally instead of 22.49, over roughly a 10 x 32 patch.
//    There is wiring in that area in the user's photo -- check it.
//
// PRINT  Same plan as aero rev 7: modeled +Z up, PRINTED UPSIDE-DOWN
//        (flip 180 deg in the slicer).  NEW: each tie plate's flat
//        42 x 48 mm top face lands ON THE BED in the same plane as the 8
//        standoff tips -- 4 big flat pads far outboard at [+/-74, +/-94],
//        so the print is considerably better anchored than rev 7 and much
//        better than rev 1's small round post pads.  The webs rise off
//        those pads as plain vertical walls: no overhangs, no new
//        supports.  Bed footprint is still set by the clamp ear bosses
//        (~259 x 224 mm) in X, but rev 7 CHANGES THE Y FOOTPRINT: the
//        plate now reaches Y 118, past the D 32 barrel's 110, so the
//        overall bed size goes 262.2 x 220 -> 262.2 x 236 mm.  Height
//        ~78.8 mm unchanged.  rev 4's buttresses stay well inside the
//        leg's existing X envelope.
//        REV 4 BUTTRESS OVERHANGS, checked in the flipped orientation: the
//        A->C face (plate out to the barrel touchdown) is the downward
//        facing one, at 53.1 deg from horizontal / 36.9 deg from vertical --
//        inside the usual 45 deg rule, so it is self-supporting.  The B->C
//        face points upward and needs nothing.  Both sit in the leg region
//        that already gets full supports anyway.  The 5.49 mm
//        slot between each web bay and the rev 7 fan ridges prints as a short
//        horizontal bridge -- cosmetic sag there is harmless, it is not a
//        mating face.  All other support notes unchanged: FULL supports
//        under the flange underside + socket blind floors + ear bosses,
//        blocker over the pinch slots.
//        PETG 235/80, 0.24 mm layers, 5 perimeters, 40-50 % gyroid.
//
// HARDWARE  8x M3x35 SHCS + nylock (plate bolts, unchanged).
//           TIE PLATES: nothing supplied by the model -- drill to suit.
//           Recommended, in order of preference at rev 3's 5 mm plate:
//             M3 BRASS heat-set insert (4-5 mm long, fits the 5 mm plate)
//                pressed in from below on the bench, then a machine screw
//                down through the frame -- best option, or
//             M4 x 10-12 thread-forming screw driven from above straight
//                into the PETG (only 1.25x D of engagement at T = 5).
//           Do NOT plan on a nut under the plate -- the rev 7 gusset fan
//           leaves no room (numbers in the rev 2 note above).
//           ALL nylon/brass/aluminium -- NO steel, NO zinc (magnetometer
//           hygiene, whole airframe).  Pinch clamps: 8x M4 nylon bolt +
//           captive M4 nylon nut, unchanged.
//
// AuPt Industries LLC - boom rev 1 - 2026-07-30
// =====================================================================
//
// ---- inherited rev 7 header follows, unchanged ----------------------
//
// Aeronautically-lightened derivative of battery_cradle_landing_gear.scad
// rev 8 (kept untouched alongside this file).  EVERY interface, fitting,
// and clearance is carried over VERBATIM -- same 8-bolt plate pattern,
// standoffs, strap slots, rope holes, socket positions/angle/bore/floor,
// pinch-clamp slot + ear geometry, battery keep-out, branding.  Only
// non-mating material is removed, aerospace style: solid billets become
// shells, webs become spars with lightening windows, and every new edge
// is rounded -- no harsh angles.
//
// TARGET  >= 30 % volume reduction vs rev 8 (440.3 cm3 -> <= 308 cm3),
//         verified against the exported STL, while biasing every cut
//         toward low-stress core material (skins, chords, and load-path
//         walls all retained).
//
// LIGHTENING / STYLING CHANGES vs rev 8 (everything else is verbatim):
//   1. FLANGE OPENINGS -- the 7 hexes are replaced by 5 large rounded
//      slots (pill/superellipse look, r >= 4 everywhere), plus a smooth
//      concave SCALLOP waisting each Y-end of the flange between the
//      corner lobes.  All old clearances re-derived and kept: >= 5.6 mm
//      web to strap slots, >= 2.9 mm to the middle-standoff base fillet
//      footprint, >= 3 mm to the branding text box, >= 5.7 mm to every
//      corner lobe.  Battery still lands on a continuous perimeter frame
//      + rib grid.
//   2. CORNER BLOCK SHELLS -- each rev 3-8 corner gusset block (root
//      collar + wing-root hull) is hollowed from its DOWN-facing face
//      into a 2.5-2.8 mm-walled shell (aero monocoque instead of
//      billet).  Hard keep-outs inside the void: the full barrel wall
//      (nothing inside SOCKET_OD/2 + 0.5 of the socket axis is touched),
//      the wing wrap sector (+6 deg margin), a closed 3 mm boss tube
//      around each rope hole, and 2.8 mm of deck under the standoff-fin
//      landing zone.  In the flipped print orientation the shell mouth
//      faces UP -- prints support-free.  KNOWN INTERNAL CAVITIES
//      (verified on the exported STL, deliberate): the barrel + wing
//      keep-outs seal off one ~411 mm3 lobe of each corner void from
//      the open mouth -- 4 fully-enclosed internal hollows total.
//      They never reach a surface, no support can enter them, and any
//      slicer just walls them off; they are part of the lightening,
//      not a mesh defect (mesh is 2-manifold, CGAL "Simple: yes").
//   3. RAIL SPAR WINDOWS + NARROWER RAIL -- 5 stadium windows per side
//      rail (24 x 5.5, full-round ends) turn each solid rail into a
//      top/bottom-chord spar (2.25 mm chords, 6 mm posts, full RAIL_T
//      10 section height KEPT); RAIL_X0 58 -> 61 (the old 58 was a
//      counterbore-clearance bound, not structure -- clearance improves
//      2.3 -> 5.3 mm, rope holes stay enclosed in the 61..70.7 band).
//   4. WING FAIRINGS SLIMMED -- WING_T 6 -> 3.8, WING_ARC 130 -> 95,
//      WING_SOCK_FRAC 0.85 -> 0.65.  Same faired wrap + root blend +
//      mouth taper, buffer to the pinch-clamp ears GROWS to 112.5 deg.
//   5. ROOT COLLAR SLIMMED -- COLLAR_Z_MAX 14 -> 10 (ear buffer grows
//      2 -> 6 mm); pad footprint X1 96 -> 86, Y half 18 -> 14, R 12 ->
//      6 (billet-era sizing; as a shell the old footprint was dead
//      volume).  Fins 2/3 shortened 44 -> 36 / 30 -> 24 so their tips
//      keep landing ON the pad deck -- tip-corner math re-verified by
//      hand (see FINS).  Rev 4 ledge fix (pad to flange top) KEPT.
//   6. SOFTER SILHOUETTE -- PLAT_R 5 -> 10 flange corner rounding; end
//      scallops blend the outline between the corner lobes; top-face
//      relief pods + deck ports read as machined panels.
//
// rev 2 (user request): SOCKET_ANGLE 60 -> 65 deg from horizontal --
//      steeper legs.  Fully parametric change: SOCK_ROT_Y, the collar
//      hull, shell-void keep-outs, and the rope-tunnel depth
//      (COLLAR_Z_DEEPEST, now -49.76) all re-derive automatically.
//      Socket mouths move to [+/-105.75, +/-94, -72.00]; print height
//      ~78.8 mm; bed X footprint SHRINKS slightly (steeper legs pull
//      the ear bosses inboard, ~262 -> ~259 mm).  Barrel topmost point
//      in the collar span drops to -27.17, still safely below the
//      flange top (-22.49).  Re-verified on the rev 2 STL: volume
//      305,253 mm3 = 30.7 % lighter than the rev 8 baseline (440,288),
//      mesh 2-manifold; the internal sealed cavities consolidate to
//      ONE ~411 mm3 lobe per corner (the rev 1 micro-pockets are gone).
//      !! COMPANION MISMATCH: landing_gear_skid_joint.scad (and the
//      _rounded variant) are still cut for STRUT_ANGLE = 60 -- their
//      own headers flag that this must match.  Bump them to 65 before
//      printing a matching set, or the skids won't sit flat.
//
// rev 3 (user request): PINCH-CLAMP HARDWARE + EARS.
//   a. FASTENER  M3 brass pinch bolt + M3 brass heat-set insert -> M4
//      NYLON bolt + captive M4 NYLON hex nut.  The far ear's insert
//      counterbore is replaced by a hex pocket (7.0 mm across-flats +
//      0.4 clearance, 4.0 mm deep) that traps the nut against rotation,
//      so it's a bolt-head-only tighten.  Through-bore opened 3.6 -> 4.5
//      for the M4 shank.  All-nylon: no metal at all near the sensor.
//   b. BEEFIER EARS  EAR_BOSS_D 15 -> 18, EAR_THICK 10 -> 12,
//      EAR_ROOT_FILLET_D 20 -> 24 -- more bearing area under the head
//      and nut, and a fatter barrel-blend disk for a stiffer ear root.
//      Re-verified clearances: the ear half-angle at the barrel grows
//      ~20.6 -> ~24.2 deg, so the wing-wrap buffer (wing edge +/-47.5)
//      shrinks 112.5 -> ~108.5 deg -- still huge, ears are on the
//      opposite (180) side.  First ear now spans local z 14..26 (was
//      15..25); the collar top is at COLLAR_Z_MAX 10, so the clamp-to-
//      collar buffer eases 5 -> 4 mm, still clear.  SLOT_REACH is
//      derived, so the pinch slot auto-lengthens to fully split the
//      wider ears.  Bed X footprint grows ~3 mm (ear bosses reach
//      1.5 mm further out per side): ~259 -> ~262 mm, still fine.
//      No other interface changes; not re-run for volume (this rev ADDS
//      material at the ears, it is not a lightening pass).
//
// rev 4 (user request): ROOT GUSSET RIB -- an additional structural
//   "stability ridge" per leg.  A new fin-style buttress (same rev 5/6
//   three-zone ridge profile as the standoff fins, but wider/taller/
//   longer) bridges each corner standoff out to the socket collar pad,
//   bracing the leg where the angled socket cantilevers off the flat
//   flange.  Aimed at az 33 -- the only clear lane through the congested
//   corner (rope hole at [65,85], fins at -25 and +35): it clears the
//   rope-hole top (~1.7 mm) on its inboard edge and fuses with fin 2 on
//   its outboard edge into one combined buttress.  Tip lands on the pad
//   deck (78.3, 101.9).  Wholly outboard of the battery (X >= 51.5 vs
//   battery |X| <= 48) and below the standoff tops, so no interference.
//   See the [Root gusset ribs] parameter block for all clearance math.
//
// rev 5 (user request): SECOND gusset rib per leg.  Adds a fin on the
//   direct standoff -> socket-root line (az 15) that runs OVER the rope
//   hole (user explicitly OK'd crossing the holes).  rope_cuts still
//   bores its 6 mm hole through the rib -> a reinforced eyelet.  Fills
//   the gap between fin -25 and the rev-4 rib (az 33).  Same fin-style
//   construction; GUSSET_RIBS is now a [az,len,w,ridge] list (2 entries).
//   Tip (80.5, 92.3), on the pad; all other clearances as the rev-4 rib.
//
// rev 6 (user request): both gusset ribs THINNER (W 6.5/6.0 -> 4.5) and
//   EXTENDED to the collar/barrel edge (len 32/30 -> 37.5/34.5) so they
//   reach out to where the strut tube inserts, feathering into the collar
//   blend.  Tips kept at X <= 85 (still on the pad deck) so the rib base
//   never floats off the collar.  See [Root gusset ribs] for the math.
//
// rev 7 (user request): LEG-STABILITY GUSSET BEEF-UP (top face).  The
//   user wants stiffer legs.  Design finding this rev: the socket BARREL
//   itself is a poor place to add material -- it is already a 5.8 mm-wall
//   billet wrapped by the collar at the root (a fin hugging it is
//   geometrically buried and adds ZERO volume, verified on the STL), and
//   any fin further down the leg runs into the pinch-clamp grip zone
//   (slot + ears at stations 20/34) where extra hoop stiffness fights the
//   weak M4-NYLON clamp bolt and could spoil the CF-tube grip.  So the
//   stiffening goes where it does real work and touches nothing critical:
//   the TOP-face gusset ribs that tie each leg's collar back into the
//   corner standoff (the nearest plate bolt) -- the direct leg -> plate
//   load path.  Changes to GUSSET_RIBS: both existing ribs WIDENED
//   (rib A 4.5 -> 6.5, rib B 4.5 -> 7.0) and their ridge raised 11 -> 12;
//   a THIRD rib added at az 24 (len 36, w 6.5) threading the direct
//   standoff -> socket-root lane between the old az 15 and az 33 ribs, so
//   the three now merge into one gusset fan off the standoff.  All tips
//   still land at X <= 85 on the pad deck.  As in rev 6 the ribs live
//   ABOVE the flange-top plane and simply BRIDGE OVER the rope-hole /
//   deck-port openings (which stop at that plane) -- nothing is bored
//   through, so no clearance to those holes is required.  Ribs sit below
//   the standoff tops (ridge 12 vs standoff 22.49) and outboard of the
//   battery (X >= ~55 vs |X| <= 48) -- zero interference, no clamp
//   interaction, and they print exactly as the existing standoff fins do
//   (no new supports).  STIFFNESS-FIRST (user's call): this rev ADDS
//   material -- the ~30 % aero weight target is intentionally NOT held.
//   New STL volume 326.7 cm3 (25.8 % lighter than the rev 8 baseline
//   440.3 cm3; +6.2 cm3 vs the TRUE rev-6 figure 320.5 -- the old header's
//   305 was the rev-2 baseline, before rev 3-6 added the ears + ribs).
//   Footprint unchanged: the ribs stay within the barrel's Y envelope
//   (bed still ~259 x 224 mm, height ~78.8 mm).
//
// NOT touched (strength- or fit-critical, per rev 2-8 history):
//   SOCKET_OD 32 barrel + 4.5 floor + SOCKET_L, ear bosses/root
//   fillets (rev 7), fin azimuths/profile (rev 5/6), all coves (rev 8,
//   fully parametric -- they follow the slimmed pad automatically),
//   RAIL_T, standoff base fillets, FLANGE_T (battery plane), all
//   fastener stacks, battery keep-out.
//
// PRINT  Same plan as rev 8: modeled +Z up, PRINTED UPSIDE-DOWN (flip
//        180 deg in the slicer; 8 standoff tips on the bed).  Bed
//        footprint ~259 x 224 mm, height ~78 mm.  FULL supports under
//        the flange underside + socket blind floors + ear bosses
//        (MANDATORY, unchanged); support BLOCKER over the pinch slots.
//        NEW in this rev: the corner-shell voids open TOWARD THE PRINT
//        TOP -- support-free, keep auto-supports out of them with a
//        blocker if the slicer tries; rail spar windows print as
//        horizontal bridges (cosmetic sag OK, no reaming needed -- they
//        are not bores); flange slots print as vertical walls.  Ear
//        bolt bores: ream to 4.5 mm post-print (rev 3, M4 nylon); the
//        hex-nut pockets print as a downward-facing (in the flipped
//        orientation, UPWARD) cavity in the far ear -- support-free,
//        drop the nut in before threading the bolt.
//        REV 7: the widened / added top-face gusset ribs print exactly as
//        the existing standoff fins -- ridge lines on the (flipped:
//        downward-facing) flange top, no new supports.
//        PETG 235/80, 0.24 mm layers, 5 perimeters, 40-50 % gyroid.
//
// COORDS  +X drone right, +Y drone forward, +Z up toward the plate.
//         Flange spans Z = -28.44 .. -22.49.  Socket roots at
//         [+/-88, +/-94, -33.94] (identical to the rev 8 parent);
//         axes 65 deg down-outboard (rev 2), mouths at
//         [+/-105.75, +/-94, -72.00].
//
// HARDWARE  Plate stack unchanged: 8x M3x35 SHCS + nylock.  PINCH CLAMP
//           (rev 3): 8x M4 NYLON pinch bolts (~M4x20) + 8x M4 NYLON hex
//           nuts, captive in the far-ear hex pockets -- no heat-set
//           inserts anymore.  ALL nylon/brass/aluminum -- NO steel, NO
//           zinc (magnetometer hygiene, whole airframe).
//
// COMPANION PARTS  20 mm OD CF strut tubes down to
//           landing_gear_skid_joint.scad.  !! rev 2: that part (and the
//           _rounded variant) still carry STRUT_ANGLE = 60 -- they must
//           be bumped to 65 to match this file before printing a set.
//
// AuPt Industries LLC - rev 7 - 2026-07-19
// =====================================================================


/* [Output] */
PART = "main";                 // "main" | "preview"


/* [Battery - reference only] */
BAT_L = 215.9;
BAT_W = 96;
BAT_H = 69;
// rev 2: the pack moves AFT to trim the nose-down moment the single boom +
// sensor puts on the airframe.  Nothing is cut from this number directly --
// it is what STRAP_Y, AFT_EXT and the BOOM_STAYS keep-out note are all
// derived from, and it is what the preview draws.
//   shifted pack: Y +62.05 .. -152.95, |X| <= 48, Z -28.44 .. -97.44
//   aft tray tip -177.5   -> 24.55 mm of deck past the pack's aft face
//   boom clamp root +112  -> 49.95 mm clear of the pack's fore face
// Ceiling on this number is AFT_EXT: the deck ends at 102.5 + AFT_EXT and
// the pack's aft face at 107.95 + BAT_SHIFT, so BAT_SHIFT <= AFT_EXT - 5.45
// keeps the pack under the deck.  At AFT_EXT 75 that is 69.55 mm.
BAT_SHIFT = 45;


/* [Drone mount - carried over verbatim from battery_cradle_landing_gear.scad rev 8] */
INNER_DX      = 103;           // corner pair X-spacing  (H-A and E-D)
INNER_Y       = 84.49;         // corner pair Y          (derived from A-B = 74.5)
MIDDLE_DX     = 105.4;         // middle pair X-spacing  (G-B and F-C)
MIDDLE_X      = MIDDLE_DX/2;   // +/-52.7
MIDDLE_Y_HALF = 10;            // middle pair half-Y    (B-C = 20 / 2)
PLATE_T       = 3.55;
BOLT_D        = 3.6;           // M3 shaft clearance
CBORE_D       = 6.0;           // M3 socket head + slop
CBORE_H       = 2.0;           // shallow recess
STANDOFF_H    = 22.49;         // wire-cover clearance stem
STANDOFF_D    = 10;


/* [Boom clamps - 14 mm CF tube, 30 deg below horizontal] */
BOOM_CLAMPS   = true;          // master switch for the whole boom feature
BOOM_END      = 1;             // rev 2: ONE clamp only.  +1 = the +Y
                               // (forward) nose, -1 = the -Y nose.  The
                               // OTHER end gets the battery-shift
                               // extension instead -- see [Tray ends].
BOOM_TUBE_OD  = 14;            // reference only
BOOM_BORE_D   = 14.4;          // 14 mm CF tube + 0.4 FDM clearance (same
                               // convention as SOCKET_BORE_D 20.4 for 20 mm)
BOOM_CLAMP_OD = 24;            // 4.8 mm wall around the bore
BOOM_CLAMP_L  = 34;            // grip length along the tube
BOOM_ANGLE    = 30;            // deg BELOW horizontal, splaying outward
BOOM_Y0       = 112;           // axis root Y.  MUST stay > 107.95 -- that is
                               // the battery's Y extent and the clamp hangs
                               // below the tray, in the battery's Z band.
BOOM_Z0       = -36;           // axis root Z (see header item c for why)
BOOM_SLOT_W   = 2.2;           // pinch slot width
BOOM_EAR_Z    = [9, 25];       // ear stations along the tube (of 34)
BOOM_EAR_BOSS_D   = 14;
BOOM_EAR_T        = 9;         // ear plate thickness
BOOM_EAR_STANDOFF = 3;
BOOM_EAR_FILLET_D = 18;        // barrel-blend disk, no reentrant notch
BOOM_BOLT_D   = 3.4;           // M3 brass or nylon pinch bolt
BOOM_NUT_AF   = 5.5;           // M3 hex nut across flats (DIN 934)
BOOM_NUT_CLEAR = 0.35;
BOOM_NUT_DEPTH = 3.2;
// Pylon: a pad let into the tray underside, hulled to the barrel root so the
// wedge between tray and clamp is filled rather than left as a step.
BOOM_PYL_W    = 22;            // pad width in X (clamp barrel is 24 wide)
BOOM_PYL_Y    = [110, 126];    // pad extent in Y
BOOM_PYL_R    = 5;
BOOM_PYL_DROP = 2;             // how far the pad hangs below the tray
BOOM_ROOT_SLICE = 14;          // length of barrel used as the hull generator
BOOM_HULL_INSET = 1.5;         // the pylon's hull generator is this much
                               // SMALLER than the barrel.  Using the barrel
                               // diameter makes the hull exactly TANGENT to
                               // it, which produces a self-touching seam --
                               // measured at 29 extra multiplicity-4 edges
                               // before this was added.  Insetting puts the
                               // generator strictly inside the barrel so the
                               // union is a clean intersection instead.
                               // Same erosion trick corner_void_neg() uses.
// rev 2 BOOM STAYS -- the "more connected" fix.  Two ribs on the tray
// UNDERSIDE running from the clamp pylon out to the rail/collar-pad
// junction directly over each socket root, so the boom's load reaches the
// legs through a rib instead of through 5.95 mm of flange skin.  Constant
// depth, round plan ends, built as one hull per side.
// !! KEEP-OUT EXCEPTION.  These sit below Z_FLANGE_BOT at |X| < KEEPOUT_X,
//    which the inherited keepout_clip() forbids -- so they are unioned
//    OUTSIDE that clip, exactly as boom_pylon_pos() already is.  What makes
//    it legal is BAT_SHIFT: with the pack 45 mm aft its fore face is at
//    Y 62.05, and the stay's lowest reach at X 55 is Y 95.3 -> 33.2 mm
//    clear.  WITH AN UNSHIFTED PACK THEY WOULD FOUL IT BY ~12 mm.  If you
//    ever set BAT_SHIFT back toward 0, set BOOM_STAY_OUT = [61, 112] --
//    that version clears the unshifted pack (110.9 vs 107.95) at the cost
//    of landing on bare flange 4 mm short of the collar pad.
BOOM_STAYS    = true;
BOOM_STAY_IN  = [13, 120];     // inboard end, plan, on the pylon flank
BOOM_STAY_OUT = [61.5, 94];    // outboard end, plan.  Straddles the rail /
                               // collar-pad inboard face (RAIL_X0 61) at
                               // the socket root Y, so the rib dies into
                               // the corner block right over the leg.
                               // Held at 61.5 rather than further outboard
                               // because corner_void_neg() hollows that
                               // block from X 64 outward -- a stay centred
                               // past 61.5 would have its tip eaten by the
                               // shell void.  Rope hole [65, 85] reaches
                               // Y 88; the stay's rounded end stops at
                               // 91.5 -> 3.5 mm clear.
BOOM_STAY_T   = 5;             // rib thickness (plan width)
BOOM_STAY_D   = 9;             // depth below the flange underside; the
                               // rail beside it is RAIL_T 10 deep, so the
                               // rib never stands proud of the rail line


/* [Tray ends - rev 2: ASYMMETRIC.  Boom nose one end, battery-shift
   extension the other] */
// FORE = the BOOM_END nose.  rev 1 tapered it to +/-34, which left the
// clamp hanging off a narrow tongue pinched between two lightening bays.
// rev 2 opens it to +/-52 and moves the bays outboard, so the deck around
// the pylon is continuous from rail to rail -- this plus BOOM_STAYS is the
// "more connected" change the user marked in red.
FORE_EXT      = 30;            // tip at Y 132.5 (unchanged from rev 1)
FORE_FULL_L2  = 114;           // !! THE ACTUAL FIX.  rev 1 hulled the core
                               // rrect straight to the tip rect -- and the
                               // core rrect is only PLAT_W wide out to
                               // Y 92.5, because PLAT_R 10 rounds its own
                               // corner off from there.  So the nose was
                               // already down to X 60.75 by Y 102.5 before
                               // the taper even started, which is why the
                               // clamp looked like it was hanging off a
                               // tongue.  A second full-width generator
                               // 2*114 long holds +/-70.7 out to Y 104 --
                               // i.e. past the corner blocks (pad Y 80..108)
                               // -- so the nose leaves the corners at full
                               // width and only then tapers.
FORE_HALF_W   = 58;            // rev 2: 34 -> 58 plan half-width at the tip
FORE_R        = 14;            // tip corner rounding
// Lightening bays in the boom nose, [x, y, w, l, r].  Squeezed between two
// moving boundaries -- the taper coming IN (edge 67.1 at Y 112, 60.7 at
// 120, 54.3 at 128) and the boom stay running OUT (its outboard face is at
// X 33.8 at Y 112, 18.4 at Y 120).  These sit in the gap: >= 4.2 mm of
// perimeter frame at the worst point (Y 124) and >= 6.2 mm to the stay.
FORE_CUTOUTS = [
    [ 46, 119, 16, 18, 7], [-46, 119, 16, 18, 7],
];

// AFT = the end with the boom REMOVED, extended so the pack can move back.
// Full PLAT_W width is held out to Y -128 (that is what backs the aft strap
// slot and lets the side rail run that far), then the plan tapers to the
// tip.  AFT_EXT 75 puts the tip at Y -177.5, which is 24.55 mm past the
// shifted pack's aft face -- the same overhang rev 1 had at the fore end.
AFT_EXT       = 75;            // rev 2: 30 -> 75.  Tip at Y -177.5.
AFT_FULL_L2   = 138;           // half-length of the full-width section;
                               // with PLAT_R 10 the plan holds +/-70.7
                               // out to Y -128
AFT_TIP_HALF_W = 46;           // plan half-width at the tip
AFT_R         = 14;            // tip corner rounding
// Lightening bays in the aft extension, [x, y, w, l, r].  The extension is
// 34 cm3 of raw deck; these take ~25 cm3 of it back out.  Sized against the
// measured aft taper (edge 70.7 at Y -128, 66.0 at -138, 57.3 at -151,
// 51.2 at -160, 43.1 at -172):
//   bay 1  between the corner blocks and the aft strap slot.  Outer edge
//          X 42 vs the slot's inner face 50.6 -> 8.6 mm web.
//   bay 2  the main tip bay.  Outer edge 44 vs the taper's 53.9 at its
//          aftmost point (Y -156) -> 9.9 mm frame.
//   bay 3  a stadium in the last 15 mm, clear of the tip radius.
// Ribs between bays: 8 mm at Y -133, 6 mm at Y -159.
AFT_CUTOUTS = [
    [0, -118, 84, 22, 10],
    [0, -146, 88, 20, 10],
    [0, -169, 56, 14,  7],
];
END_SCALLOPS  = false;         // OFF -- see rev 1 header item a


/* [Platform outline] */
FLANGE_T     = 5.95;
FLANGE_EXT_X = 18;
FLANGE_EXT_Y = 18;
PLAT_R       = 10;             // aero rev 1: 5 -> 10, softer outline corners
END_LOBE_R   = 18;             // organic lobe around each corner bolt


/* [Aero lightening - flange openings] */
// Rounded slots [x, y, w, l, corner_r] replacing the rev 8 hex cutouts.
// Clearances (verified by hand, see header item 1): center slot edge
// X 41 vs middle-standoff fillet footprint edge 43.7 (2.9 mm) and cbore
// edge 49.7 (8.9 mm); row-2 slot edge X 46 vs strap slot inner face
// 50.6 (4.6 mm full-thickness web -- the lightly-loaded inboard side of
// the strap bridge); row-3 slot corner (31, 74.5) vs corner lobe
// (22.8 mm to lobe centre, r 18 -> 4.8 mm margin) and vs branding caps
// (~77+) 2.5 mm.
LIGHT_CUTOUTS = [
    [  0,   0, 82, 56, 18],    // central bay
    [  0,  47, 92, 26, 11],    // fwd bay (between center rib and straps)
    [  0, -47, 92, 26, 11],    // aft bay
    [  0,  70, 62,  9,  4.5],  // fwd accent slot (below brand zone)
    [  0, -70, 62,  9,  4.5],  // aft accent slot
];
// Top-face relief pods -- shallow recessed panels milled into the
// flange TOP face outboard of the strap slots (over the rail band, so
// a full built-up section remains beneath).  2.8 deep, 3.15 mm skin
// left.  Margins: strap slot outer face X 53.6 -> 3.4 mm; flange edge
// 70.7 -> 3.7 mm; rope holes at |Y| 85 far clear.  Print: floors sit
// on the same supports-everywhere region as the rest of the flange top.
TOP_PODS = [ [62, 47], [-62, 47], [62, -47], [-62, -47] ];
TOP_POD_W = 10;
TOP_POD_L = 22;
TOP_POD_R = 4;
TOP_POD_DEPTH = 3.0;

// Deck ports: one small rounded through-port per corner block deck,
// opening into the shell void -- inspection / drainage / a way to dig
// support material out if any sneaks in.  Sits in the fin-free deck
// zone (fin 2's path crosses X 72..82 at Y >= 98.8, port stays at
// Y <= 92.5 -- > 6 mm margin; fins 1/3 never enter the zone).
DECK_PORT_POS = [77, 88];      // canonical (+X,+Y); four_corners() mirrors
DECK_PORT_W = 10;
DECK_PORT_L = 9;
DECK_PORT_R = 3.5;
// End scallop: smooth concave arc waisting each Y-end of the flange
// between the corner lobes.  Chord half-width / sagitta; the cut circle
// radius + centre are derived (see derived section).  Clears the corner
// lobes by 7.7 mm and the branding box by ~4.5 mm (verified by hand).
SCALLOP_HALF_CHORD = 33;
SCALLOP_SAG        = 14;


/* [Aero lightening - rail spar windows] */
// Stadium windows through the rail (world X direction), full-round
// ends, centred on the rail's Z mid-plane: solid rail -> top/bottom
// chord spar.  Chords (RAIL_T - H)/2 = 2.5 mm; posts between windows
// 8 mm; outermost window edge Y 71, collar zone starts 76.  Window top
// edge sits 0.5 mm below the rail cove's lowest reach (verified:
// -30.94 vs -30.44).
RAIL_WIN_Y = [-60, -30, 0, 30, 60];   // window centres along Y, per rail
// rev 2: one extra window in the aft rail extension.  Only one fits: the
// run is -102..-126 and a window is 24 long, so a second would either
// breach the rail end or leave a sub-3 mm post.  Leaving -102..-126 SOLID
// is the right call anyway -- that block is directly under the aft strap
// slot at -123.
AFT_RAIL_WIN_Y = [-90];
RAIL_WIN_L = 24;                      // stadium overall length (Y);
                                      // 6 mm posts between windows
RAIL_WIN_H = 5.5;                     // stadium height (Z); end r = H/2;
                                      // chords (RAIL_T - H)/2 = 2.25,
                                      // window top -30.69 stays below
                                      // the rail cove reach (-30.44)


/* [Aero lightening - corner shell voids] */
// Each corner block is hollowed from its bottom (pad-floor) face into a
// shell.  In the flipped print orientation the mouth faces up --
// support-free.  Keep-outs inside the void (see corner_void_neg()):
// full barrel + 0.5 margin, wing sector + margin, rope-hole boss tube,
// deck web under the fin landing zone.
VOID_WALL     = 2.5;    // perimeter wall left standing (pad sides)
VOID_DECK_WEB = 2.8;    // web left under the collar deck / flange top
VOID_R        = 6;      // void plan-corner rounding
VOID_BARREL_CLEAR = 0.5;// void never comes closer than this to the
                        // barrel OUTER surface -- the 5.8 mm barrel
                        // wall (leg strength, rev 2) is never thinned
VOID_ROPE_WALL = 3.0;   // closed boss tube left around each rope hole


/* [Cutouts - retired] */
// The rev 8 hex CUTOUTS table is replaced by LIGHT_CUTOUTS above; hex
// cutter kept out of this file entirely (aero: no polygonal corners).


/* [Strap slots - rev 2: RE-SITED for the aft battery shift] */
// Two 7/8" nylon straps.  Each strap runs up through the +X slot, ACROSS
// THE TRAY TOP, down through the -X slot and around the pack underneath --
// so the crossing lane on the tray top has to miss every standoff.
// KEEP-OUT ARITHMETIC (this is what forces the numbers below):
//   middle standoffs [+/-52.7, +/-10] with the d1 18 cone -> Y -19..19
//   corner standoffs [+/-51.5, +/-84.49], same cone     -> Y 75.49..93.49
//   a slot is STRAP_W 24 long in Y, so its CENTRE must sit 12 mm clear of
//   both bands: |Y| in (31, 63.49), or |Y| > 105.49 with deck to spare.
// rev 1's +/-47.24 was symmetric about a CENTRED pack.  With the pack
// BAT_SHIFT 45 mm aft its centre is Y -45, and the ideal +/-47.24 pair
// would land at +2.24 / -92.24 -- the first straight through the middle
// standoffs, the second straight through a corner standoff.  Neither is
// buildable.  The pair below is symmetric about Y -45 at +/-78 instead:
//   +33  -> in the (31, 63.49) window, 2 mm clear of the middle-standoff
//           cone; 29 mm inboard of the shifted pack's fore face
//   -123 -> out in the aft extension, 17.5 mm clear of the corner-standoff
//           cone, backed by the aft rail (which runs to -126), and 30 mm
//           inboard of the shifted pack's aft face
// Wider grip than rev 1 (156 mm apart vs 94.5) and better placed on the
// pack (30 mm from each end vs 61.7).
STRAP_W      = 24;
STRAP_H      = 3;
STRAP_X      = 52.1;
STRAP_Y      = [33, -123];     // rev 2: was +/-47.24


/* [Rope holes - carried over verbatim] */
ROPE_HOLE_D = 6;
ROPE_HOLES = [
    [-65,  85], [ 65,  85],
    [-65, -85], [ 65, -85],
];
ROPE_HOLE_PP = [65, 85];       // the canonical (+X,+Y) rope hole -- used
                               // by the corner void's boss keep-out
                               // (four_corners() mirrors it to the rest)


/* [Landing gear sockets - design-memo numbers, locked, verbatim] */
SOCKET_ANGLE   = 65;           // deg from HORIZONTAL -- rev 2: 60 -> 65
                               // per user (steeper legs).  Everything
                               // downstream (SOCK_ROT_Y, collar hull,
                               // shell-void keep-outs, rope-tunnel
                               // depth) derives from this parameter.
SOCKET_OD      = 32;           // wall 5.8 mm -- strength upgrade, locked
SOCKET_L       = 42;           // along the socket's own axis
SOCKET_BORE_D  = 20.4;         // 20 mm CF strut tube + FDM clearance
FLOOR_T        = 4.5;          // blind floor at the root end
SOCK_ROOT_X    = 88;
SOCK_ROOT_Y    = 94;
SOCK_ROOT_Z    = -33.94;


/* [Pinch clamp - rev 3: M4 nylon bolt + captive nut, beefier ears] */
SLOT_W   = 2.5;
EAR_BOSS_D = 18;               // rev 3: 15 -> 18 (more substantial ear)
EAR_THICK  = 12;               // rev 3: 10 -> 12 (thicker plate, more
                               // bearing area under the nut/bolt head)
EAR_STANDOFF = 4;
EAR_ROOT_FILLET_D = 24;        // rev 3: 20 -> 24 (bigger barrel-blend
                               // disk -> stiffer ear root, no notch)
EAR_Z_POS  = [20, 34];
// rev 3: M3 brass heat-set insert -> M4 NYLON bolt + captive M4 NYLON
// hex nut.  The bolt runs through both ears (local +Y); a hex pocket in
// the far (+Y) ear traps the nut against rotation, so you tighten from
// the bolt-head side only.  All-nylon is even BETTER for magnetometer
// hygiene than the old brass (zero ferrous, zero permeability either
// way, but no metal near the sensor at all now).
EAR_HOLE_D  = 4.5;             // M4 nylon shaft clearance (model value;
                               // ream to 4.5 post-print if it closes up)
EAR_NUT_AF     = 7.0;          // M4 hex nut width across flats (DIN 934)
EAR_NUT_CLEAR  = 0.4;          // print clearance on the flats (per side
                               // total) so the nut drops in but can't spin
EAR_NUT_DEPTH  = 4.0;          // pocket depth: a full M4 nut (3.2 mm)
                               // seats flush + slop; bump to 5.5 for a
                               // nyloc lock nut


/* [Gussets - keep-out and side rails, carried over verbatim] */
KEEPOUT_X = 55;                // HARD battery keep-out: no material
                               // below Z_FLANGE_BOT with |X| < 55
RAIL_X0 = 61;                  // aero rev 1: 58 -> 61 (rail narrowed
                               // 12.7 -> 9.7 wide; the old 58 was a
                               // clearance bound, not a structural
                               // number -- the middle-bolt counterbore
                               // clearance IMPROVES 2.3 -> 5.3 mm, and
                               // the rope holes at |X| 65 stay fully
                               // enclosed inside the 61..70.7 band)
RAIL_Y0 = -SOCK_ROOT_Y;
RAIL_Y1 =  SOCK_ROOT_Y;
RAIL_T  = 10;                  // rev 4 reinforcement height KEPT -- the
                               // spar windows live between full-height
                               // chords instead of shaving the section
RAIL_TAB_OVERSHOOT = 6;
RAIL_EDGE_R = 3;
// rev 2: the aft rail RUNS ON past its rev 1 end (-100) into the battery-
// shift extension, so the aft strap slot at Y -123 is backed by a 10 mm
// deep spar instead of bare 5.95 mm flange skin.  It stops at -126 because
// the flange's own plan corner arc (centre [60.7, -128], r 10) starts to
// curve inboard there -- run it further and the 70.7 outboard face would
// hang off the edge of the deck.  The FORE rail is untouched.
AFT_RAIL      = true;
AFT_RAIL_Y1   = -126;


/* [Root collar - pad slimmed, aero rev 1] */
// The rev 4-8 pad (X1 96, Y half 18, R 12) was sized when the block was
// a solid billet; as a 2.5 mm-walled shell the same footprint is dead
// volume.  Slimmed to X1 86 / Y half 14 / R 6 -- still wraps the full
// barrel root circumference (the hull does that regardless of pad
// size), still spans flange-bottom to flange-top (rev 4 ledge fix
// kept), still shares the rail's inboard face.  Fins 2/3 are shortened
// in step so their tips keep landing ON the pad deck (see FINS).
COLLAR_PAD_X0 = RAIL_X0;
COLLAR_PAD_X1 = 86;            // aero rev 1: 96 -> 86
COLLAR_PAD_Y_HALF = 14;        // aero rev 1: 18 -> 14 (pad Y 80..108)
COLLAR_PAD_R = 6;              // aero rev 1: 12 -> 6
COLLAR_Z_MAX = 10;             // aero rev 1: 14 -> 10 -- slimmer hull
                               // blend; first ear boss starts at local
                               // z 16, so the rev 8 clamp-safety buffer
                               // grows 2 -> 6 mm

/* [End wing - slimmed fairing, aero rev 1] */
WING_T         = 3.8;          // aero rev 1: 6 -> 3.8
WING_ARC       = 95;           // aero rev 1: 130 -> 95; ears occupy
                               // azimuth 180 +/-20, wrap edge now at
                               // +/-47.5 -> 112.5 deg clamp buffer
WING_SOCK_FRAC = 0.65;         // aero rev 1: 0.85 -> 0.65
WING_TAPER     = 4;


/* [Standoff fins - carried over verbatim from rev 5/6] */
FIN_W            = 4;
FIN_Z_MAX        = -1.0;
FIN_OUTER_SLIVER = 0.4;
FIN_INNER_R      = 5;
FIN_EMBED        = 1.5;
FIN_RIDGE_H   = 8;
FIN_TAPER_IN  = 6;
FIN_TAPER_OUT = 6;
// aero rev 1: fins 2/3 shortened 44 -> 36 and 30 -> 24 to keep landing
// ON the slimmed pad deck (same rev 5/6 design intent: reach across the
// corner block).  Tip-corner math re-verified by hand for the new pad
// (X 61..86, Y 80..108, R 6):
//   fin 2 (35 deg, 36): tip (81.0, 105.1); worst tip corner
//     (82.2, 106.7) -> 5.2 mm from the (80, 102) R6 corner-arc centre,
//     inside.  fin 3 (60 deg, 24): tip (63.5, 105.3); worst corner
//     (61.8, 106.3) -> 4.8 mm from the (64, 102) corner centre, inside.
//   fin 1 unchanged (flange-edge-limited, not pad-limited).
// Rope-hole clearance is unchanged by length (azimuths untouched).
FINS = [ [-25, 20], [35, 36], [60, 24] ];


/* [Root gusset ribs - leg stability ridges, standoff -> collar/barrel] */
// Slim buttresses in the standoff-fin style (same rev 5/6 three-zone
// ridge profile), each bridging the corner standoff out to the socket
// collar to brace the leg where the angled socket cantilevers off the
// flat flange -- the real stress concentration.
// Each entry: [azimuth_deg, length, width, ridge_height].
//   rib A (az 33): threads the inboard lane past the rope hole [65,85]
//     (inboard edge Y ~= 90.6 at X 65, ~2.6 mm clear) and fuses with
//     fin 2 into one buttress.  rev 6: len 32 -> 37.5 so the tip reaches
//     the forward pad edge; tip (83.0, 104.9), still inside the pad
//     (X 61..86, Y 80..108).
//   rib B (az 15): the direct standoff -> socket-root line; grazes the
//     top of the rope hole (user OK'd crossing holes).  rev 6: len 30 ->
//     34.5 so the tip reaches the pad's outboard (barrel) edge; tip
//     (84.8, 93.4), where it feathers into the collar/barrel blend.
// rev 6 also thins both ribs (W 6.5 / 6.0 -> 4.5) per user.  NOTE the
// rope-hole and deck-port cuts both stop at the flange-top plane, and the
// ribs live ABOVE it, so the ribs are NOT bored through -- they simply
// bridge over those openings (which stay open below).  All tips stay at
// X <= 85 so the rib base always lands on the pad deck (collar top = flange
// top there); running onto the barrel root (X > 86, where the collar top
// drops below the flange plane) would float the rib -- deliberately avoided.
// Both sit at X >= 51.5, wholly outboard of the battery (|X| <= 48) and
// below the standoff tops (ridge 12 vs standoff 22.49) -- no interference.
// rev 7: both ribs WIDENED and ridge raised 11 -> 12, and a THIRD rib
// added at az 24 (the direct standoff -> socket-root lane, between the old
// 15 and 33) so the three merge into one gusset fan off the corner
// standoff -- the leg-stability beef-up.  All tips still land at X <= 85:
//   rib A az33 len37.5 -> tip (82.95, 104.91); rib C az24 len36 -> tip
//   (84.39, 99.13); rib B az15 len34.5 -> tip (84.82, 93.42).  The ribs
//   bridge OVER the rope-hole/deck-port openings (both stop at the
//   flange-top plane), so widening them past those holes is free -- no
//   bore, no clearance needed.  Ridge 12 < standoff top 22.49; inner
//   bases at X ~55 stay outboard of the battery (|X| <= 48).
GUSSET_RIBS = [
    [33, 37.5, 6.5, 12],  // rib A: widened 4.5->6.5, to fwd pad / fin 2
    [24, 36.0, 6.5, 12],  // rib C (rev 7): mid-fan, direct standoff->collar
    [15, 34.5, 7.0, 12],  // rib B: widened 4.5->7.0, to the barrel edge
];


/* [Upper tie plates - rev 2: flat drillable plate + gusset webs] */
// rev 2 replaces the rev 1 post: a FLAT PLATE bearing on the drone plate
// underside, braced down to the collar pad by three gusset webs, with NO
// pre-made bolt hole -- the user drills it in situ to whatever frame hole
// actually exists.  Access is from INBOARD (-X): the webs form a U-channel
// open on that side, so a nut and driver reach the plate underside.
//
// PLATE  spans TIE_PLATE_X x TIE_PLATE_Y with the TOP FACE ON Z = 0, i.e.
// flat against the plate underside, thickness TIE_PLATE_T downward.
// 26 x 28 mm of drilling target -- anywhere in it is backed by 7 mm of
// PETG.  Corners rounded TIE_PLATE_R (aero house style, no sharp corners).
//
// WEBS  each entry is [[x0,y0],[x1,y1]] -- a wall of TIE_WEB_T running
// between those two plan points, full height from the collar pad deck
// (Z_FLANGE_TOP) up to the plate underside.  Ends are round in plan (built
// as a hull of two cylinders).  Default set:
//   WA  [72,85]->[84,85]   X-running, fore
//   WB  [72,103]->[84,103] X-running, aft
//   WC  [82,85]->[82,103]  Y-running, outboard closure over the socket
// The two X-running webs lie in the leg's own bending plane (the leg
// travels down-outboard in X-Z at Y 94), so they are the ones doing the
// structural work; WC ties their outboard ends together directly over the
// socket root and takes the compression.  Open inboard for access.
//
// CLEARANCES (verified by hand against the pad, X 61..86 / Y 80..108 R6):
//   every web end + half-thickness lands inside the pad -- worst case is
//   WB's outboard end, plan (84, 103) +/- 2.25, vs the pad's R6 corner arc
//   about (80, 102) which reaches X 85.04 at Y 105.25 -> 1.0 mm inside.
//   ROPE HOLE [65, 85]: the X-running webs start at X 72, so WA's rounded
//   end reaches X 69.75 vs the rope bore's edge at X 68 -> 1.75 mm clear;
//   the bore is not obstructed.
//   Corner standoff [51.5, 84.49] D10 reaches X 56.5 -- plate starts at
//   61, so 4.5 mm clear.  Battery |X| <= 48 vs plate X >= 61.
//   Socket barrel: its topmost point in the collar span is Z -27.17, i.e.
//   20 mm below the plate underside -- no interaction at all.
// !! The plate DOES pass 15.5 mm above the rope hole at [65, 85].  A rope
//    still threads and exits, but it now runs out sideways rather than
//    straight up.  Set TIE_PLATE_X = [68, 87] if you want the rope holes
//    completely in the clear (costs 7 mm of drilling target).
TIE_PLATES   = true;           // master switch for the whole feature
TIE_PLATE_X  = [53, 95];       // rev 6: 50 % wider (28 -> 42), same centre
                               // X 74, same thickness.  See the rev 6 note
                               // -- the inboard edge now MERGES with the
                               // corner standoff, deliberately.
TIE_PLATE_Y  = [70, 118];      // rev 7: 50 % wider in Y (32 -> 48), same
                               // centre Y 94, same thickness.  This is the
                               // axis the user marked in red -- the one
                               // rev 6 did NOT grow.  Pushes the part's Y
                               // bbox 110 -> 118; see the rev 7 note.
TIE_PLATE_R  = 6;              // plan corner rounding
TIE_PLATE_T  = 5;              // rev 3: 8 -> 5.  Thickness = drill depth.
                               // 5 mm still takes an M4 thread-forming
                               // screw (1.25x D) but is quick to drill and
                               // leaves a clean 5.49 mm open slot above the
                               // rev 7 fan ridges (top Z -10.49).
TIE_WEB_T    = 4.875;          // rev 5: 6.5 -> 4.875, i.e. 25 % narrower
                               // (user).  rev 4 had taken 4.5 -> 6.5.
                               // 4.5 would be a tidier multiple of a 0.45
                               // nozzle if you ever want it; 4.875 is the
                               // literal 25 % and is what is modelled.
TIE_WEB_X1   = 83.5;           // outboard end of the X-running webs.  Must
                               // stay <= ~83.5 so the rounded end lands on
                               // the collar pad (outboard edge X 86).
// rev 3 adds WM.  With the plate thinner (5) and wider (28 x 32) the old
// 3-web set left X 60..72 -- a 12 mm strip, 32 mm long -- cantilevered on
// nothing, right where a drilled screw is most likely to land.  WM runs
// inboard to X 64 along Y 94, which is the socket axis plane and therefore
// the single most useful web orientation on this corner.
// Every web end + half-thickness is checked against the collar pad
// (X 61..86, Y 80..108, R 6) -- worst case is the outboard ends at X 83.5,
// reaching X 85.75 vs the pad's straight edge at 86: 0.25 mm inside.
// (rev 2 ran these to X 84, i.e. 86.25 -- a 0.25 mm sliver hung over the
// pad edge.  Harmless, but pulled back now that it is being touched.)
// Bays stay OPEN INBOARD between every pair of webs, so nothing becomes a
// sealed cell -- verified by CGAL still reporting Volumes: 6.
// rev 4: inboard ends pulled back to keep the SAME clearances now that the
// webs are wider than rev 3's 4.5.  At rev 5's TIE_WEB_T 4.875 (half-width
// 2.4375) they buy margin rather than just holding station:
//   WA  X 72 -> 73  : rounded end reaches X 70.56, 2.56 mm clear of the
//                     rope bore's edge at X 68
//   WM  X 64 -> 65  : rounded end reaches X 62.56, 1.56 mm inside the pad
//                     edge at X 61
TIE_WEBS = [
    [[73,  85], [TIE_WEB_X1,  85]],  // WA  fore,   X-running (rope hole)
    [[65,  94], [TIE_WEB_X1,  94]],  // WM  middle, X-running, ON socket axis
    [[73, 103], [TIE_WEB_X1, 103]],  // WB  aft,    X-running
    [[82,  85], [82,         103]],  // WC  outboard closure, over the socket
];

// rev 4 (user request): OUTBOARD BUTTRESSES -- carry each X-running web on
// past the collar pad and down the leg toward the pinch clamps.  Each is a
// flat triangular gusset of TIE_WEB_T thickness lying in its own X-Z plane,
// hulled between three points:
//     A  [TIE_WEB_X1, Yw, TIE_PLATE_Z0]      the web's outboard end, at the
//                                            plate underside
//     B  [COLLAR_PAD_X1, Yw, Z_FLANGE_TOP]   the collar pad's outboard top
//                                            corner
//     C  the touchdown, ON the socket barrel surface, TIE_REACH_Z along the
//        socket axis and out on the EAR side -- computed per web so it
//        lands on the barrel at that web's Y (see tie_but_C()).
// Reach: the outboard end goes X 83.5 -> ~104-106, i.e. about 22 mm further
// out, ending roughly 8 mm short of ear 1's boss centre at X 114.6.
//
// !! WHY TIE_REACH_Z IS 9 AND MUST NOT BE RAISED MUCH.  Obstructions along
//    the leg, in local z from the socket root:
//        z 4.5..42  the pinch SLOT -- already splits the collar
//        z 10       collar wrap ends (COLLAR_Z_MAX)
//        z 14..26   ear 1 root fillet (EAR_Z_POS[0] 20 -/+ EAR_THICK/2)
//    The touchdown patch is a TIE_WEB_T coin, so it spans z = REACH +/- half
//    the web thickness.  At rev 5's 4.875 that is +/- 2.4375, so REACH 9
//    gives z 6.56..11.44 -> 2.56 mm clear of ear 1.  REACH 10 leaves
//    1.56 mm, REACH 11 leaves 0.56 mm, REACH 12 OVERLAPS by 0.44 mm.
//    Do not go past 11 -- and note this ceiling MOVES WITH TIE_WEB_T (it
//    was 10 at rev 4's 6.5).  Re-derive it if you change either.
// !! CLAMP INTERACTION, the rev 7 warning.  The rev 7 header rejects fins on
//    the barrel because they get buried and because hoop stiffness in the
//    grip zone fights the M4 NYLON pinch bolt.  This is accepted here, with
//    numbers: the collar ALREADY wraps and rigidly ties both barrel halves
//    to the pad over z 0..10, so the free clamping length today is z 10..42.
//    A touchdown patch ending at z 11.44 shortens that to ~11.44..42 -- a
//    1.4 mm reduction on a 32 mm grip.  The buttresses are NOT buried: they
//    stand clear above the collar shoulder over X 83.5..~88 and only meet
//    the barrel at C.  Azimuths are checked too: the Y 85 / 103 buttresses
//    touch down at barrel azimuth 214.2 / 145.8 deg, both 10 deg outside the
//    ear zone (180 +/- 24.2) and far from the wing (312.5..47.5).
//    The Y 94 buttress sits at azimuth 180, in the slot plane -- the pinch
//    slot therefore CUTS IT IN TWO (1.19 mm of wall each side of the 2.5 mm
//    slot at rev 5's TIE_WEB_T -- see the rev 5 note).  That is deliberate: it keeps the clamp free exactly the way the
//    slot already splits the collar.  Do not "fix" it by moving that web.
TIE_BUTTRESS   = true;
TIE_BUTTRESS_Y = [85, 94, 103];  // which X-running webs get carried outboard
TIE_REACH_Z    = 9;              // local z along the socket axis at touchdown
// rev 6: the buttress now also picks up the plate's NEW outboard edge, so
// the widened plate is not left cantilevering past the webs.  Each buttress
// is a 4-point hull: the web's outboard end and this point, both at the
// plate underside, then the pad corner, then the barrel touchdown.  The
// coin is TIE_WEB_T across, so sitting it half a thickness in from the plate
// edge makes the buttress finish exactly flush with it.
TIE_BUT_X1     = TIE_PLATE_X[1] - TIE_WEB_T/2;   // 92.5625 -> flush at 95
// Optional pilot hole.  Default OFF -- the whole point of rev 2 is that
// you drill it yourself once the real frame hole is known.  Set a diameter
// and a position to have it modelled instead.
TIE_PILOT_D   = 0;
TIE_PILOT_POS = [74, 94];


/* [Corner deck ports - retired in this fork] */
DECK_PORTS   = false;          // rev 7 deck ports sat at [77, 88], under
                               // the new tie structure -- switched off
                               // (see header item 4)


/* [Cove transitions - carried over verbatim from rev 8] */
COLLAR_COVE_R = 10;
RAIL_COVE_R = 2.0;
COVE_OVERLAP = 0.2;


/* [Branding - carried over verbatim] */
BRAND_TEXT  = "AuPt Industries";
BRAND_FONT  = "Helvetica";
BRAND_SIZE  = 7;
BRAND_DEPTH = 1.2;
BRAND_POS   = [0, 82];


/* [Preview] */
SHOW_REF_TUBES = true;
SHOW_REF_BATTERY = true;       // rev 2: ghost the pack in its shifted spot
REF_TUBE_LEN   = 120;


/* [Rendering] */
$fn = 96;
e = 0.01;


// -------- derived --------
PLAT_W = max(INNER_DX, MIDDLE_DX) + 2*FLANGE_EXT_X;      // ~141.4 mm
PLAT_L_BASE = 2*INNER_Y + 2*FLANGE_EXT_Y;                // ~205 mm
// rev 2: the tray is no longer symmetric in Y.  These are the two tip
// planes, signed in world Y.
FORE_TIP_Y = PLAT_L_BASE/2 + FORE_EXT;                   //  132.5
AFT_TIP_Y  = PLAT_L_BASE/2 + AFT_EXT;                    //  177.5 (magnitude)
PLAT_L     = FORE_TIP_Y + AFT_TIP_Y;                     //  310 overall
// Signed Y of the boom nose / of the extended nose, so every boom-side
// derivation follows BOOM_END without being re-authored.
BOOM_SIGN  = (BOOM_END >= 0) ? 1 : -1;

RAIL_X1 = PLAT_W/2;             // rail outboard face, flush with flange edge

Z_FLANGE_TOP = -STANDOFF_H;
Z_FLANGE_BOT = Z_FLANGE_TOP - FLANGE_T;

FIN_TALL_H = FIN_Z_MAX - Z_FLANGE_TOP;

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

// rev 2: driven by the explicit STRAP_Y list, not a +/- half-spacing.
SLOT_POSITIONS = [ for (sy = STRAP_Y) for (sx = [-STRAP_X, STRAP_X]) [sx, sy] ];

SOCK_ROOT = [SOCK_ROOT_X, SOCK_ROOT_Y, SOCK_ROOT_Z];
SOCK_ROT_Y = 90 + SOCKET_ANGLE;   // maps local +Z onto the SOCKET_ANGLE-
                                  // from-horizontal socket axis (rev 8
                                  // proof; th = 90 + A, NOT th = -A)

RAIL_Z0 = Z_FLANGE_BOT - RAIL_T;
RAIL_Z1 = Z_FLANGE_BOT;

COLLAR_PAD_Z0 = Z_FLANGE_BOT - RAIL_T;
COLLAR_PAD_Z1 = Z_FLANGE_TOP;

SLOT_REACH = SOCKET_OD/2 + EAR_STANDOFF + EAR_BOSS_D/2 + 2;

// rev 3: circum-diameter of the captive hex-nut pocket.  A cylinder with
// $fn = 6 is drawn to its across-CORNERS diameter, so scale the target
// across-FLATS up by 1/cos(30) to land the flats at EAR_NUT_AF + clear.
EAR_NUT_CORNER_D = (EAR_NUT_AF + EAR_NUT_CLEAR) / cos(30);

// Parametric worst-case collar depth (rev 3 formula, verbatim) -- the
// rope-hole tunnel floor.  COLLAR_Z_MAX 14 -> 10 makes this SHALLOWER
// (-50.60 vs rev 8's -54.06); still comfortably below COLLAR_PAD_Z0
// (-38.44), so the rope tunnels stay full-depth.
COLLAR_Z_DEEPEST = SOCK_ROOT_Z - (SOCKET_OD/2)*cos(SOCKET_ANGLE)
                                - COLLAR_Z_MAX*sin(SOCKET_ANGLE);

// rev 8 cove geometry (verbatim)
COVE_WALL_Y = SOCK_ROOT_Y - COLLAR_PAD_Y_HALF;   // 76
COVE_ARC_X0 = COLLAR_PAD_X0 + COLLAR_PAD_R;      // 70
COVE_ARC_X1 = COLLAR_PAD_X1 - COLLAR_PAD_R;      // 84
COVE_ARC_Y  = COVE_WALL_Y + COLLAR_PAD_R;        // 88
COVE_THETA_SAFE = 180 + acos((COVE_ARC_X0 - KEEPOUT_X)
                              / (COLLAR_PAD_R + COLLAR_COVE_R)) + 2;

// aero rev 1: end scallop cut circle -- radius/centre from chord +
// sagitta.  R = (c^2 + s^2) / 2s with c = half chord.  With the locked
// numbers: R = (33^2 + 14^2)/28 = 45.89, centre Y = 134.38.  Lobe
// clearance: |(51.5, 84.49) - (0, 134.38)| = 71.7 -> 7.8 mm outside
// the cut circle even including the 18 mm lobe radius; deepest reach
// Y 88.5 at X = 0 -> ~3 mm above the branding caps.
// !! rev 2: end_scallop_cuts() places its two cut circles at +/-SCALLOP_CY,
// i.e. it assumes a Y-SYMMETRIC tray.  The rev 2 tray is not symmetric, so
// this is now only valid for the fore tip and END_SCALLOPS must stay false.
// Re-enabling it needs a per-end centre, not one number.
SCALLOP_R  = (SCALLOP_HALF_CHORD*SCALLOP_HALF_CHORD + SCALLOP_SAG*SCALLOP_SAG)
             / (2*SCALLOP_SAG);
SCALLOP_CY = FORE_TIP_Y - SCALLOP_SAG + SCALLOP_R;

// ---- boom clamp axis (boom rev 1) ----
// rotate([-(90 + BOOM_ANGLE), 0, 0]) maps local +Z onto
// (0, cos BOOM_ANGLE, -sin BOOM_ANGLE) = outward and BOOM_ANGLE below
// horizontal.  The extra rotate([0, 0, -90]) spins the clamp about its own
// axis so the ears face inboard-down and the pinch bolt lies along world X.
BOOM_U   = [0, cos(BOOM_ANGLE), -sin(BOOM_ANGLE)];
BOOM_ROOT = [0, BOOM_Y0, BOOM_Z0];
BOOM_MOUTH = [0, BOOM_Y0 + BOOM_CLAMP_L*BOOM_U[1],
                 BOOM_Z0 + BOOM_CLAMP_L*BOOM_U[2]];
// Slot must fully split the ears, same derivation as the leg sockets.
BOOM_SLOT_REACH = BOOM_CLAMP_OD/2 + BOOM_EAR_STANDOFF + BOOM_EAR_BOSS_D/2 + 2;
BOOM_NUT_CORNER_D = (BOOM_NUT_AF + BOOM_NUT_CLEAR) / cos(30);
// A cylinder tilted by BOOM_ANGLE rises r*sqrt(1 - uz^2) above its axis, not
// r.  This is the number that decides how far the barrel bites into the tray.
BOOM_RISE      = (BOOM_CLAMP_OD/2) * sqrt(1 - BOOM_U[2]*BOOM_U[2]);
BOOM_BORE_RISE = (BOOM_BORE_D/2)  * sqrt(1 - BOOM_U[2]*BOOM_U[2]);

// ---- tie plate + gusset webs (braced rev 2) ----
TIE_PLATE_W  = TIE_PLATE_X[1] - TIE_PLATE_X[0];        // 26
TIE_PLATE_L  = TIE_PLATE_Y[1] - TIE_PLATE_Y[0];        // 28
TIE_PLATE_CX = (TIE_PLATE_X[0] + TIE_PLATE_X[1])/2;    // 74
TIE_PLATE_CY = (TIE_PLATE_Y[0] + TIE_PLATE_Y[1])/2;    // 94
TIE_PLATE_Z0 = -TIE_PLATE_T;                           // -7, plate underside
// Web height: pad deck up to the plate underside.
TIE_WEB_H    = TIE_PLATE_Z0 - Z_FLANGE_TOP;            // 15.49
// rev 4: socket axis unit vector (root -> mouth) and the EAR-side radial
// direction, both derived from SOCK_ROT_Y so they follow SOCKET_ANGLE.
//   AX_U   = (0.4226, 0, -0.9063) at 65 deg -- outboard and down
//   EAR_U  = (0.9063, 0,  0.4226) -- the barrel's top-outboard face, i.e.
//            the side the pinch-clamp ears are on (local -X)
AX_U  = [sin(SOCK_ROT_Y), 0, cos(SOCK_ROT_Y)];
EAR_U = [-cos(SOCK_ROT_Y), 0, sin(SOCK_ROT_Y)];

// Buttress touchdown for a web at world Y = Yw.  The barrel is a cylinder of
// radius SOCKET_OD/2 about the axis, and the axis lies in the plane
// Y = SOCK_ROOT_Y, so at an offset dy the radius still available in the
// EAR_U direction is sqrt(r^2 - dy^2).  This is what makes the Y 85 / 103
// buttresses actually LAND on the barrel instead of floating 2.4 mm off it.
function tie_but_C(Yw) =
    let(dy = Yw - SOCK_ROOT_Y,
        r  = sqrt(max(pow(SOCKET_OD/2, 2) - dy*dy, 1)),
        ax = [SOCK_ROOT_X + AX_U[0]*TIE_REACH_Z, 0,
              SOCK_ROOT_Z + AX_U[2]*TIE_REACH_Z])
    [ax[0] + EAR_U[0]*r, Yw, ax[2] + EAR_U[2]*r];

// Clear height between the plate underside and the rev 7 fan ridge tops
// (Z -10.49).  Positive = a real open slot rather than a sliver; it prints
// as a short horizontal bridge.
TIE_FAN_GAP  = TIE_PLATE_Z0 - (Z_FLANGE_TOP + 12);     // 5.49 at T = 5

// aero rev 1: corner shell void box (canonical +X,+Y corner)
VOID_X0 = RAIL_X0 + 3;                                  // 64 -- inboard wall
VOID_X1 = COLLAR_PAD_X1 - VOID_WALL;                    // 83.5 outboard
VOID_Y0 = COVE_WALL_Y + VOID_WALL;                      // 82.5 fore wall
VOID_Y1 = SOCK_ROOT_Y + COLLAR_PAD_Y_HALF - VOID_WALL;  // 105.5 aft wall
VOID_Z_TOP = Z_FLANGE_TOP - VOID_DECK_WEB;              // deck web above


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

// 2D rounded rectangle -- the aero flange openings (no polygon corners
// anywhere on this part).
module rrect2d(w, l, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r)])
                circle(r = r);
}

// four_corners(): one canonical (+X,+Y) child mirrored to all four
// corners -- no per-corner re-authoring (rev 8, verbatim).
module four_corners() {
    children();
    mirror([1, 0, 0]) children();
    mirror([0, 1, 0]) children();
    mirror([1, 0, 0]) mirror([0, 1, 0]) children();
}

module two_sides() {
    children();
    mirror([1, 0, 0]) children();
}

// keepout_clip() (rev 2 item A, verbatim): battery envelope guarantee.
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

module angular_wedge(azimuth_centre, arc, big) {
    a0 = azimuth_centre - arc/2;
    a1 = azimuth_centre + arc/2;
    linear_extrude(height = 2*big, center = true)
        polygon(points = [[0, 0],
                           [big*cos(a0), big*sin(a0)],
                           [big*cos(a1), big*sin(a1)]]);
}

// rev 8 cove machinery, verbatim
module cove_profile(r) {
    difference() {
        translate([-COVE_OVERLAP, -r])
            square([r + COVE_OVERLAP, r + COVE_OVERLAP]);
        translate([r, -r])
            circle(r = r);
    }
}

module cove_wedge_yconst(x0, x1, wall_y, r) {
    translate([x0, wall_y, Z_FLANGE_BOT])
        rotate([0, 0, 90])
            rotate([90, 0, 0])
                mirror([1, 0, 0])
                    linear_extrude(height = x1 - x0)
                        cove_profile(r);
}

module cove_wedge_xconst(y0, y1, wall_x, r) {
    translate([wall_x, y0, Z_FLANGE_BOT])
        rotate([-90, 0, 0])
            linear_extrude(height = y1 - y0)
                rotate([0, 0, 180])
                    cove_profile(r);
}


// =====================================================================
// AERO FLANGE OPENINGS  (replaces the rev 8 hex varied_cutouts())
// =====================================================================
module aero_cutouts() {
    for (c = LIGHT_CUTOUTS)
        translate([c[0], c[1], Z_FLANGE_BOT - e])
            linear_extrude(height = FLANGE_T + 2*e)
                rrect2d(c[2], c[3], c[4]);
}

// End scallops -- one smooth concave arc per Y-end, cut full flange
// depth.  Standoffs/fins/lobes/brand all verified clear (see derived
// section + header item 1).
module end_scallop_cuts() {
    for (sy = [-1, 1])
        translate([0, sy*SCALLOP_CY, Z_FLANGE_BOT - e])
            cylinder(r = SCALLOP_R, h = FLANGE_T + 2*e);
}

// Top-face relief pods (see TOP_PODS) -- recessed rounded panels cut
// from the flange TOP face only.
module top_pod_cuts() {
    for (p = TOP_PODS)
        translate([p[0], p[1], Z_FLANGE_TOP - TOP_POD_DEPTH])
            linear_extrude(height = TOP_POD_DEPTH + e)
                rrect2d(TOP_POD_W, TOP_POD_L, TOP_POD_R);
}

// Deck port -- rounded through-opening in the corner block's deck web,
// into the shell void (canonical +X,+Y -- use four_corners()).
module deck_port_cuts() {
    translate([DECK_PORT_POS[0], DECK_PORT_POS[1], VOID_Z_TOP - 1])
        linear_extrude(height = VOID_DECK_WEB + 1 + e)
            rrect2d(DECK_PORT_W, DECK_PORT_L, DECK_PORT_R);
}


// =====================================================================
// RAIL SPAR WINDOWS  (aero rev 1, canonical +X rail -- use two_sides())
// =====================================================================
module rail_window_cuts() {
    zc = (RAIL_Z0 + RAIL_Z1)/2;
    // rev 2: the aft rail is longer than the fore one, so it gets an extra
    // window.  Authored in the canonical frame (extension at -Y) and placed
    // by boom_place() along with the rail itself.
    for (wy = AFT_RAIL ? concat(RAIL_WIN_Y, AFT_RAIL_WIN_Y) : RAIL_WIN_Y)
        hull()
            for (sy = [-1, 1])
                translate([RAIL_X0 - 1, wy + sy*(RAIL_WIN_L/2 - RAIL_WIN_H/2), zc])
                    rotate([0, 90, 0])
                        cylinder(d = RAIL_WIN_H, h = RAIL_X1 - RAIL_X0 + 2);
}


// =====================================================================
// CORNER SHELL VOID  (aero rev 1, canonical +X,+Y -- use four_corners())
// Hollow the corner block from its bottom face, leaving a monocoque
// shell.  Built as (rounded slab) MINUS the keep-outs; the result is
// SUBTRACTED from the part, so material survives exactly at the shell
// walls and inside every keep-out:
//   - barrel keep-out: nothing inside SOCKET_OD/2 + VOID_BARREL_CLEAR
//     of the socket axis is removed -- the 5.8 mm leg wall is intact
//   - wing keep-out: the wing wrap sector (+10 deg / +0.5 mm margins)
//     is left solid behind the fairing
//   - rope boss: a VOID_ROPE_WALL tube stays closed around the rope
//     hole so the rope still runs in an enclosed bore
//   - deck web: void stops VOID_DECK_WEB below Z_FLANGE_TOP, keeping a
//     continuous plate under the standoff-fin landing zone
// =====================================================================
module corner_void_neg() {
    difference() {
        // The hollowing core: hull of (a) the inset pad slab and (b) an
        // inset copy of the collar's barrel-root slice (d and z-span
        // both shrunk by VOID_WALL).  Because both pieces are true
        // erosions of the collar hull's own generators, the hull of the
        // two stays >= VOID_WALL inside the collar's outer surface
        // everywhere (erosion property) -- so this also shells the hull
        // material that bulges BELOW the pad floor toward the barrel,
        // which a plain box void would miss.  The inset slice itself
        // lies entirely inside the barrel keep-out below and is
        // subtracted straight back out -- it only serves to pull the
        // core's envelope down around the barrel's flanks.  The core
        // crosses the pad's bottom face, so the shell opens downward
        // (upward in the flipped print orientation -- support-free).
        hull() {
            translate([(VOID_X0 + VOID_X1)/2, (VOID_Y0 + VOID_Y1)/2,
                       COLLAR_PAD_Z0 - e])
                rrect(VOID_X1 - VOID_X0, VOID_Y1 - VOID_Y0,
                      VOID_Z_TOP - COLLAR_PAD_Z0 + e, VOID_R);
            translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
                translate([0, 0, VOID_WALL])
                    cylinder(d = SOCKET_OD - 2*VOID_WALL,
                             h = max(COLLAR_Z_MAX - 2*VOID_WALL, e));
        }

        // barrel keep-out (full length + generous overshoot both ways)
        translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
            translate([0, 0, -30])
                cylinder(d = SOCKET_OD + 2*VOID_BARREL_CLEAR,
                         h = SOCKET_L + 60);

        // wing-wrap keep-out -- the faired sector stays solid-backed
        translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
            translate([0, 0, -30])
                intersection() {
                    cylinder(d = SOCKET_OD + 2*WING_T + 0.6, h = SOCKET_L + 60);
                    angular_wedge(0, WING_ARC + 6, SOCKET_OD + 2*WING_T + 20);
                }

        // rope-hole boss tube -- starts 8 below the pad floor so it
        // also covers any dip of the scoop core below COLLAR_PAD_Z0 at
        // the rope-hole XY (the core bottom there stays above ~-40.5;
        // 8 mm is comfortable overkill)
        translate([ROPE_HOLE_PP[0], ROPE_HOLE_PP[1], COLLAR_PAD_Z0 - 8])
            cylinder(d = ROPE_HOLE_D + 2*VOID_ROPE_WALL,
                     h = VOID_Z_TOP - COLLAR_PAD_Z0 + 10);

        // braced rev 2: tie-web footprints -- the webs must bear on solid
        // material all the way down to the collar, not on the deck skin
        if (TIE_PLATES) tie_web_keepout();
    }
}


// =====================================================================
// UPPER TIE PLATE + GUSSET WEBS  (braced rev 2, canonical +X,+Y --
// use four_corners()).  The 9th..12th connection to the airframe: a flat
// plate bearing on the drone plate underside directly over each leg root,
// braced down to the collar pad by TIE_WEBS.  No bolt hole -- drilled in
// situ.  Everything is built from vertical walls and a flat slab, so in
// the flipped print orientation the plate's top face lands ON THE BED and
// the webs rise off it: no new supports, no overhangs.
// =====================================================================

// A gusset web: a wall of thickness d running from plan point p0 to p1,
// rounded in plan at both ends (aero house style -- no sharp corners),
// from z0 upward by h.  Also used to build the web keep-outs.
module tie_web(p0, p1, d, z0, h) {
    hull() {
        translate([p0[0], p0[1], z0]) cylinder(d = d, h = h);
        translate([p1[0], p1[1], z0]) cylinder(d = d, h = h);
    }
}

// rev 4: a "coin" -- a disc of thickness d whose axis is world Y, so a
// hull of several of them is a flat wall lying in an X-Z plane.
module tie_coin(pt, d) {
    translate(pt) rotate([90, 0, 0]) cylinder(d = d, h = d, center = true);
}

// rev 4: outboard buttresses.  See the [Upper tie plates] block for the
// clearance and clamp-interaction reasoning behind TIE_REACH_Z.
module tie_buttress_pos() {
    for (Yw = TIE_BUTTRESS_Y)
        hull() {
            tie_coin([TIE_WEB_X1,     Yw, TIE_PLATE_Z0], TIE_WEB_T);
            tie_coin([TIE_BUT_X1,     Yw, TIE_PLATE_Z0], TIE_WEB_T);  // rev 6
            tie_coin([COLLAR_PAD_X1,  Yw, Z_FLANGE_TOP], TIE_WEB_T);
            tie_coin(tie_but_C(Yw),                      TIE_WEB_T);
        }
}

module tie_plate_pos() {
    // 1. the drilling target -- top face flat on Z = 0, against the frame
    translate([TIE_PLATE_CX, TIE_PLATE_CY, TIE_PLATE_Z0])
        linear_extrude(height = TIE_PLATE_T)
            rrect2d(TIE_PLATE_W, TIE_PLATE_L, TIE_PLATE_R);

    // 2. gusset webs, pad deck up to the plate underside
    for (w = TIE_WEBS)
        tie_web(w[0], w[1], TIE_WEB_T, Z_FLANGE_TOP, TIE_WEB_H + e);

    // 3. rev 4: outboard buttresses, carrying the webs down the leg
    if (TIE_BUTTRESS) tie_buttress_pos();
}

// Keep-outs under each web, SUBTRACTED FROM the void negative (see
// corner_void_neg) so every web stands on solid material rather than on
// the 2.8 mm deck skin over the corner shell void.  Footprint is the web
// swept 1 mm proud each side; runs from below the pad floor up to the deck.
module tie_web_keepout() {
    for (w = TIE_WEBS)
        tie_web(w[0], w[1], TIE_WEB_T + 2, COLLAR_PAD_Z0 - 10,
                (VOID_Z_TOP - COLLAR_PAD_Z0) + 12);
}

// Optional pilot hole (TIE_PILOT_D = 0 -> nothing).  Right through the
// plate; the frame plate above is drilled to match by hand.
module tie_plate_neg() {
    if (TIE_PILOT_D > 0)
        translate([TIE_PILOT_POS[0], TIE_PILOT_POS[1], TIE_PLATE_Z0 - e])
            cylinder(d = TIE_PILOT_D, h = TIE_PLATE_T + 2*e);
}


// =====================================================================
// LANDING GEAR SOCKET + STRENGTHENING -- canonical (+X,+Y) corner,
// carried over verbatim from rev 8 except where a parameter above
// (WING_*, COLLAR_Z_MAX) feeds it.
// =====================================================================
module corner_unit_pos() {
    // Socket barrel
    translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
        cylinder(d = SOCKET_OD, h = SOCKET_L);

    // Pinch-clamp ear bosses (rev 7 geometry, verbatim) -- hull()ed to
    // a root-fillet disk so no reentrant notch at the barrel.
    translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
        for (ez = EAR_Z_POS)
            hull() {
                translate([-(SOCKET_OD/2), 0, ez - EAR_THICK/2])
                    cylinder(d = EAR_ROOT_FILLET_D, h = EAR_THICK);
                translate([-(SOCKET_OD/2 + EAR_STANDOFF), 0, ez - EAR_THICK/2])
                    cylinder(d = EAR_BOSS_D, h = EAR_THICK);
            }

    corner_collar_pos();
    corner_wing_pos();
    corner_standoff_fins_pos();
    corner_gusset_rib_pos();       // rev 4/5/7: leg stability ridge fan
    if (TIE_PLATES) tie_plate_pos();  // braced rev 2: upper tie plate
    corner_cove_pos();
}

// standoff_fin (rev 6 three-zone ridge profile, verbatim)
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

module corner_standoff_fins_pos() {
    for (f = FINS)
        standoff_fin(f[0], f[1]);
}

// rev 4: root gusset rib -- same construction as standoff_fin (rev 5/6
// three-zone ridge), parameterised so it can be made wider/taller than a
// plain fin.  Braces the corner standoff to the socket collar pad.
module gusset_rib(azimuth, len, w, ridge_h) {
    translate([INNER_DX/2, INNER_Y, Z_FLANGE_TOP])
        rotate([0, 0, azimuth])
            rotate([90, 0, 0])
                linear_extrude(height = w, center = true)
                    polygon(points = [
                        [FIN_INNER_R - FIN_EMBED, 0],
                        [FIN_INNER_R - FIN_EMBED, FIN_TALL_H],
                        [FIN_INNER_R + FIN_TAPER_IN, ridge_h],
                        [len - FIN_TAPER_OUT, ridge_h],
                        [len, FIN_OUTER_SLIVER],
                        [len, 0],
                    ]);
}

module corner_gusset_rib_pos() {
    for (g = GUSSET_RIBS)
        gusset_rib(g[0], g[1], g[2], g[3]);
}

// Root collar (rev 3/4 construction, verbatim; slice length now
// COLLAR_Z_MAX = 10)
module corner_collar_pos() {
    hull() {
        translate([(COLLAR_PAD_X0 + COLLAR_PAD_X1)/2, SOCK_ROOT_Y, COLLAR_PAD_Z0])
            rrect(COLLAR_PAD_X1 - COLLAR_PAD_X0, 2*COLLAR_PAD_Y_HALF,
                  COLLAR_PAD_Z1 - COLLAR_PAD_Z0, COLLAR_PAD_R);
        translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
            cylinder(d = SOCKET_OD, h = COLLAR_Z_MAX);
    }
}

// End wing (rev 4 construction, verbatim; slimmed by WING_* above)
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

// Cove transitions (rev 8, verbatim)
module corner_cove_pos() {
    cove_wedge_yconst(COVE_ARC_X0 - COVE_OVERLAP, COVE_ARC_X1 + COVE_OVERLAP,
                       COVE_WALL_Y, COLLAR_COVE_R);

    translate([COVE_ARC_X1, COVE_ARC_Y, 0])
        rotate([0, 0, 270])
            rotate_extrude(angle = 90)
                translate([COLLAR_PAD_R, Z_FLANGE_BOT])
                    cove_profile(COLLAR_COVE_R);

    translate([COVE_ARC_X0, COVE_ARC_Y, 0])
        rotate([0, 0, COVE_THETA_SAFE])
            rotate_extrude(angle = 270 - COVE_THETA_SAFE)
                translate([COLLAR_PAD_R, Z_FLANGE_BOT])
                    cove_profile(COLLAR_COVE_R);

    hull() {
        translate([COVE_ARC_X0, COVE_ARC_Y, 0])
            rotate([0, 0, COVE_THETA_SAFE])
                rotate_extrude(angle = 3)
                    translate([COLLAR_PAD_R, Z_FLANGE_BOT])
                        cove_profile(COLLAR_COVE_R);
        cove_wedge_xconst(COVE_ARC_Y - 3, COVE_ARC_Y, RAIL_X0, RAIL_COVE_R);
    }
}

// Rail profile / rail (rev 6 construction, verbatim)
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

// rev 2: asymmetric.  Fore end unchanged at RAIL_Y1 + tab; the aft end runs
// on to AFT_RAIL_Y1 to back the relocated aft strap slot.
module side_rail_pos() {
    y1 = RAIL_Y1 + RAIL_TAB_OVERSHOOT;
    y0 = AFT_RAIL ? AFT_RAIL_Y1 : RAIL_Y0 - RAIL_TAB_OVERSHOOT;
    translate([0, y1, 0])
        rotate([90, 0, 0])
            linear_extrude(height = y1 - y0)
                rail_profile();
}

module rail_cove_pos() {
    cove_wedge_xconst(-COVE_ARC_Y, COVE_ARC_Y, RAIL_X0, RAIL_COVE_R);
    // rev 2: the rail re-emerges from under the corner collar pad at
    // Y -108 and runs to AFT_RAIL_Y1, so that stretch needs its own cove.
    if (AFT_RAIL)
        cove_wedge_xconst(AFT_RAIL_Y1, -(SOCK_ROOT_Y + COLLAR_PAD_Y_HALF),
                          RAIL_X0, RAIL_COVE_R);
}

// Socket negatives (rev 8, verbatim)
module corner_unit_neg() {
    if (TIE_PLATES) tie_plate_neg(); // braced rev 2: optional pilot hole

    translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
        translate([0, 0, FLOOR_T])
            cylinder(d = SOCKET_BORE_D, h = SOCKET_L - FLOOR_T + e);

    translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
        translate([-SLOT_REACH, -SLOT_W/2, FLOOR_T])
            cube([SLOT_REACH, SLOT_W, SOCKET_L - FLOOR_T + e]);

    translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
        for (ez = EAR_Z_POS) {
            // M4 nylon bolt clearance -- full ear width, both halves
            translate([-(SOCKET_OD/2 + EAR_STANDOFF), -(EAR_BOSS_D/2 + 2), ez])
                rotate([-90, 0, 0])
                    cylinder(d = EAR_HOLE_D, h = EAR_BOSS_D + 4);
            // captive M4 nylon hex-nut pocket, cut into the far (+Y) ear
            // outer face; flats set vertical (rotate 30) so the nut can't
            // spin -- tighten from the bolt-head (-Y) side only
            translate([-(SOCKET_OD/2 + EAR_STANDOFF), EAR_BOSS_D/2 + e, ez])
                rotate([90, 0, 0])
                    rotate([0, 0, 30])
                        cylinder(d = EAR_NUT_CORNER_D, h = EAR_NUT_DEPTH + e,
                                 $fn = 6);
        }
}

module landing_gear_sockets_pos() { four_corners() corner_unit_pos(); }
module landing_gear_sockets_neg() { four_corners() corner_unit_neg(); }

// All landing-gear positives, keep-out-clipped (rev 2 item A, verbatim)
module landing_gear_structure_pos() {
    intersection() {
        union() {
            // rev 2: the rails are authored with the LONG (extension) end at
            // -Y, so they follow BOOM_END through boom_place().  The sockets
            // are Y-symmetric and stay outside it.
            boom_place() two_sides() side_rail_pos();
            boom_place() two_sides() rail_cove_pos();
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
// BOOM CLAMP  (rev 2: ONE) -- authored on the +Y end, placed by boom_place()
// Split-C clamp for a 14 mm CF tube, axis BOOM_ANGLE below horizontal.
// Local frame: +Z along the tube, ears toward local -X, pinch slot a gap in
// local Y, bolt along local Y -- the same arrangement as the leg sockets, so
// the slot splits the ear plate into two halves that the bolt pulls together.
// =====================================================================
// rev 2: ONE clamp, not a pair.  Everything below is authored for the +Y
// nose; boom_place() mirrors the whole assembly to -Y if BOOM_END is
// negative, so no downstream module needs a sign in it.
module boom_place() {
    if (BOOM_SIGN > 0) children();
    else               mirror([0, 1, 0]) children();
}

module boom_frame() {
    translate(BOOM_ROOT)
        rotate([-(90 + BOOM_ANGLE), 0, 0])
            rotate([0, 0, -90])
                children();
}

module boom_clamp_pos() {
    boom_frame() {
        cylinder(d = BOOM_CLAMP_OD, h = BOOM_CLAMP_L);
        for (ez = BOOM_EAR_Z)
            hull() {
                translate([-(BOOM_CLAMP_OD/2), 0, ez - BOOM_EAR_T/2])
                    cylinder(d = BOOM_EAR_FILLET_D, h = BOOM_EAR_T);
                translate([-(BOOM_CLAMP_OD/2 + BOOM_EAR_STANDOFF), 0,
                           ez - BOOM_EAR_T/2])
                    cylinder(d = BOOM_EAR_BOSS_D, h = BOOM_EAR_T);
            }
    }
}

// Pylon -- fills the wedge between the tray underside and the barrel root.
module boom_pylon_pos() {
    hull() {
        translate([0, (BOOM_PYL_Y[0] + BOOM_PYL_Y[1])/2,
                   Z_FLANGE_BOT - BOOM_PYL_DROP])
            rrect(BOOM_PYL_W, BOOM_PYL_Y[1] - BOOM_PYL_Y[0],
                  BOOM_PYL_DROP + FLANGE_T, BOOM_PYL_R);
        boom_frame() cylinder(d = BOOM_CLAMP_OD - BOOM_HULL_INSET,
                              h = BOOM_ROOT_SLICE);
    }
}

module boom_clamp_neg() {
    boom_frame() {
        // through bore -- the tube passes right through
        translate([0, 0, -e])
            cylinder(d = BOOM_BORE_D, h = BOOM_CLAMP_L + 2*e);
        // pinch slot
        translate([-BOOM_SLOT_REACH, -BOOM_SLOT_W/2, -e])
            cube([BOOM_SLOT_REACH, BOOM_SLOT_W, BOOM_CLAMP_L + 2*e]);
        for (ez = BOOM_EAR_Z) {
            translate([-(BOOM_CLAMP_OD/2 + BOOM_EAR_STANDOFF),
                       -(BOOM_EAR_BOSS_D/2 + 2), ez])
                rotate([-90, 0, 0])
                    cylinder(d = BOOM_BOLT_D, h = BOOM_EAR_BOSS_D + 4);
            // captive hex nut, flats vertical so it cannot spin
            translate([-(BOOM_CLAMP_OD/2 + BOOM_EAR_STANDOFF),
                       BOOM_EAR_BOSS_D/2 + e, ez])
                rotate([90, 0, 0]) rotate([0, 0, 30])
                    cylinder(d = BOOM_NUT_CORNER_D, h = BOOM_NUT_DEPTH + e,
                             $fn = 6);
        }
    }
}

// rev 2 boom stays -- see the BOOM_STAYS note.  One hull per side: two
// vertical round-ended posts of BOOM_STAY_T diameter, sunk BOOM_STAY_D
// below the flange underside and run up THROUGH the flange so the rib
// fuses with the deck instead of just touching it.  In the flipped print
// orientation this is a plain vertical wall rising off the deck -- no
// overhang, no support.
module boom_stay_pos() {
    for (sx = [-1, 1])
        hull()
            for (p = [BOOM_STAY_IN, BOOM_STAY_OUT])
                translate([sx*p[0], p[1], Z_FLANGE_BOT - BOOM_STAY_D])
                    cylinder(d = BOOM_STAY_T, h = BOOM_STAY_D + FLANGE_T);
}

// Lightening bays.  rev 2: the two ends no longer share a table -- the
// boom nose and the extension are different shapes with different
// keep-outs, so FORE_CUTOUTS is placed at the BOOM_END and AFT_CUTOUTS
// (authored in -Y) at the other.
module nose_cutouts() {
    boom_place()
        for (c = FORE_CUTOUTS)
            translate([c[0], c[1], Z_FLANGE_BOT - e])
                linear_extrude(height = FLANGE_T + 2*e)
                    rrect2d(c[2], c[3], c[4]);
    boom_place()
        for (c = AFT_CUTOUTS)
            translate([c[0], c[1], Z_FLANGE_BOT - e])
                linear_extrude(height = FLANGE_T + 2*e)
                    rrect2d(c[2], c[3], c[4]);
}


// =====================================================================
// PLATFORM  (base cradle additive geometry, verbatim except PLAT_R)
// =====================================================================
// rev 2: the tray plan is ASYMMETRIC, so it is built as a 2D outline and
// extruded once rather than as a single 3D hull.  Each end is its own hull
// clipped to its own half-plane; the two overlap by 1 mm across Y = 0 where
// both are exactly PLAT_W wide, so the union is a no-op seam.
//   FORE (boom end): core -> a FULL-WIDTH rect 2*FORE_FULL_L2 long -> the
//     tip rect.  Same three-generator trick as the aft end and for the same
//     reason: hold +/-70.7 past the corner blocks (to Y 104) so the nose
//     leaves them at full width, then taper to +/-58 at the 132.5 tip.
//   AFT: core -> a FULL-WIDTH rect 2*AFT_FULL_L2 long -> the tip rect.  The
//     middle generator is what holds +/-70.7 out to Y -128 so the aft rail
//     and the aft strap slot have deck under them; only past that does the
//     plan taper to +/-46 at the -177.5 tip.
module flange_plan_2d() {
    BIG = 2*PLAT_L;
    intersection() {
        hull() {
            rrect2d(PLAT_W, PLAT_L_BASE, PLAT_R);
            rrect2d(PLAT_W, 2*FORE_FULL_L2, PLAT_R);
            rrect2d(2*FORE_HALF_W, 2*FORE_TIP_Y, FORE_R);
        }
        translate([-BIG, -1]) square([2*BIG, BIG]);
    }
    intersection() {
        hull() {
            rrect2d(PLAT_W, PLAT_L_BASE, PLAT_R);
            rrect2d(PLAT_W, 2*AFT_FULL_L2, PLAT_R);
            rrect2d(2*AFT_TIP_HALF_W, 2*AFT_TIP_Y, AFT_R);
        }
        translate([-BIG, -BIG]) square([2*BIG, BIG]);
    }
}

module base_flange_and_standoffs() {
    translate([0, 0, Z_FLANGE_BOT])
        linear_extrude(height = FLANGE_T)
            boom_place() flange_plan_2d();
    for (p = END_BOLT_POSITIONS)
        translate([p[0], p[1], Z_FLANGE_BOT])
            cylinder(r = END_LOBE_R, h = FLANGE_T);
    for (p = BOLT_POSITIONS) {
        translate([p[0], p[1], Z_FLANGE_TOP])
            cylinder(d = STANDOFF_D, h = STANDOFF_H);
        translate([p[0], p[1], Z_FLANGE_TOP])
            cylinder(d1 = STANDOFF_D + 8, d2 = STANDOFF_D,
                     h = min(6, STANDOFF_H));
    }
}

module bolt_cuts() {
    for (p = BOLT_POSITIONS)
        translate([p[0], p[1], Z_FLANGE_BOT - e]) {
            cylinder(d = BOLT_D,  h = STANDOFF_H + FLANGE_T + 2*e);
            cylinder(d = CBORE_D, h = CBORE_H + e);
        }
}

module strap_cuts() {
    GUSSET_Z_BOT = RAIL_Z0;
    for (sp = SLOT_POSITIONS)
        translate([sp[0] - STRAP_H/2, sp[1] - STRAP_W/2, GUSSET_Z_BOT - e])
            cube([STRAP_H, STRAP_W, (Z_FLANGE_BOT + FLANGE_T) - GUSSET_Z_BOT + 2*e]);
}

module rope_cuts() {
    GUSSET_Z_BOT = COLLAR_Z_DEEPEST;
    for (rh = ROPE_HOLES)
        translate([rh[0], rh[1], GUSSET_Z_BOT - e])
            cylinder(d = ROPE_HOLE_D,
                     h = (Z_FLANGE_BOT + FLANGE_T) - GUSSET_Z_BOT + 2*e);
}

module brand_cut() {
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
            // rev 2: one clamp, plus its two stays.  All three bypass
            // keepout_clip() deliberately -- see the BOOM_STAYS note.
            if (BOOM_CLAMPS) boom_place() boom_pylon_pos();
            if (BOOM_CLAMPS) boom_place() boom_clamp_pos();
            if (BOOM_CLAMPS && BOOM_STAYS) boom_place() boom_stay_pos();
        }
        aero_cutouts();
        nose_cutouts();
        if (BOOM_CLAMPS) boom_place() boom_clamp_neg();
        if (END_SCALLOPS) end_scallop_cuts();
        top_pod_cuts();
        boom_place() two_sides() rail_window_cuts();
        four_corners() corner_void_neg();
        if (DECK_PORTS) four_corners() deck_port_cuts();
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
    color("#3a3a3a")
        translate([-200, -200, 0])
            cube([400, 400, PLATE_T]);
    color("#555555")
        translate([0, 0, -11.11])
            cylinder(d = 100, h = 11.11);
    color("#f2a620") platform();
    if (SHOW_REF_TUBES)
        color([0.6, 0.6, 0.6, 0.4])
            four_corners() ghost_tube_unit();
    // rev 2: ghost pack in its SHIFTED position, so the aft extension, the
    // strap slots and the boom-stay keep-out can all be eyeballed at once.
    if (SHOW_REF_BATTERY)
        color([0.2, 0.5, 0.9, 0.25])
            translate([-BAT_W/2, -BAT_L/2 - BOOM_SIGN*BAT_SHIFT,
                       Z_FLANGE_BOT - BAT_H])
                cube([BAT_W, BAT_L, BAT_H]);
}


// =====================================================================
if (PART == "main") platform();
else                 preview();
