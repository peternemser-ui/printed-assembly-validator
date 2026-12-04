// =====================================================================
// ARRIS M900  -  Data-Logger Platform, integrated clamp  (rev 2)
// =====================================================================
// One-piece logger platform that SLIDES onto and CLAMPS to a single
// 20 mm OD CF tube.  Replaces the old two-part tray + separate clamps
// (data-logger-tray_AI rev 1 + data-logger-clamp-20_AI rev 1): the
// platform body now forms the UPPER clamp jaw at two stations spaced
// CLAMP_SPACING apart, and two small bolt-on SADDLES close each jaw.
// Logger bolts to four raised bosses, 92.5 (X) x 149 (Y) M3 pattern.
//
// rev 2  (2026-07-25)  LOGGER MOUNT — M3 BRASS HEAT-SET INSERTS replace
//   the rev-1 captive hex NUT RECESSES.  The Ø6.35 AF x 3 mm hex pockets
//   in the plate underside are gone; each of the four logger positions is
//   now a round insert bore with a FUNNEL lead-in so the insert self-
//   centres and presses in square.  The logger now bolts down from above
//   with no nut to hold underneath — which matters because the plate
//   underside is unreachable once the platform is clamped to the tube.
//   Bolt drops from M3x20-ish to M3x12.
//   Also fixes a rev-1 defect at the same four positions: the bores were
//   started at PLAT_BOT_Z when the plate is actually drawn PLAT_OV lower,
//   so a 0.6 mm skin of plastic sealed every logger hole and nut pocket
//   shut.  All four now break out cleanly at the real underside.
//   Clamp stations are UNCHANGED
//   (still M3x30 brass SHCS, head counterbored in the plate top, nylock
//   in the saddle), so the rev-1 saddles still fit — no reprint needed.
//
// COMPANION FILE  data-logger-saddle_AI.scad  (print 2).  The clamp
//   params below marked "MUST MATCH SADDLE" have to stay identical in
//   both files or the saddle will not bolt up: BORE_D, WALL, CLAMP_L,
//   EAR_XW/YW/R, BOLT_CX, CB_BOLT_D.
//
// FASTENERS  Clamp (per station, 2 stations = 4 total) — UNCHANGED:
//              2x M3 x 30 mm brass SHCS + 2x M3 brass hex nylocks
//              (head counterbored flush in plate top, nylock trapped in
//               saddle bottom — close the clamp BEFORE fitting logger)
//            Logger mount:
//              4x M3 x 12 mm brass or nylon SHCS, threading straight
//                down into
//              4x M3 x 5 mm BRASS heat-set inserts, melted into the
//                PLATE UNDERSIDE at each boss position.  Engagement
//                ~5 mm.  The bore stays open at the underside, so an
//                over-long bolt simply protrudes — it cannot bottom out.
//                Push each insert in until it stops: the bore steps
//                Ø4.0 -> Ø3.4 at the top of the seat, which sets install
//                depth automatically AND gives the insert a hard
//                shoulder, so tightening the logger bolt pulls the brass
//                UP into the step instead of relying on knurl grip
//                alone.  Seated, the insert sits ~0.7 mm recessed from
//                the plate underside — nothing proud, nothing to foul.
//            MAGNETIC HYGIENE — brass/nylon only.  NO STEEL INSERTS,
//            NO ZINC-PLATED HARDWARE.
//
// PRINT  INVERTED: rim/logger side DOWN on the bed, clamp grooves
//        facing UP (the load-bearing jaws print as clean valleys, and
//        the four logger insert bores open UPWARD — straight walls, no
//        support, which is what the heat-set inserts want).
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
// Peter Freedman / AuPt Industries - rev 2 - 2026-07-25
// =====================================================================


/* [Tube] */
TUBE_OD = 20;           // DO NOT CHANGE — sub-arm CF tube OD
BORE_D  = 20.4;         // +0.4 mm clearance, house convention   (MUST MATCH SADDLE)


/* [Clamp body] */
WALL    = 3.0;          // MUST MATCH SADDLE
CLAMP_L = 30;           // grip length per station (1.5x tube OD) (MUST MATCH SADDLE)
EAR_XW  = 11;           // bolt-ear width in X   (MUST MATCH SADDLE)
EAR_YW  = 14;           // bolt-ear width in Y   (MUST MATCH SADDLE)
EAR_R   = 3.0;          // MUST MATCH SADDLE


/* [Clamp stations along tube] */
CLAMP_SPACING = 130;    // two jaws at Y = +/-65 — wide anti-rock baseline


/* [Clamp fasteners — M3 brass, NO STEEL, NO ZINC] */
BOLT_CX     = 20;       // ear centres in X; inner edge 14.5 > OUTER_R 13.2 ok (MUST MATCH SADDLE)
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
LOGGER_HOLE_D = 3.4;    // M3 clearance above the insert — bolt overrun path
BOSS_OD       = 9;
BOSS_H        = 5.0;    // logger sits proud — washer/airflow (kept < RIM_H so
                         // the logger drops inside the rim)


/* [Logger M3 threaded inserts — heat-set BRASS, non-magnetic] */
// rev 2: replaces the rev-1 hex nut recess.  Bore opens at the PLATE
// UNDERSIDE, which faces UP in the inverted print orientation — clean
// vertical walls, no support, ideal for heat-setting.
LN_INSERT_LEN     = 5.0;   // your M3 x 5 mm insert length
LN_INSERT_HOLE_D  = 4.0;   // bore for the insert — SET TO YOUR INSERT:
                           //   heat-set = knurl OD minus ~0.1-0.2 mm (melted
                           //   plastic flows into the knurls); press-fit =
                           //   exact knurl OD.  4.0 suits a typical M3.
LN_INSERT_DEPTH   = 5.7;   // bore depth = insert + 0.7 mm so it seats flush/
                           //   below and displaced plastic has somewhere to go
LN_INSERT_CHAMFER = 0.8;   // FUNNEL lead-in at the mouth — squares and centres
                           //   the insert as it presses in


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
BORE_R      = BORE_D / 2;          // 10.2
OUTER_R     = BORE_R + WALL;       // 13.2  — also the plate bottom Z
HALF_SP     = CLAMP_SPACING / 2;   // 65    — jaw Y positions
PLAT_OV     = 0.6;                 // plate sinks into jaw/ear tops so curved
                                    // crown meets it as a SOLID overlap, not a
                                    // tangent line (line contact = non-manifold)
PLAT_BOT_Z  = OUTER_R;             // 13.2  — nominal plate underside / jaw crown
PLAT_TOP_Z  = OUTER_R + PLAT_T;    // 18.2  — plate top face
PLAT_BOT_Q  = PLAT_BOT_Z - PLAT_OV;// 12.6  — REAL underside (plate is drawn
                                    // PLAT_OV lower so it overlaps the jaws).
                                    // rev 2 fix: the rev-1 logger bores started
                                    // at PLAT_BOT_Z, leaving a 0.6 mm skin that
                                    // sealed the nut pockets shut.
PLAT_STACK  = PLAT_T + PLAT_OV;    // 5.6   — real underside to plate top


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

        // ---- logger bolts: M3 brass heat-set insert in the plate ----
        // rev 2: the hex nut recess is replaced by a round insert bore
        // opening at the plate UNDERSIDE, with a funnel lead-in.  Above the
        // insert the bore steps down to M3 clearance and runs out through
        // the boss top, so the bolt has an overrun path and cannot bottom.
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx * LOGGER_DX/2, sy * LOGGER_DY/2, 0]) {
                // insert seat, from the REAL underside up
                translate([0, 0, PLAT_BOT_Q - e])
                    cylinder(d = LN_INSERT_HOLE_D, h = LN_INSERT_DEPTH + e);
                // funnel lead-in at the mouth (press-in self-centring)
                translate([0, 0, PLAT_BOT_Q - e])
                    cylinder(d1 = LN_INSERT_HOLE_D + 2*LN_INSERT_CHAMFER,
                             d2 = LN_INSERT_HOLE_D,
                             h  = LN_INSERT_CHAMFER + e);
                // M3 clearance above the insert, out through the boss top
                translate([0, 0, PLAT_BOT_Q + LN_INSERT_DEPTH - e])
                    cylinder(d = LOGGER_HOLE_D,
                             h = PLAT_STACK + BOSS_H - LN_INSERT_DEPTH + 2*e);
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
