// =====================================================================
// ARRIS M900  -  Cross-Brace COUPLER T-Clamp (2x 26 mm) + Sub-Arm  (rev 2-AI)
// =====================================================================
// Variant of brace_arm_t_clamp_AI.scad (rev 6-AI): the 26 mm end is now a
// TUBE-TO-TUBE COUPLER.  Two 24/26 mm CF cross-brace tubes butt together
// at the clamp centre (X = 0, directly under the neck) and the sleeve
// grips BOTH tube ends.  The 20 mm sub-arm ring on top is unchanged.
//
// SECURITY (inspired by tube_clamp_connector_AI DESIGN 1):
//   * Long grip span  - BRACE_GRIP 48 -> 120 mm (60 mm on each tube end),
//     same span as tube_clamp_connector's CLAMP_L.  A long grip is what
//     stops the joint hinging.
//   * Internal CF splint - a 22 mm OD / 20 mm ID x 6 in CF tube slides
//     inside both 24 mm bores and bridges the butt joint, so the bending
//     load path is carbon-to-carbon; the printed sleeve only has to stop
//     pull-out and hinging.  Wrap the splint with 1-2 turns of tape at
//     each end for a snug fit in the 24 mm bores.
//   * Doubled bolt count - 4 lower ears (was 2): two bolt stations per
//     tube end, one near the joint, one near the sleeve mouth.
//   * Thicker sleeve wall - BRACE_WALL 3.5 -> 5 mm (matches the
//     connector's WALL) for clamp stiffness over the long span.
//   * Bore mouth chamfers - 1.5 mm lead-ins so the tubes start easily.
//
// rev 2-AI:  Fasteners swapped M3 brass SHCS + M3 brass heat-set inserts ->
//   M4 NYLON SHCS + captive M4 nylon hex nuts, at all 6 stations.  Counterbore
//   and shank-clearance diameters resized for M4; the far-lobe heat-set
//   insert seat is replaced by a hex recess sunk into the far-lobe OUTER
//   face so the nut drops in from outside and bolt tension pulls it against
//   the recess floor (correct load path).  NOTE: nylon SHCS torque-limit the
//   clamp - tighten snug + 1/4 turn, evenly across the 4 brace bolts first,
//   then the 2 arm bolts.  Clamping force still relies on the long 120 mm
//   grip span + internal CF splint for joint stiffness (already the design
//   intent, unchanged by this rev).
//
// ASSEMBLY  1. Mark the splint centre; slide it halfway into tube A.
//           2. Slide tube A into the clamp until its end reaches the
//              centre (sight through the slit / neck window).
//           3. Slide tube B over the exposed splint half into the clamp
//              until the ends butt.  4. Torque the 4 brace bolts evenly,
//           then fit the sub-arm and close its 2 bolts.
//
// FASTENERS  6x M4x10 NYLON SHCS + 6x M4 nylon hex nuts.  4 close the brace
//            slit (2 per tube end), 2 close the arm slit.  Head recessed in
//            a counterbore on the NEAR-lobe outer face; shank crosses the
//            slit; nut seated in a hex recess on the FAR-lobe outer face,
//            pulled against the recess floor.  Magnetic hygiene - NO STEEL,
//            NO ZINC - all-nylon stations.
//
// PRINT  Bottom ears flat on bed, ring + ears pointing up.  Supports
//        inside both bores.  Neck window self-bridges - no support.
//        5 mm brim.
//        HIGH STRENGTH: PETG 245/80, 0.24 mm layers, 4 perimeters,
//        50% gyroid, 6 top/bottom layers.  +10 C for layer adhesion -
//        the bolt-clamp load pulls across the print layers.
//
// COORDS  +X along cross-brace, +Y along sub-arm, +Z up.
//         Origin at the butt joint / cross-brace tube centre.
//
// Peter Freedman / AuPt Industries - rev 2-AI - 2026-07-03
// =====================================================================


/* [Output] */
PART = "clamp";                 // "clamp" | "assembly"
SHOW_TUBES = true;              // ghost CF tubes + splint in assembly preview


/* [Cross-Brace Tubes (along X, butt joint at X=0)] */
BRACE_OD     = 26;             // DO NOT CHANGE
BRACE_ID     = 24;             // tube bore (splint slides in here)
BRACE_CLR    = 0.4;
BRACE_GRIP   = 120;            // coupler: 48 -> 120 (60 mm grip per tube end)
BRACE_WALL   = 5;              // coupler: 3.5 -> 5 (connector-grade stiffness)
BRACE_SLIT_W = 2.5;
CHAMFER      = 1.5;            // bore mouth lead-in


/* [Internal CF splint - 22 mm x 6 in tube inside both 24 mm bores] */
SPLINT_OD = 22;
SPLINT_ID = 20;
SPLINT_L  = 152.4;             // 6 in - extends ~16 mm past each sleeve end


/* [Sub-Arm Tube (along Y)] */
ARM_OD       = 20;             // rev6 base: sub-arm tube is 20 mm OD
ARM_CLR      = 0.4;
ARM_GRIP     = 48.4;
ARM_WALL     = 3.5;
ARM_SLIT_W   = 2.5;


/* [Bottom Clamp Ears - 4 stations, 2 per tube end] */
BOT_EAR_W    = 18;
BOT_EAR_H    = 12;
BOT_EAR_Y    = 14;             // sized for M4x10 recessed bolt + nut recess
BOT_EAR_XPOS = [15, 45];       // station |X| per tube end: near joint + near mouth


/* [Ring Clamp Ears] */
RING_EAR_X   = 14;             // sized for M4x10 recessed bolt + nut recess
RING_EAR_W   = 16;
RING_EAR_H   = 12;


/* [Fasteners - M4 NYLON SHCS + captive M4 nylon hex nuts, NO STEEL, NO ZINC] */
// One centred bolt+nut per ear - 6 total (4 close the brace slit, 2 the arm
// slit).  The M4 nylon SHCS head sits RECESSED in a counterbore on the
// NEAR-lobe outer face; the shank clears the near lobe, crosses the slit,
// and continues through the FAR lobe to thread into an M4 nylon hex nut
// seated in a hex recess sunk into the FAR-lobe OUTER face.  The recess
// breaks out through that outer face so the nut drops in from outside;
// bolt tension then pulls the nut inward against the recess floor - the
// correct load path.  Lower ears bolt along Y (head -Y, nut recess +Y
// lobe); upper ears along X (head +X, nut recess -X lobe).
//   Length check (ear depth 14 mm, BOT_EAR_Y / RING_EAR_X):
//     head seat            0    -> 4.5   mm from near face (HEAD_CBORE_DEPTH)
//     nut recess floor     10.0 mm from near face (14 - NUT_T)
//     nut occupies         10.0 -> 13.2  mm from near face (nut 3.2 thick)
//     M4x10 tip lands at   14.5 mm from near face - fully through the nut,
//                          ~0.5 mm proud of the far face (trim or ignore,
//                          nylon).
BOLT_LEN         = 10;        // M4x10 NYLON SHCS, under-head length (mm)
BOLT_CLR_D       = 4.4;       // M4 nylon shank clearance (Ø4.0 nominal + slip)
                              //   NOTE: prints horizontal-axis - light ream
                              //   with a 4.0-4.2 mm bit before bolt install
HEAD_CBORE_D     = 7.6;       // M4 nylon SHCS head Ø7.0 + clearance
HEAD_CBORE_DEPTH = 4.5;       // head height 4.0 - just below flush
NUT_AF           = 7.5;       // M4 nylon hex nut 7.0 AF + drop-in clearance
                              //   (0.25/side - horizontal-axis recess sags a
                              //    touch at the roof; print-check bump 7.3->7.5)
NUT_T            = 4.0;       // hex recess depth in far-lobe outer face (nut 3.2 thick)


/* [Branding] */
BRAND_TEXT   = "AuPt Industries";
BRAND_FONT   = "Helvetica";
BRAND_SIZE   = 3.75;
BRAND_DEPTH  = 1.0;
BRAND_ROT    = 0;             // in-plane rotation on +Y face (deg)


/* [Vertical Stack] */
// Clear gap between the brace bore surface and the arm bore surface.  Raising
// this lengthens the neck and lifts the whole arm ring.
BRIDGE_GAP   = 23;


/* [Lightening Window] */
// Doubles as the sight hole for centring the tube ends on the butt joint.
NECK_WINDOW   = true;         // teardrop through-cut in the neck, flared toward the brace
NECK_WIN_RB   = 5;            // lower lobe radius (toward 26 mm brace tube) - wide end
NECK_WIN_RT   = 3.5;          // upper lobe radius (toward arm tube) - narrow end
NECK_WIN_SEP  = 3;            // vertical gap between the two lobe centres


/* [Rounding] */
CORNER_R     = 2;
EAR_FILLET   = 2;             // organic flare where each ear root blends into its tube


/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
BRACE_BORE   = BRACE_OD + BRACE_CLR;            // 26.4
BRACE_OUTER  = BRACE_BORE + 2 * BRACE_WALL;     // 36.4
ARM_BORE     = ARM_OD + ARM_CLR;                 // 20.4
ARM_OUTER    = ARM_BORE + 2 * ARM_WALL;          // 27.4

// Ring centre sits above sleeve with BRIDGE_GAP between bore surfaces
RING_CENTER_Z = BRACE_BORE/2 + ARM_BORE/2 + BRIDGE_GAP;  // 13.2+10.2+23 = 46.4

// Lightening-window centre: midway between brace-sleeve top and arm-ring bottom
NECK_WIN_Z     = (BRACE_OUTER/2 + (RING_CENTER_Z - ARM_OUTER/2)) / 2;  // ~25.5
NECK_WIN_DEPTH = 50;   // Y through-cut length (generous; exits both neck faces)

// ---- Lower ear pad positions (4 ear pads: 2 stations per tube end) ----
BOT_EAR_X    = [for (s = [-1, 1], x = BOT_EAR_XPOS) s * x];   // -45,-15,15,45

// ---- Lower ear (-Y protrusion) bore geometry ----
// Outer tip face is the -Y face of the ear at Y = -BOT_EAR_Y/2
BOT_EAR_Y_OUTER = BOT_EAR_Y / 2;               // 7 mm - outer -Y tip-face |Y| coordinate
// Vertical midpoint of lower ear (Z-axis) - bolt Z position
BOT_EAR_MID_Z   = -(BRACE_OUTER/2 + BOT_EAR_H/2); // mid-height of ear drop
// One centred bore per ear pad
LOWER_BORE_DX = [0];

// ---- Upper ear pad positions (2 ear pads along arm) ----
// Pulled in from the sleeve ends so the flared root (+EAR_FILLET, +1 mm margin)
// stays inside the bore length - otherwise the flare caps the arm bore.
RING_EAR_Y   = [-(ARM_GRIP/2 - RING_EAR_W/2 - EAR_FILLET - 1),
                  (ARM_GRIP/2 - RING_EAR_W/2 - EAR_FILLET - 1)];  // +/-13.2

// ---- Upper ear (+X protrusion) bore geometry ----
// Outer tip face is the +X face of the ear at X = +RING_EAR_X/2
TOP_EAR_XHI_OUTER = RING_EAR_X / 2;            // 7 mm - outer +X tip-face X coordinate
// Vertical midpoint of upper ear (Z-axis) - bolt Z position
TOP_EAR_MID_Z     = RING_CENTER_Z + ARM_OUTER/2 + RING_EAR_H/2; // mid-height of ear rise
// One centred bore per ear pad
UPPER_BORE_DY = [0];


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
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
// POSITIVE GEOMETRY
// =====================================================================
module body_pos() {
    hull() {
        rotate([0, 90, 0])
            translate([0, 0, -(BRACE_GRIP/2 - CORNER_R)])
                cylinder(d = BRACE_OUTER, h = BRACE_GRIP - 2*CORNER_R);
        for (sx = [-1, 1])
            translate([sx * (BRACE_GRIP/2 - CORNER_R), 0, 0])
                rotate([0, 90, 0])
                    rotate_extrude()
                        translate([BRACE_OUTER/2 - CORNER_R, 0, 0])
                            circle(r = CORNER_R);
    }

    translate([0, 0, RING_CENTER_Z])
        rotate([-90, 0, 0])
            hull() {
                translate([0, 0, -(ARM_GRIP/2 - CORNER_R)])
                    cylinder(d = ARM_OUTER, h = ARM_GRIP - 2*CORNER_R);
                for (sz = [-1, 1])
                    translate([0, 0, sz * (ARM_GRIP/2 - CORNER_R)])
                        rotate_extrude()
                            translate([ARM_OUTER/2 - CORNER_R, 0, 0])
                                circle(r = CORNER_R);
            }

    hull() {
        rotate([0, 90, 0])
            translate([0, 0, -ARM_OUTER/2])
                cylinder(d = BRACE_OUTER, h = ARM_OUTER);
        translate([0, 0, RING_CENTER_Z])
            rotate([-90, 0, 0])
                translate([0, 0, -ARM_OUTER/2])
                    cylinder(d = ARM_OUTER, h = ARM_OUTER);
    }

    for (bx = BOT_EAR_X) {
        hull() {
            // Flared root hugging the brace sleeve (wider by EAR_FILLET in X),
            // tapering down to the bolt pad - organic transition.
            intersection() {
                rotate([0, 90, 0])
                    translate([0, 0, bx - (BOT_EAR_W + 2*EAR_FILLET)/2])
                        cylinder(d = BRACE_OUTER, h = BOT_EAR_W + 2*EAR_FILLET);
                translate([bx - (BOT_EAR_W + 2*EAR_FILLET)/2 - e, -BOT_EAR_Y/2,
                           -BRACE_OUTER/2])
                    cube([BOT_EAR_W + 2*EAR_FILLET + 2*e, BOT_EAR_Y,
                          BRACE_OUTER/2 + e]);
            }
            translate([bx, 0, -(BRACE_OUTER/2 + BOT_EAR_H)])
                rrect(BOT_EAR_W, BOT_EAR_Y, e, CORNER_R);
        }
    }

    for (by = RING_EAR_Y) {
        hull() {
            // Flared root hugging the arm sleeve (wider by EAR_FILLET in Y),
            // tapering up to the bolt pad - organic transition.
            intersection() {
                translate([0, 0, RING_CENTER_Z])
                    rotate([-90, 0, 0])
                        translate([0, 0, by - (RING_EAR_W + 2*EAR_FILLET)/2])
                            cylinder(d = ARM_OUTER, h = RING_EAR_W + 2*EAR_FILLET);
                translate([-RING_EAR_X/2, by - (RING_EAR_W + 2*EAR_FILLET)/2 - e,
                           RING_CENTER_Z])
                    cube([RING_EAR_X, RING_EAR_W + 2*EAR_FILLET + 2*e,
                          ARM_OUTER/2 + e]);
            }
            translate([0, by,
                       RING_CENTER_Z + ARM_OUTER/2 + RING_EAR_H])
                rrect(RING_EAR_X, RING_EAR_W, e, CORNER_R);
        }
    }
}


// =====================================================================
// NEGATIVE GEOMETRY
// =====================================================================
module body_neg() {
    // Brace bore - continuous through both tube ends, with mouth lead-in
    // chamfers at each end so the tubes start easily (tube_clamp_connector).
    xcyl(BRACE_BORE, -(BRACE_GRIP/2 + e), BRACE_GRIP/2 + e);
    xcone(BRACE_BORE + 2*CHAMFER, BRACE_BORE,
          -(BRACE_GRIP/2 + e), -BRACE_GRIP/2 + CHAMFER);
    xcone(BRACE_BORE, BRACE_BORE + 2*CHAMFER,
          BRACE_GRIP/2 - CHAMFER, BRACE_GRIP/2 + e);

    translate([0, 0, RING_CENTER_Z])
        rotate([-90, 0, 0])
            translate([0, 0, -(ARM_GRIP/2 + e)])
                cylinder(d = ARM_BORE, h = ARM_GRIP + 2*e);

    translate([-(BRACE_GRIP/2 + e), -BRACE_SLIT_W/2,
               -(BRACE_OUTER/2 + BOT_EAR_H + e)])
        cube([BRACE_GRIP + 2*e, BRACE_SLIT_W,
              BRACE_OUTER/2 + BOT_EAR_H + 2*e]);

    translate([-ARM_SLIT_W/2, -(ARM_GRIP/2 + e),
               RING_CENTER_Z])
        cube([ARM_SLIT_W, ARM_GRIP + 2*e,
              ARM_OUTER/2 + RING_EAR_H + e]);

    // Lower ear bolt holes - Y-axis.  M4 nylon SHCS head recessed in a counter-
    // bore on the -Y outer tip face; shank clears the -Y near lobe, crosses the
    // brace slit, and continues through the +Y far lobe; an M4 nylon hex nut
    // seats in a hex recess sunk into the +Y far-lobe outer face (breaks out
    // through that face so the nut drops in from outside).
    // One centred bore per ear pad (4 lower ears -> 4 bolts, 2 per tube end).
    for (bx = BOT_EAR_X)
        for (dx = LOWER_BORE_DX) {
            // Head recess (counterbore) on -Y outer face
            translate([bx + dx, -(BOT_EAR_Y/2 + e), BOT_EAR_MID_Z])
                rotate([-90, 0, 0])
                    cylinder(d = HEAD_CBORE_D, h = HEAD_CBORE_DEPTH + e);
            // Bolt shank clearance - full ear depth in Y (near lobe + slit + far lobe)
            translate([bx + dx, -(BOT_EAR_Y/2 + e), BOT_EAR_MID_Z])
                rotate([-90, 0, 0])
                    cylinder(d = BOLT_CLR_D, h = BOT_EAR_Y + 2*e);
            // Hex nut recess - +Y far lobe outer face, cut inward NUT_T deep
            translate([bx + dx, BOT_EAR_Y/2 - NUT_T, BOT_EAR_MID_Z])
                rotate([-90, 0, 0])
                    cylinder($fn = 6, d = NUT_AF / cos(30), h = NUT_T + e);
        }

    // Upper (ring) ear bolt holes - X-axis.  M4 nylon SHCS head recessed in a
    // counterbore on the +X outer tip face; shank clears the +X near lobe,
    // crosses the arm slit, and continues through the -X far lobe; an M4
    // nylon hex nut seats in a hex recess sunk into the -X far-lobe outer
    // face (breaks out through that face so the nut drops in from outside).
    // One centred bore per ear pad (2 upper ears -> 2 bolts).
    for (by = RING_EAR_Y)
        for (dy = UPPER_BORE_DY) {
            // Head recess (counterbore) on +X outer face
            translate([TOP_EAR_XHI_OUTER + e, by + dy, TOP_EAR_MID_Z])
                rotate([0, -90, 0])
                    cylinder(d = HEAD_CBORE_D, h = HEAD_CBORE_DEPTH + e);
            // Bolt shank clearance - full ear depth in X (near lobe + slit + far lobe)
            translate([TOP_EAR_XHI_OUTER + e, by + dy, TOP_EAR_MID_Z])
                rotate([0, -90, 0])
                    cylinder(d = BOLT_CLR_D, h = RING_EAR_X + 2*e);
            // Hex nut recess - -X far lobe outer face, cut inward NUT_T deep.
            // 30 deg spin about the bolt axis puts a hex FLAT (not a vertex)
            // at 12 o'clock so the recess roof self-bridges when printed
            // (the lower ears get this for free from their axis choice).
            translate([-(RING_EAR_X/2) + NUT_T + e, by + dy, TOP_EAR_MID_Z])
                rotate([0, -90, 0])
                    rotate([0, 0, 30])
                        cylinder($fn = 6, d = NUT_AF / cos(30), h = NUT_T + e);
        }

    // Lightening window - teardrop through-cut in the neck, wider toward the
    // brace (26 mm) tube for an organic transition.  Hull of two Y-axis bores:
    // a big lower lobe (RB) and a smaller upper lobe (RT).  Self-bridges across
    // the narrow upper lobe (~2*RT) when printed; no support needed.  On this
    // coupler it also serves as the sight hole for centring the butt joint.
    if (NECK_WINDOW)
        hull() {
            translate([0, NECK_WIN_DEPTH/2, NECK_WIN_Z - NECK_WIN_SEP/2])
                rotate([90, 0, 0])
                    cylinder(h = NECK_WIN_DEPTH, r = NECK_WIN_RB);
            translate([0, NECK_WIN_DEPTH/2, NECK_WIN_Z + NECK_WIN_SEP/2])
                rotate([90, 0, 0])
                    cylinder(h = NECK_WIN_DEPTH, r = NECK_WIN_RT);
        }

    translate([0, BRACE_OUTER/2 + e, 0])
        rotate([-90, 0, 0])
            translate([0, 0, -(BRAND_DEPTH + e)])
                linear_extrude(height = BRAND_DEPTH + e)
                    rotate([0, 0, BRAND_ROT])   // in-plane branding rotation (deg)
                        text(BRAND_TEXT, size = BRAND_SIZE,
                             font = BRAND_FONT,
                             halign = "center", valign = "center");
}


// =====================================================================
// CLAMP
// =====================================================================
module brace_arm_t_clamp_coupler() {
    difference() {
        body_pos();
        body_neg();
    }
}


// =====================================================================
// ASSEMBLY PREVIEW
// =====================================================================
module ghost_tube(od, id, x0, x1) {
    color([0.2, 0.2, 0.2], 0.35)
        difference() {
            xcyl(od, x0, x1);
            xcyl(id, x0 - e, x1 + e);
        }
}

module assembly() {
    color("#f2a620") brace_arm_t_clamp_coupler();

    if (SHOW_TUBES) {
        L = 70;
        // two cross-brace tubes butting at X = 0
        ghost_tube(BRACE_OD, BRACE_ID, -(BRACE_GRIP/2 + L), 0);
        ghost_tube(BRACE_OD, BRACE_ID, 0, BRACE_GRIP/2 + L);
        // 22 mm CF splint inside both bores, bridging the joint
        color([0.1, 0.1, 0.1], 0.55)
            ghost_tube(SPLINT_OD, SPLINT_ID, -SPLINT_L/2, SPLINT_L/2);
        // sub-arm tube through the top ring
        color([0.2, 0.2, 0.2], 0.35)
            translate([0, -ARM_GRIP - 20, RING_CENTER_Z])
                rotate([-90, 0, 0])
                    cylinder(d = ARM_OD, h = 2 * ARM_GRIP + 40);
    }
}


// =====================================================================
if (PART == "clamp")    brace_arm_t_clamp_coupler();
else                    assembly();
