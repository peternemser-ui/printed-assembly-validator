// =====================================================================
// ARRIS M900  -  Landing Gear Strut Socket  (rev 4)
// =====================================================================
// Recreation of a commercial "tripod connection seat" style landing-gear
// mount: an angled tube pinch-clamp socket on a bolt-on flange with a
// central triangular gusset and two side webs.  Flange bolts to the
// airframe through 4 corner holes; a 20 mm (OD) CF strut tube presses
// into the angled socket bore and is locked with two brass pinch bolts
// that close a full-length split slot in the socket wall.
//
// PRINT  Flange FRONT face down on the bed (local Z = 0 plane); socket
//        rises away from the bed at SOCKET_ANGLE (60 deg default).
//        Light breakaway supports recommended under the blind-bore
//        floor and under both ear bosses (steep overhangs on the
//        underside of the angled socket; supports-on-everything, the
//        bosses are elevated).  8 mm brim.  5 perimeters GLOBALLY
//        (print-checker: simpler than a local modifier and removes
//        ambiguity at the gusset/flange junction, where landing loads
//        cross the layer stack).
//        PETG 235/80, 0.24 mm layers, 40% gyroid infill.
//
// COORDS  Local part frame (NOT the drone +X/+Y/+Z convention -- this
//         is a self-contained hardware part, oriented at assembly time
//         to suit the strut it lands on):
//           Flange lies in the local XY plane.
//           FRONT (mounting) face at local Z = 0 -- this is the print
//             bed face and also the face the bolts thread OUT of into
//             the airframe.
//           BACK (rib / counterbore) face at local Z = BASE_T -- bolt
//             heads / washers seat in counterbores at the TOP of the
//             raised bolt bosses (local Z = BASE_T + RIB_H) so they are
//             screwdriver-accessible instead of buried under the ribs.
//           Socket axis lies in the local X = 0 symmetry plane and
//             rises from the flange toward +Y / +Z at SOCKET_ANGLE
//             measured from the flange plane.
//
// HARDWARE  ALL fasteners brass or aluminum -- NO steel, NO zinc-plated
//           hardware anywhere on this part (magnetometer hygiene per
//           CLAUDE.md -- house rule for every printed part on this
//           airframe, even ones that sit at the landing gear rather
//           than right at the sensor).
//             4x flange bolts: M3 brass / aluminum / nylon SHCS.
//             2x M3x18 brass pinch bolts (1 per ear pair) + 2x M3 brass
//               heat-set inserts (4.0 mm OD x 5.7 mm long) close the
//               split slot around the strut tube.
//             1x M3x10 brass set-screw bolt + 1x M3 brass heat-set
//               insert (same spec) in the collar boss, bearing on the
//               tube -- SNUG ONLY (rev 3).
//
// DEVIATIONS FROM MEMO
//   Branding: moved off the flange FRONT face (print-checker blocker:
//           that face is both the print-bed face and the airframe
//           mating face -- engraving there prints badly and is hidden
//           once bolted on).  Now engraved into the -Y flange EDGE,
//           which prints as a crisp vertical side wall and stays
//           visible on the assembled part.  BRAND_SIZE 4.0 mm (edge
//           band is 8.5 mm tall; house 6-7 mm does not fit).
//   Ear positions: memo said [8, 22] mm from the flange end; moved to
//           [20, 34] -- matches the reference photos better (OEM ears
//           sit in the outer half, first tab right at the bore mouth)
//           and puts both clamp stations on the free-flexing outer
//           span instead of the root zone that is embedded in the
//           central-gusset hull and cannot pinch.
//   Slot-root stress relief: print-checker suggested a relief bore at
//           the slot root.  Omitted deliberately: the root end of the
//           slot is buried inside the gusset/flange mass, so there is
//           effectively no flex (hence no crack driver) there; the
//           free clamp span starts further out.  Monitor the slot for
//           cracking after field use; add a relief in rev 2 if seen.
//
// rev 2: solid raised root pad fills the waffle cells around the socket
//         root, and the central gusset / side-web flange pads extend rearward
//         (-Y) so the buttress behind the socket slopes down gradually instead
//         of overhanging (slicer flagged the old rear face as an overhang).
//
// rev 3: radial M3 set-screw boss on the collar topside near the open
//         end (local z = 36) -- M3 brass heat-set insert (same spec as
//         the ear inserts) + M3x10 brass bolt bearing on the tube as
//         anti-rotation / anti-pullout backup to the pinch clamp.
//         SNUG TORQUE ONLY onto the carbon tube -- the pinch clamp is
//         the retention; overtightening a point load crushes CF.
//
// rev 4: SOCKET_ANGLE 45 -> 60 deg (steeper strut rake per user request);
//         fixed rotation so SOCKET_ANGLE is truly measured from the flange
//         plane (rotate uses SOCKET_ANGLE-90 about X; at 45 deg the old
//         -SOCKET_ANGLE form was coincidentally identical, at other angles
//         it inverted the convention).
//
// AuPt Industries LLC - rev 4 - 2026-07-09
// =====================================================================


/* [Output] */
PART = "main";                  // "main" | "preview"


/* [Flange] */
FLANGE_W = 50;                  // local X extent
FLANGE_L = 62;                  // local Y extent
FLANGE_R = 6;                   // outer corner radius
BASE_T   = 3.5;                 // flange skin thickness (front face to back-rib plane)


/* [Flange bolt pattern -- M3 brass / aluminum / nylon, NO STEEL] */
HOLE_D      = 3.6;              // M3 clearance
CBORE_D     = 6.0;              // counterbore dia, cut from the BACK (top-of-boss) face
CBORE_H     = 2.0;              // counterbore depth
BOLT_BOSS_D = 10;                // solid boss dia around each counterbore so the
                                  // waffle-rib gaps never eat into a bolt hole
BOLT_POSITIONS = [
    [ 17,  22], [ 17, -22],
    [-17,  22], [-17, -22],
];


/* [Flange back waffle -- 3x3 rib grid] */
RIB_T = 2.5;                    // rib / perimeter-wall thickness
RIB_H = 5.0;                    // ribs stand proud of the skin by this much


/* [Tube socket -- retune bore/angle after measuring the real strut] */
SOCKET_BORE_D = 20.4;           // 20 mm strut tube OD + FDM clearance
SOCKET_OD     = 30;             // socket outer diameter
SOCKET_L      = 42;             // socket length along its own axis
FLOOR_T       = 4.5;            // blind-bore floor thickness at the flange end
SOCKET_ANGLE  = 60;             // degrees between socket axis and flange plane
                                 // rev 4: 45 -> 60 deg per user
SOCK_ROOT_Y   = 0;              // Y position of the socket's blind-end centre


/* [Pinch clamp slot -- M3x18 brass pinch bolts, NO STEEL] */
SLOT_W = 2.5;                   // full-length split slot, symmetry plane, underside


/* [Clamp ears -- M3x18 brass pinch bolts + M3 brass inserts, NO STEEL, NO ZINC] */
EAR_BOSS_D      = 12;           // ear boss diameter
EAR_THICK       = 8;            // ear extent along the socket axis
EAR_Z_POSITIONS = [20, 34];     // ear centres, measured along the socket axis from
                                 // the flange (blind) end; 14 mm apart, so
                                 // (14 - EAR_THICK) = 6 mm gap between ears.
                                 // Outer half of the socket per the reference
                                 // photos -- keeps both pinch stations on the
                                 // free-flexing span (see header DEVIATIONS)
EAR_HOLE_D       = 3.6;         // M3 clearance, full through-bolt (both lobes)
EAR_INSERT_D     = 4.2;         // M3 brass heat-set insert pilot (4.0 OD + slop)
EAR_INSERT_DEPTH = 6.0;         // pilot depth from the -X ear face


/* [Collar set-screw -- rev 3: M3 brass insert + M3x10 brass bolt, NO STEEL] */
SETSCREW_Z          = 36;       // boss centre along the socket axis from the
                                 // flange (blind) end -- near the open end,
                                 // topside, clear of gussets (they end ~z 23)
                                 // and opposite the slot/ears
SETSCREW_BOSS_D     = 10;       // boss diameter
SETSCREW_BOSS_PROUD = 4;        // boss stand-off above the collar OD -- gives the
                                 // insert its full 6 mm pocket depth in the wall
SETSCREW_HOLE_D     = 3.4;      // bolt pass-through below the insert, into the bore


/* [Gussets -- socket to flange] */
GUSSET_T   = 4.0;               // central triangular gusset thickness (X)
SIDE_WEB_T = 3.5;                // side web thickness (X)
WEB_X      = 10;                 // +/-X offset of each side web from centreline
FILLET_R   = 3;                  // nominal socket/gusset relief -- delivered by the
                                  // hull() blend in fin(), see helper comment below


/* [Root reinforcement -- rev 2] */
ROOT_PAD_W  = 34;                // X extent of the solid pad under the socket root
ROOT_PAD_Y0 = -24;               // rear (-Y) edge of the pad
ROOT_PAD_Y1 = 10;                // forward (+Y) edge of the pad
ROOT_PAD_R  = 3;                 // pad corner radius
                                 // pad height reuses RIB_H so it tops out flush
                                 // with the waffle ribs / bolt bosses


/* [Branding] */
BRAND_TEXT  = "AuPt Industries";
BRAND_FONT  = "Helvetica";
BRAND_SIZE  = 4.0;               // rev1: reduced from house 6-7mm, see header note
BRAND_DEPTH = 1.2;
BRAND_Z     = 4.25;              // text centreline height on the -Y flange edge
                                 // (edge band spans Z 0 .. BASE_T+RIB_H = 8.5)


/* [Preview] */
SHOW_REF_TUBE = true;            // ghost 20 mm strut tube for fit-check
REF_TUBE_LEN  = 120;


/* [Rendering] */
$fn = 96;
e = 0.01;


// -------- derived --------
// Blind-end (root) centre of the socket, in world coords.  SOCK_ROOT_Z
// is set so the tilted root end-cap clears the flange front face
// (Z = 0) by a couple of mm, regardless of SOCKET_ANGLE / SOCKET_OD.
// With rotate([SOCKET_ANGLE - 90, 0, 0]) (SOCKET_ANGLE measured from the
// flange plane), the root disk's lowest point dips (SOCKET_OD/2)*cos(angle)
// below the disk centre, so this cos formula is now geometrically exact,
// not coincidental -- e.g. at 60 deg: 15*cos(60)+2 = 9.5 centre, dip 7.5,
// lowest point at Z = 2.0.
SOCK_ROOT_Z = (SOCKET_OD / 2) * cos(SOCKET_ANGLE) + 2;
SOCK_ROOT   = [0, SOCK_ROOT_Y, SOCK_ROOT_Z];


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

// fin(x_off, thick, sock_frac, pad_y0, pad_y1, pad_h)
// Hull-based triangular gusset / web blending the socket outer wall
// down to the flange front face.  sock_frac sets how far along the
// socket (as a fraction of SOCKET_L, measured from the flange end) the
// anchor slice reaches; pad_y0/pad_y1/pad_h set a flat anchor pad on
// the flange front face.  hull() between the socket-wall slice and the
// flange pad gives an organic, self-blending transition -- this is
// what stands in for the memo's "3 mm fillet/relief at socket-gusset
// junction" without extra torus/rotate_extrude geometry.
module fin(x_off, thick, sock_frac, pad_y0, pad_y1, pad_h) {
    hull() {
        intersection() {
            translate(SOCK_ROOT) rotate([SOCKET_ANGLE - 90, 0, 0])
                cylinder(d = SOCKET_OD, h = SOCKET_L * sock_frac);
            translate([x_off - thick/2, -500, -500])
                cube([thick, 1000, 1000]);
        }
        translate([x_off - thick/2, pad_y0, 0])
            cube([thick, pad_y1 - pad_y0, pad_h]);
    }
}


// =====================================================================
// FLANGE
// =====================================================================
module flange_skin() {
    rrect(FLANGE_W, FLANGE_L, BASE_T, FLANGE_R);
}

module flange_waffle() {
    translate([0, 0, BASE_T]) {
        // Perimeter picture-frame wall
        difference() {
            rrect(FLANGE_W, FLANGE_L, RIB_H, FLANGE_R);
            translate([0, 0, -e])
                rrect(FLANGE_W - 2*RIB_T, FLANGE_L - 2*RIB_T, RIB_H + 2*e,
                      max(FLANGE_R - RIB_T, 0.5));
        }
        // Two internal ribs running along Y (split X into 3 columns)
        for (xr = [-FLANGE_W/6, FLANGE_W/6])
            translate([xr - RIB_T/2, -(FLANGE_L/2 - RIB_T), 0])
                cube([RIB_T, FLANGE_L - 2*RIB_T, RIB_H]);
        // Two internal ribs running along X (split Y into 3 rows)
        for (yr = [-FLANGE_L/6, FLANGE_L/6])
            translate([-(FLANGE_W/2 - RIB_T), yr - RIB_T/2, 0])
                cube([FLANGE_W - 2*RIB_T, RIB_T, RIB_H]);
    }
}

module flange_bolt_bosses() {
    for (p = BOLT_POSITIONS)
        translate([p[0], p[1], BASE_T])
            cylinder(d = BOLT_BOSS_D, h = RIB_H);
}


// =====================================================================
// SOCKET -- built in its own local frame: local Z = 0 at the flange
// (blind) end, local Z = SOCKET_L at the open (tube-insertion) end;
// +Y local = underside (slot + clamp ears); -Y local = topside (gusset
// contact).  The local assembly is placed in world space by
// translate(SOCK_ROOT) rotate([SOCKET_ANGLE - 90, 0, 0]) -- local X maps
// 1:1 onto world X since the rotation is about the X axis, which is
// what lets the ear pinch-bolt holes stay simple X-axis cylinders.
// =====================================================================
module socket_positive_local() {
    cylinder(d = SOCKET_OD, h = SOCKET_L);
    // Two ear bosses on the underside (+Y local), split later by the slot.
    for (ez = EAR_Z_POSITIONS)
        translate([0, SOCKET_OD/2, ez - EAR_THICK/2])
            cylinder(d = EAR_BOSS_D, h = EAR_THICK);
    // rev 3: set-screw boss on the topside (-Y local), radial, with a
    // flat outer face for the heat-set insert to seat against.
    translate([0, 0, SETSCREW_Z])
        rotate([90, 0, 0])
            cylinder(d = SETSCREW_BOSS_D,
                     h = SOCKET_OD/2 + SETSCREW_BOSS_PROUD);
}

module socket_negative_local() {
    // Blind bore -- FLOOR_T left solid at the flange end (tube stop)
    translate([0, 0, FLOOR_T])
        cylinder(d = SOCKET_BORE_D, h = SOCKET_L - FLOOR_T + e);
    // Full-length pinch slot through the underside wall (+Y local),
    // symmetry plane (local X = 0).  Y extent runs from the centre
    // axis out past the ear bosses so it fully bisects them into two
    // clamp lobes each ("straddling" the slot); this is a no-op
    // wherever it falls outside the solid tube/ear cross-section.
    translate([-SLOT_W/2, 0, FLOOR_T])
        cube([SLOT_W, SOCKET_OD/2 + EAR_BOSS_D/2 + 2, SOCKET_L - FLOOR_T + e]);
    // Ear pinch-bolt holes -- axis along LOCAL X (== world X)
    for (ez = EAR_Z_POSITIONS) {
        // Through clearance hole, full ear width, both lobes
        translate([-(EAR_BOSS_D/2 + 2), SOCKET_OD/2, ez])
            rotate([0, 90, 0])
                cylinder(d = EAR_HOLE_D, h = EAR_BOSS_D + 4);
        // Heat-set insert pilot, entering from the -X ear face
        translate([-(EAR_BOSS_D/2 + e), SOCKET_OD/2, ez])
            rotate([0, 90, 0])
                cylinder(d = EAR_INSERT_D, h = EAR_INSERT_DEPTH);
    }
    // rev 3: set-screw pocket -- insert pilot from the boss's flat outer
    // face, then a narrower bolt pass-through continuing into the bore.
    // rotate([-90,0,0]) extrudes toward +Y local, i.e. from the boss
    // face inward toward the socket axis.
    translate([0, -(SOCKET_OD/2 + SETSCREW_BOSS_PROUD + e), SETSCREW_Z])
        rotate([-90, 0, 0]) {
            cylinder(d = EAR_INSERT_D, h = EAR_INSERT_DEPTH + e);
            cylinder(d = SETSCREW_HOLE_D,
                     h = SOCKET_OD/2 + SETSCREW_BOSS_PROUD
                         - SOCKET_BORE_D/2 + 2*e);
        }
}

module socket_assembly_pos() {
    translate(SOCK_ROOT) rotate([SOCKET_ANGLE - 90, 0, 0])
        socket_positive_local();
}

module socket_assembly_neg() {
    translate(SOCK_ROOT) rotate([SOCKET_ANGLE - 90, 0, 0])
        socket_negative_local();
}


// =====================================================================
// GUSSETS -- central triangular gusset (topside, symmetry plane) plus
// two shorter side webs flanking the socket.  Slot + ears live on the
// opposite (underside) radial face of the socket, so there is no
// overlap between the slot cut and this solid gusset material.
// =====================================================================
module gussets() {
    fin(0,      GUSSET_T,   0.55, -24, 16, 1.0);   // central triangular gusset
                                                    // rev 2: pad_y0 -8 -> -24, tapers
                                                    // the buttress rearward so the
                                                    // slicer stops flagging an overhang
    fin( WEB_X, SIDE_WEB_T, 0.38, -18, 10, 1.0);   // +X side web
                                                    // rev 2: pad_y0 -5 -> -18, same fix
    fin(-WEB_X, SIDE_WEB_T, 0.38, -18, 10, 1.0);   // -X side web
}

module root_pad() {
    // rev 2: solid block filling the waffle cells around the socket
    // root -- rrect() is XY-centred, so recentre on the pad's Y span.
    translate([0, (ROOT_PAD_Y0 + ROOT_PAD_Y1)/2, BASE_T])
        rrect(ROOT_PAD_W, ROOT_PAD_Y1 - ROOT_PAD_Y0, RIB_H, ROOT_PAD_R);
}


// =====================================================================
// STRUT SOCKET -- top level part
// =====================================================================
module strut_socket() {
    intersection() {
        difference() {
            union() {
                flange_skin();
                flange_waffle();
                flange_bolt_bosses();
                socket_assembly_pos();
                gussets();
                root_pad();
            }
            // Flange bolt holes + back-face (top-of-boss) counterbores
            for (p = BOLT_POSITIONS) {
                translate([p[0], p[1], -e])
                    cylinder(d = HOLE_D, h = BASE_T + RIB_H + 2*e);
                translate([p[0], p[1], BASE_T + RIB_H - CBORE_H])
                    cylinder(d = CBORE_D, h = CBORE_H + e);
            }
            // Socket bore, pinch slot, ear pinch-bolt holes
            socket_assembly_neg();
            // Brand text, engraved into the -Y flange EDGE (the edge
            // facing away from the socket overhang -- outward and
            // visible on the assembled part, prints as a clean
            // vertical side wall).  rotate([90,0,0]) stands the text
            // up in the XZ plane, extruding toward -Y; starting the
            // extrusion BRAND_DEPTH inside the edge sweeps the cut out
            // through the surface.  A viewer at -Y has world +X on
            // their right, so the text needs NO X-mirror to read
            // correctly (unlike the usual face-down front-face
            // engraving).
            translate([0, -FLANGE_L/2 + BRAND_DEPTH, BRAND_Z])
                rotate([90, 0, 0])
                    linear_extrude(height = BRAND_DEPTH + e)
                        text(BRAND_TEXT, size = BRAND_SIZE, font = BRAND_FONT,
                             halign = "center", valign = "center");
        }
        // Safety clip: guarantees nothing sits below the flange front
        // face (local Z = 0 / print-bed plane), even if a tilted
        // socket edge rounds slightly past it for non-default
        // SOCKET_ANGLE / SOCKET_OD combinations.
        translate([-200, -200, 0])
            cube([400, 400, 400]);
    }
}


// =====================================================================
// PREVIEW
// =====================================================================
module preview() {
    color("#f2a620") strut_socket();
    if (SHOW_REF_TUBE)
        color([0.6, 0.6, 0.6, 0.4])
            translate(SOCK_ROOT) rotate([SOCKET_ANGLE - 90, 0, 0])
                translate([0, 0, FLOOR_T])
                    cylinder(d = SOCKET_BORE_D - 0.4, h = REF_TUBE_LEN);
}


// =====================================================================
if (PART == "main") strut_socket();
else                 preview();
