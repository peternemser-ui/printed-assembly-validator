// =====================================================================
// ARRIS M900  -  90° Tube T-Clamp  (rev 8)
// =====================================================================
// Two-piece clamshell that captures two 20 mm OD round CF tubes at 90°:
// the cross-brace passes through along X, the magnetometer sub-arm
// butts up along Z (does not cross the centreline).  Both halves are IDENTICAL — print 2× per
// clamp.  The second half is mirrored across the seam plane (Y = 0) to
// mate.  Body follows tube contours: intersecting cylinders with a hull
// fillet at the junction, flanged bolt ears at the seam.
//
// rev 2: COMPLETE REDESIGN.  Body now follows tube contours (intersecting
//        cylinders + hull fillet + flanged bolt ears) for a minimal
//        aerospace look.  Replaces the rectangular block + set screws of
//        rev 1.
// rev 3: Hull gussets fuse bottom bolt ears into through-tube body —
//        eliminates floating-ear gap caused by tangent-only contact.
// rev 4: Clip gussets to ear Y-extent so bolt holes fully penetrate.
//        BRANCH_H 30 → 50 for sub-arm butt joint (more grip above brace).
// rev 5: Second pair of side ears near branch top (Z = 40) for better
//        clamping over the longer butt-joint grip.  6 bolts total.
// rev 6: Hull gussets fuse all four side ears into branch tube body.
// rev 7: Rounded bolt ears (EAR_R = 3), chamfered tube ends.
// rev 8: Remove upper side ears; slide remaining side ears to branch
//        centre (Z = BRANCH_H/2).  Back to 4 bolts total.
//
// FASTENERS  4× M4 × 25 mm brass socket-head cap screws per clamp,
//            with brass washers and brass/nylon nuts.
//            Magnetic hygiene — NO STEEL, NO ZINC plating.
//
// PRINT  Seam face (Y = 0, the flat face) on the bed.  Both tube grooves
//        open upward — no overhangs, no supports.  5 mm brim.
//        PETG 235/80, 0.24 mm layers, 4 perimeters, 40 % gyroid.
//        Structural part — perimeters and infill bumped above house default.
//
// COORDS  +X along cross-brace, +Y out through seam, +Z up (sub-arm).
//         Origin where both tube axes cross.
//
// AuPt Industries LLC - rev 8 - 2026-05-26
// =====================================================================


/* [Output] */
PART = "half";                  // "half" | "assembly"


/* [Tubes — 20 mm OD round CF] */
TUBE_OD      = 22;              // outer diameter of both CF tubes
BORE_CLR     = 0.4;             // diametral clearance (bolt torque closes seam)


/* [Geometry] */
GRIP_X       = 50;              // through-tube total grip length along X
BRANCH_H     = 50;              // branch tube height above Z = 0 (lengthened for butt joint)
WALL         = 5;               // radial wall thickness around each bore
FILLET_W     = 14;              // junction hull fillet axial width
CHAMFER      = 1.5;             // edge chamfer depth on tube ends


/* [Bolt ears — M4 brass, no steel / no zinc] */
EAR_W        = 14;              // ear width along tube axis
EAR_H        = 10;              // ear radial height from body surface
EAR_Y        = 24;              // ear depth in Y (spans seam plane)
EAR_R        = 3;               // ear corner rounding radius


/* [Fasteners — M4 brass socket-head cap screws] */
BOLT_D       = 4.5;             // M4 clearance bore
CBORE_D      = 8.0;             // M4 brass socket head OD + slop
CBORE_DEPTH  = 4.0;             // counterbore depth on each ear face


/* [Branding] */
BRAND_TEXT   = "AuPt Industries";
BRAND_FONT   = "Helvetica";
BRAND_SIZE   = 3;               // ~3 mm cap height — fits on ear underside
BRAND_DEPTH  = 1.0;             // engrave depth


/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
BORE    = TUBE_OD + BORE_CLR;   // 20.4 — bore diameter for both tubes
OUTER_D = BORE + 2 * WALL;      // 30.4 — outer diameter of each cylinder body

// Bottom ear positions [X, Z] — ears extend downward below the through-tube.
// Each ear centre sits at Z = -(OUTER_D/2 + EAR_H/2), inset 10 mm from X ends.
BOTTOM_EAR_POSITIONS = [
    [-(GRIP_X/2 - 10), -(OUTER_D/2 + EAR_H/2)],   // left
    [ (GRIP_X/2 - 10), -(OUTER_D/2 + EAR_H/2)],   // right
];

// Side ear positions [X, Z] — ears extend ±X off the branch tube.
SIDE_EAR_Z         = BRANCH_H * 0.65; // 32.5 mm — 65 % up the branch body
SIDE_EAR_POSITIONS = [
    [-(OUTER_D/2 + EAR_H/2), SIDE_EAR_Z],   // left
    [ (OUTER_D/2 + EAR_H/2), SIDE_EAR_Z],   // right
];

ALL_EAR_POS = concat(BOTTOM_EAR_POSITIONS, SIDE_EAR_POSITIONS);


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

module rounded_ear(w, h, y, r) {
    hull()
        for (sx = [-1, 1]) for (sz = [-1, 1])
            translate([sx*(w/2 - r), 0, sz*(h/2 - r)])
                rotate([90, 0, 0])
                    translate([0, 0, -y/2])
                        cylinder(r = r, h = y);
}


// =====================================================================
// BOLT EARS
// =====================================================================
module bolt_ears() {
    // Bottom ears: EAR_W along X, EAR_H along Z
    for (ep = BOTTOM_EAR_POSITIONS)
        translate([ep[0], 0, ep[1]])
            rounded_ear(EAR_W, EAR_H, EAR_Y, EAR_R);

    // Side ears: EAR_H along X (radial outreach), EAR_W along Z
    for (ep = SIDE_EAR_POSITIONS)
        translate([ep[0], 0, ep[1]])
            rounded_ear(EAR_H, EAR_W, EAR_Y, EAR_R);
}


// =====================================================================
// FULL BODY  (symmetric, both halves — sliced by half() below)
// =====================================================================
module full_body() {
    difference() {
        union() {
            // Through-tube outer shell — chamfered ends
            rotate([0, 90, 0])
                translate([0, 0, -GRIP_X/2]) {
                    cylinder(d1 = OUTER_D - 2*CHAMFER, d2 = OUTER_D, h = CHAMFER);
                    translate([0, 0, CHAMFER - e])
                        cylinder(d = OUTER_D, h = GRIP_X - 2*CHAMFER + 2*e);
                    translate([0, 0, GRIP_X - CHAMFER])
                        cylinder(d1 = OUTER_D, d2 = OUTER_D - 2*CHAMFER, h = CHAMFER);
                }

            // Branch tube outer shell — chamfered tip
            cylinder(d = OUTER_D, h = BRANCH_H - CHAMFER);
            translate([0, 0, BRANCH_H - CHAMFER])
                cylinder(d1 = OUTER_D, d2 = OUTER_D - 2*CHAMFER, h = CHAMFER);

            // Smooth fillet hull bridging the two cylinder axes at junction
            hull() {
                rotate([0, 90, 0])
                    cylinder(d = OUTER_D, h = FILLET_W, center = true);
                cylinder(d = OUTER_D, h = FILLET_W);
            }

            // Four bolt ears at the seam flanges
            bolt_ears();

            // Bottom-ear gussets — hull each ear with a through-tube
            // slice, clipped to ear Y-extent so bolt holes penetrate.
            for (ep = BOTTOM_EAR_POSITIONS)
                intersection() {
                    hull() {
                        rotate([0, 90, 0])
                            translate([0, 0, ep[0] - EAR_W/2])
                                cylinder(d = OUTER_D, h = EAR_W);
                        translate([ep[0], 0, ep[1]])
                            rounded_ear(EAR_W, EAR_H, EAR_Y, EAR_R);
                    }
                    cube([400, EAR_Y, 400], center = true);
                }

            // Side-ear gussets — hull each side ear with a branch-tube
            // slice, clipped to ear Y-extent so bolt holes penetrate.
            for (ep = SIDE_EAR_POSITIONS)
                intersection() {
                    hull() {
                        translate([0, 0, ep[1] - EAR_W/2])
                            cylinder(d = OUTER_D, h = EAR_W);
                        translate([ep[0], 0, ep[1]])
                            rounded_ear(EAR_H, EAR_W, EAR_Y, EAR_R);
                    }
                    cube([400, EAR_Y, 400], center = true);
                }
        }

        // Through-bore along X (cross-brace tube)
        rotate([0, 90, 0])
            translate([0, 0, -(GRIP_X/2 + e)])
                cylinder(d = BORE, h = GRIP_X + 2*e);

        // Branch bore along Z — starts below through-tube so the shared
        // cavity is fully open; extends to top of branch body.
        translate([0, 0, -(OUTER_D/2 + e)])
            cylinder(d = BORE, h = BRANCH_H + OUTER_D/2 + 2*e);

        // Bolt through-holes (Y direction) through all four ears
        for (ep = ALL_EAR_POS) {
            translate([ep[0], -(EAR_Y/2 + e), ep[1]])
                rotate([-90, 0, 0])
                    cylinder(d = BOLT_D, h = EAR_Y + 2*e);
            // Counterbore on -Y face (outer face of each half)
            translate([ep[0], -(EAR_Y/2 + e), ep[1]])
                rotate([-90, 0, 0])
                    cylinder(d = CBORE_D, h = CBORE_DEPTH + e);
            // Counterbore on +Y face (seam face — for nut/washer access)
            translate([ep[0], EAR_Y/2 + e, ep[1]])
                rotate([90, 0, 0])
                    cylinder(d = CBORE_D, h = CBORE_DEPTH + e);
        }
    }
}


// =====================================================================
// HALF  (print 2× identical — second half mirrors Y to mate)
// =====================================================================
module half() {
    difference() {
        // Intersect full body with the Y ≤ 0 half-space
        intersection() {
            full_body();
            translate([-200, -200, -200])
                cube([400, 200, 400]);
        }

        // "AuPt Industries" engraved into the bottom face of the left bottom
        // ear.  Bottom face is at Z = -(OUTER_D/2 + EAR_H).
        // Mirror X so text reads correctly when viewed from below.
        translate([BOTTOM_EAR_POSITIONS[0][0], 0,
                   -(OUTER_D/2 + EAR_H) - e])
            linear_extrude(height = BRAND_DEPTH + e)
                mirror([1, 0, 0])
                    text(BRAND_TEXT, size = BRAND_SIZE, font = BRAND_FONT,
                         halign = "center", valign = "center");
    }
}


// =====================================================================
// ASSEMBLY PREVIEW  (both halves + translucent mock tubes)
// =====================================================================
module assembly() {
    // First half (Y ≤ 0)
    color("#f2a620") half();
    // Second half: mirror the Y ≤ 0 half across Y = 0 to produce Y ≥ 0 mate
    color("#c98512") mirror([0, 1, 0]) half();

    // Mock cross-brace tube (along X, translucent dark grey)
    color("#3a3a3a", 0.4)
        rotate([0, 90, 0])
            translate([0, 0, -GRIP_X])
                cylinder(d = TUBE_OD, h = 2*GRIP_X);

    // Mock sub-arm tube (along Z, translucent dark grey)
    color("#3a3a3a", 0.4)
        translate([0, 0, -(OUTER_D/2 + 10)])
            cylinder(d = TUBE_OD, h = BRANCH_H + OUTER_D + 20);
}


// =====================================================================
if (PART == "half")     half();
else                    assembly();
