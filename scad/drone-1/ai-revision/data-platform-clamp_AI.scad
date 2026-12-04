// =====================================================================
// ARRIS M900  -  Data-Platform Tube Clamp  (rev 3-AI)
// =====================================================================
// Clamshell clamp gripping the 26 mm OD cross-brace CF tube.  Body follows
// the tube contour with bolt-flange ear tabs.  A flat pad on the bore crown
// is the load path into the data-platform tray bolted on top of it.
//
// rev 3  BIGGER TRAY CONTACT PATCH  (user request 2026-07-29: "increase the
//        surface area connection with the platform").
//
//        PAD_W    36 -> 56    pad edges now land FLUSH with the ear outer
//                             faces (BOLT_CX + EAR_XW/2 = 28), so every mm
//                             of added width sits over solid material.
//        CLAMP_L  30 -> 36    +20% along the tube.  Also fixes a grip
//                             shortfall: 30 mm was 1.15x tube OD, under the
//                             >=1.5x house rule quoted in the 20 mm sibling
//                             file.  Now 1.38x.  36 is a HARD CEILING - see
//                             TRAY LIMITS below.
//        NEW      PAD WEBS.   Two 63 deg flared webs per flank, flush with
//                             the +/-Y ends, tying the pad edge down to the
//                             barrel.  Without them a 56 mm pad is a
//                             mushroom: rev 2 already overhung the dome by
//                             1.8 mm each side and was only truly supported
//                             at the two ear stations (EAR_YW 14, centred on
//                             Y = 0).  Set PAD_WEBS = false to see rev 2's
//                             unsupported pad - do NOT print it that way.
//        Branding moved OFF the pad top face onto the -Y end face.  The old
//        engraving was cut into the tray CONTACT surface - it threw away
//        ~45 mm2 of the very area this rev is trying to add, and it faced
//        the tray so nobody could read it anyway.
//
//        MEASURED off the rendered STLs, not estimated:
//        CONTACT PATCH  1310 -> 1984 mm2 (+51%), plus the ~45 mm2 reclaimed
//              from the old engraving.  Counted as every up-facing facet at
//              Z = TAB_TOP_Z, so it includes the ear tops (which in rev 2
//              stuck 10 mm proud of the pad in X; at PAD_W 56 they are
//              inside the pad footprint and no longer add anything).
//        VOLUME  23.5 -> 29.9 cm3 per clamp, both halves (+6.4 cm3, +27%)
//              = about +8 g per clamp solid, less at 35% gyroid; call it
//              +12 to +16 g for the pair.  CHECK THE SLICED ESTIMATE before
//              committing - rev 2-AI was a deliberate 28% weight-reduction
//              pass and this rev spends most of that back.  Payload on a
//              lever arm; CG matters.
//        ENVELOPE  X unchanged at +/-28 (the ears already reached that far,
//              so the wider pad costs no extra width), Y 30 -> 36,
//              Z unchanged at 19.2.
//
//        NOT CHANGED, ON PURPOSE:
//          - FASTENERS.  PAD_T stays 3.0 and TAB_TOP_Z stays 19.2, so the
//            bolt stack is identical to rev 2: 2x M4 x 45 still correct.
//          - The tray.  Bolt pattern (BOLT_CX 22, CLAMP_SPACING 120) and
//            everything in data-platform-tray_AI.scad are untouched.
//          - BOLT COUNT.  The clamp is still tied to the tray by only the
//            same TWO M4s, both inboard at X = +/-22.  A wider pad resists
//            ROCK (roll about the tube axis) because it bears over a wider
//            base - it does not add clamping force.  If the tray still
//            shifts under load the next move is 2 outboard M4s through the
//            pad at X = +/-24 with brass heat-set inserts, plus matching
//            holes in the tray.  Not done here - it was not asked for and
//            it means re-printing the tray too.
//
// TRAY LIMITS  Both hard, both come from data-platform-tray_AI.scad:
//        CLAMP_L/2 <= 18.  Clamps sit at Y = +/-60 on a 160 mm tray, and the
//        tray has 4 mm strap slots at Y = +/-40 (i.e. spanning 38..42).  A
//        pad half-length over 18 reaches past Y = 42 at the station and
//        starts blocking the strap slot from below; over 20 and it hangs off
//        the end of the tray entirely.
//        PAD_W/2 <= 28.  Past the ear outer face the pad is an unsupported
//        cantilever again.  Tray is 80 wide, so 56 leaves 12 mm clear per
//        side - width is limited by the ears, not the tray.
//        Both are asserted below.
//
// FASTENERS  Per clamp:
//            2x M4 x 45 mm brass SHCS  (stack: washer 2 + tray 3 + upper
//            19.2 + saddle to nut pocket 12.7 + nut 3.5 = 40.4 mm)
//            2x M4 brass hex nylocks, captive in the saddle underside
//            MAGNETIC HYGIENE - NO STEEL, NO ZINC-PLATED HARDWARE.
//
// PRINT  Upper:  split face (Z = 0) DOWN on the bed.  5 mm brim.
//        Saddle: FLIP, split face DOWN.  5 mm brim.
//        SUPPORTS OFF, both halves - but understand what that rests on:
//          - Web flanks rise at 63 deg from horizontal (WEB_SLOPE = 2) and
//            their toes merge into the dome's bed footprint, so the webs
//            themselves grow off the bed with nothing over air.
//          - The pad UNDERSIDE is still a flat ceiling at Z = 15.9 - it
//            BRIDGES, it is not solid-backed.  Anchors are the dome crown
//            (a strip along X ~ 0 for the full length), the two ears
//            (X 16..28, |Y| <= 7) and the two webs (full width, |Y| >= 14.5).
//            Worst-case reach from any point of that ceiling to an anchor is
//            ~4 mm, and the widest clear span is the 7.5 mm ear-to-web gap,
//            anchored on both sides.  Trivial at 0.20 mm layers.  Over the
//            dome flanks the gap is under 3 mm out to X ~ 10, same as rev 2.
//          - The BORE ARCH over the tube is unchanged from rev 2: it is the
//            usual clamshell horizontal bore roof, ~700 mm2, and the tube
//            fills it on assembly.  A little crown texture is normal; the
//            tube seats on the flanks.
//        SUNLU PLA 2.0, Bambu Lab A2L 0.4 nozzle, 0.20 mm layers,
//        4 perimeters, 35% gyroid.
//        MATERIAL NOTE  rev 2 specced PETG 235/80.  Spec is PLA here because
//        that is what the A2L is running, but PLA CREEPS under sustained
//        bolt tension and this joint carries the whole logger payload -
//        re-check torque after the first flights and after any hot car.  If
//        you still have PETG, print these two halves in PETG 245/80 at 5
//        perimeters instead; the geometry is unchanged either way.
//
// COORDS  +X drone right, +Y drone forward (along tube), +Z up.
//         Z = 0 at the tube horizontal midplane / clamp split plane.
//
// Peter Freedman / AuPt Industries - rev 3-AI - 2026-07-29
// =====================================================================


/* [Output] */
PART = "assembly";      // "upper" | "saddle" | "assembly"


/* [Tube] */
TUBE_OD = 26;           // DO NOT CHANGE
BORE_D  = 26.4;


/* [Clamp body] */
WALL    = 3.0;
CLAMP_L = 36;           // rev3: 30 -> 36.  Grip 1.15x -> 1.38x tube OD.
                        //   CEILING 36 - past that the pad fouls the tray
                        //   strap slot at Y = 42.  Asserted below.
PAD_W   = 56;           // rev3: 36 -> 56.  Flush with the ear outer faces
                        //   (BOLT_CX + EAR_XW/2 = 28) so the whole pad is
                        //   backed by ear or web, never air.
PAD_T   = 3.0;          // held at 3.0: keeps the bolt stack identical to
                        //   rev 2, and the webs now carry the pad edges so
                        //   it does not need to be thicker to stay flat
PAD_R   = 3.0;
PAD_SINK = 0.3;         // pad underside sunk into the dome crown.  A plane
                        //   exactly tangent to a cylinder touches along a
                        //   LINE, which is non-manifold.


/* [Pad support webs - rev 3] */
PAD_WEBS     = true;    // false = rev 2's unsupported pad.  Do not print.
WEB_T        = 3.5;     // web thickness along Y
WEB_SLOPE    = 2.0;     // rise/run of the flared flank.  2.0 = 63 deg from
                        //   horizontal, comfortably over the 45 deg support
                        //   threshold.  Lower it and the flank needs support.
WEB_TOE_OUT  = 4.0;     // how far the web toe lands outboard of the dome's
                        //   bed contact - widens the footprint by 8 mm total


/* [Bolt-flange ears] */
EAR_XW  = 12;
EAR_YW  = 14;           // left at 14: the webs now do the supporting, so
                        //   widening the ears would only add mass
EAR_R   = 3.0;


/* [Fasteners - M4 brass, NO STEEL, NO ZINC] */
BOLT_CX     = 22;
BOLT_D      = 4.5;
NUT_AF      = 7.7;
NUT_DEPTH   = 3.5;


/* [Branding] */
BRAND_TEXT  = "AuPt Industries";
BRAND_SIZE  = 4;
BRAND_DEPTH = 1.0;


/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
BORE_R      = BORE_D / 2;               // 13.2
OUTER_R     = BORE_R + WALL;            // 16.2 - dome OD/2 = pad underside
TAB_TOP_Z   = OUTER_R + PAD_T;          // 19.2 - tray contact plane
LOWER_BOT_Z = -OUTER_R;                 // -16.2

PAD_HW      = PAD_W / 2;                // 28
EAR_OUT_X   = BOLT_CX + EAR_XW / 2;     // 28 - ear outer face
WEB_TOE_X   = OUTER_R + WEB_TOE_OUT;    // 20.2 - web toe at Z = 0
FLARE_TOP_Z = (PAD_HW - WEB_TOE_X) * WEB_SLOPE;   // 15.6 - flank meets the
                                                  //   vertical pad edge here
WEB_Y       = CLAMP_L / 2;              // webs flush with the ends
PAD_SPAN    = WEB_Y - WEB_T - EAR_YW/2; // 7.5 - unsupported pad bridge

// Tray-driven ceilings (data-platform-tray_AI.scad rev 1-AI):
//   strap slots at Y = +/-40 x 4 mm wide -> outer edge 42; clamps at Y = 60.
assert(CLAMP_L / 2 <= 18,
       "CLAMP_L over 36: pad reaches past Y = 42 at the station and blocks the tray strap slot.");
assert(PAD_HW <= EAR_OUT_X,
       "PAD_W over 56: pad overhangs the ear outer face with nothing under it.");
// Web-geometry checks only apply when the webs are switched on, so the file
// still renders when PAD_WEBS = false is used to reproduce the rev 2 shape.
assert(!PAD_WEBS || PAD_HW > WEB_TOE_X,
       "PAD_W too narrow for the web flare - lower WEB_TOE_OUT or widen the pad.");
assert(!PAD_WEBS || FLARE_TOP_Z <= OUTER_R,
       "Web flare overshoots the pad underside - lower WEB_SLOPE or WEB_TOE_OUT.");


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

module half_cyl(r, len, sign) {
    intersection() {
        rotate([-90, 0, 0])
            translate([0, 0, -len/2])
                cylinder(r = r, h = len);
        translate([-r - e, -len/2 - e, sign > 0 ? 0 : -r - e])
            cube([2*(r + e), len + 2*e, r + e]);
    }
}


// =====================================================================
// PAD SUPPORT WEBS  (rev 3)
// =====================================================================
// 2D flank profile in (X, Z).  Envelope is the pad width up top, flaring in
// at WEB_SLOPE down to a toe just outboard of the dome; the dome itself is
// subtracted, which leaves two separate flank webs joined through the pad.
// Every downward-facing surface is either the 63 deg flank or the dome, so
// the whole thing grows off the bed with no supports.
module web_profile() {
    difference() {
        polygon([[-PAD_HW,     TAB_TOP_Z  ],
                 [-PAD_HW,     FLARE_TOP_Z],
                 [-WEB_TOE_X,  0          ],
                 [ WEB_TOE_X,  0          ],
                 [ PAD_HW,     FLARE_TOP_Z],
                 [ PAD_HW,     TAB_TOP_Z  ]]);
        circle(r = OUTER_R);
    }
}

// rotate([90,0,0]) maps the profile's 2nd axis to +Z and extrudes toward -Y,
// so each web is placed by its +Y face.
module pad_webs() {
    for (y0 = [WEB_Y, -WEB_Y + WEB_T])
        translate([0, y0, 0])
            rotate([90, 0, 0])
                linear_extrude(height = WEB_T)
                    web_profile();
}


// =====================================================================
// UPPER HALF
// =====================================================================
module clamp_upper() {
    difference() {
        union() {
            half_cyl(OUTER_R, CLAMP_L, 1);

            // tray contact pad, sunk PAD_SINK into the crown
            translate([0, 0, OUTER_R - PAD_SINK])
                rrect(PAD_W, CLAMP_L, PAD_T + PAD_SINK, PAD_R);

            if (PAD_WEBS) pad_webs();

            for (sx = [-1, 1]) {
                translate([sx * BOLT_CX, 0, 0])
                    rrect(EAR_XW, EAR_YW, TAB_TOP_Z, EAR_R);

                hull() {
                    intersection() {
                        half_cyl(OUTER_R, EAR_YW, 1);
                        translate([sx > 0 ? 0 : -(OUTER_R + e),
                                   -EAR_YW/2, 0])
                            cube([OUTER_R + e, EAR_YW, OUTER_R + e]);
                    }
                    translate([sx * BOLT_CX, 0, 0])
                        rrect(EAR_XW, EAR_YW, e, EAR_R);
                }
            }
        }

        rotate([-90, 0, 0])
            translate([0, 0, -CLAMP_L/2 - e])
                cylinder(d = BORE_D, h = CLAMP_L + 2*e);

        for (sx = [-1, 1])
            translate([sx * BOLT_CX, 0, -e])
                cylinder(d = BOLT_D, h = TAB_TOP_Z + 2*e);

        // ---- branding, -Y end face ----
        // Moved off the pad top in rev 3 - that face is the tray contact
        // patch.  The end face is solid clear across from Z = BORE_R up
        // (the bore tops out at Z = 13.2), giving a 6 mm x 56 mm panel.
        // Viewer at -Y looking +Y with up = +Z sees reading direction +X,
        // which is what rotate([90,0,0]) produces - so NO mirror.
        translate([0, -CLAMP_L/2 + BRAND_DEPTH, OUTER_R])
            rotate([90, 0, 0])
                linear_extrude(height = BRAND_DEPTH + e)
                    text(BRAND_TEXT, size = BRAND_SIZE, font = "Helvetica",
                         halign = "center", valign = "center");
    }
}


// =====================================================================
// SADDLE HALF   (unchanged except for the longer CLAMP_L)
// =====================================================================
module clamp_saddle() {
    difference() {
        union() {
            half_cyl(OUTER_R, CLAMP_L, -1);

            for (sx = [-1, 1]) {
                translate([sx * BOLT_CX, 0, LOWER_BOT_Z])
                    rrect(EAR_XW, EAR_YW, OUTER_R, EAR_R);

                hull() {
                    intersection() {
                        half_cyl(OUTER_R, EAR_YW, -1);
                        translate([sx > 0 ? 0 : -(OUTER_R + e),
                                   -EAR_YW/2, -(OUTER_R + e)])
                            cube([OUTER_R + e, EAR_YW, OUTER_R + e]);
                    }
                    translate([sx * BOLT_CX, 0, LOWER_BOT_Z])
                        rrect(EAR_XW, EAR_YW, e, EAR_R);
                }
            }
        }

        rotate([-90, 0, 0])
            translate([0, 0, -CLAMP_L/2 - e])
                cylinder(d = BORE_D, h = CLAMP_L + 2*e);

        for (sx = [-1, 1])
            translate([sx * BOLT_CX, 0, LOWER_BOT_Z - e])
                cylinder(d = BOLT_D, h = OUTER_R + 2*e);

        for (sx = [-1, 1])
            translate([sx * BOLT_CX, 0, LOWER_BOT_Z - e])
                cylinder(d = NUT_AF / cos(30), h = NUT_DEPTH + e, $fn = 6);
    }
}


// =====================================================================
// ASSEMBLY PREVIEW   (clamp + tube + a slab standing in for the tray)
// =====================================================================
module assembly() {
    color("#f2a620") translate([0, 0, 1]) clamp_upper();
    color("#d47f10") translate([0, 0, -1]) clamp_saddle();

    color("#2a2a2a", 0.35)
        rotate([-90, 0, 0])
            translate([0, 0, -CLAMP_L * 2])
                cylinder(d = TUBE_OD, h = CLAMP_L * 4);

    // tray underside sitting on the pad - shows the contact patch
    color("#4a7fb5", 0.30)
        translate([0, 0, TAB_TOP_Z + 1])
            rrect(80, CLAMP_L * 2.2, 3.0, 5.0);
}


// =====================================================================
if      (PART == "upper")  clamp_upper();
else if (PART == "saddle") clamp_saddle();
else                       assembly();
