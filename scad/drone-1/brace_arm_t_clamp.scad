// =====================================================================
// ARRIS M900  -  Cross-Brace to Sub-Arm T-Clamp  (rev 2)
// =====================================================================
// One-piece T-clamp joining the 26 mm OD cross-brace CF tube (along X)
// to a 22 mm OD magnetometer sub-arm CF tube (along Y).  Both tubes
// horizontal at 90° — the sub-arm passes through a clamping ring that
// sits on top of the main sleeve.
//
// rev 2: Ring rotated 90° (sub-arm now along Y instead of Z).
//        Ring clamp upgraded to two M4 bolt points.
//
// FASTENERS  4× M4 × 25 mm brass socket-head cap screws,
//            brass washers and brass/nylon nuts.
//            Magnetic hygiene — NO STEEL, NO ZINC plating.
//
// PRINT  Bottom ears flat on bed, ring + ears pointing up.  Supports
//        inside both bores (horizontal cylinders).  5 mm brim.
//        PETG 235/80, 0.24 mm layers, 3 perimeters, 40% gyroid.
//
// COORDS  +X along cross-brace, +Y along sub-arm, +Z up.
//         Origin at cross-brace tube centre.
//
// AuPt Industries LLC - rev 2 - 2026-05-26
// =====================================================================


/* [Output] */
PART = "clamp";                 // "clamp" | "assembly"


/* [Cross-Brace Tube (horizontal, along X)] */
BRACE_OD     = 26;             // cross-brace tube outer diameter
BRACE_CLR    = 0.4;            // diametral clearance — bolt torque closes slit
BRACE_GRIP   = 62;             // sleeve length along X
BRACE_WALL   = 5;              // radial wall thickness
BRACE_SLIT_W = 3;              // bottom clamping slit width


/* [Sub-Arm Tube (horizontal, along Y)] */
ARM_OD       = 22;             // sub-arm tube outer diameter
ARM_CLR      = 0.4;            // diametral clearance — bolt torque closes slit
ARM_GRIP     = 40;             // ring grip length along Y
ARM_WALL     = 5;              // radial wall thickness
ARM_SLIT_W   = 3;              // ring clamping slit width


/* [Bottom Clamp Ears (2× along sleeve)] */
BOT_EAR_W    = 14;             // ear width along X
BOT_EAR_H    = 15;             // ear drop below main cylinder
BOT_EAR_Y    = 22;             // ear depth in Y (bolt passes through)


/* [Ring Clamp Ears (2× along ring, +Z side)] */
RING_EAR_X   = 22;             // ear depth in X (bolt passes through)
RING_EAR_W   = 14;             // ear width along Y
RING_EAR_H   = 15;             // ear extension above ring


/* [Fasteners — M4 brass, NO STEEL, NO ZINC] */
BOLT_D       = 4.5;            // M4 clearance hole
CBORE_D      = 8.0;            // M4 socket-head counterbore diameter
CBORE_DEPTH  = 4.0;            // counterbore recess depth


/* [Branding] */
BRAND_TEXT   = "AuPt Industries";
BRAND_FONT   = "Helvetica";
BRAND_SIZE   = 5;              // cap height ~5 mm
BRAND_DEPTH  = 1.0;            // engrave depth


/* [Rounding] */
CORNER_R     = 2;              // edge fillet radius on ends, ring lip, bolt pads


/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
BRACE_BORE   = BRACE_OD + BRACE_CLR;            // 26.4
BRACE_OUTER  = BRACE_BORE + 2 * BRACE_WALL;     // 36.4
ARM_BORE     = ARM_OD + ARM_CLR;                 // 22.4
ARM_OUTER    = ARM_BORE + 2 * ARM_WALL;          // 32.4

// Ring centre sits above the sleeve with 3 mm wall between bores
RING_CENTER_Z = BRACE_BORE/2 + ARM_BORE/2 + 3;  // 27.4

// Bottom ear bolt positions (symmetric along X)
BOT_BOLT_X   = [-(BRACE_GRIP/2 - 12),
                 (BRACE_GRIP/2 - 12)];
BOT_BOLT_Z   = -(BRACE_OUTER/2 + BOT_EAR_H - 5);

// Ring ear bolt positions (symmetric along Y)
RING_BOLT_Y  = [-(ARM_GRIP/2 - 8),
                 (ARM_GRIP/2 - 8)];
RING_BOLT_Z  = RING_CENTER_Z + ARM_OUTER/2 + 5;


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
    // Main sleeve — cylinder along X, bullnosed at both ends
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

    // Ring — cylinder along Y, bullnosed at both ends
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

    // Junction fillet — hull bridging sleeve top to ring bottom
    hull() {
        rotate([0, 90, 0])
            translate([0, 0, -ARM_OUTER/2])
                cylinder(d = BRACE_OUTER, h = ARM_OUTER);
        translate([0, 0, RING_CENTER_Z])
            rotate([-90, 0, 0])
                translate([0, 0, -ARM_OUTER/2])
                    cylinder(d = ARM_OUTER, h = ARM_OUTER);
    }

    // Bottom clamp ears (2×, straddling the bottom slit)
    for (bx = BOT_BOLT_X) {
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
    }

    // Ring clamp ears (2×, straddling the top slit)
    for (by = RING_BOLT_Y) {
        hull() {
            // Upper half of ring at this Y position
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
            // Top bolt pad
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
    // Cross-brace bore — full through along X
    rotate([0, 90, 0])
        translate([0, 0, -(BRACE_GRIP/2 + e)])
            cylinder(d = BRACE_BORE, h = BRACE_GRIP + 2*e);

    // Sub-arm bore — full through along Y
    translate([0, 0, RING_CENTER_Z])
        rotate([-90, 0, 0])
            translate([0, 0, -(ARM_GRIP/2 + e)])
                cylinder(d = ARM_BORE, h = ARM_GRIP + 2*e);

    // Bottom slit — opens main sleeve at −Z for clamping
    translate([-(BRACE_GRIP/2 + e), -BRACE_SLIT_W/2,
               -(BRACE_OUTER/2 + BOT_EAR_H + e)])
        cube([BRACE_GRIP + 2*e, BRACE_SLIT_W,
              BRACE_OUTER/2 + BOT_EAR_H + 2*e]);

    // Ring slit — opens ring at +Z for clamping
    translate([-ARM_SLIT_W/2, -(ARM_GRIP/2 + e),
               RING_CENTER_Z])
        cube([ARM_SLIT_W, ARM_GRIP + 2*e,
              ARM_OUTER/2 + RING_EAR_H + e]);

    // --- Bottom bolt holes (2×, Y-direction through ears) ---
    for (bx = BOT_BOLT_X) {
        translate([bx, -(BOT_EAR_Y/2 + e), BOT_BOLT_Z])
            rotate([-90, 0, 0])
                cylinder(d = BOLT_D, h = BOT_EAR_Y + 2*e);
        translate([bx, -(BOT_EAR_Y/2 + e), BOT_BOLT_Z])
            rotate([-90, 0, 0])
                cylinder(d = CBORE_D, h = CBORE_DEPTH + e);
        translate([bx, (BOT_EAR_Y/2 + e), BOT_BOLT_Z])
            rotate([90, 0, 0])
                cylinder(d = CBORE_D, h = CBORE_DEPTH + e);
    }

    // --- Ring bolt holes (2×, X-direction through ears) ---
    for (by = RING_BOLT_Y) {
        translate([-(RING_EAR_X/2 + e), by, RING_BOLT_Z])
            rotate([0, 90, 0])
                cylinder(d = BOLT_D, h = RING_EAR_X + 2*e);
        translate([-(RING_EAR_X/2 + e), by, RING_BOLT_Z])
            rotate([0, 90, 0])
                cylinder(d = CBORE_D, h = CBORE_DEPTH + e);
        translate([(RING_EAR_X/2 + e), by, RING_BOLT_Z])
            rotate([0, -90, 0])
                cylinder(d = CBORE_D, h = CBORE_DEPTH + e);
    }

    // Branding engrave — +Y face of main sleeve
    translate([0, BRACE_OUTER/2 + e, 0])
        rotate([-90, 0, 0])
            translate([0, 0, -(BRAND_DEPTH + e)])
                linear_extrude(height = BRAND_DEPTH + e)
                    mirror([1, 0, 0])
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
// ASSEMBLY PREVIEW  (clamp + translucent mock tubes)
// =====================================================================
module assembly() {
    color("#f2a620") brace_arm_t_clamp();

    color("#3a3a3a", 0.4) {
        // Mock cross-brace tube (along X)
        rotate([0, 90, 0])
            translate([0, 0, -BRACE_GRIP])
                cylinder(d = BRACE_OD, h = 2 * BRACE_GRIP);

        // Mock sub-arm tube (along Y)
        translate([0, -ARM_GRIP - 20, RING_CENTER_Z])
            rotate([-90, 0, 0])
                cylinder(d = ARM_OD, h = 2 * ARM_GRIP + 40);
    }
}


// =====================================================================
if (PART == "clamp")    brace_arm_t_clamp();
else                    assembly();
