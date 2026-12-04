// =====================================================================
// ARRIS M900  -  Tail-fin concepts for 12 m/s survey flight   REV 6
//                AuPt Industries  -  2026-10-26
// =====================================================================
// VERSION STAMP IS A HOUSE RULE.  REV / REV_DATE at the top of the
// customizer block drive (a) the engraving on every part this file
// produces, (b) the title block that render_previews.ps1 burns into every
// preview PNG, and (c) the README title.  Bump REV and everything downstream
// re-labels itself.  Never ship a part or a page without its rev on it.
// =====================================================================
// FIVE mount concepts + ONE common fin blade, all hanging off the same
// 26 mm CF cross-brace tube that carries data-logger-platform-26_AI (the
// logger platform is at the AFT end of the airframe and is the natural
// place for a passive yaw fin: it already sits behind the CG, on the
// centreline, and gives a 0.5-0.9 m arm).  Every mount takes the same
// FIN BLADE via a 40 mm root tab in a slotted socket, pinned by two M3
// NYLON bolts.  Fins are what cancel the airframe's body-fixed yaw
// moment (measured -180 us motor split at 5 m/s, scales v^2, ~-1000 us
// at 12 m/s vs 200 us MOT_YAW_HEADROOM) with air instead of motor
// torque.  See Concepts_12ms_Survey_Airframe_2026-08-17.pdf.
//
// WHY THESE FIVE
//   1  AFT COLLAR + DORSAL FIN     one blade, single 26 mm collar aft of the
//                                  platform (same hoop / pinch-ear / brass
//                                  insert as the platform's own collars).
//                                  Simplest.  0.023 m^2, arm = wherever the
//                                  collar sits (recommend >= 0.5 m aft CG).
//   2  RIM-RIDER TWIN FINS         two brackets that saddle the platform's
//                                  10 mm retaining rim on the +/-X sides at
//                                  the aft end, one M3 through the rim wall,
//                                  fins canted 20 deg outboard (shallow V).
//                                  0.046 m^2 at ~0.55 m; no new tube.
//   3  TUBE-END X-TAIL             40 mm sleeve over the aft tube END, four
//                                  SMALL blades at 45/135/225/315 deg (X so
//                                  the lower pair clears the ground line),
//                                  closed end wall doubles as the tube cap;
//                                  one nylon cross-bolt through the tube.
//                                  0.048 m^2 total but half of it is
//                                  vertical projection: 0.034 m^2 effective
//                                  yaw + 0.034 m^2 effective pitch damping.
//   4  V-SADDLE TWIN FINS          two-piece clamp (base + cap, 4x M3 nylon)
//                                  anywhere on the tube aft of the platform,
//                                  two blades at +/-35 deg dihedral.  Widest
//                                  base, best for a longer arm on a bare
//                                  tube.  0.046 m^2 (0.038 effective yaw).
//   6  BATTERY PACK + FIN (rev 5)  ONE part on a 25 mm tube: a Zeee 3300 mAh
//                                  4S pack slung under the tube in a strapped
//                                  cage, the same dorsal fin socket on the
//                                  crown, side-split pinch clamp between them.
//                                  Pack doubles as the aft ballast.  25 mm
//                                  bore -- NOT interchangeable with 1-5.
//   5  EXTENSION COUPLER + FIN     26 -> 22 mm step coupler that ADDS a tail
//                                  tube (the spare 20 ID / 22 OD sub-arm) to
//                                  the brace, with a dorsal socket at the
//                                  joint.  Buys a longer arm (fin at 0.9 m+ =
//                                  a smaller fin does the same job) and a
//                                  place for a second fin further aft.
//
// FIN BLADE  (PART = "fin" | "fin_small")
//   Flat plate FIN_T thick, 20 deg sweep, root tab TAB_L long with two M3
//   holes 24 mm apart.  rev 4: the LE is a convex curve (FIN_LE_BULGE out
//   from the straight 20 deg line at mid-span), the tip corners are
//   FIN_TIP_R = 20 mm, and the LE + tip carry a full bullnose (r = FIN_T/2)
//   while root and TE stay square.  Standard blade
//   span 240 / root 140 / tip 90 = ~0.028 m^2, ~75 g in PETG.  Small
//   blade (concept 3) span 130 / root 90 / tip 60 = 0.010 m^2, ~30 g.
//   Sized from the concept sheet's 0.03-0.06 m^2 total-fin recommendation
//   for a fin at ~0.6 m arm; at 12 m/s and 5 deg sideslip one standard
//   blade gives ~0.4 N side force = ~0.25 N.m of yaw at 0.6 m.  It is a
//   4 mm flat plate on purpose: printable flat with no support, symmetric
//   (no camber = no built-in yaw trim), and stiff enough for 12 m/s.
//   Trim by moving the fin aft or adding the second fin, not by camber.
//
// FASTENERS (all NON-FERROUS, magnetic hygiene as the platform)
//   Fin-to-socket   2x M3 x 16 mm NYLON SHCS + M3 NYLON nuts per blade
//                   (through-holes both socket walls and the tab; nut sits
//                   in a hex trap on the +X socket face).
//                   CONCEPT 1 (rev 2): 2x M3 x 16 mm SHCS (brass or nylon)
//                   into 2x M3 x 5.7 mm BRASS heat-set inserts in the +X
//                   socket wall (7.5 mm thick there) — no nuts, and the
//                   blade can be swapped from one side.  Insert hole 4.0
//                   as the collar's, 6.2 deep, seat from the +X face.
//   Collar pinch    concept 1, 3, 5: 1x M3 x 16 mm BRASS SHCS into 1x
//                   M3 x 5.7 mm BRASS heat-set insert per collar station
//                   (identical to the platform's collar kit).
//   Saddle (4)      4x M3 x 20 mm NYLON SHCS + 4x M3 NYLON nuts (nut traps
//                   in the cap).
//   Rim rider (2)   1x M3 x 16 mm NYLON SHCS + nut through the rim wall
//                   per bracket — DRILL the platform rim 3.4 mm at the
//                   bracket's hole (Y = RIM_Y, Z = rim mid-height).
//   Tube-end (3)    1x M3 x 40 mm NYLON SHCS + nut, cross-bolted THROUGH the
//                   tube: drill the CF tube 3.4 mm across, 20 mm from its end
//                   (low-stress end zone; the sleeve's closed wall caps it).
//   Coupler (5)     one brass pinch bolt per bore, as the collar.
//
// PRINT  Fin blades: FLAT on the bed, LE bead down is fine (r = FIN_T/2 =
//        flush), no support, 5 mm brim, 4 walls, 25 % gyroid.
//        Concept 1 collar mount, concept 3 sleeve, concept 5 coupler:
//        stand ON THE TUBE-AXIS END (bore vertical) — no support, the fin
//        slot is then a vertical channel open on one side.
//        Concept 2 rim brackets: lay on a Y END FACE (legs, socket and
//        gusset all end at Y = +/-26, coplanar) — every feature is then a
//        vertical wall, no support; print L and R (mirrored) — both exported.
//        Concept 4 saddle: base with sockets UP (as modelled, needs tree
//        support under the two canted sockets — or print each socket
//        face down: they lean 35 deg, inside the 45 deg rule if you flip
//        the part onto one socket face); cap flat face down, no support.
//        PETG 245/70 per config.json, 0.20 mm layers, 4 walls, 35 % gyroid
//        for the mounts.  PLA creeps under bolt tension — re-torque.
//
// COORDS  +X drone right, +Y drone forward (along tube), +Z up.
//         Z = 0 at the tube axis for every mount.  Fin blade is modelled
//         flat: chord along +Y (LE at low Y... see fin_blade), span +X,
//         thickness +Z, tab at X < 0.
//
// HOW TO EXPORT  (OpenSCAD 2021.01 CLI, run from this folder)
//   openscad -o c1_collar_dorsal.stl -D CONCEPT=1 -D 'PART="mount"' tail_fin_concepts_AI.scad
//   openscad -o c6_batt_fin_mount_25.stl -D CONCEPT=6 -D 'PART="mount"' tail_fin_concepts_AI.scad
//   openscad -o fin_blade_std.stl              -D 'PART="fin"'       tail_fin_concepts_AI.scad
//   ... see export_stls.ps1 next to this file for the full set.
//   PART = "mount" | "mount_L" | "mount_R" | "cap" | "fin" | "fin_small"
//        | "fin_brand" | "fin_small_brand"   (the letters only, for 2-colour)
//        | "fin_2c"                           (preview: body white + letters red)
//   SHOW_ASSEMBLY = true renders concept CONCEPT with its blades in place
//   (preview only, not for export).
//
// Peter Freedman / AuPt Industries - rev 1 - 2026-08-17
// rev 2 - 2026-08-17 - concept 1 socket takes M3 BRASS heat-set inserts
//         (+X wall thickened 4 -> 7.5 mm, insert pockets replace the nylon
//         nut traps; bolts unchanged M3 x 16).  Only c1 STL re-exported.
// rev 3 - 2026-08-18 - TWO-COLOUR FIN BRANDING.  "AuPt Industries" on the
//         std blade is now 12 mm cap height (~48 pt) at 30 % span, and the
//         letters are a separate solid (PART="fin_brand") cut THROUGH the
//         plate (FIN_BRAND_STYLE="thru") so the red reads flush on both
//         faces (mirrored on the left face - it's a stencil).  Enclosed
//         counters (A, P, d, e) become islands of the body; fine printed
//         flat on the bed as one multi-part object, they fuse to the letters.
//         Tail number TAIL_TEXT (9 mm Helvetica Bold Italic) at 21.5 % span,
//         root side of the brand, same red part.  Print: load fin_blade_std.stl +
//         fin_blade_std_brand.stl together as ONE multi-part object (Bambu/
//         Orca/PrusaSlicer: "yes" to the load-as-single-object prompt), body
//         = white, brand = red.  Single-extruder route: FIN_BRAND_RAISED=true
//         puts the letters proud of the top face instead (fin_blade_std_raised
//         .stl + _raised_brand.stl) and you add a filament change at Z=4.0.
//         Text orientation fixed to read right-side-up from the drone's
//         right (top face) with the tip trailing aft.
// rev 4 - 2026-08-19 - TALLER, ROUNDER BLADE for the A2L bed (330 x 320).
//         FIN_SPAN 200 -> 240 (+22 % area, 0.028 m^2).  Leading edge is now
//         a convex quadratic curve (FIN_LE_BULGE = 12 mm proud of the old
//         straight 20 deg line), tip corners FIN_TIP_R 8 -> 20 mm, and the
//         bullnose (r = FIN_T/2, minkowski of the inset planform with a
//         sphere) runs along the LE and tip - tangent into the corner
//         fillets, no more bead spikes - while root edge and TE stay square.  New FIN_BRAND_STYLE = "none"
//         exports a plain body for the Illustrator artwork pipeline
//         (make_fin_eps.py -> design in AI -> make_fin_3mf_from_eps.py).
// rev 5 - 2026-10-24 - CONCEPT 6: concept 1 grown into a battery pack.  One
//         printed part on a 25 mm OD tube that carries a Zeee 3300 mAh 4S pack
//         AND the standard fin blade: strapped cage under the tube, the rev 2
//         brass-insert fin socket on the crown, and a SIDE-SPLIT pinch collar
//         between them (slot and ears on -X, two vertical M3 brass bolts) --
//         because the crown is taken by the fin and the belly by the pack, so
//         neither end of the vertical diameter is free for ears.  Blade, socket
//         and tab geometry are untouched: a blade printed for concept 1 drops
//         straight in.  Pack size lives in BATT_L/W/H -- MEASURE YOURS.
// =====================================================================


/* [Version — AuPt house rule: every part and every page carries its rev] */
REV      = 6;                // engraved on every part, burned into every preview
REV_DATE = "2026-10-26";     // and printed in the README title / revision table

/* [Selector] */
CONCEPT = 1;                 // 1..6, see header
PART    = "mount";           // "mount" | "mount_L" | "mount_R" | "cap" | "base" | "mount_rev5"
                             // | "fin" | "fin_small" | "fin_brand" | "fin_small_brand" | "fin_2c"
SHOW_ASSEMBLY = false;       // preview a whole concept with blades fitted


/* [Tube — the 26 mm cross brace, as data-logger-platform-26_AI] */
TUBE_OD = 26;
BORE_D  = 26.4;              // +0.4 house clearance
WALL    = 3.0;
CLAMP_L = 39;                // 1.5 x OD collar length
SLOT_W  = 1.2;               // pinch slot

/* [Tail extension tube for concept 5 — the 20 ID / 22 OD sub-arm tube] */
EXT_OD  = 22;
EXT_BORE_D = 22.4;
EXT_CLAMP_L = 33;            // 1.5 x OD


/* [Fin blade — standard] */
FIN_SPAN   = 240;            // root to tip along the blade (rev 4: was 200)
FIN_ROOT_C = 140;            // root chord
FIN_TIP_C  = 90;             // tip chord
FIN_SWEEP  = 20;             // LE sweep, deg (tip trails root)
FIN_T      = 4.0;            // plate thickness
FIN_TIP_R  = 20;             // tip corner radius (rev 4: was 8)
FIN_LE_BULGE = 12;           // convex LE: bulge out from the straight swept line at mid-span, mm
FIN_LE_N   = 40;             // LE curve segments

/* [Fin blade — small (concept 3 X-tail)] */
FINS_SPAN   = 130;
FINS_ROOT_C = 90;
FINS_TIP_C  = 60;

/* [Root tab — common to both blades] */
TAB_L      = 40;             // tab length into the socket
TAB_C      = 44;             // tab chord (width along the chord direction)
TAB_AT     = 0.32;           // tab centred at this fraction of the root chord
TAB_HOLE_D = 3.4;            // M3 clearance
TAB_HOLE_P = 24;             // hole pitch along the tab (two holes)
TAB_HOLE_Z = [11, 29];       // hole depths from the socket mouth (tab root)

/* [Fin socket — common to every mount] */
SOCK_SLOT_W = 4.5;           // slot for the 4.0 mm tab
SOCK_WALL   = 4.0;           // wall each side of the slot (X)
SOCK_FLOOR  = 3.0;           // material under the tab
SOCK_END    = 4.0;           // wall past the tab ends (chord direction)
NUT_AF      = 5.6;           // M3 nylon nut across-flats (hex trap)
NUT_T       = 2.6;
SOCK_WALL_INS = 7.5;         // +X wall when the socket takes heat-set inserts (5.7 insert + 1.8 land)
INS_L       = 5.7;           // M3 brass heat-set insert length
INS_POCKET  = INS_L + 0.5;   // pocket depth (insert seats flush, 0.5 under)
INS_LEAD_D  = 4.6;           // 0.5 mm lead-in mouth so the insert starts square

/* [Concept 1 — collar + dorsal fin] */
C1_INSERTS  = true;          // rev 2: fin-socket bolts thread into brass inserts (not nut traps)

/* [Pinch ears — as platform] */
EAR_XW = 10; EAR_YW = 20; EAR_H = 12; EAR_R = 2.5; EAR_TRIM_Z = 1.0;
CB_BOLT_D = 3.4; CB_HEAD_D = 6.0; CB_HEAD_H = 5.0; INSERT_D = 4.0;

/* [Concept 2 — rim rider on the platform's retaining rim] */
PLAT_X   = 130;              // platform plate width — rim outer faces at +/-65
RIM_W    = 3.0;              // rim wall
RIM_H    = 10.0;             // rim height above plate top
RIM_GAP  = 3.5;              // channel width over the 3.0 rim wall
RR_LEN   = 52;               // bracket length along the rim (Y) = SOCK_LEN so the Y end faces are coplanar (print face)
RR_WALL  = 4.0;              // channel walls
RR_CANT  = 20;               // fin cant outboard from vertical, deg
RIM_Y    = -60;              // recommended bracket centre along the platform (aft third)

/* [Concept 3 — tube-end X-tail] */
XT_FIN_ANGLES = [45, 135, 225, 315];   // from +Z about the tube axis
XT_LEN   = 40;               // sleeve length over the tube end
XT_END_T = 3.0;              // closed end wall (caps the tube)

/* [Concept 4 — V saddle] */
VS_DIHEDRAL = 35;            // each fin from vertical, deg
VS_LEN      = 44;            // clamp length along tube
VS_BOLT_X   = 21;            // clamp bolts at +/-X, along Z
VS_BOLT_Y   = 14;            // and +/-Y
VS_FLANGE_X = 30;            // half-width of the clamp flange

/* [Concept 5 — extension coupler] */
CP_MID_T    = 6;             // solid step between the two bores

/* [Concept 6 — Zeee 3300 mAh 4S battery pack + dorsal fin, 25 mm tube] */
C6_TUBE_OD  = 25;            // 25 mm OD carbon tube (NOT the 26 mm brace)
C6_BORE_D   = 24.9;          // rev 6: 0.1 UNDER nominal OD so the two half shells
                             //   actually pinch the tube.  Raise to 25.1 if your
                             //   tube measures over 25.0 and the joint will not close.
C6_WALL     = 3.5;           // hoop wall
C6_CLAMP_L  = 56;            // collar length along the tube (2.24 x OD)
C6_PINCH_Y  = [-18, 18];     // clamp bolt stations along the tube (x2 sides = 4 bolts)
C6_STYLE    = "solid";       // "solid" = c6a walled cage | "voronoi" = c6b rib net

/* [Concept 6 rev 6 — split clamp.  THE FIX: insert pockets open to the sky] */
C6_JOINT_GAP = 0.8;          // total closure travel between the flange faces
C6_FL_X      = 12;           // clamp flange reach outboard of the hoop OD
C6_FL_YW     = 22;           // flange pad length along the tube
C6_FL_BASE_T = 9.0;          // base flange thickness below the joint (insert + land)
C6_FL_CAP_T  = 7.0;          // cap flange thickness above the joint (counterbore + land)
C6_BOLT_DX   = 5.5;          // clamp bolt centre, outboard of the hoop OD -> X = +/-21.7
C6_CB_D      = 6.2;          // M3 socket-head counterbore in the cap flange
C6_CB_H      = 3.4;

/* [Concept 6 — Voronoi cage, used when C6_STYLE = "voronoi"] */
VOR_CELL    = 13;            // mean cell pitch, mm
VOR_RIB     = 2.6;           // rib width left between cells
VOR_R       = 2.0;           // cell corner radius (no stress risers, no sliver tips)
VOR_JIT     = 0.34;          // grid jitter as a fraction of the pitch (0 = plain grid)
VOR_BORDER  = 3.0;           // solid frame kept around every panel
VOR_SEED    = 42;            // change for a different cell pattern, same statistics

/* [Concept 6 — rev 5 legacy side-split collar (PART = "mount_rev5" only)] */
C6_SLOT_W   = 1.2;           // pinch slot — opened to -X, bolt axis Z
C6_EAR_X    = 12;            // ear pad reach outboard of the hoop OD
C6_EAR_YW   = 22;            // ear pad length along the tube
C6_EAR_UP_T = 8;             // upper lip pad thickness (bolt clearance)
C6_EAR_LO_T = 10;            // lower lip pad thickness — the UNREACHABLE insert

/* [Concept 6 — THE PACK.  Measure yours: these three numbers are the whole fit] */
BATT_L = 139;                // Zeee 3300 mAh 4S 14.8 V — nominal length
BATT_W = 43;                 //   width
BATT_H = 29;                 //   height
BATT_CLR_L = 2.5;            // total slop along the pack
BATT_CLR_W = 2.5;            // total slop across it (shrink-wrap bulge)
BATT_CLR_H = 1.5;            // total slop in height

/* [Concept 6 — cage] */
CAGE_WALL   = 3.0;
CAGE_FLOOR  = 3.0;
CAGE_DECK   = 4.0;           // roof between the pack and the tube (>= C6_WALL + 0.5)
CAGE_FLANGE = 10;            // floor flange outboard of each wall — carries the strap slot
STRAP_W     = 25;            // velcro strap width
STRAP_T     = 3.5;           // strap slot thickness
STRAP_Y     = [-47, 47];     // strap stations along the tube (fore and aft of the collar)
AFT_BAND_L  = 10;            // roof band across the open aft mouth (ties the wall tops)
LEAD_W      = 24;            // XT60 / balance-lead notch in the forward end wall
LEAD_H      = 15;
C6_WINDOWS  = true;          // side + floor lightening / cooling windows

/* [Branding] */
BRAND_TEXT  = "AuPt Industries";
BRAND_SIZE  = 6;             // mounts and the small blade (cap height, mm)
BRAND_DEPTH = 1.0;           // engrave / inlay depth
FIN_BRAND_SIZE   = 12;       // std blade: 12 mm cap height ~ 48 pt (110 mm wide in Helvetica)
FIN_BRAND_AT     = 0.30;     // text centre at this fraction of span (chord there = 125 mm)
TAIL_TEXT  = "N000AB"; // registration / tail number, std blade, root side of the brand
TAIL_SIZE  = 9;              // 25 % smaller than FIN_BRAND_SIZE
TAIL_FONT  = "Helvetica:style=Bold Italic";
TAIL_AT    = 0.215;          // text centre at this fraction of span (~6 mm gap below the brand)
FIN_BRAND_STYLE = "thru";    // "thru"  : letters cut through the full FIN_T, red shows flush on BOTH faces (AMS/MMU)
                             // "inlay" : letters flush in a BRAND_DEPTH pocket, top face only (AMS/MMU)
                             // "raised": letters BRAND_DEPTH proud of the top face (single extruder, M600 at Z = FIN_T)
                             // "none"  : plain body, no letters (artwork comes from the Illustrator EPS pipeline)

/* [Rendering] */
$fn = 96;
e   = 0.01;


// ---------- derived ----------
BORE_R    = BORE_D / 2;                 // 13.2
OUTER_R   = BORE_R + WALL;              // 16.2
EXT_BORE_R = EXT_BORE_D / 2;            // 11.2
EXT_OUTER_R = EXT_BORE_R + WALL;        // 14.2
EAR_IN_X  = SLOT_W / 2;
EAR_OUT_X = SLOT_W / 2 + EAR_XW;
EAR_CX    = (EAR_IN_X + EAR_OUT_X) / 2;
SOCK_W    = SOCK_SLOT_W + 2 * SOCK_WALL;          // 12.5  socket width (X), nut-trap socket
// insert socket: slot stays centred on X = 0, +X wall thickened for the insert
SOCK_W_INS = SOCK_SLOT_W + SOCK_WALL + SOCK_WALL_INS;   // 16.0
function sock_w(ins)   = ins ? SOCK_W_INS : SOCK_W;               // block width
function sock_xc(ins)  = ins ? (SOCK_WALL_INS - SOCK_WALL) / 2 : 0; // block centre X
function sock_xp(ins)  = ins ? SOCK_SLOT_W/2 + SOCK_WALL_INS : SOCK_W/2;   // +X face
function sock_xm(ins)  = -(SOCK_SLOT_W/2 + SOCK_WALL);                     // -X face
assert(SOCK_WALL_INS >= INS_POCKET + 1.0, "insert wall too thin for the pocket");
SOCK_LEN  = TAB_C + 2 * SOCK_END;                 // 52    socket length (chord dir)
SOCK_H    = TAB_L + SOCK_FLOOR;                   // 43    socket height (slot depth + floor)
FIN_SWEEP_OFF = FIN_SPAN * tan(FIN_SWEEP);
FIN_AREA_M2  = (FIN_ROOT_C + FIN_TIP_C) / 2 * FIN_SPAN / 1e6;
FINS_AREA_M2 = (FINS_ROOT_C + FINS_TIP_C) / 2 * FINS_SPAN / 1e6;
echo(str("standard blade area ", FIN_AREA_M2, " m^2; small blade ", FINS_AREA_M2, " m^2"));

// ---------- concept 6 derived ----------
C6_BORE_R    = C6_BORE_D / 2;                  // 12.45
C6_OUTER_R   = C6_BORE_R + C6_WALL;            // 15.95
// rev 6 split clamp
C6_JG        = C6_JOINT_GAP / 2;               // 0.4   each half set back from the axis
C6_FL_OUT_X  = C6_OUTER_R + C6_FL_X;           // 27.95 flange outer face
C6_FL_IN_X   = C6_OUTER_R - 4;                 // 11.95 flange inner reach (into the hoop)
C6_BOLT_X    = C6_OUTER_R + C6_BOLT_DX;        // 21.45 clamp bolt axis, mirrored to -X
// rev 5 legacy collar
C6_EAR_OUT_X = -(C6_OUTER_R + C6_EAR_X);
C6_EAR_IN_X  = -(C6_OUTER_R - 4);
C6_BOLT_X_REV5 = -(C6_OUTER_R + C6_BOLT_DX);
CAV_W  = BATT_W + BATT_CLR_W;                  // 45.5   pack cavity
CAV_H  = BATT_H + BATT_CLR_H;                  // 30.5
CAV_L  = BATT_L + BATT_CLR_L;                  // 141.5
CAV_XH = CAV_W / 2;                            // 22.75
CAGE_XH   = CAV_XH + CAGE_WALL;                // 25.75  side wall outer face
FLANGE_XH = CAGE_XH + CAGE_FLANGE;             // 35.75  floor flange edge
C6_DECK_TOP  = -C6_BORE_R;                     // -12.7  deck top = bore floor (deck fills the hoop belly)
C6_CAV_TOP   = C6_DECK_TOP - CAGE_DECK;        // -16.7  pack top face / side-wall top
C6_CAV_BOT   = C6_CAV_TOP - CAV_H;             // -47.2
C6_FLOOR_BOT = C6_CAV_BOT - CAGE_FLOOR;        // -50.2  lowest point of the part
CAV_YA = -CAV_L / 2;                           // -70.75 OPEN aft mouth (pack slides in here)
CAV_YF =  CAV_L / 2;                           //  70.75 forward end wall, inner face
CAGE_YF = CAV_YF + CAGE_WALL;                  //  73.75
C6_REL_Z     = C6_CAV_TOP + 1.7;               // blind bottom of the bolt relief under the insert
C6_CODE_BASE = C6_STYLE == "voronoi" ? "C6B BASE" : "C6A BASE";
C6_CODE_CAP  = "C6 CAP";
assert(CAGE_DECK >= C6_WALL + 0.5, "concept 6: deck thinner than the hoop wall — the hoop would bulge into the pack");
assert(C6_CLAMP_L >= SOCK_LEN, "concept 6: collar shorter than the fin socket");
assert(CAV_W <= 2 * C6_OUTER_R + 2 * C6_FL_X, "concept 6: flanges stick out past the cage walls by a lot — check CAGE_FLANGE");
// --- rev 6 split-clamp sanity: these four are what make the brass inserts fittable ---
assert(C6_FL_BASE_T >= INS_POCKET + 2.0,  "c6 rev 6: base flange too thin for the insert pocket + land");
assert(C6_FL_CAP_T  >= C6_CB_H + 2.5,     "c6 rev 6: cap flange too thin under the head counterbore");
assert(C6_BOLT_X - C6_CB_D/2 > sock_xp(true) + 2,
       "c6 rev 6: clamp bolt head fouls the fin socket — raise C6_BOLT_DX");
assert(C6_BOLT_X + max(C6_CB_D, INS_LEAD_D)/2 < C6_FL_OUT_X - 1,
       "c6 rev 6: clamp bolt breaks out of the flange edge — raise C6_FL_X");
assert(C6_FL_OUT_X <= FLANGE_XH, "c6 rev 6: clamp flanges project past the floor flanges");
assert(C6_REL_Z < -C6_JG - INS_POCKET, "c6 rev 6: no relief under the insert, a long M3 would bottom out");
assert(C6_STYLE == "solid" || C6_STYLE == "voronoi", "c6: C6_STYLE must be \"solid\" or \"voronoi\"");
assert(VOR_RIB >= 2.0, "c6 voronoi: ribs under 2 mm are a 4-perimeter wall with no infill — too fragile");
echo(str("concept 6 rev ", REV, " (", C6_STYLE, "): pack cavity ", CAV_L, " x ", CAV_W, " x ", CAV_H,
         " mm; base hangs ", -C6_FLOOR_BOT, " mm below the tube axis, fin socket top at +",
         C6_OUTER_R - 0.6 + SOCK_H, " mm; 4x M3 clamp bolts at X = +/-", C6_BOLT_X,
         ", Y = ", C6_PINCH_Y[0], "/", C6_PINCH_Y[1]));

assert(SOCK_SLOT_W > FIN_T, "slot must clear the fin plate");
assert(TAB_C * TAB_AT + TAB_C / 2 <= FIN_ROOT_C, "tab runs past the root trailing edge");


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

// cylinder along Y centred at origin
module ycyl(r, len) {
    rotate([-90, 0, 0]) translate([0, 0, -len/2]) cylinder(r = r, h = len);
}

module brand(len_avail, size = BRAND_SIZE) {
    // engraved text, reading along +X, up = +Y, extruded +Z (cut into a +Z face)
    linear_extrude(height = BRAND_DEPTH + 1)
        text(BRAND_TEXT, size = size, font = "Helvetica",
             halign = "center", valign = "center");
}

// VERSION STAMP — house rule: every printed part carries its part code and rev
// so two revisions of the same clamp can never be confused on the bench.
// Same orientation convention as brand(): reading +X, up +Y, extruded +Z.
module stamp(code, size = 4.5) {
    linear_extrude(height = BRAND_DEPTH + 1)
        text(str(code, "  rev ", REV), size = size, font = "Helvetica:style=Bold",
             halign = "center", valign = "center");
}


// =====================================================================
// FIN BLADE  — modelled flat: span along +X (root at X = 0, tab at X < 0),
// chord along +Y (LE at Y = 0 at the root, TE at +Y), thickness Z 0..FIN_T.
// =====================================================================
// Brand letters as a solid, placed on the blade.  Reads along -Y (aft ->
// forward) with the top of the letters toward the tip, so with the fin
// upright and the tip trailing aft it reads right-side-up from the drone's
// right (the +Z face).  extra > 0 extends the extrusion up through the top
// face for use as a pocket cutter.
module fin_text(span, root_c, tip_c, txt, size, font, f, extra = 0) {
    yc = f * span * tan(FIN_SWEEP) + (root_c - f * (root_c - tip_c)) / 2;   // chord centre at that station
    thru = FIN_BRAND_STYLE == "thru";
    z0 = FIN_BRAND_STYLE == "raised" ? FIN_T : (thru ? 0 : FIN_T - BRAND_DEPTH);
    h  = thru ? FIN_T : BRAND_DEPTH;
    translate([span * f, yc, z0 - (extra > 0 ? e : 0)]) rotate([0, 0, -90])
        linear_extrude(height = h + extra + (extra > 0 ? 2*e : 0))
            text(txt, size = size, font = font, halign = "center", valign = "center");
}
// all the second-colour text on a blade: brand, plus the tail number on the std blade
module fin_brand(span, root_c, tip_c, size, small = false, extra = 0) {
    fin_text(span, root_c, tip_c, BRAND_TEXT, size, "Helvetica", FIN_BRAND_AT, extra);
    if (!small && TAIL_TEXT != "")
        fin_text(span, root_c, tip_c, TAIL_TEXT, TAIL_SIZE, TAIL_FONT, TAIL_AT, extra);
}
module fin_brand_std()   { fin_brand(FIN_SPAN,  FIN_ROOT_C,  FIN_TIP_C,  FIN_BRAND_SIZE); }
module fin_brand_small() { fin_brand(FINS_SPAN, FINS_ROOT_C, FINS_TIP_C, BRAND_SIZE, true); }

// ---- rev 4 planform helpers ----
// quadratic Bezier from (0,0) to the tip LE point, control point pushed
// FIN_LE_BULGE*2 outward at mid-span (a quadratic reaches half its control
// offset at t = 0.5, so the curve itself bulges FIN_LE_BULGE).
function le_pt(span, sweep_off, t) =
    let (p0 = [0, 0], p2 = [span, sweep_off],
         n  = [sin(FIN_SWEEP), -cos(FIN_SWEEP)],          // outward LE normal
         p1 = (p0 + p2) / 2 + n * 2 * FIN_LE_BULGE)
    (1-t)*(1-t)*p0 + 2*(1-t)*t*p1 + t*t*p2;
// raw planform, root edge extended 30 mm past X = 0 so the fillet pass leaves
// the root corners square once we clip back to X >= 0
module fin_planform_raw(span, root_c, tip_c) {
    sweep_off = span * tan(FIN_SWEEP);
    polygon(concat([[-30, 0]],
                   [for (i = [0 : FIN_LE_N]) le_pt(span, sweep_off, i / FIN_LE_N)],
                   [[span, sweep_off + tip_c], [0, root_c], [-30, root_c]]));
}
// finished 2D planform: convex LE, FIN_TIP_R fillets at both tip corners, square root
module fin_planform(span, root_c, tip_c) {
    intersection() {
        offset(r = FIN_TIP_R) offset(delta = -FIN_TIP_R) fin_planform_raw(span, root_c, tip_c);
        translate([0, -50]) square([span + 50, root_c + span + 200]);
    }
}
// half-plane mask beyond the TE line and beyond the root (X < 0): edges that stay SQUARE
module fin_square_mask(span, root_c, tip_c) {
    sweep_off = span * tan(FIN_SWEEP);
    te = [span, sweep_off + tip_c] - [0, root_c];
    polygon([[0, root_c], [span, sweep_off + tip_c], [span, sweep_off + tip_c] + te,
             [span, sweep_off + tip_c] + te + [0, 500], [-500, root_c + 500 + te[1]], [-500, root_c]]);
    translate([-500, -500]) square([500, 2000]);
}

module fin_blade(span, root_c, tip_c, small = false) {
    sweep_off = span * tan(FIN_SWEEP);
    tab_y0 = root_c * TAB_AT - TAB_C / 2;      // tab start along chord
    rb = FIN_T / 2;                             // bullnose radius
    difference() {
        union() {
            // full bullnose everywhere: planform inset by rb, swept by a sphere
            // (planform is convex -> minkowski is a fast hull)
            translate([0, 0, rb])
                minkowski() {
                    linear_extrude(height = e) offset(delta = -rb) fin_planform(span, root_c, tip_c);
                    sphere(r = rb, $fn = 32);
                }
            // put the square edge back along the TE and the root: everything in the
            // planform that is NOT within rb of the LE / tip boundary
            linear_extrude(height = FIN_T)
                intersection() {
                    fin_planform(span, root_c, tip_c);
                    offset(delta = -rb) union() {
                        fin_planform(span, root_c, tip_c);
                        fin_square_mask(span, root_c, tip_c);
                    }
                }
            // root tab (X < 0), same thickness
            translate([-TAB_L, tab_y0, 0]) cube([TAB_L + 6, TAB_C, FIN_T]);
        }
        // tab bolt holes (through Z of the flat blade = through the tab plate)
        for (d = TAB_HOLE_Z)
            translate([-d, tab_y0 + TAB_C/2 - TAB_HOLE_P/2, -e])
                cylinder(d = TAB_HOLE_D, h = FIN_T + 2*e);
        for (d = TAB_HOLE_Z)
            translate([-d, tab_y0 + TAB_C/2 + TAB_HOLE_P/2, -e])
                cylinder(d = TAB_HOLE_D, h = FIN_T + 2*e);
        // tab lead-in chamfer at the free end
        translate([-TAB_L - e, tab_y0 - e, -e]) rotate([0, 45, 0]) cube([2, TAB_C + 2*e, 2]);
        // brand pocket in the top face (skipped when the letters sit proud or come from the EPS)
        if (FIN_BRAND_STYLE != "raised" && FIN_BRAND_STYLE != "none")
            fin_brand(span, root_c, tip_c, small ? BRAND_SIZE : FIN_BRAND_SIZE, small, extra = 1);
    }
}
module fin_std()   { fin_blade(FIN_SPAN,  FIN_ROOT_C,  FIN_TIP_C); }
module fin_small() { fin_blade(FINS_SPAN, FINS_ROOT_C, FINS_TIP_C, true); }


// =====================================================================
// FIN SOCKET — a block with a slot for the tab.  Modelled with the slot
// opening at +Z (fin points +Z), slot plane = YZ, chord along Y, centred
// at the origin in X and Y; block from Z = 0 (floor bottom) to SOCK_H.
// Two M3 through-holes along X with hex nut traps on the +X face.
// =====================================================================
// ins = true: +X wall is SOCK_WALL_INS thick and carries an M3 brass
// heat-set insert pocket per bolt instead of a nut trap (concept 1, rev 2).
module socket_solid(h_extra = 0, ins = false) {
    translate([sock_xc(ins), 0, -h_extra]) rrect(sock_w(ins), SOCK_LEN, SOCK_H + h_extra, 2.0);
}
module socket_cuts(ins = false) {
    // slot
    translate([-SOCK_SLOT_W/2, -TAB_C/2 - 0.3, SOCK_FLOOR]) cube([SOCK_SLOT_W, TAB_C + 0.6, TAB_L + 1]);
    // bolts through X, at the tab hole positions (depth measured from mouth)
    for (d = TAB_HOLE_Z) for (sy = [-1, 1])
        translate([0, sy * TAB_HOLE_P/2, SOCK_H - d]) rotate([0, 90, 0]) {
            // clearance from the -X face through the slot (and beyond for the nut version)
            translate([0, 0, sock_xm(ins) - 1]) cylinder(d = TAB_HOLE_D, h = sock_w(ins) + 2);
            if (ins) {
                // brass insert pocket from the +X face + lead-in mouth
                translate([0, 0, sock_xp(ins) - INS_POCKET]) cylinder(d = INSERT_D, h = INS_POCKET + 1);
                translate([0, 0, sock_xp(ins) - 0.5])        cylinder(d = INS_LEAD_D, h = 1);
            } else {
                // nut trap on +X face
                translate([0, 0, SOCK_W/2 - NUT_T]) cylinder(d = NUT_AF / cos(30), h = NUT_T + 1, $fn = 6);
            }
        }
}
// blade placed in a socket for the assembly preview
module socket_blade(small = false) {
    // blade: span along +Z (out of the socket), chord along Y, thickness X
    // LEADING EDGE FORWARD (+Y): the sockets are Y-symmetric, so on the bench
    // insert every blade with its swept tip trailing AFT (toward -Y).
    translate([FIN_T/2, 0, SOCK_FLOOR + TAB_L])
        rotate([0, -90, 0]) mirror([0, 1, 0])
            translate([0, -( (small ? FINS_ROOT_C : FIN_ROOT_C) * TAB_AT), 0])
                if (small) fin_small(); else fin_std();
}


// =====================================================================
// 26 mm PINCH COLLAR (as the platform's, one station centred at origin,
// tube along Y): hoop + ears + skirt, and the matching cuts.
// =====================================================================
module collar26_solid(len = CLAMP_L, R = OUTER_R) {
    ycyl(R, len);
    ear_bot = -(R + EAR_H);
    for (sx = [-1, 1]) {
        translate([sx * EAR_CX, 0, ear_bot]) rrect(EAR_XW, EAR_YW, EAR_H, EAR_R);
        hull() {
            intersection() {
                ycyl(R, EAR_YW);
                translate([sx > 0 ? 0 : -(R + e), -EAR_YW/2, -(R + e)]) cube([R + e, EAR_YW, R + e]);
            }
            translate([sx * EAR_CX, 0, ear_bot]) rrect(EAR_XW, EAR_YW, e, EAR_R);
        }
    }
}
module collar26_cuts(len = CLAMP_L, R = OUTER_R, bore = BORE_D) {
    ear_bot = -(R + EAR_H);
    trim_z  = -(R - EAR_TRIM_Z);
    bolt_z  = -(R + EAR_H/2);
    ycyl(bore/2, len + 2);
    translate([-SLOT_W/2, -len/2 - e, ear_bot - e]) cube([SLOT_W, len + 2*e, abs(ear_bot) + e]);
    for (sx = [-1, 1])
        translate([sx > 0 ? EAR_OUT_X : -(EAR_OUT_X + R), -len/2 - e, ear_bot - e])
            cube([R, len + 2*e, abs(ear_bot) + trim_z + e]);
    translate([0, 0, bolt_z]) rotate([0, 90, 0]) {
        translate([0, 0, -(EAR_OUT_X + R)]) cylinder(d = CB_HEAD_D, h = R + CB_HEAD_H);
        translate([0, 0, -(EAR_OUT_X + e)])  cylinder(d = CB_BOLT_D, h = EAR_XW + 2*e);
        translate([0, 0, EAR_IN_X])           cylinder(d = INSERT_D, h = EAR_XW + R);
    }
}


// =====================================================================
// CONCEPT 1 — aft collar + dorsal fin socket
// =====================================================================
module c1_mount() {
    difference() {
        union() {
            collar26_solid();
            // socket standing on the hoop crown; sunk 0.6 into the hoop like the plate
            translate([0, 0, OUTER_R - 0.6]) socket_solid(0, C1_INSERTS);
            // two small haunch fillets fore/aft so the socket does not sit on a line
            for (sy = [-1, 1]) hull() {
                translate([sock_xc(C1_INSERTS), sy * (SOCK_LEN/2 - 2), OUTER_R + 4]) rotate([0, 90, 0]) cylinder(r = 1.5, h = sock_w(C1_INSERTS), center = true);
                translate([sock_xc(C1_INSERTS), sy * (CLAMP_L/2 - 2), OUTER_R - 3]) rotate([0, 90, 0]) cylinder(r = 1.5, h = sock_w(C1_INSERTS), center = true);
            }
        }
        collar26_cuts();
        translate([0, 0, OUTER_R - 0.6]) socket_cuts(C1_INSERTS);
        // branding on the -X face of the socket (the +X face carries the insert pockets)
        translate([sock_xm(C1_INSERTS) + BRAND_DEPTH, 0, OUTER_R + SOCK_H/2 - 2]) rotate([90, 0, -90]) brand(0, 5);
    }
}


// =====================================================================
// CONCEPT 2 — rim-rider twin brackets on the platform rim (+X shown;
// mount_L is the X-mirror).  Origin: rim outer face at X = 0, rim runs
// along Y, plate top at Z = 0, rim top at Z = RIM_H.  Bracket channel
// drops over the rim, outer leg carries the fin socket canted outboard.
// =====================================================================
module c2_bracket() {
    ch_out = RIM_GAP + RR_WALL;             // outer leg outer face X
    difference() {
        union() {
            // channel: inner leg (inside the rim, above the plate), bridge, outer leg
            translate([-RIM_W - RR_WALL, -RR_LEN/2, 0])       cube([RR_WALL, RR_LEN, RIM_H + RR_WALL]);   // inner leg
            translate([-RIM_W - RR_WALL, -RR_LEN/2, RIM_H])   cube([RIM_W + RIM_GAP + RR_WALL + RR_WALL, RR_LEN, RR_WALL]); // bridge (RIM_GAP-RIM_W slack)
            translate([RIM_GAP - RIM_W, -RR_LEN/2, -6])        cube([RR_WALL, RR_LEN, RIM_H + RR_WALL + 6]);   // outer leg, hangs 6 below plate top
            // canted socket off the outer leg's top
            translate([RIM_GAP - RIM_W + RR_WALL, 0, RIM_H + RR_WALL])
                rotate([0, RR_CANT, 0]) translate([SOCK_W/2 - 1.5, 0, -2]) socket_solid(0);
            // gusset under the socket to the outer leg
            hull() {
                translate([RIM_GAP - RIM_W, -SOCK_LEN/2 + 4, RIM_H - 6]) cube([RR_WALL, SOCK_LEN - 8, 1]);
                translate([RIM_GAP - RIM_W + RR_WALL, 0, RIM_H + RR_WALL])
                    rotate([0, RR_CANT, 0]) translate([SOCK_W/2 - 1.5, 0, -2]) rrect(SOCK_W, SOCK_LEN - 8, 1, 2);
            }
        }
        // rim clearance channel (in case the slack cube above overlaps)
        translate([-RIM_W - 0.25, -RR_LEN/2 - e, -e]) cube([RIM_GAP, RR_LEN + 2*e, RIM_H + 0.25]);
        // M3 through the channel legs and the rim, mid-height
        translate([-RIM_W - RR_WALL - 1, 0, RIM_H/2]) rotate([0, 90, 0]) cylinder(d = TAB_HOLE_D, h = 40);
        translate([RIM_GAP - RIM_W + RR_WALL - NUT_T, 0, RIM_H/2]) rotate([0, 90, 0]) cylinder(d = NUT_AF / cos(30), h = NUT_T + 1, $fn = 6);
        // socket slot + bolts
        translate([RIM_GAP - RIM_W + RR_WALL, 0, RIM_H + RR_WALL])
            rotate([0, RR_CANT, 0]) translate([SOCK_W/2 - 1.5, 0, -2]) socket_cuts();
        // branding on the outer leg face
        translate([RIM_GAP - RIM_W + RR_WALL - BRAND_DEPTH, 0, RIM_H/2 - 3]) rotate([90, 0, 90]) brand(0);
    }
}
module c2_mount_R() { c2_bracket(); }
module c2_mount_L() { mirror([1, 0, 0]) c2_bracket(); }


// =====================================================================
// CONCEPT 3 — tube-end X-tail sleeve with closed end wall.
// Sleeve over the last XT_LEN of the tube (tube end at Y = -XT_LEN/2 ...
// modelled with the tube along Y, sleeve centred at origin, closed wall
// at -Y).  Four small-blade sockets at 45/135/225/315 deg from +Z.
// Pinch ears at the bottom (270 deg) between the lower fins.
// =====================================================================
module c3_mount() {
    difference() {
        union() {
            ycyl(OUTER_R, XT_LEN);
            translate([0, -XT_LEN/2 - XT_END_T + e, 0]) rotate([-90, 0, 0]) cylinder(r = OUTER_R, h = XT_END_T);
            for (a = XT_FIN_ANGLES)
                rotate([0, -a, 0]) translate([0, 0, OUTER_R - 0.6]) socket_solid(0);
            // bosses for the cross bolt on the +/-X sides (between the fins)
            for (sx = [-1, 1]) translate([sx * (OUTER_R - 1), 0, 0]) rotate([0, 90, 0]) cylinder(d = 12, h = 6, center = true);
        }
        ycyl(BORE_D/2, XT_LEN + 2 - 2*XT_END_T + 2*e);       // bore, stops at the end wall
        for (a = XT_FIN_ANGLES)
            rotate([0, -a, 0]) translate([0, 0, OUTER_R - 0.6]) socket_cuts();
        // M3 NYLON cross bolt along X through sleeve AND tube (drill the tube 3.4 mm, XT_LEN/2 from its end)
        rotate([0, 90, 0]) cylinder(d = TAB_HOLE_D, h = 2 * OUTER_R + 20, center = true);
        translate([OUTER_R + 2 - NUT_T, 0, 0]) rotate([0, 90, 0]) cylinder(d = NUT_AF / cos(30), h = NUT_T + 2, $fn = 6);
        // branding on the end wall
        // viewer at -Y looking +Y has +X on the right: no mirror; extrude runs -Y out through the wall face
        translate([0, -XT_LEN/2 - XT_END_T + BRAND_DEPTH, 0]) rotate([90, 0, 0]) brand(0);
    }
}


// =====================================================================
// CONCEPT 4 — V-saddle: base (upper, two canted sockets) + cap (lower),
// four M3 nylon bolts along Z through flanges at +/-VS_BOLT_X, +/-VS_BOLT_Y.
// =====================================================================
module vs_flange(h) {
    rrect(2 * VS_FLANGE_X, VS_LEN, h, 3);
}
VS_GAP = 0.4;                // each half stops this far short of the split plane, so the bolts can pinch
module c4_base() {
    difference() {
        union() {
            // upper half-shell + flange plate at the split line (Z = 0)
            intersection() { ycyl(OUTER_R, VS_LEN); translate([-50, -50, VS_GAP]) cube([100, 100, 50]); }
            translate([0, 0, VS_GAP]) vs_flange(6);
            // two canted sockets rising off the shell
            for (s = [-1, 1])
                rotate([0, s * VS_DIHEDRAL, 0]) translate([0, 0, OUTER_R - 0.6]) socket_solid(0);
            // web between the sockets (fills the V) for stiffness
            hull() for (s = [-1, 1])
                rotate([0, s * VS_DIHEDRAL, 0]) translate([0, 0, OUTER_R - 0.6]) rrect(SOCK_W, SOCK_LEN - 12, 12, 2);
        }
        ycyl(BORE_D/2, VS_LEN + 2);
        translate([-50, -50, -50 + VS_GAP]) cube([100, 100, 50]);        // keep upper half only
        for (s = [-1, 1]) rotate([0, s * VS_DIHEDRAL, 0]) translate([0, 0, OUTER_R - 0.6]) socket_cuts();
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx * VS_BOLT_X, sy * VS_BOLT_Y, -1]) cylinder(d = TAB_HOLE_D, h = 20);
        // branding on the +Y flange edge face
        // viewer at +Y looking -Y has -X on the right: mirror X; mirror Y sends the extrusion out through the +Y face
        translate([0, VS_LEN/2 - BRAND_DEPTH, VS_GAP + 3]) mirror([1, 0, 0]) mirror([0, 1, 0]) rotate([90, 0, 0]) brand(0);
    }
}
module c4_cap() {
    difference() {
        union() {
            intersection() { ycyl(OUTER_R, VS_LEN); translate([-50, -50, -50 - VS_GAP]) cube([100, 100, 50]); }
            translate([0, 0, -6 - VS_GAP]) vs_flange(6);
        }
        ycyl(BORE_D/2, VS_LEN + 2);
        translate([-50, -50, -VS_GAP]) cube([100, 100, 50]);
        // slot the cap in the middle so the two halves can pinch (0.6 mm gap each side of split)
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx * VS_BOLT_X, sy * VS_BOLT_Y, -20]) {
                cylinder(d = TAB_HOLE_D, h = 40);
                cylinder(d = NUT_AF / cos(30), h = 20 - 6 - VS_GAP + NUT_T, $fn = 6);   // nut trap opening at the bottom face
            }
    }
}


// =====================================================================
// CONCEPT 5 — 26 -> 22 mm extension coupler with dorsal fin socket.
// 26 mm bore at +Y (brace), 22 mm bore at -Y (tail extension tube),
// solid step CP_MID_T between; one pinch station per bore.
// =====================================================================
module c5_mount() {
    L26 = CLAMP_L; L22 = EXT_CLAMP_L;
    y26 = CP_MID_T/2 + L26/2;      // centre of the 26 station
    y22 = -(CP_MID_T/2 + L22/2);   // centre of the 22 station
    difference() {
        union() {
            translate([0, y26, 0]) collar26_solid(L26, OUTER_R);
            translate([0, y22, 0]) collar26_solid(L22, EXT_OUTER_R);
            // step body between the bores (cone from 16.2 to 14.2 over CP_MID_T)
            translate([0, -CP_MID_T/2 - e, 0]) rotate([-90, 0, 0]) cylinder(r1 = EXT_OUTER_R, r2 = OUTER_R, h = CP_MID_T + 2*e);
            // dorsal socket over the joint, spanning both stations
            translate([0, 0, OUTER_R - 0.6]) socket_solid(0);
            // fill under the socket over the 22 side (its hoop top is 2 mm lower than the 26 side)
            translate([-SOCK_W/2, -SOCK_LEN/2, EXT_OUTER_R - 2]) cube([SOCK_W, SOCK_LEN/2 + 3, OUTER_R - EXT_OUTER_R + 2]);
        }
        translate([0, y26, 0]) collar26_cuts(L26, OUTER_R, BORE_D);
        translate([0, y22, 0]) collar26_cuts(L22, EXT_OUTER_R, EXT_BORE_D);
        translate([0, 0, OUTER_R - 0.6]) socket_cuts();
        translate([SOCK_W/2 - BRAND_DEPTH, 0, OUTER_R + SOCK_H/2 - 2]) rotate([90, 0, 90]) brand(0);
    }
}

// =====================================================================
// VORONOI PANEL GENERATOR  (used by the C6_STYLE = "voronoi" cage)
//
// Deterministic jittered-grid seeds -> true Voronoi cells (each cell is the
// intersection of the perpendicular-bisector half planes against every other
// seed) -> each cell inset by VOR_RIB/2 and corner-rounded = the HOLE.
// Cutting the holes out of a panel leaves an even rib network.
//
// A JITTERED GRID, not pure random, on purpose: equal cell area means equal
// rib length everywhere, so there are no thin slivers (which print badly and
// crack) and no fat solid patches (which carry no extra load for their mass).
// That is what makes it near-optimal for a shear panel this size: the ribs
// form a closed, roughly isotropic truss with no preferred weak direction,
// unlike the rectangular windows of the "solid" cage, which hinge about their
// long axis.  VOR_JIT = 0 gives a plain grid, 0.34 is the sweet spot, and
// above about 0.45 the cells start producing slivers.
// =====================================================================
function vor_seeds(w, l, cell, jitf, seed) =
    let (nx = max(2, round(w / cell)),
         ny = max(2, round(l / cell)),
         px = w / nx, py = l / ny, n = nx * ny,
         rx = rands(-jitf * px, jitf * px, n, seed),
         ry = rands(-jitf * py, jitf * py, n, seed + 977))
    [ for (i = [0 : nx - 1]) for (j = [0 : ny - 1])
        let (k = i * ny + j)
        [ -w/2 + (i + 0.5) * px + rx[k], -l/2 + (j + 0.5) * py + ry[k] ] ];

// the half plane of points at least as close to p as to q
module vor_half(p, q, big) {
    translate((p + q) / 2) rotate(atan2(q[1] - p[1], q[0] - p[0]))
        translate([-big, -big/2]) square([big, big]);
}
// one Voronoi cell, clipped to the w x l panel
module vor_cell(p, pts, w, l) {
    big = 4 * (w + l);
    intersection() {
        square([w, l], center = true);
        intersection_for (q = [for (s = pts) if (s != p) s]) vor_half(p, q, big);
    }
}
// 2D: the set of HOLES for a w x l panel centred on the origin
module vor_holes(w, l, cell = VOR_CELL, rib = VOR_RIB, cr = VOR_R,
                 jitf = VOR_JIT, seed = VOR_SEED) {
    pts = vor_seeds(w, l, cell, jitf, seed);
    // $fn is deliberately low here: the global $fn = 96 would put ~100 points on
    // every rounded cell corner and the 2D boolean cost explodes.  24 on a 2 mm
    // radius is a 0.02 mm facet — far under one extrusion width.
    for (p = pts)
        offset(r = cr, $fn = 24) offset(delta = -(rib / 2 + cr), $fn = 24)
            vor_cell(p, pts, w, l);
}


// =====================================================================
// CONCEPT 6 - BATTERY PACK CAGE + DORSAL FIN, 25 mm TUBE
//             rev 6 (2026-10-26):  TWO PARTS - cage BASE + socket CAP
//
// Stack on the tube axis, +Z up:
//     fin blade                (the same fin_blade_std as concepts 1/2/4/5)
//     fin socket               Z 15.6 .. 58.6  brass-insert socket, as concept 1
//     CAP  = upper half shell  Z  0.4 .. 16.2  crown half of the 25 mm bore
//     ------ JOINT at the tube axis, C6_JOINT_GAP of closure travel ------
//     BASE = lower half shell  Z -16.2 .. -0.4 belly half of the bore
//     deck (cage roof)         4 mm, top = bore floor
//     pack cavity              Zeee 3300 4S, long axis along Y
//     floor + strap flanges    3 mm, two velcro strap slots
//
// WHY IT IS NOW TWO PARTS - the rev 5 flaw, found on the bench 2026-10-26.
//   rev 5 was ONE part with a SIDE-SPLIT collar: a 1.2 mm slot running out of
//   the bore to -X at axis height, two vertical M3 bolts, and brass heat-set
//   inserts in the LOWER lip.  That part cannot be assembled.  The insert
//   pocket mouth faces INTO the pinch slot: from above it is covered by the
//   upper lip, which offers only a 3.4 mm bolt hole, and from below the cage
//   deck sits 2.1 mm under the lip.  There is no path for a heat-set tool to
//   reach it from any direction.  The flaw is intrinsic to "insert pocket
//   faces a pinch slot" - no amount of local relief fixes it while the fin
//   owns the crown and the pack owns the belly.
//
//   SPLITTING THE CLAMP AT THE TUBE AXIS fixes it outright: all FOUR insert
//   pockets now sit in the BASE joint face and open straight up to open sky
//   with the cap off.  Three things come free with it -
//     * both halves print with no horizontal bore crown, so no droop at all
//       (base: the bore is a channel opening up;  cap: the bore is a self-
//       supporting arch springing off the bed);
//     * two half shells on four M3 bolts grip a polished CF tube far better
//       than one hoop flexing about a slot;
//     * the fin + cap lift off as a unit without disturbing the pack or the
//       straps, and without sliding the collar along the tube.
//
// THE PACK slides in through the OPEN AFT MOUTH (-Y), leads first, and the
// leads come out of the notch in the forward end wall.  Two 25 mm velcro
// straps (fore and aft of the collar) pass up through the floor-flange slots,
// over the open part of the top, and hold it against the deck.
//
// C6_STYLE = "solid"   -> c6a: plain walled cage with rectangular windows
//          = "voronoi" -> c6b: side walls and floor become a Voronoi rib net
// =====================================================================

// ---- half-space masks for the split at the tube axis ----
module c6_half(up) {
    if (up) translate([-200, -200,  C6_JG])       cube([400, 400, 400]);
    else    translate([-200, -200, -400 - C6_JG]) cube([400, 400, 400]);
}

// ---- the bore, common to both halves ----
module c6_collar_bore() {
    ycyl(C6_BORE_D / 2, C6_CLAMP_L + 2);
    // 1 mm x 45 deg lead-in at both bore mouths so the tube starts square
    for (sy = [-1, 1])
        translate([0, sy * (C6_CLAMP_L/2 + e), 0]) rotate([sy > 0 ? -90 : 90, 0, 0])
            cylinder(d1 = C6_BORE_D + 2, d2 = C6_BORE_D, h = 1 + e);
}

// ---- clamp flange pads, four stations at X = +/-C6_BOLT_X, Y = C6_PINCH_Y ----
module c6_flange_pads(up) {
    t   = up ? C6_FL_CAP_T : C6_FL_BASE_T;
    z0  = up ? C6_JG : -C6_JG - t;
    fw  = C6_FL_OUT_X - C6_FL_IN_X;
    fcx = (C6_FL_OUT_X + C6_FL_IN_X) / 2;
    for (sx = [-1, 1]) for (y = C6_PINCH_Y) {
        translate([sx * fcx, y, z0]) rrect(fw, C6_FL_YW, t, 2.5);
        // base only: taper the pad down onto the deck, directly over the cage
        // side wall, so bolt preload lands on a wall in compression instead
        // of bending a cantilever off the hoop.
        if (!up) hull() {
            translate([sx * fcx, y, z0 + e])              rrect(fw, C6_FL_YW, e, 2.5);
            translate([sx * (fcx - 3), y, C6_CAV_TOP])    rrect(fw - 6, C6_FL_YW, e, 2.5);
        }
    }
}

// ---- clamp bolt features: insert pockets in the base, heads in the cap ----
module c6_joint_cuts(up) {
    for (sx = [-1, 1]) for (y = C6_PINCH_Y) translate([sx * C6_BOLT_X, y, 0]) {
        if (up) {
            translate([0, 0, C6_JG - e])
                cylinder(d = CB_BOLT_D, h = C6_FL_CAP_T + 2*e);
            translate([0, 0, C6_JG + C6_FL_CAP_T - C6_CB_H])
                cylinder(d = C6_CB_D, h = C6_CB_H + e);
        } else {
            // M3 brass heat-set insert.  THE POCKET MOUTH IS THE JOINT FACE:
            // with the cap off it looks straight up at the sky.  This is the
            // whole point of rev 6.
            translate([0, 0, -C6_JG - INS_POCKET]) cylinder(d = INSERT_D,   h = INS_POCKET + e);
            translate([0, 0, -C6_JG - 1])          cylinder(d = INS_LEAD_D, h = 1 + e);
            // blind relief under the insert so an M3 x 16 cannot bottom out
            translate([0, 0, C6_REL_Z])
                cylinder(d = CB_BOLT_D, h = -C6_JG - INS_POCKET - C6_REL_Z + e);
        }
    }
}

// ---- the pack cage (lives on the base) ----
module c6_cage_solid() {
    // floor + strap flanges
    translate([0, (CAV_YA + CAGE_YF)/2, C6_FLOOR_BOT])
        rrect(2*FLANGE_XH, CAGE_YF - CAV_YA, CAGE_FLOOR, 4);
    // side walls
    for (sx = [-1, 1])
        translate([sx > 0 ? CAV_XH : -CAGE_XH, CAV_YA, C6_CAV_BOT])
            cube([CAGE_WALL, CAGE_YF - CAV_YA, C6_CAV_TOP - C6_CAV_BOT]);
    // forward end wall (the pack fore stop, and where the base stamp goes)
    translate([-CAGE_XH, CAV_YF, C6_FLOOR_BOT])
        cube([2*CAGE_XH, CAGE_WALL, C6_CAV_TOP - C6_FLOOR_BOT]);
    // deck under the collar - the one structural member between pack and tube
    translate([0, 0, C6_CAV_TOP]) rrect(2*CAGE_XH, C6_CLAMP_L, CAGE_DECK, 3);
    // roof band across the open aft mouth so it cannot splay
    translate([0, CAV_YA + AFT_BAND_L/2, C6_CAV_TOP]) rrect(2*CAGE_XH, AFT_BAND_L, CAGE_DECK, 3);
}

// rectangular windows - the rev 5 lightening scheme (C6_STYLE = "solid")
module c6_windows_rect() {
    win_h  = (C6_CAV_TOP - 7) - (C6_CAV_BOT + 5);
    win_zc = ((C6_CAV_TOP - 7) + (C6_CAV_BOT + 5)) / 2;
    for (sy = [-1, 1])
        translate([-CAGE_XH - 1, sy * 50, win_zc])
            rotate([0, 90, 0]) rrect(win_h, 32, 2*CAGE_XH + 2, 6);
    for (sy = [-1, 1])
        translate([0, sy * 38, C6_FLOOR_BOT - 1]) rrect(24, 50, CAGE_FLOOR + 2, 8);
}

// Voronoi rib net - both side walls and the floor (C6_STYLE = "voronoi").
// The deck, the aft mouth band, the forward end wall and the strap flanges
// stay SOLID: the deck bridges the cavity and carries the whole clamp, the
// end wall is the pack fore stop and holds the lead notch, and the flanges
// are only 3 mm thick with the strap slots already through them.
module c6_windows_voronoi() {
    pan_l  = (CAV_YF - VOR_BORDER) - (CAV_YA + VOR_BORDER);       // along Y
    pan_yc = (CAV_YA + CAV_YF) / 2;
    // --- side walls: one panel, cut straight through in X (both at once) ---
    pan_h  = (C6_CAV_TOP - VOR_BORDER) - (C6_CAV_BOT + VOR_BORDER);
    pan_zc = (C6_CAV_TOP + C6_CAV_BOT) / 2;
    translate([0, pan_yc, pan_zc]) rotate([0, 90, 0])
        linear_extrude(height = 2*CAGE_XH + 4, center = true)
            vor_holes(pan_h, pan_l, seed = VOR_SEED);
    // --- floor: inboard of the side walls only, so the flanges stay solid ---
    translate([0, pan_yc, C6_FLOOR_BOT - 1])
        linear_extrude(height = CAGE_FLOOR + 2)
            vor_holes(CAV_W - 2*VOR_BORDER, pan_l, seed = VOR_SEED + 7);
}

module c6_cage_cuts() {
    // pack cavity, open at the aft mouth
    translate([-CAV_XH, CAV_YA - 1, C6_CAV_BOT]) cube([CAV_W, CAV_L + 1, CAV_H]);
    // 1.5 mm lead-in all round the aft mouth so the pack need not be aimed
    hull() {
        translate([-(CAV_XH + 1.5), CAV_YA - 1.5, C6_CAV_BOT - 1.5]) cube([CAV_W + 3, e, CAV_H + 3]);
        translate([-CAV_XH, CAV_YA + 1.5, C6_CAV_BOT]) cube([CAV_W, e, CAV_H]);
    }
    // lead notch in the forward end wall, open to the top, rounded bottom
    translate([0, CAV_YF - e, C6_CAV_TOP]) rotate([-90, 0, 0])
        linear_extrude(height = CAGE_WALL + 2*e)
            hull() {
                for (sa = [-1, 1]) translate([sa * (LEAD_W/2 - 3), LEAD_H - 3]) circle(r = 3);
                translate([-LEAD_W/2, -5]) square([LEAD_W, 6]);
            }
    // velcro strap slots through the floor flanges
    for (sx = [-1, 1]) for (y = STRAP_Y)
        translate([sx * (CAGE_XH + CAGE_FLANGE/2), y, C6_FLOOR_BOT - 1])
            rrect(STRAP_T, STRAP_W, CAGE_FLOOR + 2, STRAP_T/2 - 0.01);
    if      (C6_STYLE == "voronoi") c6_windows_voronoi();
    else if (C6_WINDOWS)            c6_windows_rect();
}

// ---- PART = "base" : cage + lower half shell + the four insert pockets ----
module c6_base() {
    difference() {
        union() {
            intersection() { ycyl(C6_OUTER_R, C6_CLAMP_L); c6_half(false); }
            c6_flange_pads(false);
            c6_cage_solid();
        }
        c6_collar_bore();
        c6_cage_cuts();
        c6_joint_cuts(false);
        // brand + VERSION STAMP on the forward end wall — the one face that stays
        // solid in BOTH cage styles, and the one you see with the drone in front of
        // you.  rotate([90,0,180]) so the text reads the right way round from +Y
        // (reading runs -X, which is left-to-right for a viewer facing the wall);
        // the two lines live in the 15.5 mm band between the lead notch and the floor.
        translate([0, CAGE_YF - BRAND_DEPTH, C6_FLOOR_BOT + 14.5]) rotate([90, 0, 180]) stamp(C6_CODE_BASE, 4.5);
        translate([0, CAGE_YF - BRAND_DEPTH, C6_FLOOR_BOT +  6.5]) rotate([90, 0, 180]) brand(0, 4.0);
    }
}

// ---- PART = "cap" : upper half shell + the dorsal fin socket ----
module c6_cap() {
    difference() {
        union() {
            intersection() { ycyl(C6_OUTER_R, C6_CLAMP_L); c6_half(true); }
            c6_flange_pads(true);
            // dorsal fin socket on the hoop crown - identical to concept 1
            translate([0, 0, C6_OUTER_R - 0.6]) socket_solid(0, true);
            // haunch fillets fore/aft so the socket does not sit on a line
            for (sy = [-1, 1]) hull() {
                translate([sock_xc(true), sy * (SOCK_LEN/2 - 2), C6_OUTER_R + 4])
                    rotate([0, 90, 0]) cylinder(r = 1.5, h = sock_w(true), center = true);
                translate([sock_xc(true), sy * (C6_CLAMP_L/2 - 2), C6_OUTER_R - 3])
                    rotate([0, 90, 0]) cylinder(r = 1.5, h = sock_w(true), center = true);
            }
        }
        c6_collar_bore();
        translate([0, 0, C6_OUTER_R - 0.6]) socket_cuts(true);
        c6_joint_cuts(true);
        // brand + VERSION STAMP on the -X socket face (+X carries the inserts).
        // Z stations are chosen off the socket floor to clear the two rows of
        // blade bolt holes, which sit at floor + SOCK_H - TAB_HOLE_Z (14 and 32).
        translate([sock_xm(true) + BRAND_DEPTH, 0, C6_OUTER_R - 0.6 + 23]) rotate([90, 0, -90]) brand(0, 5);
        translate([sock_xm(true) + BRAND_DEPTH, 0, C6_OUTER_R - 0.6 +  6]) rotate([90, 0, -90]) stamp(C6_CODE_CAP, 4.5);
    }
}

// ---- rev 5 one-piece side-split mount - KEPT FOR THE RECORD, DO NOT PRINT ----
// The brass insert in the lower pinch lip is unreachable (see the note above).
// PART = "mount_rev5" still renders it so the shipped c6_batt_fin_mount_25.stl
// stays reproducible; nothing in the rev 6 build uses it.
module c6_collar_solid_rev5() {
    ycyl(C6_OUTER_R, C6_CLAMP_L);
    pad_xw = C6_EAR_IN_X - C6_EAR_OUT_X;
    pad_cx = (C6_EAR_IN_X + C6_EAR_OUT_X) / 2;
    for (y = C6_PINCH_Y) {
        translate([pad_cx, y,  C6_SLOT_W/2])               rrect(pad_xw, C6_EAR_YW, C6_EAR_UP_T, 2.5);
        translate([pad_cx, y, -C6_SLOT_W/2 - C6_EAR_LO_T]) rrect(pad_xw, C6_EAR_YW, C6_EAR_LO_T, 2.5);
    }
}
module c6_collar_cuts_rev5() {
    c6_collar_bore();
    sl_x0 = C6_EAR_OUT_X - 2;
    sl_x1 = -6;
    translate([sl_x0, -C6_CLAMP_L/2 - e, -C6_SLOT_W/2])
        cube([sl_x1 - sl_x0, C6_CLAMP_L + 2*e, C6_SLOT_W]);
    for (y = C6_PINCH_Y) translate([C6_BOLT_X_REV5, y, 0]) {
        translate([0, 0, C6_SLOT_W/2 - e])                  cylinder(d = CB_BOLT_D,  h = C6_EAR_UP_T + 1);
        translate([0, 0, -C6_SLOT_W/2 - INS_POCKET])        cylinder(d = INSERT_D,   h = INS_POCKET + e);
        translate([0, 0, -C6_SLOT_W/2 - 1])                 cylinder(d = INS_LEAD_D, h = 1 + e);
        translate([0, 0, -C6_SLOT_W/2 - C6_EAR_LO_T + 1.6]) cylinder(d = CB_BOLT_D,  h = C6_EAR_LO_T - 1.6 - INS_POCKET + 1);
    }
}
module c6_mount_rev5() {
    difference() {
        union() {
            c6_collar_solid_rev5();
            c6_cage_solid();
            translate([0, 0, C6_OUTER_R - 0.6]) socket_solid(0, true);
            for (sy = [-1, 1]) hull() {
                translate([sock_xc(true), sy * (SOCK_LEN/2 - 2), C6_OUTER_R + 4])
                    rotate([0, 90, 0]) cylinder(r = 1.5, h = sock_w(true), center = true);
                translate([sock_xc(true), sy * (C6_CLAMP_L/2 - 2), C6_OUTER_R - 3])
                    rotate([0, 90, 0]) cylinder(r = 1.5, h = sock_w(true), center = true);
            }
        }
        c6_collar_cuts_rev5();
        c6_cage_cuts();
        translate([0, 0, C6_OUTER_R - 0.6]) socket_cuts(true);
        translate([sock_xm(true) + BRAND_DEPTH, 0, C6_OUTER_R + SOCK_H/2 - 2]) rotate([90, 0, -90]) brand(0, 5);
        translate([-CAGE_XH + BRAND_DEPTH, 0, C6_CAV_TOP - 12])                rotate([90, 0, -90]) brand(0, 5);
    }
}


// =====================================================================
// ASSEMBLY PREVIEWS
// =====================================================================
module assembly() {
    color("Gainsboro") {
        if (CONCEPT == 1) { c1_mount(); translate([0, 0, OUTER_R - 0.6]) socket_blade(); }
        if (CONCEPT == 2) {
            // platform ghost: plate top at Z = 21.2, rim; brackets on both rims at Y = RIM_Y
            %translate([0, 0, 21.2]) difference() { rrect(130, 185, 10, 6); translate([0,0,-1]) rrect(124, 179, 12, 3); }
            translate([PLAT_X/2, RIM_Y, 21.2]) { c2_mount_R();
                translate([RIM_GAP - RIM_W + RR_WALL, 0, RIM_H + RR_WALL]) rotate([0, RR_CANT, 0]) translate([SOCK_W/2 - 1.5, 0, -2]) socket_blade(); }
            translate([-PLAT_X/2, RIM_Y, 21.2]) { c2_mount_L();
                mirror([1,0,0]) translate([RIM_GAP - RIM_W + RR_WALL, 0, RIM_H + RR_WALL]) rotate([0, RR_CANT, 0]) translate([SOCK_W/2 - 1.5, 0, -2]) socket_blade(); }
        }
        if (CONCEPT == 3) { c3_mount(); for (a = XT_FIN_ANGLES) rotate([0, -a, 0]) translate([0, 0, OUTER_R - 0.6]) socket_blade(true); }
        if (CONCEPT == 4) { c4_base(); c4_cap(); for (s = [-1, 1]) rotate([0, s * VS_DIHEDRAL, 0]) translate([0, 0, OUTER_R - 0.6]) socket_blade(); }
        if (CONCEPT == 5) { c5_mount(); translate([0, 0, OUTER_R - 0.6]) socket_blade(); }
        if (CONCEPT == 6) { c6_base(); color("Silver") c6_cap();
            translate([0, 0, C6_OUTER_R - 0.6]) socket_blade();
            // the pack, ghosted, as it sits: leads forward, slid in from the aft mouth
            %translate([-BATT_W/2, -BATT_L/2, C6_CAV_TOP - BATT_H]) cube([BATT_W, BATT_L, BATT_H]);
        }
    }
    %ycyl((CONCEPT == 6 ? C6_TUBE_OD : TUBE_OD)/2, 300);   // tube ghost
}


// =====================================================================
// PART DISPATCH
// =====================================================================
module part() {
    if (PART == "fin")       fin_std();
    else if (PART == "fin_small") fin_small();
    else if (PART == "fin_brand")       fin_brand_std();     // letters only (2nd colour)
    else if (PART == "fin_small_brand") fin_brand_small();
    else if (PART == "fin_2c") { color("white") fin_std(); color("red") fin_brand_std(); }  // preview only
    else if (CONCEPT == 1 && PART == "mount")   c1_mount();
    else if (CONCEPT == 2 && (PART == "mount" || PART == "mount_R")) c2_mount_R();
    else if (CONCEPT == 2 && PART == "mount_L") c2_mount_L();
    else if (CONCEPT == 3 && PART == "mount")   c3_mount();
    else if (CONCEPT == 4 && PART == "mount")   c4_base();
    else if (CONCEPT == 4 && PART == "cap")     c4_cap();
    else if (CONCEPT == 5 && PART == "mount")   c5_mount();
    else if (CONCEPT == 6 && (PART == "base" || PART == "mount")) c6_base();   // rev 6
    else if (CONCEPT == 6 && PART == "cap")        c6_cap();                   // rev 6
    else if (CONCEPT == 6 && PART == "mount_rev5") c6_mount_rev5();            // record only
    else assert(false, str("no part '", PART, "' for concept ", CONCEPT));
}

if (SHOW_ASSEMBLY) assembly(); else part();
