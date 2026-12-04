include <voronoi_cells_cyl.scad>   // auto-generated voronoi cells (x, theta) for the crest skeleton
// =====================================================================
// ARRIS M900  -  Clamshell Tube Clamp / Connector  (rev 13 - VORONOI lightweight)
// =====================================================================
// STIFF replacement for the internal-spigot + tape couplers
// (tube-coupler-26_AI / tube-reducer-22-26_AI / tube-reducer-20-26).
// Those flex because the load path across the joint runs through a
// printed PETG spigot and tape can't stop the joint hinging.  This part
// is a TWO-PIECE BOLTED CLAMSHELL that grips the carbon tube ODs over a
// long span, so the bending load travels carbon-to-carbon and the
// printed shell only has to stop pull-out and hinging.
//
// FOUR DESIGNS in one file, pick with DESIGN:
//   DESIGN 1  26<->26  (24/26 cross-brace to 24/26 cross-brace)
//             External clamp + an INTERNAL 22 mm OD CF SPLINT (the 6 in
//             tube you mentioned) that slides inside both 24 mm bores and
//             bridges the butt joint.  All-CF load path = stiffest option.
//   DESIGN 2  26<->22  (24/26 cross-brace to 20/22 sub-arm)
//             TELESCOPING joint: the 22 mm sub-arm tube slides directly
//             into the 24 mm bore of the 26 mm tube; the clamp grips the
//             overlap.  Here the 6 in 22 mm tube IS the splint AND the
//             sub-arm.  Also all-CF.
//   DESIGN 3  26<->20  (24/26 cross-brace to 18/20 sub-arm)
//             A 22 mm splint won't fit the 18 mm bore, so this one keeps a
//             short INTEGRAL printed stepped spigot to register the tube
//             ends, but adds the long external clamp the old reducer
//             lacked (that clamp is what kills the hinging / flex).
//   DESIGN 4  25.75<->25.75  (rev 11 - straight butt coupler for two
//             MEASURED 25.75 mm OD tubes, e.g. a nominal 26 mm 3K tube that
//             mikes 25.75, or any other tube measured at that OD)
//             Same topology as DESIGN 1: external clamshell over a butt
//             joint, plus an INTERNAL CF SPLINT bridging the two bores.
//             The only differences are the bore size (25.95 vs 26.2) and
//             hence 0.25 mm less body OD.  See the rev 11 note for the
//             splint, which is NOT a drop-in from DESIGN 1.
//
// HARDWARE  8 x M5 x 16 NYLON (PA66) socket-head cap screws + 8 x M5 NYLON
//           hex nuts per clamp - 4 stations x top+bottom ear.
//           (rev 10: was 6 / 3 stations.  Station count is BOLT_N.)
//           rev 13: M5, NOT M4 - and the ear had to GROW to take it
//           (EAR_H 11 -> 14).  An M5 socket head is 8.5 mm across, so its
//           counterbore left only 0.65 mm of wall in an 11 mm ear.  Do not
//           try to put M5 hardware in a rev-11/12 printed part.
//           rev 12: NYLON IS THE DEFAULT (HW = "nylon").  Brass is still one
//           word away (HW = "brass").  Nylon is fully non-magnetic and
//           non-conductive; going M4 -> M5 buys back most of the preload
//           nylon gives up to brass (1.62x the thread area), which on this
//           part is the whole game - grip = bolt preload = joint stiffness.
//           READ THE TORQUE NOTE IN [Bolt ears] BEFORE ASSEMBLING.
//           Magnetic hygiene: NO STEEL, NO ZINC plating, NO ferrous washers.
//
// PARTS  rev 8: the two halves are NO LONGER identical.  Print BOTH:
//          PART = "half_bolt"  x1  - Ø8 counterbore, takes the SHCS head
//          PART = "half_nut"   x1  - hex pocket, takes a CAPTIVE hex nut
//        Bolt goes in from the bolt half, nut sits captive in the nut half,
//        so the joint is a one-wrench assembly.
//
// PRINT  Lay each half SEAM FACE DOWN on the bed.  Nothing needs support:
//          - the bore becomes a self-supporting ARCH - widest (26.2 mm, or
//            25.95 on DESIGN 4) at the plate, closing to a point ~12.1 mm up,
//            so it never overhangs;
//          - bed contact is the two seam strips plus all 6 ear pads, which are
//            coplanar with the seam - a big, flat, stable footprint;
//          - the bolt axis stands VERTICAL, so every head counterbore and hex
//            nut pocket is a pocket that opens UPWARD with a floor under it,
//            not a roof over it.  No bridging anywhere, and the hex flats come
//            out as crisp vertical walls.
//        5 mm brim.
//        HIGH STRENGTH: PLA on the Bambu A2L, 0.20 mm layers, 5 perimeters,
//        50% gyroid, 6 top/bottom layers.  (CLAUDE.md's house PETG 245/80
//        also works if you have it - it creeps less under sustained bolt
//        tension.  On PLA, re-torque after the first flights / heat soak.)
//        The bolt-clamp load pulls across the print layers, so do not drop
//        the perimeter count.
//
// COORDS  +X drone right (tube axis), +Y drone forward (seam normal),
//         +Z up.  Origin at the joint centre.
//
// rev 2 (VORONOI lightweight, "Balanced"):  Futuristic skeletonised body.
//   Keeps the FULL 5 mm grip wall, the bolt-ear roots, the end caps and the
//   seam mating-land solid; cuts a voronoi cell field clean through the wall
//   over the non-grip crest bands for the body length between the end caps.
//
// rev 3 (cleaner pattern):  Took the small/cramped holes off.  rev 2 cut a
//   wide (theta 14-166) band that fitted TWO rows of cells - the upper-flank
//   row read as small, foreshortened holes crowded against the seam.  rev 3
//   cuts a SINGLE clean row of larger windows centred on each +/-Y crest
//   (cells live in roughly theta 48-132), organic varying widths, ~2 mm
//   struts.  Solid seam land is now ~48 deg either side of the seam, so the
//   parting faces and bolt-ear roots have even more margin than rev 2.
//   ~7 windows per crest (was ~16).  Lighter by ~24-27% per half
//   (DESIGN 1 37.1 -> 27.3 cm3 / 47 -> 35 g; DESIGN 2 40.8 -> 29.x; DESIGN 3
//   53.0 -> 39.x) - a touch less than rev 2's ~31% in trade for the cleaner
//   look.  A true 50% cut would still need thinner grip walls (not done, to
//   keep clamp stiffness/grip).
//   Cell field is auto-generated (gen_cyl_voronoi.py -> voronoi_cells_cyl.scad):
//     args = spacing inset min_area seam_drop ROWS band_half_deg
//     (e.g. "14 1.0 55 10 1 42" = this rev).  Set ROWS=2 for the denser look.
//   Branding is OFF on the skeleton by default (BRAND_ENABLE) - same call the
//   offset_90 voronoi part made, since engraving over the cell field breaks up.
//   Toggle the whole effect with VORONOI=false to get the rev-1 solid clamp.
//
// rev 4 (wider ribs):  The struts between windows were too narrow to print/
//   hold up reliably, so the cell field was regenerated with 4x wider ribs -
//   inset 1.0 -> 4.0, i.e. strut width 2 mm -> 8 mm.  Seed pitch was also
//   bumped 14 -> 20 mm so the windows themselves stay a sensible size instead
//   of shrinking to slits (5 windows per crest now, was 7).  Regenerated with
//   gen_cyl_voronoi.py args "20 4.0 55 10 1 42".  No geometry parameters in
//   this .scad changed - only the included cell data (voronoi_cells_cyl.scad).
//   The rev-3 mass-saving figures above no longer apply; with much wider
//   ribs and fewer/smaller windows the weight saving vs. the rev-1 solid
//   clamp is reduced (not re-measured here).
//
// rev 5 (wider ribs +3 mm):  Voronoi strut width bumped 8 mm -> 11 mm
//   (inset 4.0 -> 5.5) per user request.  Regenerated with
//   gen_cyl_voronoi.py args "20 5.5 55 10 1 42".  Still 5 windows per
//   crest (0 cells dropped); the windows shrink to pay for the wider
//   struts.  No geometry parameters in this .scad changed - only the
//   included cell data (voronoi_cells_cyl.scad).
//
// rev 6 (+25% clamp length):  CLAMP_L 120 -> 150 mm to cut joint flex.  A
//   clamshell resists hinging by the couple between its two end grips, so
//   stiffness scales roughly with grip span squared - 25% more length is
//   ~1.5x the resistance to the tube nodding in the joint, for ~25% more
//   printed mass.  Knock-ons handled in this rev:
//     - BOLT_X is now DERIVED from CLAMP_L (BOLT_FRAC = 0.35 reproduces the
//       old +/-42 at 120 mm), so the 3 bolt stations spread to +/-52.5 and
//       the clamping pressure still reaches the tube ends.  Leaving them at
//       +/-42 would have left 33 mm of unsqueezed barrel hanging off each
//       end - exactly the flex the extra length is meant to remove.
//     - Voronoi cell field regenerated over the longer body:
//       gen_cyl_voronoi.py args "20 5.5 55 10 1 42 71" (X_HALF is a new 7th
//       arg = CLAMP_L/2 - 4 mm end-cap land).  6 windows per crest, was 5;
//       spacing / strut width / band unchanged, so the look is identical,
//       just one more window.  Old 120 mm field kept at
//       old/voronoi_cells_cyl_rev5_L120.scad.
//   NOT changed, flag for the user:  SPLINT_L is still 152.4 (6 in).  That
//   only matters to DESIGN 1, where the splint now barely out-reaches the
//   150 mm clamp (1.2 mm of engagement past each end instead of 16 mm) - if
//   DESIGN 1 gets rebuilt at this length, move to an 8 in / 203 mm splint.
//   DESIGN 2 (26<->22, the part being printed) telescopes tube-in-tube and
//   is unaffected.
//
// rev 7 (anti-slop CF sleeve, DESIGN 2):  Documents the real fix for flex
//   between the two tubes.  The clamp grips both tube ODs, but across the
//   telescoping overlap the 22 mm sub-arm sits in tube A's 24 mm ID with
//   1 mm of RADIAL clearance, and no amount of bolt torque closes that -
//   it would have to crush a 1 mm-wall CF tube by 1 mm.  That annulus is a
//   hinge: tilt ~ 2 x 1 mm / 60 mm overlap = 0.033 rad = 1.9 deg, i.e. about
//   10 mm of wander at a 330 mm sub-arm tip.  It dwarfs the clamp's own
//   compliance, so rev 6's extra length only pays off once it is filled.
//   Fix = a 22 ID / 24 OD 3K CF sleeve EPOXY-BONDED INTO tube A's bore,
//   sub-arm slip-fitted inside it.  Bonded side takes the tube-ID tolerance
//   in the bondline; the fitted side is a 22 mm OD you can dress by hand.
//   Slop goes ~1 mm -> ~0.05 mm and the load path stays all-CF.
//   This rev adds the sleeve as parameters + an assembly ghost only - the
//   PRINTED half is geometrically unchanged from rev 6 (verified: same 8964
//   facets, same facet set), so the exported STL still stands.
//   EPOXY / MAGNETIC HYGIENE:  unfilled or silica/glass-thickened epoxy only
//   (West 105/205 + 406, 3M DP420).  *** NOT JB Weld or any "steel" /
//   metal-filled epoxy - those are IRON-filled and would sit 300 mm from the
//   fluxgate. ***
//
// rev 8 (split halves + free stiffness):  Two changes, one asked for and one
//   that rides along at zero mass cost.
//
//   (a) BOLT / NUT HALVES.  Up to rev 7 both halves were the same print and
//   each carried a Ø8 x 4 counterbore on its own outer ear face, so the nut
//   sat in a round pocket and spun while you torqued it - a two-wrench job in
//   an awkward spot, and the nut could chew the printed pocket.  rev 8 makes
//   the halves distinct: "half_bolt" keeps the round head counterbore,
//   "half_nut" gets a 7.5 AF hex pocket, NUT_T deep, so the nut is captive
//   and cannot rotate.  You now reach a REPEATABLE full preload one-handed,
//   and preload is what the grip (and therefore the joint stiffness) is made
//   of.  Both halves still print seam-face-down, and both recesses still open
//   onto the build plate, so nothing about the print changes.
//   Mass, measured off the exported DESIGN 2 meshes (not estimated):
//     rev 7   half        43.98 cm3   (x2 = 87.96)
//     rev 8   half_bolt   44.00 cm3
//     rev 8   half_nut    44.04 cm3   (x1 each = 88.04)
//   +0.08 cm3 on the pair, i.e. +0.1 g in PLA - about 0.09%.  A 7.5 AF hex is
//   48.7 mm2 against 50.3 mm2 for the Ø8 counterbore it replaces, so the nut
//   pocket actually removes a hair LESS than the round one, and BOLT_D 4.5 ->
//   4.4 puts a sliver back in each hole.  Call it weight-neutral; nothing in
//   this rev adds material anywhere it matters (~55 g per half in PLA).
//
//   (b) BOLT_FRAC 0.35 -> 0.40, i.e. the outer bolt stations move +/-52.5 ->
//   +/-60.  This is free stiffness and it was being left on the table.  A
//   clamshell resists the tube nodding in the joint by the couple between its
//   two end grips, so resistance goes as the grip span SQUARED: 105 -> 120 mm
//   of span is about +30% for zero extra material, just moved ears.  Two
//   things make +/-60 the right stop rather than pushing further:
//     - The voronoi window field only actually reaches x = +/-56 (the 5.5 mm
//       inset pulls the cells well inside the nominal +/-71 band), so the
//       barrel is SOLID from 56 out to the end.  At +/-52.5 the outermost
//       clamping pressure landed on skeletonised shell; at +/-60 it lands on
//       solid shell, which is where you want to squeeze.
//     - The ear spans +/-EAR_W/2 about the station = x 52..68, and the body
//       end chamfer starts at 73.5, so 60 clears it with margin.
//   Unsqueezed barrel hanging past the outer bolts drops 22.5 -> 15 mm.
//
//   Also folded in: BOLT_D 4.5 -> 4.4 to match the project's standard M4
//   clearance.  Minor, but with the halves parting at +/-Z the bolts are what
//   stops the two shells sliding on each other in torsion, and 0.1 mm less
//   slop per hole is 0.1 mm less twist.  Printed vertical-axis holes come out
//   a touch undersize - ream to 4.0 if a bolt fights.
//
//   NOT changed: CLAMP_L (150), so the included voronoi field is still in
//   step and needs no regeneration.  The barrel, bores, wall and cell pattern
//   are byte-for-byte the rev-7 geometry.
//
//   STILL THE DOMINANT FLEX, unchanged by this rev: the rev-7 anti-slop CF
//   sleeve.  Until that sleeve is bonded into tube A's bore, the 1 mm annulus
//   around the telescoped sub-arm dwarfs everything above - fit it first, then
//   these changes are worth having.
//
// rev 9 (+2 in clamp length):  CLAMP_L 150 -> 200.8 mm, i.e. 50.8 mm (2 in)
//   longer, 25.4 mm (1 in) added at EACH end.  The body is built symmetric
//   about x = 0, so simply raising CLAMP_L grows it an inch each way with no
//   other repositioning; the joint step (STEP_X = 8) stays put, so tube A's
//   grip goes 79 -> 104.4 mm and tube B's 63 -> 88.4 mm.  Same reasoning as
//   rev 6: a clamshell resists the tube nodding by the couple between its two
//   end grips, so stiffness goes roughly as grip span squared.
//
//   Knock-ons handled in this rev:
//     - VORONOI FIELD REGENERATED over the longer body.  x_half must track
//       CLAMP_L/2 - 4 mm end-cap land: 71 -> 96.4.  Regenerated with
//       gen_cyl_voronoi.py args "20 5.5 55 10 1 42 96.4".  9 windows per
//       crest, was 6; spacing / strut width / band all unchanged, so the look
//       is identical, just three more windows.  Cells now reach x = -81.6 ..
//       +83.8 (was +/-56).  The old 150 mm field is kept at
//       old/voronoi_cells_cyl_rev8_L150.scad.
//     - BOLT_FRAC 0.40 -> 0.435, outer stations +/-60 -> +/-87.35.  Two
//       constraints bracket this and 0.435 sits between them:
//         * cells now run out to x = 83.8, and rev 8 established that the
//           outer squeeze must land on SOLID barrel, not on skeletonised
//           shell - so the station has to be > 83.8;
//         * the ear spans station +/-EAR_W/2 and the end chamfer starts at
//           CLAMP_L/2 - CHAMFER = 98.9, so the station has to be < 90.9.
//       Unsqueezed barrel hanging past the outer bolts is 13.05 mm, actually
//       a shade better than rev 8's 15.  Ceiling is now ~0.452.
//     - BOLT_N is new (default 3) so the station count is a one-word change
//       instead of an edit to the BOLT_X literal.  BOLT_N = 3 reproduces the
//       rev-8 layout exactly; BOLT_N = 5 adds stations at +/-43.7 and takes
//       10 bolts instead of 6.
//
//   (The rev-9 "3 stations over 200.8 mm" flag is resolved by rev 10 below.)
//
//   *** FLAG - COSTS 25.4 mm OF SUB-ARM REACH (DESIGN 2).  The clamp now
//   buries 156.4 mm of the 330 mm sub-arm instead of 131, leaving 173.6 mm
//   exposed instead of 199.  On a gradiometer that is 25.4 mm less standoff
//   between the fluxgate and the drone body, and standoff is the whole point
//   of the sub-arm.  Worth a longer sub-arm tube if the flex fix matters more
//   than the reach. ***
//
//   *** FLAG - DESIGN 1's 6 in SPLINT IS NOW TOO SHORT.  rev 6 already warned
//   the 152.4 mm splint barely out-reached a 150 mm clamp; at 200.8 it does
//   not span the clamp at all and would float inside it.  DESIGN 1 needs a
//   10 in / 254 mm 22 mm CF splint before it is built at this length.
//   DESIGN 2 (the part being printed) telescopes tube-in-tube and is
//   unaffected. ***
//
//   MASS, measured off the exported DESIGN 2 meshes (not estimated):
//     rev 8   half_bolt 44.00 / half_nut 44.04 cm3   (pair 88.04, ~109 g PLA)
//     rev 9   half_bolt 55.72 / half_nut 55.76 cm3   (pair 111.48, ~138 g PLA)
//     rev 10  half_bolt 59.00 / half_nut 59.05 cm3   (pair 118.05, ~146 g PLA)
//   rev 10's 8-bolt change adds 3.28 cm3 per half (the 2 extra ear pairs),
//   ~4 g each, plus 2 more brass SHCS + nuts.
//   +27% for +34% length - the three extra voronoi windows pay back part of
//   it.  ~29 g added to the airframe at the joint; that is right at the drone
//   CG for a cross-brace centre joint, but on a sub-arm joint it is 29 g out
//   on a lever arm, so check CG before committing.  200.8 mm still lays down
//   easily along X on the A2L's 330 x 320 bed.
//
// rev 10 (8 bolts):  BOLT_N 3 -> 4, so 6 -> 8 bolts (4 stations x top+bottom).
//   Stations move from [-87.35, 0, +87.35] to [-87.35, -29.12, +29.12,
//   +87.35]; the outer pair and BOLT_FRAC are unchanged, the middle station
//   splits into two.  Pitch 87.35 -> 58.23 mm, back under rev 8's 60 mm even
//   though the body is a third longer.
//
//   THE REAL WIN IS NOT THE PITCH - IT IS THAT THE SUB-ARM FINALLY GETS TWO
//   GRIP RINGS.  In DESIGN 2, tube A occupies the bore out to A_END = +4 and
//   the sub-arm starts at STEP_X + TRANS/2 = +12.  With 3 stations the middle
//   one sat at x = 0, i.e. still on TUBE A, so the sub-arm was clamped by the
//   +87.35 station ALONE.  One ring is a point support: it sets the sub-arm's
//   position but does nothing to stop it nodding, so the printed clamp was
//   contributing almost no angular restraint on the cantilevered side - the
//   side that carries the magnetometer and does all the swinging.  Splitting
//   to 4 stations puts one at +29.12 and one at +87.35, a 58.23 mm couple arm
//   on the sub-arm, and mirrors it on tube A (-87.35 / -29.12).  Each tube now
//   gets a proper two-ring grip.  This matters more than the rev 6 / rev 9
//   length increases did, because those lengthened a grip that was already
//   one-sided.
//
//   Station-to-tube map, worth re-checking if STEP_X or BOLT_FRAC ever move:
//     -87.348  tube A      -29.116  tube A
//     +29.116  tube B      +87.348  tube B
//   Nothing may sit in 4.0 .. 12.0 - that span is the bore transition cone,
//   where there is no tube OD to squeeze against.
//
//   Knock-ons: none in the geometry.  The 2 new ears are the same ears; the
//   voronoi field is untouched (cells are in the theta 48..132 crest band, the
//   ears and their bolt holes are at z = +/-23.5, so they never interact); and
//   the M4 x 20 length calc is per-station and unchanged.  Cost is the 2 extra
//   ears' material plus 2 more brass SHCS + nuts.
//
//   BUY: 8 x M4 x 20 brass SHCS + 8 x M4 brass or nylon hex nuts per clamp,
//   not 6.  NO STEEL, NO ZINC - this joint sits near the fluxgate.
//
// rev 11 (DESIGN 4 - 25.75 <-> 25.75 butt coupler):  Adds a fourth design for
//   joining TWO TUBES OF 25.75 mm MEASURED OD end to end.  Nothing about the
//   clamp's architecture changes - it is DESIGN 1's symmetric butt joint with
//   a 0.25 mm smaller tube - so every lesson baked into revs 6-10 (200.8 mm
//   body, 4 bolt stations, two grip rings per tube, voronoi crest field)
//   carries over untouched.
//
//   What actually moves:
//     - OD_A / ID_A are no longer hard 26 / 24.  They are now set by DESIGN,
//       the same way OD_B / ID_B already were, so DESIGN 4 can shrink BOTH
//       ends.  Designs 1-3 still resolve to 26 / 24 - their geometry is
//       byte-for-byte unchanged.
//     - BORE_A = BORE_B = 25.95 (was 26.2) and OUTER_D = 35.75 (was 36).
//       The 5 mm grip wall, the 0.2 mm bore clearance and the 2.0 mm seam gap
//       are all unchanged, so the clamp closes on the tube exactly as before.
//     - EAR_Z follows OUTER_D automatically (17.875 + 5.5 = 23.375, was
//       23.5), so the ears and all 8 bolt holes drop 0.125 mm with the body.
//       Nothing else is keyed to that number.
//     - The voronoi field needs NO regeneration.  Its cutters run from
//       VOR_R_IN 10.5 to VOR_R_OUT 22 radially; the new wall sits between
//       12.975 and 17.875, comfortably inside that span, so the windows still
//       punch clean through at both faces.  The cells are positioned in
//       (x, theta) and CLAMP_L is unchanged, so the pattern is identical.
//
//   BOLT STATION MAP (the thing rev 10 cared about).  The butt joint sits at
//   x = 0 and both tubes are the same OD, so the bore is one continuous
//   25.95 cylinder and EVERY station lands on tube:
//     -87.348 / -29.116  tube A        +29.116 / +87.348  tube B
//   Each tube gets a two-ring grip on a 58.23 mm couple arm - the condition
//   rev 10 had to split a station to achieve on DESIGN 2.  DESIGN 4 gets it
//   for free from the symmetry, and unlike DESIGN 2 there is no transition
//   cone for a station to fall into.
//
//   *** SPLINT IS NOT A DROP-IN FROM DESIGN 1 - READ THIS. ***
//   A butt joint has no telescoping overlap, so ALL of the bending across the
//   joint is carried by the internal splint; the printed clamshell only stops
//   pull-out and hinging.  The splint therefore has to be a real fit in the
//   tube bore, and that depends on the tube's ID, which is an ASSUMPTION here:
//   ID_A/ID_B for DESIGN 4 are set to 23.75, i.e. the project's usual 1 mm
//   3K CF wall under a 25.75 OD.  *** MEASURE THE ACTUAL ID BEFORE BUYING THE
//   SPLINT.  It does not affect the printed part at all - the clamp grips the
//   OD - it only sizes the splint and the preview ghost. ***
//   With a 23.75 ID the nearest standard 3K tube under it is 20 ID / 22 OD,
//   which leaves ~0.9 mm of RADIAL annulus.  Per rev 7's finding, an unfilled
//   annulus at a joint is a hinge, so the DESIGN 4 splint must be EPOXY-BONDED
//   INTO BOTH BORES, not slip-fitted - the bondline is what takes up the gap.
//   Unfilled or silica/glass-thickened epoxy only (West 105/205 + 406, 3M
//   DP420).  *** NOT JB Weld or any metal-filled epoxy - those are iron-filled
//   and this joint sits near the fluxgate. ***
//   SPLINT_L for DESIGN 4 is 254 mm (10 in), not 152.4: rev 9 established that
//   a 6 in splint does not span a 200.8 mm clamp and would float inside it.
//   254 mm gives ~26.6 mm of bonded engagement past each end of the clamp.
//
//   HARDWARE (as shipped at rev 11): 8 x M4 x 20 brass SHCS + 8 x M4 brass
//   or nylon hex nuts per clamp.  *** SUPERSEDED BY REV 12 - the default is
//   now all-nylon, and NUT_AF / CBORE_D follow HW. ***  NO STEEL, NO ZINC.
//
//   MASS, measured off the exported DESIGN 4 meshes (not estimated):
//     half_bolt 52.83 cm3 / half_nut 52.88 cm3  (pair 105.71, ~131 g PLA)
//   That is 10% LIGHTER than rev 10's DESIGN 2 pair (118.05 cm3, ~146 g), and
//   the reason is not the 0.25 mm of OD - it is that DESIGN 2 carries a
//   22.2 mm bore over half its length, i.e. a 6.9 mm wall on the small end.
//   A same-size butt coupler runs the full 25.95 bore end to end, so the wall
//   is the nominal 4.9 mm everywhere.
//
//   BUILD ENVELOPE: 200.8 x 16.9 x 57.8 mm per half, seam face down.  Lays
//   along X on the A2L's 330 x 320 bed with both halves on one plate.
//
// rev 12 (M4 NYLON hardware + 0.25 mm tighter bore):  Two requested changes.
//
//   SCOPE - the two changes have deliberately DIFFERENT reach, so be clear
//   which is which before printing any other design off this file:
//     - the BORE correction (a) is DESIGN-4-ONLY, via BORE_ADJ.  It is a fit
//       correction for one measured tube, not a lesson about the others.
//     - the NYLON pockets (b) follow HW and therefore apply to ALL FOUR
//       DESIGNS.  That is correct and intended: which metal the bolts are made
//       of is a hardware decision, not a per-design one, so if DESIGN 2 is
//       ever rebuilt with nylon hardware it wants the nylon pockets too.
//   Consequence, verified rather than assumed: at HW = "brass" the exported
//   DESIGN 1 / 2 / 3 halves have a facet-for-facet IDENTICAL geometry to
//   rev 11 (11624 / 8744, 11818 / 8938, 12920 / 10040 facets; identical facet
//   sets - the raw files differ only in CGAL's facet emission ORDER, which is
//   not stable between runs and means nothing).  At HW = "nylon" they differ
//   from rev 11 by exactly the eight counterbores and eight hex pockets, and
//   in nothing else.
//
//   (a) BORE 0.25 mm SMALLER - THE TUBE NOW SEATS.  The printed rev-11 part
//   measured 0.25 mm too big in the bore for the tube to seat, so the tube sat
//   loose in the shell instead of being pinched by it.  New parameter BORE_ADJ
//   (DESIGN 4 only, -0.25) is added to the derived bores:
//       BORE_A = BORE_B = OD + BORE_CLR + BORE_ADJ = 25.75 + 0.2 - 0.25 = 25.70
//   i.e. 25.95 -> 25.70, and the net fit on a 25.75 mm measured tube goes from
//   +0.20 mm diametral CLEARANCE to -0.05 mm diametral INTERFERENCE.  That sign
//   flip is the point, not the size of it: a clamshell only grips if the bore
//   is smaller than the tube when the halves are drawn together, and with a
//   positive clearance the bolts ran out of travel against the ear pads before
//   the shell ever touched carbon.  SEAM_GAP (2.0) is 40x the interference, so
//   there is no risk of the parting faces bottoming before the bore bites.
//     Deliberately NOT changed with it:
//       - BORE_CLR stays 0.2 (it is the generic slip allowance used by all four
//         designs; this is a DESIGN-4 fit correction, so it belongs in its own
//         term, not in the shared one).
//       - OUTER_D stays OD_A + 2*WALL = 35.75.  The 0.25 comes out of the bore,
//         not the OD, so the grip wall goes 4.90 -> 5.025 mm.  Keeping OUTER_D
//         put means EAR_Z, the 8 bolt stations, the end chamfers and the whole
//         voronoi field are untouched (cutters span r 10.5..22; the wall now
//         sits 12.85..17.875, still well inside).  NO FIELD REGENERATION.
//       - The mouth lead-in chamfers track BORE_A automatically.
//     *** THE BORE IS NOW AN INTERFERENCE FIT: the halves will NOT drop onto
//     the tube by hand and should not.  Start all 8 bolts loose, then pull the
//     shell down evenly - centre stations first, working outward. ***
//
//   (b) M4 NYLON BOLTS AND NUTS (HW = "nylon").  *** FASTENER SIZE
//   SUPERSEDED BY REV 13 - IT IS M5 NOW.  Everything below about nylon's
//   behaviour still holds; only the sizes and torques moved. ***  New HW selector drives the
//   two pockets and the preview colours; "brass" reproduces rev 11 exactly.
//     - NUT_AF 7.5 -> 7.2 on nylon.  A moulded PA66 M4 nut runs much closer to
//       the 7.0 nominal than a machined brass one, and 0.25 mm/flat of slop let
//       it rock and round its own corners off in the printed pocket under
//       torque.  0.10 mm/flat still assembles by hand and keeps the nut keyed.
//       Wall at the pinch points is 1.90 mm (was 1.75), so the pocket got a
//       hair stronger, which is where the torque reaction lands.
//     - CBORE_D 8.0 -> 8.2 on nylon: moulded heads carry a gate witness and
//       more diametral spread than a turned brass head, and a nylon head that
//       binds on the counterbore wall reads as "tight" long before the joint
//       is actually loaded.  Depth stays 4.0 (nylon M4 SHCS head is 7.0 x 4.0,
//       same as steel), so the head still finishes flush.
//     - BOLT_D stays 4.4 and NUT_T stays 4.0; M4 x 20 is still the length
//       (BOLT_LEN_MIN = 17.2).  Nylon M4 x 20 SHCS is a stock size.
//     *** TORQUE - THE ONE THING THAT MATTERS ON NYLON.  Target 0.5-0.6 N.m,
//     hard ceiling 0.8 N.m.  No torque wrench: run the bolt to finger-tight,
//     then 1/8 to 1/4 turn with the key, no more.  A nylon M4 strips its own
//     threads at a torque a brass one shrugs off, and a stripped bolt in a
//     captive-nut pocket is an awkward extraction.  Use a well-fitting 2.5 mm
//     key - a sloppy key rounds the moulded socket out before the thread
//     complains, and then you have no way to tighten OR remove it. ***
//     *** PRELOAD / GRIP.  8 nylon M4 at 0.55 N.m give roughly a third of the
//     clamp force 8 brass M4 give at 1.8 N.m.  The rev-12 interference bore in
//     (a) buys back a useful part of that - the shell now arrives in contact
//     with the carbon with zero bolt force spent getting there - but this joint
//     is measurably less stiff than the brass build.  If the joint still nods
//     under load the fixes in order are: re-torque after the first heat soak
//     and first flights (nylon CREEPS, more than brass, more than the PLA);
//     then BOLT_N 4 -> 5 for 10 bolts; then go back to brass, which is equally
//     clean magnetically.  Do NOT answer it with more torque. ***
//     NO washers under the heads - the counterbore floor is the bearing face
//     and a nylon washer there just adds one more creeping layer.
//
//   PRINTED GEOMETRY DELTA vs rev 11, DESIGN 4 - all three verified by
//   measuring the re-exported meshes, not by reading the parameters back:
//     bore          25.936 -> 25.686 mm  (nominal 25.95 -> 25.70; both read
//                   0.014 under nominal because an $fn = 96 bore is an
//                   inscribed polygon, so the real interference on a 25.75
//                   tube is -0.064 not -0.050.  Same effect in rev 11, so the
//                   DELTA is exactly -0.250.)
//     hex pocket    7.500 -> 7.200 mm across flats  (8 off, nut half)
//     counterbore   8.000 -> 8.200 mm diameter      (8 off, bolt half)
//   Facets 11620 -> 11628 (bolt half) and 8740 -> 8748 (nut half): +8 each,
//   i.e. only the eight pockets moved.  Bounding box is unchanged at
//   200.80 x 16.88 x 57.75 mm per half.
//
//   MASS, measured off the exported DESIGN 4 meshes (not estimated):
//     rev 11  half_bolt 52.83 / half_nut 52.88 cm3  (pair 105.71, ~131 g PLA)
//     rev 12  half_bolt 53.59 / half_nut 53.84 cm3  (pair 107.43, ~133 g PLA)
//   +0.76 / +0.96 cm3 per half, about +1 g each in PLA.  That is the 0.125 mm
//   of extra grip wall the tighter bore leaves behind, less what the two
//   enlarged pockets take back - and it is material added exactly where the
//   part does its work, so it is a better trade than the number suggests.
//
//   *** THE REV-11 EXPORTED STLs DO NOT CARRY THESE CHANGES.  BOTH HALVES HAVE
//   BEEN RE-EXPORTED AT REV 12 under the same filenames
//   (tube_clamp_connector_25.75-25.75_AI_half_bolt.stl / _half_nut.stl); the
//   rev-11 pair is archived in old/ with a _rev11 suffix.  If you print from a
//   slicer project saved before 2026-10-02, RE-IMPORT THE STLs. ***
//
//   FILE NOTE: voronoi_cells_cyl.scad (the rev-9 field, 9 cells, x_half 96.4)
//   was missing from this folder and is now kept alongside the .scad, so the
//   part is self-contained and no longer renders off a copy in the old
//   "3d printer parts/ai-revision" tree.
//
//   BUY: 8 x M4 x 20 nylon/PA66 SHCS + 8 x M4 nylon hex nuts per clamp.
//   *** SUPERSEDED BY REV 13: IT IS M5 x 16 NOW, NOT M4 x 20. ***
//   NO STEEL, NO ZINC.
//
// rev 13 (M4 -> M5 NYLON):  Requested change of fastener size.  rev 12's bore
//   correction stands untouched; only the hardware moved.  This is NOT a
//   one-number swap - an M5 socket head does not fit the ear the M4 build used,
//   so the ear grew, and that is the one thing to be aware of before printing.
//
//   THE EAR HAD TO GROW: EAR_H 11 -> 14.  An M5 SHCS head is 8.5 mm across
//   against M4's 7.0, so its counterbore goes 8.2 -> 9.7 mm.  In the 11 mm ear
//   that left (11 - 9.7)/2 = 0.65 mm of wall over the counterbore - about one
//   and a half extrusion widths, which would have split on the first torque,
//   and this is the one pocket that must not fail because the head bears
//   directly on it.  EAR_H 14 restores sane walls:
//     over the counterbore (Z)   0.65 -> 2.15 mm
//     over the hex pocket  (Z)   1.40 -> 2.90 mm
//     beside the hex pocket (X)  3.27 -> 3.27 mm  (EAR_W unchanged at 16)
//   The hex pocket walls now beat what the M4 build had, which is the right
//   way round: that pocket reacts the torque, and rev 13 roughly doubles it.
//
//   WHAT THE TALLER EAR DRAGS WITH IT (all derived, nothing else to edit):
//     - EAR_Z = OUTER_D/2 + EAR_H/2 goes 23.375 -> 24.875, so all 8 bolt holes
//       sit 1.5 mm further out from the tube axis.
//     - Part Z bounding box 57.75 -> 63.75 mm.  Printed seam-face-down that is
//       a bed FOOTPRINT of 200.8 x 63.75 per half, still trivially fine; build
//       height stays 16.88 mm.
//     - The bolts' 1.5 mm longer lever arm off the barrel very slightly
//       increases the ear-root bending moment.  The root is a hull gusset onto
//       a 35.75 mm barrel and the ear is 16 mm wide, so this is not close to
//       being a limit - but it is the reason not to push EAR_H past about 16.
//     - NOT affected: the voronoi field (cells live in the theta 48..132 crest
//       band, the ears are at z = +/-EAR_Z, they never interact), the bores,
//       CLAMP_L, the 4 bolt stations, the end chamfers.  NO FIELD REGENERATION.
//     - Still clears the end chamfer: outer station 87.348 + EAR_W/2 = 95.348
//       against a chamfer starting at 98.9.
//
//   THE REST OF THE M5 CHANGE, by the numbers:
//     BOLT_D       4.4 -> 5.4   (same +0.4 over nominal the M4 build used)
//     CBORE_D      8.2 -> 9.7 nylon / 8.0 -> 9.5 brass   (M5 head 8.5)
//     CBORE_DEPTH  4.0 -> 5.0   (M5 head is 5.0 tall; still flush)
//     NUT_AF       7.2 -> 8.2 nylon / 7.5 -> 8.5 brass   (M5 nut 8.0 AF)
//     NUT_T        4.0 -> 5.0   (M5 nut is 4.0 thick)
//     NUT_THK      3.2 -> 4.0
//     BOLT_LEN_MIN 17.2 -> 16.0  ->  *** M5 x 16, NOT M4 x 20. ***
//   M5 x 16 puts the bolt tip flush with the nut's outer face.  M5 x 20 is the
//   easier size to source and works fine, it just stands ~3 mm proud past the
//   ear; nylon trims flush with a sharp knife.  Nothing shorter than 16.
//
//   *** THE GOOD NEWS - M5 LARGELY FIXES REV 12'S PRELOAD PROBLEM.  rev 12 had
//   to warn that 8 nylon M4 give roughly a third of brass M4's clamp force, and
//   on this part grip = bolt preload = joint stiffness.  M5 has 14.2 mm2 of
//   tensile stress area against M4's 8.78, i.e. 1.62x the thread, and takes
//   about double the torque (1.0-1.1 N.m vs 0.55).  Preload per bolt, F ~
//   T/(0.2 d):
//       M4 nylon @ 0.55 N.m    ~690 N    x8 =  5.5 kN
//       M5 nylon @ 1.10 N.m   ~1100 N    x8 =  8.8 kN
//       M4 brass @ 1.80 N.m   ~2250 N    x8 = 18.0 kN
//   So nylon goes from ~30% of the brass build's grip to ~50%, for 8 g of extra
//   printed ear and no loss of magnetic cleanliness.  Combined with rev 12's
//   interference bore - which puts the shell in contact with the carbon before
//   any bolt force is spent getting there - this is a usable all-nylon joint in
//   a way the M4 version was marginal.  The rev-12 escalation path still
//   applies if it ever nods under load: re-torque after heat soak, then
//   BOLT_N 4 -> 5, then brass.  Not more torque. ***
//
//   *** TORQUE AND TOOLING.  M5 nylon: 1.0-1.1 N.m target, 1.5 N.m ceiling.
//   No wrench -> finger-tight then 1/4 turn.  THE KEY SIZE CHANGED: M5 SHCS
//   takes a 4 mm hex key, not the 2.5 mm the M4 build used.  Use one that fits
//   properly - a sloppy key rounds out a moulded PA66 socket long before the
//   thread complains, and a rounded socket on a captive-nut joint cannot be
//   tightened OR removed.  Nylon creeps: re-torque after the first heat soak
//   and the first flights. ***
//
//   MASS, measured off the exported DESIGN 4 meshes (not estimated):
//     rev 11 (M4 brass)  half_bolt 52.83 / half_nut 52.88 cm3  (pair 105.71,
//                                                               ~131 g PLA)
//     rev 12 (M4 nylon)  half_bolt 53.59 / half_nut 53.84 cm3  (pair 107.43,
//                                                               ~133 g PLA)
//     rev 13 (M5 nylon)  half_bolt 55.98 / half_nut 56.60 cm3  (pair 112.58,
//                                                               ~140 g PLA)
//   +2.39 / +2.76 cm3 per half over rev 12, i.e. ~3 g each in PLA and ~6.4 g
//   on the pair: the 3 mm taller ears across 8 ear pads, less what the bigger
//   pockets take back.  The nut half gains more than the bolt half because its
//   hex pocket removes less than the enlarged counterbore does.
//   Facet counts are UNCHANGED from rev 12 (11628 / 8748) - the ear got taller
//   and the pockets wider, but no feature was added or removed.
//   Nylon M5 hardware is still lighter than the brass M4 it replaces, so
//   against the rev-11 brass build the assembled joint is close to a wash.
//
//   BUILD ENVELOPE: 200.80 x 16.88 x 63.75 mm per half, measured off the
//   exported meshes (Z bbox was 57.75 at rev 12; X and Y unchanged).  Seam face
//   down, that is a 200.80 x 63.75 bed footprint and 16.88 mm of build height.
//   Both halves still fit one plate.
//
//   VERIFIED ON THE RE-EXPORTED MESHES, not read back off the parameters:
//     counterbore diameter      9.700  (nominal 9.7)
//     hex pocket across flats   8.200  (nominal 8.2, from 9.469 across corners)
//     through hole diameter     5.400  (nominal 5.4)
//     ear tip radius           31.875  (= EAR_Z + EAR_H/2)
//     bore diameter            25.686  (UNCHANGED from rev 12 - the M5 change
//                                       did not disturb rev 12's fit fix)
//
//   *** RE-EXPORTED.  Both DESIGN 4 halves have been re-exported at rev 13
//   under the usual filenames; the rev-12 pair is archived in old/ with a
//   _rev12 suffix and the rev-11 pair with _rev11.  A rev-11 or rev-12 PRINTED
//   part CANNOT take M5 hardware - the ear is 3 mm too short and the holes are
//   1 mm too small.  Reprint, do not drill. ***
//
//   BUY: 8 x M5 x 16 nylon/PA66 SHCS + 8 x M5 nylon hex nuts per clamp
//   (M5 x 20 acceptable, trim proud ends).  A 4 mm hex key.
//   NO STEEL, NO ZINC.
//
// Peter Freedman / AuPt Industries - rev 13 - 2026-10-02
// =====================================================================


/* [Design selector] */
DESIGN = 4;                 // 1: 26<->26   2: 26<->22   3: 26<->20
                            // 4: 25.75<->25.75  (rev 11 butt coupler)


/* [Output] */
PART = "assembly";          // "half_bolt" | "half_nut" | "assembly" (fit preview)
                            //   rev 8: the halves differ - print ONE OF EACH.
                            //   "half" is kept as a legacy alias for half_bolt.
SHOW_TUBES  = true;         // ghost CF tubes + splint in assembly preview
SHOW_BOLTS  = true;         // ghost M5 SHCS + hex nuts in assembly preview


/* [Tube A - big end, set automatically by DESIGN] */
//   DESIGNS 1-3 -> 26/24 cross-brace    DESIGN 4 -> 25.75/23.75 (rev 11)
// rev 11: ID_A only sizes the splint and the preview ghost - the printed
// clamp grips the OD and never touches the bore.  *** DESIGN 4's 23.75 is an
// ASSUMED 1 mm 3K wall; measure the real tube before buying splint stock. ***
OD_A = (DESIGN == 4) ? 25.75 : 26;
ID_A = (DESIGN == 4) ? 23.75 : 24;


/* [Tube B - small end, set automatically by DESIGN] */
//   DESIGN 1 -> 26/24    DESIGN 2 -> 22/20    DESIGN 3 -> 20/18
//   DESIGN 4 -> 25.75/23.75  (same as tube A - straight butt coupler)
OD_B = (DESIGN == 1) ? 26 : (DESIGN == 2) ? 22 : (DESIGN == 3) ? 20 : 25.75;
ID_B = (DESIGN == 1) ? 24 : (DESIGN == 2) ? 20 : (DESIGN == 3) ? 18 : 23.75;


/* [Internal CF splint - the 22 mm x 6 in tube] */
SPLINT_OD = 22;
SPLINT_ID = 20;
SPLINT_L  = (DESIGN == 4) ? 254 : 152.4;
                            // 6 in.  *** rev 9: TOO SHORT for a 200.8 mm clamp -
                            //   it no longer spans the body and would float
                            //   inside it.  DESIGN 1 needs a 10 in / 254 mm
                            //   splint at this clamp length.  DESIGN 2 (the
                            //   printed part) telescopes and is unaffected. ***
                            //   rev 11: DESIGN 4 ships 254 (10 in) for exactly
                            //   that reason - ~26.6 mm of engagement past each
                            //   end of the 200.8 mm body.
// DESIGN 1 uses a separate CF splint inside both bores (shown as ghost).
// DESIGN 2 the sub-arm tube itself telescopes in (no separate splint).
// DESIGN 3 uses an integral printed spigot instead (22 won't fit 18 ID).
// DESIGN 4 (rev 11) uses the splint like DESIGN 1, but BONDED not slipped:
//   a 20/22 splint in a 23.75 bore leaves ~0.9 mm of radial annulus, and
//   rev 7 showed an unfilled annulus at a joint is a hinge.  Epoxy both ends
//   (West 105/205 + 406 or 3M DP420 - NEVER iron-filled "metal" epoxy).
//   If the measured ID comes out nearer 24, a 22/24 splint is the better buy
//   and this parameter pair should follow it.


/* [Anti-slop CF sleeve - rev 7, DESIGN 2 only] */
// Purchased 3K CF tube (vendor shorthand "22mm x 24mm" = ID x OD), cut to
// SLEEVE_L and epoxy-bonded INSIDE tube A's 24 mm bore, flush with tube A's
// cut end.  The sub-arm then slides into the sleeve's 22 mm ID instead of
// rattling in a 24 mm one.  Ghost geometry only - nothing prints from this.
SLEEVE_SHOW = true;
SLEEVE_OD   = 24;           // bonded into ID_A (24) - epoxy takes up the tolerance
SLEEVE_ID   = 22;           // slip fit on the 22 mm sub-arm OD; dress the OD to suit
SLEEVE_L    = 60;           // = telescoping overlap = the couple arm resisting tilt.
                            //   Longer is stiffer but buries more of the 330 mm
                            //   sub-arm; 60 sits inside tube A's grip zone.


/* [Clamp body] */
CLAMP_L   = 200.8;          // clamp length along X (tube axis).  rev 6: 120 -> 150,
                            //   rev 9: 150 -> 200.8 (+2 in, 1 in each end) to
                            //   stiffen the joint further against hinging.
                            //   The body is symmetric about x = 0, so this one
                            //   number sets the length.  IF YOU CHANGE IT, also
                            //   regenerate the voronoi field at x_half =
                            //   CLAMP_L/2 - 4 (see [Voronoi lightening]).
WALL      = 5;              // radial wall over the tube OD
BORE_CLR  = 0.2;            // diametral slip clearance on the tube OD
                            //   (generic, shared by all four designs - leave it)
BORE_ADJ  = (DESIGN == 4) ? -0.25 : 0;
                            // rev 12: DESIGN-4 FIT CORRECTION.  The printed
                            //   rev-11 bore measured 0.25 mm too large for the
                            //   tube to seat, so the tube sat loose in the
                            //   shell instead of being pinched by it.  This
                            //   term takes the bore 25.95 -> 25.70, which on a
                            //   25.75 measured tube is -0.05 mm diametral
                            //   INTERFERENCE instead of +0.20 clearance.  The
                            //   sign flip is the point: a clamshell only grips
                            //   if the bore is under the tube when the halves
                            //   are drawn together.  Kept separate from
                            //   BORE_CLR so DESIGNS 1-3 stay unchanged, and
                            //   taken out of the BORE, not the OD, so OUTER_D,
                            //   EAR_Z, the bolt stations and the voronoi field
                            //   all stay exactly where they are.
                            //   If a future tube mikes differently, change
                            //   OD_A/OD_B to the measured OD and leave this at
                            //   -0.25 - it is the press-fit allowance, not a
                            //   measurement error.
SEAM_GAP  = 2.0;            // designed gap at the parting line so bolts can
                            //   draw the halves DOWN onto the tube (the grip)
CHAMFER   = 1.5;            // bore mouth lead-in + body end chamfer
TRANS     = 8;              // axial length of the OD step / cone (designs 2,3)


/* [Bolt ears - M5 NYLON SHCS, NON-FERROUS ONLY] */
// rev 13: M5 throughout (was M4).  Every number in this block that touches the
// fastener moved, and EAR_H had to move with them - see the rev 13 note.
HW = "nylon";               // rev 12: "nylon" (default) | "brass".
                            //   Drives NUT_AF, CBORE_D and the preview colours.
                            //   *** NYLON M5 TORQUE: 1.0-1.1 N.m, ceiling 1.5.
                            //   No wrench -> finger-tight then 1/4 turn.  (M4
                            //   nylon was 0.55 / 0.8; M5 takes about double
                            //   because the thread area is 1.62x.)
                            //   Use a well-fitting 4 mm key - M5 SHCS takes 4,
                            //   not the 2.5 mm the M4 build used.  A sloppy key
                            //   rounds the moulded socket out before the thread
                            //   ever complains, and then you can neither
                            //   tighten nor remove it.  Nylon creeps: RE-TORQUE
                            //   after the first heat soak and first flights. ***
BOLT_FRAC   = 0.435;        // outer bolt stations as a fraction of CLAMP_L.
                            //   rev 8: 0.35 -> 0.40; rev 9: 0.40 -> 0.435, i.e.
                            //   +/-60 -> +/-87.35 on the longer body.
                            //   Grip span 120 -> 174.7 mm; the clamp resists the
                            //   tube nodding by the couple between its two end
                            //   grips, so pushing the stations out is stiffness
                            //   for zero mass.  It also keeps the outer squeeze
                            //   off the voronoi field (cells now reach x = 83.8)
                            //   and onto solid barrel.
                            //   Ceiling is ~0.452: the ear spans station +/-8
                            //   and the end chamfer starts at 98.9.
BOLT_N      = 4;            // number of X stations, evenly spaced from
                            //   -BOLT_FRAC*CLAMP_L to +BOLT_FRAC*CLAMP_L.
                            //   rev 10: 3 -> 4, i.e. 6 -> 8 bolts.  Stations
                            //   land at +/-87.35 and +/-29.12, 58.23 mm pitch.
                            //   3 -> +/-87.35 and 0 (6 bolts, rev-8 hardware)
                            //   5 -> +/-87.35, +/-43.67, 0 (10 bolts)
                            //   Bolt holes live in the ears at z = +/-EAR_Z,
                            //   well clear of the crest cells (theta 48..132),
                            //   so a station never lands in a voronoi window.
BOLT_X      = (BOLT_N <= 1) ? [0]
              : [for (i = [0 : BOLT_N-1])
                    BOLT_FRAC*CLAMP_L * (2*i/(BOLT_N-1) - 1)];
                            // X stations; top + bottom ear at each -> 2*BOLT_N bolts
EAR_W       = 16;           // ear size along X
EAR_H       = 14;           // ear radial height beyond the body OD (along Z).
                            //   rev 13: 11 -> 14, FORCED BY THE M5 HEAD.  The
                            //   M5 counterbore is 9.7 mm across; in an 11 mm
                            //   ear that leaves (11-9.7)/2 = 0.65 mm of wall
                            //   over it, about 1.5 extrusion widths - it would
                            //   have blown out on the first torque.  14 gives
                            //   2.15 mm over the counterbore and 2.90 mm over
                            //   the hex pocket.  Knock-on: EAR_Z is derived, so
                            //   it goes 23.375 -> 24.875 and the 8 bolt holes
                            //   move 1.5 mm further out; part Z bbox 57.75 ->
                            //   63.75.  Nothing else is keyed to it - the
                            //   voronoi cells live in the theta 48..132 crest
                            //   band and the ears are nowhere near them.
EAR_Y       = 22;           // ear depth along Y (bolt runs through this)
EAR_R       = 3;            // ear corner radius
BOLT_D      = 5.4;          // M5 shank clearance.  rev 13: 4.4 -> 5.4, the
                            //   same +0.4 over nominal the project used for M4.
                            //   These bolts are the only thing keying the two
                            //   shells against sliding on each other in
                            //   torsion, so less slop = less twist.
                            //   Ream to 5.0 if a bolt fights the printed hole -
                            //   and on NYLON do ream rather than force it: a
                            //   nylon M5 will shear its head off before it
                            //   cuts its way through PLA.
CBORE_D     = (HW == "nylon") ? 9.7 : 9.5;
                            // SHCS head recess - "half_bolt" only.
                            //   rev 13: an M5 SHCS head is 8.5 x 5.0 (M4's was
                            //   7.0 x 4.0), so 8.2/8.0 -> 9.7/9.5 - the same
                            //   +1.2 nylon / +1.0 brass convention rev 12 set.
                            //   The nylon figure is the larger because a
                            //   moulded PA66 head carries a gate witness and
                            //   more diametral spread than a turned brass one,
                            //   and a head binding on the counterbore wall
                            //   feels "tight" long before the joint is actually
                            //   loaded.  Bearing is on the counterbore FLOOR,
                            //   so opening the diameter costs no seat area.
                            //   *** THIS is what forced EAR_H 11 -> 14. ***
CBORE_DEPTH = 5.0;          // head recess depth.  rev 13: 4.0 -> 5.0, because
                            //   an M5 SHCS head is 5.0 tall (M4's was 4.0).
                            //   Still exactly flush.  Each half's ear is only
                            //   EAR_Y/2 - SEAM_GAP/2 = 10 mm deep in Y, so this
                            //   leaves a 5 mm floor under the head - that floor
                            //   carries the whole bolt preload in bearing, and
                            //   5 mm of 5-perimeter PLA is ample.
NUT_AF      = (HW == "nylon") ? 8.2 : 8.5;
                            // captive hex nut across-flats - "half_nut" only.
                            //   rev 13: an M5 hex nut is 8.0 AF (M4's was 7.0),
                            //   so 7.2/7.5 -> 8.2/8.5, keeping rev 12's
                            //   +0.10/flat nylon and +0.25/flat brass.  A
                            //   moulded PA66 nut sits much closer to nominal
                            //   than a machined brass one, and 0.25 of slop let
                            //   it rock and round its own corners off in the
                            //   pocket under torque; 0.10 still drops in by
                            //   hand and keeps the nut properly keyed.
                            //   In the taller rev-13 ear the pinch-point walls
                            //   are 2.90 mm in Z and 3.27 mm in X - better than
                            //   the M4 build had, which matters because this
                            //   pocket is what reacts the (now doubled) torque.
NUT_T       = 5.0;          // hex pocket depth.  rev 13: 4.0 -> 5.0, because
                            //   an M5 nut is 4.0 thick (M4's was 3.2).  Keeps
                            //   rev 8's +0.8 of pocket over the nut so the nut
                            //   seats below the ear face and the two halves
                            //   never bear nut-to-ear.


/* [Design-3 integral stepped spigot] */
SP3_SHOULDER = 3.0;         // half-thickness of the central registration web
SP3_A_L      = 35;          // spigot length into the 24 mm bore (A side)
SP3_B_L      = 40;          // spigot length into the 18 mm bore (B side, longer:
                            //   the cantilevered sub-arm sees the bending)
SP3_FIT      = 0.4;         // diametral under-size of spigot vs tube ID
SP3_CABLE_D  = 10.0;        // through bore for the DB-9 sensor cable


/* [Voronoi lightening - rev 2] */
VORONOI   = true;           // true: skeletonise the crests | false: rev-1 solid clamp
VOR_R_IN  = 10.5;           // inner radius the cell cutters reach (< bore wall, so holes punch through)
VOR_R_OUT = 22.0;           // outer radius of the cutters (> body OD 18, with margin for the
                            //   chord dip across wide cells so windows fully open at the surface)
VOR_PEG_R = 0.45;           // radius of the per-vertex radial peg (sets cell corner rounding)
// The cell field itself (positions / density / strut width) lives in
// voronoi_cells_cyl.scad - regenerate with gen_cyl_voronoi.py <spacing> <inset>
// <min_area> <seam_drop> <rows> <band_half_deg> <x_half>.
// rev 9: "20 5.5 55 10 1 42 96.4" (11 mm struts, x_half = CLAMP_L/2 - 4 =
//   200.8/2 - 4).  9 cells per crest; cells span x = -81.6 .. +83.8.
//   rev 6 was "20 5.5 55 10 1 42 71" -> old/voronoi_cells_cyl_rev8_L150.scad.
// KEEP x_half IN STEP WITH CLAMP_L - too small leaves a bald band mid-body,
// too large runs the windows into the end caps.


/* [Branding] */
BRAND_ENABLE = false;       // rev 2: off on the voronoi skeleton (engraving breaks over cells)
BRAND_TEXT  = "AuPt Industries";
BRAND_FONT  = "Helvetica";
BRAND_SIZE  = 5;
BRAND_DEPTH = 1.1;


/* [Rendering] */
$fn = 96;
e   = 0.01;


// =====================================================================
// DERIVED
// =====================================================================
BORE_A  = OD_A + BORE_CLR + BORE_ADJ;   // bore that grips tube A OD
BORE_B  = OD_B + BORE_CLR + BORE_ADJ;   // bore that grips tube B OD
                                    // rev 12: BORE_ADJ is 0 on DESIGNS 1-3
                                    //   (26.2 / 22.2 / 20.2 unchanged) and
                                    //   -0.25 on DESIGN 4 -> 25.70 both ends.
OUTER_D = OD_A + 2 * WALL;          // 36 (35.75 on DESIGN 4) - constant body OD
                                    //   (small end just gets a thicker,
                                    //   stiffer wall)
EAR_Z   = OUTER_D / 2 + EAR_H / 2;  // ear centre height

// rev 8 bolt length check.  Head seats CBORE_DEPTH into the bolt half, the nut
// bears on the pocket FLOOR NUT_T in from the nut half's outer face (bolt
// tension pulls it that way - see the captive-nut convention), and SEAM_GAP
// is already accounted for inside EAR_Y.  Add the nut's own thickness:
NUT_THK      = 4.0;                 // rev 13: M5 hex nut, 4.0 thick (M4's was
                                    //   3.2).  DIN 934 profile; PA66 M5 nuts
                                    //   are 4.0 as well.
BOLT_LEN_MIN = EAR_Y - CBORE_DEPTH - NUT_T + NUT_THK;   // 16.0 -> use M5 x 16
                                    // rev 13: 17.2 -> 16.0.  M5 x 16 lands the
                                    //   bolt tip flush with the nut's outer
                                    //   face - the ideal.  M5 x 20 also works
                                    //   and is the easier size to find, but it
                                    //   stands ~3 mm proud past the ear face;
                                    //   nylon trims flush with a sharp knife.
                                    //   Do NOT go shorter than 16.

STEP_X    = (DESIGN == 2) ? 8 : 0;  // telescoping pushes the OD step off-centre.
                                    //   DESIGN 4 is a symmetric butt joint, so
                                    //   0 like DESIGN 1 - and with BORE_A ==
                                    //   BORE_B the TRANS cone degenerates to a
                                    //   plain cylinder, giving one continuous
                                    //   25.95 bore end to end.

// Where tube A's cut end lands (DESIGN 2): the A grip bore stops here and the
// bore cones down to the B bore over TRANS.  Cut tube A to land ON this plane -
// the sleeve is bonded in flush with it, and the sub-arm's exposed 22 mm OD is
// what the clamp grips from STEP_X + TRANS/2 outward.
A_END     = STEP_X - TRANS/2;       // +4 for DESIGN 2
SLEEVE_X0 = A_END - SLEEVE_L;       // -56: inboard end of sleeve = insertion depth
USE_SPIGOT = (DESIGN == 3);

// Design-3 spigot diameters (fit the tube IDs)
SP3_A_OD = ID_A - SP3_FIT;          // 23.6 into 24 ID
SP3_B_OD = ID_B - SP3_FIT;          // 17.6 into 18 ID


// =====================================================================
// HELPERS
// =====================================================================
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

// rounded tab in the Y=0 seam plane: w along X, h along Z, y along Y
module rounded_ear(w, h, y, r) {
    hull()
        for (sx = [-1, 1]) for (sz = [-1, 1])
            translate([sx*(w/2 - r), 0, sz*(h/2 - r)])
                rotate([90, 0, 0])
                    translate([0, 0, -y/2])
                        cylinder(r = r, h = y);
}

// solid cylinder lying along X from x0 to x1
module xcyl(d, x0, x1) {
    translate([x0, 0, 0]) rotate([0, 90, 0]) cylinder(d = d, h = x1 - x0);
}

// solid cone lying along X (d0 at x0 -> d1 at x1)
module xcone(d0, d1, x0, x1) {
    translate([x0, 0, 0]) rotate([0, 90, 0])
        cylinder(d1 = d0, d2 = d1, h = x1 - x0);
}


// =====================================================================
// VORONOI CREST SKELETON  (rev 2)
// =====================================================================
// One radial "peg" per cell vertex: a thin cylinder running from VOR_R_IN out
// to VOR_R_OUT along the local radial direction at axial x and angle theta.
// hull() over a cell's pegs makes a wedge that punches that (convex) cell clean
// through the wall.  theta convention matches the cell file: 0 deg = +Z top
// seam, 90 deg = -Y crest, 180 deg = -Z bottom seam.
module vor_peg(x, theta) {
    translate([x, 0, 0])
        rotate([theta, 0, 0])
            translate([0, 0, VOR_R_IN])
                cylinder(r = VOR_PEG_R, h = VOR_R_OUT - VOR_R_IN, $fn = 16);
}

module vor_cells_one_crest() {
    for (cell = cyl_cells)
        hull() for (v = cell) vor_peg(v[0], v[1]);
}

// Cut both crests: the generated field is the -Y crest (theta 25-155); mirror
// across Y to skeletonise the +Y crest the same way.  Symmetric, so both
// printed halves get an identical cell pattern.
module voronoi_cut() {
    vor_cells_one_crest();
    mirror([0, 1, 0]) vor_cells_one_crest();
}


// =====================================================================
// BOLT EARS  (top + bottom tab at every BOLT_X, fused to the body)
// =====================================================================
module ears_pos() {
    for (x = BOLT_X)
        for (sz = [-1, 1])
            // Clip the gusset back to the ear's Y depth: the body-slice hull
            // fuses the ear to the barrel (no floating ear), but left unclipped
            // it widens the ear out to the body OD in Y and would BURY the bolt
            // holes.  Clipping to EAR_Y keeps a flat ±EAR_Y/2 face the bolt and
            // counterbore break through cleanly.
            intersection() {
                hull() {
                    xcyl(OUTER_D, x - EAR_W/2, x + EAR_W/2);
                    translate([x, 0, sz * EAR_Z])
                        rounded_ear(EAR_W, EAR_H, EAR_Y, EAR_R);
                }
                translate([x - EAR_W/2 - e, -EAR_Y/2, -OUTER_D])
                    cube([EAR_W + 2*e, EAR_Y, 2*OUTER_D]);
            }
}

// rev 8: KIND selects what the outer ear face gets.  Only the -Y face is cut,
// because every half is generated as the -Y half (the assembly flips the second
// one 180 deg about X), so y = -EAR_Y/2 is always the OUTER ear face of the
// part being printed.  Printed seam-face-down that face sits 10 mm ABOVE the
// plate looking UP, so both recesses are upward-opening pockets with a floor -
// no bridge, no support.
//   "bolt" -> Ø CBORE_D round counterbore, SHCS head drops in flush
//   "nut"  -> NUT_AF hex pocket, nut is captive and cannot spin
module bolt_holes(kind = "bolt") {
    for (x = BOLT_X)
        for (sz = [-1, 1]) {
            // through clearance hole along Y
            translate([x, -(EAR_Y/2 + e), sz * EAR_Z])
                rotate([-90, 0, 0])
                    cylinder(d = BOLT_D, h = EAR_Y + 2*e);
            // outer-face recess
            translate([x, -(EAR_Y/2 + e), sz * EAR_Z])
                rotate([-90, 0, 0])
                    if (kind == "nut")
                        // No rotate about the bolt axis here: the default $fn=6
                        // start vertex lands on +X, so the 8.66 across-CORNERS
                        // runs along the ear's 16 mm X span and the 7.5 across-
                        // FLATS runs along its tighter 11 mm Z span - 1.75 mm
                        // of wall at the pinch points instead of 1.17.
                        // (The usual "flat at 12 o'clock" rule is for recesses
                        // whose axis is HORIZONTAL in the print and so need a
                        // self-bridging roof.  Here the bolt axis stands
                        // vertical and the pocket opens upward onto a floor -
                        // there is no roof to bridge, so it does not apply.)
                        cylinder($fn = 6, d = NUT_AF/cos(30), h = NUT_T + e);
                    else
                        cylinder(d = CBORE_D, h = CBORE_DEPTH + e);
        }
}


// =====================================================================
// BORE PROFILE  (subtracted from the shell to grip the tube ODs)
// =====================================================================
module grip_bores() {
    if (USE_SPIGOT) {
        // design 3: grip bores stop short of centre, leaving a web
        xcyl(BORE_A, -CLAMP_L/2 - e, -SP3_SHOULDER);
        xcyl(BORE_B,  SP3_SHOULDER,  CLAMP_L/2 + e);
    } else {
        xcyl(BORE_A, -CLAMP_L/2 - e, STEP_X - TRANS/2);
        xcone(BORE_A, BORE_B, STEP_X - TRANS/2, STEP_X + TRANS/2);
        xcyl(BORE_B,  STEP_X + TRANS/2, CLAMP_L/2 + e);
    }
    // mouth lead-in chamfers so the tubes start easily
    xcone(BORE_A + 2*CHAMFER, BORE_A, -CLAMP_L/2 - e, -CLAMP_L/2 + CHAMFER);
    xcone(BORE_B, BORE_B + 2*CHAMFER, CLAMP_L/2 - CHAMFER, CLAMP_L/2 + e);
}


// =====================================================================
// FULL (UN-SPLIT) BODY
// =====================================================================
module full_body(kind = "bolt") {
    difference() {
        union() {
            // ---- outer shell with the tube ODs bored out ----
            difference() {
                union() {
                    // chamfered cylindrical body
                    xcone(OUTER_D - 2*CHAMFER, OUTER_D,
                          -CLAMP_L/2, -CLAMP_L/2 + CHAMFER);
                    xcyl(OUTER_D, -CLAMP_L/2 + CHAMFER, CLAMP_L/2 - CHAMFER);
                    xcone(OUTER_D, OUTER_D - 2*CHAMFER,
                          CLAMP_L/2 - CHAMFER, CLAMP_L/2);
                    ears_pos();
                }
                grip_bores();
            }

            // ---- design-3 only: central web + stepped registration spigot ----
            if (USE_SPIGOT) {
                // web disk linking the two spigots (fills the gap between bores)
                xcyl(BORE_A - 0.4, -SP3_SHOULDER - e, SP3_SHOULDER + e);
                // spigot into tube A (24 ID), extends back into the A grip zone
                xcyl(SP3_A_OD, -(SP3_SHOULDER + SP3_A_L), -SP3_SHOULDER + e);
                // spigot into tube B (18 ID)
                xcyl(SP3_B_OD, SP3_SHOULDER - e, SP3_SHOULDER + SP3_B_L);
            }
        }

        // ---- design-3 cable bore straight through the spigot core ----
        if (USE_SPIGOT)
            xcyl(SP3_CABLE_D, -CLAMP_L/2 - e, CLAMP_L/2 + e);

        // ---- voronoi crest skeleton (rev 2) ----
        if (VORONOI) voronoi_cut();

        // ---- bolts ----
        bolt_holes(kind);
    }
}


// =====================================================================
// ONE PRINTABLE HALF  (the -Y side, set back by SEAM_GAP/2)
// =====================================================================
// The seam is cut SEAM_GAP/2 short of Y=0 so that when the two halves are
// bolted together they pinch the tube BEFORE the parting faces touch -
// that residual squeeze is the clamping grip.
module half(kind = "bolt") {
    difference() {
        intersection() {
            full_body(kind);
            translate([-300, -300, -300]) cube([600, 300 - SEAM_GAP/2, 600]);
        }
        // branding engraved AXIALLY along the -Y barrel crest (Z=0), which runs
        // clear of the ears (at Z=+-23.5) for the full body length.  The glyph
        // extrude points +Y (away from a viewer on the -Y side), so per the
        // project's branding-mirror rule it is NOT mirrored - it reads correctly
        // as engraved.  rev 2: off by default on the voronoi skeleton (the cell
        // field is exactly where this text used to sit), gate with BRAND_ENABLE.
        if (BRAND_ENABLE)
        translate([0, -OUTER_D/2 + BRAND_DEPTH, 0])
            rotate([90, 0, 0])
                linear_extrude(height = BRAND_DEPTH + 1)
                    text(BRAND_TEXT, size = BRAND_SIZE, font = BRAND_FONT,
                         halign = "center", valign = "center");
    }
}


// =====================================================================
// ASSEMBLY PREVIEW
// =====================================================================
// col/alpha are arguments, not an outer color() wrap: a color() INSIDE the
// module wins over one outside it, so wrapping the call silently does nothing.
module ghost_tube(od, id, x0, x1, col = [0.2, 0.2, 0.2], alpha = 0.35) {
    color(col, alpha)
        difference() {
            xcyl(od, x0, x1);
            xcyl(id, x0 - e, x1 + e);
        }
}

// M5 SHCS + captive hex nut, drawn where the real hardware sits, so the
// preview shows whether an M5 x 16 actually reaches the nut.
// rev 12: colour follows HW - natural off-white for nylon, yellow for brass -
// so the preview can't quietly disagree with what the pockets were cut for.
// rev 13: head 7.0 -> 8.5, shank 4.0 -> 5.0, nut 7.0 -> 8.0 AF.  These are the
// NOMINAL hardware sizes, deliberately not the pocket sizes - the gap you see
// in the preview between ghost and pocket IS the fit clearance.
HW_COL   = (HW == "nylon") ? "#efe9dc" : "#b58b2a";
HEAD_D   = 8.5;                     // M5 SHCS head diameter
SHANK_D  = 5.0;                     // M5 nominal
NUT_AF_N = 8.0;                     // M5 hex nut across flats
module ghost_hardware() {
    for (x = BOLT_X)
        for (sz = [-1, 1]) {
            // head, seated at the bottom of the counterbore on the bolt half
            color(HW_COL, 0.9)
                translate([x, -(EAR_Y/2 - CBORE_DEPTH), sz * EAR_Z])
                    rotate([90, 0, 0]) cylinder(d = HEAD_D, h = CBORE_DEPTH);
            // shank, head seat -> far side of the nut
            color(HW_COL, 0.9)
                translate([x, -(EAR_Y/2 - CBORE_DEPTH), sz * EAR_Z])
                    rotate([-90, 0, 0]) cylinder(d = SHANK_D, h = BOLT_LEN_MIN);
            // captive nut in the hex pocket on the nut half
            color(HW_COL, 0.9)
                translate([x, EAR_Y/2 - NUT_T, sz * EAR_Z])
                    rotate([-90, 0, 0])
                        cylinder($fn = 6, d = NUT_AF_N/cos(30), h = NUT_THK);
        }
}

module assembly() {
    color("#f2a620")                       half("bolt");
    // rev 8: rotate, NOT mirror.  Up to rev 7 this line was
    // mirror([0,1,0]) half(), which is a reflection - not something you can do
    // to a physical print.  You mate the real parts by flipping the second one
    // 180 deg about the tube axis, i.e. (x,y,z) -> (x,-y,-z).  That only equals
    // the mirror if the half is symmetric about z=0, and the voronoi field is
    // very nearly but NOT exactly so (cell 1 runs theta 62.3..117.8 about the
    // 90 deg crest).  Purely cosmetic - the bores and all 6 bolt stations sit
    // at +/-EAR_Z and are symmetric in z, so either way the holes line up - but
    // now that the two halves are DIFFERENT parts the preview should show what
    // you actually assemble.
    color("#c98512") rotate([180, 0, 0]) half("nut");

    if (SHOW_BOLTS) ghost_hardware();

    if (SHOW_TUBES) {
        L = 70;
        if (DESIGN == 1 || DESIGN == 4) {   // rev 11: both are butt + splint
            ghost_tube(OD_A, ID_A, -CLAMP_L/2 - L,  0);     // tube A
            ghost_tube(OD_B, ID_B,  0, CLAMP_L/2 + L);      // tube B
            // 22 mm CF splint inside both bores, bridging the joint
            ghost_tube(SPLINT_OD, SPLINT_ID, -SPLINT_L/2, SPLINT_L/2,
                       [0.1, 0.1, 0.1], 0.55);
        } else if (DESIGN == 2) {
            // tube A from the left, cut to land on the bore step at A_END
            ghost_tube(OD_A, ID_A, -CLAMP_L/2 - L, A_END);
            // sub-arm telescoped in as far as the sleeve reaches
            ghost_tube(OD_B, ID_B, SLEEVE_X0, CLAMP_L/2 + L);
            // rev 7 anti-slop sleeve, bonded in tube A flush with its cut end
            if (SLEEVE_SHOW)
                ghost_tube(SLEEVE_OD, SLEEVE_ID, SLEEVE_X0, A_END,
                           "#3aa0d8", 0.75);
        } else {
            ghost_tube(OD_A, ID_A, -CLAMP_L/2 - L, -SP3_SHOULDER);
            ghost_tube(OD_B, ID_B,  SP3_SHOULDER,  CLAMP_L/2 + L);
        }
    }
}


// =====================================================================
if      (PART == "half_bolt") half("bolt");
else if (PART == "half_nut")  half("nut");
else if (PART == "half")      half("bolt");   // legacy alias (pre-rev-8)
else                          assembly();
