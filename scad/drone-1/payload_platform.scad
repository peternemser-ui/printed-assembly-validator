// =====================================================================
// ARRIS M900  -  Payload Platform Tray  (rev 1)
// =====================================================================
// Flat tray (~220 x 130 mm) that rests on two parallel 22 mm OD
// carbon-fiber cross-strut tubes running between the landing gear legs.
// Carries the data logger and sensor-system battery.  Tube saddles on
// the underside cradle the struts; a raised perimeter lip keeps cargo
// from sliding off; strap slots let zip ties or velcro straps secure
// equipment on top.
//
// PRINT  FLIPPED: lip face down on bed, saddles pointing up.
//        No supports needed — saddle half-rounds print bridge-free
//        when oriented with the open half facing the bed.
//        Lip inner face is chamfered 45° for overhang-free printing.
//        Bed footprint ~220 x 130 mm.  5 mm brim.
//        PETG 235/80, 0.24 mm layers, 3 perimeters, 30% gyroid.
//
// COORDS  +X drone right, +Y drone forward, +Z up.
//         Z = 0 is the bottom face of the plate (strut contact plane).
//         Plate occupies Z = 0 to Z = PLATE_T.
//         Lip rises from Z = PLATE_T to Z = PLATE_T + LIP_H.
//         Saddles hang below Z = 0 (negative Z).
//
// Hardware: zip ties / velcro only — no separate fasteners.
//           Zip ties thread through strap slots on plate and through
//           saddle tie-down slots to clamp platform to struts.
//           All non-PETG material is CF / nylon / zip tie — zero ferrous.
//
// AuPt Industries LLC - rev 1 - 2026-05-25
// =====================================================================


/* [Output] */
PART = "main";                 // "main" | "preview"


/* [Platform plate] */
PLATE_X   = 130;               // left-right (drone X)
PLATE_Y   = 220;               // fore-aft   (drone Y)
PLATE_T   = 4;                 // plate thickness
PLATE_R   = 5;                 // outer corner rounding radius


/* [Raised lip] */
LIP_H     = 8;                 // lip height above plate top face
LIP_W     = 2.5;               // lip wall thickness
// Chamfer on the lip inner top edge so it prints overhang-free
// when the tray is flipped.  45° = chamfer width == chamfer height.
LIP_CHAMFER = 2.0;             // 45° chamfer leg length (both equal)


/* [Tube saddles] */
STRUT_OD      = 22;            // cross-strut tube outer diameter (22 mm OD)
STRUT_CLEAR   = 0.4;           // diametral clearance for easy drop-in
SADDLE_R      = (STRUT_OD + STRUT_CLEAR) / 2;   // groove radius = 11.2 mm
SADDLE_WALL   = 6;             // wall thickness below tube bottom
// Center-to-center distance between the two cross struts in Y.
// Default 200 mm — measure your actual strut spacing and adjust.
STRUT_SPACING = 200;


/* [Equipment strap slots] */
// 6 slots in a 2 (X) x 3 (Y) grid, through full plate thickness.
// 25 mm long in Y x 3 mm wide in X — fits standard zip tie or velcro.
SLOT_L      = 25;              // slot length along Y
SLOT_W      = 3;               // slot width along X
// X positions: symmetric pair, well inside lip walls
SLOT_X_HALF = 35;              // ±35 mm from centre
// Y positions: three rows spread along the plate, clear of saddles
// Rows are placed at +70, 0, -70 mm from plate centre.
// If saddles land at ±STRUT_SPACING/2, rows are chosen to stay
// between saddles (or beyond them) while avoiding the lip footprint.
SLOT_Y_ROWS = [70, 0, -70];   // Y centres of the three slot rows


/* [Saddle tie-down slots] */
// 2 small slots per saddle (4 total) flanking each saddle groove.
// Zip tie threads through plate → under strut → back through plate
// to clamp the platform down.
TIEDOWN_L   = 4;               // slot length along X (zip tie width)
TIEDOWN_W   = 2;               // slot width along Y
TIEDOWN_OFF = 14;              // Y offset from saddle centre to slot centre
                               // (just outside the saddle wall footprint)


/* [Weight-saving hex cutouts] */
// Each entry: [X, Y, flat-to-flat size, rotation_deg]
// Placed in open areas of the plate, away from saddles, slots, and lip.
HEX_CUTOUTS = [
    [  0,   0, 24, 30],        // central hex
    [-38,  90, 16, 30],        // upper-left
    [ 38,  90, 16, 30],        // upper-right
    [-38, -90, 16, 30],        // lower-left
    [ 38, -90, 16, 30],        // lower-right
];


/* [Branding] */
BRAND_SIZE  = 7;               // cap height in mm
BRAND_DEPTH = 1.0;             // engraving depth into top face
BRAND_POS   = [0, 100];        // X, Y on top face — near the front edge


/* [Rendering] */
$fn = 96;
e   = 0.01;


// -------- derived --------
// Saddle centres in Y
SADDLE_Y = [ STRUT_SPACING/2, -STRUT_SPACING/2 ];

// Outer saddle block dimensions (width = PLATE_X, height = SADDLE_R + SADDLE_WALL)
SADDLE_BLOCK_H = SADDLE_R + SADDLE_WALL;   // how far saddle hangs below Z=0


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}


// =====================================================================
// SADDLE BLOCK  —  one saddle (call twice, at each SADDLE_Y)
// =====================================================================
module saddle_block(cx, cy) {
    // Rectangular block hanging below the plate (Z = 0 down to -SADDLE_BLOCK_H)
    translate([cx, cy, -SADDLE_BLOCK_H/2])
        cube([PLATE_X, SADDLE_WALL*2 + STRUT_OD + STRUT_CLEAR,
              SADDLE_BLOCK_H], center = true);
}

// Cylindrical groove to subtract from a saddle block
module saddle_groove(cx, cy) {
    // Groove runs along X; cylinder axis along X.
    // Centre at Z = -SADDLE_R so tube top is flush with plate bottom (Z=0).
    translate([cx, cy, -SADDLE_R])
        rotate([0, 90, 0])
            cylinder(r = SADDLE_R, h = PLATE_X + 2*e, center = true);
}


// =====================================================================
// PAYLOAD PLATFORM
// =====================================================================
module payload_platform() {
    difference() {
        // ----- ADDITIVE GEOMETRY -----
        union() {
            // Main plate
            translate([0, 0, 0])
                rrect(PLATE_X, PLATE_Y, PLATE_T, PLATE_R);

            // Raised lip — four walls, built as outer shell minus inner pocket.
            // Outer shell: same footprint as plate but taller.
            translate([0, 0, PLATE_T])
                difference() {
                    // Outer lip volume
                    rrect(PLATE_X, PLATE_Y,
                          LIP_H, PLATE_R);
                    // Inner cutout: removes material leaving only the wall
                    translate([0, 0, -e])
                        rrect(PLATE_X - 2*LIP_W,
                              PLATE_Y - 2*LIP_W,
                              LIP_H + 2*e,
                              max(PLATE_R - LIP_W, 1));
                }

            // Saddle blocks (two, one per strut)
            for (sy = SADDLE_Y)
                saddle_block(0, sy);
        }

        // ----- SUBTRACTIVE GEOMETRY -----

        // 45° chamfer on lip inner top edge (print-friendly overhang relief).
        // Achieved by subtracting a 45° ring just inside the lip top.
        translate([0, 0, PLATE_T + LIP_H - LIP_CHAMFER])
            difference() {
                // Outer bound of chamfer ring  — matches lip inner wall
                rrect(PLATE_X - 2*LIP_W + 2*LIP_CHAMFER,
                      PLATE_Y - 2*LIP_W + 2*LIP_CHAMFER,
                      LIP_CHAMFER + e,
                      max(PLATE_R - LIP_W + LIP_CHAMFER, 1));
                // Inner bound keeps chamfer ring narrow
                translate([0, 0, -e])
                    rrect(PLATE_X - 2*LIP_W,
                          PLATE_Y - 2*LIP_W,
                          LIP_CHAMFER + 2*e,
                          max(PLATE_R - LIP_W, 1));
            }

        // Saddle half-round grooves (open downward — toward the bed when flipped)
        for (sy = SADDLE_Y)
            saddle_groove(0, sy);

        // Equipment strap slots (2 × 3 grid through full plate thickness)
        for (sx = [-SLOT_X_HALF, SLOT_X_HALF])
            for (sy = SLOT_Y_ROWS)
                translate([sx - SLOT_W/2, sy - SLOT_L/2, -e])
                    cube([SLOT_W, SLOT_L, PLATE_T + 2*e]);

        // Saddle tie-down slots (4 total: 2 flanking each saddle, through plate)
        for (sy = SADDLE_Y)
            for (td_off = [-TIEDOWN_OFF, TIEDOWN_OFF])
                translate([-TIEDOWN_L/2, sy + td_off - TIEDOWN_W/2, -e])
                    cube([TIEDOWN_L, TIEDOWN_W, PLATE_T + 2*e]);

        // Weight-saving hex cutouts through the plate
        for (c = HEX_CUTOUTS) {
            cx = c[0]; cy = c[1]; fts = c[2]; rot = c[3];
            translate([cx, cy, -e])
                rotate([0, 0, rot])
                    cylinder(r = fts/sqrt(3), h = PLATE_T + 2*e, $fn = 6);
        }

        // Branding: "AuPt Industries" engraved into top face, 1.0 mm deep.
        // Mirrored on X so it reads correctly when viewed from above.
        translate([BRAND_POS[0], BRAND_POS[1], PLATE_T - BRAND_DEPTH])
            linear_extrude(height = BRAND_DEPTH + e)
                mirror([1, 0, 0])
                    text("AuPt Industries", size = BRAND_SIZE,
                         font = "Helvetica",
                         halign = "center", valign = "center");
    }
}


// =====================================================================
// PREVIEW  —  adds context geometry (strut tubes shown in place)
// =====================================================================
module preview() {
    // Cross-strut tubes (context, not printed)
    color("#1a1a1a")
        for (sy = SADDLE_Y)
            translate([0, sy, -SADDLE_R])
                rotate([0, 90, 0])
                    difference() {
                        cylinder(d = STRUT_OD, h = PLATE_X + 40, center = true);
                        cylinder(d = STRUT_OD - 2, h = PLATE_X + 42, center = true);
                    }
    // Platform
    color("#f2a620") payload_platform();
}


// =====================================================================
if (PART == "main")    payload_platform();
else                   preview();
