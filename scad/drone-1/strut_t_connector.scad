// =====================================================================
// ARRIS M900  -  Landing-Strut T-Connector  (rev 1)
// =====================================================================
// Clamps onto one 22 mm OD vertical landing-gear strut and accepts one
// 22 mm OD horizontal cross-strut tube at 90°, forming a T-joint.
// Print 4× total: one at each end of two cross braces.
//
// Pinch clamp wraps the strut (vertical, Z-axis bore).  A split on the
// -Y side (opposite the socket arm) lets the clamp close onto the strut
// via 2× M4 nylon bolts through ear pads flanking the split.  The
// socket arm extends in +Y and accepts the cross-strut tube; a top-
// entry nylon set screw locks it.  The cross-strut tube slides in until
// it butts against the vertical strut tube (bores intentionally meet).
//
// HARDWARE  Non-ferrous only — magnetometer hygiene requirement.
//           Clamp:  2× M4 × 20 nylon hex bolt + M4 nylon nut
//           Socket: 1× M4 × 6  nylon set screw
//           All M4 clearance bores Ø4.3 mm.  NO steel / zinc hardware.
//
// PRINT  Upright: strut bore vertical (Z), socket arm horizontal (+Y).
//        The 22 mm socket bore ceiling is a bridge — PETG handles it.
//        5 mm brim.  Supports under socket arm outer half if slicer
//        flags the overhang; otherwise none required.
//        PETG 235/80, 0.24 mm layers, 3 perimeters, 35 % gyroid.
//
// COORDS  +X drone right, +Y drone forward, +Z up.
//         Z = 0 is the bottom face of the clamp body.
//         Strut bore axis: X=0, Y=0, runs along Z.
//         Socket arm bore axis: X=0, Z=SOCKET_Z_CENTRE, runs along Y.
//
// AuPt Industries LLC - rev 1 - 2026-05-25
// =====================================================================


/* [Output] */
PART = "main";                 // "main" | "preview"


/* [Strut bore - vertical landing-gear tube] */
STRUT_OD        = 22;          // landing-gear strut OD (mm) — measure before print
STRUT_CLEARANCE = 0.4;         // diametral clearance for slip fit over strut
STRUT_BORE_D    = STRUT_OD + STRUT_CLEARANCE;   // 22.4 mm bore ID
CLAMP_WALL      = 5.5;         // radial wall thickness around bore
CLAMP_OD        = STRUT_BORE_D + 2 * CLAMP_WALL;  // 33.4 mm clamp body OD
CLAMP_H         = 45;          // clamp body total height (Z)


/* [Clamp split and ear pads] */
SPLIT_W         = 2.5;         // pinch-slot kerf width (X, centred on X=0)
// Split runs the full clamp height on the -Y face (opposite socket arm).
// Ear pads are solid blocks that bridge both sides of the split in X.
EAR_W           = 14;          // ear pad total X width, centred on X=0
EAR_EXTEND      = 12;          // ear pad protrusion beyond clamp OD in -Y
EAR_H           = 12;          // ear pad height (Z)
// Two bolt rows at 25 % and 75 % of clamp height
EAR_Z_LOWER     = CLAMP_H * 0.25;   // Z centre of lower bolt row
EAR_Z_UPPER     = CLAMP_H * 0.75;   // Z centre of upper bolt row
CLAMP_BOLT_Z    = [EAR_Z_LOWER, EAR_Z_UPPER];


/* [Clamp bolt holes - M4 nylon, through both ears bridging the split] */
// Non-ferrous: M4 brass / aluminum / nylon hex bolt + nut only.
// Bolt runs in X direction; nut trap on +X face.
BOLT_D          = 4.3;         // M4 clearance bore diameter
// M4 nylon hex nut: across-flats 7.0 mm nominal.  User spec: trap pocket
// flat-to-flat 7.8 mm (adds 0.8 mm slop) → circumscribed Ø = 7.8/cos(30°).
NUT_FF          = 7.8;         // trap pocket flat-to-flat (with slop)
NUT_TRAP_D      = NUT_FF / cos(30);  // circumscribed circle ≈ 9.01 mm
NUT_TRAP_DEPTH  = 3.6;         // nut pocket depth from +X face


/* [Socket arm - horizontal cross-strut receiver in +Y direction] */
SOCKET_BORE_D   = STRUT_BORE_D;   // 22.4 mm — cross-strut OD + clearance
SOCKET_WALL     = CLAMP_WALL;     // radial wall = 5.5 mm (same as clamp)
SOCKET_OD       = SOCKET_BORE_D + 2 * SOCKET_WALL;  // 33.4 mm arm OD
SOCKET_DEPTH    = 30;             // tube insertion depth (socket bore length)
SOCKET_END_WALL = 5;              // closed end wall at outer (+Y) face
SOCKET_LEN      = SOCKET_DEPTH + SOCKET_END_WALL;   // total arm length = 35 mm
// Arm starts at +Y surface of clamp body
SOCKET_Y_START  = CLAMP_OD / 2;  // = 16.7 mm from bore axis
// Bore axis height = mid-height of clamp so tube is centred on the strut
SOCKET_Z_CENTRE = CLAMP_H / 2;   // = 22.5 mm


/* [Socket set screw - M4 nylon, top entry into socket bore] */
// Non-ferrous: M4 × 10 nylon set screw only.
SET_SCREW_D  = 3.5;               // pilot hole Ø (tap to M4 or self-tap in PETG)
// Hole enters from top face of socket arm, perpendicular to bore, at arm midpoint.
// Top face Z = SOCKET_Z_CENTRE + SOCKET_OD/2
// Bore top   Z = SOCKET_Z_CENTRE + SOCKET_BORE_D/2
// Wall thickness (depth of hole) = SOCKET_WALL = 5.5 mm
SET_SCREW_Y  = SOCKET_Y_START + SOCKET_LEN / 2;   // arm midpoint in Y


/* [Branding] */
BRAND_TEXT  = "AuPt Industries";
BRAND_FONT  = "Helvetica";        // may fall back to Arial on Windows
BRAND_SIZE  = 5;                  // cap height (mm) — fits socket arm end face
BRAND_DEPTH = 1.0;                // recess depth into outer (+Y) end face


/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}


// =====================================================================
// T-CONNECTOR
// =====================================================================
module strut_t_connector() {
    difference() {

        // -----------------------------------------------------------------
        // ADDITIVE GEOMETRY
        // -----------------------------------------------------------------
        union() {

            // Clamp body — vertical cylinder centred on strut bore axis (X=0, Y=0)
            cylinder(d = CLAMP_OD, h = CLAMP_H);

            // Ear pads — two rows, each is a single box spanning full EAR_W
            // in X and bridging the split.  Pads extend from Y=0 (flush with
            // bore axis) out to Y = -(CLAMP_OD/2 + EAR_EXTEND) in -Y, and
            // are centred at EAR_Z_LOWER / EAR_Z_UPPER in Z.
            for (bz = CLAMP_BOLT_Z) {
                translate([-EAR_W/2,
                           -(CLAMP_OD/2 + EAR_EXTEND),
                           bz - EAR_H/2])
                    cube([EAR_W,
                          CLAMP_OD/2 + EAR_EXTEND,
                          EAR_H]);
            }

            // Socket arm — horizontal cylinder extending in +Y from clamp body.
            // Origin of cylinder placed at the clamp surface (SOCKET_Y_START),
            // grows outward to SOCKET_Y_START + SOCKET_LEN.
            // Bore axis at X=0, Z=SOCKET_Z_CENTRE.
            translate([0, SOCKET_Y_START, SOCKET_Z_CENTRE])
                rotate([-90, 0, 0])    // rotate so +Z of cylinder = +Y of world
                    cylinder(d = SOCKET_OD, h = SOCKET_LEN);

            // Gusset — hull blend at the socket-arm / clamp-body junction.
            // Tapers from the clamp OD at the body surface to the arm OD
            // plus 3 mm each side, 8 mm out along Y.  Prevents stress riser.
            hull() {
                // Thin disc at clamp body +Y surface, clamp OD diameter,
                // at arm bore height.
                translate([0, SOCKET_Y_START - e, SOCKET_Z_CENTRE])
                    rotate([-90, 0, 0])
                        cylinder(d = CLAMP_OD, h = e);
                // Wider disc 8 mm out: arm OD + 6 mm fillet swell.
                translate([0, SOCKET_Y_START + 8, SOCKET_Z_CENTRE])
                    rotate([-90, 0, 0])
                        cylinder(d = SOCKET_OD + 6, h = e);
                // Narrow disc at arm outer edge of gusset zone (arm OD, flush)
                translate([0, SOCKET_Y_START, SOCKET_Z_CENTRE])
                    rotate([-90, 0, 0])
                        cylinder(d = SOCKET_OD, h = e);
            }

        }   // end union


        // -----------------------------------------------------------------
        // SUBTRACTIVE GEOMETRY
        // -----------------------------------------------------------------

        // Vertical strut bore — through full clamp height with e overcut top/bottom
        translate([0, 0, -e])
            cylinder(d = STRUT_BORE_D, h = CLAMP_H + 2*e);

        // Pinch split slot — 2.5 mm wide kerf, full clamp height, centred on
        // X=0, on the -Y face.  Extends through body AND ear pads so the
        // clamp can actually flex.  Cube spans from outer ear face to bore.
        translate([-SPLIT_W/2, -(CLAMP_OD/2 + EAR_EXTEND + e), -e])
            cube([SPLIT_W, CLAMP_OD/2 + EAR_EXTEND + e, CLAMP_H + 2*e]);

        // Horizontal socket bore — enters from outer (+Y) end of arm, runs in
        // -Y direction, passes through the arm and into the clamp body bore.
        // The cross-strut tube will butt against the strut tube; the bore is
        // intentionally open all the way through so the tubes touch inside.
        // Bore axis at X=0, Z=SOCKET_Z_CENTRE.
        translate([0,
                   SOCKET_Y_START + SOCKET_LEN + e,
                   SOCKET_Z_CENTRE])
            rotate([90, 0, 0])   // cylinder grows in -Y (toward clamp body)
                cylinder(d = SOCKET_BORE_D,
                         h  = SOCKET_LEN + SOCKET_Y_START + 2*e); // clears strut bore

        // Clamp bolt holes — two rows, each a clearance bore in X direction.
        // Each bore starts at -X ear face and exits at +X ear face.
        // Nut trap pocket on +X face only.
        for (bz = CLAMP_BOLT_Z) {
            // Y centre of the ear pad at this row
            ear_y_centre = -(CLAMP_OD/2 + EAR_EXTEND/2);

            // M4 clearance bore, full ear width in X
            translate([-EAR_W/2 - e, ear_y_centre, bz])
                rotate([0, 90, 0])
                    cylinder(d = BOLT_D, h = EAR_W + 2*e);

            // Hex nut trap on +X face — 6-sided pocket, NUT_TRAP_DEPTH deep
            translate([EAR_W/2 - NUT_TRAP_DEPTH, ear_y_centre, bz])
                rotate([0, 90, 0])
                    cylinder(d = NUT_TRAP_D, h = NUT_TRAP_DEPTH + e, $fn = 6);
        }

        // Set-screw pilot hole — enters from the top of the socket arm (+Z),
        // runs in -Z through the wall to the socket bore surface.
        // Top face of arm: Z = SOCKET_Z_CENTRE + SOCKET_OD/2
        // Bore top surface: Z = SOCKET_Z_CENTRE + SOCKET_BORE_D/2
        // Hole depth = SOCKET_WALL = 5.5 mm (+ e overcut into bore)
        translate([0,
                   SET_SCREW_Y,
                   SOCKET_Z_CENTRE + SOCKET_BORE_D/2 - e])
            cylinder(d = SET_SCREW_D,
                     h = SOCKET_WALL + 2*e);    // grows upward through wall to top face

        // Branding — engraved 1 mm deep into the flat outer end face of the
        // socket arm (face at Y = SOCKET_Y_START + SOCKET_LEN, normal = +Y).
        // Strategy: translate to the face, rotate so the XZ plane aligns with
        // the face (text Y becomes -Y of world), extrude in -Y into the part.
        // Mirror X so text reads correctly when viewed from outside (+Y).
        translate([0,
                   SOCKET_Y_START + SOCKET_LEN + e,
                   SOCKET_Z_CENTRE])
            rotate([90, 0, 0])      // XY-plane of text becomes XZ-plane; extrude in -Y
                linear_extrude(height = BRAND_DEPTH + e)
                    mirror([1, 0, 0])
                        text(BRAND_TEXT,
                             size   = BRAND_SIZE,
                             font   = BRAND_FONT,
                             halign = "center",
                             valign = "center");

    }   // end difference
}


// =====================================================================
strut_t_connector();
