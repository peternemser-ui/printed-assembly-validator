// =====================================================================
// ARRIS M900  -  Landing Gear Skid Joint - ROUNDED / INTEGRATED  (rev 7)
// =====================================================================
// Fully-rounded restyle of landing_gear_skid_joint.scad rev 2.  Same
// proven three-tube architecture, new unified design language taken
// from offset_90_tube_clamp_20mm_light_A_2bolt.scad rev 41:
//   - torus-rounded collar end rims on every barrel (no sharp edges)
//   - the rectangular pillar is replaced by a TAPERED ROUND WEB HULL
//     (wide anchor wrapped around the skid barrel, narrower anchor
//     wrapped around the cross collar) exactly like the rev-41 riser
//   - torus fillets at every web-to-collar junction
//   - rounded T-clamp ear lobes with tip-radius hulls (rev-41 Section
//     4/5 style) replace the plain cylindrical ear bosses
//   - 45 deg x 1.5 mm bore-entry chamfers on all tube mouths
//   - rev-41 hardware: M4 NYLON bolts + M4x6 brass heat-set inserts
//     (5.6 mm pilot/through hole, 8.0 mm counterbore)
// Joint recap -- ALL THREE connectors are pinch clamps with brass
// inserts (rev 2):
//   STRUT (20 mm leg tube) enters a blind socket at 60 deg, gripped by
//     an axial pinch slit + two rounded ear towers (M4 nylon bolts,
//     brass inserts) -- rev 1's radial set screws are GONE;
//   SKID (20 mm ground tube) passes through a full-length
//     outboard-split pinch clamp (vertical M4 bolts + inserts);
//   CROSS (20 mm brace tube to the opposite skid) sits in a top-split
//     T-clamp (horizontal M4 bolts + inserts) offset 35 mm along the
//     skid.  PRINT TWO: same STL serves left and right skid (rotate
//     180 deg about vertical).
//
// !! TUBE-SPEC FLAG:  CLAUDE.md lists the cross-brace tube as 24/26 mm
//    3K CF; USER CONFIRMED (2026-07-09): ALL landing-gear tubes at this
//    joint -- strut leg, skid, and skid-level cross tube -- are 20 mm OD.
//    (The 24/26 CLAUDE.md tube is the magnetometer cross brace, not this
//    one.)  All three bores here are 20 + TUBE_CLEAR = 20.6 mm.
// !! ANGLE FLAG:  STRUT_ANGLE must match the real leg splay AND the
//    printed top strut socket -- verify both before printing two.
// !! FIT FLAG:  TUBE_CLEAR 0.4 -> 0.6 mm diametral, matching the
//    printed-and-proven offset_90 clamp family fit.
//
// PRINT  As modeled: skid barrel on the bed (part is clipped flat at
//        BED_Z, giving a 1 mm chord flat on the barrel + a wider flat
//        on the web foot = print base + ground wear pad), strut socket
//        rising at 60 deg (self-supporting), cross collar horizontal on
//        the web.  Light supports ONLY: under the cross collar's 3 mm
//        end cantilevers (|X| > 17) and under the
//        undersides of the two strut ear towers (they protrude
//        up-outboard at ~30 deg above horizontal -- shallow overhang;
//        dab supports recommended).  Both through bores print
//        horizontal -- REAM/drill to true ID (crown sag), 100% bridge
//        fan + slow bridges over the crowns.  The cross-ear Ø8
//        counterbores print sideways -- clean up with a drill if ragged.
//        8 mm brim.  PETG 235/80, 0.24 mm layers, 6 perimeters
//        (landing-impact loads cross the layer stack at the skid pad),
//        40% gyroid.
//
// COORDS  Local part frame: skid axis = local Y at the origin;
//         bed/ground plane at Z = BED_Z; strut axis rises in the XZ
//         plane toward +X/+Z at STRUT_ANGLE; cross-clamp axis = local X
//         at [*, CROSS_Y, CROSS_AXIS_Z].  +X inboard (drone centre-
//         line), -X outboard.
//
// HARDWARE  ALL fasteners nylon or brass -- NO steel, NO zinc
//           (magnetometer hygiene; this joint carries the gradiometer
//           cross brace).  Per part:
//             7x M4x16 nylon bolts -- ONE length everywhere (rev 7):
//               3x skid pinch (vertical, head sunk below the wear pad,
//               threads into a brass insert at the boss top);
//               2x strut pinch (head on the aft ear face, captive nut);
//               2x cross pinch (head on the fore ear face, captive nut).
//             3x M4x6 brass heat-set inserts (5.6 mm pilot) -- skid
//               bosses ONLY.
//             4x M4 nylon hex nuts (7.0 AF x 3.2) -- slide into captive
//               slots: strut towers load from the tip faces
//               (up-outboard), cross ears load from the top faces.
//
// rev 2: strut retention changed from 2 radial set screws to a true
//        pinch clamp -- axial slit (opens up-outboard, hinge on the
//        buried down-inboard wall) + two rounded ear towers with
//        cross-slit M4 nylon bolts and brass inserts, matching the
//        other two connectors.  Socket lengthened 40 -> 42 mm so both
//        ear stations fit; set-screw bosses/holes removed.
//
// rev 3: socket-root fill (user request).  The skirt flare and socket
//        shoulder overhung the skid barrel with open creases on the
//        outboard and inboard sides; both are now filled solid by a
//        hull of {skirt, coaxial barrel band, bed pad} that carries
//        the inboard toe straight down to the bed.  All undersides in
//        that zone are now steep self-supporting walls -- the rev 2
//        "dab under the skirt toe" support note is obsolete.  Note the
//        fill bonds the skid clamp's outboard jaw to the socket over
//        the centre ~28 mm: the jaw now flexes as a shorter arc from
//        the crown to the slot lip -- stiffer, still compliant enough
//        to close ~0.3-0.5 mm onto the tube at the bolt stations.
//
// rev 4: three fixes (user review of the rev 3 print plate).
//   (1) CROSS-BORE MOUTH BUG: the web fillet tori sat at x = +/-17
//       with r = 5, poking 2 mm past both collar end faces; the bore
//       was only cut to the exact faces, so each cross mouth was
//       capped by an annular lip with a ~6.6 mm hole -- the 20 mm
//       tube could not enter.  Tori pulled inboard to
//       +/-(CROSS_GRIP/2 - FILLET_R) = +/-15 (still covering the web
//       junction at +/-17), and ALL through-bores now over-cut 5 mm
//       past their faces so protruding trim can never re-cap a mouth.
//   (2) BASE ROUNDED (red-line request): the square bed pad under the
//       skirt toe is replaced by a round-nosed foot cylinder -- the
//       buttress silhouette is now bed -> r4 rounded corner at
//       x ~16-20 -> smooth ~60 deg sweep up to the skirt toe.  Still
//       fully self-supporting.
//   (3) THIRD SKID PINCH BOLT: new station at Y = +30 covering the
//       long fore span of the slot (the old pair at +/-15 left
//       Y 15..50 unclamped).  Note the fore jaw is partly stiffened
//       by the web wrap, so this bolt adds retention but less travel
//       than the middle pair -- it merges into the web bulge by
//       design.  BoM: skid bolts 2 -> 3, inserts 6 -> 7.
//
// rev 5: skid boss insert access.  The boss centres sat ON the barrel
//        surface, leaving ~1 mm between each insert pilot and the wall
//        rising beside it -- no room for the soldering iron.  Bosses
//        moved SKID_BOSS_STANDOFF (4 mm) outboard (pilot-to-wall gap
//        now ~3.2 mm with open sky above) and each boss is hulled to a
//        slab buried in the barrel wall so the attachment stays
//        full-height.  Slot reach now derives from the boss position.
//
// rev 6: fore boss access + stronger bosses (user review).  The fore
//        boss backs onto the TALL web wall rising to the cross collar,
//        so 4 mm standoff still left no iron access there: bosses now
//        carry per-station standoffs (SKID_EARS pairs), fore boss at
//        8 mm with its station moved 30 -> 33.  All three bosses
//        fattened 13 -> 16 mm dia (4 mm wall around the counterbore)
//        with wider/deeper blend ribs (8x3 -> 10x4 mm).
//
// rev 7: strut/cross insert access was IMPOSSIBLE -- the strut towers'
//        fore faces stare at the web/cross clamp 14 mm away, and the
//        cross ears' aft faces stare back at the strut towers; no
//        soldering iron fits either gap.  Those four positions are now
//        CAPTIVE M4 NYLON HEX NUT SLOTS loaded from open faces (strut:
//        tower tip; cross: ear top), with the bearing wall toward the
//        slit so bolt tension pulls the nut against solid PETG.  Cross
//        bolt heads flipped to the fore face (open sky above the web);
//        strut heads stay aft (already open).  Every bolt is now
//        M4x16; inserts remain only on the three open-sky skid bosses.
//
// DEVIATION  Branding at 3.4 mm cap, single line, engraved on the +Y
//            face of the web/cross-collar band at the cross-bore
//            equator (no flat face fits the house 6-7 mm line on the
//            rounded body; depth runs 1.2-1.4 mm across the gently
//            sloped hull face).
//
// AuPt Industries LLC - rev 7 - 2026-07-09
// =====================================================================


/* [Output] */
PART = "main";                  // "main" | "preview"


/* [Tubes -- see TUBE-SPEC FLAG in header] */
STRUT_TUBE_OD = 20;             // angled leg tube OD
SKID_TUBE_OD  = 20;             // horizontal landing/ground tube OD
CROSS_TUBE_OD = 20;             // skid-level cross tube OD -- user confirmed 20 mm
TUBE_CLEAR    = 0.6;            // diametral FDM clearance -- matches offset_90 family


/* [Bore chamfers -- offset_90 rev 31 style] */
CHAMFER_R = 1.5;                // 45 deg chamfer reach at every bore mouth


/* [Skid clamp -- axis = local Y] */
SKID_WALL     = 4.0;            // radial wall (landing impact loads)
SKID_Y0       = -25;            // clamp start (aft)
SKID_Y1       = 50;             // clamp end (fore)
// rev 6: per-boss [Y station, outboard standoff].  The strut-straddling
// pair clears the barrel wall at 4 mm, but the fore boss backs onto the
// TALL web wall rising to the cross collar -- it needs 8 mm before the
// insert iron can get in.  Fore station 30 -> 33 keeps a gap to the
// middle boss at the rev 6 fatter diameter.
SKID_EARS     = [[-15, 4], [15, 4], [33, 8]];
SKID_BOSS_D   = 16;             // rev 6: 13 -> 16 -- stronger boss, 4 mm wall
                                 // around the Ø8 counterbore
PAD_FLAT      = 1.0;            // chord depth of the flat clip = wear pad


/* [Strut socket -- blind, tube enters here] */
STRUT_ANGLE   = 60;             // deg from horizontal -- match the top socket!
STRUT_SOCK_OD = 28;
STRUT_SOCK_L  = 42;             // along its own axis -- rev 2: 40 -> 42 for the ear stations
STRUT_ROOT_T  = 10;             // axis distance from skid axis to the buried root cap
STRUT_BORE_START = 10;          // solid floor below the tube tip
// rev 2 pinch clamp: axial slit opens local -X (up-outboard, where the
// rev 1 set screws sat); the buried local +X wall is the hinge.  Two
// rounded ear towers straddle the slit, one M4 nylon bolt each along Y.
STRUT_EAR_POS = [22.5, 35.5];   // ear tower stations along the socket (local Z)
STRUT_EAR_W   = 12;             // tower width along the socket axis
STRUT_EAR_EXT = 13;             // tower protrusion beyond the socket OD
STRUT_LOBE_T  = 9;              // per-lobe thickness in Y off the slit
STRUT_EAR_R   = 2.0;            // tower tip corner radius
STRUT_SLIT_Z0 = 16;             // slit starts here (below = solid ring + blind floor)
SKIRT_Z       = 10;             // root skirt torus station (local, up the axis)
// rev 3 root fill: the skirt/socket shoulder used to overhang the skid
// barrel with open creases on both sides (user-flagged).  A hull of
// {skirt, coaxial barrel band, bed pad under the inboard toe} fills
// the creases with solid PETG and turns every underside into a steep
// self-supporting wall -- no more support dab under the toe.
FILL_BAND_W   = 28;             // barrel band width along Y (= socket OD footprint)
// rev 4: square bed pad -> round-nosed foot (user red-line request).
// A Y-axis cylinder tangent to the bed: the buttress silhouette is now
// bed -> rounded r4 corner -> ~60 deg sweep up to the skirt toe.
FILL_FOOT_X   = 16;             // foot cylinder centre X (inboard of the toe)
FILL_FOOT_R   = 4;              // foot nose radius (tangent to the bed)
FILL_FOOT_W   = 24;             // foot length along Y
SKIRT_TOP     = 16;             // skirt blends back to the socket OD here
SKIRT_FLARE   = 3;              // radial flare beyond the socket OD
SKIRT_R       = 2.5;            // skirt rim torus minor radius


/* [Cross clamp -- axis = local X, offset along the skid] */
CROSS_WALL    = 3.0;            // matches offset_90 rev 40 collar wall
CROSS_GRIP    = 40;             // collar length along X
CROSS_Y       = 35;             // offset along skid from the strut station
CROSS_AXIS_Z  = 30;             // stacked directly above the skid tube
CROSS_EAR_POS = [-10, 10];      // ear centres along X
CROSS_EAR_W   = 13;             // ear width in X (Ø8 CB needs >= 2.5 mm margin)
CROSS_EAR_EXT = 13;             // ear rise above the collar OD
CROSS_LOBE_T  = 9;              // per-lobe thickness in Y off the slit
CROSS_EAR_R   = 2.0;            // ear tip corner radius


/* [Pinch slots + hardware -- M4 NYLON bolts, M4x6 brass inserts] */
SLOT_W        = 2.5;            // every pinch gap
BOLT_HOLE_D   = 5.6;            // through hole = M4 brass insert press-fit OD
CB_D          = 8.0;            // M4 nylon pan/socket head + shoulder
CB_DEPTH      = 3.0;            // cross ears (head may sit proud of the face)
SKID_CB_DEPTH = 4.5;            // bed face -- sinks the ~4 mm nylon head BELOW the wear pad
INSERT_L      = 6.0;            // M4x6 brass heat-set insert length (skid bosses only)
// rev 7: the strut-tower and cross-ear "insert side" faces are boxed in
// by the web/towers (~14 mm free depth -- no room for an insert iron).
// Those four positions use CAPTIVE M4 NYLON HEX NUTS in slide-in slots
// loaded from open faces instead.  M4 nut: 7.0 AF x 3.2 thick.
NUT_AF        = 7.4;            // nut slot width across flats (7.0 + fit)
NUT_T         = 3.6;            // nut slot thickness (3.2 + fit)
NUT_WALL      = 2.75;           // bearing wall between nut pocket and pinch slit
NUT_SLIDE_PAST= 4.1;            // slot runs this far past the bolt axis (nut
                                 // corner radius 8.1/2 + fit) so the nut centres


/* [Web -- tapered round hull replacing the rev 2 pillar] */
WEB_LOW_D  = 30;                // lower anchor dia -- wraps the skid barrel (> SKID_OD)
WEB_LOW_L  = 30;                // lower anchor length along Y, centred on CROSS_Y
WEB_TOP_D  = 27;                // upper anchor dia -- wraps the cross collar (> CROSS_OD)
WEB_TOP_L  = 34;                // upper anchor length along X (backs the collar underside)


/* [Rounding + fillets] */
CORNER_R  = 1.5;                // torus rim radius on all barrel/boss ends
FILLET_R  = 5.0;                // web-to-collar junction torus fillets (rev 39 proven)


/* [Branding] */
BRAND_TEXT  = "AuPt Industries";
BRAND_FONT  = "Helvetica";
BRAND_SIZE  = 3.4;              // single line, see header DEVIATION
BRAND_DEPTH = 1.6;              // cut depth from the outer guard plane; nets
                                 // 1.2-1.4 mm into the sloped hull face
BRAND_Y_GUARD = 0.4;            // start the cut this far outside the nominal face


/* [Preview] */
SHOW_REF_TUBES = false;         // ghost tubes, preview only
REF_TUBE_LEN   = 120;


/* [Rendering] */
$fn = 96;
e = 0.01;


// -------- derived --------
STRUT_BORE_D = STRUT_TUBE_OD + TUBE_CLEAR;
SKID_BORE_D  = SKID_TUBE_OD  + TUBE_CLEAR;
CROSS_BORE_D = CROSS_TUBE_OD + TUBE_CLEAR;
SKID_OD      = SKID_BORE_D  + 2*SKID_WALL;              // 28.6
CROSS_OD     = CROSS_BORE_D + 2*CROSS_WALL;             // 26.6
SKID_L       = SKID_Y1 - SKID_Y0;
BED_Z        = -(SKID_OD/2 - PAD_FLAT);                 // -13.3
// strut socket root centre, in part coords
STRUT_ROOT   = [STRUT_ROOT_T*cos(STRUT_ANGLE), 0,
                STRUT_ROOT_T*sin(STRUT_ANGLE)];
// skid pinch geometry
SKID_BOSS_TOP = SLOT_W/2 + INSERT_L;                    // 7.25 -- insert flush at the top face
// slot cut depth from -X: tracks the farthest-out boss (rev 6)
SLOT_REACH    = SKID_OD/2 + max([for (e = SKID_EARS) e[1]])
                + SKID_BOSS_D/2 + 2;
// cross T-clamp derived geometry
CROSS_EAR_TOP_Z = CROSS_AXIS_Z + CROSS_OD/2 + CROSS_EAR_EXT;   // 56.3
CROSS_BOLT_Z    = CROSS_AXIS_Z + CROSS_OD/2 + CROSS_EAR_EXT/2; // 49.8
CROSS_EAR_Y_IN  = CROSS_Y - (SLOT_W/2 + CROSS_LOBE_T);         // 24.75 (-Y ear face)
CROSS_EAR_Y_OUT = CROSS_Y + (SLOT_W/2 + CROSS_LOBE_T);         // 45.25 (+Y ear face)
CROSS_EAR_SPAN  = CROSS_EAR_Y_OUT - CROSS_EAR_Y_IN;            // 20.5
// strut pinch-clamp derived geometry (rev 2) -- strut LOCAL frame
STRUT_EAR_SPAN  = 2*(SLOT_W/2 + STRUT_LOBE_T);                 // 20.5 (full Y span)
STRUT_EAR_TIP_X = STRUT_SOCK_OD/2 + STRUT_EAR_EXT;             // 27 (tower tip, local -X)
STRUT_BOLT_X    = STRUT_SOCK_OD/2 + STRUT_EAR_EXT/2;           // 20.5 (bolt axis, local -X)
// branding face (gently sloped hull surface, ~48.5-48.7 at the equator)
BRAND_Y_FACE = CROSS_Y + WEB_TOP_D/2 + BRAND_Y_GUARD;          // 48.9 guard plane


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

// barrel from z=0 to z=l with both end rims torus-rounded (offset_90 style)
module rounded_barrel(d, l, r) {
    hull() {
        translate([0, 0, r]) cylinder(d = d, h = l - 2*r);
        for (sz = [r, l - r])
            translate([0, 0, sz])
                rotate_extrude()
                    translate([d/2 - r, 0]) circle(r = r);
    }
}

// cylinder from z=0 to z=l, flat base, torus-rounded top rim
module rounded_cap_cyl(d, l, r) {
    hull() {
        cylinder(d = d, h = l - r);
        translate([0, 0, l - r])
            rotate_extrude()
                translate([d/2 - r, 0]) circle(r = r);
    }
}

// 45 deg chamfer cone at a bore mouth: base (r_bore + CHAMFER_R) at the
// face plane, tip (r_bore) pointing INTO the part along +Z
module bore_chamfer_cone(r_bore) {
    cylinder(r1 = r_bore + CHAMFER_R, r2 = r_bore, h = CHAMFER_R);
}

// place children in the strut socket's local frame (Z = 0 at the
// buried root cap, +Z up the socket axis)
module strut_frame() {
    translate(STRUT_ROOT) rotate([0, 90 - STRUT_ANGLE, 0])
        children();
}


// =====================================================================
// SKID CLAMP -- slot opens OUTBOARD (-X), horizontal plane through the
// axis; the +X barrel half (fused to hub + web) is the hinge.  Rounded
// pinch bosses grow straight off the bed, torus-rounded tops.  Vertical
// M4 nylon bolts: head sunk below the wear pad, insert from the top.
// =====================================================================
module skid_clamp_pos() {
    translate([0, SKID_Y0, 0]) rotate([-90, 0, 0])
        rounded_barrel(SKID_OD, SKID_L, CORNER_R);
    // rev 5/6: bosses stand off the barrel (per-boss standoff) for
    // insert tool access; each is hulled to a slab buried in the
    // barrel wall so the attachment stays full-height (the slot still
    // cuts the pinch gap straight through the blend)
    for (ear = SKID_EARS)
        hull() {
            translate([-(SKID_OD/2 + ear[1]), ear[0], BED_Z])
                rounded_cap_cyl(SKID_BOSS_D, SKID_BOSS_TOP - BED_Z, 2.0);
            translate([-(SKID_OD/2 - 0.3), ear[0] - 5, BED_Z])
                cube([4, 10, SKID_BOSS_TOP - BED_Z]);
        }
}

module skid_clamp_neg() {
    // Through bore + entry chamfers (rev 4: over-cut 5 mm past both
    // faces so no positive trim can ever cap a mouth)
    translate([0, SKID_Y0 - 5, 0]) rotate([-90, 0, 0])
        cylinder(d = SKID_BORE_D, h = SKID_L + 10);
    translate([0, SKID_Y0, 0]) rotate([-90, 0, 0])
        bore_chamfer_cone(SKID_BORE_D/2);
    translate([0, SKID_Y1, 0]) rotate([90, 0, 0])
        bore_chamfer_cone(SKID_BORE_D/2);
    // Full-length slot, -X side, horizontal plane through the axis
    translate([-SLOT_REACH, SKID_Y0 - e, -SLOT_W/2])
        cube([SLOT_REACH, SKID_L + 2*e, SLOT_W]);
    // Vertical pinch-bolt holes: deep head counterbore in the bed face
    // (nylon head fully below the wear pad), Ø5.6 through hole (doubles
    // as the insert pilot in the upper lobe -- insert seats flush at
    // the boss top face)
    for (ear = SKID_EARS) {
        translate([-(SKID_OD/2 + ear[1]), ear[0], BED_Z - e])
            cylinder(d = CB_D, h = SKID_CB_DEPTH + e);
        translate([-(SKID_OD/2 + ear[1]), ear[0], BED_Z - e])
            cylinder(d = BOLT_HOLE_D, h = SKID_BOSS_TOP - BED_Z + 2*e);
    }
}


// =====================================================================
// STRUT SOCKET -- blind pinch clamp (rev 2).  Torus-rounded mouth rim
// and a rounded skirt flare at the root where the socket emerges from
// the hub.  An axial slit (2.5 mm in Y, local -X side) splits the
// upper socket shell into two flexing jaws; the buried local +X wall
// is the hinge.  Two rounded ear towers (same T-clamp language as the
// cross clamp) straddle the slit with one M4 nylon bolt each: head on
// the -Y face, brass insert from the +Y face.
// =====================================================================
// one rounded ear tower at station sz, in the strut LOCAL frame
module strut_ear_local(sz) {
    hull() {
        intersection() {
            cylinder(d = STRUT_SOCK_OD, h = STRUT_SOCK_L);
            translate([-STRUT_EAR_TIP_X, -STRUT_EAR_SPAN/2,
                       sz - STRUT_EAR_W/2])
                cube([STRUT_EAR_TIP_X, STRUT_EAR_SPAN, STRUT_EAR_W]);
        }
        // tip cylinders round the outer edges; their tangents keep the
        // +/-Y bolt faces dead flat for the counterbore + insert
        for (sy = [-1, 1])
            translate([-(STRUT_EAR_TIP_X - STRUT_EAR_R),
                       sy*(SLOT_W/2 + STRUT_LOBE_T - STRUT_EAR_R),
                       sz])
                cylinder(r = STRUT_EAR_R,
                         h = STRUT_EAR_W - 2*STRUT_EAR_R, center = true);
    }
}

module strut_socket_pos() {
    strut_frame() {
        rounded_cap_cyl(STRUT_SOCK_OD, STRUT_SOCK_L, CORNER_R);
        // root skirt: torus rim hulled up to the socket OD
        hull() {
            translate([0, 0, SKIRT_TOP])
                cylinder(d = STRUT_SOCK_OD, h = 2);
            translate([0, 0, SKIRT_Z])
                rotate_extrude()
                    translate([STRUT_SOCK_OD/2 + SKIRT_FLARE, 0])
                        circle(r = SKIRT_R);
        }
        // pinch ear towers, local -X (up-outboard, where the rev 1
        // set-screw bosses sat)
        for (sz = STRUT_EAR_POS)
            strut_ear_local(sz);
    }
    socket_root_fill();
}

// rev 3: solid fill under the skirt/socket shoulder.  One convex hull
// of three anchors; the pinch negatives (skid slot, strut slit, bores)
// are subtracted afterwards, so both clamps keep their gaps.  On the
// outboard side the fill only exists above z ~10 (it never reaches the
// skid slot); inboard it runs to the bed as a printable buttress.
module socket_root_fill() {
    hull() {
        // (a) the root skirt, same geometry as in strut_socket_pos()
        strut_frame() {
            translate([0, 0, SKIRT_TOP])
                cylinder(d = STRUT_SOCK_OD, h = 2);
            translate([0, 0, SKIRT_Z])
                rotate_extrude()
                    translate([STRUT_SOCK_OD/2 + SKIRT_FLARE, 0])
                        circle(r = SKIRT_R);
        }
        // (b) coaxial band on the skid barrel under the socket
        translate([0, -FILL_BAND_W/2, 0])
            rotate([-90, 0, 0])
                cylinder(d = SKID_OD, h = FILL_BAND_W);
        // (c) round-nosed foot tangent to the bed (rev 4) -- gives the
        // buttress a rounded base corner and a ~60 deg self-supporting
        // sweep up to the skirt toe
        translate([FILL_FOOT_X, -FILL_FOOT_W/2, BED_Z + FILL_FOOT_R])
            rotate([-90, 0, 0])
                cylinder(r = FILL_FOOT_R, h = FILL_FOOT_W);
    }
}

module strut_socket_neg() {
    strut_frame() {
        translate([0, 0, STRUT_BORE_START])
            cylinder(d = STRUT_BORE_D,
                     h = STRUT_SOCK_L - STRUT_BORE_START + 5);
        // mouth chamfer
        translate([0, 0, STRUT_SOCK_L]) rotate([180, 0, 0])
            bore_chamfer_cone(STRUT_BORE_D/2);
        // pinch slit: 2.5 mm in Y, from the tower tips through the
        // bore wall to the axis plane (local +X wall stays solid as
        // the hinge); runs from above the skirt to past the mouth
        translate([-(STRUT_EAR_TIP_X + e), -SLOT_W/2, STRUT_SLIT_Z0])
            cube([STRUT_EAR_TIP_X + e, SLOT_W,
                  STRUT_SOCK_L - STRUT_SLIT_Z0 + 5]);
        // horizontal stepped bolt holes: Ø8 counterbore on the -Y face
        // (aft = open sky for the driver), Ø5.6 through.  rev 7: the
        // +Y side is a captive-nut slot, not an insert -- the web and
        // cross clamp sit ~14 mm off that face, no room for an iron.
        for (sz = STRUT_EAR_POS)
            translate([-STRUT_BOLT_X, -(STRUT_EAR_SPAN/2 + e), sz])
                rotate([-90, 0, 0]) {
                    cylinder(d = CB_D, h = CB_DEPTH + e);
                    cylinder(d = BOLT_HOLE_D, h = STRUT_EAR_SPAN + 2*e);
                }
        // rev 7 nut slots: channel in the +Y lobe, loaded from the
        // tower tip face (up-outboard, open sky); the nut's bearing
        // wall (NUT_WALL) faces the slit so bolt tension pulls it
        // against solid material
        for (sz = STRUT_EAR_POS)
            translate([-(STRUT_EAR_TIP_X + e),
                       SLOT_W/2 + NUT_WALL,
                       sz - NUT_AF/2])
                cube([STRUT_EAR_TIP_X - STRUT_BOLT_X + NUT_SLIDE_PAST + e,
                      NUT_T, NUT_AF]);
    }
}


// =====================================================================
// CROSS CLAMP -- true T-clamp in the offset_90 rev 41 style, rotated
// to this joint's frame: collar along X, pinch slit 2.5 mm in Y opens
// UP through two rounded ear towers at X = +/-10; each tower splits
// into -Y / +Y lobes; one horizontal M4 nylon bolt per tower (head -Y,
// brass insert +Y).  Lower collar half + web = fixed jaw.
// =====================================================================
module cross_ear(ex) {
    hull() {
        intersection() {
            translate([-CROSS_GRIP/2, CROSS_Y, CROSS_AXIS_Z])
                rotate([0, 90, 0])
                    cylinder(d = CROSS_OD, h = CROSS_GRIP);
            translate([ex - CROSS_EAR_W/2, CROSS_EAR_Y_IN, CROSS_AXIS_Z])
                cube([CROSS_EAR_W, CROSS_EAR_SPAN,
                      CROSS_EAR_TOP_Z - CROSS_AXIS_Z]);
        }
        // tip cylinders round the top edges; their outer tangents keep
        // the +/-Y bolt faces dead flat for the counterbore + insert
        for (sy = [-1, 1])
            translate([ex,
                       CROSS_Y + sy*(SLOT_W/2 + CROSS_LOBE_T - CROSS_EAR_R),
                       CROSS_EAR_TOP_Z - CROSS_EAR_R])
                rotate([0, 90, 0])
                    cylinder(r = CROSS_EAR_R,
                             h = CROSS_EAR_W - 2*CROSS_EAR_R, center = true);
    }
}

module cross_clamp_pos() {
    translate([-CROSS_GRIP/2, CROSS_Y, CROSS_AXIS_Z])
        rotate([0, 90, 0])
            rounded_barrel(CROSS_OD, CROSS_GRIP, CORNER_R);
    for (ex = CROSS_EAR_POS)
        cross_ear(ex);
}

module cross_clamp_neg() {
    // Through bore + entry chamfers (rev 4: over-cut 5 mm past both
    // faces -- the rev 3 exact-face cut left the fillet-torus lip
    // capping each mouth)
    translate([-(CROSS_GRIP/2 + 5), CROSS_Y, CROSS_AXIS_Z])
        rotate([0, 90, 0])
            cylinder(d = CROSS_BORE_D, h = CROSS_GRIP + 10);
    translate([ CROSS_GRIP/2, CROSS_Y, CROSS_AXIS_Z])
        rotate([0, -90, 0]) bore_chamfer_cone(CROSS_BORE_D/2);
    translate([-CROSS_GRIP/2, CROSS_Y, CROSS_AXIS_Z])
        rotate([0,  90, 0]) bore_chamfer_cone(CROSS_BORE_D/2);
    // Pinch slit: 2.5 mm in Y, from the axis up through the ear tops
    translate([-(CROSS_GRIP/2 + e), CROSS_Y - SLOT_W/2, CROSS_AXIS_Z])
        cube([CROSS_GRIP + 2*e, SLOT_W,
              CROSS_EAR_TOP_Z - CROSS_AXIS_Z + 5]);
    // Horizontal stepped bolt holes.  rev 7 FLIP: Ø8 counterbore now on
    // the +Y (fore) face -- open sky above the web for the driver; the
    // aft face was boxed in by the strut towers (~14 mm free depth).
    // The -Y lobe takes a captive-nut slot instead of an insert.
    for (ex = CROSS_EAR_POS) {
        translate([ex, CROSS_EAR_Y_OUT + e, CROSS_BOLT_Z])
            rotate([90, 0, 0]) {
                cylinder(d = CB_D, h = CB_DEPTH + e);
                cylinder(d = BOLT_HOLE_D, h = CROSS_EAR_SPAN + 2*e);
            }
        // rev 7 nut slot: vertical channel in the -Y lobe, loaded from
        // the ear top face (open sky); bearing wall (NUT_WALL) faces
        // the slit so bolt tension pulls the nut against solid material
        translate([ex - NUT_AF/2,
                   CROSS_Y - SLOT_W/2 - NUT_WALL - NUT_T,
                   CROSS_BOLT_Z - NUT_SLIDE_PAST])
            cube([NUT_AF, NUT_T,
                  CROSS_EAR_TOP_Z - (CROSS_BOLT_Z - NUT_SLIDE_PAST) + e]);
    }
}


// =====================================================================
// WEB -- tapered round hull (offset_90 rev 30/39 style) fusing the
// skid barrel to the cross collar, plus torus fillets at all
// junctions.  Replaces the rev 2 rectangular pillar entirely.
// =====================================================================
module web_pos() {
    // tapered riser: wide Y-axis anchor wrapping the skid barrel ->
    // narrower X-axis anchor wrapping the cross collar
    hull() {
        translate([0, CROSS_Y - WEB_LOW_L/2, 0])
            rotate([-90, 0, 0])
                cylinder(d = WEB_LOW_D, h = WEB_LOW_L);
        translate([-WEB_TOP_L/2, CROSS_Y, CROSS_AXIS_Z])
            rotate([0, 90, 0])
                cylinder(d = WEB_TOP_D, h = WEB_TOP_L);
    }
    // torus fillets where the web meets the cross collar.  rev 4: at
    // +/-(CROSS_GRIP/2 - FILLET_R) = +/-15 so the torus (half-width =
    // FILLET_R) ends flush with the collar faces -- at the rev 3
    // position (+/-WEB_TOP_L/2 = +/-17) it poked 2 mm past each face
    // and capped the bore mouths with an annular lip.
    for (sx = [-1, 1])
        translate([sx*(CROSS_GRIP/2 - FILLET_R), CROSS_Y, CROSS_AXIS_Z])
            rotate([0, 90, 0])
                rotate_extrude()
                    translate([CROSS_OD/2 - FILLET_R, 0])
                        circle(r = FILLET_R);
    // torus fillet where the web foot meets the skid barrel (aft end
    // only -- the fore end is flush with the barrel face at SKID_Y1)
    translate([0, CROSS_Y - WEB_LOW_L/2, 0])
        rotate([-90, 0, 0])
            rotate_extrude()
                translate([SKID_OD/2 - FILLET_R, 0])
                    circle(r = FILLET_R);
}


// =====================================================================
// BRANDING -- engraved on the +Y hull face at the cross-bore equator.
// rotate([90,0,180]): text-right -> -X (viewer at +Y reads correctly),
// extrusion sweeps out toward +Y from inside the face.
// =====================================================================
module brand_neg() {
    translate([0, BRAND_Y_FACE - BRAND_DEPTH, CROSS_AXIS_Z])
        rotate([90, 0, 180])
            linear_extrude(height = BRAND_DEPTH + e)
                text(BRAND_TEXT, size = BRAND_SIZE, font = BRAND_FONT,
                     halign = "center", valign = "center");
}


// =====================================================================
// SKID JOINT -- top level part
// =====================================================================
module skid_joint_rounded() {
    intersection() {
        difference() {
            union() {
                skid_clamp_pos();
                strut_socket_pos();
                cross_clamp_pos();
                web_pos();
            }
            skid_clamp_neg();
            strut_socket_neg();
            cross_clamp_neg();
            brand_neg();
        }
        // flat clip at the bed plane: 1 mm chord off the skid barrel =
        // print base + ground wear pad (also flattens the web foot)
        translate([-200, -200, BED_Z])
            cube([400, 400, 400]);
    }
}


// =====================================================================
// REFERENCE TUBES  (preview only -- never exported)
// =====================================================================
module reference_tubes() {
    color([0.05, 0.05, 0.05, 0.35]) {
        translate([0, -REF_TUBE_LEN/2, 0]) rotate([-90, 0, 0])
            cylinder(d = SKID_TUBE_OD, h = REF_TUBE_LEN*1.6);
        translate([-REF_TUBE_LEN/2, CROSS_Y, CROSS_AXIS_Z]) rotate([0, 90, 0])
            cylinder(d = CROSS_TUBE_OD, h = REF_TUBE_LEN);
        strut_frame() translate([0, 0, STRUT_BORE_START + 1])
            cylinder(d = STRUT_TUBE_OD, h = REF_TUBE_LEN);
    }
}


// =====================================================================
// RENDER
// =====================================================================
if (PART == "main") {
    skid_joint_rounded();
} else {
    color("#f2a620", 0.9) skid_joint_rounded();
    if (SHOW_REF_TUBES) reference_tubes();
}
