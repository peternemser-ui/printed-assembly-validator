include <radar_voronoi_cells.scad>   // AUTO-GENERATED Voronoi cell polygons (X,Y)
// =====================================================================
// ARRIS M900  -  CUAV Istra24 Radar Mount — VORONOI, single-piece  (rev 4)
// =====================================================================
// ONE-PIECE organic pinch clamp that grips the 26 mm OD carbon-fibre
// cross-brace tube and carries the Istra24 radar below it on a
// Voronoi-perforated plate.  Antenna face points DOWN for altimetry.
//
// rev 4: radar payload rotated 90 deg about Z (RADAR_ROT) so the radar
//   LONG axis now runs ACROSS the tube (along X) instead of along it.
//   The plate, Voronoi field, radar bolt pattern, cable slot and branding
//   all spin together; the collar / ears / bore / pinch stay tube-aligned.
//   Set RADAR_ROT = 0 to revert to the rev 3 lengthwise orientation.
//
// rev 3: pinch fastener changed M4 x 30 -> M3 x 16 (or M3 x 20) to suit
//   hardware on hand.  The ear span is now DERIVED from BOLT_L so the
//   short bolt always reaches the insert with a constant ~5 mm of thread
//   engagement — set BOLT_L = 16 or 20 in the Customizer and the knobs
//   reposition automatically.  Ear-knob radius trimmed 6 -> 4 mm so the
//   narrower knobs stay cleanly separated by the pinch slit.
//
// rev 2 (was a 2-piece body+cap clamshell): collapsed to a SINGLE part.
//   A full collar with a top pinch slit + two organic ear knobs squeezed
//   by ONE horizontal bolt clamps the tube — no separate cap.  All
//   corners/edges softened: toroidal collar ends, blobby hull ear lobes,
//   a flared organic neck into a barrel-edged plate, fatter cell rounding.
//
// SLIDE the clamp onto the tube end, position, then pinch the bolt.
//
// ===== ISTRA24 DIMENSIONS (user blueprint, mm) =====================
//   Body face:        81.39 x 50.8  (R1.75 tab corners)
//   Overall w/ tabs:  93.66
//   Body thickness:   17  (hangs below the plate)
//   Tab hole pattern: 81.39 (long, along Y) x 35.8 (short, along X)
//   Tab hole size:    3.5 mm  (R1.75 -> M3 clearance)
// ===================================================================
//
// FASTENERS  1x M3 x 16 mm brass SHCS + 1x M3 brass heat-set insert
//            (pinch clamp; use M3 x 20 by setting BOLT_L = 20).  Apply a
//            non-ferrous-safe threadlock (e.g. Vibra-Tite VC-3) — it will
//            back out under vibration otherwise.
//            4x M3 x 12 mm brass SHCS + 4x M3 ALL-NYLON locknuts (radar to
//            plate).  NOTE: standard DIN 985 nylocks are STEEL-bodied — do
//            NOT use them; use all-nylon or brass-bodied nuts.
//            MAGNETIC HYGIENE — NO STEEL, NO ZINC-PLATED HARDWARE,
//            NO NEODYMIUM.  Brass / aluminium / nylon only.
//
// PRINT  Plate face DOWN on bed.  Top pinch slit + ear knobs print
//        upward (slit opens up — no support there).  The closed top of
//        the 26 mm bore is a horizontal bridge: enable LIGHT support
//        INSIDE THE BORE ONLY (this is the one trade vs. the 2-piece
//        clamshell).  The bore also prints with mild layer stepping near
//        its equator — ream / light-sand to a 26 mm slip fit before
//        assembly; the pinch takes up the remaining clearance.  5 mm brim.
//        PETG 235/80, 0.24 mm layers, 3 perimeters, 30 % gyroid.
//
// COORDS  +X drone right, +Y drone forward (along tube axis), +Z up.
//         Z = 0 at tube centreline.
//
// Voronoi field: radar_voronoi_cells.scad (regenerate with gen_voronoi.py).
//
// Peter Freedman / AuPt Industries - rev 4 - 2026-06-29
// =====================================================================


/* [Output] */
PART = "preview";              // "main" | "preview"


/* [Tube] */
TUBE_OD = 26;                  // cross-brace CF tube OD (mm) — DO NOT CHANGE
BORE_D  = 26.6;                // clamping bore = TUBE_OD + 0.6 mm (slide clearance;
                               //   2.5 mm slit shrinks bore ~0.8 mm so it still grips)


/* [Collar] */
WALL     = 3.5;                // radial wall around bore (3 perimeters PETG)
COLLAR_L = 34;                 // collar length along Y (tube axis)
CER      = 3.0;                // toroidal rounding radius on collar ends


/* [Pinch slit + ear knobs — single M3 bolt] */
SLIT_W    = 2.5;               // pinch gap in X, centred on X=0, opens +Z
KNOB_R    = 4.0;               // ear-knob radius (organic lobe) — trimmed for M3 span
KNOB_YW   = 20;                // ear-knob width along Y
ROOT_X    = 4.0;              // ear-root centre X — blends knob into collar
ROOT_R    = 5.0;               // ear-root radius
ROOT_Z    = 13.5;              // ear-root centre Z (near collar shoulder)
BOLT_Z    = 19;                // pinch-bolt axis height (Z)
                               // NOTE: ear-knob centre X (KNOB_X) is now DERIVED
                               //   from BOLT_L below so the span suits the bolt.


/* [M3 pinch fastener — NO STEEL, NO ZINC] */
BOLT_L       = 16;            // M3 SHCS length you have on hand: 16 or 20 mm
                             //   (drives ear span -> keeps ~5 mm insert engagement)
BOLT_D       = 3.4;          // M3 clearance through-bore (horizontal -> droop allow)
CBORE_D      = 6.0;          // M3 socket-head counterbore dia (+X knob)
CBORE_H      = 3.2;          // counterbore depth (M3 head ~3 mm + slop)
INSERT_D     = 4.6;          // M3 brass heat-set insert OD (-X knob) — verify yours
INSERT_DEPTH = 6.0;          // insert pocket depth
INSERT_ENGAGE = 5.0;         // target bolt thread engagement into the insert


/* [Radar mounting plate] */
PLATE_W = 52;                  // plate width  (X) — matches Voronoi field
PLATE_L = 96;                  // plate length (Y) — matches Voronoi field
PLATE_T = 4.5;                 // plate thickness
PLATE_R = 5;                   // plate corner radius (organic)
PLATE_EDGE = 1.3;              // barrel/roundover inset on top & bottom edges


/* [Radar orientation] */
RADAR_ROT = 90;                // payload rotation about Z (deg). 90 = radar long
                               //   axis ACROSS the tube; 0 = along the tube.


/* [Istra24 radar bolts — VERIFY against your unit with calipers] */
RADAR_BOLT_DY = 81.39;         // long-axis hole spacing (along Y)
RADAR_BOLT_DX = 35.8;          // short-axis hole spacing (along X)
RADAR_BOLT_D  = 3.5;           // M3 clearance
RCBORE_D      = 6.0;           // M3 SHCS head + slop
RCBORE_H      = 3.0;           // counterbore depth (plate TOP face)


/* [Cable routing] */
CABLE_SLOT = true;             // open a routing slot at +Y plate end
CABLE_W    = 8;                // slot width (X)
CABLE_Y_IN = 44;               // slot inner end (Y)


/* [Organic neck — collar-to-plate flare] */
NECK_TOP_W = 26;               // neck width (X) where it meets the collar
NECK_BOT_W = 30;               // neck width (X) where it meets the plate
NECK_BOT_L = 28;               // neck length (Y) — kept inside COLLAR_L so it
                               //   never reaches the bore mouth / tube path
NECK_R     = 6;                // neck corner radius


/* [Voronoi lightening] */
PLATE_BORDER  = 4.0;           // solid border kept around the whole plate
CELL_ROUND    = 1.8;           // fat organic corner rounding on cells
BOSS_KEEP_R   = 7.0;           // solid radius kept around each radar bolt boss
COLLAR_KEEP_W = 34;            // solid band width  (X) under collar/neck
COLLAR_KEEP_L = 40;            // solid band length (Y) under collar/neck
CABLE_KEEP    = 3.0;           // solid margin kept around the cable slot
MIN_RIB       = 1.8;           // delete any solid rib/spike thinner than this (mm)


/* [Branding] */
BRAND_TEXT  = "AuPt";          // short form — limited plate space (was "AuPt Industries")
BRAND_SIZE  = 6.0;             // cap height (mm)
BRAND_DEPTH = 1.0;


/* [Preview] */
SHOW_REF = true;               // ghost tube + ghost radar in preview
REF_TUBE_LEN = 120;


/* [Rendering] */
$fn = 96;
e   = 0.01;


// =====================================================================
// DERIVED
// =====================================================================
BORE_R      = BORE_D / 2;              // 13.2
OUTER_R     = BORE_R + WALL;           // 16.7
OUTER_D     = 2 * OUTER_R;             // 33.4
LOWER_BOT_Z = -OUTER_R;                // -16.7  (lowest point of collar)
SLIT_TOP_Z  = BOLT_Z + KNOB_R + 1;     // slit cut reaches above the knobs

// Ear span derived from the bolt length: the bolt spans outer-face-to-insert,
// so outer-to-outer width = BOLT_L + CBORE_H + (INSERT_DEPTH - INSERT_ENGAGE).
// This holds the thread engagement at INSERT_ENGAGE for any BOLT_L (16 or 20).
KNOB_OUT_X  = (BOLT_L + CBORE_H + INSERT_DEPTH - INSERT_ENGAGE) / 2;  // outer face X
KNOB_X      = KNOB_OUT_X - KNOB_R;     // ear-knob centre X (± from slit)

// Plate fused up into the lower collar wall; top kept 0.5 mm clear of bore.
PLATE_TOP_Z = -BORE_R - 0.5;           // -13.7
PLATE_BOT_Z = PLATE_TOP_Z - PLATE_T;   // -18.2
PLATE_MID_Z = (PLATE_TOP_Z + PLATE_BOT_Z) / 2;

// Radar long axis (81.39) along Y, short axis (35.8) along X.
RADAR_BOLT_POSITIONS = [
    [-RADAR_BOLT_DX/2, -RADAR_BOLT_DY/2],
    [ RADAR_BOLT_DX/2, -RADAR_BOLT_DY/2],
    [-RADAR_BOLT_DX/2,  RADAR_BOLT_DY/2],
    [ RADAR_BOLT_DX/2,  RADAR_BOLT_DY/2],
];


// =====================================================================
// HELPERS
// =====================================================================
module rrect2d(w, l, r) {                   // 2D rounded rect, centred
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r)])
                circle(r = r);
}

// Y-axis cylinder, radius r, length len, with toroidal rounded ends (cap).
module rounded_cyl_Y(r, len, cap) {
    rotate([-90, 0, 0])
        hull() {
            translate([0, 0, -(len/2 - cap)])
                cylinder(r = r, h = len - 2*cap);
            for (sz = [-1, 1])
                translate([0, 0, sz*(len/2 - cap)])
                    rotate_extrude()
                        translate([r - cap, 0]) circle(r = cap);
        }
}

// Y-axis rounded bar (capsule) used for the organic ear lobes.
module bar_Y(cx, cz, r, len) {
    translate([cx, 0, cz])
        rotate([-90, 0, 0])
            cylinder(r = r, h = len, center = true);
}

// 45° chamfer cone at a bore rim (origin on bore axis at the face, +Z out).
module bore_chamfer(r_bore, cham) {
    cylinder(r1 = r_bore + cham, r2 = r_bore, h = cham);
}


// ---------- Voronoi plate (2D in X,Y; barrelled and extruded in Z) ----------
module plate2d() { rrect2d(PLATE_W, PLATE_L, PLATE_R); }

module plate_safe2d() {                     // where cells are allowed
    difference() {
        offset(delta = -PLATE_BORDER) plate2d();
        for (p = RADAR_BOLT_POSITIONS)
            translate(p) circle(r = BOSS_KEEP_R);
        rrect2d(COLLAR_KEEP_W, COLLAR_KEEP_L, 4);
        translate([0, -PLATE_L/2 + 9]) rrect2d(26, 12, 3);   // solid branding pad
        if (CABLE_SLOT)                                       // solid margin round slot
            hull() {
                translate([0, CABLE_Y_IN]) circle(r = CABLE_W/2 + CABLE_KEEP);
                translate([0, PLATE_L/2])  circle(r = CABLE_W/2 + CABLE_KEEP);
            }
    }
}

// cells pre-inset in the generator (ribs present); offset only rounds corners.
module rounded_cells2d() {
    offset(r = CELL_ROUND) offset(delta = -CELL_ROUND) radar_voronoi_cells_2d();
}
module perforations2d() {
    intersection() { rounded_cells2d(); plate_safe2d(); }
}

// Final hole pattern with a guaranteed minimum rib width: take the solid
// (plate minus raw perforations) and morphologically OPEN it (erode then
// dilate by MIN_RIB/2) so every solid rib/spike thinner than MIN_RIB is
// deleted — the holes are whatever the cleaned solid no longer covers.
module plate_holes2d() {
    difference() {
        plate2d();
        offset(delta = MIN_RIB/2) offset(delta = -MIN_RIB/2)
            difference() { plate2d(); perforations2d(); }
    }
}

// barrel-edged solid plate (rounded top & bottom edges -> organic)
module plate_solid() {
    hull() {
        translate([0, 0, PLATE_BOT_Z])
            linear_extrude(e) offset(delta = -PLATE_EDGE) plate2d();
        translate([0, 0, PLATE_MID_Z])
            linear_extrude(e) plate2d();
        translate([0, 0, PLATE_TOP_Z - e])
            linear_extrude(e) offset(delta = -PLATE_EDGE) plate2d();
    }
}


// =====================================================================
// POSITIVE GEOMETRY
// =====================================================================
module body_pos() {
    // ---- collar with toroidal rounded ends ----
    rounded_cyl_Y(OUTER_R, COLLAR_L, CER);

    // ---- organic ear knobs (one each side of the slit) ----
    for (sx = [-1, 1])
        hull() {
            bar_Y(sx*KNOB_X, BOLT_Z, KNOB_R, KNOB_YW);   // knob around bolt
            bar_Y(sx*ROOT_X, ROOT_Z, ROOT_R, KNOB_YW);   // root blends to collar
        }

    // ---- organic neck: flared skirt rising from the plate up into the
    //      lower collar wall (wide at the plate, narrowing into the collar) ----
    hull() {
        translate([0, 0, PLATE_TOP_Z])
            linear_extrude(e) rrect2d(NECK_BOT_W, NECK_BOT_L, NECK_R);
        translate([0, 0, PLATE_TOP_Z + 8])          // taller neck -> gentler load transfer
            linear_extrude(e) rrect2d(NECK_TOP_W, NECK_BOT_L, NECK_R);
    }

    // ---- Voronoi radar plate (rotated about Z to set radar axis vs tube) ----
    rotate([0, 0, RADAR_ROT])
    difference() {
        plate_solid();
        translate([0, 0, PLATE_BOT_Z - e])
            linear_extrude(height = PLATE_T + 2*e) plate_holes2d();
    }
}


// =====================================================================
// NEGATIVE GEOMETRY
// =====================================================================
module body_neg() {
    // ---- tube bore — cut the FULL part length so the 26 mm tube passes
    //      straight through with nothing (neck/plate) intruding into its
    //      path.  Over the collar this is the clamp bore; beyond it, it is
    //      the through-clearance that turns the neck into a clean saddle. ----
    rotate([-90, 0, 0])
        translate([0, 0, -(PLATE_L/2 + e)])
            cylinder(d = BORE_D, h = PLATE_L + 2*e);

    // ---- bore entry chamfers (both Y ends) ----
    rotate([-90, 0, 0]) translate([0, 0, -(COLLAR_L/2)]) bore_chamfer(BORE_R, 1.5);
    rotate([ 90, 0, 0]) translate([0, 0, -(COLLAR_L/2)]) bore_chamfer(BORE_R, 1.5);

    // ---- top pinch slit (severs top wall + ears, hinge stays at bottom) ----
    translate([-SLIT_W/2, -(COLLAR_L/2 + e), 0])
        cube([SLIT_W, COLLAR_L + 2*e, SLIT_TOP_Z + e]);

    // ---- M3 pinch bolt: through-hole + head counterbore + insert pocket ----
    translate([-(KNOB_OUT_X + e), 0, BOLT_Z])              // through-hole
        rotate([0, 90, 0]) cylinder(d = BOLT_D, h = 2*(KNOB_OUT_X + e));
    translate([KNOB_OUT_X + e, 0, BOLT_Z])                 // head counterbore (+X)
        rotate([0, -90, 0]) cylinder(d = CBORE_D, h = CBORE_H + e);
    translate([-(KNOB_OUT_X + e), 0, BOLT_Z])              // insert pocket (-X)
        rotate([0, 90, 0]) cylinder(d = INSERT_D, h = INSERT_DEPTH + e);

    // ---- payload negatives: spin with the plate (RADAR_ROT) ----
    rotate([0, 0, RADAR_ROT]) {
        // radar M3 holes + top counterbores
        for (p = RADAR_BOLT_POSITIONS) {
            translate([p[0], p[1], PLATE_BOT_Z - e])
                cylinder(d = RADAR_BOLT_D, h = PLATE_T + 2*e);
            translate([p[0], p[1], PLATE_TOP_Z - RCBORE_H])
                cylinder(d = RCBORE_D, h = RCBORE_H + e);
        }

        // cable routing slot at the long-axis end
        if (CABLE_SLOT)
            hull() {
                translate([0, CABLE_Y_IN, PLATE_BOT_Z - e])
                    cylinder(d = CABLE_W, h = PLATE_T + 2*e);
                translate([0, PLATE_L/2 + e, PLATE_BOT_Z - e])
                    cylinder(d = CABLE_W, h = PLATE_T + 2*e);
            }

        // branding on plate top, long-axis end (visible from above)
        translate([0, -PLATE_L/2 + 9, PLATE_TOP_Z - BRAND_DEPTH])
            linear_extrude(height = BRAND_DEPTH + e)
                text(BRAND_TEXT, size = BRAND_SIZE, font = "Helvetica",
                     halign = "center", valign = "center");
    }
}


// =====================================================================
// MAIN
// =====================================================================
module radar_clamp() {
    difference() { body_pos(); body_neg(); }
}


// =====================================================================
// REFERENCE GHOSTS  (preview only — never exported)
// =====================================================================
module ref_ghosts() {
    color([0.05, 0.05, 0.05, 0.30])               // tube
        rotate([-90, 0, 0])
            translate([0, 0, -REF_TUBE_LEN/2])
                cylinder(d = TUBE_OD, h = REF_TUBE_LEN);
    color([0.20, 0.35, 0.55, 0.25])               // radar body, hung below
        rotate([0, 0, RADAR_ROT])
            translate([0, 0, PLATE_BOT_Z - 17/2])
                cube([50.8, 93.66, 17], center = true);
}


// =====================================================================
// RENDER
// =====================================================================
if (PART == "main") {
    radar_clamp();
} else {
    color("#f2a620") radar_clamp();
    if (SHOW_REF) ref_ghosts();
}
