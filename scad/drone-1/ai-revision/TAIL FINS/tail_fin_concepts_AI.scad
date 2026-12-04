// =====================================================================
// ARRIS M900  -  Tail-fin concepts for 12 m/s survey flight  (rev 5)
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
// rev 5 - 2026-10-27 - BLADE GROWN TO FILL THE A2L PLATE.  Uniform 1.23x on
//         the rev 4 planform only: FIN_SPAN 240 -> 295, FIN_ROOT_C 140 ->
//         172, FIN_TIP_C 90 -> 110, FIN_TIP_R 20 -> 25, FIN_LE_BULGE 12 ->
//         15.  Area 0.0276 -> 0.0416 m^2 (+51 %).
//         THE INTERFACE IS UNTOUCHED - TAB_L 40, TAB_C 44, TAB_HOLE_D/P/Z
//         and FIN_T 4.0 are all exactly as rev 4, so rev 5 blades drop into
//         every existing C1-C5 socket and rev 4 blades still fit.  TAB_AT
//         stays a fraction of the root chord, so the tab remains at 32 %
//         chord and the blade simply overhangs the socket further.
//         PLATE FIT: the raw planform is 335 x 212 mm, WIDER THAN THE 330 mm
//         bed in X - it only fits ROTATED ~19.5 deg, where it lands in
//         302.3 x 292.5 mm with ~13.8 mm clear on every edge.  bbl3mf.py
//         bakes that rotation into the 3MF build item, so the plate opens
//         correctly laid out; do not "arrange" with rotation disabled.
//         LOAD: root bending moment scales ~k^3 = 1.86x on the SAME 44 x 40
//         tab and the same two M3 NYLON bolts.  See README before flying.
// =====================================================================


/* [Selector] */
CONCEPT = 1;                 // 1..5, see header
PART    = "mount";           // "mount" | "mount_L" | "mount_R" | "cap" | "fin" | "fin_small" | "fin_brand" | "fin_small_brand" | "fin_2c"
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
// rev 5: uniform 1.23x on the rev 4 planform to fill the A2L plate.  Dial the
// whole blade back by scaling these five together; the root tab below is the
// interface and must NOT move with them.
FIN_SPAN   = 295;            // root to tip along the blade (rev 5: was 240, rev 4: 200)
FIN_ROOT_C = 172;            // root chord                  (rev 5: was 140)
FIN_TIP_C  = 110;            // tip chord                   (rev 5: was 90)
FIN_SWEEP  = 20;             // LE sweep, deg (tip trails root)
FIN_T      = 4.0;            // plate thickness — INTERFACE, matches SOCK_SLOT_W 4.5
FIN_TIP_R  = 25;             // tip corner radius (rev 5: was 20, rev 4: 8)
FIN_LE_BULGE = 15;           // convex LE: bulge out from the straight swept line at mid-span, mm (rev 5: was 12)
FIN_LE_N   = 40;             // LE curve segments

/* [Fin blade — small (concept 3 X-tail)] */
FINS_SPAN   = 130;
FINS_ROOT_C = 90;
FINS_TIP_C  = 60;

/* [Root tab — common to both blades] */
// INTERFACE — frozen since rev 2.  Nothing here scales with FIN_SPAN / FIN_ROOT_C,
// so a rev 5 blade and a rev 4 blade drop into the same C1-C5 socket.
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

/* [Branding] */
BRAND_TEXT  = "AuPt Industries";
BRAND_SIZE  = 6;             // mounts and the small blade (cap height, mm)
BRAND_DEPTH = 1.0;           // engrave / inlay depth
FIN_BRAND_SIZE   = 15;       // std blade: 15 mm cap height ~ 60 pt (~137 mm wide in Helvetica) (rev 5: was 12)
FIN_BRAND_AT     = 0.30;     // text centre at this fraction of span (chord there = 153 mm)
TAIL_TEXT  = "FA343F4T9H"; // registration / tail number, std blade, root side of the brand
TAIL_SIZE  = 11;             // 25 % smaller than FIN_BRAND_SIZE (rev 5: was 9)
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
    // engraved text, reading direction +Y, extruded +Z (cut into a +Z face)
    linear_extrude(height = BRAND_DEPTH + 1)
        text(BRAND_TEXT, size = size, font = "Helvetica",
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
    }
    %ycyl(TUBE_OD/2, 300);   // tube ghost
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
    else assert(false, str("no part '", PART, "' for concept ", CONCEPT));
}

if (SHOW_ASSEMBLY) assembly(); else part();
