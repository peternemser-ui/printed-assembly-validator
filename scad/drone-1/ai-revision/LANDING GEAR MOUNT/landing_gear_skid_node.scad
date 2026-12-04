// =====================================================================
// ARRIS M900  -  Landing Gear SKID NODE  (rev 4)
// =====================================================================
// ONE-PIECE 3-tube landing-gear node.  Replaces the stacked pair
// landing_gear_skid_tee.stl (50.53 cm^3) + offset_90_tube_clamp_20mm_
// no_front_nub.stl (65.09 cm^3) = 115.6 cm^3 / ~147 g solid / 7 bolts,
// which the assembly photo (2026-07-30) shows bolted back-to-back on the
// SAME skid tube -- two full collars, two sets of walls and two sets of
// hardware doing one joint's work, with the cross-brace load routed
// leg -> tee sleeve -> SKID TUBE -> clamp collar -> cross tube.
//
// The node carries all three tubes off one body:
//   - SKID tube (20 mm) through a single full-length split SLEEVE,
//     axis = local Y.  Two vertical M3 pinch bosses on gusset wings.
//   - LEG / strut tube (20 mm) in the blind receiver SOCKET rising at
//     STRUT_ANGLE in the XZ plane.  Carried over unchanged from
//     landing_gear_skid_tee.scad rev 3 (socket, root skirt, root fill,
//     ear lobe + buried fin, branding) -- proven, printed geometry.
//   - CROSS-BRACE tube (20 mm) in a split COLLAR running along local X
//     at Z = CROSS_Z (38.1 mm = 1.5 in above the skid axis) and
//     Y = CROSS_Y, reaching inboard toward the drone centreline.
//
// WHY IT IS STRONGER, not just merged:
//   1. Direct load path.  WEB_B ties the cross collar straight into the
//      leg socket wall, so payload hung on the cross brace reacts into
//      the LEG ROOT, not through the skid tube and a second clamp.
//   2. WEB_A is a full-depth shear saddle (sleeve crown -> collar
//      underside, only a 10.6 mm gap to span) instead of the old
//      clamp's slender diagonal rod web.
//   3. The cross collar wall goes 2.2 -> 3.0 mm and its bore clearance
//      0.6 -> 0.4 mm: a stiff, close-fitting collar rather than a
//      compliant one (see PRINT -- ream to a slip fit, this collar is
//      NOT meant to close far).
//   4. Triangulated node: sleeve, socket and collar are mutually
//      braced, so torsion about the skid axis is reacted in shear
//      rather than by a bolted lap joint between two printed parts.
//
// WHY IT IS LIGHTER: the offset clamp's entire 55 mm Y-axis collar,
//   its 4 T-clamp ear lobes and its diagonal web are deleted -- the
//   skid sleeve already grips that tube.  Hardware drops 7 -> 6
//   fasteners, all ONE size (M3x16 + M3 brass insert), reusing the
//   tee rev 3 stack geometry at every station -- and every tube is now
//   held by exactly TWO bolts (rev 3).
//
// rev 2 (2026-07-31, user call): WEB_A's two through-Y lightening
//   windows are SWITCHED OFF -- the shear saddle is now SOLID.  Costs
//   3.7 cm^3 (80.09 -> 83.80, still 27.5% under the pair), and buys
//   back a fully solid primary load path plus the cleanest print of
//   the three revisions: near-flat downfacing area drops 4.75% ->
//   3.20% of surface because the two window tunnel roofs (~480 mm^2 of
//   bridging, the only non-bore bridges on the part) are gone.  The
//   window geometry is retained behind WEB_WINDOWS = false.
//
// rev 3 (2026-08-01, user call): TWO fixes to the leg-socket clamp.
//   (a) SECOND EAR.  The socket had ONE bolt/insert while the sleeve and
//       the cross collar each had two.  STRUT_EAR_Z is now a LIST,
//       [22, 35].  Part hardware goes 5 -> 6 of each, still one size.
//   (b) INSERT ACCESS.  With the ears in their inherited local -X
//       position the insert face landed at world (0.5, +10.25, 48.3)
//       with its insertion axis along +Y -- pointing straight into the
//       cross collar (solid over y 22.7..39.3 at that x/z) and into the
//       x = -3 cross pedestal.  The heat-set iron could not physically
//       reach it in a straight line.  STRUT_CLAMP_ROT = 90 clocks the
//       slit, both ears and both bolt stations about the socket axis so
//       they face AFT into the empty -Y half-space.
//   Also fixes a real inherited BUG: strut_ear_fin() double-applied
//   strut_frame(), so the buried-ear support fin landed inside the bore
//   and was erased -- it has never existed on any part in this family.
//   See the module comment.  Cost of rev 3: +1.76 cm^3, bbox UNCHANGED
//   (the aft ears fit inside the existing envelope).
//
// rev 4 (2026-08-01, user call): FOUR station variants.  STATION replaces
//   the rev 1 MIRROR_X flag and places the part for its landing-gear
//   position; brand_2d() re-flips the engraving on the two chirally
//   mirrored stations so it reads correctly on all four.  Geometry of the
//   part itself is UNCHANGED from rev 3 -- volume, bbox and every probe
//   result carry over, and all four variants measure 85,564 mm^3.
//   VARIANT VERIFICATION (vertex-set comparison of the four exported STLs):
//     FR == AL rotated 180 deg about Z ........... MATCH (one shape)
//     AR == FL rotated 180 deg about Z ........... MATCH (one shape)
//     FL vs AL rotated 180 ....................... DIFFER, as required
//        (a mirror is not a rotation -- the two shapes really are chiral)
//     FL vs AL mirrored in Y ..................... differs ONLY over
//        x 23.6..33.2, y +-1.15, z 19.8..38.7, which is exactly the
//        predicted engraving band on the socket's +X flank: the parts are
//        exact mirrors and only the text is re-flipped.  Same for AR/X.
//   ASSEMBLY VERIFICATION (independent of the transform arithmetic that
//   built the STLs -- ray-cast point-in-mesh against the exported meshes,
//   nodes placed on a virtual gear, 416 surface points per tube):
//     all 4 nodes accept all 3 of their tubes, 0 points in material;
//     legs rise inboard on both skids (+X left, -X right); the forward
//     pair shares one cross tube and the aft pair the other, at
//     Y = +-(leg_half - 31) -- symmetric about the CG.
//
// !! RENDER VERIFIED (2026-08-01, rev 3 CLI re-render):
//    85,564 mm^3 (85.56 cm^3, ~109 g solid PETG) -- 26.0% under the
//    115.6 cm^3 pair it replaces.  53,242 triangles, bbox
//    60.5 x 70.2 x 72.3, min [-26.3, -26.0, -13.3].
//    CGAL "Simple: yes", Volumes: 2 -- ONE connected solid, so no
//    detached shards and no trapped internal cavities (the failure
//    mode that took skid_tee three mesh-fix passes).  STL audit:
//    0 open-boundary edges (WATERTIGHT); 163 tangent-seam edges shared
//    by 4 triangles -- the same benign self-touching class the whole
//    part family shows, slicers handle these.
//    PROBE RIG -- !! run against the live CSG, NOT an STL import.  This
//    mesh has 161 tangent-seam edges, and OpenSCAD REFUSES to import it
//    for booleans ("The given mesh is not closed"), silently yielding an
//    empty object.  Every import-based clearance test therefore reports
//    a FALSE PASS.  The rev 1/2 fit results were collected that way and
//    were worthless; these are not.  Always sanity-check such a rig
//    against a probe you KNOW collides before trusting a pass.
//    Union of ALL probes intersected with the part -> EMPTY (only
//    zero-volume coincident faces, e.g. bolt heads bearing on CB floors):
//      3x nominal 20.0 mm tube, one per bore ........ clear
//      leg tube vs cross tube ....................... 11 mm apart
//      6x M3x16 SHCS (Ø5.6 head) .................... seat clear
//      6x Ø3.9 insert probe ......................... seat clear
//      6x heat-set iron corridor, Ø10 x 45 mm, swept
//         outward from each insert face ............. clear
//      6x driver corridor, Ø6.4 through the CB then
//         Ø8 x 45 mm beyond ......................... clear
//    OVERHANG AUDIT: 3.20% of surface is near-flat downfacing, and
//    every patch of it is an inherent, bridgeable feature -- the three
//    bore crowns and the sleeve pinch-slot ceiling.  Nothing else on
//    the part bridges, and no face hangs unsupported in air (rev 1
//    caught and fixed one: WEB_B's box clip left an 89 mm^2 flat
//    ceiling hanging at z = 20 -- see WB_ARC_R).
//    STL exported: landing_gear_skid_node.stl
//
// PRINT  As modeled: sleeve on the bed (part clipped flat at BED_Z --
//        1 mm chord = print base + ground wear pad), leg socket and
//        cross collar both rising into open air.  8 mm brim, OUTER
//        only (an inner brim would clog the bed-face counterbores).
//        PETG 235/80, 0.24 mm layers, 6 perimeters, 40% gyroid.
//        Supports: none required.  Every added surface is either
//        vertical, bed-tangent or steeper than 45 deg -- the cross
//        collar is carried on WEB_A over its whole length and its
//        pinch pedestals grow UPWARD out of the collar crown (that is
//        why the cross bolts run along Y and not vertically: a +Y
//        stand-off boss would have hung a flat Ø15 underside in free
//        air 25 mm above the bed).  rev 3: the leg socket's ear-lobe
//        underside no longer needs the "light support dab" the tee
//        family always carried -- clocking the ears aft lets
//        strut_ear_fin() (now that it actually exists, see its module
//        comment) run diagonally down in Y and Z at ~45 deg instead of
//        fighting the 65 deg lean at ~25 deg.  The rev 3 overhang audit
//        shows no new near-flat face from either ear.
//        REAM before hardware: all three tube bores print with crown
//        sag -- the sleeve (horizontal), the leg socket (~25 deg off
//        vertical) and the cross collar (horizontal).  100% bridge fan
//        + slow bridges.  The cross collar especially: CROSS_CLEAR is
//        only 0.4 mm, so it is a reamed slip fit, not a squeeze fit.
//        Sideways M3 bores (leg ear + both cross pedestals): ream the
//        Ø3.4 and especially the Ø4.0 insert pilot to true round
//        BEFORE heat-setting.  Vertical sleeve-boss pilots print
//        open-sky and normally need no ream.
//
// COORDS  Local part frame: skid axis = local Y at the origin; bed/
//         ground plane at Z = BED_Z; leg socket axis rises in the XZ
//         plane toward +X/+Z at STRUT_ANGLE; cross-brace axis runs
//         along X at (Y, Z) = (CROSS_Y, CROSS_Z).  +X inboard (drone
//         centreline), -X outboard, +Y forward along the skid.
//         HANDEDNESS: this part is handed (the old tee was not) -- see
//         the VARIANTS block below and the STATION parameter.
//
// VARIANTS (rev 4)  A full gear set is FOUR nodes: forward/aft x left/
//   right.  Two rules fix all four:
//     1. the leg must rise INBOARD, toward the drone centreline, so the
//        left skid needs it toward +X and the right skid toward -X;
//     2. the cross tube must sit BETWEEN the fore and aft legs so the
//        two cross tubes stay symmetric about the CG (CLAUDE.md
//        constraint 2) -- so a FORWARD node carries its collar AFT of
//        its leg and an AFT node carries it FORWARD.  This needs the
//        legs more than 2*CROSS_Y = 62 mm apart along the skid.
//   Left/right is therefore a mirror about X = 0 and forward/aft a
//   mirror about Y = 0.  The part as drawn (leg toward +X, collar
//   toward +Y) is AL.
//
//   !! ONLY TWO UNIQUE SHAPES EXIST.  Two mirrors compose into a plain
//   180 deg rotation about Z, so FR is AL rotated and AR is FL rotated:
//        AL  and  FR   -> one printed shape, x2
//        FL  and  AR   -> the other (its mirror), x2
//   Both are verified congruent below.  All four STLs are still
//   exported, each already oriented for its station, so nothing has to
//   be rotated by hand at assembly -- but only two distinct shapes go
//   on the printer.
//   Export:  openscad -o landing_gear_skid_node_<ST>.stl \
//                     -D 'STATION="<ST>"' landing_gear_skid_node.scad
//
// HARDWARE  ALL fasteners nylon or brass -- NO steel, NO zinc
//           (magnetometer hygiene).  Per part, TWO per tube (rev 3):
//             6x M3x16 bolts  -- 2x sleeve pinch (vertical, head sunk
//               below the wear pad), 2x leg-socket ear (axis in the XZ
//               plane at y ~ -20 after the rev 3 clock), 2x cross-collar
//               pedestal (along Y).
//             6x M3 brass heat-set inserts (5.7 mm, Ø4.0 pilot).
//           Every station uses the same 13.3 / 7.95 mm stack as
//           skid_tee rev 3, so ONE bolt length fits all six.
//           TOOL ACCESS is verified, not assumed -- see the PROBE RIG
//           block.  Iron and driver corridors are swept outward from
//           every face and must clear the part.
//
// AuPt Industries LLC - rev 4 - 2026-08-01
// =====================================================================


/* [Output] */
PART    = "main";               // "main" | "preview"

// rev 4: STATION replaces the old MIRROR_X flag.  One of the four landing-
// gear positions, named <F|A><L|R> = Forward/Aft, Left/Right skid.
//   FL  forward left      AL  aft left
//   FR  forward right     AR  aft right
// Two rules fix every variant (see the VARIANTS block in the header):
//   1. the leg must always rise INBOARD, toward the drone centreline
//      -> left skid needs the leg toward +X, right skid toward -X
//   2. the cross tube must sit BETWEEN the fore and aft legs, so the two
//      cross tubes stay symmetric about the CG
//      -> a FORWARD node carries its collar AFT of the leg, an AFT node
//         carries it FORWARD of the leg
// The part as drawn (leg toward +X, collar toward +Y) is therefore AL.
STATION = "AL";                 // "FL" | "FR" | "AL" | "AR"


/* [Tubes -- all three 20 mm OD, see CLAUDE.md / memory] */
SKID_TUBE_OD  = 20;
STRUT_TUBE_OD = 20;
CROSS_TUBE_OD = 20;
TUBE_CLEAR    = 0.6;            // diametral FDM clearance, skid + leg (skid_tee family fit)
CROSS_CLEAR   = 0.4;            // TIGHTER on the cross collar -- it is a stiff structural
                                 // collar, not a squeeze clamp.  Ream to a slip fit.


/* [Bore chamfers] */
CHAMFER_R = 1.5;                // 45 deg chamfer reach at every bore mouth


/* [Sleeve -- skid tube slips through, axis = local Y] */
SLEEVE_WALL = 4.0;              // radial wall (landing impact loads)
SLEEVE_Y0   = -26;              // aft face
SLEEVE_Y1   = 36;               // fore face (62 mm long; +6 vs the tee to seat WEB_A)
PAD_FLAT    = 1.0;              // chord depth of the flat bed clip = wear pad


/* [Sleeve pinch clamp -- opens outboard (-X), horizontal plane through the axis] */
SLOT_W          = 2.5;          // pinch gap
BOSS_D          = 16;           // wing boss diameter
BOSS_STANDOFF   = 4;            // boss stood off the sleeve wall (insert-iron access)
BOSS_Y          = [-16, 10];    // two wing stations.  The fore boss is pulled back to
                                 // Y = 10 so its Ø16 footprint (Y 2..18) stays 4 mm clear
                                 // of WEB_Y0 -- see the skid_tee rev 1 trapped-pocket
                                 // lesson; a boss hull grazing the web hull is exactly
                                 // the tangency that seals micro-cavities.
GUSSET_T        = 4;            // gusset plate thickness, off-axis
GUSSET_W        = 14;           // gusset plate width along Y
GUSSET_OVERLAP  = 1.5;          // plate embed depth past the sleeve OD


/* [Leg receiver socket -- blind, strut tube seats here] */
STRUT_ANGLE      = 65;          // deg from horizontal -- LOCKED project decision
STRUT_SOCK_OD    = 28;
STRUT_SOCK_L     = 42;          // along its own axis
STRUT_ROOT_T     = 10;          // axis distance from the sleeve axis to the buried root cap
STRUT_BORE_START = 10;          // solid floor below the tube tip (= tube stop)


/* [Leg socket root fill -- self-supporting buttress on the +X side] */
SKIRT_Z     = 10;
SKIRT_TOP   = 16;
SKIRT_FLARE = 3;
SKIRT_R     = 2.5;
FILL_BAND_W = 28;
FILL_FOOT_X = 16;
FILL_FOOT_R = 4;
FILL_FOOT_W = 24;


/* [Leg socket retention -- TWO ear-lobe pairs (rev 3)] */
STRUT_SLIT_Z0  = 16;
STRUT_EAR_Z    = [22, 35];      // rev 3: was the single station 34.  Two stations now,
                                 // matching the two-bolt sleeve and two-bolt cross collar.
                                 // Spans (at EAR_W 11) are 16.5..27.5 and 29.5..40.5 --
                                 // both fully above STRUT_SLIT_Z0 and 1.5 mm clear of the
                                 // z = 42 mouth.
STRUT_EAR_W    = 11;            // rev 3: 12 -> 11 so two ears fit the 26 mm of slit
STRUT_EAR_EXT  = 12;
STRUT_LOBE_T   = 9;
STRUT_EAR_R    = 2.0;
STRUT_FIN_DROP = 16;
STRUT_FIN_FLOOR = 12;           // rev 3: fin anchor floor, was hard-coded to SKIRT_TOP
                                 // (16).  At 12 the LOWER ear gets a 10 mm fin drop
                                 // instead of 6, steepening its underside.
STRUT_CLAMP_ROT = 90;           // rev 3, ACCESS FIX -- clocks the socket's slit, ears and
                                 // bolts about the socket's own axis.  At 0 (the skid_tee
                                 // inheritance) the ears protrude local -X, putting the
                                 // insert face at world (0.5, +10.25, 48.3) with its
                                 // insertion axis along +Y -- straight into the cross
                                 // collar (solid over y 22.7..39.3) and the x = -3 cross
                                 // pedestal.  The heat-set iron simply could not reach it.
                                 // At 90 the ears protrude AFT (world -Y) and the bolt
                                 // axis lies in the XZ plane at y ~ -20, where the whole
                                 // half-space is open air -- both the insert face and the
                                 // bolt head are reachable in a straight line.  The slit
                                 // then opens aft and the HINGE lands on the +Y side,
                                 // which is where WEB_B ties into the collar: the gusset
                                 // now braces the hinge instead of a jaw.


/* [Cross-brace collar -- 20 mm tube along local X] */
CROSS_Z    = 38.1;              // 1.5 in above the skid axis (kept from the old clamp)
CROSS_Y    = 31;                // Y station.  MUST clear the leg tube: the leg axis and
                                 // the cross axis are skew and their common perpendicular
                                 // IS this number, so tube-to-tube gap = CROSS_Y - 20 =
                                 // 11 mm, and the bore-to-bore wall = CROSS_Y - 20.5 =
                                 // 10.5 mm of solid PETG.
CROSS_X0   = -13;               // outboard end of the grip (sits directly over the skid)
CROSS_X1   = 33;                // inboard end (reaches toward the drone centreline)
CROSS_WALL = 3.0;               // 2.2 -> 3.0 vs the old clamp


/* [Cross-collar pinch -- slit opens +Z, pedestals rise off the collar crown] */
CROSS_BOLT_Z  = 53;             // bolt axis, along Y, 3.0 mm clear above the bore crown
CROSS_BOSS_D  = 12;             // pedestal head diameter (Ø6.5 CB + 2.75 mm wall)
CROSS_PED_D   = 22;             // pedestal root diameter, buried at the collar axis
CROSS_BOSS_X  = [-3, 23];       // two pedestal stations, 10 mm in from each collar end
CROSS_LOBE_T  = 9;              // per-lobe thickness in Y off the slit (as the leg ear)


/* [WEB_A -- shear saddle, sleeve crown to cross-collar underside] */
WEB_Y0 = 20;                    // Y clip, aft edge of the saddle.  2 mm clear of the
                                 // fore sleeve boss (BOSS_Y = 10, Ø16 -> Y 2..18).
WEB_Y1 = 41;                    // Y clip, fore edge
WEB_WINDOWS = false;            // rev 2 (user call): the saddle is SOLID.  The two
                                 // through-Y capsules are kept in the code but switched
                                 // off -- set true to restore them (-4.5 cm^3).
WEB_WIN_D   = 6;                // window capsule diameter -- keeps a 2.9 mm ligament
                                 // between the window crown and the collar underside
WEB_WIN_Z   = 19.0;             // window centre Z (mid-gap between sleeve OD and collar)
WEB_WIN_X   = [[-8, 4], [14, 28]];  // [x0, x1] of each capsule slot


/* [WEB_B -- gusset tying the cross collar into the leg socket wall] */
WB_X0 = 4;   WB_X1 = 30;
WB_Y0 = 3;   WB_Y1 = 24;
WB_Z1 = 36.5;                   // clipped BELOW the cross slit plane, so the gusset
                                 // never bridges the collar's pinch gap
WB_ARC_R = 26;                  // the gusset's LOWER boundary is an arc coaxial with the
                                 // cross bore, NOT a flat plane.  A box clip here left a
                                 // ~89 mm^2 horizontal ceiling hanging in free air at
                                 // z = 20 (caught in the rev 1 overhang audit); the arc
                                 // sweeps that face into a curved underside that steepens
                                 // to ~48 deg as it runs inboard to the socket, and its
                                 // shallow outboard end lands on WEB_A.


/* [Pinch hardware -- ONE M3 set for all five stations] */
BOLT_HOLE_D    = 3.4;
CB_D           = 6.5;
CB_DEPTH       = 3.0;           // generic CB depth (open face)
SKID_CB_DEPTH  = 4.5;           // sleeve boss CB -- sinks the head BELOW the wear pad
INS_PILOT_D    = 4.0;
INSERT_L       = 5.7;


/* [Rounding] */
CORNER_R = 1.5;


/* [Branding -- leg socket's +X local flank, inherited from skid_tee rev 3] */
BRAND_TEXT  = "AuPt Industries";
BRAND_FONT  = "Helvetica";
BRAND_SIZE  = 2.2;
BRAND_DEPTH = 1.6;
BRAND_GUARD = 0.4;
BRAND_Z0    = 17;
BRAND_Z1    = 40;


/* [Preview] */
SHOW_REF_TUBES = false;
REF_TUBE_LEN   = 120;


/* [Rendering] */
$fn = 96;
e = 0.01;


// -------- derived --------
SLEEVE_BORE_D = SKID_TUBE_OD  + TUBE_CLEAR;              // 20.6
STRUT_BORE_D  = STRUT_TUBE_OD + TUBE_CLEAR;              // 20.6
CROSS_BORE_D  = CROSS_TUBE_OD + CROSS_CLEAR;             // 20.4
SLEEVE_OD     = SLEEVE_BORE_D + 2*SLEEVE_WALL;           // 28.6
CROSS_OD      = CROSS_BORE_D  + 2*CROSS_WALL;            // 26.4
SLEEVE_L      = SLEEVE_Y1 - SLEEVE_Y0;                   // 62
CROSS_L       = CROSS_X1 - CROSS_X0;                     // 46
BED_Z         = -(SLEEVE_OD/2 - PAD_FLAT);               // -13.3
BOSS_TOP_Z    = SLOT_W/2 + INSERT_L + 1.0;               // 7.95 -- 1.0 mm solid floor
                                                          // between the pilot bottom and
                                                          // the pinch slot = the iron's stop
SLOT_REACH    = SLEEVE_OD/2 + BOSS_STANDOFF + BOSS_D/2 + 2;  // 28.3
STRUT_ROOT    = [STRUT_ROOT_T*cos(STRUT_ANGLE), 0, STRUT_ROOT_T*sin(STRUT_ANGLE)];
STRUT_EAR_SPAN  = 2*(SLOT_W/2 + STRUT_LOBE_T);           // 20.5
STRUT_EAR_TIP_X = STRUT_SOCK_OD/2 + STRUT_EAR_EXT;       // 26
STRUT_BOLT_X    = STRUT_SOCK_OD/2 + STRUT_EAR_EXT/2;     // 20
CROSS_EAR_SPAN  = 2*(SLOT_W/2 + CROSS_LOBE_T);           // 20.5
CROSS_TOP_Z     = CROSS_Z + CROSS_OD/2;                  // 51.3
CROSS_BOT_Z     = CROSS_Z - CROSS_OD/2;                  // 24.9
CROSS_SLOT_REACH = CROSS_BOLT_Z + CROSS_BOSS_D/2 + 4 - CROSS_Z;  // slit height above the axis
BRAND_R_GUARD   = STRUT_SOCK_OD/2 + BRAND_GUARD;         // 14.4
BRAND_ZC        = (BRAND_Z0 + BRAND_Z1) / 2;             // 28.5

// -------- variant derivation (rev 4) --------
RIGHT_SKID = (STATION == "FR" || STATION == "AR");   // mirror about X = 0
FORWARD    = (STATION == "FL" || STATION == "FR");   // mirror about Y = 0
// An ODD number of mirrors leaves the part chirally flipped, which would
// make the engraving read backwards to the viewer facing it.  Pre-mirror
// the 2D text in that case so branding reads correctly on all four.
// Note this is true for exactly FL and AR -- the same two that share a
// physical shape -- so the branding stays consistent within each pair.
BRAND_FLIP = (RIGHT_SKID != FORWARD);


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

// 45 deg chamfer cone at a bore mouth
module bore_chamfer_cone(r_bore) {
    cylinder(r1 = r_bore + CHAMFER_R, r2 = r_bore, h = CHAMFER_R);
}

// place children in the leg socket's local frame (Z = 0 at the buried
// root cap, +Z up the socket axis).  Rotation is about Y only, so
// socket-local Y == world Y.
module strut_frame() {
    translate(STRUT_ROOT) rotate([0, 90 - STRUT_ANGLE, 0])
        children();
}


// =====================================================================
// SLEEVE -- skid tube slips through, axis = local Y.  Full-length pinch
// slot opens outboard (-X); the +X barrel half is the hinge.  Two
// wing-boss gussets carry vertical M3 bolts.  Geometry and the three
// mesh-defect fixes are carried over verbatim from skid_tee rev 3.
// =====================================================================
module sleeve_boss_gusset(ey) {
    // skid_tee rev 1 MESH-DEFECT FIX (kept): the plate is buried
    // GUSSET_OVERLAP into the sleeve wall and widened in Y, and a third
    // anchor slab spans the boss's full Y-reach 1.0 mm inside the sleeve
    // OD, so the hull's inner surface lies in solid material along the
    // whole junction -- no hull-to-sleeve gap can be sealed as air.
    hull() {
        translate([-(SLEEVE_OD/2 + BOSS_STANDOFF), ey, BED_Z])
            rounded_cap_cyl(BOSS_D, BOSS_TOP_Z - BED_Z, 2.0);
        translate([-(SLEEVE_OD/2 - GUSSET_OVERLAP), ey - GUSSET_W/2, BED_Z])
            cube([GUSSET_T, GUSSET_W, BOSS_TOP_Z - BED_Z]);
        translate([-(SLEEVE_OD/2 - 1.0), ey - BOSS_D/2, BED_Z])
            cube([SLEEVE_OD/2 - 1.0 - 11.0, BOSS_D, BOSS_TOP_Z - BED_Z]);
    }
}

module sleeve_barrel() {
    translate([0, SLEEVE_Y0, 0]) rotate([-90, 0, 0])
        rounded_barrel(SLEEVE_OD, SLEEVE_L, CORNER_R);
}

module sleeve_pos() {
    sleeve_barrel();
    for (ey = BOSS_Y) sleeve_boss_gusset(ey);
}

module sleeve_neg() {
    // through-bore + entry chamfers, over-cut 5 mm past both faces
    translate([0, SLEEVE_Y0 - 5, 0]) rotate([-90, 0, 0])
        cylinder(d = SLEEVE_BORE_D, h = SLEEVE_L + 10);
    translate([0, SLEEVE_Y0, 0]) rotate([-90, 0, 0])
        bore_chamfer_cone(SLEEVE_BORE_D/2);
    translate([0, SLEEVE_Y1, 0]) rotate([90, 0, 0])
        bore_chamfer_cone(SLEEVE_BORE_D/2);
    // full-length pinch slot, -X side, horizontal plane through the axis
    translate([-SLOT_REACH, SLEEVE_Y0 - e, -SLOT_W/2])
        cube([SLOT_REACH, SLEEVE_L + 2*e, SLOT_W]);
    // vertical pinch bolts: head CB in the bed face, Ø3.4 through,
    // Ø4.0 insert pilot bored down from the open-sky boss top
    for (ey = BOSS_Y) {
        translate([-(SLEEVE_OD/2 + BOSS_STANDOFF), ey, BED_Z - e])
            cylinder(d = CB_D, h = SKID_CB_DEPTH + e);
        translate([-(SLEEVE_OD/2 + BOSS_STANDOFF), ey, BED_Z - e])
            cylinder(d = BOLT_HOLE_D, h = BOSS_TOP_Z - BED_Z + 2*e);
        translate([-(SLEEVE_OD/2 + BOSS_STANDOFF), ey, BOSS_TOP_Z + e])
            rotate([180, 0, 0])
                cylinder(d = INS_PILOT_D, h = INSERT_L + e);
    }
}


// =====================================================================
// LEG RECEIVER SOCKET -- blind pinch clamp, ONE ear-lobe pair, root
// skirt + root fill + buried-ear support fin.  Carried over from
// skid_tee rev 3 unchanged (incl. the hard mouth clip).
// =====================================================================
module strut_ear_local(sz) {
    hull() {
        intersection() {
            cylinder(d = STRUT_SOCK_OD, h = STRUT_SOCK_L);
            translate([-STRUT_EAR_TIP_X, -STRUT_EAR_SPAN/2, sz - STRUT_EAR_W/2])
                cube([STRUT_EAR_TIP_X, STRUT_EAR_SPAN, STRUT_EAR_W]);
        }
        for (sy = [-1, 1])
            translate([-(STRUT_EAR_TIP_X - STRUT_EAR_R),
                       sy*(SLOT_W/2 + STRUT_LOBE_T - STRUT_EAR_R), sz])
                cylinder(r = STRUT_EAR_R,
                         h = STRUT_EAR_W - 2*STRUT_EAR_R, center = true);
    }
}

// rev 3 BUG FIX (inherited from skid_tee rev 3): this module used to apply
// strut_frame() to each anchor while ALREADY being invoked inside
// strut_frame() in strut_socket_pos() -- a double transform.  The anchors
// landed at socket-local (-3.16, 0, 50.0) and (0.05, 0, 30.9), i.e. 0.05 and
// 3.2 mm from the socket AXIS: the whole fin fell inside the Ø20.6 bore and
// past the z = 42 mouth clip, so the bore cut and the axial clip erased it.
// The buried-ear fin has therefore never existed on any part in this family,
// which is why the print-checker kept flagging the ear underside as a raw
// ~25 deg overhang.  Anchors are now expressed in plain socket-local coords,
// so the fin is real -- and because rev 3 also clocks the ear aft, the fin
// runs diagonally down in Y and Z instead of fighting the 65 deg lean.
module strut_ear_fin(sz) {
    hull() {
        translate([-(STRUT_EAR_TIP_X - STRUT_EAR_R), 0, sz])
            sphere(r = STRUT_EAR_R);
        translate([-(STRUT_SOCK_OD/2 - 1), 0, max(sz - STRUT_FIN_DROP, STRUT_FIN_FLOOR)])
            sphere(r = 3);
    }
}

// clock the socket's clamp features (slit, ears, fins, bolt stations) about
// the socket's own axis -- see STRUT_CLAMP_ROT
module strut_clock() { rotate([0, 0, STRUT_CLAMP_ROT]) children(); }

// bare socket barrel -- reused as a hull anchor by web_b()
module strut_barrel() {
    strut_frame() rounded_cap_cyl(STRUT_SOCK_OD, STRUT_SOCK_L, CORNER_R);
}

module strut_socket_pos() {
    strut_frame()
        intersection() {
            union() {
                rounded_cap_cyl(STRUT_SOCK_OD, STRUT_SOCK_L, CORNER_R);
                hull() {
                    translate([0, 0, SKIRT_TOP])
                        cylinder(d = STRUT_SOCK_OD, h = 2);
                    translate([0, 0, SKIRT_Z])
                        rotate_extrude()
                            translate([STRUT_SOCK_OD/2 + SKIRT_FLARE, 0])
                                circle(r = SKIRT_R);
                }
                strut_clock()
                    for (sz = STRUT_EAR_Z) {
                        strut_ear_local(sz);
                        strut_ear_fin(sz);
                    }
            }
            // skid_tee rev 1 fix: hard-clip the socket assembly to its own
            // axial span so no positive material can survive past the mouth
            cylinder(d = 2*(STRUT_EAR_TIP_X + 4), h = STRUT_SOCK_L);
        }
    socket_root_fill();
}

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
        translate([0, 0, STRUT_SOCK_L]) rotate([180, 0, 0])
            bore_chamfer_cone(STRUT_BORE_D/2);
        strut_clock() {
            translate([-(STRUT_EAR_TIP_X + e), -SLOT_W/2, STRUT_SLIT_Z0])
                cube([STRUT_EAR_TIP_X + e, SLOT_W, STRUT_SOCK_L - STRUT_SLIT_Z0 + 5]);
            // rev 3: BOTH ear bolts.  Ø6.5 CB on the -Y lobe face, Ø3.4
            // through, Ø4.0 insert pilot from the +Y lobe's outer face.
            // After the 90 deg clock these two faces point inboard-down and
            // outboard-up respectively, both at world y ~ -20 in open air.
            for (sz = STRUT_EAR_Z) {
                translate([-STRUT_BOLT_X, -(STRUT_EAR_SPAN/2 + e), sz])
                    rotate([-90, 0, 0]) {
                        cylinder(d = CB_D, h = CB_DEPTH + e);
                        cylinder(d = BOLT_HOLE_D, h = STRUT_EAR_SPAN + 2*e);
                    }
                translate([-STRUT_BOLT_X, STRUT_EAR_SPAN/2 + e, sz])
                    rotate([90, 0, 0])
                        cylinder(d = INS_PILOT_D, h = INSERT_L + 0.5 + e);
            }
        }
    }
}


// =====================================================================
// CROSS-BRACE COLLAR -- 20 mm tube along local X at (CROSS_Y, CROSS_Z).
// Split collar: the pinch slit is a Y-thin slab running from the bore
// axis UPWARD, so the two jaws are the +Y and -Y halves and the hinge
// is the bottom strap (which is where WEB_A lands -- a deliberately
// stiff hinge; see the CROSS_CLEAR note in the header).
//
// The two pinch stations are PEDESTALS that grow up out of the collar
// crown -- hull of a 22 mm Y-cylinder buried on the collar axis and a
// 12 mm Y-cylinder at the bolt height.  Both have the same Y span, so
// the pedestal's +/-Y faces are dead-flat vertical planes for the
// counterbore and the insert pilot, and every flank rises at ~71 deg.
// Nothing on this collar overhangs.
// =====================================================================
module cross_barrel() {
    translate([CROSS_X0, CROSS_Y, CROSS_Z]) rotate([0, 90, 0])
        rounded_barrel(CROSS_OD, CROSS_L, CORNER_R);
}

module cross_pedestal(xs) {
    hull() {
        translate([xs, CROSS_Y - CROSS_EAR_SPAN/2, CROSS_BOLT_Z])
            rotate([-90, 0, 0]) cylinder(d = CROSS_BOSS_D, h = CROSS_EAR_SPAN);
        translate([xs, CROSS_Y - CROSS_EAR_SPAN/2, CROSS_Z])
            rotate([-90, 0, 0]) cylinder(d = CROSS_PED_D, h = CROSS_EAR_SPAN);
    }
}

module cross_pos() {
    cross_barrel();
    for (xs = CROSS_BOSS_X) cross_pedestal(xs);
}

module cross_neg() {
    // through-bore + entry chamfers, over-cut 5 mm past both faces
    translate([CROSS_X0 - 5, CROSS_Y, CROSS_Z]) rotate([0, 90, 0])
        cylinder(d = CROSS_BORE_D, h = CROSS_L + 10);
    translate([CROSS_X0, CROSS_Y, CROSS_Z]) rotate([0, -90, 0])
        bore_chamfer_cone(CROSS_BORE_D/2);
    translate([CROSS_X1, CROSS_Y, CROSS_Z]) rotate([0, 90, 0])
        bore_chamfer_cone(CROSS_BORE_D/2);
    // pinch slit: SLOT_W in Y, from the bore axis up past the pedestal tops
    translate([CROSS_X0 - e, CROSS_Y - SLOT_W/2, CROSS_Z])
        cube([CROSS_L + 2*e, SLOT_W, CROSS_SLOT_REACH + 5]);
    // pedestal bolts, axis along Y: 6.5 mm CB on the -Y face, 3.4 mm
    // through the full ear span, 4.0 mm insert pilot from the +Y face
    for (xs = CROSS_BOSS_X) {
        translate([xs, CROSS_Y - (CROSS_EAR_SPAN/2 + e), CROSS_BOLT_Z])
            rotate([-90, 0, 0]) {
                cylinder(d = CB_D, h = CB_DEPTH + e);
                cylinder(d = BOLT_HOLE_D, h = CROSS_EAR_SPAN + 2*e);
            }
        translate([xs, CROSS_Y + CROSS_EAR_SPAN/2 + e, CROSS_BOLT_Z])
            rotate([90, 0, 0])
                cylinder(d = INS_PILOT_D, h = INSERT_L + 0.5 + e);
    }
}


// =====================================================================
// WEB_A -- shear saddle from the sleeve crown to the cross-collar
// underside.  Built as the hull of a coaxial band on the sleeve barrel
// and the collar barrel itself, then clipped to a Y slab.  Because the
// hull only fills where BOTH anchors contribute, it tapers away by
// itself below the collar's own Y footprint -- no hand-tuned wedge.
// Every flank falls at >= 46 deg down to the sleeve, so it is
// self-supporting off the bed.
// =====================================================================
module web_a() {
    difference() {
        intersection() {
            hull() {
                translate([0, WEB_Y0, 0]) rotate([-90, 0, 0])
                    cylinder(d = SLEEVE_OD, h = SLEEVE_Y1 - WEB_Y0);
                cross_barrel();
            }
            translate([-100, WEB_Y0, -100]) cube([200, WEB_Y1 - WEB_Y0, 200]);
        }
        if (WEB_WINDOWS) web_a_windows();
    }
}

// through-Y capsule windows in the saddle's mid-band -- I-beam the web
// without touching either bore wall
module web_a_windows() {
    for (w = WEB_WIN_X)
        hull()
            for (wx = w)
                translate([wx, WEB_Y0 - 5, WEB_WIN_Z]) rotate([-90, 0, 0])
                    cylinder(d = WEB_WIN_D, h = WEB_Y1 - WEB_Y0 + 10);
}


// =====================================================================
// WEB_B -- gusset tying the cross collar into the LEG SOCKET wall.
// This is the whole point of the merge: it gives cross-brace payload a
// direct path into the leg root instead of routing it through the skid
// tube and a second bolted clamp.  Built as the hull of the two
// barrels clipped to a box, so both ends land DEEP inside solid
// material -- no tangency, which is what seals micro-cavities in this
// part family.  The box is clipped below the collar's slit plane so
// the gusset never bridges the pinch gap.
// =====================================================================
module web_b() {
    intersection() {
        hull() { strut_barrel(); cross_barrel(); }
        translate([WB_X0, WB_Y0, -50])
            cube([WB_X1 - WB_X0, WB_Y1 - WB_Y0, WB_Z1 + 50]);
        // lower boundary = arc coaxial with the cross bore (see WB_ARC_R)
        translate([-100, CROSS_Y, CROSS_Z]) rotate([0, 90, 0])
            cylinder(r = WB_ARC_R, h = 200);
    }
}


// =====================================================================
// BRANDING -- leg socket's +X local flank, the one face on the part
// with no slit, ear, gusset or web anywhere near it (WEB_B starts at
// Y = WB_Y0 = 3, the text sits at Y ~ 0 +/- 1.1).  Baseline runs along
// the socket AXIS so it reads bottom-to-top up the rising leg.  Frame
// mapping and the handedness check are as worked out in skid_tee rev 3:
// baseline -> local +Z, up -> local -Y, extrude -> local +X, and
// (+Z) x (-Y) = +X matches the outward normal, so it is NOT mirrored
// for a viewer standing on the +X side.
// =====================================================================
module brand_neg() {
    strut_frame()
        translate([BRAND_R_GUARD - BRAND_DEPTH, 0, BRAND_ZC])
            rotate([0, -90, 0])
                rotate([180, 0, 0])
                    linear_extrude(height = BRAND_DEPTH + e)
                        brand_2d();
}

// rev 4: mirroring the part for its station would mirror the engraving too.
// A 2D flip about the text's own baseline axis restores correct reading --
// verified by the handedness check above for both mirror cases: an X mirror
// leaves baseline/up alone and flips the normal, a Y mirror leaves
// baseline/normal alone and flips up; in both cases reversing the baseline
// re-satisfies baseline x up = outward normal.
module brand_2d() {
    if (BRAND_FLIP)
        mirror([1, 0, 0])
            text(BRAND_TEXT, size = BRAND_SIZE, font = BRAND_FONT,
                 halign = "center", valign = "center");
    else
        text(BRAND_TEXT, size = BRAND_SIZE, font = BRAND_FONT,
             halign = "center", valign = "center");
}


// =====================================================================
// SKID NODE -- top level.  Build order: union positives -> subtract
// negatives -> bed-clip intersection (house rule -- no positive may
// re-cap a bore mouth).
// =====================================================================
module skid_node() {
    intersection() {
        difference() {
            union() {
                sleeve_pos();
                strut_socket_pos();
                cross_pos();
                web_a();
                web_b();
            }
            sleeve_neg();
            strut_socket_neg();
            cross_neg();
            brand_neg();
        }
        translate([-200, -200, BED_Z]) cube([400, 400, 400]);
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
        translate([CROSS_X0 - REF_TUBE_LEN/2, CROSS_Y, CROSS_Z]) rotate([0, 90, 0])
            cylinder(d = CROSS_TUBE_OD, h = REF_TUBE_LEN*1.4);
    }
}


// =====================================================================
// RENDER
// =====================================================================
// rev 4: place the part for its landing-gear station.  Left/right is a
// mirror about X = 0, forward/aft a mirror about Y = 0; the part as drawn
// is AL.  FL and AR come out chirally identical to each other (and AL and
// FR likewise), so there are only TWO unique shapes to print -- each used
// twice, the second time rotated 180 deg about Z.  All four are emitted
// anyway, already oriented for their position, so nothing has to be
// rotated by hand at assembly.
module maybe_mirror(v, on) { if (on) mirror(v) children(); else children(); }

module node_handed() {
    maybe_mirror([1, 0, 0], RIGHT_SKID)
        maybe_mirror([0, 1, 0], FORWARD)
            skid_node();
}

if (PART == "main") {
    node_handed();
} else {
    color("#f2a620", 0.9) node_handed();
    if (SHOW_REF_TUBES) reference_tubes();
}
