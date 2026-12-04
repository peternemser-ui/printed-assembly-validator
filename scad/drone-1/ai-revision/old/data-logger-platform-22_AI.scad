// =====================================================================
// ARRIS M900  -  Data-Logger Platform, integrated clamp  (22 mm, rev 1)
// =====================================================================
// 22 mm OD tube variant of data-logger-platform_AI.scad (which clamps a
// 20 mm tube).  One-piece logger platform that SLIDES onto and CLAMPS to
// a single 22 mm OD CF tube.  The platform body forms the UPPER clamp jaw
// at two stations spaced CLAMP_SPACING apart, and two small bolt-on
// SADDLES close each jaw.  Logger bolts to four raised bosses, 92.5 (X) x
// 149 (Y) M3 pattern.
//
// DERIVED FROM 20 mm parent.  Changes: TUBE_OD 20->22, BORE_D 20.4->22.4.
//   The +1 mm bore radius grows OUTER_R 13.2 -> 14.2, so BOLT_CX widened
//   20 -> 21 to keep the bolt-ear inner edge clear of the jaw crown.
//   Everything else scales automatically off OUTER_R.
//
// COMPANION FILE  data-logger-saddle-22_AI.scad  (print 2).  The clamp
//   params below marked "MUST MATCH SADDLE" have to stay identical in
//   both files or the saddle will not bolt up: BORE_D, WALL, CLAMP_L,
//   EAR_XW/YW/R, BOLT_CX, CB_BOLT_D.
//
// FASTENERS  Clamp (per station, 2 stations = 4 total):
//              2x M3 x 30 mm brass SHCS + 2x M3 brass hex nylocks
//              (head counterbored flush in plate top, nylock trapped in
//               saddle bottom — close the clamp BEFORE fitting logger)
//            Logger mount:
//              4x M3 brass or nylon SHCS + 4x M3 nuts (accessed below)
//            MAGNETIC HYGIENE — NO STEEL, NO ZINC-PLATED HARDWARE.
//
// PRINT  INVERTED: rim/logger side DOWN on the bed, clamp grooves
//        facing UP (the load-bearing jaws print as clean valleys).
//        The 1 cm rim makes the inverted plate a downward tray cavity —
//        it WILL need support under the plate field (rim rim-rests on the
//        bed, plate sits RIM_H above it).  Tree/organic support releases
//        cleanly off the flat underside.  5 mm brim.
//        PETG 245/80, 0.24 mm layers, 5 perimeters, 55% gyroid.
//        (Single part carries the full clamp + payload load — high
//        perimeter count; clamp zones are solid where it matters.)
//
// COORDS  +X drone right, +Y drone forward (along tube), +Z up.
//         Z = 0 at the tube axis / clamp split plane.
//
// Peter Freedman / AuPt Industries - 22 mm rev 1 - 2026-06-25
// =====================================================================


/* [Tube] */
TUBE_OD = 22;           // CF tube OD this platform clamps to
BORE_D  = 22.4;         // +0.4 mm clearance, house convention   (MUST MATCH SADDLE)


/* [Clamp body] */
WALL    = 3.0;          // MUST MATCH SADDLE
CLAMP_L = 30;           // grip length per station (~1.4x tube OD) (MUST MATCH SADDLE)
EAR_XW  = 11;           // bolt-ear width in X   (MUST MATCH SADDLE)
EAR_YW  = 14;           // bolt-ear width in Y   (MUST MATCH SADDLE)
EAR_R   = 3.0;          // MUST MATCH SADDLE


/* [Clamp stations along tube] */
CLAMP_SPACING = 130;    // two jaws at Y = +/-65 — wide anti-rock baseline


/* [Clamp fasteners — M3 brass, NO STEEL, NO ZINC] */
BOLT_CX     = 21;       // ear centres in X; inner edge 15.5 > OUTER_R 14.2 ok (MUST MATCH SADDLE)
CB_BOLT_D   = 3.4;      // M3 clearance   (MUST MATCH SADDLE)
CB_HEAD_D   = 6.0;      // M3 socket-head counterbore (head ~5.5)
CB_HEAD_H   = 3.2;      // counterbore depth in plate top


/* [Platform plate] */
PLAT_X = 130;           // +10 over rev-1 footprint: rim wall takes 3 mm/side
PLAT_Y = 185;           //   and still leaves ~10 mm clear to the bosses
PLAT_T = 5.0;           // stiffness scales as t^3 — 5 mm flat plate
PLAT_R = 6.0;


/* [Retaining rim — 1 cm wall around the logger] */
RIM_H = 10.0;           // 1 cm tall wall all around (doubles as stiffener)
RIM_W = 3.0;            // wall thickness


/* [Logger mount — 92.5 (X) x 149 (Y) M3 pattern on raised bosses] */
LOGGER_DX     = 92.5;   // hole-centre spacing across X
LOGGER_DY     = 149;    // hole-centre spacing along Y (along tube)
LOGGER_HOLE_D = 3.4;    // M3 clearance — NYLON or BRASS bolts only
BOSS_OD       = 9;
BOSS_H        = 5.0;    // logger sits proud — washer/airflow (kept < RIM_H so
                         // the logger drops inside the rim)
LN_AF         = 5.5;    // M3 hex nut across-flats (logger)
LN_DEPTH      = 3.0;    // logger nut pocket depth in plate bottom


/* [Lightening — hex lattice through the plate field] */
LIGHTEN      = true;    // false = solid plate
HEX_R        = 8.0;     // hex cell circumradius (16 mm across corners)
HEX_W        = 2.5;     // web wall between cells
BORDER       = 6.0;     // solid frame kept inside the rim
BOSS_KEEP    = 9.0;     // solid pad radius around each logger boss/nut
CLAMP_KEEP_X = 64;      // solid band over each clamp station (X)
CLAMP_KEEP_Y = 44;      // solid band over each clamp station (Y)


/* [Branding] */
BRAND_DEPTH = 1.0;


/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
BORE_R      = BORE_D / 2;          // 11.2
OUTER_R     = BORE_R + WALL;       // 14.2  — also the plate bottom Z
HALF_SP     = CLAMP_SPACING / 2;   // 65    — jaw Y positions
PLAT_OV     = 0.6;                 // plate sinks into jaw/ear tops so curved
                                    // crown meets it as a SOLID overlap, not a
                                    // tangent line (line contact = non-manifold)
PLAT_BOT_Z  = OUTER_R;             // 14.2  — nominal plate underside / jaw crown
PLAT_TOP_Z  = OUTER_R + PLAT_T;    // 19.2  — plate top face


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

// half-cylinder along Y axis, sign > 0 = upper (+Z) half, sign < 0 = lower
module half_cyl(r, len, sign) {
    intersection() {
        rotate([-90, 0, 0])
            translate([0, 0, -len/2])
                cylinder(r = r, h = len);
        translate([-r - e, -len/2 - e, sign > 0 ? 0 : -r - e])
            cube([2*(r + e), len + 2*e, r + e]);
    }
}

// tube bore (full cylinder along Y), used by both jaw and saddle
module bore(len) {
    rotate([-90, 0, 0])
        translate([0, 0, -len/2 - e])
            cylinder(d = BORE_D, h = len + 2*e);
}

// Hex lattice cutter.  Places ONLY whole hexes whose centre lies in the
// allowed field (inside the rim frame, clear of boss pads and clamp bands),
// so no hole is clipped into a knife-edge sliver — keeps the result a clean
// 2-manifold and leaves solid material wherever load is carried.
module lighten_cut() {
    z0    = PLAT_BOT_Z - PLAT_OV - e;
    hgt   = PLAT_T + PLAT_OV + 2*e;
    Rh    = HEX_R - HEX_W / sqrt(3);       // hole size leaving a HEX_W web
    xstep = 1.5 * HEX_R;
    ystep = sqrt(3) * HEX_R;
    nx    = ceil(PLAT_X / (2*xstep)) + 1;
    ny    = ceil(PLAT_Y / (2*ystep)) + 1;
    halfx = PLAT_X/2 - (RIM_W + BORDER) - HEX_R;   // whole hex must fit inside
    halfy = PLAT_Y/2 - (RIM_W + BORDER) - HEX_R;

    translate([0, 0, z0])
        for (i = [-nx : nx]) for (j = [-ny : ny]) {
            cx = i*xstep;
            cy = j*ystep + (i % 2 != 0 ? ystep/2 : 0);

            in_border  = abs(cx) <= halfx && abs(cy) <= halfy;
            clear_boss = min([ for (sx = [-1, 1]) for (sy = [-1, 1])
                               norm([cx - sx*LOGGER_DX/2,
                                     cy - sy*LOGGER_DY/2]) ])
                         >= BOSS_KEEP + HEX_R;
            clear_clamp = abs(cx) > CLAMP_KEEP_X/2 + HEX_R
                       || min(abs(cy - HALF_SP), abs(cy + HALF_SP))
                            > CLAMP_KEEP_Y/2 + HEX_R;

            if (in_border && clear_boss && clear_clamp)
                translate([cx, cy, 0])
                    cylinder(r = Rh, h = hgt, $fn = 6);
        }
}


// =====================================================================
// UPPER JAW BODY  (one station, centred at origin — merges into plate)
// =====================================================================
module upper_jaw() {
    // tube-hugging upper semicircle, crown reaches the plate underside
    half_cyl(OUTER_R, CLAMP_L, 1);

    // bolt ears (rise from split plane up to plate) + blend hulls to jaw
    for (sx = [-1, 1]) {
        translate([sx * BOLT_CX, 0, 0])
            rrect(EAR_XW, EAR_YW, OUTER_R, EAR_R);

        hull() {
            intersection() {
                half_cyl(OUTER_R, EAR_YW, 1);
                translate([sx > 0 ? 0 : -(OUTER_R + e), -EAR_YW/2, 0])
                    cube([OUTER_R + e, EAR_YW, OUTER_R + e]);
            }
            translate([sx * BOLT_CX, 0, 0])
                rrect(EAR_XW, EAR_YW, e, EAR_R);
        }
    }
}


// =====================================================================
// PLATFORM  (plate + integrated upper jaws + logger bosses)
// =====================================================================
module platform() {
    difference() {
        union() {
            // ---- flat base plate (sunk PLAT_OV into the jaws/ears) ----
            translate([0, 0, PLAT_BOT_Z - PLAT_OV])
                rrect(PLAT_X, PLAT_Y, PLAT_T + PLAT_OV, PLAT_R);

            // ---- 1 cm retaining rim around the logger ----
            translate([0, 0, PLAT_TOP_Z])
                difference() {
                    rrect(PLAT_X, PLAT_Y, RIM_H, PLAT_R);
                    translate([0, 0, -e])
                        rrect(PLAT_X - 2*RIM_W, PLAT_Y - 2*RIM_W,
                              RIM_H + 2*e, max(PLAT_R - RIM_W, 1));
                }

            // ---- integrated upper jaws at the two stations ----
            for (sy = [-1, 1])
                translate([0, sy * HALF_SP, 0])
                    upper_jaw();

            // ---- logger bosses on plate top ----
            for (sx = [-1, 1]) for (sy = [-1, 1])
                translate([sx * LOGGER_DX/2, sy * LOGGER_DY/2, PLAT_TOP_Z - e])
                    cylinder(d = BOSS_OD, h = BOSS_H + e);
        }

        // ---- tube bores (one per station) ----
        for (sy = [-1, 1])
            translate([0, sy * HALF_SP, 0])
                bore(CLAMP_L);

        // ---- clamp bolts: through-hole + head counterbore in plate top ----
        for (sy = [-1, 1]) for (sx = [-1, 1])
            translate([sx * BOLT_CX, sy * HALF_SP, 0]) {
                translate([0, 0, -e])
                    cylinder(d = CB_BOLT_D, h = PLAT_TOP_Z + 2*e);
                translate([0, 0, PLAT_TOP_Z - CB_HEAD_H])
                    cylinder(d = CB_HEAD_D, h = CB_HEAD_H + e);
            }

        // ---- logger bolts: through boss+plate + nut pocket below ----
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx * LOGGER_DX/2, sy * LOGGER_DY/2, 0]) {
                translate([0, 0, PLAT_BOT_Z - e])
                    cylinder(d = LOGGER_HOLE_D, h = PLAT_T + BOSS_H + 2*e);
                translate([0, 0, PLAT_BOT_Z - e])
                    cylinder(d = LN_AF / cos(30), h = LN_DEPTH + e, $fn = 6);
            }

        // ---- branding engraved into +X outer rim face ----
        // Viewer at +X looking -X, up +Z.  rotate([90,0,90]) sends the glyph
        // reading direction -> +Y (viewer's right) and the extrude -> +X
        // (toward the viewer), so NO mirror is needed — glyphs face out and
        // read correctly.  Plane sunk BRAND_DEPTH into the wall, 1 mm proud.
        translate([PLAT_X/2 - BRAND_DEPTH, 0, PLAT_TOP_Z + RIM_H/2])
            rotate([90, 0, 90])
                linear_extrude(height = BRAND_DEPTH + 1)
                    text("AuPt Industries", size = 6, font = "Helvetica",
                         halign = "center", valign = "center");

        // ---- hex lattice lightening (plate field only) ----
        if (LIGHTEN) lighten_cut();
    }
}


// =====================================================================
platform();
