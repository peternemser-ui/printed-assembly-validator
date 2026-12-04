// =====================================================================
// ARRIS M900  -  GPS Base — 20 mm sub-arm tube  (rev 4)
// =====================================================================
// Upper-half tube clamp for the 20 mm OD magnetometer sub-arm CF tube,
// with a raised circular GPS platform instead of a flat tray pad.
// Pairs with the SADDLE from data-logger-clamp-20_AI.scad — print
// one saddle from that file; do NOT re-print a saddle from here.
//
// GPS platform: open flat disc 52 mm OD, 4 mm thick; GPS puck retained
// by velcro or 3M VHB tape (no locating ring, no cable notch).
// A 45° frustum between the bore crown and the platform floor is fully
// self-supporting printed split-face-down.  Part height 30.0 mm.
//
// rev 2:  Locating ring + cable notch removed per user — open flat
//         platform, velcro/adhesive retention.  Disc 3 → 4 mm thick.
//         Branding moved onto the 4 mm disc edge (size 2.5).
//
// rev 3:  Ear columns extended up as tapered hull towers to the disc
//         underside — platform now load-paths into both bolt ears, not
//         just the frustum (user: not enough contact points).
//         +~1.5 g, symmetric, no CG shift.
//         Tower top pad widened to 13 mm X so d9 driver well keeps
//         ≥1.5 mm outboard wall (print-checker fix; was 10 → 0.5 mm,
//         unprintable).
//
// rev 4:  Crown-to-ear blend hulls extended up to the tower top pads —
//         fills the triangular windows between bore crown, tower inner
//         faces and frustum underside (user request). ~2 g added, symmetric.
//
// FASTENERS  2× M4 × 35 mm brass SHCS (drop through driver wells from
//            above; hex key reaches head at z ≈ 16 mm down the well).
//            2× M4 brass hex nylocks (seated in saddle nut pockets).
//            Stack: upper ear 16.2 + saddle 13.2 = 29.4 mm clamp body;
//            35 mm bolt leaves 5.6 mm thread engagement in nylock. ✓
//            MAGNETIC HYGIENE — NO STEEL, NO ZINC-PLATED HARDWARE.
//            VERIFY THE GPS PUCK HAS NO INTERNAL MAGNET (car-mount
//            pucks often do) — a magnetic puck is a hard violation
//            near the fluxgates.
//
// PRINT  Split face (Z=0) DOWN on bed.  5 mm brim.  No supports
//        required — 45° frustum fully self-supporting; towers self-supporting.
//        PETG 245/80, 0.24 mm layers, 5 perimeters, 80% gyroid.
//        Pairs with data-logger-clamp-20_AI.scad SADDLE (print 1×).
//
// COORDS  +X drone right, +Y drone forward (along tube), +Z up.
//         Z = 0 at tube horizontal midplane (split line / bed face).
//
// Peter Freedman / AuPt Industries - rev 4 - 2026-06-10
// =====================================================================


/* [Output] */
PART = "main";          // "main" | "preview"


/* [Tube — must match data-logger-clamp-20_AI.scad] */
TUBE_OD = 20;           // DO NOT CHANGE — sub-arm CF tube OD
BORE_D  = 20.4;         // +0.4 mm clearance, house convention


/* [Clamp body — must match data-logger-clamp-20_AI.scad] */
WALL    = 3.0;
CLAMP_L = 32;           // >= 1.5 × tube OD for grip length
PAD_T   = 3.0;          // used only to derive TAB_TOP_Z; no pad geometry here


/* [Bolt-flange ears — must match data-logger-clamp-20_AI.scad] */
EAR_XW  = 12;
EAR_YW  = 14;
EAR_R   = 3.0;


/* [Fasteners — M4 brass, NO STEEL, NO ZINC] */
BOLT_CX  = 22;          // same as 26 mm clamp — tray holes interchangeable
                         // ear inner edge at 22-6=16 mm > OUTER_R 13.2 ✓
BOLT_D   = 4.5;         // M4 clearance


/* [GPS platform] */
DISC_OD         = 52;   // open platform disc OD  // rev 2: locating ring + cable notch removed — open platform, velcro/adhesive retention
DISC_T          = 4.0;  // platform floor thickness  // rev 2: 3→4 — disc edge is now the branding band (ring gone); stiffer rim
DISC_Z          = 26.0; // floor UNDERSIDE height — set by the 45° support frustum:
                         //   frustum r 13.2→26 over z 13.2→26 (rise = run = 12.8)
DRIVER_D        = 9.0;  // vertical driver wells over the bolts (M4 SHCS head OD 7 mm)


/* [Ear-to-platform towers] */
TWR_TOP_XW = 13;    // tower top pad X width — outboard wall beside d9 driver well = (13/2)−4.5 = 2.0 mm at top, 1.5 mm at ear-top level (ear is 12 wide); was 10 → 0.5 mm skin, unprintable. Top is 0.5 mm/side wider than the 12 mm ear base — outer hull face leans outward ~3° from vertical over the 9.8 mm rise, still trivially self-supporting.  // rev 3
TWR_TOP_YW = 14;    // = EAR_YW, no Y taper — keeps 2.5 mm flanks beside d9 driver well  // rev 3
TWR_TOP_R  = 3.0;   // = EAR_R  // rev 3


/* [Branding] */
BRAND_DEPTH = 1.0;
BRAND_SIZE  = 2.5;      // cap height; rev 2: band is now the 4 mm disc edge (z 26..30)


/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
BORE_R      = BORE_D / 2;      // 10.2
OUTER_R     = BORE_R + WALL;   // 13.2
TAB_TOP_Z   = OUTER_R + PAD_T; // 16.2  — ear column top, bolt heads seat here

FLOOR_TOP   = DISC_Z + DISC_T; // 30.0  (rev 2: 26 + 4)

// Frustum: from z = OUTER_R - 0.3 (sunk 0.3 into crown to avoid
// tangent-line non-manifold) up to the platform floor underside.
FRUSTUM_BOT_Z = OUTER_R - 0.3;         // 12.9
FRUSTUM_H     = DISC_Z - OUTER_R + 0.3; // 13.1 rise / 12.8 run → 45.7° from
                                        // horizontal — (just) self-supporting

// Branding band: outer cylindrical wall of the 4 mm disc edge, z = DISC_Z..FLOOR_TOP
// (i.e. z 26..30).  Mid-height of that band: DISC_Z + DISC_T/2 = 28.0 mm.
// Glyph cap 2.5 mm → span ≈ 26.75..29.25 mm.
//
// Driver wells at ±X (azimuths 0° and 180°) span z from TAB_TOP_Z up through
// FLOOR_TOP and cut the full band.  No cable notch (rev 2: ring removed).
// String centred on -Y (azimuth 270°): 15 chars × 6.5° = 91° arc →
// spans 224.5°..315.5°.  Wells at 0°/180° are ≥ 44° clear.  ✓
BRAND_Z_MID  = DISC_Z + DISC_T / 2; // 28.0  (rev 2: mid of 4 mm disc edge)
BRAND_CHARS  = "AuPt Industries";
BRAND_N      = len(BRAND_CHARS);   // 15
BRAND_STEP   = 6.5;                // deg/char → 2.95 mm pitch at r=26
                                   // (5° = 2.27 mm crowded adjacent glyphs)
BRAND_AZ_CTR = 270;                // centred on -Y (away from both driver wells)


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

// Half-cylinder along Y axis; sign > 0 = upper (+Z) half, sign < 0 = lower.
module half_cyl(r, len, sign) {
    intersection() {
        rotate([-90, 0, 0])
            translate([0, 0, -len/2])
                cylinder(r = r, h = len);
        translate([-r - e, -len/2 - e, sign > 0 ? 0 : -r - e])
            cube([2*(r + e), len + 2*e, r + e]);
    }
}

// Branding wrapped character-by-character on the disc outer wall (4 mm edge).
// Centred on azimuth BRAND_AZ_CTR (-Y = 270°) to avoid driver wells
// at ±X (0°/180°).
//
// Transform (inside-out application order, mirrors tube-reducer-20-26_AI):
//   1. text() in XY plane, readable from +Z.
//   2. linear_extrude in +Z.
//   3. rotate([90,0,90]) maps glyph face to outward-pointing +X,
//      extrusion direction also +X.
//   4. translate: glyph plane set BRAND_DEPTH inside surface so the
//      difference() cut is 1.0 mm deep.
//   5. outer rotate([0,0,a]) positions glyph at azimuth a.
module gps_brand_ring() {
    for (i = [0 : BRAND_N - 1]) {
        a = BRAND_AZ_CTR + i * BRAND_STEP - (BRAND_N - 1) * BRAND_STEP / 2;
        rotate([0, 0, a])
            translate([DISC_OD/2 - BRAND_DEPTH, 0, BRAND_Z_MID])
                rotate([90, 0, 90])
                    linear_extrude(height = BRAND_DEPTH + 1)
                        text(BRAND_CHARS[i], size = BRAND_SIZE, font = "Helvetica",
                             halign = "center", valign = "center");
    }
}


// =====================================================================
// GPS BASE — UPPER HALF
// =====================================================================
module gps_base_upper() {
    difference() {
        // ----- additive geometry -----
        union() {
            // 1. Tube-hugging upper semicircle
            half_cyl(OUTER_R, CLAMP_L, 1);

            // 2. Bolt ear columns + blend hulls (copy of parent architecture)
            // rev 4: third hull child (tower top pad) added so the hull spans
            // crown quarter (z 0..13.2) → ear base (z 0) → tower top pad (z 26).
            // This fills the triangular window wedge at x ≈ 13.2..16, y ±7 that
            // was visible along Y between the bore crown, tower inner face and
            // frustum underside.  The enlarged hull's upper-inner edge runs from
            // the crown ridge (x 0, z 13.2) to the tower-pad inner edge (x ≈ 15.5,
            // z 26); everywhere along it the hull sits inside the frustum solid, so
            // the only net new material is the window wedge (x ≈ 13.2..16, y ±7).
            // All hull side faces at y = ±7 are vertical; outer face leans ~1°
            // (28 → 28.5 mm over 26 mm rise); base on bed at z = 0. Narrow
            // re-entrant slots remain between the fill's y = ±7 faces and the
            // frustum for |y| > 7 — invisible from the front, no print impact.
            for (sx = [-1, 1]) {
                // Ear column
                translate([sx * BOLT_CX, 0, 0])
                    rrect(EAR_XW, EAR_YW, TAB_TOP_Z, EAR_R);

                // Blend hull: crown quarter → ear base (z 0) → tower top pad (z 26)
                hull() {
                    intersection() {
                        half_cyl(OUTER_R, EAR_YW, 1);
                        translate([sx > 0 ? 0 : -(OUTER_R + e),
                                   -EAR_YW/2, 0])
                            cube([OUTER_R + e, EAR_YW, OUTER_R + e]);
                    }
                    translate([sx * BOLT_CX, 0, 0])
                        rrect(EAR_XW, EAR_YW, e, EAR_R);
                    translate([sx * BOLT_CX, 0, DISC_Z])
                        rrect(TWR_TOP_XW, TWR_TOP_YW, e, TWR_TOP_R);
                }
            }

            // 2b. Ear-to-platform towers (rev 3)
            // Tower runs ear top (z 16.2) → disc underside (z 26).
            // Inboard/Y hull faces are vertical; outer-X face leans outward ~3°
            // from vertical over the 9.8 mm rise (base 12 mm → top 13 mm) —
            // fully self-supporting printed split-face-down.
            // The existing d9 driver-well subtraction already cuts through each
            // tower; no new subtraction needed.
            // rev 4 note: this tower hull and the standalone ear column are now
            // geometric subsets of the item-2 blend hull above — kept for
            // documentation; no CSG impact.
            // Outer-X top corner reaches plan radius ≈ 28.8 mm (rrect 13 wide,
            // r 3, centred x=22 → corner centre (25.5, 4) → √(25.5²+4²)+3 ≈ 28.8),
            // so a small flat shelf of tower top sticks ~1–2.8 mm past the disc
            // rim at z = 26 near ±X — cosmetic, sits right at the driver-well
            // break-through, no overhang (it's an exposed top face, not an
            // unsupported underside), no branding conflict (towers at
            // azimuth 0°/180°, brand band at 224°–316°).
            for (sx = [-1, 1])
                hull() {
                    translate([sx * BOLT_CX, 0, TAB_TOP_Z - e])
                        rrect(EAR_XW, EAR_YW, e, EAR_R);
                    translate([sx * BOLT_CX, 0, DISC_Z])
                        rrect(TWR_TOP_XW, TWR_TOP_YW, e, TWR_TOP_R);
                }

            // 3. Support frustum: 45° cone from bore crown up to platform floor.
            // Sunk 0.3 mm into the bore crown to avoid the tangent-line
            // non-manifold where a flat frustum base meets the cylinder surface.
            translate([0, 0, FRUSTUM_BOT_Z])
                cylinder(r1 = OUTER_R, r2 = DISC_OD/2, h = FRUSTUM_H);

            // 4. Platform floor disc (open — no locating ring; rev 2)
            translate([0, 0, DISC_Z])
                cylinder(d = DISC_OD, h = DISC_T);
        }

        // ----- subtractive geometry -----

        // a. Bore: horizontal cylinder along Y
        rotate([-90, 0, 0])
            translate([0, 0, -CLAMP_L/2 - e])
                cylinder(d = BORE_D, h = CLAMP_L + 2*e);

        // b. Bolt through-holes from z=-e to TAB_TOP_Z+e (ear zone only;
        //    driver wells continue above)
        for (sx = [-1, 1])
            translate([sx * BOLT_CX, 0, -e])
                cylinder(d = BOLT_D, h = TAB_TOP_Z + 2*e);

        // c. Driver wells: M4 SHCS heads drop in from above (head OD 7 mm,
        //    DRIVER_D 9 mm gives 1 mm radial clearance all round).
        //    Wells run from TAB_TOP_Z-e up through the frustum and disc floor.
        //    Hex key (2.5 mm) reaches down ~16 mm to the head — adequate.
        for (sx = [-1, 1])
            translate([sx * BOLT_CX, 0, TAB_TOP_Z - e])
                cylinder(d = DRIVER_D, h = FLOOR_TOP - TAB_TOP_Z + 2*e);

        // d. (Cable notch removed rev 2 — ring wall no longer exists.)

        // e. Branding engraved 1.0 mm deep into the platform's cylindrical
        //    outer wall.  Centred on -Y (azimuth 270°); see BRAND_AZ_CTR note.
        gps_brand_ring();
    }
}


// =====================================================================
// PREVIEW — ghost tube + ghost GPS puck for fit verification
// =====================================================================
module preview() {
    // Main part
    color("#f2a620") gps_base_upper();

    // Ghost: 20 mm OD sub-arm CF tube running along Y
    color([0.2, 0.2, 0.2], 0.35)
        rotate([-90, 0, 0])
            translate([0, 0, -CLAMP_L * 2])
                cylinder(d = TUBE_OD, h = CLAMP_L * 4);

    // Ghost: GPS puck resting on the open disc (d=45, h=20; retained by velcro)
    color([0.3, 0.6, 1.0], 0.45)
        translate([0, 0, FLOOR_TOP])
            cylinder(d = 45, h = 20);
}


// =====================================================================
if (PART == "main") gps_base_upper();
else                 preview();
