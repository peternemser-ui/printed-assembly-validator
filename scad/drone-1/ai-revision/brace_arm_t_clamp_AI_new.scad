// =====================================================================
// ARRIS M900  -  Cross-Brace to Sub-Arm T-Clamp  (rev 5-M3)
// =====================================================================
// M3x10 threaded insert version with optimized bore holes.
// One-piece T-clamp joining the 26 mm OD cross-brace CF tube (along X)
// to a 22 mm OD magnetometer sub-arm CF tube (along Y).  Both tubes
// horizontal at 90°.
//
// rev 5-M3: bore holes sized for M3x10 threaded inserts.
//   Lower ears (−Y protrusion): two Y-axis bores enter from the −Y outer
//   tip face, centred vertically in the ear, offset ±LOWER_TIP_HOLE_OFFSET
//   in X.  Counterbore 5.5×3.5 mm sunk from −Y face for insert body;
//   through-hole 4.5 mm passes full ear depth in Y crossing the brace slit.
//   Upper ears (+X protrusion): two X-axis bores enter from the +X outer
//   tip face, centred vertically in the ear, offset ±UPPER_TIP_HOLE_OFFSET
//   in Y.  Counterbore 5.5×3.5 mm sunk from +X face for insert body;
//   through-hole 4.5 mm passes full ear depth in X crossing the arm slit.
//   Derived constants BOT_EAR_Y_OUTER and TOP_EAR_XHI_OUTER name the
//   respective tip-face coordinates for clarity.
//
// FASTENERS  8× M3 × 10 mm threaded inserts (brass preferred), M3 socket
//            head cap screws (stainless steel, ~6-8 mm length).
//            Inserts seated flush in counterbore on outer tip face.
//            Magnetic hygiene — NO STEEL inserts, NO ZINC plating.
//
// PRINT  Bottom ears flat on bed, ring + ears pointing up.  Supports
//        inside both bores.  5 mm brim.
//        PETG 235/80, 0.24 mm layers, 3 perimeters, 40% gyroid.
//
// COORDS  +X along cross-brace, +Y along sub-arm, +Z up.
//         Origin at cross-brace tube centre.
//
// Peter Freedman / AuPt Industries - rev 5-M3 - 2026-06-15
// =====================================================================


/* [Output] */
PART = "clamp";                 // "clamp" | "assembly"


/* [Cross-Brace Tube (along X)] */
BRACE_OD     = 26;             // DO NOT CHANGE
BRACE_CLR    = 0.4;
BRACE_GRIP   = 48;
BRACE_WALL   = 3.5;
BRACE_SLIT_W = 2.5;


/* [Sub-Arm Tube (along Y)] */
ARM_OD       = 22;             // DO NOT CHANGE
ARM_CLR      = 0.4;
ARM_GRIP     = 32;
ARM_WALL     = 3.5;
ARM_SLIT_W   = 2.5;


/* [Bottom Clamp Ears] */
BOT_EAR_W    = 16;             // increased from 12 for bore hole padding
BOT_EAR_H    = 16;             // increased from 12 for bore hole padding
BOT_EAR_Y    = 22;             // increased from 18 for bore hole padding


/* [Ring Clamp Ears] */
RING_EAR_X   = 22;             // increased from 18 for bore hole padding
RING_EAR_W   = 16;             // increased from 12 for bore hole padding
RING_EAR_H   = 16;             // increased from 12 for bore hole padding


/* [Fasteners — M3x10 brass threaded inserts + M3 socket head screws, NO STEEL inserts] */
// Lower ears: bolts enter −Y outer tip face, run along Y through both lobes,
// pull lobes together to close the brace slit.
// Upper ears: bolts enter +X outer tip face, run along X through both lobes,
// pull lobes together to close the arm slit.
// Counterbore seats the threaded insert flush on the entry face.
BOLT_D       = 3.4;             // M3 clearance hole diameter
INSERT_BORE  = 4.5;             // M3 insert outer diameter (typical brass insert)
CBORE_D      = 5.5;             // M3 insert counterbore diameter (0.5mm clearance)
CBORE_DEPTH  = 3.5;             // counterbore depth for M3x10 insert body
// X-offset of the two lower-ear bores from slit centreline (X=0)
LOWER_TIP_HOLE_OFFSET = 3;      // ±3 mm — verify ear wall ≥ 2 mm after cutting
// Y-offset of the two upper-ear bores from slit centreline (Y=0)
UPPER_TIP_HOLE_OFFSET = 3;      // ±3 mm — verify ear wall ≥ 2 mm after cutting


/* [Branding] */
BRAND_TEXT   = "AuPt Industries";
BRAND_FONT   = "Helvetica";
BRAND_SIZE   = 3.3;            // reduced 33% from 5
BRAND_DEPTH  = 1.0;


/* [Rounding] */
CORNER_R     = 4;              // increased from 2 for organic blended edges


/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
BRACE_BORE   = BRACE_OD + BRACE_CLR;            // 26.4
BRACE_OUTER  = BRACE_BORE + 2 * BRACE_WALL;     // 33.4
ARM_BORE     = ARM_OD + ARM_CLR;                 // 22.4
ARM_OUTER    = ARM_BORE + 2 * ARM_WALL;          // 29.4

// Ring centre sits above sleeve with 3 mm bridge between bore surfaces
RING_CENTER_Z = BRACE_BORE/2 + ARM_BORE/2 + 3;  // 27.4

// ---- Lower ear pad positions (2 ear pads along sleeve, at X = ±offset) ----
BOT_EAR_X    = [-(BRACE_GRIP/2 - 12),
                  (BRACE_GRIP/2 - 12)];          // X centre of each ear pad: ±12

// ---- Lower ear (−Y protrusion) bore geometry ----
// Outer tip face is the −Y face of the ear at Y = −BOT_EAR_Y/2
BOT_EAR_Y_OUTER = BOT_EAR_Y / 2;               // 9 mm — outer −Y tip-face |Y| coordinate
// Vertical midpoint of lower ear (Z-axis) — bolt Z position
BOT_EAR_MID_Z   = -(BRACE_OUTER/2 + BOT_EAR_H/2); // mid-height of ear drop
// Within each ear pad: two bore centres offset ±LOWER_TIP_HOLE_OFFSET in X from pad centre
LOWER_BORE_DX = [-LOWER_TIP_HOLE_OFFSET,
                   LOWER_TIP_HOLE_OFFSET];

// ---- Upper ear pad positions (2 ear pads along arm, at Y = ±offset) ----
RING_EAR_Y   = [-(ARM_GRIP/2 - 8),
                  (ARM_GRIP/2 - 8)];             // Y centre of each ear pad: ±8

// ---- Upper ear (+X protrusion) bore geometry ----
// Outer tip face is the +X face of the ear at X = +RING_EAR_X/2
TOP_EAR_XHI_OUTER = RING_EAR_X / 2;            // 9 mm — outer +X tip-face X coordinate
// Vertical midpoint of upper ear (Z-axis) — bolt Z position
TOP_EAR_MID_Z     = RING_CENTER_Z + ARM_OUTER/2 + RING_EAR_H/2; // mid-height of ear rise
// Within each ear pad: two bore centres offset ±UPPER_TIP_HOLE_OFFSET in Y from pad centre
UPPER_BORE_DY = [-UPPER_TIP_HOLE_OFFSET,
                   UPPER_TIP_HOLE_OFFSET];


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

// Blend/fillet between ear and body for organic appearance
module ear_blend_lower(bx, blend_r) {
    hull() {
        rotate([0, 90, 0])
            translate([0, 0, bx - BOT_EAR_W/2 - e])
                cylinder(d = BRACE_OUTER, h = BOT_EAR_W + 2*e);
        translate([bx, -BOT_EAR_Y/2 + blend_r, -(BRACE_OUTER/2)])
            sphere(r = blend_r);
    }
}

module ear_blend_upper(by, blend_r) {
    hull() {
        translate([0, 0, RING_CENTER_Z])
            rotate([-90, 0, 0])
                translate([0, 0, by - RING_EAR_W/2 - e])
                    cylinder(d = ARM_OUTER, h = RING_EAR_W + 2*e);
        translate([RING_EAR_X/2 - blend_r, by, RING_CENTER_Z + ARM_OUTER/2])
            sphere(r = blend_r);
    }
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
            intersection() {
                rotate([0, 90, 0])
                    translate([0, 0, bx - BOT_EAR_W/2])
                        cylinder(d = BRACE_OUTER, h = BOT_EAR_W);
                translate([bx - BOT_EAR_W/2 - e, -BOT_EAR_Y/2,
                           -BRACE_OUTER/2])
                    cube([BOT_EAR_W + 2*e, BOT_EAR_Y,
                          BRACE_OUTER/2 + e]);
            }
            translate([bx, 0, -(BRACE_OUTER/2 + BOT_EAR_H)])
                rrect(BOT_EAR_W, BOT_EAR_Y, e, CORNER_R);
        }
        // Blend transition from body to ear
        ear_blend_lower(bx, CORNER_R);
    }

    for (by = RING_EAR_Y) {
        hull() {
            intersection() {
                translate([0, 0, RING_CENTER_Z])
                    rotate([-90, 0, 0])
                        translate([0, 0, by - RING_EAR_W/2])
                            cylinder(d = ARM_OUTER, h = RING_EAR_W);
                translate([-RING_EAR_X/2, by - RING_EAR_W/2 - e,
                           RING_CENTER_Z])
                    cube([RING_EAR_X, RING_EAR_W + 2*e,
                          ARM_OUTER/2 + e]);
            }
            translate([0, by,
                       RING_CENTER_Z + ARM_OUTER/2 + RING_EAR_H])
                rrect(RING_EAR_X, RING_EAR_W, e, CORNER_R);
        }
        // Blend transition from body to ear
        ear_blend_upper(by, CORNER_R);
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

    // Lower ear bolt holes — Y-axis, entering from the −Y outer tip face.
    // Two bores per ear pad (4 bores total), offset ±LOWER_TIP_HOLE_OFFSET
    // in X from each pad centre, straddling the brace slit (Y=0 plane).
    // Counterbore 5.5×3.5 mm on −Y face for M3 insert; through-hole 3.4 mm full ear depth.
    for (bx = BOT_EAR_X)
        for (dx = LOWER_BORE_DX) {
            // Counterbore on −Y outer tip face (M3 insert seat)
            translate([bx + dx, -(BOT_EAR_Y_OUTER + e), BOT_EAR_MID_Z])
                rotate([-90, 0, 0])
                    cylinder(d = CBORE_D, h = CBORE_DEPTH + e);
            // Through-hole full ear depth in Y (crosses brace slit)
            translate([bx + dx, -(BOT_EAR_Y_OUTER + e), BOT_EAR_MID_Z])
                rotate([-90, 0, 0])
                    cylinder(d = BOLT_D, h = BOT_EAR_Y + 2*e);
        }

    // Upper (ring) ear bolt holes — X-axis, entering from the +X outer tip face.
    // Two bores per ear pad (4 bores total), offset ±UPPER_TIP_HOLE_OFFSET
    // in Y from each pad centre, straddling the arm slit (X=0 plane).
    // Counterbore 5.5×3.5 mm on +X face for M3 insert; through-hole 3.4 mm full ear depth.
    for (by = RING_EAR_Y)
        for (dy = UPPER_BORE_DY) {
            // Counterbore on +X outer tip face (M3 insert seat)
            translate([TOP_EAR_XHI_OUTER + e, by + dy, TOP_EAR_MID_Z])
                rotate([0, -90, 0])
                    cylinder(d = CBORE_D, h = CBORE_DEPTH + e);
            // Through-hole full ear depth in X (crosses arm slit)
            translate([TOP_EAR_XHI_OUTER + e, by + dy, TOP_EAR_MID_Z])
                rotate([0, -90, 0])
                    cylinder(d = BOLT_D, h = RING_EAR_X + 2*e);
        }

    translate([0, BRACE_OUTER/2 + e, 0])
        rotate([-90, 0, 0])
            translate([0, 0, -(BRAND_DEPTH + e)])
                linear_extrude(height = BRAND_DEPTH + e)
                    rotate([0, 0, 180])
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
