// =====================================================================
// ARRIS M900  -  70° Strut-to-Brace Tube Clamp  (rev 4)
// =====================================================================
// Two-piece clamshell that captures two 20 mm OD round CF tubes at 70°:
// one horizontal cross-brace (along X) and one angled landing strut.
// Both halves are IDENTICAL — print 2× per clamp.  The second half is
// mirrored across the seam plane to mate.  Need TWO clamps (one per
// landing strut), so print 4× total.
//
// rev 3: Organic/aerospace refinements.  Strut base widens into a fillet
//        taper at the junction.  Tube ends chamfered.  Bolt ears rounded.
//        Hull fillet blends the wider taper into the horizontal tube.
// rev 4: Hull gussets fuse strut bolt ears into tube body — eliminates
//        floating-ear gap caused by ears being merely tangent to cylinder.
//
// FASTENERS  4× M4 × 25 mm brass socket-head cap screws per clamp,
//            with brass washers and brass/nylon nuts.
//            Magnetic hygiene — NO STEEL, NO ZINC plating.
//
// PRINT  Seam face (the flat Y=0 face) on the bed.  Both tube grooves
//        open upward — no overhangs, no supports.  5 mm brim.
//        PETG 235/80, 0.24 mm layers, 4 perimeters, 40 % gyroid.
//
// COORDS  +X along cross-brace, +Y out through seam, +Z up.
//         Origin at tube-axis intersection.
//
// AuPt Industries LLC - rev 4 - 2026-05-26
// =====================================================================


/* [Output] */
PART = "half";              // "half" | "assembly"


/* [Tubes — 20 mm OD round CF] */
TUBE_OD  = 20;              // tube outer diameter (mm)
BORE_CLR = 0.4;             // diametral clearance — bolt torque closes seam


/* [Geometry] */
STRUT_ANGLE = 70;           // strut-to-brace angle, measured from horizontal (degrees)
H_GRIP      = 42;           // horizontal tube grip length, centred on origin
A_GRIP      = 30;           // strut tube grip length from junction outward
WALL        = 5;            // radial wall thickness around tube bores
FILLET_W    = 30;           // axial width of junction hull fillet
FILLET_R    = 6;            // junction taper: strut base widens by this amount per side
CHAMFER     = 1.5;          // edge chamfer depth on tube ends


/* [Bolt ears — flanged tabs at split seam] */
EAR_W   = 14;               // ear width along the tube axis direction (mm)
EAR_H   = 10;               // ear radial height, extending from body surface outward (mm)
EAR_Y   = 24;               // ear total depth in Y — bolt passes through this dimension
EAR_R   = 3;                // ear corner rounding radius


/* [Fasteners — M4 brass socket head, non-ferrous only] */
BOLT_D      = 4.5;          // M4 clearance bore
CBORE_D     = 8.0;          // M4 brass socket head counterbore diameter
CBORE_DEPTH = 4.0;          // counterbore recess depth per face


/* [Branding] */
BRAND_TEXT  = "AuPt Industries";
BRAND_FONT  = "Helvetica";
BRAND_SIZE  = 3;            // cap height (mm) — kept small to fit ear face
BRAND_DEPTH = 1.0;


/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
BORE    = TUBE_OD + BORE_CLR;          // 20.4
OUTER_D = BORE + 2 * WALL;            // 30.4
TAPER_D = OUTER_D + 2 * FILLET_R;     // 42.4 — strut base diameter at junction
TAPER_L = FILLET_R * 2.5;             // 15 — length of the taper cone


// Bottom ear [X, Z] world positions
BOTTOM_EARS = [
    [-(H_GRIP/2 - 10), -(OUTER_D/2 + EAR_H/2)],
    [ (H_GRIP/2 - 10), -(OUTER_D/2 + EAR_H/2)],
];

// Strut ear world [X, Z] positions
function strut_ear_pos(t_frac) =
    let(
        a    = 90 - STRUT_ANGLE,
        lx   = -(OUTER_D/2 + EAR_H/2),
        lz   = A_GRIP * t_frac
    )
    [ lx * cos(a) + lz * sin(a),
     -lx * sin(a) + lz * cos(a) ];

STRUT_EARS = [
    strut_ear_pos(0.35),
    strut_ear_pos(0.75),
];

ALL_EARS = concat(BOTTOM_EARS, STRUT_EARS);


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
// BOLT EARS  (rounded flanged tabs at Y = 0 split plane)
// =====================================================================
module bolt_ears() {
    // Bottom ears
    for (ep = BOTTOM_EARS)
        translate([ep[0], 0, ep[1]])
            rounded_ear(EAR_W, EAR_H, EAR_Y, EAR_R);

    // Strut ears (in strut local frame, outboard side)
    for (t_frac = [0.35, 0.75])
        rotate([0, 90 - STRUT_ANGLE, 0])
            translate([-(OUTER_D/2 + EAR_H/2), 0, A_GRIP * t_frac])
                rounded_ear(EAR_H, EAR_W, EAR_Y, EAR_R);
}


// =====================================================================
// CLAMP BODY
// =====================================================================
module clamp_body() {
    union() {
        // Horizontal tube — chamfered ends
        rotate([0, 90, 0])
            translate([0, 0, -H_GRIP/2]) {
                cylinder(d1 = OUTER_D - 2*CHAMFER, d2 = OUTER_D, h = CHAMFER);
                translate([0, 0, CHAMFER - e])
                    cylinder(d = OUTER_D, h = H_GRIP - 2*CHAMFER + 2*e);
                translate([0, 0, H_GRIP - CHAMFER])
                    cylinder(d1 = OUTER_D, d2 = OUTER_D - 2*CHAMFER, h = CHAMFER);
            }

        // Strut tube — fillet taper at base, chamfered tip
        rotate([0, 90 - STRUT_ANGLE, 0]) {
            cylinder(d1 = TAPER_D, d2 = OUTER_D, h = TAPER_L);
            translate([0, 0, TAPER_L - e])
                cylinder(d = OUTER_D, h = A_GRIP - TAPER_L - CHAMFER + 2*e);
            translate([0, 0, A_GRIP - CHAMFER])
                cylinder(d1 = OUTER_D, d2 = OUTER_D - 2*CHAMFER, h = CHAMFER);
        }

        // Junction fillet — hull blends the wider taper base into the
        // horizontal tube, creating a smooth organic transition.
        hull() {
            rotate([0, 90, 0])
                translate([0, 0, -FILLET_W/2])
                    cylinder(d = OUTER_D, h = FILLET_W);
            rotate([0, 90 - STRUT_ANGLE, 0])
                cylinder(d = TAPER_D, h = e);
        }

        // Rounded bolt ears
        bolt_ears();

        // Strut-ear gussets — hull each ear with a tube slice so
        // the ears merge solidly into the strut body.
        for (t_frac = [0.35, 0.75])
            rotate([0, 90 - STRUT_ANGLE, 0])
                hull() {
                    translate([0, 0, A_GRIP * t_frac - EAR_W/2])
                        cylinder(d = OUTER_D, h = EAR_W);
                    translate([-(OUTER_D/2 + EAR_H/2), 0, A_GRIP * t_frac])
                        rounded_ear(EAR_H, EAR_W, EAR_Y, EAR_R);
                }
    }
}


// =====================================================================
// FULL BODY WITH BORES
// =====================================================================
module full_body() {
    difference() {
        clamp_body();

        // Horizontal bore along X
        rotate([0, 90, 0])
            translate([0, 0, -(H_GRIP/2 + e)])
                cylinder(d = BORE, h = H_GRIP + 2*e);

        // Strut bore — starts at origin, shared cavity forms where
        // this bore intersects the horizontal bore.
        rotate([0, 90 - STRUT_ANGLE, 0])
            translate([0, 0, -e])
                cylinder(d = BORE, h = A_GRIP + 2*e);

        // Bolt through-holes and counterbores
        for (ep = ALL_EARS) {
            translate([ep[0], -(EAR_Y/2 + e), ep[1]])
                rotate([-90, 0, 0])
                    cylinder(d = BOLT_D, h = EAR_Y + 2*e);
            translate([ep[0], -(EAR_Y/2 + e), ep[1]])
                rotate([-90, 0, 0])
                    cylinder(d = CBORE_D, h = CBORE_DEPTH + e);
            translate([ep[0], EAR_Y/2 + e, ep[1]])
                rotate([90, 0, 0])
                    cylinder(d = CBORE_D, h = CBORE_DEPTH + e);
        }
    }
}


// =====================================================================
// HALF
// =====================================================================
module half() {
    difference() {
        intersection() {
            full_body();
            translate([-200, -200, -200])
                cube([400, 200, 400]);
        }
        // Branding on the flat bottom face of the left bottom ear
        translate([BOTTOM_EARS[0][0], 0, -(OUTER_D/2 + EAR_H) - e])
            linear_extrude(height = BRAND_DEPTH + e)
                mirror([1, 0, 0])
                    text(BRAND_TEXT, size = BRAND_SIZE, font = BRAND_FONT,
                         halign = "center", valign = "center");
    }
}


// =====================================================================
// ASSEMBLY PREVIEW
// =====================================================================
module assembly() {
    color("#f2a620") half();
    color("#c98512") mirror([0, 1, 0]) half();

    color("#3a3a3a", 0.4) {
        rotate([0, 90, 0])
            translate([0, 0, -H_GRIP])
                cylinder(d = TUBE_OD, h = 2*H_GRIP);
        rotate([0, 90 - STRUT_ANGLE, 0])
            cylinder(d = TUBE_OD, h = A_GRIP + 30);
    }
}


// =====================================================================
if (PART == "half")   half();
else                  assembly();
