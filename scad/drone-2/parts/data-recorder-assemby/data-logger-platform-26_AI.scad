// =====================================================================
// ARRIS M900  -  Data-Logger Platform, slip-on collar clamp  (26 mm, rev 2)
// =====================================================================
// One-piece logger platform that SLIPS ONTO a single 26 mm OD CF tube
// from the tube END and locks with two CLOSED-RING COLLARS spaced
// CLAMP_SPACING apart.  Each collar is a full 360 deg hoop fused to the
// plate at its crown, split by a narrow slot at the bottom; two ears
// hang below the slot and pinch it shut with ONE M3 bolt threading into
// a brass heat-set insert in the far (+X) ear.  Logger bolts to four
// raised bosses, 92.5 (X) x 149 (Y) M3 pattern.
//
// 26 mm rev 1  (2026-07-30)  PORT OF data-logger-platform-20_AI rev 3 TO THE
//   26 mm TUBE.  Geometry, fasteners, plate, rim, lattice, bosses, insert
//   seats and branding are otherwise IDENTICAL to that file, including its
//   rev-2 heat-set logger mount and its rev-3 haunch ribs.  Everything that
//   changed is listed under "WHAT CHANGED FOR 26 mm" below.
//
//   WHICH TUBE THIS IS.  26 mm OD is the CROSS-BRACE tube (3K matte CF,
//   24 mm ID / 26 mm OD x 500 mm), not the 20/22 mm magnetometer sub-arm.
//   So this variant hangs the logger on the strut cross brace itself
//   rather than out on a sub-arm.  That is the magnetically BETTER place
//   for it: the logger is a noise source, and parking it at the brace
//   centre keeps it as far as the airframe allows from both fluxgates out
//   on their sub-arms, instead of ~150 mm from one of them.  It also puts
//   the logger mass on the drone centreline, which is CG-neutral.
//   If you actually wanted the 22 mm sub-arm, use the -22 file, not this.
//
// WHAT CHANGED FOR 26 mm
//   TUBE_OD  20   -> 26      BORE_D 20.4 -> 26.4 (same +0.4 house clearance)
//   OUTER_R  13.2 -> 16.2    whole plate + rim ride 3 mm higher off the axis
//   CLAMP_L  30   -> 39      keeps the file's 1.5 x OD collar-length rule
//   CLAMP_KEEP_Y 44 -> 48    solid lattice band must still cover CLAMP_L
//   HAUNCH_X 18.3 -> 22.5    re-solved, NOT scaled by eye — see below
//   HAUNCH_RIBS 3 -> 4       3 ribs over 39 mm left a 17.5 mm gap; 4 restores
//                            the ~12 mm rib pitch the 20 mm part had
//   EAR_YW   16   -> 20      ear stays ~half the collar length, so the pinch
//                            load still spreads over the middle of the slot
//   UNCHANGED ON PURPOSE: WALL 3.0, SLOT_W 1.2, CLAMP_SPACING 130, the whole
//   plate (130 x 185 x 5 — grown in rev 2 for a battery bay, reverted in
//   rev 3, see the plate section), rim, hex lattice, 92.5 x 149 logger pattern, and
//   every fastener.  One hardware kit covers the 20 / 22 / 26 mm platforms.
//
//   WHY HAUNCH_X HAD TO BE RE-SOLVED, NOT SCALED.  The rib is the common
//   external tangent between the hoop and a bead under the plate, so its
//   reach and the free arc left to pinch the tube are coupled through
//   HAUNCH_THETA.  Simply keeping 18.3 on a 16.2 mm hoop puts the bead
//   almost on top of the hoop OD (the assert floor is 17.4) and the tangent
//   degenerates toward the crown: 174 deg free arc but a nearly useless
//   3.4x base.  22.5 holds the SAME 1.39 x OUTER_R reach ratio the 20 mm
//   part used, and lands on 148 deg of free arc vs its 150 — same trade,
//   same margin, one size up.
//
//   MEASURED / DERIVED at 26 mm, HAUNCH=false vs true:
//     crown contact band       8.74 mm wide (half-base 4.37)
//     joint base half-width    4.37 -> 22.50 mm   (5.1x)
//     roll stiffness (~base^2)                     ~26x
//     plate lever ratio        14.9:1 -> 2.9:1
//     rib tangent line         74 deg from horizontal (self-supporting)
//     lowest rib point on hoop Z = -4.4, far above BOLT_Z = -21.7
//
//   SINGLE PINCH BOLT IS STILL RIGHT AT 26 mm — the bigger ring is EASIER
//   to squeeze, not harder.  Slot travel to take up the 0.4 mm bore
//   clearance is 0.4*pi = 1.26 mm regardless of diameter (SLOT_W 1.2 is
//   sized for exactly that), while ring stiffness against ovalising falls
//   as 1/R^3 — at the same 3 mm wall the 26 mm hoop is ~0.54x as stiff as
//   the 20 mm one.  Grip torque about the tube axis also RISES with radius
//   for the same bolt tension.  If you still want belt-and-braces on a
//   39 mm collar, the change is two bolts per station straddling mid-span,
//   not a fatter single bolt.
//
// FASTENERS  Collar (1 bolt per station, 2 stations = 2 total):
//              2x M3 x 16 mm brass SHCS
//              2x M3 x 5.7 mm brass heat-set inserts (far / +X ear,
//              melted in flush from the +X outer face)
//              Head is deeply counterbored (CB_HEAD_H) in the -X ear so
//              a 16 mm bolt reaches full insert engagement (~5.5 mm).
//            Logger mount:
//              4x M3 x 12 mm brass or nylon SHCS, threading straight
//                down from above into
//              4x M3 x 5.7 mm brass heat-set inserts, melted into the
//                PLATE UNDERSIDE at each boss position.
//                Push each insert in until it STOPS: the bore steps
//                O4.0 -> O3.4 at the top of the seat, which sets the
//                install depth for you and gives the insert a hard
//                shoulder — tightening the logger bolt pulls the brass
//                UP into that step instead of loading the knurls alone.
//                Seated, the insert sits ~0.7 mm recessed from the
//                underside.  The seat stays open at the underside, so
//                an over-long bolt just protrudes; it cannot bottom out.
//            MAGNETIC HYGIENE — NO STEEL, NO ZINC-PLATED HARDWARE.
//            Brass inserts only — steel inserts anywhere on the brace
//            will show up in the gradiometer data.
//
// PRINT  INVERTED: rim/logger side DOWN on the bed, collars pointing UP.
//        5 mm brim.  Bambu A2L, 0.4 nozzle, SUNLU PLA 2.0, 0.20 mm layers,
//        5 perimeters, 55% gyroid.  (CLAUDE.md's PETG 245/80 is the house
//        default and this part is happy in PETG too — PLA is what is
//        actually loaded.  PLA CREEPS under sustained bolt tension:
//        RE-TORQUE both pinch bolts and all four logger bolts after the
//        first flights and after any hot day in the sun.)
//        Footprint 130 x 185 mm, 59.4 mm tall as printed — well inside
//        the 330 x 320 x 325 bed.
//        SUPPORT IS REQUIRED IN TWO PLACES — read this before slicing:
//          1. Under the plate field.  The 1 cm rim rests on the bed and
//             the plate sits RIM_H above it, so the inverted plate is a
//             downward tray cavity.  Tree/organic support releases clean
//             off the flat underside.
//          2. INSIDE BOTH COLLAR BORES.  This is the cost of the closed
//             ring: the bore axis is horizontal in every flat orientation,
//             so the bore roof is a ~26 mm arch that will droop without
//             support — and it is a bigger arch than the 20 mm part's, so
//             do not skip it.  It cannot be teardropped away: this is a
//             clamping bore and has to stay round.  Let the slicer support
//             the bores and ream them lightly on assembly — the tube seats
//             on the collar FLANKS, which print clean, so a little roof
//             texture does not affect grip.
//        The hex plate lattice needs NO support: inverted, its cells are
//        vertical through-holes with no roof at all.
//        The ears print as upstanding blocks with horizontal bolt/insert
//        holes; minor droop at the hole crowns is normal and clears with
//        a 3 mm drill.
//        HAUNCH RIBS NEED NO SUPPORT.  Inverted, each rib rises off the
//        plate and leans INWARD as it climbs, following its tangent line at
//        about 74 deg from horizontal — the ideal side of the 45 deg
//        threshold.  They also widen the collar's footprint on the plate,
//        which is the surface the slicer is already supporting, so support
//        volume barely moves.
//
// COORDS  +X drone right, +Y drone forward (along tube), +Z up.
//         Z = 0 at the tube axis.  Plate above, collar slot + ears below.
//
// Peter Freedman / AuPt Industries - 26 mm rev 3 - 2026-10-26
//   rev 3: BATTERY BAY REMOVED — rev 2's plate growth reverted.  Plate is
//   130 x 185 again (was 145.7 x 229.45), i.e. the tray is now sized around
//   the 92.5 x 149 logger bolt pattern and the collar footprint, nothing more.
//   Logger pattern re-centred (LOGGER_Y_OFF 22.225 -> 0).  Pattern spacing,
//   collars, haunches, rim, lattice and every fastener unchanged.
//   Also rev 3: a CABLE PASS-THROUGH PORT centred in each short (+/-Y) rim
//   wall - 20 mm wide x the full 10 mm rim height, half-round, OPEN AT THE
//   RIM'S TOP EDGE so cables drop in from above, arcing down to a rounded
//   bottom tangent to the plate top.  See the cable-port section for why it is
//   a notch and not a closed circle, and for the one print caveat.
//   rev 2: plate grown for a battery section — 5.5 in clear width inside the
//   rim, 1.75 in longer.  Logger pattern shifted to the FRONT (+Y) of the
//   tray (LOGGER_Y_OFF); the battery bay is the clear area at the REAR.
//   Pattern spacing, collars and fasteners unchanged.
// =====================================================================


/* [Tube] */
TUBE_OD = 26;           // cross-brace CF tube OD (24 ID / 26 OD x 500)
BORE_D  = 26.4;         // +0.4 mm clearance, house convention


/* [Collar body] */
WALL    = 3.0;          // hoop wall thickness
CLAMP_L = 39;           // collar length per station (1.5x tube OD)
SLOT_W  = 1.2;          // pinch slot — closes ~0.4 mm onto the tube


/* [Collar stations along tube] */
CLAMP_SPACING = 130;    // two collars at Y = +/-65 — wide anti-rock baseline


/* [Collar-to-plate haunches] */
// The hoop crown is TANGENT to the plate underside: sunk PLAT_OV it fuses over
// a band only 2*sqrt(R^2 - (R-PLAT_OV)^2) = 8.74 mm wide.  So a 65 mm plate
// half-width hangs off a 4.37 mm half-base — a 14.9:1 lever ratio — and every
// bit of logger load, side gust and asymmetric CG tries to PEEL that band.
// The haunch is a wing that leaves the plate underside at HAUNCH_X and runs
// down TANGENT to the hoop, so the base widens without adding a stress riser
// on the hoop wall.  Built as a convex hull with the hoop itself, which is what
// guarantees tangency.
HAUNCH        = true;   // false = bare tangent crown (no ribs)
HAUNCH_X      = 22.5;   // outboard reach at the plate, from the tube axis.
                        //   THIS IS THE STIFFNESS/CLAMPING TRADE — see the
                        //   header.  Reach outboard and the tangent point walks
                        //   DOWN the hoop, fusing more of the ring to a rigid
                        //   plate and leaving less free arc to pinch shut.
                        //   Re-solved for the 26 mm hoop (do NOT reuse the
                        //   20 mm part's 18.3 — on a 16.2 mm hoop that sits
                        //   almost on the OD and the tangent degenerates):
                        //     18.5 -> 172 deg free (bead nearly on the hoop OD;
                        //             ~zero added closure stiffness, only 4.2x
                        //             base.  Fall back here ONLY if a collar
                        //             will not grip.)
                        //     22.5 -> 148 deg free  <-- DEFAULT, 5.1x base.
                        //             Same 1.39 x OUTER_R reach ratio, and
                        //             within 2 deg of the free arc, that the
                        //             20 mm part shipped with.
                        //     29.5 -> 120 deg free (6.7x base, stiffest).  Only
                        //             with a test print that proves the collar
                        //             still closes onto the tube - do not ship
                        //             this without checking.
                        //   Below 17.4 the bead touches the hoop OD and the
                        //   tangent degenerates; an assert catches it.
                        //   The assert floor is 115 deg, looser than the advice
                        //   above on purpose - it is a hard limit, not a
                        //   recommendation.  HAUNCH_FREE_ARC reports your pick.
HAUNCH_RIBS   = 4;      // discrete ribs per side, not one continuous wing.
                        //   Roll stiffness comes from how FAR the material sits
                        //   from the tube axis, not from filling the gap, so
                        //   ribs at the same reach buy most of the benefit of a
                        //   solid wing for about a third of the mass.  4 (not
                        //   the 20 mm part's 3) because CLAMP_L grew to 39:
                        //   3 ribs would leave a 17.5 mm unbraced gap.  Set to
                        //   1 with HAUNCH_RIB_T = CLAMP_L for the solid wing.
HAUNCH_RIB_T  = 4.0;    // rib thickness along Y.  Outer ribs sit flush with
                        //   the collar ends, where they do the most good.
HAUNCH_BEAD_R = 1.2;    // rounded terminus where the rib meets the plate —
                        //   no knife edge, and it overlaps INTO the plate so
                        //   the joint is a solid volume, not a tangent line


/* [Pinch ears — hang below the slot, bolt axis along X] */
EAR_XW  = 10;           // ear thickness in X (each side of the slot)
EAR_YW  = 20;           // ear width in Y — insert needs the meat, and this
                        //   keeps the ear ~half the (longer) collar length
EAR_H   = 12;           // ear drop below the hoop OD
EAR_R   = 2.5;          // ear corner radius
EAR_TRIM_Z = 1.0;       // ears' flat outer faces start this far above the
                        // hoop bottom, so the bolt head and insert land on
                        // true parallel faces, not on the blend skirt


/* [Collar fasteners — M3 brass SHCS + M3 brass heat-set insert] */
// Bolt through the NEAR (-X) ear, threading into an insert in the FAR
// (+X) ear.  Both holes are bored from well outside the part inward to a
// FIXED seat plane, so the blend skirt flaring over them cannot bury the
// bolt head or the insert face.
CB_BOLT_D   = 3.4;      // M3 shank clearance (near ear)
CB_HEAD_D   = 6.0;      // M3 socket-head counterbore (head ~5.5)
CB_HEAD_H   = 5.0;      // deep — buys the M3x16 its full insert engagement
INSERT_D    = 4.0;      // M3 brass heat-set insert seat — VERIFY vs your inserts
INSERT_LEN  = 5.7;      // ref M3 insert length (engagement ~5.5 mm)


/* [Platform plate] */
// rev 3 (2026-10-26): BATTERY BAY REMOVED.  rev 2 had grown the plate to
// 145.7 x 229.45 to park a battery alongside/behind the logger; the plate is
// back to the rev-1 envelope, which is sized around the 92.5 x 149 bolt
// pattern and nothing else.  Pattern is re-centred (LOGGER_Y_OFF = 0), so the
// tray is symmetric about the collars again.  Margins inside the rim:
//   X  124.0 clear - 92.5 pattern - 9 boss = 11.25 mm each side
//   Y  179.0 clear - 149  pattern - 9 boss = 10.50 mm each side
// Y CANNOT go much below this: the collars run to Y = +/-(65 + 39/2) = 84.5,
// so anything under PLAT_Y 169 leaves collar hanging past the plate edge.
PLAT_X = 130;           // 124.0 clear + 2 x RIM_W rim walls
PLAT_Y = 185;           // sized on the 149 mm bolt pattern + collar coverage
PLAT_T = 5.0;           // stiffness scales as t^3 — 5 mm flat plate
PLAT_R = 6.0;


/* [Retaining rim — 1 cm wall around the logger] */
RIM_H = 10.0;           // 1 cm tall wall all around (doubles as stiffener)
RIM_W = 3.0;            // wall thickness


/* [Cable pass-through ports — both short (+/-Y) rim walls] */
// rev 3: a 20 mm cable port centred in each SHORT rim wall (the 130 mm ends,
// at Y = +/-PLAT_Y/2), so connection cables leave the tray fore and aft
// instead of being pinched over the rim.
//
// WHY IT IS A HALF-ROUND NOTCH, NOT A CLOSED CIRCLE.  A closed 20 mm hole
// cannot exist in a 10 mm wall — it would have to extend 10 mm below the wall,
// i.e. straight through the 5 mm plate, taking a 20 mm bite out of the tray
// floor at the very edge where the rim gets its stiffness.  So the port is a
// half-round notch through the full 10 mm rim height.  The plate is untouched:
// the cut is clipped at PLAT_TOP_Z either way.
//
// ORIENTATION — rev 3b flipped this 180 deg.  The notch is now the LOWER half
// of a 20 mm circle centred on the RIM CROWN, so it is OPEN AT THE TOP: a
// 20 mm wide gap in the rim's top edge, arcing down to a rounded bottom that
// is tangent to the plate top face.  Cables DROP IN from above instead of
// having to be threaded end-first through a closed-top slot — which is the
// point, since the logger is bolted down before the harness is dressed.
//   Consequence to know: because it is a true half circle, the opening is
//   20 mm wide at the rim crown and tapers to a POINT at the floor.  If you
//   want 20 mm of clear width down at floor level as well, this wants to be a
//   straight-sided U rather than a half circle — say so and I will swap the
//   cylinder for a hull of two bottom-corner fillets.
//
// If you want a CLOSED round hole instead, the wall sets the ceiling:
// CABLE_PORT_D must be <= RIM_H (10 mm) and you would centre it at
// PLAT_TOP_Z + RIM_H/2.  Two 10 mm closed holes carry less cable than one
// 20 mm top-open notch, which is why the notch is the default.
//
// PRINTING — this is the one cost of flipping it.  Inverted (rim crown DOWN
// on the bed) the notch is 20 mm wide at the bed and NARROWS as it climbs, so
// the arc closes over the void and the last few mm near the crown of the arc
// are a shallow bridge.  It is a short span in a non-critical cosmetic spot:
// expect light droop, clean it with a knife, or let the slicer drop support in
// the two notches if you want it crisp.  (The previous apex-up version needed
// no support at all — that is what was traded away for top loading.)
CABLE_PORT   = true;
CABLE_PORT_D = 20.0;    // 2 cm — clear width at the tray floor


/* [Logger mount — 92.5 (X) x 149 (Y) M3 pattern on raised bosses] */
LOGGER_DX     = 92.5;   // hole-centre spacing across X
LOGGER_DY     = 149;    // hole-centre spacing along Y (along tube)
LOGGER_Y_OFF  = 0;      // rev 3: back to CENTRED.  rev 2 shifted the pattern
                        //   +22.225 to push the logger to the front and open a
                        //   battery bay at the rear; with the bay gone there is
                        //   no reason to be off-centre, and centred keeps the
                        //   logger mass over the collar midspan.
LOGGER_HOLE_D = 3.4;    // M3 clearance ABOVE the insert — bolt overrun path
BOSS_OD       = 9;
BOSS_H        = 5.0;    // logger sits proud — washer/airflow (kept < RIM_H so
                        //   the logger drops inside the rim)


/* [Logger threaded inserts — M3 brass heat-set, same insert as the collar] */
// The seat opens at the plate UNDERSIDE, which faces UP in the inverted
// print orientation — clean vertical walls, no support, which is exactly
// what heat-setting wants.
LN_INSERT_D       = 4.0;    // seat O — same insert as INSERT_D above.
                            //   Heat-set = knurl OD minus ~0.1-0.2 mm (melted
                            //   plastic flows into the knurls).  VERIFY vs
                            //   your inserts before printing all four.
LN_INSERT_LEN     = 5.7;    // M3 x 5.7 brass insert (engagement ~5.5 mm)
LN_INSERT_DEPTH   = 6.4;    // = insert + 0.7 mm so it seats below flush and
                            //   displaced plastic has somewhere to go
LN_INSERT_CHAMFER = 0.8;    // FUNNEL lead-in at the mouth — squares and
                            //   centres the insert as it presses in


/* [Lightening — hex lattice through the plate field] */
LIGHTEN      = true;    // false = solid plate
HEX_R        = 8.0;     // hex cell circumradius (16 mm across corners)
HEX_W        = 2.5;     // web wall between cells
BORDER       = 6.0;     // solid frame kept inside the rim
BOSS_KEEP    = 9.0;     // solid pad radius around each logger boss/nut
CLAMP_KEEP_X = 64;      // solid band over each collar station (X)
CLAMP_KEEP_Y = 48;      // solid band over each collar station (Y) — must be
                        //   >= CLAMP_L, which grew to 39 for the 26 mm tube


/* [Branding] */
BRAND_TEXT  = "AuPt Industries";   // rim face is 130 mm wide — full name fits
BRAND_SIZE  = 6;
BRAND_DEPTH = 1.0;


/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
BORE_R      = BORE_D / 2;              // 13.2
OUTER_R     = BORE_R + WALL;           // 16.2  — hoop OD/2, also plate bottom Z
HALF_SP     = CLAMP_SPACING / 2;       // 65    — collar Y positions
EAR_IN_X    = SLOT_W / 2;              // 0.6   — ear inner face (slot wall)
EAR_OUT_X   = SLOT_W / 2 + EAR_XW;     // 10.6  — ear outer face
EAR_CX      = (EAR_IN_X + EAR_OUT_X)/2;// 5.6   — ear centre in X
EAR_BOT_Z   = -(OUTER_R + EAR_H);      // -28.2 — ear bottom
TRIM_Z      = -(OUTER_R - EAR_TRIM_Z); // -15.2 — ear flat faces start here
BOLT_Z      = -(OUTER_R + EAR_H/2);    // -22.2 — bolt axis, ear mid-height
PLAT_OV     = 0.6;                     // plate sinks into the hoop crown so the
                                        // curve meets it as a SOLID overlap, not a
                                        // tangent line (line contact = non-manifold)
PLAT_BOT_Z  = OUTER_R;                 // 16.2  — nominal plate underside
PLAT_REAL_BOT = PLAT_BOT_Z - PLAT_OV;  // 15.6  — ACTUAL underside (cut from here)
PLAT_TOP_Z  = OUTER_R + PLAT_T;        // 21.2  — plate top face

// ---- haunch tangency ----
// Where does the wing leave the hoop?  The wing surface is the common external
// tangent between the hoop (r = OUTER_R at the origin) and the bead
// (r = HAUNCH_BEAD_R at [HAUNCH_X, PLAT_REAL_BOT]).  With THETA measured from
// the crown, the tangent point's unit normal is [sin T, cos T] and the bead
// centre must sit (OUTER_R + HAUNCH_BEAD_R) along it:
//     HAUNCH_X*sin T + PLAT_REAL_BOT*cos T = OUTER_R + HAUNCH_BEAD_R
// which is A sin T + B cos T = C, solved below for the obtuse root.
HA_A = HAUNCH_X;
HA_B = PLAT_REAL_BOT;
HA_C = OUTER_R + HAUNCH_BEAD_R;
HA_R = sqrt(HA_A*HA_A + HA_B*HA_B);
HA_D = atan2(HA_B, HA_A);
HAUNCH_THETA    = 180 - asin(HA_C/HA_R) - HA_D;   // 105.8 deg from the crown
HAUNCH_FREE_ARC = 2*(180 - HAUNCH_THETA);         // 148.4 deg left free to pinch

// Contact band the crown gets on its own, with no haunch.
CROWN_BAND_W = 2*sqrt(OUTER_R*OUTER_R - PLAT_REAL_BOT*PLAT_REAL_BOT);   // 8.74

assert(!HAUNCH || HAUNCH_X > OUTER_R + HAUNCH_BEAD_R,
       "HAUNCH_X must clear the hoop OD plus the bead, i.e. > 17.4.");
assert(!HAUNCH || HA_C <= HA_R,
       "No tangent solution for this HAUNCH_X / HAUNCH_BEAD_R - reach further out.");
// Hard floor only.  Under ~115 deg of free arc the ring is fused to a 5 mm
// plate over so much of its circumference that one M3 will not ovalise it
// enough to take up the 0.4 mm bore clearance.  The RECOMMENDED ceiling is
// tighter than this floor - see HAUNCH_X.
assert(!HAUNCH || HAUNCH_FREE_ARC >= 115,
       "Haunch fuses too much of the hoop to the plate: under 115 deg of free arc left to pinch the tube shut. Reduce HAUNCH_X.");
assert(!HAUNCH || HAUNCH_X + HAUNCH_BEAD_R <= CLAMP_KEEP_X/2,
       "Haunch bead lands outside the solid lattice keep-out band in X - widen CLAMP_KEEP_X.");
assert(!HAUNCH || CLAMP_L/2 <= CLAMP_KEEP_Y/2,
       "Haunch ribs run past the solid lattice keep-out band in Y - widen CLAMP_KEEP_Y.");
assert(!HAUNCH || HAUNCH_RIBS >= 1,
       "HAUNCH_RIBS must be at least 1.");
assert(!HAUNCH || HAUNCH_RIB_T*HAUNCH_RIBS <= CLAMP_L,
       "Haunch ribs overlap: HAUNCH_RIBS * HAUNCH_RIB_T exceeds the collar length.");
// Cable port must stay on the FLAT part of the short rim wall (clear of the
// PLAT_R corner rounds) and must not be wider than that wall is long.
assert(!CABLE_PORT || CABLE_PORT_D <= PLAT_X - 2*PLAT_R,
       "CABLE_PORT_D runs into the rim corner rounds - shrink it or raise PLAT_X.");
// The ear must not run past the ends of the collar it is splitting.
assert(EAR_YW <= CLAMP_L,
       "EAR_YW exceeds CLAMP_L - the pinch ears would hang off the collar ends.");


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

// half-cylinder along Y axis, sign > 0 = upper (+Z) half, sign < 0 = lower
module half_cyl(r, len, sign) {
    intersection() {
        rotate([-90, 0, 0])
            translate([0, 0, -len/2])
                cylinder(r = r, h = len);
        translate([-r - e, -len/2 - e, sign > 0 ? 0 : -r - e])
            cube([2*(r + e), len + 2*e, r + e]);
    }
}

// tube bore (full cylinder along Y)
module bore(len) {
    rotate([-90, 0, 0])
        translate([0, 0, -len/2 - e])
            cylinder(d = BORE_D, h = len + 2*e);
}

// Hex lattice cutter.  Places ONLY whole hexes whose centre lies in the
// allowed field (inside the rim frame, clear of boss pads and collar bands),
// so no hole is clipped into a knife-edge sliver — keeps the result a clean
// 2-manifold and leaves solid material wherever load is carried.
module lighten_cut() {
    z0    = PLAT_BOT_Z - PLAT_OV - e;
    hgt   = PLAT_T + PLAT_OV + 2*e;
    Rh    = HEX_R - HEX_W / sqrt(3);       // hole size leaving a HEX_W web
    xstep = 1.5 * HEX_R;
    ystep = sqrt(3) * HEX_R;
    nx    = ceil(PLAT_X / (2*xstep)) + 1;
    ny    = ceil(PLAT_Y / (2*ystep)) + 1;
    halfx = PLAT_X/2 - (RIM_W + BORDER) - HEX_R;   // whole hex must fit inside
    halfy = PLAT_Y/2 - (RIM_W + BORDER) - HEX_R;

    translate([0, 0, z0])
        for (i = [-nx : nx]) for (j = [-ny : ny]) {
            cx = i*xstep;
            cy = j*ystep + (i % 2 != 0 ? ystep/2 : 0);

            in_border  = abs(cx) <= halfx && abs(cy) <= halfy;
            clear_boss = min([ for (sx = [-1, 1]) for (sy = [-1, 1])
                               norm([cx - sx*LOGGER_DX/2,
                                     cy - (sy*LOGGER_DY/2 + LOGGER_Y_OFF)]) ])
                         >= BOSS_KEEP + HEX_R;
            clear_clamp = abs(cx) > CLAMP_KEEP_X/2 + HEX_R
                       || min(abs(cy - HALF_SP), abs(cy + HALF_SP))
                            > CLAMP_KEEP_Y/2 + HEX_R;

            if (in_border && clear_boss && clear_clamp)
                translate([cx, cy, 0])
                    cylinder(r = Rh, h = hgt, $fn = 6);
        }
}


// =====================================================================
// COLLAR-TO-PLATE HAUNCHES  — one station, centred at origin
// =====================================================================
// HAUNCH_RIBS ribs per side.  Each rib is the convex hull of a SLICE of the
// hoop barrel and a rounded bead lying under the plate at X = +/-HAUNCH_X,
// then clipped to its own side of X = 0.  Hulling against the barrel is the
// whole trick: the hull's outer surface is the common external TANGENT to
// both, so the rib blends into the hoop wall with no corner and no stress
// riser, and the tangent point is a solved quantity (HAUNCH_THETA) rather than
// something eyeballed.  Barrel slice and bead share the same Y extent, so each
// rib is a clean prism - no blobs hanging past the collar ends.
//
// Nothing here needs support.  The part prints INVERTED (plate on the bed,
// collars up), so a rib rises off the plate and leans INWARD as it climbs, at
// HAUNCH_THETA's tangent line = about 74 deg from horizontal.  Well clear of
// the 45 deg threshold, on the ideal side of it.
//
// The hull uses a SOLID barrel slice; the bore, slot and pinch bolt are cut
// afterwards at platform() level, so the ribs cannot foul them.  Every rib
// also sits above Z = OUTER_R*cos(HAUNCH_THETA) = -4.4, i.e. nowhere near the
// pinch ears or the M3 bolt axis down at BOLT_Z = -22.2.
module haunch_ribs() {
    // Outer ribs flush with the collar ends; the rest spread evenly between.
    step = HAUNCH_RIBS > 1 ? (CLAMP_L - HAUNCH_RIB_T)/(HAUNCH_RIBS - 1) : 0;
    for (sx = [-1, 1])
        for (i = [0 : HAUNCH_RIBS - 1]) {
            yc = HAUNCH_RIBS > 1
                   ? -CLAMP_L/2 + HAUNCH_RIB_T/2 + i*step
                   : 0;
            intersection() {
                hull() {
                    // barrel slice - the surface the rib must be tangent to
                    translate([0, yc, 0])
                        rotate([-90, 0, 0])
                            translate([0, 0, -HAUNCH_RIB_T/2])
                                cylinder(r = OUTER_R, h = HAUNCH_RIB_T);
                    // rounded bead under the plate, overlapping into it
                    translate([sx*HAUNCH_X, yc, PLAT_REAL_BOT])
                        rotate([-90, 0, 0])
                            translate([0, 0, -HAUNCH_RIB_T/2])
                                cylinder(r = HAUNCH_BEAD_R, h = HAUNCH_RIB_T);
                }
                // keep only this side, so the two flanks stay independent
                translate([sx > 0 ? 0 : -200, -200, -200])
                    cube([200, 400, 400]);
            }
        }
}


// =====================================================================
// COLLAR SOLID  (one station, centred at origin — merges into the plate)
// Full hoop + two ears below, blended by a skirt.  Bore/slot/bolt are cut
// later at platform() level so the ears can be built as simple blocks and
// have the tube carved back out of them.
// =====================================================================
module collar_solid() {
    // ---- full 360 hoop, crown reaches the plate underside ----
    rotate([-90, 0, 0])
        translate([0, 0, -CLAMP_L/2])
            cylinder(r = OUTER_R, h = CLAMP_L);

    // ---- haunches: tangent wings from the hoop up to the plate ----
    if (HAUNCH) haunch_ribs();

    for (sx = [-1, 1]) {
        // ---- ear block (bolt boss) ----
        translate([sx * EAR_CX, 0, EAR_BOT_Z])
            rrect(EAR_XW, EAR_YW, EAR_H, EAR_R);

        // ---- blend skirt: lower quarter of the hoop -> ear footprint.
        //      Convex hull, so it never bulges past OUTER_R; it fills the
        //      concave corner where the ears meet the hoop and moves the
        //      bending strain off the bolt line and into the hoop legs.
        hull() {
            intersection() {
                half_cyl(OUTER_R, EAR_YW, -1);
                translate([sx > 0 ? 0 : -(OUTER_R + e), -EAR_YW/2,
                           -(OUTER_R + e)])
                    cube([OUTER_R + e, EAR_YW, OUTER_R + e]);
            }
            translate([sx * EAR_CX, 0, EAR_BOT_Z])
                rrect(EAR_XW, EAR_YW, e, EAR_R);
        }
    }
}


// =====================================================================
// COLLAR CUTS  (one station, centred at origin)
// =====================================================================
module collar_cuts() {
    // ---- tube bore ----
    bore(CLAMP_L);

    // ---- pinch slot: splits the hoop bottom and separates the ears.
    //      Runs from below the ears up into the bore, full collar length.
    translate([-SLOT_W/2, -CLAMP_L/2 - e, EAR_BOT_Z - e])
        cube([SLOT_W, CLAMP_L + 2*e, abs(EAR_BOT_Z) + e]);

    // ---- flat outer faces on the ears (trim the skirt flare away) ----
    for (sx = [-1, 1])
        translate([sx > 0 ? EAR_OUT_X : -(EAR_OUT_X + OUTER_R),
                   -CLAMP_L/2 - e, EAR_BOT_Z - e])
            cube([OUTER_R, CLAMP_L + 2*e, abs(EAR_BOT_Z) + TRIM_Z + e]);

    // ---- pinch bolt, axis along X at BOLT_Z ----
    // Bored from outside inward to FIXED seat planes — see fastener notes.
    translate([0, 0, BOLT_Z]) rotate([0, 90, 0]) {
        // near (-X) ear: head counterbore, seat plane at X = -(EAR_OUT_X - CB_HEAD_H)
        translate([0, 0, -(EAR_OUT_X + OUTER_R)])
            cylinder(d = CB_HEAD_D, h = OUTER_R + CB_HEAD_H);
        // near (-X) ear: shank clearance through to the slot
        translate([0, 0, -(EAR_OUT_X + e)])
            cylinder(d = CB_BOLT_D, h = EAR_XW + 2*e);
        // far (+X) ear: heat-set insert seat, open from the +X face
        translate([0, 0, EAR_IN_X])
            cylinder(d = INSERT_D, h = EAR_XW + OUTER_R);
    }
}


// =====================================================================
// PLATFORM  (plate + integrated collars + logger bosses)
// =====================================================================
module platform() {
    difference() {
        union() {
            // ---- flat base plate (sunk PLAT_OV into the hoop crowns) ----
            translate([0, 0, PLAT_BOT_Z - PLAT_OV])
                rrect(PLAT_X, PLAT_Y, PLAT_T + PLAT_OV, PLAT_R);

            // ---- 1 cm retaining rim around the logger ----
            translate([0, 0, PLAT_TOP_Z])
                difference() {
                    rrect(PLAT_X, PLAT_Y, RIM_H, PLAT_R);
                    translate([0, 0, -e])
                        rrect(PLAT_X - 2*RIM_W, PLAT_Y - 2*RIM_W,
                              RIM_H + 2*e, max(PLAT_R - RIM_W, 1));
                }

            // ---- integrated collars at the two stations ----
            for (sy = [-1, 1])
                translate([0, sy * HALF_SP, 0])
                    collar_solid();

            // ---- logger bosses on plate top (pattern sits forward) ----
            for (sx = [-1, 1]) for (sy = [-1, 1])
                translate([sx * LOGGER_DX/2, sy * LOGGER_DY/2 + LOGGER_Y_OFF,
                           PLAT_TOP_Z - e])
                    cylinder(d = BOSS_OD, h = BOSS_H + e);
        }

        // ---- collar bore / slot / ear faces / pinch bolt ----
        for (sy = [-1, 1])
            translate([0, sy * HALF_SP, 0])
                collar_cuts();

        // ---- logger bolts: M3 brass heat-set insert in the plate ----
        // The seat has a funnel mouth.  Above the seat the bore steps down to
        //   M3 clearance and runs out through the boss top — that step is the
        //   insert's shoulder (bolt tension pulls the brass INTO it) and it
        //   doubles as the bolt overrun path, so a long bolt cannot bottom.
        // NOTE  Cut from PLAT_REAL_BOT, not PLAT_BOT_Z.  The plate is built
        //   PLAT_OV lower than nominal so it overlaps the hoop crowns, so a
        //   cut starting at PLAT_BOT_Z leaves a PLAT_OV skin sealing the
        //   seat — insert won't go in, bolt won't pass.  (This bug is live
        //   in data-logger-platform_AI and data-logger-platform-22_AI —
        //   verified by probe.  Fix them on their next rev.)
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx * LOGGER_DX/2, sy * LOGGER_DY/2 + LOGGER_Y_OFF, 0]) {
                // insert seat, from the real underside up
                translate([0, 0, PLAT_REAL_BOT - e])
                    cylinder(d = LN_INSERT_D, h = LN_INSERT_DEPTH + e);
                // funnel lead-in at the mouth (press-in self-centring)
                translate([0, 0, PLAT_REAL_BOT - e])
                    cylinder(d1 = LN_INSERT_D + 2*LN_INSERT_CHAMFER,
                             d2 = LN_INSERT_D,
                             h  = LN_INSERT_CHAMFER + e);
                // M3 clearance above the insert, out through the boss top
                translate([0, 0, PLAT_REAL_BOT + LN_INSERT_DEPTH - e])
                    cylinder(d = LOGGER_HOLE_D,
                             h = PLAT_OV + PLAT_T + BOSS_H
                                 - LN_INSERT_DEPTH + 2*e);
            }

        // ---- branding engraved into +X outer rim face ----
        // Viewer at +X looking -X, up +Z.  rotate([90,0,90]) sends the glyph
        // reading direction -> +Y (viewer's right) and the extrude -> +X
        // (toward the viewer), so NO mirror is needed — glyphs face out and
        // read correctly.  Plane sunk BRAND_DEPTH into the wall, 1 mm proud.
        translate([PLAT_X/2 - BRAND_DEPTH, 0, PLAT_TOP_Z + RIM_H/2])
            rotate([90, 0, 90])
                linear_extrude(height = BRAND_DEPTH + 1)
                    text(BRAND_TEXT, size = BRAND_SIZE, font = "Helvetica",
                         halign = "center", valign = "center");

        // ---- cable pass-through ports, centred in both short rim walls ----
        // TOP-OPEN half-round: the cylinder is centred on the RIM CROWN
        // (PLAT_TOP_Z + RIM_H) and intersected with the rim's Z band, so only
        // the LOWER half is removed — the gap breaks through the rim's top
        // edge and its rounded bottom lands tangent to the plate top face.
        // The plate floor survives intact.  Axis along Y, through the wall.
        if (CABLE_PORT)
            for (sy = [-1, 1])
                intersection() {
                    translate([0, sy * PLAT_Y/2, PLAT_TOP_Z + RIM_H])
                        rotate([-90, 0, 0])
                            cylinder(d = CABLE_PORT_D, h = 6*RIM_W,
                                     center = true);
                    // keep the cut inside the rim only: Z from the plate top
                    // face up through (and out of) the rim crown
                    translate([-CABLE_PORT_D, sy * PLAT_Y/2 - 3*RIM_W,
                               PLAT_TOP_Z])
                        cube([2*CABLE_PORT_D, 6*RIM_W, RIM_H + e]);
                }

        // ---- hex lattice lightening (plate field only) ----
        if (LIGHTEN) lighten_cut();
    }
}


// =====================================================================
platform();
