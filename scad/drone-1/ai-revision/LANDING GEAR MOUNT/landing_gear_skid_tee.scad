// =====================================================================
// ARRIS M900  -  Landing Gear SKID TEE  (rev 3)
// =====================================================================
// USER SIMPLIFICATION (2026-07-12): replaces the elaborate three-tube
// skid joint (landing_gear_skid_joint_rounded.scad rev 7 and its
// _65_fin / _65_pod / _65_yoke restyles) with a simple TWO-tube T-
// fitting styled after a commercial anodized-aluminum RC tube tee:
// a through-sleeve (skid tube slides through) + a blind receiver
// socket (strut tube seats in it) on triangular gusset wings, no
// separate cross-clamp collar.
//   - SKID tube (20 mm) SLIPS THROUGH a full-length split sleeve,
//     axis = local Y.  Pinched by two vertical M3 nylon bolts (rev 3;
//     was M4) on gusset-wing bosses standing off the sleeve wall (rev 5/6
//     iron-access lesson from the rounded joint: stand bosses off the
//     barrel so the insert tool has clearance).
//   - STRUT tube (20 mm) seats in a BLIND receiver socket that grows
//     out of the sleeve at STRUT_ANGLE, gripped by ONE axial pinch
//     slit + a single rounded ear-lobe pair (M3 bolt into a brass
//     heat-set insert (rev 2)) -- reuses landing_gear_skid_joint_rounded
//     .scad's strut_frame() / bore-chamfer patterns.
//   - NO cross clamp: the skid-level cross tube is handled by the
//     separate cross_brace_clamp.scad.  With no cross-clamp offset
//     breaking the layout, this part is FORE-AFT SYMMETRIC about the
//     Y = 0 plane (sleeve bosses at Y = +/-16, receiver + branding
//
// !! RENDER VERIFIED (2026-07-12, rev 3 CLI re-render after the all-M3
//    conversion; history: rev 1 = 49,292 mm^3 after 3 mesh-fix passes,
//    CGAL Simple: yes; rev 2 = 49,735 -- see the MESH-DEFECT FIX notes
//    in sleeve_boss_gusset()/brand_neg() and the hard mouth-clip in the
//    socket assembly, incl. the insert-floor fix at BOSS_TOP_Z):
//    50,530 mm^3 (~63 g solid PETG; +795 vs rev 2 = smaller sleeve
//    bores + 1 mm taller bosses add back material; the rev 7 three-
//    tube joint was 82,790), 40,986 triangles, WATERTIGHT (0 open-
//    boundary edges; 26 tangent-seam edges shared by 4 triangles --
//    the same benign self-touching class revs 1-2 showed, slicers
//    handle these), bbox 60.5 x 56.0 x 67.8 (unchanged).  STL exported:
//    landing_gear_skid_tee.stl.  Print-checker (revs 2-3): no blockers;
//    watch the ear-lobe wing undersides (~25 deg above horizontal --
//    light support dab if the slicer flags), ream the receiver's
//    sideways M3 bores (see PRINT), use OUTER brim only (an inner brim
//    would clog the bed-face counterbores), and eyeball branding
//    legibility at 2.2 mm cap.
//     centred at Y = 0) -- ONE STL SERVES BOTH LEFT AND RIGHT SKIDS.
//
// DEVIATION -- 90 vs 65 deg:  the commercial reference photo this part
//   is styled after is a 90 deg tee.  OUR strut leg splay is LOCKED at
//   65 deg from horizontal (matches battery_cradle_landing_gear_aero
//   .scad rev 2's SOCKET_ANGLE = 65, itself a rev-2 bump from 60).
//   STRUT_ANGLE is fully parametric -- entering 90 in the Customizer
//   reproduces the reference photo's perpendicular tee -- but the
//   shipped default is 65 to match the rest of the airframe.  At 65
//   deg the receiver's ear-lobe underside sits only ~25 deg above
//   horizontal (steep overhang); see STRUT_FIN_DROP below.
//
// DEVIATION -- branding:  no flat >=6 mm face exists anywhere on this
//   part.  The FIRST attempt (rev 1, pre-render) engraved on the
//   sleeve's -X curved barrel wall between the two wing-boss gussets --
//   POST-RENDER FIX: that placement sealed the outermost glyphs as
//   trapped internal cavities once the gusset hulls were widened to fix
//   the boss/sleeve pocket defect (the wider gussets roof over the
//   ends of the text).  Branding is RELOCATED to the receiver socket's
//   +X LOCAL flank -- the only face on the whole part with no pinch
//   slit, ear lobe, nut slot or gusset anywhere near it (those all sit
//   on -X local; the root skirt/fill tops out at z ~ 16, the mouth rim
//   torus starts at z = 40.5, leaving a clean z = 17..40 band).  Text
//   baseline runs along the socket AXIS (local Z, not the usual
//   tangential layout) so it reads bottom-to-top up the rising leg;
//   cap height dropped to 2.2 mm for safe margin in the 23 mm band.
//   See brand_neg() for the explicit frame-mapping / mirror reasoning.
//
// DEVIATION -- buried ear-lobe fin:  at 65 deg the single ear-lobe
//   pair (near the socket mouth) would otherwise overhang as a free
//   cantilever at ~25 deg above horizontal.  strut_ear_fin() hulls the
//   lobe tip down to an anchor point buried in the socket wall near
//   the skirt (STRUT_FIN_DROP = 16 mm back down the axis), turning the
//   underside into a steep buttressed slope instead of a floating
//   tower.  A residual shallow-overhang patch on the CB / pilot-mouth
//   faces (not the bolt-bearing face) is expected and is COSMETIC --
//   see PRINT block.
//
// PRINT  As modeled: sleeve on the bed (part clipped flat at BED_Z --
//        1 mm chord = print base + ground wear pad), receiver socket
//        rising at STRUT_ANGLE (self-supporting via socket_root_fill()
//        buttress on the +X side).  8 mm brim.  PETG 235/80, 0.24 mm
//        layers, 6 perimeters (landing-impact loads cross the layer
//        stack at the skid pad), 40% gyroid.  Both the horizontal
//        through-bore (sleeve) AND the ~25-deg-off-vertical blind bore
//        (receiver) print with crown sag -- REAM/verify-fit both
//        before hardware goes in, 100% bridge fan + slow bridges over
//        the crowns.  Light supports ONLY if the slicer flags the
//        ear-lobe underside (see fin note above) or the sleeve gusset
//        undersides.  Sleeve-boss Ø6.5 CBs (rev 3; was Ø8) clean up
//        with a drill if ragged.  The new Ø4.0 insert pilots at the
//        boss TOPS (rev 3) print as vertical blind holes, open-sky,
//        no bridging -- clean holes, no ream normally needed; the
//        Ø3.4 through-holes below them (rev 3; was Ø5.6) may still
//        want a light ream to true round.  Boss pilots bottom on a
//        1.0 mm solid floor above the pinch slot (the Ø4.0 -> Ø3.4
//        step is the iron's stop) -- set the inserts flush and do not
//        push past, or flash can ooze into and bridge the clamp gap.  rev 2: the receiver's M3
//        bores print SIDEWAYS (Ø6.5 CB, Ø3.4 through, Ø4.0 insert
//        pilot) -- ream the Ø3.4 and especially the Ø4.0 pilot to true
//        round BEFORE heat-setting, and do NOT drive the iron past the
//        6.2 mm pilot depth: only ~2.8 mm of PETG separates the pilot
//        floor from the pinch slit.
//
// COORDS  Local part frame: skid axis = local Y at the origin; bed/
//         ground plane at Z = BED_Z; receiver axis rises in the XZ
//         plane toward +X/+Z at STRUT_ANGLE from horizontal (0 = flat,
//         90 = the reference photo's straight tee).  +X inboard
//         (drone centreline), -X outboard.  Part is mirror-symmetric
//         about Y = 0.
//
// HARDWARE  ALL fasteners nylon or brass -- NO steel, NO zinc
//           (magnetometer hygiene; this joint sits on the landing
//           gear the gradiometer arms ultimately hang from).  rev 3:
//           the sleeve pinch bolts drop from M4 to M3, matching the
//           rev 2 receiver station -- the WHOLE PART now runs ONE
//           bolt size (M3x16) and ONE insert size, same scheme as
//           rev 1's original single-size M4 design.  Per part:
//             3x M3x16 bolts (nylon or brass -- NO steel; ONE length
//               everywhere) -- 2x sleeve pinch (vertical, head sunk
//               below the wear pad, threads into a brass insert at
//               the boss top) + 1x receiver pinch (horizontal along
//               Y, head on the -Y ear face, threads into a brass
//               insert in the +Y ear lobe).
//             3x M3 brass heat-set inserts (5.7 mm long, Ø4.0 pilot)
//               -- 2x sleeve boss tops (installed from the open-sky
//               top face) + 1x receiver +Y ear lobe (installed from
//               the lobe's outer face; loaded in pull-through, bolt
//               tension pulls the insert deeper against solid PETG,
//               ~4 mm thread engagement).
//           NOTE: nylon M3 gives noticeably less clamp preload than
//           the old M4 sleeve bolts -- accepted trade for single-size
//           hardware across the part (user decision, rev 3).
//
// AuPt Industries LLC - rev 3 - 2026-07-12
// =====================================================================


/* [Output] */
PART = "main";                  // "main" | "preview"


/* [Tubes -- both 20 mm OD, see header] */
SKID_TUBE_OD  = 20;             // through-sleeve tube OD
STRUT_TUBE_OD = 20;             // blind-receiver tube OD
TUBE_CLEAR    = 0.6;            // diametral FDM clearance -- matches the rounded-joint family fit


/* [Bore chamfers] */
CHAMFER_R = 1.5;                // 45 deg chamfer reach at every bore mouth


/* [Sleeve -- skid tube slips through, axis = local Y] */
SLEEVE_WALL = 4.0;              // radial wall (landing impact loads)
SLEEVE_Y0   = -28;              // sleeve aft face
SLEEVE_Y1   = 28;                // sleeve fore face (56 mm long, symmetric about Y=0)
PAD_FLAT    = 1.0;              // chord depth of the flat bed clip = wear pad


/* [Sleeve pinch clamp -- opens outboard (-X), horizontal plane through the axis] */
SLOT_W          = 2.5;          // pinch gap
BOSS_D          = 16;           // wing boss diameter (4 mm wall around the Ø8 counterbore)
BOSS_STANDOFF   = 4;            // boss stood off the sleeve wall -- rev 5/6 insert-iron access lesson
BOSS_Y          = [-16, 16];    // two wing stations, symmetric about Y=0
GUSSET_T        = 4;            // gusset plate thickness, off-axis (<= 4 mm per spec)
GUSSET_W        = 14;           // gusset plate width along Y -- rev 1 mesh-defect fix: 10 -> 14
                                 // (see sleeve_boss_gusset() note -- closes a trapped-air pocket)
GUSSET_OVERLAP  = 1.5;          // plate embed depth past the sleeve OD -- rev 1: 0.3 -> 1.5
                                 // (see sleeve_boss_gusset() note)


/* [Receiver socket -- blind, strut tube seats here] */
STRUT_ANGLE      = 65;          // deg from horizontal -- LOCKED project decision (see DEVIATION);
                                 // 90 reproduces the commercial reference tee, fully parametric
STRUT_SOCK_OD    = 28;
STRUT_SOCK_L     = 42;          // along its own axis
STRUT_ROOT_T     = 10;          // axis distance from the sleeve axis to the buried root cap
STRUT_BORE_START = 10;          // solid floor below the tube tip (= tube stop)


/* [Receiver root fill -- self-supporting buttress on the +X side] */
SKIRT_Z     = 10;               // root skirt torus station (local, up the axis)
SKIRT_TOP   = 16;               // skirt blends back to the socket OD here
SKIRT_FLARE = 3;                // radial flare beyond the socket OD
SKIRT_R     = 2.5;              // skirt rim torus minor radius
FILL_BAND_W = 28;               // coaxial band on the sleeve barrel under the socket footprint
FILL_FOOT_X = 16;               // foot cylinder centre X (inboard of the toe, +X side)
FILL_FOOT_R = 4;                // foot nose radius (tangent to the bed)
FILL_FOOT_W = 24;               // foot length along Y


/* [Receiver retention -- ONE ear-lobe pair, no cross-clamp] */
STRUT_SLIT_Z0  = 16;            // pinch slit starts here (below = solid ring + blind floor)
STRUT_EAR_Z    = 34;            // single ear station, near the mouth
STRUT_EAR_W    = 12;            // lobe width along the socket axis
STRUT_EAR_EXT  = 12;            // lobe protrusion beyond the socket OD
STRUT_LOBE_T   = 9;             // per-lobe thickness in Y off the slit
STRUT_EAR_R    = 2.0;           // lobe tip corner radius
STRUT_FIN_DROP = 16;            // buried-ear fin: how far back down the axis the support
                                 // anchor sits (see DEVIATION note) -- clipped to SKIRT_TOP


/* [Pinch slots + hardware -- rev 3: SLEEVE bolts dropped M4 -> M3 to
   match the rev 2 receiver station; ONE shared M3 param set now
   covers BOTH stations (was split BOLT_HOLE_D/CB_D/INSERT_L for the
   sleeve vs. STRUT_* for the receiver -- collapsed, see rev 3 note)] */
BOLT_HOLE_D    = 3.4;           // rev 3: was 5.6 (M4 insert pilot) -- M3 clearance, shared
CB_D           = 6.5;           // rev 3: was 8.0 -- M3 socket/pan head CB, shared
CB_DEPTH       = 3.0;           // generic CB depth (open face, head may sit proud)
SKID_CB_DEPTH  = 4.5;           // sleeve boss CB -- sinks the nylon head BELOW the wear pad
INS_PILOT_D    = 4.0;           // rev 3: M3 brass insert pilot, shared (was STRUT_INS_PILOT_D)
INSERT_L       = 5.7;           // rev 3: was 6.0 (M4x6) -- M3 insert length, shared (was STRUT_INS_L)


/* [Rounding] */
CORNER_R = 1.5;                 // torus rim radius on barrel/boss ends


/* [Branding -- receiver socket's +X local flank, see DEVIATION note] */
BRAND_TEXT  = "AuPt Industries";
BRAND_FONT  = "Helvetica";
BRAND_SIZE  = 2.2;              // reduced cap height -- rev 1 post-render relocation: 2.4 -> 2.2 for
                                 // safe margin (~20.2 mm string in a 23 mm band, ~1.4 mm each side)
BRAND_DEPTH = 1.6;              // cut depth from the guard plane; nets >= 1.2 mm into the curved wall
BRAND_GUARD = 0.4;              // start the cut this far outside the nominal socket radius
BRAND_Z0    = 17;               // band start (local axis) -- 1 mm clear of the skirt top (z=16)
BRAND_Z1    = 40;               // band end (local axis) -- 0.5 mm clear of the mouth torus (z=40.5)


/* [Preview] */
SHOW_REF_TUBES = false;         // ghost tubes, preview only
REF_TUBE_LEN   = 120;


/* [Rendering] */
$fn = 96;
e = 0.01;


// -------- derived --------
SLEEVE_BORE_D = SKID_TUBE_OD  + TUBE_CLEAR;             // 20.6
STRUT_BORE_D  = STRUT_TUBE_OD + TUBE_CLEAR;              // 20.6
SLEEVE_OD     = SLEEVE_BORE_D + 2*SLEEVE_WALL;           // 28.6
SLEEVE_L      = SLEEVE_Y1 - SLEEVE_Y0;                   // 56
BED_Z         = -(SLEEVE_OD/2 - PAD_FLAT);               // -13.3
BOSS_TOP_Z    = SLOT_W/2 + INSERT_L + 1.0;               // 7.95 (rev 3, was 7.25) -- insert flush at the boss
                                                          // top with a 1.0 mm SOLID floor between the pilot
                                                          // bottom and the pinch slot (print-checker fix: the
                                                          // bare SLOT_W/2 + INSERT_L stack seated the insert
                                                          // directly on the open slot -- no iron stop, flash
                                                          // could ooze into and bridge the clamp gap)
SLOT_REACH    = SLEEVE_OD/2 + BOSS_STANDOFF + BOSS_D/2 + 2;  // 28.3
// receiver socket root centre, in part coords
STRUT_ROOT   = [STRUT_ROOT_T*cos(STRUT_ANGLE), 0, STRUT_ROOT_T*sin(STRUT_ANGLE)];
STRUT_EAR_SPAN  = 2*(SLOT_W/2 + STRUT_LOBE_T);           // 20.5 (full Y span)
STRUT_EAR_TIP_X = STRUT_SOCK_OD/2 + STRUT_EAR_EXT;       // 26 (lobe tip, local -X)
STRUT_BOLT_X    = STRUT_SOCK_OD/2 + STRUT_EAR_EXT/2;     // 20 (bolt axis, local -X)
// branding: receiver socket +X local flank (rev 1 post-render relocation)
BRAND_R_GUARD   = STRUT_SOCK_OD/2 + BRAND_GUARD;         // 14.4
BRAND_ZC        = (BRAND_Z0 + BRAND_Z1) / 2;             // 28.5 -- band centre, local axis


// ---------- helpers (pasted, not imported -- house rule) ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

// barrel from z=0 to z=l with both end rims torus-rounded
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

// place children in the receiver socket's local frame (Z = 0 at the
// buried root cap, +Z up the socket axis)
module strut_frame() {
    translate(STRUT_ROOT) rotate([0, 90 - STRUT_ANGLE, 0])
        children();
}


// =====================================================================
// SLEEVE -- skid tube slips through, axis = local Y.  Full-length
// pinch slot opens outboard (-X); the +X barrel half is the hinge.
// Two wing-boss gussets (rounded boss + thin plate hulled to the wall,
// rev 5/6 style) carry vertical M3 nylon bolts (rev 3; was M4).
// =====================================================================
module sleeve_boss_gusset(ey) {
    // MESH-DEFECT FIX (rev 1, post-render): CGAL render found a 2 mm^3
    // enclosed micro-pocket right where the boss hull, this plate and
    // the sleeve's curved OD all meet -- the flat-cornered plate only
    // grazed the round sleeve surface (0.3 mm overlap, tangent within
    // the boss's own tapering Y-reach), leaving a trapped sliver of air
    // at the seam.  Fixed by burying the plate 1.5 mm into the sleeve
    // wall (GUSSET_OVERLAP, still inside the 4 mm SLEEVE_WALL -- no
    // bore intrusion beyond what the bore cut already handles) and
    // widening it in Y (GUSSET_W 10 -> 14) so its near edge clears the
    // boss's circular taper with margin instead of sitting tangent to
    // it.  Applies to both wing stations (BOSS_Y is symmetric) so the
    // fore boss -- which didn't show up as its own mesh component, but
    // shares this exact geometry -- is covered by the same fix.
    hull() {
        translate([-(SLEEVE_OD/2 + BOSS_STANDOFF), ey, BED_Z])
            rounded_cap_cyl(BOSS_D, BOSS_TOP_Z - BED_Z, 2.0);
        // tapers to the round boss above, giving the triangular
        // gusset-wing silhouette from the front
        translate([-(SLEEVE_OD/2 - GUSSET_OVERLAP), ey - GUSSET_W/2, BED_Z])
            cube([GUSSET_T, GUSSET_W, BOSS_TOP_Z - BED_Z]);
        // MESH-DEFECT FIX 2 (rev 1, post-re-render): the plate embed
        // alone did NOT close the pockets -- beyond the plate's Y edge
        // the hull's chord from plate corner to boss flank still dipped
        // just outside the sleeve's curved OD, sealing 2-3 mm^3 of air
        // against the sleeve at BOTH wing stations (measured at
        // |Y| 8.8..11, X -14.2..-11.9, Z 3.4..6.2).  This third anchor
        // slab is buried 1.0 mm inside the sleeve OD and spans the
        // boss's FULL Y-reach (+/-8), so the hull's inner surface lies
        // inside solid sleeve material along the entire junction -- no
        // hull-to-sleeve gap can exist to be sealed.  Inner face at
        // X -11.0 stays 0.7 mm clear of the bore's worst point; the
        // bore/slot/bolt negatives are subtracted after all positives,
        // so nothing here can cap or narrow them.
        translate([-(SLEEVE_OD/2 - 1.0), ey - BOSS_D/2, BED_Z])
            cube([SLEEVE_OD/2 - 1.0 - 11.0, BOSS_D, BOSS_TOP_Z - BED_Z]);
    }
}

module sleeve_pos() {
    translate([0, SLEEVE_Y0, 0]) rotate([-90, 0, 0])
        rounded_barrel(SLEEVE_OD, SLEEVE_L, CORNER_R);
    for (ey = BOSS_Y) sleeve_boss_gusset(ey);
}

module sleeve_neg() {
    // through-bore + entry chamfers, over-cut 5 mm past both faces so
    // no positive trim can ever cap a mouth
    translate([0, SLEEVE_Y0 - 5, 0]) rotate([-90, 0, 0])
        cylinder(d = SLEEVE_BORE_D, h = SLEEVE_L + 10);
    translate([0, SLEEVE_Y0, 0]) rotate([-90, 0, 0])
        bore_chamfer_cone(SLEEVE_BORE_D/2);
    translate([0, SLEEVE_Y1, 0]) rotate([90, 0, 0])
        bore_chamfer_cone(SLEEVE_BORE_D/2);
    // full-length slot, -X side, horizontal plane through the axis
    translate([-SLOT_REACH, SLEEVE_Y0 - e, -SLOT_W/2])
        cube([SLOT_REACH, SLEEVE_L + 2*e, SLOT_W]);
    // vertical pinch-bolt holes: deep head counterbore in the bed face
    // (nylon head fully below the wear pad), Ø3.4 through hole (rev 3:
    // was Ø5.6 M4 -- can no longer double as the insert pilot at M3
    // size, see the separate top-down pilot bore below)
    for (ey = BOSS_Y) {
        translate([-(SLEEVE_OD/2 + BOSS_STANDOFF), ey, BED_Z - e])
            cylinder(d = CB_D, h = SKID_CB_DEPTH + e);
        translate([-(SLEEVE_OD/2 + BOSS_STANDOFF), ey, BED_Z - e])
            cylinder(d = BOLT_HOLE_D, h = BOSS_TOP_Z - BED_Z + 2*e);
        // rev 3: M3 brass heat-set insert pilot, bored from the boss
        // TOP face (open-sky access) downward, coaxial with the bolt
        // hole above.  Depth is EXACTLY INSERT_L (not +0.5): with the
        // boss raised 1.0 mm (see BOSS_TOP_Z), the pilot bottoms out on
        // a 1.0 mm solid annular floor above the pinch slot -- the
        // Ø4.0 -> Ø3.4 step is the iron's hard stop.  Bolt tip lands
        // ~0.75 mm sub-flush of the boss top (~4.95 mm engagement).
        translate([-(SLEEVE_OD/2 + BOSS_STANDOFF), ey, BOSS_TOP_Z + e])
            rotate([180, 0, 0])
                cylinder(d = INS_PILOT_D, h = INSERT_L + e);
    }
}


// =====================================================================
// RECEIVER SOCKET -- blind pinch clamp, ONE ear-lobe pair (no cross-
// clamp).  Torus-rounded mouth rim, rounded root skirt where the
// socket emerges from the sleeve, and a buried-ear support fin (see
// DEVIATION note) that keeps the 65 deg lobe underside off free air.
// =====================================================================
module strut_ear_local(sz) {
    hull() {
        intersection() {
            cylinder(d = STRUT_SOCK_OD, h = STRUT_SOCK_L);
            translate([-STRUT_EAR_TIP_X, -STRUT_EAR_SPAN/2, sz - STRUT_EAR_W/2])
                cube([STRUT_EAR_TIP_X, STRUT_EAR_SPAN, STRUT_EAR_W]);
        }
        // tip cylinders round the outer edges; their tangents keep the
        // +/-Y bolt faces dead flat for the counterbore + insert pilot
        for (sy = [-1, 1])
            translate([-(STRUT_EAR_TIP_X - STRUT_EAR_R),
                       sy*(SLOT_W/2 + STRUT_LOBE_T - STRUT_EAR_R), sz])
                cylinder(r = STRUT_EAR_R,
                         h = STRUT_EAR_W - 2*STRUT_EAR_R, center = true);
    }
}

// buried-ear support fin: hulls the lobe tip down to an anchor buried
// in the socket wall near the skirt so the underside (only ~25 deg
// above horizontal at STRUT_ANGLE=65) reads as a buttressed slope
// instead of a floating cantilever -- see header DEVIATION note
module strut_ear_fin(sz) {
    hull() {
        strut_frame()
            translate([-(STRUT_EAR_TIP_X - STRUT_EAR_R), 0, sz])
                sphere(r = STRUT_EAR_R);
        strut_frame()
            translate([-(STRUT_SOCK_OD/2 - 1), 0, max(sz - STRUT_FIN_DROP, SKIRT_TOP)])
                sphere(r = 3);
    }
}

module strut_socket_pos() {
    strut_frame()
        intersection() {
            union() {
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
                strut_ear_local(STRUT_EAR_Z);
                strut_ear_fin(STRUT_EAR_Z);
            }
            // MESH-DEFECT FIX (rev 1, post-render): CGAL render found a
            // detached 58 mm^3 island 5-12 mm past the z=STRUT_SOCK_L
            // mouth (root cause: a boolean artifact where the mouth
            // chamfer cone, through-bore over-cut and pinch-slit cube
            // all overlap right at the rounded-cap torus rim -- no
            // single hull/anchor was individually out of bounds, but
            // the combination left a detached shard past the mouth).
            // Hard-clip the whole socket assembly to its own axial span
            // [0, STRUT_SOCK_L] so "no positive material past the
            // mouth" is a structural guarantee, not a hand-checked one.
            // Radius is generous (ear tip reach + 4 mm) so this never
            // clips the ear lobes/fin, only caps Z.
            cylinder(d = 2*(STRUT_EAR_TIP_X + 4), h = STRUT_SOCK_L);
        }
    socket_root_fill();
}

// solid fill under the skirt/socket shoulder: hull of {root skirt,
// coaxial band on the sleeve barrel, round-nosed foot tangent to the
// bed on the +X side} -- adapted from landing_gear_skid_joint_rounded
// .scad rev 3/4's socket_root_fill(), simplified to a single 3-anchor
// hull.  Every underside in this zone is a steep self-supporting wall
// or bed-tangent -- no creases, no support needed.
module socket_root_fill() {
    hull() {
        strut_frame() {
            translate([0, 0, SKIRT_TOP])
                cylinder(d = STRUT_SOCK_OD, h = 2);
            translate([0, 0, SKIRT_Z])
                rotate_extrude()
                    translate([STRUT_SOCK_OD/2 + SKIRT_FLARE, 0])
                        circle(r = SKIRT_R);
        }
        translate([0, -FILL_BAND_W/2, 0])
            rotate([-90, 0, 0])
                cylinder(d = SLEEVE_OD, h = FILL_BAND_W);
        translate([FILL_FOOT_X, -FILL_FOOT_W/2, BED_Z + FILL_FOOT_R])
            rotate([-90, 0, 0])
                cylinder(r = FILL_FOOT_R, h = FILL_FOOT_W);
    }
}

module strut_socket_neg() {
    strut_frame() {
        translate([0, 0, STRUT_BORE_START])
            cylinder(d = STRUT_BORE_D, h = STRUT_SOCK_L - STRUT_BORE_START + 5);
        // mouth chamfer
        translate([0, 0, STRUT_SOCK_L]) rotate([180, 0, 0])
            bore_chamfer_cone(STRUT_BORE_D/2);
        // pinch slit: 2.5 mm in Y, local -X side, from above the skirt
        // through the ear zone and past the mouth (buried +X wall is
        // the hinge)
        translate([-(STRUT_EAR_TIP_X + e), -SLOT_W/2, STRUT_SLIT_Z0])
            cube([STRUT_EAR_TIP_X + e, SLOT_W, STRUT_SOCK_L - STRUT_SLIT_Z0 + 5]);
        // rev 2: single bolt station -- M3 bolt into a brass heat-set
        // insert in the +Y ear lobe (replaces the rev 1 M4 CB/through-
        // hole pair + captive M4 nut slot).  Same station: X =
        // -STRUT_BOLT_X, Z = STRUT_EAR_Z, axis along local Y.  rev 3:
        // now reuses the shared CB_D/BOLT_HOLE_D params (sleeve station
        // dropped to the same M3 size -- see rev 3 hardware note).
        translate([-STRUT_BOLT_X, -(STRUT_EAR_SPAN/2 + e), STRUT_EAR_Z])
            rotate([-90, 0, 0]) {
                // Ø6.5 socket-head counterbore, -Y ear face
                cylinder(d = CB_D, h = CB_DEPTH + e);
                // Ø3.4 clearance through hole, full ear span
                cylinder(d = BOLT_HOLE_D, h = STRUT_EAR_SPAN + 2*e);
            }
        // rev 2: M3 brass heat-set insert pilot, entering from the +Y
        // ear lobe's OUTER face (Y = +STRUT_EAR_SPAN/2 in this local
        // frame), drilled inward along -Y; depth = insert length + 0.5
        // seating margin.  The Ø3.4 clearance hole above already spans
        // the full ear, so it continues through the remainder of the
        // +Y lobe past the pilot depth to let the bolt tip pass.  rev 3:
        // now reuses the shared INS_PILOT_D/INSERT_L params.
        translate([-STRUT_BOLT_X, STRUT_EAR_SPAN/2 + e, STRUT_EAR_Z])
            rotate([90, 0, 0])
                cylinder(d = INS_PILOT_D, h = INSERT_L + 0.5 + e);
    }
}


// =====================================================================
// BRANDING -- rev 1 POST-RENDER RELOCATION.  The original sleeve-wall
// placement sealed the outer glyphs as trapped cavities once the wing
// gussets were widened (see header DEVIATION note).  Moved to the
// receiver socket's +X LOCAL flank: the one curved face on the part
// with no slit/ear/nut-slot/gusset anywhere near it, clean from
// local z = 17 (1 mm above the skirt top) to z = 40 (0.5 mm below the
// mouth torus).  Text baseline runs along the socket AXIS (local Z)
// instead of the usual tangential layout, so it reads bottom-to-top
// as the leg rises.
//
// FRAME MAPPING (worked out explicitly, rev 7 style):
//   linear_extrude()'s native axes are 2D-X = baseline (reading dir),
//   2D-Y = cap height (up), 2D-Z = extrude/depth.  We need, in the
//   receiver socket's LOCAL frame:
//     baseline (2D-X) -> local +Z   (reads low-Z to high-Z = bottom-
//                                     to-top up the rising leg)
//     up       (2D-Y) -> local -Y   (see handedness check below)
//     extrude  (2D-Z) -> local +X   (radially outward, the clean flank)
//   A viewer stands on the +X (inboard) side looking outboard (-X-
//   ish) at this flank -- i.e. the surface normal (local +X) points
//   AT the viewer.  Text reads correctly (not mirror-reversed) only
//   when baseline x up = normal (right-handed, like standard screen
//   coords with Z toward the viewer).  Check: (+Z) x (-Y) =
//   -(Z x Y) = -(-X) = +X.  Matches the outward normal -- confirmed
//   non-mirrored for the +X-side viewer.  (baseline x (+Y) would give
//   -X, i.e. backwards -- that's why "up" must be -Y, not +Y.)
//   Realized as two nested rotates (applied inner-first, so the code
//   order is outer-then-inner): rotate([0,-90,0]) rotate([180,0,0]) --
//   verified by hand: X180 sends 2D-X(1,0,0)->(1,0,0), 2D-Y(0,1,0)->
//   (0,-1,0), 2D-Z(0,0,1)->(0,0,-1); the following Y(-90) then sends
//   those to (0,0,1), (0,-1,0), (1,0,0) respectively -- exactly the
//   target mapping above.
// =====================================================================
module brand_neg() {
    strut_frame()
        translate([BRAND_R_GUARD - BRAND_DEPTH, 0, BRAND_ZC])
            rotate([0, -90, 0])
                rotate([180, 0, 0])
                    linear_extrude(height = BRAND_DEPTH + e)
                        text(BRAND_TEXT, size = BRAND_SIZE, font = BRAND_FONT,
                             halign = "center", valign = "center");
}


// =====================================================================
// SKID TEE -- top level part.  Build order: union positives -> subtract
// negatives -> bed-clip intersection (house rule -- no positive may
// re-cap a bore mouth).
// =====================================================================
module skid_tee() {
    intersection() {
        difference() {
            union() {
                sleeve_pos();
                strut_socket_pos();
            }
            sleeve_neg();
            strut_socket_neg();
            brand_neg();
        }
        // flat clip at the bed plane: 1 mm chord off the sleeve barrel
        // = print base + ground wear pad
        translate([-200, -200, BED_Z])
            cube([400, 400, 400]);
    }
}


// =====================================================================
// REFERENCE TUBES (preview only -- never exported)
// =====================================================================
module reference_tubes() {
    color([0.05, 0.05, 0.05, 0.35]) {
        translate([0, -REF_TUBE_LEN/2, 0]) rotate([-90, 0, 0])
            cylinder(d = SKID_TUBE_OD, h = REF_TUBE_LEN*1.6);
        strut_frame() translate([0, 0, STRUT_BORE_START + 1])
            cylinder(d = STRUT_TUBE_OD, h = REF_TUBE_LEN);
    }
}


// =====================================================================
// RENDER
// =====================================================================
if (PART == "main") {
    skid_tee();
} else {
    color("#f2a620", 0.9) skid_tee();
    if (SHOW_REF_TUBES) reference_tubes();
}
