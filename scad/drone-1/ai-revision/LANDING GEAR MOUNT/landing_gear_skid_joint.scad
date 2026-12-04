// =====================================================================
// ARRIS M900  -  Landing Gear Skid Joint  (rev 2)
// =====================================================================
// THREE-tube joint at the bottom of each landing leg:
//   1. STRUT -- the angled 20 mm leg tube coming down from
//      landing_gear_strut_socket.scad (rev 4) ENTERS a blind socket at
//      STRUT_ANGLE (60 deg default), retained by 2 radial set screws.
//   2. SKID  -- the horizontal 20 mm ground/landing tube passes
//      THROUGH a full-length split pinch clamp, perpendicular to the
//      strut plane.
//   3. CROSS -- the 20 mm cross-brace tube to the opposite skid sits
//      in a second split clamp, perpendicular to the skid, OFFSET
//      35 mm along the skid from the strut station (a cross tube in
//      the strut's own plane would intersect the strut ~40 mm from
//      the hub -- geometrically impossible; the offset resolves it).
// PRINT TWO: the part is fore-aft symmetric, so the same STL serves
// the left skid and (rotated 180 deg about vertical) the right skid.
//
// !! TUBE-SPEC FLAG:  CLAUDE.md lists the cross-brace tube as 24/26 mm
//    3K CF; user specified 20 mm.  CROSS_TUBE_OD is independent.
// !! ANGLE FLAG:  STRUT_ANGLE must match the real leg splay AND the
//    SOCKET_ANGLE printed into the top strut socket -- verify both
//    against the airframe before printing two.
//
// PRINT  As modeled: skid clamp lying on the bed (part is clipped
//        flat at Z = -14, giving the skid barrel a 1 mm chord flat
//        that doubles as a ground wear pad), strut socket rising at
//        60 deg (even more self-supporting than the old 45 deg),
//        cross clamp horizontal on its support pillar.  Light
//        supports ONLY: under the cross barrel's 2 mm end
//        cantilevers (|X| > 18) and under the strut-socket root cap
//        if the slicer flags it.  NOTE (rev 2): the socket's 2
//        radial set-screw bosses now protrude at only ~30 deg above
//        horizontal (they were ~45 deg pre-rev-2) since they're
//        perpendicular to a steeper STRUT_ANGLE -- their undersides
//        are a shallower, steeper overhang; allow light support dabs
//        under the set-screw bosses if the slicer flags them.  Both
//        through bores print horizontal -- plan to REAM/drill both to
//        true ID (crown sag), 100% bridge fan + slow bridges over the
//        crowns.  8 mm brim.  PETG 235/80, 0.24 mm layers, 6
//        perimeters (landing-impact loads cross the layer stack at
//        the skid pad), 40% gyroid.
//
// COORDS  Local part frame: skid axis = local Y at the origin;
//         bed/ground plane at local Z = -14; strut axis rises in the
//         X = 0... (XZ) plane toward +X/+Z at STRUT_ANGLE from
//         horizontal; cross-clamp axis = local X at
//         [*, CROSS_Y, CROSS_AXIS_Z].  +X points inboard (toward the
//         drone's centreline), -X outboard.
//
// HARDWARE  ALL fasteners brass or aluminum -- NO steel, NO zinc
//           (magnetometer hygiene; this joint carries the gradiometer
//           cross brace).  Per part:
//             2x M3x16 brass bolts, skid pinch (vertical, head in a
//               counterbore on the bottom face, insert set from the
//               ear-boss top face; capture envelope is 17 mm --
//               M3x20 would poke ~3 mm proud of the boss).
//             2x M3x18 brass bolts, cross pinch (horizontal).
//             2x M3x10 brass set screws, strut retention -- SNUG
//               TORQUE ONLY onto the carbon tube.
//             6x M3 brass heat-set inserts (4.0 mm OD x 5.7 mm).
//           Inserts protrude ~0.95 mm into 2.5 mm pinch gaps where
//           lobes are 4.75 mm thick -- harmless, ~0.4 mm closure used.
//
// DEVIATION  Branding at 3.4 mm cap, single line, on the +Y face of
//            the cross-clamp pillar (no face fits the house 6-7 mm
//            line; the only fully solid band on that face is the
//            strip above the skid-bore crown).
//
// rev 2: STRUT_ANGLE 45 -> 60 deg to match landing_gear_strut_socket
//        rev 4 (user request); set-screw boss overhang note added to
//        PRINT block.
//
// AuPt Industries LLC - rev 2 - 2026-07-09
// =====================================================================


/* [Tubes -- see TUBE-SPEC FLAG in header] */
STRUT_TUBE_OD = 20;             // angled leg tube OD
SKID_TUBE_OD  = 20;             // horizontal landing/ground tube OD
CROSS_TUBE_OD = 20;             // cross-brace tube OD (CLAUDE.md says 26 -- flagged)
TUBE_CLEAR    = 0.4;            // diametral FDM clearance, all bores


/* [Skid clamp -- axis = local Y] */
SKID_CLAMP_OD = 30;
SKID_Y0       = -25;            // clamp start (aft)
SKID_Y1       = 50;             // clamp end (fore) -- FLUSH with the pillar's
                                 // +Y face.  Do not extend past it: the brand
                                 // text engraves into that composite face, and
                                 // a barrel running beyond it swallows the
                                 // central glyphs as enclosed internal voids
SKID_EAR_POS  = [-15, 15];      // pinch stations along Y, straddling the strut
BED_Z         = -14;            // flat-clip plane: 1 mm chord off the barrel
                                 // bottom = print base + ground wear pad


/* [Strut socket -- blind, tube enters here] */
STRUT_ANGLE   = 60;             // deg from horizontal -- match the top socket!
                                 // rev 2: 45 -> 60 to match strut_socket rev 4
STRUT_SOCK_OD = 30;
STRUT_SOCK_L  = 40;             // along its own axis
STRUT_ROOT_T  = 10;             // axis distance from skid axis to the buried
                                 // root cap -- keeps the cap inside the hub
STRUT_BORE_START = 10;          // bore begins this far up the socket (local),
                                 // leaving a solid floor; tube tip stops well
                                 // clear of the skid bore
SET_Z_POS     = [23, 35];       // set-screw bosses along the socket (local)
SET_BOSS_D    = 10;
SET_BOSS_PROUD= 4;
SET_HOLE_D    = 3.4;            // set-screw pass-through below the insert


/* [Cross clamp -- axis = local X, offset along the skid] */
CROSS_CLAMP_OD = 30;
CROSS_CLAMP_L  = 40;
CROSS_Y        = 35;            // offset along skid from the strut station
CROSS_AXIS_Z   = 30;            // stacked directly above the skid tube
CROSS_EAR_POS  = [-10, 10];     // pinch stations along X


/* [Pinch slots + ears -- brass bolts + brass inserts, NO STEEL] */
SLOT_W           = 2.5;
EAR_BOSS_D       = 12;
EAR_THICK        = 8;
EAR_HOLE_D       = 3.6;         // M3 clearance
EAR_INSERT_D     = 4.2;         // M3 brass heat-set pilot
EAR_INSERT_DEPTH = 6.0;
HEAD_CBORE_D     = 6.5;         // skid-bolt head recess in the bottom face
HEAD_CBORE_H     = 3.5;         // 0.5 deeper than the 3 mm head: keeps the
                                 // brass heads below the PETG ground wear pad


/* [Pillar under the cross clamp] */
PILLAR_W = 36;                  // X extent (limits cross-barrel cantilever;
                                 // also gives the branding a wide flat face)
PILLAR_L = 30;                  // Y extent, centred on CROSS_Y -- matches the
                                 // cross barrel's full 30 mm footprint so its
                                 // underside is backed along all of Y (print-
                                 // checker: 16 left unsupported side bands)


/* [Branding] */
BRAND_TEXT  = "AuPt Industries";
BRAND_FONT  = "Helvetica";
BRAND_SIZE  = 3.2;              // rev1: single line, see header DEVIATION.
                                 // Text must stay inside the pillar face's
                                 // FLAT window (|X| < PILLAR_W/2 - corner r):
                                 // glyphs spilling onto the rounded corners
                                 // leave floating cut slivers in the mesh
BRAND_DEPTH = 1.2;
BRAND_Z     = 13;               // line height on the pillar +Y face -- MUST
                                 // stay above the skid-bore crown (z > 10.4):
                                 // the skid bore tunnels through this face,
                                 // so lower text would engrave into the open
                                 // bore mouth (floating letter fragments)


/* [Rendering] */
$fn = 96;
e = 0.01;


// -------- derived --------
STRUT_BORE_D = STRUT_TUBE_OD + TUBE_CLEAR;
SKID_BORE_D  = SKID_TUBE_OD  + TUBE_CLEAR;
CROSS_BORE_D = CROSS_TUBE_OD + TUBE_CLEAR;
SKID_L       = SKID_Y1 - SKID_Y0;
// strut socket root centre, in part coords
STRUT_ROOT   = [STRUT_ROOT_T*cos(STRUT_ANGLE), 0,
                STRUT_ROOT_T*sin(STRUT_ANGLE)];


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

// place children in the strut socket's local frame (Z = 0 at the
// buried root cap, +Z up the socket axis)
module strut_frame() {
    translate(STRUT_ROOT) rotate([0, 90 - STRUT_ANGLE, 0])
        children();
}


// =====================================================================
// SKID CLAMP -- slot opens OUTBOARD (-X); lobes split top/bottom with
// VERTICAL pinch bolts (head below, insert above).  The +X barrel
// half, fused to the hub and pillar, is the hinge.  Ear bosses grow
// straight off the bed -- zero overhang.
// =====================================================================
module skid_clamp_pos() {
    translate([0, SKID_Y0, 0]) rotate([-90, 0, 0])
        cylinder(d = SKID_CLAMP_OD, h = SKID_L);
    for (ey = SKID_EAR_POS)
        translate([-SKID_CLAMP_OD/2, ey, -15])
            cylinder(d = EAR_BOSS_D, h = 15 + EAR_THICK/2 + 2);
}

module skid_clamp_neg() {
    // Through bore
    translate([0, SKID_Y0 - e, 0]) rotate([-90, 0, 0])
        cylinder(d = SKID_BORE_D, h = SKID_L + 2*e);
    // Full-length slot, -X side, horizontal plane through the axis
    translate([-(SKID_CLAMP_OD/2 + EAR_BOSS_D/2 + 2), SKID_Y0 - e, -SLOT_W/2])
        cube([SKID_CLAMP_OD/2 + EAR_BOSS_D/2 + 2, SKID_L + 2*e, SLOT_W]);
    // Vertical pinch-bolt holes: head counterbore in the bottom face,
    // clearance up through the fixed lower column, insert pilot cut
    // downward from the ear-boss top face (insert lives in the upper
    // flexing lobe)
    for (ey = SKID_EAR_POS) {
        translate([-SKID_CLAMP_OD/2, ey, BED_Z - e])
            cylinder(d = HEAD_CBORE_D, h = HEAD_CBORE_H + e);
        translate([-SKID_CLAMP_OD/2, ey, BED_Z - e])
            cylinder(d = EAR_HOLE_D, h = 14 + e);   // up to the slot plane
        translate([-SKID_CLAMP_OD/2, ey, 0])
            cylinder(d = EAR_INSERT_D, h = EAR_INSERT_DEPTH + 2*e);
    }
}


// =====================================================================
// STRUT SOCKET -- blind: the leg tube inserts STRUT_SOCK_L -
// STRUT_BORE_START deep and lands on a solid floor.  Two radial
// set-screw bosses on the up-outboard face (local -X), same pattern
// as the rev 3 top socket.
// =====================================================================
module strut_socket_pos() {
    strut_frame() {
        cylinder(d = STRUT_SOCK_OD, h = STRUT_SOCK_L);
        for (sz = SET_Z_POS)
            translate([0, 0, sz])
                rotate([0, -90, 0])
                    cylinder(d = SET_BOSS_D,
                             h = STRUT_SOCK_OD/2 + SET_BOSS_PROUD);
    }
}

module strut_socket_neg() {
    strut_frame() {
        translate([0, 0, STRUT_BORE_START])
            cylinder(d = STRUT_BORE_D,
                     h = STRUT_SOCK_L - STRUT_BORE_START + e);
        for (sz = SET_Z_POS)
            translate([-(STRUT_SOCK_OD/2 + SET_BOSS_PROUD + e), 0, sz])
                rotate([0, 90, 0]) {
                    cylinder(d = EAR_INSERT_D, h = EAR_INSERT_DEPTH + e);
                    cylinder(d = SET_HOLE_D,
                             h = STRUT_SOCK_OD/2 + SET_BOSS_PROUD
                                 - STRUT_BORE_D/2 + 2*e);
                }
    }
}


// =====================================================================
// CROSS CLAMP -- horizontal barrel along X above the skid, slot opens
// UP, ear bosses ride on top (axes parallel to the barrel = self-
// supporting), pinch bolts along Y.  Lower barrel half + pillar =
// fixed jaw.
// =====================================================================
module cross_clamp_pos() {
    translate([-CROSS_CLAMP_L/2, CROSS_Y, CROSS_AXIS_Z])
        rotate([0, 90, 0])
            cylinder(d = CROSS_CLAMP_OD, h = CROSS_CLAMP_L);
    for (ex = CROSS_EAR_POS)
        translate([ex - EAR_THICK/2, CROSS_Y, CROSS_AXIS_Z + CROSS_CLAMP_OD/2])
            rotate([0, 90, 0])
                cylinder(d = EAR_BOSS_D, h = EAR_THICK);
}

module cross_clamp_neg() {
    translate([-(CROSS_CLAMP_L/2 + e), CROSS_Y, CROSS_AXIS_Z])
        rotate([0, 90, 0])
            cylinder(d = CROSS_BORE_D, h = CROSS_CLAMP_L + 2*e);
    translate([-(CROSS_CLAMP_L/2 + e), CROSS_Y - SLOT_W/2, CROSS_AXIS_Z])
        cube([CROSS_CLAMP_L + 2*e, SLOT_W,
              CROSS_CLAMP_OD/2 + EAR_BOSS_D/2 + 2]);
    for (ex = CROSS_EAR_POS) {
        translate([ex, CROSS_Y - (EAR_BOSS_D/2 + 2),
                   CROSS_AXIS_Z + CROSS_CLAMP_OD/2])
            rotate([-90, 0, 0])
                cylinder(d = EAR_HOLE_D, h = EAR_BOSS_D + 4);
        translate([ex, CROSS_Y + EAR_BOSS_D/2 + e,
                   CROSS_AXIS_Z + CROSS_CLAMP_OD/2])
            rotate([90, 0, 0])
                cylinder(d = EAR_INSERT_D, h = EAR_INSERT_DEPTH);
    }
}


// =====================================================================
// PILLAR -- fuses the cross clamp to the skid clamp and the bed; its
// +Y face carries the branding.
// =====================================================================
module pillar() {
    translate([0, CROSS_Y, -15])
        rrect(PILLAR_W, PILLAR_L, 15 + CROSS_AXIS_Z, 3);
}


// =====================================================================
// SKID JOINT -- top level part
// =====================================================================
module skid_joint() {
    intersection() {
        difference() {
            union() {
                skid_clamp_pos();
                strut_socket_pos();
                cross_clamp_pos();
                pillar();
            }
            skid_clamp_neg();
            strut_socket_neg();
            cross_clamp_neg();
            // Branding, one line on the pillar +Y face, above the
            // skid-bore crown (see BRAND_Z note in the param block).
            // rotate([90,0,180]): text-right -> -X (the viewer at +Y
            // has -X on their right), text-up -> +Z, extrusion -> +Y
            // (start BRAND_DEPTH inside the face, sweep out).
            translate([0, CROSS_Y + PILLAR_L/2 - BRAND_DEPTH, BRAND_Z])
                rotate([90, 0, 180])
                    linear_extrude(height = BRAND_DEPTH + e)
                        text(BRAND_TEXT, size = BRAND_SIZE, font = BRAND_FONT,
                             halign = "center", valign = "center");
        }
        // Flat-clip at the bed plane: 1 mm chord off the skid barrel =
        // print base + ground wear pad
        translate([-200, -200, BED_Z])
            cube([400, 400, 400]);
    }
}

skid_joint();
