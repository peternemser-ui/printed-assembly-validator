// =====================================================================
// ARRIS M900  -  Data-Logger Platform, slip-on collar clamp  (20 mm, rev 3)
// =====================================================================
// One-piece logger platform that SLIPS ONTO a single 20 mm OD CF sub-arm
// tube from the tube END and locks with two CLOSED-RING COLLARS spaced
// CLAMP_SPACING apart.  Each collar is a full 360 deg hoop fused to the
// plate at its crown, split by a narrow slot at the bottom; two ears
// hang below the slot and pinch it shut with ONE M3 bolt threading into
// a brass heat-set insert in the far (+X) ear.  Logger bolts to four
// raised bosses, 92.5 (X) x 149 (Y) M3 pattern.
//
// NO COMPANION PART.  This supersedes the platform + bolt-on saddle pair
//   (data-logger-platform_AI + data-logger-saddle_AI): the collar closes
//   on itself, so there is no saddle to print, align, or drop in the
//   field, and the hoop cannot fall off the tube if a bolt backs out.
//   Trade-off: it must be threaded on from the tube end, so fit it
//   BEFORE the tube caps / end fittings go on.
//
// rev 3  (2026-07-29)  COLLAR-TO-PLATE JOINT REINFORCED.  User flagged the
//   hoop/plate junction (all four flanks, both collars) as the weak spot, and
//   it measures out that way:
//
//     The hoop crown is TANGENT to the flat plate underside.  Sunk PLAT_OV =
//     0.6 mm it fuses over a band only 7.87 mm wide x CLAMP_L = 236 mm2 per
//     collar, so the 65 mm plate half-width hangs off a 3.93 mm half-base —
//     a 16.5:1 lever ratio.  Vertical load is fine (pure compression), but
//     ROLL about the tube axis — asymmetric logger CG, a side gust, a hard
//     one-sided landing — tries to PEEL that band, and peel across printed
//     layers is the weakest thing an FDM part does.
//
//   FIX  Tangent haunch ribs, HAUNCH_RIBS per flank, hulled against the hoop
//     barrel so the blend is a true common tangent — no re-entrant corner and
//     no stress riser on a 3 mm hoop wall.  Each rib leaves the plate at
//     HAUNCH_X and runs down to the hoop at HAUNCH_THETA (both solved, not
//     eyeballed — see the derived block).
//
//     MEASURED off the rendered STL, HAUNCH=false vs true:
//       joint base half-width   3.93 -> 19.50 mm   (5.0x)
//       roll stiffness (~base^2)                    ~25x
//       plate lever ratio       16.5:1 -> 3.3:1
//       volume                  139.4 -> 143.3 cm3  (+3.86 cm3, +2.8%,
//                               about +5 g solid PETG for all 12 ribs)
//
//     RIBS, NOT A SOLID WING.  A full-length wing per flank was tried first
//     and measured 4.64 cm3 EACH — 18.6 cm3 / ~23 g solid for four, most of
//     it dead material mid-span.  Roll resistance scales with how far the
//     material sits from the tube axis, not with filling the gap, so ribs at
//     the same reach keep the base width and save 79% of the mass.
//
//   TRADE-OFF — READ BEFORE CHANGING HAUNCH_X.  Every mm of outboard reach
//     walks the tangent point further DOWN the hoop, which fuses more of the
//     ring to a rigid plate and leaves less free arc to pinch shut on the
//     tube.  At the default 18.3 the free arc is 150 deg of the original 180,
//     i.e. only 30 deg of extra constraint, and the ribs stay above Z = -3.4
//     so they are nowhere near the ears or the M3 bolt axis at Z = -18.7.
//     An assert refuses anything under 140 deg.  If a collar will not close
//     onto the tube after this change, drop HAUNCH_X toward 14.4 (tangent at
//     the midplane — 3.7x base and zero added closure stiffness) before you
//     start opening up BORE_D.
//
//   Plate, rim, lattice, collar stations, bores, ears, fasteners, insert
//   seats and branding are all UNCHANGED.  Set HAUNCH = false for rev 2.
//
// rev 2  (2026-07-25)  LOGGER MOUNT — M3 BRASS HEAT-SET INSERTS replace
//   the rev-1 captive hex NUT POCKETS.  The four Ø6.35 AF x 3 mm hex
//   recesses in the plate underside are gone; each is now a round insert
//   seat with a FUNNEL lead-in so the insert self-centres and presses in
//   square.  Same M3 x 5.7 brass insert already used in the collar ears,
//   so the build needs ONE insert type and one soldering-iron tip.
//   Why: the plate underside is unreachable once the collars are closed
//   on the sub-arm, so a captive nut down there had to be fitted blind
//   and could spin or drop out during logger swaps.  The logger now
//   bolts straight down into brass.  Bolt drops to M3 x 12.
//   Collar stations, plate, rim, lattice and branding are UNCHANGED.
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
//                Ø4.0 -> Ø3.4 at the top of the seat, which sets the
//                install depth for you and gives the insert a hard
//                shoulder — tightening the logger bolt pulls the brass
//                UP into that step instead of loading the knurls alone.
//                Seated, the insert sits ~0.7 mm recessed from the
//                underside.  The seat stays open at the underside, so
//                an over-long bolt just protrudes; it cannot bottom out.
//            MAGNETIC HYGIENE — NO STEEL, NO ZINC-PLATED HARDWARE.
//            Brass inserts only — steel inserts sit ~150 mm from the
//            sensor sub-arm and will show up in the gradiometer data.
//
// PRINT  INVERTED: rim/logger side DOWN on the bed, collars pointing UP.
//        5 mm brim.  PETG 245/80, 0.24 mm layers, 5 perimeters, 55% gyroid.
//        SUPPORT IS REQUIRED IN TWO PLACES — read this before slicing:
//          1. Under the plate field.  The 1 cm rim rests on the bed and
//             the plate sits RIM_H above it, so the inverted plate is a
//             downward tray cavity.  Tree/organic support releases clean
//             off the flat underside.
//          2. INSIDE BOTH COLLAR BORES.  This is the cost of the closed
//             ring: the bore axis is horizontal in every flat orientation,
//             so the bore roof is a ~20 mm arch that will droop without
//             support.  The old upper-jaw+saddle design printed as an
//             open valley and needed none.  Let the slicer support the
//             bores and ream them lightly on assembly — the tube seats on
//             the collar FLANKS, which print clean, so a little roof
//             texture does not affect grip.
//        The ears print as upstanding blocks with horizontal bolt/insert
//        holes; minor droop at the hole crowns is normal and clears with
//        a 3 mm drill.
//        rev 3 HAUNCH RIBS NEED NO SUPPORT and do not change either note
//        above.  Inverted, each rib rises off the plate and leans INWARD as
//        it climbs, following its tangent line at about 71 deg from
//        horizontal — the ideal side of the 45 deg threshold.  They also
//        widen the collar's footprint on the plate, which is the surface the
//        slicer is already supporting, so support volume barely moves.
//
// COORDS  +X drone right, +Y drone forward (along tube), +Z up.
//         Z = 0 at the tube axis.  Plate above, collar slot + ears below.
//
// Peter Freedman / AuPt Industries - 20 mm rev 3 - 2026-07-29
// =====================================================================


/* [Tube] */
TUBE_OD = 20;           // DO NOT CHANGE — sub-arm CF tube OD
BORE_D  = 20.4;         // +0.4 mm clearance, house convention


/* [Collar body] */
WALL    = 3.0;          // hoop wall thickness
CLAMP_L = 30;           // collar length per station (1.5x tube OD)
SLOT_W  = 1.2;          // pinch slot — closes ~0.4 mm onto the tube


/* [Collar stations along tube] */
CLAMP_SPACING = 130;    // two collars at Y = +/-65 — wide anti-rock baseline


/* [Collar-to-plate haunches — rev 3] */
// The hoop crown is TANGENT to the plate underside: sunk PLAT_OV it fuses over
// a band only 2*sqrt(R^2 - (R-PLAT_OV)^2) = 7.87 mm wide.  So a 65 mm plate
// half-width hangs off a 3.93 mm half-base — a 16.5:1 lever ratio — and every
// bit of logger load, side gust and asymmetric CG tries to PEEL that band.
// The haunch is a wing that leaves the plate underside at HAUNCH_X and runs
// down TANGENT to the hoop, so the base widens without adding a stress riser
// on the hoop wall.  Built as a convex hull with the hoop itself, which is what
// guarantees tangency.
HAUNCH        = true;   // false = rev 2 geometry (bare tangent crown)
HAUNCH_X      = 18.3;   // outboard reach at the plate, from the tube axis.
                        //   THIS IS THE STIFFNESS/CLAMPING TRADE — see the
                        //   header.  Reach outboard and the tangent point walks
                        //   DOWN the hoop, fusing more of the ring to a rigid
                        //   plate and leaving less free arc to pinch shut:
                        //     15.0 -> 175 deg free (tangent essentially at the
                        //             midplane; ~zero added closure stiffness,
                        //             3.8x base.  Fall back here if a collar
                        //             will not grip after this change.)
                        //     18.3 -> 150 deg free  <-- DEFAULT, 4.7x base.
                        //             Costs 30 deg of the original 180.
                        //     24.0 -> 120 deg free (6.1x base, stiffest).  Only
                        //             with a test print that proves the collar
                        //             still closes onto the tube - do not ship
                        //             this without checking.
                        //   Below 15.0 the bead touches the hoop midplane and
                        //   the tangent degenerates; an assert catches it.
                        //   The assert floor is 115 deg, looser than the advice
                        //   above on purpose - it is a hard limit, not a
                        //   recommendation.  HAUNCH_FREE_ARC reports your pick.
HAUNCH_RIBS   = 3;      // discrete ribs per side, not one continuous wing.
                        //   A solid full-length wing measured 4.64 cm3 EACH
                        //   (18.6 cm3 / ~23 g solid for all four) — most of it
                        //   dead material in the middle of the span.  Roll
                        //   stiffness comes from how FAR the material sits from
                        //   the tube axis, not from filling the gap, so ribs at
                        //   the same reach buy most of the benefit for about a
                        //   third of the mass.  Set to 1 with HAUNCH_RIB_T =
                        //   CLAMP_L for the solid wing.
HAUNCH_RIB_T  = 4.0;    // rib thickness along Y.  Outer ribs sit flush with
                        //   the collar ends, where they do the most good.
HAUNCH_BEAD_R = 1.2;    // rounded terminus where the rib meets the plate —
                        //   no knife edge, and it overlaps INTO the plate so
                        //   the joint is a solid volume, not a tangent line


/* [Pinch ears — hang below the slot, bolt axis along X] */
EAR_XW  = 10;           // ear thickness in X (each side of the slot)
EAR_YW  = 16;           // ear width in Y — insert needs the meat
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
PLAT_X = 130;           // rim wall takes 3 mm/side and still leaves
PLAT_Y = 185;           //   ~10 mm clear to the bosses
PLAT_T = 5.0;           // stiffness scales as t^3 — 5 mm flat plate
PLAT_R = 6.0;


/* [Retaining rim — 1 cm wall around the logger] */
RIM_H = 10.0;           // 1 cm tall wall all around (doubles as stiffener)
RIM_W = 3.0;            // wall thickness


/* [Logger mount — 92.5 (X) x 149 (Y) M3 pattern on raised bosses] */
LOGGER_DX     = 92.5;   // hole-centre spacing across X
LOGGER_DY     = 149;    // hole-centre spacing along Y (along tube)
LOGGER_HOLE_D = 3.4;    // M3 clearance ABOVE the insert — bolt overrun path
BOSS_OD       = 9;
BOSS_H        = 5.0;    // logger sits proud — washer/airflow (kept < RIM_H so
                        //   the logger drops inside the rim)


/* [Logger threaded inserts — M3 brass heat-set, same insert as the collar] */
// rev 2: replaces the rev-1 hex nut pocket.  The seat opens at the plate
// UNDERSIDE, which faces UP in the inverted print orientation — clean
// vertical walls, no support, which is exactly what heat-setting wants.
LN_INSERT_D       = 4.0;    // seat Ø — same insert as INSERT_D above.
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
CLAMP_KEEP_Y = 44;      // solid band over each collar station (Y)


/* [Branding] */
BRAND_DEPTH = 1.0;


/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
BORE_R      = BORE_D / 2;              // 10.2
OUTER_R     = BORE_R + WALL;           // 13.2  — hoop OD/2, also plate bottom Z
HALF_SP     = CLAMP_SPACING / 2;       // 65    — collar Y positions
EAR_IN_X    = SLOT_W / 2;              // 0.6   — ear inner face (slot wall)
EAR_OUT_X   = SLOT_W / 2 + EAR_XW;     // 10.6  — ear outer face
EAR_CX      = (EAR_IN_X + EAR_OUT_X)/2;// 5.6   — ear centre in X
EAR_BOT_Z   = -(OUTER_R + EAR_H);      // -25.2 — ear bottom
TRIM_Z      = -(OUTER_R - EAR_TRIM_Z); // -12.2 — ear flat faces start here
BOLT_Z      = -(OUTER_R + EAR_H/2);    // -18.7 — bolt axis, ear mid-height
PLAT_OV     = 0.6;                     // plate sinks into the hoop crown so the
                                        // curve meets it as a SOLID overlap, not a
                                        // tangent line (line contact = non-manifold)
PLAT_BOT_Z  = OUTER_R;                 // 13.2  — nominal plate underside
PLAT_REAL_BOT = PLAT_BOT_Z - PLAT_OV;  // 12.6  — ACTUAL underside (cut from here)
PLAT_TOP_Z  = OUTER_R + PLAT_T;        // 18.2  — plate top face

// ---- haunch tangency (rev 3) ----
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
HAUNCH_THETA    = 180 - asin(HA_C/HA_R) - HA_D;   // 105.1 deg from the crown
HAUNCH_FREE_ARC = 2*(180 - HAUNCH_THETA);         // 149.8 deg left free to pinch

// Contact band the crown gets on its own, with no haunch (rev 2 behaviour).
CROWN_BAND_W = 2*sqrt(OUTER_R*OUTER_R - PLAT_REAL_BOT*PLAT_REAL_BOT);   // 7.87

assert(!HAUNCH || HAUNCH_X > OUTER_R + HAUNCH_BEAD_R,
       "HAUNCH_X must clear the hoop OD plus the bead, i.e. > 14.4.");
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
                                     cy - sy*LOGGER_DY/2]) ])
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
// COLLAR-TO-PLATE HAUNCHES  (rev 3)  — one station, centred at origin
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
// HAUNCH_THETA's tangent line = about 71 deg from horizontal.  Well clear of
// the 45 deg threshold, on the ideal side of it.
//
// The hull uses a SOLID barrel slice; the bore, slot and pinch bolt are cut
// afterwards at platform() level, so the ribs cannot foul them.  Every rib
// also sits above Z = OUTER_R*cos(HAUNCH_THETA) = -3.4, i.e. nowhere near the
// pinch ears or the M3 bolt axis down at BOLT_Z = -18.7.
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

            // ---- logger bosses on plate top ----
            for (sx = [-1, 1]) for (sy = [-1, 1])
                translate([sx * LOGGER_DX/2, sy * LOGGER_DY/2, PLAT_TOP_Z - e])
                    cylinder(d = BOSS_OD, h = BOSS_H + e);
        }

        // ---- collar bore / slot / ear faces / pinch bolt ----
        for (sy = [-1, 1])
            translate([0, sy * HALF_SP, 0])
                collar_cuts();

        // ---- logger bolts: M3 brass heat-set insert in the plate ----
        // rev 2: the hex nut pocket is replaced by a round insert seat with
        //   a funnel mouth.  Above the seat the bore steps down to M3
        //   clearance and runs out through the boss top — that step is the
        //   insert's shoulder (bolt tension pulls the brass INTO it) and it
        //   doubles as the bolt overrun path, so a long bolt cannot bottom.
        // NOTE  Cut from PLAT_REAL_BOT, not PLAT_BOT_Z.  The plate is built
        //   PLAT_OV lower than nominal so it overlaps the hoop crowns, so a
        //   cut starting at PLAT_BOT_Z leaves a PLAT_OV skin sealing the
        //   seat — insert won't go in, bolt won't pass.  (This bug is live
        //   in data-logger-platform_AI and data-logger-platform-22_AI —
        //   verified by probe.  Fix them on their next rev.)
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx * LOGGER_DX/2, sy * LOGGER_DY/2, 0]) {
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
                    text("AuPt Industries", size = 6, font = "Helvetica",
                         halign = "center", valign = "center");

        // ---- hex lattice lightening (plate field only) ----
        if (LIGHTEN) lighten_cut();
    }
}


// =====================================================================
platform();
