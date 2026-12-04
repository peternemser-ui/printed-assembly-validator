// =====================================================================
// ARRIS M900  -  Stacked Twin-Bore Pinch Clamp  (rev 6)
// =====================================================================
// ONE-PIECE slide-on clamp that grips TWO parallel stacked CF tubes: a
// 20 mm OD tube on top and a second tube directly below it, closed by
// brass pinch bolts (no clamshell -- slide it onto the tube ends and
// tighten).  Each bore is a split "C": the top bore's slit opens UP, the
// bottom bore's slit opens DOWN, and the fused waist between them is the
// rigid back of both C's.
//
// This file makes BOTH pieces of the connector via one parameter:
//   BOTTOM_TUBE_OD = 22  -> Piece A: 20 mm over 22 mm
//   BOTTOM_TUBE_OD = 26  -> Piece B: 20 mm over 26 mm
// The two pieces both clamp the SAME 20 mm SUPPORT tube (the stabilizer),
// which runs LEVEL and parallel over the bottom run.  The bottom run is ONE
// straight, COAXIAL line: the 22 mm section and the 26 mm section share a
// single centreline (reducer joint).  Because both bottom bores sit on that
// one axis, OFFSET is a SHARED CONSTANT -- both pieces use the SAME
// bore-to-bore distance, and only the bottom BORE DIAMETER differs.
// Do NOT re-derive OFFSET per piece: any difference between the two
// pieces tilts the support tube and pre-stresses the joint.
//
// !! TUBE-SPEC FLAG:  bottom run is 22 -> 26 (rev 6; was 20 -> 26).  The top
//    STABILIZER bore stays 20 mm.  22 mm is the mag sub-arm OD (20 ID/22 OD).
//
// FASTENERS  4x M4 x 20 mm NYLON bolts (hex or pan head) + 4x M4 NYLON
//            hex nuts PER PIECE (2 pinch bolts per bore).  The nut drops
//            into a captive HEX TRAP on the far ear face -- no tools on the
//            nut side, no heat-set inserts.  All-nylon = fully non-magnetic
//            (better than brass at the 26 mm gradiometer brace) -> of course
//            NO STEEL, NO ZINC, NO ferrous hardware.
//
// PRINT  Stand the part on end -- tube axis (X) VERTICAL.  The STL comes out
//        of OpenSCAD in DESIGN orientation (X horizontal, 110.65 mm tall on
//        the plate), so ROTATE 90 deg ABOUT Y IN THE SLICER.  Correctly
//        oriented it is only CLAMP_L = 36 mm tall on a 35 x 111 mm footprint:
//        both bores become clean vertical holes (no bridging over a 26 mm
//        bore), the slits become thin vertical gaps, and the layer lines run
//        ACROSS the ear roots instead of along them -- the pinch bolts pull
//        the ears in-plane rather than trying to peel layers apart.  The bolt
//        holes + hex nut traps open sideways into vertical pad faces -> no
//        supports.  5 mm brim.
//        PETG 235/80, 0.24 mm layers, 4 perimeters, 40% gyroid.
//
// COORDS  +X along the tube axes, +Y across the seam width, +Z up (from
//         the bottom tube at Z=0 to the top tube at Z=OFFSET).
//
// rev 2  SUPPORT_H 39.5 -> 71.25:  +31.75 mm (1.25") of bore-to-bore spacing
//        on BOTH pieces, so each clamp is 1.25" taller (78.9 -> 110.65 mm).
//        Raising SUPPORT_H (not OFFSET) keeps the 20/20 and 20/26 pieces
//        derived from one shared datum, so the support tube still runs level.
//        Bore-to-bore is now 61.25 mm (20/20 piece) / 58.25 mm (20/26 piece).
//        WEB_D 20 -> 26: the fused waist now spans ~2x the old distance, so
//        the neck was widened to keep the column from being the weak link.
//
// rev 3  +20% grip length along the tube axis:  CLAMP_L 30 -> 36, bolt
//        stations EAR_X +/-9 -> +/-10.8 (spread scaled with the body so the
//        bolts stay centred in their share of the pad).  Bores, wall and pad
//        thickness unchanged -- the part gets longer along X only.
//
// rev 4  GEOMETRY FIX.  rev 1-3 assumed the 20 mm and 26 mm bottom tubes
//        rested on a common plane, so their axes differed by 3 mm and each
//        piece got its own derived OFFSET (61.25 / 58.25).  User confirmed
//        the bottom run is actually COAXIAL -- one centreline through the
//        20->26 reducer joint.  SUPPORT_H and the per-piece derivation are
//        GONE; OFFSET is now a shared literal 58.25 mm, identical on both
//        pieces.  Net effect: the 20/20 piece loses 3 mm of bore-to-bore
//        (61.25 -> 58.25); the 20/26 piece is dimensionally unchanged.
//
// rev 5  Waist HOLLOWED OUT.  A stadium-shaped window is cut straight through
//        Y in the solid web between the two bores, leaving an 8 mm rail at
//        each end along the tube axis.  Set WINDOW = false for the old solid
//        waist.  The window is sized from the web actually available, so it
//        tracks any future change to OFFSET or the bore diameters.
//
// rev 6  BOTTOM RUN IS 22 -> 26, not 20 -> 26.  Piece A's bottom bore goes
//        20 -> 22 mm (the 20 ID / 22 OD mag sub-arm tube); Piece B (26) is
//        dimensionally unchanged.  The top STABILIZER bore stays 20 mm on
//        both pieces, and OFFSET stays the shared literal 58.25 -- bore-to-
//        bore does not move when only a bore DIAMETER changes on a coaxial
//        run.  Piece A grows 2 mm in Y / 1 mm in Z (fatter bottom barrel) and
//        its waist window shrinks 1 mm in height; both are correct.
//        Exports: pinch_20_22.stl and pinch_20_26.stl.
//
// AuPt Industries LLC - rev 6 - 2026-07-30
// =====================================================================


/* [Which piece] */
BOTTOM_TUBE_OD = 26;            // 22 -> Piece A (20/22);  26 -> Piece B (20/26)


/* [Tubes] */
TOP_TUBE_OD = 20;               // top STABILIZER tube (shared 20 mm CF tube)
BORE_CLR    = 0.4;              // diametral clearance both bores (bolt closes it)


/* [Body] */
OFFSET   = 58.25;              // BORE-TO-BORE: top-tube axis above the bottom-tube
                               // axis.  SHARED BY BOTH PIECES -- the bottom run is
                               // coaxial through the 20->26 reducer, so both clamps
                               // must hold the support tube at the same height or it
                               // will not run parallel.  26.5 (rev 1) + 31.75 (1.25",
                               // rev 2) = 58.25.  Edit HERE to change the spacing.
WALL     = 4.5;                // radial wall around each bore
CLAMP_L  = 36;                 // length along the tube axis (X)  [rev 3: 30 -> 36, +20%]
WEB_D    = 26;                 // dia of the fused waist web joining the two barrels
                               // (rev 2: 20 -> 26, the span roughly doubled)


/* [Waist lightening window] */
WINDOW      = true;           // false -> solid waist (the old rev 1-4 look)
WIN_INSET_X = 8;              // solid rail left at EACH end along the tube axis
WIN_INSET_Z = 6;              // solid left between the window and each BORE surface
                              // (4.5 of that is the bore wall, so ~1.5 mm of clear
                              //  web past the barrel OD -- window sits in pure web)


/* [Pinch slots + ear pads -- M4 NYLON bolt + captive M4 NYLON nut] */
SLOT_W    = 2.0;              // slit width (both bores, full length)
PAD_Y     = 15;              // ear-pad thickness across Y (flat faces at +/-7.5)
PAD_H     = 13;              // ear-pad height along Z (radial reach past barrel)
EAR_X     = [-10.8, 10.8];   // two bolt stations along X, per bore (scaled with CLAMP_L;
                             // 7.2 mm of pad past each bolt centre -> 2.9 mm past the
                             // 8.6 mm head spotface, so heads stay fully landed)

/* [M4 nylon hardware] */
BOLT_D    = 4.6;             // M4 nylon clearance through both lobes
NUT_AC    = 8.5;             // M4 nut across-CORNERS (AF 7.0 / cos30 + slop) for hex trap
NUT_DEPTH = 3.6;             // hex trap depth (M4 nut ~3.2 mm + slop)
HEAD_D    = 8.6;             // seat recess for the bolt head on the near face
HEAD_DEPTH = 1.6;            // shallow spotface so various M4 heads sit flat


/* [Branding] */
BRAND_TEXT  = "AuPt Industries";
BRAND_FONT  = "Helvetica";
BRAND_SIZE  = 3.0;
BRAND_DEPTH = 1.0;


/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
TOP_BORE = TOP_TUBE_OD    + BORE_CLR;        // 20.4
BOT_BORE = BOTTOM_TUBE_OD + BORE_CLR;        // 22.4 or 26.4
TOP_R    = TOP_BORE/2 + WALL;                // top body radius
BOT_R    = BOT_BORE/2 + WALL;                // bottom body radius
// OFFSET is NOT derived (see /* [Body] */) -- both bottom tubes share one axis.
WEB_GAP  = OFFSET - (BOT_BORE + TOP_BORE)/2;  // material between the two bores
assert(WEB_GAP > 3, "Bores too close: less than 3 mm of web between them.");

// Waist window, sized from whatever web is actually available between the bores.
WIN_ZLO = BOT_BORE/2 + WIN_INSET_Z;             // window bottom
WIN_ZHI = OFFSET - TOP_BORE/2 - WIN_INSET_Z;    // window top
WIN_H   = WIN_ZHI - WIN_ZLO;                    // 24.85 (20/22) / 22.85 (20/26)
WIN_ZC  = (WIN_ZLO + WIN_ZHI)/2;
WIN_W   = CLAMP_L - 2*WIN_INSET_X;              // 20  (8 mm rail each side)
WIN_R   = WIN_W/2;                              // full stadium: the ends are
                                                // semicircles, so with the tube
                                                // axis printed VERTICAL the window
                                                // roof is a self-supporting arch --
                                                // no flat bridge, no supports.
// The stadium corner radius is WIN_W/2, so the window must be at least as tall
// as it is wide or the hull balloons past WIN_ZLO/WIN_ZHI and eats into a bore.
assert(!WINDOW || WIN_H >= WIN_W,
       "Waist window wider than it is tall -- raise WIN_INSET_X or lower WIN_INSET_Z.");


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

// Cylinder along X (tube axis), centred on Z = zc, length CLAMP_L.
module xbar(zc, d, over = 0) {
    translate([-CLAMP_L/2 - over, 0, zc])
        rotate([0, 90, 0])
            cylinder(d = d, h = CLAMP_L + 2*over);
}


// Z of an ear pad's centre for a bore at zc (pad overlaps the barrel by 3 mm).
function pad_c(zc, rbody, dir) = zc + dir*(rbody + PAD_H/2 - 3);

// =====================================================================
// WAIST LIGHTENING WINDOW  -- stadium-shaped hole straight through Y,
// cut out of the solid web between the two bores.  Four cylinders lying
// along Y, hulled: the +/-X ends come out as semicircular arches.
// =====================================================================
module waist_window() {
    hull()
        for (sx = [-1, 1]) for (sz = [-1, 1])
            translate([sx*(WIN_W/2 - WIN_R), 0, WIN_ZC + sz*(WIN_H/2 - WIN_R)])
                rotate([90, 0, 0])
                    cylinder(r = WIN_R, h = 2*BOT_R + 4, center = true);
}

// =====================================================================
// ONE BORE'S POSITIVE GEOMETRY  (barrel + FLAT ear pad on the open side)
//   zc = bore axis height,  rbody = body radius,  dir = +1 up / -1 down
//   The pad has flat +/-Y faces so an M4 nut and bolt head seat squarely.
// =====================================================================
module bore_solid(zc, rbody, dir) {
    xbar(zc, 2*rbody);                          // barrel
    translate([0, 0, pad_c(zc, rbody, dir)])    // flat pinch pad
        cube([CLAMP_L, PAD_Y, PAD_H], center = true);
}

// =====================================================================
// ONE BORE'S NEGATIVE GEOMETRY  (bore + slit + M4 bolt / captive nut trap)
// =====================================================================
module bore_cut(zc, rbody, bore_d, dir) {
    // Through bore
    xbar(zc, bore_d, e);

    // Radial slit from bore centre out through the pad (opens ±Z)
    slot_len = rbody + PAD_H + 4;
    z0 = (dir > 0) ? zc : zc - slot_len;
    translate([-CLAMP_L/2 - e, -SLOT_W/2, z0])
        cube([CLAMP_L + 2*e, SLOT_W, slot_len]);

    // Pinch bolts along Y through the flat pad
    bc = pad_c(zc, rbody, dir);
    for (ex = EAR_X) {
        // M4 clearance through both lobes
        translate([ex, -(PAD_Y/2 + e), bc])
            rotate([-90, 0, 0]) cylinder(d = BOLT_D, h = PAD_Y + 2*e);
        // Captive HEX NUT trap, opening on the +Y pad face
        translate([ex, PAD_Y/2 - NUT_DEPTH, bc])
            rotate([-90, 0, 0]) cylinder(d = NUT_AC, h = NUT_DEPTH + e, $fn = 6);
        // Head seat (spotface) on the -Y pad face
        translate([ex, -(PAD_Y/2 + e), bc])
            rotate([-90, 0, 0]) cylinder(d = HEAD_D, h = HEAD_DEPTH + e);
    }
}


// =====================================================================
// STACK PINCH CLAMP  -- top level part
// =====================================================================
module stack_pinch_clamp() {
    difference() {
        union() {
            bore_solid(0,      BOT_R, -1);      // bottom bore, slit opens DOWN
            bore_solid(OFFSET, TOP_R, +1);      // top bore, slit opens UP
            // Fused waist web joining the two barrels (needed when they no
            // longer overlap, e.g. the wider-spaced 20/20 piece).
            hull() { xbar(0, WEB_D); xbar(OFFSET, WEB_D); }
        }
        bore_cut(0,      BOT_R, BOT_BORE, -1);
        bore_cut(OFFSET, TOP_R, TOP_BORE, +1);

        // Lightening window through the waist web.  The 8 mm rail it leaves at
        // each end along X carries the load between the two tubes; the -X rail
        // is also what the branding is engraved into.
        if (WINDOW) waist_window();

        // Branding engraved into the -X end face, at the solid waist.
        // rotate([90,0,90]) lays the text into the Y-Z face; mirror so it
        // reads correctly viewed from -X.
        translate([-CLAMP_L/2 - e, 0, OFFSET/2])
            rotate([90, 0, 90])
                linear_extrude(height = BRAND_DEPTH + e)
                    mirror([1, 0, 0])
                        text(BRAND_TEXT, size = BRAND_SIZE, font = BRAND_FONT,
                             halign = "center", valign = "center");
    }
}


// =====================================================================
// ASSEMBLY PREVIEW  (clamp + translucent mock tubes)
// =====================================================================
module preview() {
    color("#f2a620") stack_pinch_clamp();
    // top tube (20 mm) and bottom tube (20 or 26 mm), running along X
    color("#3a3a3a", 0.4) xbar(OFFSET, TOP_TUBE_OD,    30);
    color("#3a3a3a", 0.4) xbar(0,      BOTTOM_TUBE_OD, 30);
}


// =====================================================================
stack_pinch_clamp();
// preview();          // uncomment to see the mock tubes
