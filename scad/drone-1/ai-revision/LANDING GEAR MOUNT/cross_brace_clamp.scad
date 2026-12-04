// =====================================================================
// ARRIS M900  -  Cross-Brace Clamp  (rev 1)
// =====================================================================
// Receiving joint that clamps onto a 20 mm OD carbon landing-gear leg
// tube (the tube held by landing_gear_strut_socket.scad rev 3) and
// holds a second 20 mm OD carbon cross tube PERPENDICULAR to the leg,
// joining the two landing legs.  Two orthogonal slide-through split
// clamps -- leg clamp vertical, brace clamp horizontal -- fused by a
// solid bridge block that is also the print base.  PRINT TWO (one per
// leg, same part -- it is X-symmetric).
//
// !! TUBE-SPEC FLAG:  CLAUDE.md lists the cross-brace tube as 24 mm ID
//    / 26 mm OD 3K CF; the user specified 20 mm for this joint.  Both
//    bores are independent parameters -- set BRACE_TUBE_OD = 26 and
//    bump BRACE_CLAMP_OD to ~36 if the 26 mm tube is used after all.
// !! ANGLE FLAG:  clamps are modeled truly perpendicular.  If the two
//    legs are NOT parallel where the brace lands (they splay at ~45
//    deg from the frame), a perpendicular joint on both legs cannot
//    take a straight tube -- verify leg geometry before printing two.
//
// PRINT  Bridge block base + leg-clamp annulus flat on the bed, leg
//        bore VERTICAL (best hoop strength around the clamp).  The
//        brace bore prints HORIZONTAL: optional painted supports
//        inside that bore for the first article (or accept slight
//        crown sag and ream -- the split clamp closes over it).  No
//        other supports needed: the leg-clamp ear bar grows off the
//        bed and the brace barrel is self-supporting.  8 mm brim.
//        PETG 235/80, 0.24 mm layers, 5 perimeters, 40% gyroid.
//
// COORDS  Local part frame (assembly orientation set on the drone):
//         leg-clamp axis = local Z at the origin; brace-clamp axis =
//         local X at [0, AXIS_SEP, BRACE_AXIS_Z]; bridge block spans
//         between them; +Y points from leg clamp toward brace clamp.
//
// HARDWARE  ALL fasteners brass or aluminum -- NO steel, NO zinc
//           (magnetometer hygiene per CLAUDE.md; this joint carries
//           the cross brace the gradiometer hangs from, so hygiene
//           matters even more here than at the strut socket).
//             4x M3x18 brass pinch bolts + 4x M3 brass heat-set
//               inserts (4.0 mm OD x 5.7 mm long) per part.
//           Insert protrudes ~0.95 mm into the 2.5 mm pinch gap
//           (5.7 mm insert in a 4.75 mm lobe) -- harmless, the clamp
//           only needs ~0.4 mm of closure travel.
//
// DEVIATION  Branding at 4.0 mm cap height, two lines, on the -X face
//            of the bridge block (house 6-7 mm single line does not
//            fit the 30 mm-wide face).
//
// AuPt Industries LLC - rev 1 - 2026-07-09
// =====================================================================


/* [Tubes -- see TUBE-SPEC FLAG in header] */
LEG_TUBE_OD   = 20;             // landing-gear leg tube OD
BRACE_TUBE_OD = 20;             // cross-brace tube OD (CLAUDE.md says 26 -- flagged)
TUBE_CLEAR    = 0.4;            // diametral FDM clearance, both bores


/* [Clamp barrels] */
LEG_CLAMP_OD   = 30;            // leg clamp outer dia
LEG_CLAMP_L    = 40;            // leg clamp length (local Z)
BRACE_CLAMP_OD = 30;            // brace clamp outer dia
BRACE_CLAMP_L  = 40;            // brace clamp length (local X)
AXIS_SEP       = 32;            // leg axis to brace axis, centre to centre
BRACE_AXIS_Z   = 20;            // brace axis height above the bed plane


/* [Pinch slots + ears -- M3x18 brass bolts + M3 brass inserts, NO STEEL] */
SLOT_W           = 2.5;         // both clamps, full length (slide-through)
EAR_BOSS_D       = 12;
EAR_THICK        = 8;
LEG_EAR_POS      = [10, 30];    // along leg axis (local Z from the bed)
BRACE_EAR_POS    = [-10, 10];   // along brace axis (local X)
EAR_HOLE_D       = 3.6;         // M3 clearance through both lobes
EAR_INSERT_D     = 4.2;         // M3 brass heat-set pilot (4.0 OD + slop)
EAR_INSERT_DEPTH = 6.0;


/* [Bridge block] */
BRIDGE_W  = 32;                 // X extent (also the branding face width)
BRIDGE_Y0 = 0;                  // from the leg axis ...
BRIDGE_Y1 = 30;                 // ... to just shy of the brace-clamp slot
BRIDGE_H  = 31;                 // bed (Z=0) up to just below the brace slot


/* [Branding] */
BRAND_TEXT1 = "AuPt";
BRAND_TEXT2 = "Industries";
BRAND_FONT  = "Helvetica";
BRAND_SIZE  = 4.0;              // rev1: two lines on the bridge -X face
BRAND_DEPTH = 1.2;
BRAND_Y     = 15;               // line centre along the face
BRAND_Z     = [19, 12];         // line heights, top line first


/* [Rendering] */
$fn = 96;
e = 0.01;


// -------- derived --------
LEG_BORE_D   = LEG_TUBE_OD   + TUBE_CLEAR;
BRACE_BORE_D = BRACE_TUBE_OD + TUBE_CLEAR;


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}


// =====================================================================
// LEG CLAMP -- vertical barrel at the origin.  Slot opens toward -Y
// (away from the bridge); ears extend -Y with pinch bolts along X.
// The +Y half of the barrel, stiffened by the bridge, is the hinge.
// =====================================================================
module leg_clamp_pos() {
    cylinder(d = LEG_CLAMP_OD, h = LEG_CLAMP_L);
    // One continuous ear BAR from the bed to the top of the upper pinch
    // station (print-checker: discrete bosses started as flat disks in
    // free air at Z=6/Z=26 -- unprintable without supports; a bar
    // extrudes straight off the bed with zero overhang and stiffens
    // both stations).
    translate([0, -LEG_CLAMP_OD/2, 0])
        cylinder(d = EAR_BOSS_D,
                 h = LEG_EAR_POS[1] + EAR_THICK/2);
}

module leg_clamp_neg() {
    // Through bore -- the joint slides along the leg tube
    translate([0, 0, -e])
        cylinder(d = LEG_BORE_D, h = LEG_CLAMP_L + 2*e);
    // Full-length slot, -Y side, both ends open
    translate([-SLOT_W/2, -(LEG_CLAMP_OD/2 + EAR_BOSS_D/2 + 2), -e])
        cube([SLOT_W, LEG_CLAMP_OD/2 + EAR_BOSS_D/2 + 2, LEG_CLAMP_L + 2*e]);
    // Pinch-bolt holes along X; insert pilot enters from the -X face
    for (ez = LEG_EAR_POS) {
        translate([-(EAR_BOSS_D/2 + 2), -LEG_CLAMP_OD/2, ez])
            rotate([0, 90, 0])
                cylinder(d = EAR_HOLE_D, h = EAR_BOSS_D + 4);
        translate([-(EAR_BOSS_D/2 + e), -LEG_CLAMP_OD/2, ez])
            rotate([0, 90, 0])
                cylinder(d = EAR_INSERT_D, h = EAR_INSERT_DEPTH);
    }
}


// =====================================================================
// BRACE CLAMP -- horizontal barrel along X at [*, AXIS_SEP,
// BRACE_AXIS_Z].  Slot opens straight UP (+Z, away from the bridge);
// ears sit on top with pinch bolts along Y.  The lower half of the
// barrel, fused to the bridge, is the hinge / fixed jaw.
// =====================================================================
module brace_clamp_pos() {
    translate([-BRACE_CLAMP_L/2, AXIS_SEP, BRACE_AXIS_Z])
        rotate([0, 90, 0])
            cylinder(d = BRACE_CLAMP_OD, h = BRACE_CLAMP_L);
    for (ex = BRACE_EAR_POS)
        translate([ex - EAR_THICK/2, AXIS_SEP, BRACE_AXIS_Z + BRACE_CLAMP_OD/2])
            rotate([0, 90, 0])
                cylinder(d = EAR_BOSS_D, h = EAR_THICK);
}

module brace_clamp_neg() {
    // Through bore
    translate([-(BRACE_CLAMP_L/2 + e), AXIS_SEP, BRACE_AXIS_Z])
        rotate([0, 90, 0])
            cylinder(d = BRACE_BORE_D, h = BRACE_CLAMP_L + 2*e);
    // Full-length slot, +Z side, both ends open
    translate([-(BRACE_CLAMP_L/2 + e), AXIS_SEP - SLOT_W/2, BRACE_AXIS_Z])
        cube([BRACE_CLAMP_L + 2*e, SLOT_W,
              BRACE_CLAMP_OD/2 + EAR_BOSS_D/2 + 2]);
    // Pinch-bolt holes along Y; insert pilot enters from the +Y face
    for (ex = BRACE_EAR_POS) {
        translate([ex, AXIS_SEP - (EAR_BOSS_D/2 + 2),
                   BRACE_AXIS_Z + BRACE_CLAMP_OD/2])
            rotate([-90, 0, 0])
                cylinder(d = EAR_HOLE_D, h = EAR_BOSS_D + 4);
        translate([ex, AXIS_SEP + EAR_BOSS_D/2 + e,
                   BRACE_AXIS_Z + BRACE_CLAMP_OD/2])
            rotate([90, 0, 0])
                cylinder(d = EAR_INSERT_D, h = EAR_INSERT_DEPTH);
    }
}


// =====================================================================
// BRIDGE -- solid block fusing the two barrels; flat base on the bed,
// flat -X face carries the branding.
// =====================================================================
module bridge() {
    translate([-BRIDGE_W/2, BRIDGE_Y0, 0])
        cube([BRIDGE_W, BRIDGE_Y1 - BRIDGE_Y0, BRIDGE_H]);
}


// =====================================================================
// CROSS-BRACE CLAMP -- top level part
// =====================================================================
module cross_brace_clamp() {
    difference() {
        union() {
            leg_clamp_pos();
            brace_clamp_pos();
            bridge();
        }
        leg_clamp_neg();
        brace_clamp_neg();
        // Branding, two lines engraved into the -X bridge face.
        // rotate([90,0,-90]) maps text-right to -Y (a viewer at -X has
        // world -Y on their right... world +X behind the face), text-up
        // to +Z, extrusion to -X -- start BRAND_DEPTH inside the face
        // and sweep the cut out through the surface.  No mirror needed.
        for (i = [0, 1])
            translate([-BRIDGE_W/2 + BRAND_DEPTH, BRAND_Y, BRAND_Z[i]])
                rotate([90, 0, -90])
                    linear_extrude(height = BRAND_DEPTH + e)
                        text(i == 0 ? BRAND_TEXT1 : BRAND_TEXT2,
                             size = BRAND_SIZE, font = BRAND_FONT,
                             halign = "center", valign = "center");
    }
}

cross_brace_clamp();
