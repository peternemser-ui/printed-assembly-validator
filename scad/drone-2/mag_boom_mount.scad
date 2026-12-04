// =====================================================================
// E616 DRONE  -  Magnetometer Boom Mount, 25 mm CF tube  (rev 1)
// =====================================================================
// Two-piece clamp that hangs a 25 mm OD x 2 m carbon fiber boom
// fore-aft under the E616 battery mounting plate (244 x 316.5 x 3 mm,
// 20 mm flanges on the long edges).  Print TWO complete clamps; they
// install centred at y = +90 and y = -90 on the plate (180 mm apart),
// bolting down through the plate's existing 3 mm-wide vent slots —
// no drilling.  The M3 screws fit the 3 mm slots snugly, which also
// locates the mount and stops it sliding.
//
// E616 plate vent-slot map, decoded from battery mounting plate.pdf
// (plate-centred mm, +x right, +y forward, slots are 3 wide x 28 long,
// running across the plate):
//   - 3 columns of slots centred at x = -60, 0, +60
//   - rows every 10 mm at y = 60..100 and y = -60..-100
//   - plate screws land at x = +/-60 in the rows at y = 80 and 100
//     (mirror for the aft mount)
// PRINT THE TEMPLATE FIRST (PART = "template", 2 min print) and offer
// it up to the plate underside: all 4 nubs must drop into slots.  If
// they don't, measure the true row pitch and adjust PLATE_SCREW_DY.
//
// FASTENERS  (per clamp — brass only, magnetic hygiene: NO STEEL,
//            NO ZINC.  Sensor is ~0.9 m away but keep the habit.)
//            8x M3 brass heat-set insert (4.6 OD x 5.7 long)
//            4x M3 x 8  brass screw + washer  (down thru plate slot)
//            4x M3 x 12 brass SHCS            (cap, from below)
//            Insert torque limit in PETG-CF: ~0.6 N-m — snug, not gorilla.
//
// PRINT  saddle: flipped 180 (export is pre-flipped) — base face on
//        bed, tube groove opens up.  No supports, 5 mm brim.
//        cap: ear face on bed (pre-flipped), bore arch self-supports.
//        template: flat, as exported.
//        PETG-CF 265/75, 0.20 mm layers, 4 perimeters, 40 % gyroid.
//        Bambu A2L, 0.4 hardened nozzle, dry the filament.
//
// COORDS  +X drone right, +Y drone forward (tube axis), +Z up.
//         Z = 0 at the battery plate UNDERSIDE.  Model is as-installed;
//         PART exports are pre-rotated for printing.
//
// AuPt Industries LLC - rev 1 - 2026-09-14
// =====================================================================


/* [Output] */
PART = "assembly";      // "saddle" | "cap" | "template" | "assembly"


/* [Tube — 25 mm OD round CF boom] */
TUBE_OD  = 25.0;        // boom outer diameter
BORE_CLR = 0.4;         // diametral clearance — bolt torque closes seam


/* [Saddle base] */
BASE_W   = 136;         // across the plate (x)
BASE_L   = 34;          // along the tube (y)
BASE_T   = 7;           // base thickness
BASE_R   = 8;           // corner radius
FAIR_X   = 36;          // fairing wedge half-span from tube centreline
                        // (keep < 39 so the wing brand engraving stays
                        //  on an exposed face, not buried in the wedge)


/* [Plate interface — E616 vent slots] */
PLATE_SCREW_DX = 60;    // +/- x — slot column centres (28 mm slots absorb error)
PLATE_SCREW_DY = 10;    // +/- y — HALF the 20 mm row spacing.  MUST match
                        // plate row pitch — verify with the template print!
PLATE_T        = 3;     // plate sheet thickness (assembly preview)


/* [Clamp] */
WALL       = 4.5;       // radial wall around bore
CAP_BOLT_X = 23;        // +/- x cap screw centres
CAP_BOLT_Y = 10;        // +/- y cap screw centres
EAR_T      = 6;         // cap ear plate thickness
CAP_EAR_W  = 60;        // cap ear plate width (x)
CHAMFER    = 1.2;       // bore end chamfer


/* [M3 hardware] */
BOLT_D    = 3.4;        // M3 clearance bore
CBORE_D   = 6.5;        // M3 socket head counterbore
CBORE_DEP = 2.5;
INS_D     = 4.0;        // heat-set insert pilot hole (4.6 OD insert)
INS_HOLE  = 9.0;        // pilot depth in cap bosses (insert 5.7 + tip room)
INS_RLF_D = 6.2;        // relief counterbore so a proud insert can't
INS_RLF_T = 0.4;        //   hold the base off the plate


/* [Template] */
T_THK   = 1.2;          // template sheet
NUB_L   = 6;            // nub length along slot (x)
NUB_W   = 2.8;          // nub width — slots are 3.0
NUB_H   = 2.5;          // nub height — plate is 3.0


/* [Branding] */
BRAND_FONT  = "Helvetica";
BRAND_DEPTH = 1.0;


/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
BORE   = TUBE_OD + BORE_CLR;        // 25.4
R_BORE = BORE / 2;
R_OUT  = R_BORE + WALL;             // 17.2
AXIS_Z = -(BASE_T + R_BORE);        // -19.7 — tube axis / clamshell split

SCREW_POS = [for (sx = [-1, 1], sy = [-1, 1]) [sx * PLATE_SCREW_DX, sy * PLATE_SCREW_DY]];
CAP_POS   = [for (sx = [-1, 1], sy = [-1, 1]) [sx * CAP_BOLT_X,     sy * CAP_BOLT_Y]];


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

// stadium slot, long axis along x
module stadium(l, w, h) {
    hull()
        for (sx = [-1, 1])
            translate([sx*(l - w)/2, 0, 0])
                cylinder(d = w, h = h);
}

module half_cyl(r, len, sign) {   // half cylinder along y, keep z*sign >= 0
    intersection() {
        rotate([-90, 0, 0]) translate([0, 0, -len/2]) cylinder(r = r, h = len);
        translate([-r - e, -len/2 - e, sign > 0 ? 0 : -r - e])
            cube([2*(r + e), len + 2*e, r + e]);
    }
}

module bore_cut(len) {            // clamping bore + end chamfers, along y
    rotate([-90, 0, 0]) translate([0, 0, -len/2 - e]) {
        cylinder(d = BORE, h = len + 2*e);
        cylinder(d1 = BORE + 2*CHAMFER, d2 = BORE, h = CHAMFER + e);
        translate([0, 0, len - CHAMFER + e])
            cylinder(d1 = BORE, d2 = BORE + 2*CHAMFER, h = CHAMFER + e);
    }
}


// =====================================================================
// SADDLE — bolts to plate underside, tube groove opens down
// =====================================================================
module saddle() {
    difference() {
        union() {
            // base plate against the battery plate underside
            translate([0, 0, -BASE_T]) rrect(BASE_W, BASE_L, BASE_T, BASE_R);

            // tube shell — upper half above the split plane
            translate([0, 0, AXIS_Z]) half_cyl(R_OUT, BASE_L, 1);

            // fairing wedge blending shell into the base wings
            hull() {
                translate([0, 0, AXIS_Z]) half_cyl(R_OUT, BASE_L, 1);
                translate([0, 0, -BASE_T - 1.5]) rrect(2*FAIR_X, BASE_L, 1.5, 6);
            }

            // cap-screw insert bosses reaching down to the split plane
            for (p = CAP_POS)
                translate([p[0], p[1], AXIS_Z]) cylinder(d = 11, h = R_BORE + e);
        }

        // clamping bore (upper half engages the tube)
        translate([0, 0, AXIS_Z]) bore_cut(BASE_L);

        // plate-screw insert holes — through the base, mouth at top face
        for (p = SCREW_POS) translate([p[0], p[1], 0]) {
            translate([0, 0, -BASE_T - e]) cylinder(d = INS_D, h = BASE_T + 2*e);
            translate([0, 0, -INS_RLF_T])  cylinder(d = INS_RLF_D, h = INS_RLF_T + e);
        }

        // cap-screw insert holes, opening down at the split plane
        for (p = CAP_POS)
            translate([p[0], p[1], AXIS_Z - e]) cylinder(d = INS_D, h = INS_HOLE + e);

        // vent pass-throughs over the plate's y=0-row slots at x = +/-60
        for (sx = [-1, 1])
            translate([sx * PLATE_SCREW_DX, 0, -BASE_T - e])
                stadium(26, 3.4, BASE_T + 2*e);

        // "AuPt Industries" on the left wing underside, two lines,
        // rotated along y, mirrored to read from below
        translate([-47, 0, -BASE_T - e]) linear_extrude(BRAND_DEPTH + e)
            mirror([1, 0, 0]) rotate([0, 0, 90]) {
                translate([0,  3.2, 0]) text("AuPt", size = 4, font = BRAND_FONT,
                                             halign = "center", valign = "bottom");
                translate([0, -3.2, 0]) text("Industries", size = 4, font = BRAND_FONT,
                                             halign = "center", valign = "top");
            }
    }
}


// =====================================================================
// CAP — closes over the tube from below, 4x M3 up into saddle inserts
// =====================================================================
module cap() {
    difference() {
        union() {
            translate([0, 0, AXIS_Z - EAR_T]) rrect(CAP_EAR_W, BASE_L, EAR_T, 6);
            translate([0, 0, AXIS_Z]) half_cyl(R_OUT, BASE_L, -1);
        }

        translate([0, 0, AXIS_Z]) bore_cut(BASE_L);

        for (p = CAP_POS) translate([p[0], p[1], AXIS_Z - EAR_T - e]) {
            cylinder(d = BOLT_D, h = EAR_T + R_BORE);
            cylinder(d = CBORE_D, h = CBORE_DEP + e);
        }

        // small brand on right ear underside, between the screw heads
        translate([24.5, 0, AXIS_Z - EAR_T - e]) linear_extrude(BRAND_DEPTH + e)
            mirror([1, 0, 0]) rotate([0, 0, 90])
                text("AuPt", size = 3, font = BRAND_FONT,
                     halign = "center", valign = "center");
    }
}


// =====================================================================
// TEMPLATE — 2-minute fit check: all 4 nubs must enter plate slots
// =====================================================================
module template() {
    difference() {
        union() {
            rrect(150, 30, T_THK, 4);
            for (p = SCREW_POS)
                translate([p[0], p[1], T_THK - e]) stadium(NUB_L, NUB_W, NUB_H + e);
            // rib marking the tube centreline
            translate([0, 0, T_THK - e]) stadium(1.6, 1.6, 1.2 + e);
        }
        translate([0, 0, -e]) linear_extrude(BRAND_DEPTH)
            mirror([1, 0, 0]) text("E616 MAG BOOM  y=+/-90", size = 5,
                 font = BRAND_FONT, halign = "center", valign = "center");
    }
}


// =====================================================================
// ASSEMBLY PREVIEW — one clamp + plate slab + mock tube
// =====================================================================
module assembly() {
    color("#f2a620") saddle();
    color("#c98512") cap();

    // battery plate slab with the local slot pattern
    color("#666666", 0.35) difference() {
        translate([0, 0, PLATE_T/2]) cube([244, 80, PLATE_T], center = true);
        for (cx = [-60, 0, 60], cy = [-20, -10, 0, 10, 20])
            translate([cx, cy, -e]) stadium(28, 3.0, PLATE_T + 2*e);
    }

    // mock 25 mm CF boom
    color("#3a3a3a", 0.5) rotate([-90, 0, 0])
        translate([0, -AXIS_Z, -150]) cylinder(d = TUBE_OD, h = 300);
}


// =====================================================================
// EXPORT SELECTOR  (print parts are pre-rotated, bed at z = 0)
// =====================================================================
if (PART == "saddle")        rotate([180, 0, 0]) saddle();
else if (PART == "cap")      translate([0, 0, AXIS_Z]) rotate([180, 0, 0]) cap();
else if (PART == "template") template();
else                         assembly();
