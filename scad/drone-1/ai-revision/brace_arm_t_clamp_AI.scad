// =====================================================================
// ARRIS M900  -  Cross-Brace to Sub-Arm T-Clamp  (rev 6-AI)
// =====================================================================
// AI-OPTIMIZED weight-reduced version.  One-piece T-clamp joining the
// 26 mm OD cross-brace CF tube (along X) to a 20 mm OD magnetometer
// sub-arm CF tube (along Y).  Both tubes horizontal at 90°.
//
// rev 6-AI: sub-arm tube OD 22 → 20 mm (ARM_OD).  Arm bore now 20.4 mm;
//   all arm-ring geometry rescales from ARM_OD automatically.
//
// rev 5-AI (M3 heat-set inserts + taller stack):
//   Fasteners   M4 SHCS+nut → M3×10 SHCS + M3 brass heat-set inserts.
//               Insert seats the FAR lobe; SHCS head recessed in a 6 mm
//               counterbore (3.5 deep) on the NEAR-lobe outer face.
//   Hole Ø      4.8 clearance → 3.4 clearance (near) / 4.0 insert seat (far).
//   Bolt count  2 per ear → 1 centred bolt+insert per ear (8 → 4 total).
//   Ear depth   BOT_EAR_Y 18→14, RING_EAR_X 18→14 (fits M3×10: 3.5 recess +
//               10 mm shank lands in the insert, ~5 mm engagement).
//   Ear widths  BOT_EAR_W 12→18, RING_EAR_W 12→16 (wider clamp / more margin).
//   Arm grip    ARM_GRIP 32→38.4→48.4 mm (+20%, then +10 mm wider on sub-arm).
//   Height      BRIDGE_GAP 3→23 mm (RING_CENTER_Z +20 mm; +2 cm overall).
//   Branding    re-oriented upright (was reversed, then upside-down) and
//               25% smaller (5→3.75 mm); BRAND_ROT param added.
//   Lightening  NECK_WINDOW: teardrop through-cut in the neck (saves weight),
//               flared wider toward the brace tube.
//   Organic     EAR_FILLET flares each ear root into its tube; softer blends.
//
// rev 4-AI: bore holes repositioned to outer tip faces of ears (image #48).
//   Lower ears (−Y protrusion): two Y-axis bores enter from the −Y outer
//   tip face, centred vertically in the ear, offset ±LOWER_TIP_HOLE_OFFSET
//   in X.  Counterbore 8×2.5 mm sunk from −Y face; through-hole 4.8 mm
//   passes full ear depth in Y crossing the brace slit.
//   Upper ears (+X protrusion): two X-axis bores enter from the +X outer
//   tip face, centred vertically in the ear, offset ±UPPER_TIP_HOLE_OFFSET
//   in Y.  Counterbore 8×2.5 mm sunk from +X face; through-hole 4.8 mm
//   passes full ear depth in X crossing the arm slit.
//   Derived constants BOT_EAR_Y_OUTER and TOP_EAR_XHI_OUTER name the
//   respective tip-face coordinates for clarity.
//
// rev 3-AI: bore holes corrected to Z-axis (perpendicular to ear
//   protrusion).  Lower ears: bolts enter +Z top face of ear pad,
//   run vertically to pull the ±Y lobes together and close the brace
//   slit.  Upper (ring) ears: same — bolts enter +Z top face, pull
//   ±X lobes together to close the arm slit.  Counterbore 8×2.5 mm on
//   +Z face; through-hole 4.8 mm M4 clearance.  Old Y-axis and X-axis
//   parallel bores removed entirely.
//
// AI CHANGES vs rev 3-AI:
//   Bore direction      Z-axis both → Y-axis (lower) / X-axis (upper)
//   Bore entry face     +Z top → −Y outer tip (lower) / +X outer tip (upper)
//   Bolt positions      BOT_BOLT_X single centroid → ±LOWER_TIP_HOLE_OFFSET in X
//                       RING_BOLT_Y single centroid → ±UPPER_TIP_HOLE_OFFSET in Y
//   New parameters      LOWER_TIP_HOLE_OFFSET, UPPER_TIP_HOLE_OFFSET
//   New derived         BOT_EAR_Y_OUTER, TOP_EAR_XHI_OUTER, BOT_EAR_MID_Z,
//                       TOP_EAR_MID_Z
//
// AI CHANGES vs rev 2:
//   Brace wall           5 → 3.5 mm
//   Arm wall             5 → 3.5 mm
//   Brace grip          62 → 48 mm
//   Arm grip            40 → 32 mm
//   Bottom ear W        14 → 12 mm
//   Bottom ear H        15 → 12 mm
//   Bottom ear Y        22 → 18 mm
//   Ring ear X          22 → 18 mm
//   Ring ear W          14 → 12 mm
//   Ring ear H          15 → 12 mm
//   Slit width           3 → 2.5 mm
//   Est. mass saving:  ~33 %
//
// FASTENERS  4× M3×10 brass SHCS + 4× M3 brass heat-set inserts.
//            One bolt per ear (2 close the brace slit, 2 close the arm slit).
//            SHCS head sits RECESSED in a counterbore on the NEAR-lobe outer
//            face (−Y lower / +X upper); shank crosses the slit and threads
//            into a brass insert set in the FAR lobe from its open outer face.
//            Magnetic hygiene — NO STEEL, NO ZINC plating.
//
// PRINT  Bottom ears flat on bed, ring + ears pointing up.  Supports
//        inside both bores.  Neck window self-bridges (~9 mm) — no support.
//        5 mm brim.
//        PETG 235/80, 0.24 mm layers, 3 perimeters, 40% gyroid.
//
// COORDS  +X along cross-brace, +Y along sub-arm, +Z up.
//         Origin at cross-brace tube centre.
//
// Peter Freedman / AuPt Industries - rev 6-AI - 2026-06-25
// =====================================================================


/* [Output] */
PART = "clamp";                 // "clamp" | "assembly"


/* [Cross-Brace Tube (along X)] */
BRACE_OD     = 26;             // DO NOT CHANGE
BRACE_CLR    = 0.4;
BRACE_GRIP   = 48;             // AI: 62→48
BRACE_WALL   = 3.5;            // AI: 5→3.5
BRACE_SLIT_W = 2.5;            // AI: 3→2.5


/* [Sub-Arm Tube (along Y)] */
ARM_OD       = 20;             // AI: 22→20 (rev6: sub-arm tube swapped to 20 mm OD)
ARM_CLR      = 0.4;
ARM_GRIP     = 48.4;           // AI: 40→32→38.4→48.4 (rev5: +20%, then +10 mm wider)
ARM_WALL     = 3.5;            // AI: 5→3.5
ARM_SLIT_W   = 2.5;            // AI: 3→2.5


/* [Bottom Clamp Ears] */
BOT_EAR_W    = 18;             // AI: 14→12→18 (rev5: wider for insert margin)
BOT_EAR_H    = 12;             // AI: 15→12
BOT_EAR_Y    = 14;             // AI: 22→18→14 (rev5: sized for M3×10 recessed bolt)


/* [Ring Clamp Ears] */
RING_EAR_X   = 14;             // AI: 22→18→14 (rev5: sized for M3×10 recessed bolt)
RING_EAR_W   = 16;             // AI: 14→12→16 (rev5: wider, capped by arm sleeve)
RING_EAR_H   = 12;             // AI: 15→12


/* [Fasteners — M3×10 brass SHCS + M3 brass heat-set inserts, NO STEEL, NO ZINC] */
// One centred bolt+insert per ear — 4 total (2 close the brace slit, 2 the arm
// slit).  The M3 SHCS head sits RECESSED in a counterbore on the NEAR-lobe
// outer face; the shank clears the near lobe, crosses the slit, and threads
// into a brass heat-set insert melted into the FAR lobe from its open outer
// face.  Lower ears bolt along Y (head −Y, insert +Y lobe); upper ears along X
// (head +X, insert −X lobe).  Ear depth (BOT_EAR_Y / RING_EAR_X = 14) is set so
// HEAD_CBORE_DEPTH + BOLT_LEN lands the screw tip ~0.5 mm shy of the far face,
// fully into the insert (~5 mm engagement).
BOLT_LEN         = 10;        // M3×10 SHCS, under-head thread length (mm)
BOLT_CLR_D       = 3.4;       // M3 bolt shank clearance (near lobe)
HEAD_CBORE_D     = 6.0;       // M3 SHCS head recess Ø (head ~5.5 mm)
HEAD_CBORE_DEPTH = 3.5;       // head recess depth (head ~3.0 mm — just below flush)
INSERT_D         = 4.0;       // M3 brass heat-set insert seat Ø (far lobe) — verify vs your inserts
INSERT_LEN       = 5.7;       // ref M3 insert length; far-lobe pocket (7 mm) exceeds it


/* [Branding] */
BRAND_TEXT   = "AuPt Industries";
BRAND_FONT   = "Helvetica";
BRAND_SIZE   = 3.75;          // rev5: 25% smaller (was 5)
BRAND_DEPTH  = 1.0;
BRAND_ROT    = 0;             // in-plane rotation on +Y face (deg); rev5: 180→0 per mount orientation


/* [Vertical Stack] */
// Clear gap between the brace bore surface and the arm bore surface.  Raising
// this lengthens the neck and lifts the whole arm ring.
BRIDGE_GAP   = 23;             // AI: 3→23 (rev5: +20 mm = +2 cm overall height)


/* [Lightening Window] */
NECK_WINDOW   = true;         // teardrop through-cut in the neck, flared toward the brace
NECK_WIN_RB   = 5;            // lower lobe radius (toward 26 mm brace tube) — wide end
NECK_WIN_RT   = 3.5;          // upper lobe radius (toward 22 mm arm tube) — narrow end
NECK_WIN_SEP  = 3;            // vertical gap between the two lobe centres


/* [Rounding] */
CORNER_R     = 2;
EAR_FILLET   = 2;             // organic flare where each ear root blends into its tube


/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
BRACE_BORE   = BRACE_OD + BRACE_CLR;            // 26.4
BRACE_OUTER  = BRACE_BORE + 2 * BRACE_WALL;     // 33.4
ARM_BORE     = ARM_OD + ARM_CLR;                 // 20.4
ARM_OUTER    = ARM_BORE + 2 * ARM_WALL;          // 27.4

// Ring centre sits above sleeve with BRIDGE_GAP between bore surfaces
RING_CENTER_Z = BRACE_BORE/2 + ARM_BORE/2 + BRIDGE_GAP;  // 13.2+10.2+23 = 46.4

// Lightening-window centre: midway between brace-sleeve top and arm-ring bottom
NECK_WIN_Z     = (BRACE_OUTER/2 + (RING_CENTER_Z - ARM_OUTER/2)) / 2;  // ~24.7
NECK_WIN_DEPTH = 50;   // Y through-cut length (generous; exits both neck faces)

// ---- Lower ear pad positions (2 ear pads along sleeve, at X = ±offset) ----
BOT_EAR_X    = [-(BRACE_GRIP/2 - 12),
                  (BRACE_GRIP/2 - 12)];          // X centre of each ear pad: ±12

// ---- Lower ear (−Y protrusion) bore geometry ----
// Outer tip face is the −Y face of the ear at Y = −BOT_EAR_Y/2
BOT_EAR_Y_OUTER = BOT_EAR_Y / 2;               // 9 mm — outer −Y tip-face |Y| coordinate
// Vertical midpoint of lower ear (Z-axis) — bolt Z position
BOT_EAR_MID_Z   = -(BRACE_OUTER/2 + BOT_EAR_H/2); // mid-height of ear drop
// One centred bore per ear pad
LOWER_BORE_DX = [0];

// ---- Upper ear pad positions (2 ear pads along arm) ----
// Pulled in from the sleeve ends so the flared root (+EAR_FILLET, +1 mm margin)
// stays inside the bore length — otherwise the flare caps the arm bore.
RING_EAR_Y   = [-(ARM_GRIP/2 - RING_EAR_W/2 - EAR_FILLET - 1),
                  (ARM_GRIP/2 - RING_EAR_W/2 - EAR_FILLET - 1)];  // ±13.2

// ---- Upper ear (+X protrusion) bore geometry ----
// Outer tip face is the +X face of the ear at X = +RING_EAR_X/2
TOP_EAR_XHI_OUTER = RING_EAR_X / 2;            // 9 mm — outer +X tip-face X coordinate
// Vertical midpoint of upper ear (Z-axis) — bolt Z position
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
            // tapering down to the bolt pad — organic transition.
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
            // tapering up to the bolt pad — organic transition.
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
    rotate([0, 90, 0])
        translate([0, 0, -(BRACE_GRIP/2 + e)])
            cylinder(d = BRACE_BORE, h = BRACE_GRIP + 2*e);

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

    // Lower ear bolt holes — Y-axis.  M3 SHCS head recessed in a counterbore on
    // the −Y outer tip face; shank clears the −Y near lobe; crosses the brace
    // slit; M3 heat-set insert seated in the +Y far lobe (installed from +Y face).
    // One centred bore per ear pad (2 lower ears → 2 bolts).
    for (bx = BOT_EAR_X)
        for (dx = LOWER_BORE_DX) {
            // Head recess (counterbore) on −Y outer face
            translate([bx + dx, -(BOT_EAR_Y/2 + e), BOT_EAR_MID_Z])
                rotate([-90, 0, 0])
                    cylinder(d = HEAD_CBORE_D, h = HEAD_CBORE_DEPTH + e);
            // Bolt shank clearance — full ear depth in Y (near lobe + slit)
            translate([bx + dx, -(BOT_EAR_Y/2 + e), BOT_EAR_MID_Z])
                rotate([-90, 0, 0])
                    cylinder(d = BOLT_CLR_D, h = BOT_EAR_Y + 2*e);
            // Heat-set insert seat — +Y far lobe, slit centre out to +Y face
            translate([bx + dx, 0, BOT_EAR_MID_Z])
                rotate([-90, 0, 0])
                    cylinder(d = INSERT_D, h = BOT_EAR_Y/2 + e);
        }

    // Upper (ring) ear bolt holes — X-axis.  M3 SHCS head recessed in a counter-
    // bore on the +X outer tip face; shank clears the +X near lobe; crosses the
    // arm slit; M3 heat-set insert seated in the −X far lobe (installed from −X).
    // One centred bore per ear pad (2 upper ears → 2 bolts).
    for (by = RING_EAR_Y)
        for (dy = UPPER_BORE_DY) {
            // Head recess (counterbore) on +X outer face
            translate([TOP_EAR_XHI_OUTER + e, by + dy, TOP_EAR_MID_Z])
                rotate([0, -90, 0])
                    cylinder(d = HEAD_CBORE_D, h = HEAD_CBORE_DEPTH + e);
            // Bolt shank clearance — full ear depth in X (near lobe + slit)
            translate([TOP_EAR_XHI_OUTER + e, by + dy, TOP_EAR_MID_Z])
                rotate([0, -90, 0])
                    cylinder(d = BOLT_CLR_D, h = RING_EAR_X + 2*e);
            // Heat-set insert seat — −X far lobe, slit centre out to −X face
            translate([0, by + dy, TOP_EAR_MID_Z])
                rotate([0, -90, 0])
                    cylinder(d = INSERT_D, h = RING_EAR_X/2 + e);
        }

    // Lightening window — teardrop through-cut in the neck, wider toward the
    // brace (26 mm) tube for an organic transition.  Hull of two Y-axis bores:
    // a big lower lobe (RB) and a smaller upper lobe (RT).  Self-bridges across
    // the narrow upper lobe (~2·RT) when printed; no support needed.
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
module brace_arm_t_clamp() {
    difference() {
        body_pos();
        body_neg();
    }
}


// =====================================================================
// ASSEMBLY PREVIEW
// =====================================================================
module assembly() {
    color("#f2a620") brace_arm_t_clamp();

    color("#3a3a3a", 0.4) {
        rotate([0, 90, 0])
            translate([0, 0, -BRACE_GRIP])
                cylinder(d = BRACE_OD, h = 2 * BRACE_GRIP);
        translate([0, -ARM_GRIP - 20, RING_CENTER_Z])
            rotate([-90, 0, 0])
                cylinder(d = ARM_OD, h = 2 * ARM_GRIP + 40);
    }
}


// =====================================================================
if (PART == "clamp")    brace_arm_t_clamp();
else                    assembly();
