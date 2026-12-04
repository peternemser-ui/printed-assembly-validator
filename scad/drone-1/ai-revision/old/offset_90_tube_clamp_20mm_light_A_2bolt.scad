// =====================================================================
// ARRIS M900  -  Offset 90 Tube Clamp 20 mm OD - LIGHTWEIGHT A (2-bolt)  (rev 42)
// =====================================================================
// Pinch-style clamp connecting two 20 mm OD 3K carbon-fibre tubes at
// 90 degrees with a 58.1 mm vertical offset (rev 41: was 38.1 mm / 1.5 in).
// Lower tube runs along +X (cross-brace axis); upper tube runs along +Y
// (magnetometer sub-arm axis).  Upper collar is displaced +35 mm in X
// (OFFSET_UPPER_X) relative to the lower collar.  The assembled clamp is
// further shifted −10 mm in X at the translate() call (OFFSET_LOWER_X),
// placing the lower bore centre at [−10, 0, 0] and the upper bore at
// [+25, 0, 58.1] in drone coordinates.
//
// Upper collar: ASYMMETRIC T-CLAMP — +X side: two ear lobes protrude +X,
//   split into +Z/−Z lobes by a 2.5 mm Z-axis pinch slit at OFFSET_Z ± 1.25 mm.
//   One Z-AXIS M3 brass SHCS per ear from −Z bottom face; counterbore 6 mm × 2.5 mm (rev 42).
// Lower collar: TRUE T-CLAMP — two ear lobe pairs protrude −Y at X = ±BOT_EAR_BOLT_X,
//   each split into +Z/−Z lobes by the 2.5 mm Z-axis pinch slit.
//   One Z-AXIS M3 brass SHCS per ear from −Z bottom face; counterbore 6 mm × 2.5 mm (rev 42).
//
// Fastener BoM: 4 × M3 brass SHCS (~M3×10, length to suit ear stack) + 4 × M3×5
//               brass heat-set inserts.
//               (rev 42: M4 nylon→M3 brass swap; bolt-hole 5.6→4.2 mm, counterbore 8.0→6.0 mm.)
//               NO steel, NO zinc plating — brass is near-zero permeability, magnetic hygiene OK.
//
// rev 1–28: See git log / previous revisions for full history.
//   Summary: conformed skeleton (r1) → Minkowski body (r2) → lugs (r3) →
//   T-clamp architecture (r4) → offsets / side blocks (r5-r6) → slit fixes
//   (r7-r13) → true T-clamp lower ears (r14) → true T-clamp upper ears (r15) →
//   solid −X extension removed (r16) → Z-axis bolt holes (r16b) → bore hole
//   reorient (r17) → ear widths / bolt Y spacing (r18-r19) → grip 32→55 mm
//   (r20-r21) → web-to-collar torus fillets (r22) → fillet cleanup (r23) →
//   void fillers (r24) → wider web hull (r25) → side gap fillers (r27) →
//   upper slit end-caps (r28).
//
// rev 29: Aerospace lightweight variant.  Reduced wall thickness (2.2 mm, was
//   3.0 mm); removed decorative branding engraving; removed WEB_POCKET_D
//   diagonal channel and FACE_POCKET collar-face pockets; reduced CORNER_R
//   2.0→1.0 mm, FILLET_R 4.0→2.5 mm, BOT_END_FACE_R 3.5→2.5 mm; streamlined
//   header.  All clamping geometry (bores, slits, ears, bolt holes, counterbores,
//   rev 28 slit end-caps, rev 29 web window) unchanged.
//
// rev 30: Streamlined central web connector — reduced WEB_HULL_D to create
//   narrower, more tapered support structure for sleeker aerospace profile.
//   Lower anchor 32→28 mm; added WEB_HULL_D_TOP = 26 mm for upper anchor,
//   producing a gentle taper (wider at cross-brace, narrower at sub-arm).
//   All void-filler geometry (3a–3e) and lightening window unchanged.
//
// rev 31: Added beveled chamfers (45° × 1.5 mm) to both tube bore openings
//   for finished appearance and smooth tube insertion.
//
// rev 32: Added beveled chamfers (45° × 1.5 mm) to Z-slit opening edges
//   on upper collar — all four rim edges where the slit gap meets the ±Y
//   open faces of the collar for a finished aerospace appearance.
//
// PRINT  Orient flat on the −Y face of the lower collar (ear lobe tips down).
//        5 mm brim.  Supports inside both tube bores.  Upper collar +X ears
//        print as horizontal overhangs — light supports under lobe tips may help.
//        Aerospace PETG 235/80, 0.20 mm layers, 3 perimeters, 40% gyroid.
//        Minimum 3 perimeters critical around bore walls — do not reduce.
//
// COORDS  +X drone right, +Y drone forward, +Z up.
//         Z = 0 is the lower tube centreline.
//         Upper tube centreline at X = OFFSET_UPPER_X, Z = OFFSET_Z.
//         Post-shift bore centres in drone frame:
//           lower = [OFFSET_LOWER_X, 0, 0]          = [−10, 0, 0]
//           upper = [OFFSET_LOWER_X + OFFSET_UPPER_X, 0, OFFSET_Z]
//                 = [+25, 0, 58.1]
//
// rev 33: Removed upper collar nub artifact (fixed zero-height hull anchor in Section 3c
//   +X void filler — knife-edge cube h=e replaced with h=CORNER_R for clean hull base);
//   restored AuPt Industries branding on lower collar +Y face (aerospace lightweight
//   sizing: 4.2 mm text, 0.7 mm deep).
//
// rev 34: Upper clamp aperture fix.  The upper pinch slit now opens the full
//   +/-Y length on the +X clamp-ear side, so the aperture is continuous along
//   the red-marked line.  The slit no longer cuts through the -X backside wall;
//   that backside remains filled as a solid hinge/backstrap.  Reference tubes
//   are preview-only and are not included in PART="main" exports.
//
//
// rev 35: Removed the small front nub/lettering artifact on the lower collar face.
//   Branding/engraving is now disabled by default with BRAND_ENABLE=false so
//   the front face stays clean. Clamp bores, ears, slits, bolts, aperture fix,
//   and rear/backstrap fill are unchanged.
//
// rev 36: Widened the axis-to-axis horizontal offset by 20 mm — OFFSET_UPPER_X
//   15.0 → 35.0 mm — moving the upper (sub-arm) collar further +X (drone right)
//   away from the lower (cross-brace) collar.  Post-shift upper bore centre moves
//   from [+5,0,38.1] to [+25,0,38.1].  All upper-collar geometry (collar, web
//   taper, void/gap fillers, T-clamp ears, pinch slit, bolt holes) derives from
//   OFFSET_UPPER_X and moves with it.
//   Also re-engineered the central web lightening window: diameter +30%
//   (WEB_WINDOW_D 7.5 → 9.75 mm) and the slot is now a capsule centred on the web
//   axis (lower→upper collar centres), auto-extended up the web toward the upper
//   collar to the longest length that keeps WEB_WINDOW_CLR (0.5 mm) clearance from
//   both collar ODs.  Endpoints WEB_WINDOW_A/B are derived from the offsets and
//   bore/wall geometry (≈ [16.4,0,17.9] → [22.9,0,24.9]), so the slot follows the
//   web and keeps a full bore wall; the rev-36 wider offset lengthened the web,
//   giving room for the extended slot.
//   FLIPPED the bolt/insert sides on both collars: the ear counterbores (bolt
//   heads) move from the +Z top face to the −Z bottom face, so bolts now insert
//   from below and the brass heat-set inserts seat from the top face.  Hole
//   positions, diameters, and through-bores are otherwise unchanged.
//   The upper -X backstrap is RETAINED solid (UPPER_BACK_HINGE_WALL = UPPER_WALL): it
//   does not block the bore (it is collar wall outside the bore radius), so the bore
//   sightline stays clear while the back of the slit is closed for stiffness.  A new
//   UPPER_SLIT_BACK_BREAKOUT knob (default 0) reopens the back if ever wanted.
// rev 37 (LIGHTWEIGHT A, 2-bolt): weight study, -42% vs rev 36 (65.1 -> ~38.0 cm3,
//   ~83 -> ~48 g PETG).  Keeps all four T-clamp ears / four M3 bolts (2 per collar).
//   Levers: ear footprints shrunk (lower 18x18 -> 13x11, upper 12x18 -> 10x13), collar
//   grips 55 -> 36 mm, web hull slimmed 28/26 -> 24/23 mm, web window 9.75 -> 14 mm.
//   Bore walls unchanged (2.2 mm / 3-perimeter rule).  Slimmer web = less torsional
//   stiffness - watch vibration.  BoM: 4x M3x10 SHCS brass + 4x M3x5 brass inserts.
// rev 39 (strength): web hull thickened 24/23 -> 28/27 mm to stop the web snapping
//   during part removal from the bed.  Net mass ~unchanged (the tube exit-relief trims
//   the underside) but the upper/mid load path is back to original thickness.  Fillet
//   kept at 5.0 mm (6+ mm makes the rotate_extrude fillet cross the axis and fragments).
//
// rev 40 (M3 hardware + collar reinforcement): two field fixes.
//   (1) HARDWARE M4 -> M3: BoM is the same 4x SHCS + 4x heat-set inserts, but sized for
//       generic 5 mm M3 brass inserts.  UPPER_BOLT_D / LOWER_BOLT_D 4.8 -> 4.2 mm
//       (insert OD), UPPER_CB_D / LOWER_CB_D 8.0 -> 6.0 mm (M3 SHCS 5.5 mm head +
//       0.25 mm shoulder).  Counterbore depth unchanged at 2.5 mm.  Bolt heads still
//       enter from the -Z bottom face (rev 36 flip retained); inserts seat from +Z.
//   (2) COLLAR REINFORCEMENT: the collar wall opposite the clamp ears was cracking
//       under bolt-torque bending load.  Fix is a single change with two effects:
//         - LOWER_WALL / UPPER_WALL 2.2 -> 3.0 mm (restored from rev 29 aerospace thinning).
//           Bore wall section grows ~36% radially; on the upper-collar -X backstrap (the
//           hinge directly opposite the clamp ears) and the lower-collar +Y back, that
//           radial thickening converts to ~2.5x bending stiffness via thickness-cubed
//           scaling.  Collar OD grows 25.0 -> 26.6 mm.
//         - All derived dimensions (BOT_EAR_Y_*, TOP_LOBE_Z*, web hull geometry, slit and
//           fillet positions, UPPER_BACK_HINGE_WALL via the = UPPER_WALL reference) track
//           the wall change automatically; no manual edit beyond the one parameter.
//   Web lightening window auto-shortens (collar OD growth eats into the available web
//   length) but remains a valid capsule.  Mass goes up ~8-12 g vs rev 39 (5-7% of total)
//   -- acceptable trade for stop-the-bleeding strength.
//
// rev 41 (M4 nylon hardware + elevation): two changes.
//   (1) HARDWARE M3 -> M4 NYLON: heat-set insert OD (UPPER_BOLT_D / LOWER_BOLT_D) 4.2 -> 5.6 mm
//       (generic M4 brass heat-set insert OD); counterbore (UPPER_CB_D / LOWER_CB_D) 6.0 -> 8.0 mm
//       and CB depth 2.5 -> 3.0 mm to fit the taller M4 nylon pan/socket head (~7.5 mm + shoulder).
//       BoM: 4x M4 nylon bolts (~16-20 mm, length to suit ear stack) + 4x M4x6 brass heat-set
//       inserts.  Nylon bolts are ideal magnetic hygiene (no metal at all in the fastener body).
//   (2) ELEVATION +20 mm: OFFSET_Z 38.1 -> 58.1 mm, raising the upper (sub-arm) collar
//       further from the lower (cross-brace) collar.  All derived web/ear geometry tracks
//       automatically: web axis lengthens 51.7 -> 67.8 mm, and the lightening-window capsule
//       (anchored to fixed clearances off each collar OD, not a fixed length) grows from a
//       tight ~2.9 mm sliver back out to a healthy ≈23 mm slot.
//   (3) EAR GROWTH for the bigger counterbore: the Ø8 mm CB centred in the old ear spans
//       left only ~1.0 mm (upper) / ~1.5 mm (lower) of wall at the ear root and tip —
//       below the 1.6 mm printable-wall floor, right under the bolt head.  TOP_EAR_X_EXT
//       10 -> 12 mm and BOT_EAR_Y 11 -> 13 mm restore the pre-rev-41 2.0 / 2.5 mm margins.
//       Bolt-hole centres (mid-ear, derived) shift outward 1 mm with the ear tips.
//   (4) VOID/GAP FILLER RE-ANCHOR: VOID_FILL_ZHI, SIDE_GAP_A_Z, SIDE_GAP_B_Z were
//       absolute Z heights tuned for the 38.1 mm offset; the +20 mm elevation left the
//       +X side-gap filler floating in mid-air (disconnected shell in the STL) and made
//       the ±X void-filler intersection cube negative-height.  All three now derive
//       from OFFSET_Z (same relative positions as before), so they track the collar.
//   CAUTION: the +20 mm elevation lengthens the web +31% at unchanged 28/27 mm hull
//   diameters — the member that snapped during bed removal before the rev 39 thickening.
//   Bending compliance scales ~length³ (~2.2x softer), so handle bed/support removal
//   gently and watch in-flight vibration; thicken WEB_HULL_D / shrink WEB_WINDOW_D if
//   the sub-arm shows resonance.
//
// rev 42 (M4 nylon → M3 brass hardware): fastener-only change, reverts rev 41's M4
//   hardware bump back to M3 sizing while KEEPING rev 41's +20 mm elevation, grown ears,
//   and void re-anchoring.  BoM is still 4× SHCS + 4× heat-set inserts, now sized for
//   generic M3 brass hardware:
//     - UPPER_BOLT_D / LOWER_BOLT_D 5.6 → 4.2 mm (M3 brass heat-set insert press-fit OD).
//     - UPPER_CB_D / LOWER_CB_D 8.0 → 6.0 mm (M3 brass SHCS 5.5 mm head + 0.25 mm shoulder).
//     - UPPER_CB_DEPTH / LOWER_CB_DEPTH 3.0 → 2.5 mm (brass SHCS head shorter than the M4
//       nylon head rev 41 sized for).
//   Bolt heads still enter from the −Z bottom face (rev 36 flip retained); inserts seat
//   from the +Z top face.  Material note: this drops the all-nylon fastener body from rev
//   41 — brass is still near-zero magnetic permeability (allowed near the fluxgate), so
//   magnetic hygiene is preserved; the tradeoff is more metal mass at the joint for more
//   thread strength.  EARS UNCHANGED: rev 41 grew TOP_EAR_X_EXT (12) / BOT_EAR_Y (13) to
//   keep ≥2 mm wall around the Ø8 counterbore; the smaller Ø6 M3 counterbore now leaves an
//   even larger wall margin, so the grown ears are kept as-is (pure strength/margin gain,
//   no geometry rework needed).
// AuPt Industries LLC - rev 42 - 2026-07-19
// =====================================================================


/* [Output] */
PART = "main";                  // "main" | "preview"


/* [Tube geometry — 20 mm OD 3K CF, locked] */
TUBE_OD      = 20;              // confirmed 20 mm OD (see CLAUDE.md)
TUBE_CLR     = 0.6;             // diametric clearance for printed bore
TUBE_RELIEF_R = 14.0;          // rev38: radius of the +X tube exit relief that clears the web overhang (mm)


/* [Bore chamfers — rev 31] */
// 45° chamfer at each bore entry rim; r1 = bore_r + CHAMFER_R, r2 = bore_r, h = CHAMFER_R.
// Keeps bore ID (20.6 mm) unchanged — only the sharp rim edge is bevelled.
CHAMFER_R = 1.5;                // chamfer reach along bore axis (mm); also radial reach at 45°


/* [Slit edge chamfers — rev 32] */
// 45° chamfers on the four exposed rim edges of the upper collar Z-slit opening.
// Each edge is where the slit's ±Z face meets one of the two open ±Y ends of the slit gap.
// A right-triangle wedge (legs: SLIT_CHAM_W in Y, SLIT_CHAM_W in Z) is subtracted at
// each corner, running the full X-span of the slit.  Slit width/depth/height unchanged.
SLIT_CHAM_W = 1.5;             // chamfer leg length in both Y and Z directions (mm); 45° result


/* [Collar geometry] */
// rev 40: restored to 3.0 mm (was 2.2 mm rev 29 aerospace) — collar was cracking
// on the side opposite the clamp ears under bolt-torque bending load.  3.0 mm
// gives ~36% more wall section and restores the pre-lightweight bending stiffness.
// Bore walls now at 3.0 mm = 3+ perimeters at 0.45 mm, well above the 2.0 mm floor.
LOWER_WALL   = 3.0;             // radial wall around lower bore (mm) — rev 40: was 2.2
UPPER_WALL   = 3.0;             // radial wall around upper bore (mm) — rev 40: was 2.2
LOWER_GRIP   = 36;              // lower collar length along X (mm)
UPPER_GRIP   = 36;              // upper collar length along Y (mm)


/* [Offset] */
OFFSET_Z        = 58.1;         // rev 41: +20 mm elevation (was 38.1 mm / 1.5 in)
OFFSET_UPPER_X  = 35.0;         // X-shift of upper collar relative to lower collar (rev 36: was 15.0)
OFFSET_LOWER_X  = -10.0;        // X-shift of entire clamp in drone frame


/* [Rounding] */
// rev 29: reduced from 2.0 mm — saves perimeter material on all long collar edges.
CORNER_R     = 1.0;             // hull-corner radius on collar cylinders and clamp blocks (mm)


/* [Fillets] */
// rev 29: reduced from 4.0 mm — still bridges web-to-collar junction cleanly.
// Lower bound: must cover the visual ledge (~1.5 mm step) with margin.
FILLET_R     = 5.0;             // web-to-collar transition fillet radius (mm) - rev37 smoothed (was 2.5)


/* [Web hull] */
// Two-diameter tapered web (rev 30): lower anchor wider for stiffness at cross-brace
// junction; upper anchor narrower for a streamlined ramp toward the sub-arm collar.
// Both values must exceed collar OD (rev 40: 26.6 mm, was 25.0 mm) to keep the
// void-filler intersections valid; current upper margin is tight (27.0 - 26.6 = 0.4 mm).
// hull() of two differently-sized cylinders produces the taper automatically.
WEB_HULL_D     = 28.0;         // lower anchor cylinder dia for Section 3 hull (mm)
WEB_HULL_D_TOP = 27.0;         // upper anchor cylinder dia — narrower for tapered ramp (mm)


/* [Upper collar void fillers — rev 24] */
// rev 41: these anchor heights were absolute Z values tuned for OFFSET_Z = 38.1 and
// broke when the collar rose 20 mm (fillers left floating below the collar; the ±X
// void-filler intersection cube went negative-height).  Now expressed relative to
// OFFSET_Z with the original 38.1-frame offsets, so they ride with the collar.
VOID_FILL_ZHI    = OFFSET_Z - 6.1;   // top of ±X void filler block (mm) — rev 41: was 32.0 abs
VOID_FILL_W      = 6.0;        // Y width of each filler block (mm)
VOID_FILL_X_DEPTH = 5.0;       // inward X depth of flat pad from collar ±X face (mm)

/* [Upper side gap fillers — rev 27] */
SIDE_GAP_PAD_R   = 4.0;        // radius of each filler pad cylinder (mm)
SIDE_GAP_PAD_H   = 2.0;        // Y depth of each filler pad cylinder (mm)
SIDE_GAP_A_Z     = OFFSET_Z - 8.1;   // Z centre of Pad A on collar outer wall (mm) — rev 41: was 30.0 abs
SIDE_GAP_B_Z     = OFFSET_Z - 11.6;  // Z centre of Pad B on web body (mm) — rev 41: was 26.5 abs
SIDE_GAP_B_X_IN  = 4.0;        // inset of Pad B from collar ±X face toward bore (mm)


/* [Slits — 2.5 mm pinch gap — M3 brass / aluminium SHCS — NO STEEL] */
LOWER_SLIT_W = 2.5;            // lower slit, 2.5 mm wide in Z, centred at Z=0, opens −Y
UPPER_SLIT_W = 2.5;            // upper slit, 2.5 mm wide in Z, centred at OFFSET_Z
// rev 34: upper aperture opens full-length on the +X clamp-ear side only.
// rev 36: the -X backside is kept SOLID as a backstrap / living hinge
//   (UPPER_BACK_HINGE_WALL = UPPER_WALL).  This does NOT block the bore — the backstrap
//   is collar wall outside the bore radius — it just closes the back of the slit for
//   stiffness.  To reopen the back for a see-through slit, set UPPER_SLIT_BACK_BREAKOUT > 0.
UPPER_SLIT_END_CAP = 0.0;            // no +/-Y end caps on the +X aperture side
// HINGE_WALL = UPPER_WALL aligns the slit start with the -X bore edge, preserving the
// full collar wall (= UPPER_WALL) as the hinge.  rev 40: hinge thickness now tracks
// UPPER_WALL = 3.0 (was 2.2), giving ~2.5x bending stiffness via thickness-cubed scaling.
// Setting HINGE_WALL > UPPER_WALL has no benefit (the extra offset falls inside the bore
// footprint, which is hollow).  HINGE_WALL < UPPER_WALL would cut into the hinge.
UPPER_BACK_HINGE_WALL = UPPER_WALL;  // -X backstrap thickness (rev 40: now 3.0 via wall bump)
UPPER_SLIT_BACK_BREAKOUT = 0.0;      // >0 cuts through the -X backside by this overshoot (mm)


/* [Upper T-clamp ears — M3 brass SHCS, M3×5 brass inserts — NO STEEL, NO ZINC] */
TOP_EAR_BOLT_Y  = 11;          // ±Y from bore centre; ear lobe centre Y (mm)
TOP_EAR_W       = 13;          // ear width in Y, centred at ±TOP_EAR_BOLT_Y (mm)
TOP_EAR_X_EXT   = 12;          // rev 41: 10→12 mm (kept rev 42) — extra wall margin around Ø6 CB
TOP_EAR_R       = 2.0;         // corner radius on ear cross-section hull
UPPER_BOLT_D    = 4.2;         // rev 42: 5.6→4.2 mm — generic M3×5 brass heat-set insert press-fit OD
UPPER_CB_D      = 6.0;         // rev 42: 8.0→6.0 mm — M3 brass SHCS 5.5 mm head + 0.25 mm shoulder
UPPER_CB_DEPTH  = 2.5;         // rev 42: 3.0→2.5 mm — M3 brass SHCS head shorter than M4 nylon


/* [Lower T-clamp ears — M3 brass SHCS, M3×5 brass inserts — NO STEEL, NO ZINC] */
BOT_EAR_BOLT_X  = 11;          // ±X centre of ear lobe pair (mm)
BOT_EAR_W       = 13;          // ear width in X, centred at ±BOT_EAR_BOLT_X (mm)
BOT_EAR_Y       = 13;          // rev 41: 11→13 mm (kept rev 42) — extra wall margin around Ø6 CB
BOT_EAR_R       = 2.0;         // corner radius on ear cross-section hull (long ±X/±Z edges)
// rev 29: reduced from 3.5 mm — lobe height 12.05 mm; inset 2.5 mm leaves 7.05 mm hull span.
BOT_END_FACE_R  = 2.5;         // radius of cylinder pair at −Y tip; rounds end face + Z corners
LOWER_BOLT_D    = 4.2;         // rev 42: 5.6→4.2 mm — generic M3×5 brass heat-set insert press-fit OD
LOWER_CB_D      = 6.0;         // rev 42: 8.0→6.0 mm — M3 brass SHCS 5.5 mm head + 0.25 mm shoulder
LOWER_CB_DEPTH  = 2.5;         // rev 42: 3.0→2.5 mm — M3 brass SHCS head shorter than M4 nylon


/* [Branding — rev 35 disabled to remove front nub/lettering artifact] */
// Set true only if you want the small front-face engraving back.
// Disabled by default because it produced the circled nub/lettering artifact in preview/print.
BRAND_ENABLE = false;
BRAND_SIZE  = 4.2;              // cap height (mm) — lightweight variant (was 6–7 mm full)
BRAND_DEPTH = 0.7;              // engraving depth into +Y collar face (mm)


/* [Aerospace Lightweight — rev 29] */
// Web lightening window: through-Y rounded slot in the diagonal web only.
// Does NOT touch bores, collar grip, pinch slits, ears, bolt holes, or counterbores.
// WEB_WINDOW_A/B chosen so slot remains just outside the collar OD at both ends.
DRONE_LIGHTEN_WEB = true;
WEB_WINDOW_D      = 14.0;       // diameter of rounded web slot (mm); rev 36: +30% (was 7.5)
WEB_WINDOW_Y_SPAN = 70;         // cuts through central web along Y (mm)
// rev 36: WEB_WINDOW_A/B are no longer hand-placed — they are DERIVED (see DERIVED
// VALUES) as a capsule centred on the web axis and auto-extended to the longest
// length that keeps WEB_WINDOW_CLR clearance from each collar OD.  Tune the slot
// via WEB_WINDOW_D (width) and WEB_WINDOW_CLR (margin); the endpoints follow.
WEB_WINDOW_CLR    = 0.4;        // min clearance from each collar OD to slot end cap (mm)


/* [Preview] */
SHOW_REF_TUBES = false;         // ghost tubes preview-only; false for STL export
REF_TUBE_LEN   = 100;


/* [Rendering] */
$fn = 96;
e   = 0.01;


// =====================================================================
// DERIVED VALUES
// =====================================================================
LOWER_BORE  = TUBE_OD + TUBE_CLR;          // 20.6 mm
UPPER_BORE  = TUBE_OD + TUBE_CLR;          // 20.6 mm
LOWER_OUTER = LOWER_BORE + 2 * LOWER_WALL; // 26.6 mm (rev 40: was 25.0; rev 29 was 26.6)
UPPER_OUTER = UPPER_BORE + 2 * UPPER_WALL; // 26.6 mm (rev 40: was 25.0)

// ---- Web lightening window endpoints (rev 36): engineered capsule on web axis ----
// The web axis runs from the lower collar centre [0,0,0] to the upper collar
// centre [OFFSET_UPPER_X, 0, OFFSET_Z].  Parameterise points along it as P(t) =
// t·[WEB_UX, 0, WEB_UZ].  The slot end caps (radius WEB_WINDOW_D/2) are placed at
// the two t values where each cap just clears its collar OD (radius *_OUTER/2) by
// WEB_WINDOW_CLR.  Lower clearance = z-distance to the X-axis (= WEB_UZ·t); upper
// clearance = remaining arc length to the upper collar centre (which lies on the
// axis).  Result auto-tracks OFFSET_UPPER_X / OFFSET_Z so the slot always follows
// the web and keeps a full bore wall (OD clearance ⇒ ≥ wall to the bore).
WEB_AXIS_LEN = sqrt(OFFSET_UPPER_X * OFFSET_UPPER_X + OFFSET_Z * OFFSET_Z); // 67.83 mm (rev 41: was 51.74; OFFSET_Z 38.1→58.1)
WEB_UX       = OFFSET_UPPER_X / WEB_AXIS_LEN;   // 0.516 (rev 41: was 0.6765)
WEB_UZ       = OFFSET_Z       / WEB_AXIS_LEN;   // 0.857 (rev 41: was 0.7365)
WEB_T_LO     = (LOWER_OUTER / 2 + WEB_WINDOW_D / 2 + WEB_WINDOW_CLR) / WEB_UZ; // 24.2 mm (rev 41: was 28.14)
WEB_T_HI     =  WEB_AXIS_LEN - (UPPER_OUTER / 2 + WEB_WINDOW_D / 2 + WEB_WINDOW_CLR); // 47.1 mm (rev 41: was 31.04)
WEB_WINDOW_A = [WEB_UX * WEB_T_LO, 0, WEB_UZ * WEB_T_LO];  // ≈ [12.5, 0, 20.7] lower end (rev 41)
WEB_WINDOW_B = [WEB_UX * WEB_T_HI, 0, WEB_UZ * WEB_T_HI];  // ≈ [24.3, 0, 40.4] upper end (rev 41)
// rev 41 note: the +20 mm elevation (OFFSET_Z 38.1 → 58.1) lengthens the web, so the
// slot grows from the rev 40 ~2.9 mm sliver (WEB_T_HI - WEB_T_LO) back out to a healthy
// ≈23 mm capsule.  Endpoints still track OFFSET_Z / OFFSET_UPPER_X / WEB_WINDOW_CLR automatically.

// Lower T-clamp ear derived geometry
LOWER_SLIT_HALF   = LOWER_SLIT_W / 2;          // 1.25 mm
BOT_EAR_Y_INNER   = LOWER_OUTER / 2;           // 13.3 mm — ear root at collar OD (rev 40: was 12.5)
BOT_EAR_Y_OUTER   = LOWER_OUTER / 2 + BOT_EAR_Y; // 24.3 mm — ear tip (rev 40: was 23.5)
BOT_LOBE_Z_HI     = LOWER_OUTER / 2;           // +13.3 mm — top of +Z lobe (rev 40)
BOT_LOBE_Z_LO     = -LOWER_OUTER / 2;          // −13.3 mm — bottom of −Z lobe (rev 40)

// Upper T-clamp ear derived geometry
UPPER_SLIT_HALF   = UPPER_SLIT_W / 2;              // 1.25 mm
TOP_EAR_X_INNER   = UPPER_OUTER / 2;               // 13.3 mm — ear root at +X collar face (rev 40)
TOP_EAR_X_OUTER   = UPPER_OUTER / 2 + TOP_EAR_X_EXT; // 23.3 mm — ear tip (rev 40)
TOP_EAR_XHI_INNER = OFFSET_UPPER_X + TOP_EAR_X_INNER; // 48.3 mm — +X collar face (rev 40)
TOP_EAR_XHI_OUTER = OFFSET_UPPER_X + TOP_EAR_X_OUTER; // 58.3 mm — +X ear tip (rev 40)
TOP_EAR_XLO_INNER = OFFSET_UPPER_X - TOP_EAR_X_INNER; // 21.7 mm — −X collar face (rev 40)
TOP_LOBE_ZHI      = OFFSET_Z + UPPER_OUTER / 2;    // 71.4 mm — top of +Z lobe (rev 41: was 51.4)
TOP_LOBE_ZLO      = OFFSET_Z - UPPER_OUTER / 2;    // 44.8 mm — bottom of −Z lobe (rev 41: was 24.8)
TOP_EAR_Y_LO      = -TOP_EAR_W / 2;               // −9.0 mm relative to ear Y centre
TOP_EAR_Y_HI      =  TOP_EAR_W / 2;               // +9.0 mm relative to ear Y centre

// Upper slit/aperture derived geometry (rev 34, rev 36)
// Default: slit starts at the -X bore edge (UPPER_BACK_HINGE_WALL = UPPER_WALL,
// breakout 0), leaving the -X backside solid.  Set UPPER_SLIT_BACK_BREAKOUT > 0 to
// push the start past the -X collar face and cut fully through the backside.
UPPER_SLIT_XLO    = TOP_EAR_XLO_INNER + UPPER_BACK_HINGE_WALL - UPPER_SLIT_BACK_BREAKOUT - e;
UPPER_SLIT_XHI    = TOP_EAR_XHI_OUTER;
UPPER_SLIT_Y_LO   = -UPPER_GRIP / 2;
UPPER_SLIT_Y_HI   =  UPPER_GRIP / 2;


// =====================================================================
// HELPERS
// =====================================================================
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

module rounded_block(w, d, h, r) {
    hull()
        for (sx = [0, 1]) for (sy = [0, 1])
            translate([sx * (w - r) + (1 - sx) * r,
                       sy * (d - r) + (1 - sy) * r,
                       0])
                cylinder(r = r, h = h);
}


// ---------- upper_side_gap_filler ----------
// Closes the lateral gap between the upper collar outer wall and the central web
// body on one ±X side.  side = 1 → +X face; side = −1 → −X face.
// A hull() of two small Y-axis pad cylinders (Pad A on collar OD, Pad B inset on web)
// produces a smooth solid gusset.  body_neg() removes any bore overlap.
module upper_side_gap_filler(side = 1) {
    pad_a_x = (side > 0) ? TOP_EAR_XHI_INNER : TOP_EAR_XLO_INNER;
    pad_b_x = (side > 0)
        ? TOP_EAR_XHI_INNER - SIDE_GAP_B_X_IN
        : TOP_EAR_XLO_INNER + SIDE_GAP_B_X_IN;

    hull() {
        translate([pad_a_x, 0, SIDE_GAP_A_Z])
            rotate([90, 0, 0])
                cylinder(r = SIDE_GAP_PAD_R, h = SIDE_GAP_PAD_H, center = true);
        translate([pad_b_x, 0, SIDE_GAP_B_Z])
            rotate([90, 0, 0])
                cylinder(r = SIDE_GAP_PAD_R, h = SIDE_GAP_PAD_H, center = true);
    }
}


// ---------- bore_chamfer_cone ----------
// Subtracts a 45° chamfer at one bore rim opening.
// Call with the origin translated to the bore centre-axis at the face plane,
// with +Z pointing OUT of the bore (i.e. in the direction the tube enters from).
// r_bore : half the bore diameter (LOWER_BORE/2 or UPPER_BORE/2).
// The cone base (r1 = r_bore + CHAMFER_R) sits at Z = 0 (the face plane);
// the cone tip (r2 = r_bore) points inward at Z = CHAMFER_R.
module bore_chamfer_cone(r_bore) {
    cylinder(r1 = r_bore + CHAMFER_R, r2 = r_bore, h = CHAMFER_R);
}


// ---------- upper_slit_edge_chamfers ----------
// Subtracts 45° × SLIT_CHAM_W mm chamfers from all four exposed rim edges of the
// upper collar Z-slit opening.  The slit runs in X from x_lo to x_hi and opens at
// two Y faces (y_pos and y_neg).  At each open Y face the slit has a +Z top edge and
// a −Z bottom edge — four edges total.
//
// Geometry per edge: a right-triangle prism whose cross-section in the Y-Z plane has
// legs SLIT_CHAM_W in Y (pointing away from the slit interior) and SLIT_CHAM_W in Z
// (pointing away from the slit interior, i.e. outward from the slit gap).  Extruded
// along X for (x_hi − x_lo + 2*e) to guarantee clean boolean subtraction.
//
// The four corners, in (Y-sign, Z-sign) notation relative to slit centreline at OFFSET_Z:
//   (+Y open face, +Z top face),  (+Y open face, −Z bot face),
//   (−Y open face, +Z top face),  (−Y open face, −Z bot face).
module upper_slit_edge_chamfers() {
    // Slit X/Y span — matches the rev 34 upper aperture cube in body_neg().
    // X starts at the -X bore edge so the -X backside wall remains solid/filled.
    x_lo = UPPER_SLIT_XLO - e;
    x_hi = UPPER_SLIT_XHI + e;
    x_len = x_hi - x_lo + 2 * e;          // extrusion length with double-epsilon guard

    // Open Y faces of the slit — now full collar length on the +X aperture side.
    y_pos = UPPER_SLIT_Y_HI;              // +Y open edge of slit gap
    y_neg = UPPER_SLIT_Y_LO;              // −Y open edge of slit gap

    // Z faces of the slit gap
    z_top = OFFSET_Z + UPPER_SLIT_HALF;   // top (higher Z) face of slit
    z_bot = OFFSET_Z - UPPER_SLIT_HALF;   // bottom (lower Z) face of slit

    // Each wedge is a right-triangle prism in Y-Z extruded along X.
    // Triangle vertices (in local Y-Z coords before translate/rotate):
    //   [0,0], [SLIT_CHAM_W, 0], [0, SLIT_CHAM_W]  — one canonical corner shape.
    // We place and mirror this triangle for each of the four edges.

    // ---- +Y open face, +Z top edge ----
    // Wedge sits above z_top (Δz > 0) and outside y_pos (Δy > 0).
    translate([x_lo - e, y_pos, z_top])
        rotate([0, 90, 0])
            linear_extrude(height = x_len)
                polygon([[0, 0], [SLIT_CHAM_W, 0], [0, SLIT_CHAM_W]]);

    // ---- +Y open face, −Z bottom edge ----
    // Wedge sits below z_bot (Δz < 0) and outside y_pos (Δy > 0).
    translate([x_lo - e, y_pos, z_bot])
        rotate([0, 90, 0])
            linear_extrude(height = x_len)
                polygon([[0, 0], [SLIT_CHAM_W, 0], [0, -SLIT_CHAM_W]]);

    // ---- −Y open face, +Z top edge ----
    // Wedge sits above z_top (Δz > 0) and outside y_neg (Δy < 0).
    translate([x_lo - e, y_neg, z_top])
        rotate([0, 90, 0])
            linear_extrude(height = x_len)
                polygon([[0, 0], [-SLIT_CHAM_W, 0], [0, SLIT_CHAM_W]]);

    // ---- −Y open face, −Z bottom edge ----
    // Wedge sits below z_bot (Δz < 0) and outside y_neg (Δy < 0).
    translate([x_lo - e, y_neg, z_bot])
        rotate([0, 90, 0])
            linear_extrude(height = x_len)
                polygon([[0, 0], [-SLIT_CHAM_W, 0], [0, -SLIT_CHAM_W]]);
}


// ---------- diagonal_web_lightening_window ----------
// Removes non-critical bulk from the central diagonal web — a through-Y rounded
// capsule between the two collar OD surfaces.  Intentionally avoids bores, slits,
// ears, and bolt holes.  WEB_WINDOW_A/B are just outside the 12.5 mm collar radius.
module diagonal_web_lightening_window() {
    hull() {
        translate(WEB_WINDOW_A)
            rotate([90, 0, 0])
                cylinder(d = WEB_WINDOW_D, h = WEB_WINDOW_Y_SPAN, center = true);
        translate(WEB_WINDOW_B)
            rotate([90, 0, 0])
                cylinder(d = WEB_WINDOW_D, h = WEB_WINDOW_Y_SPAN, center = true);
    }
}


// =====================================================================
// POSITIVE GEOMETRY
// =====================================================================
module body_pos() {

    // ---- Section 1: Lower collar — X-axis tube, centred at Z=0 ----
    rotate([0, 90, 0])
        hull() {
            translate([0, 0, -(LOWER_GRIP / 2 - CORNER_R)])
                cylinder(d = LOWER_OUTER, h = LOWER_GRIP - 2 * CORNER_R);
            for (sz = [-1, 1])
                translate([0, 0, sz * (LOWER_GRIP / 2 - CORNER_R)])
                    rotate_extrude()
                        translate([LOWER_OUTER / 2 - CORNER_R, 0, 0])
                            circle(r = CORNER_R);
        }

    // ---- Section 2: Upper collar — Y-axis tube, centred at (OFFSET_UPPER_X, 0, OFFSET_Z) ----
    translate([OFFSET_UPPER_X, 0, OFFSET_Z])
        rotate([90, 0, 0])
            hull() {
                translate([0, 0, -(UPPER_GRIP / 2 - CORNER_R)])
                    cylinder(d = UPPER_OUTER, h = UPPER_GRIP - 2 * CORNER_R);
                for (sz = [-1, 1])
                    translate([0, 0, sz * (UPPER_GRIP / 2 - CORNER_R)])
                        rotate_extrude()
                            translate([UPPER_OUTER / 2 - CORNER_R, 0, 0])
                                circle(r = CORNER_R);
            }

    // ---- Section 3: Web hull — diagonal riser between the two collars ----
    // rev 30: tapered hull — lower anchor WEB_HULL_D (28 mm) at cross-brace,
    // upper anchor WEB_HULL_D_TOP (26 mm) at sub-arm.  hull() of two different-
    // diameter Y-axis cylinders produces a streamlined ramp automatically.
    // Both diameters exceed collar OD (25.0 mm) to keep void fillers 3a–3e valid.
    hull() {
        rotate([0, 90, 0])
            translate([0, 0, -(WEB_HULL_D / 2)])
                cylinder(d = WEB_HULL_D, h = WEB_HULL_D);
        translate([OFFSET_UPPER_X, 0, OFFSET_Z])
            rotate([90, 0, 0])
                translate([0, 0, -(WEB_HULL_D_TOP / 2)])
                    cylinder(d = WEB_HULL_D_TOP, h = WEB_HULL_D_TOP);
    }

    // ---- Section 3a: Web-to-collar torus fillets (rev 22, rev 29: FILLET_R 4.0→2.5 mm) ----
    // Full 360° minor-circle torus at each of four web/collar junctions.
    // Lower collar — local frame: rotate([0,90,0]) maps local +Z → world +X.
    for (sz = [-1, 1])
        rotate([0, 90, 0])
            translate([0, 0, sz * LOWER_OUTER / 2])
                rotate_extrude()
                    translate([LOWER_OUTER / 2 - FILLET_R, 0])
                        circle(r = FILLET_R);

    // Upper collar — local frame: rotate([90,0,0]) maps local +Z → world −Y.
    translate([OFFSET_UPPER_X, 0, OFFSET_Z])
        rotate([90, 0, 0])
            for (sz = [-1, 1])
                translate([0, 0, sz * UPPER_OUTER / 2])
                    rotate_extrude()
                        translate([UPPER_OUTER / 2 - FILLET_R, 0])
                            circle(r = FILLET_R);

    // ---- Section 3c: Upper collar ±X void fillers (rev 24, nub fix rev 33) ----
    // Fills open triangular voids at ±X sides of upper collar underside.
    // rev 33: flat-cube hull anchor raised from h=e (knife-edge, caused nub artifact at
    //   +X collar/web junction) to h=CORNER_R (1.0 mm), giving the hull a real bottom
    //   face.  Z start also raised by CORNER_R to keep the cube flush with TOP_LOBE_ZLO.
    // +X filler
    hull() {
        intersection() {
            translate([OFFSET_UPPER_X, 0, OFFSET_Z])
                rotate([90, 0, 0])
                    cylinder(r = UPPER_OUTER / 2, h = UPPER_GRIP + 2 * e, center = true);
            translate([OFFSET_UPPER_X, -VOID_FILL_W / 2 - e, TOP_LOBE_ZLO - e])
                cube([UPPER_OUTER / 2 + e, VOID_FILL_W + 2 * e,
                      VOID_FILL_ZHI - TOP_LOBE_ZLO + e]);
        }
        translate([OFFSET_UPPER_X + UPPER_OUTER / 2 - VOID_FILL_X_DEPTH,
                   -VOID_FILL_W / 2,
                   TOP_LOBE_ZLO])                   // rev 33: was TOP_LOBE_ZLO - e
            cube([VOID_FILL_X_DEPTH, VOID_FILL_W, CORNER_R]);  // rev 33: was h=e (knife-edge)
    }
    // -X filler
    hull() {
        intersection() {
            translate([OFFSET_UPPER_X, 0, OFFSET_Z])
                rotate([90, 0, 0])
                    cylinder(r = UPPER_OUTER / 2, h = UPPER_GRIP + 2 * e, center = true);
            translate([OFFSET_UPPER_X - UPPER_OUTER / 2 - e,
                       -VOID_FILL_W / 2 - e,
                       TOP_LOBE_ZLO - e])
                cube([UPPER_OUTER / 2 + e, VOID_FILL_W + 2 * e,
                      VOID_FILL_ZHI - TOP_LOBE_ZLO + e]);
        }
        translate([OFFSET_UPPER_X - UPPER_OUTER / 2,
                   -VOID_FILL_W / 2,
                   TOP_LOBE_ZLO])                   // rev 33: was TOP_LOBE_ZLO - e
            cube([VOID_FILL_X_DEPTH, VOID_FILL_W, CORNER_R]);  // rev 33: was h=e (symmetric fix)
    }

    // ---- Section 3d: Upper collar underside bridging filler (rev 24) ----
    // Hull from web upper anchor to full collar underside perimeter (Z = TOP_LOBE_ZLO).
    hull() {
        intersection() {
            translate([OFFSET_UPPER_X, 0, OFFSET_Z])
                rotate([90, 0, 0])
                    cylinder(r = UPPER_OUTER / 2, h = UPPER_GRIP + 2 * e, center = true);
            translate([OFFSET_UPPER_X - UPPER_OUTER / 2 - e,
                       -(UPPER_GRIP / 2 + e),
                       TOP_LOBE_ZLO - e])
                cube([UPPER_OUTER + 2 * e, UPPER_GRIP + 2 * e, e]);
        }
        translate([OFFSET_UPPER_X, 0, OFFSET_Z])
            rotate([90, 0, 0])
                translate([0, 0, -(UPPER_OUTER / 2)])
                    cylinder(d = UPPER_OUTER, h = UPPER_OUTER);
    }

    // ---- Section 3e: Upper side gap fillers — ±X lateral web-to-collar gaps (rev 27) ----
    upper_side_gap_filler( 1);
    upper_side_gap_filler(-1);

    // ---- Section 4: Upper T-clamp ear lobes (+X side only) ----
    // Two ear pairs at Y = ±TOP_EAR_BOLT_Y protrude +X.
    // Each ear split into +Z/−Z lobes by the Z-slit; body_neg() cuts the slit.
    for (by = [-TOP_EAR_BOLT_Y, TOP_EAR_BOLT_Y]) {
        // +Z lobe
        hull() {
            intersection() {
                translate([OFFSET_UPPER_X, 0, OFFSET_Z])
                    rotate([90, 0, 0])
                        cylinder(r = UPPER_OUTER / 2, h = UPPER_GRIP + 2 * e, center = true);
                translate([OFFSET_UPPER_X - e,
                           by - TOP_EAR_W / 2 - e,
                           OFFSET_Z + UPPER_SLIT_HALF])
                    cube([TOP_EAR_X_INNER + e,
                          TOP_EAR_W + 2 * e,
                          TOP_LOBE_ZHI - (OFFSET_Z + UPPER_SLIT_HALF) + e]);
            }
            for (sz = [OFFSET_Z + UPPER_SLIT_HALF + TOP_EAR_R,
                       TOP_LOBE_ZHI - TOP_EAR_R])
                translate([TOP_EAR_XHI_OUTER, by, sz])
                    rotate([90, 0, 0])
                        cylinder(r = TOP_EAR_R, h = TOP_EAR_W - 2 * TOP_EAR_R, center = true);
        }
        // −Z lobe
        hull() {
            intersection() {
                translate([OFFSET_UPPER_X, 0, OFFSET_Z])
                    rotate([90, 0, 0])
                        cylinder(r = UPPER_OUTER / 2, h = UPPER_GRIP + 2 * e, center = true);
                translate([OFFSET_UPPER_X - e,
                           by - TOP_EAR_W / 2 - e,
                           TOP_LOBE_ZLO - e])
                    cube([TOP_EAR_X_INNER + e,
                          TOP_EAR_W + 2 * e,
                          (OFFSET_Z - UPPER_SLIT_HALF) - TOP_LOBE_ZLO + e]);
            }
            for (sz = [TOP_LOBE_ZLO + TOP_EAR_R,
                       (OFFSET_Z - UPPER_SLIT_HALF) - TOP_EAR_R])
                translate([TOP_EAR_XHI_OUTER, by, sz])
                    rotate([90, 0, 0])
                        cylinder(r = TOP_EAR_R, h = TOP_EAR_W - 2 * TOP_EAR_R, center = true);
        }
    }

    // ---- Section 5: Lower T-clamp ear lobes (rev 17 smooth, rev 29: BOT_END_FACE_R 3.5→2.5 mm) ----
    // Two ear pairs protrude −Y at X = ±BOT_EAR_BOLT_X.
    // +Z lobe: Z = LOWER_SLIT_HALF → BOT_LOBE_Z_HI (12.5 mm tall, rev 29 wall reduction).
    // −Z lobe: Z = BOT_LOBE_Z_LO → −LOWER_SLIT_HALF.
    for (bx = [-BOT_EAR_BOLT_X, BOT_EAR_BOLT_X]) {
        // +Z lobe
        hull() {
            intersection() {
                rotate([0, 90, 0])
                    translate([0, 0, bx - BOT_EAR_W / 2])
                        cylinder(d = LOWER_OUTER, h = BOT_EAR_W);
                translate([bx - BOT_EAR_W / 2 - e,
                           -(BOT_EAR_Y_INNER + e),
                           LOWER_SLIT_HALF])
                    cube([BOT_EAR_W + 2 * e,
                          BOT_EAR_Y_INNER + e,
                          BOT_LOBE_Z_HI - LOWER_SLIT_HALF + e]);
            }
            for (sz = [LOWER_SLIT_HALF + BOT_END_FACE_R,
                       BOT_LOBE_Z_HI - BOT_END_FACE_R])
                translate([bx, -BOT_EAR_Y_OUTER, sz])
                    rotate([0, 90, 0])
                        cylinder(r = BOT_END_FACE_R,
                                 h = BOT_EAR_W - 2 * BOT_END_FACE_R,
                                 center = true);
        }
        // −Z lobe
        hull() {
            intersection() {
                rotate([0, 90, 0])
                    translate([0, 0, bx - BOT_EAR_W / 2])
                        cylinder(d = LOWER_OUTER, h = BOT_EAR_W);
                translate([bx - BOT_EAR_W / 2 - e,
                           -(BOT_EAR_Y_INNER + e),
                           BOT_LOBE_Z_LO - e])
                    cube([BOT_EAR_W + 2 * e,
                          BOT_EAR_Y_INNER + e,
                          -LOWER_SLIT_HALF - BOT_LOBE_Z_LO + e]);
            }
            for (sz = [BOT_LOBE_Z_LO + BOT_END_FACE_R,
                       -LOWER_SLIT_HALF - BOT_END_FACE_R])
                translate([bx, -BOT_EAR_Y_OUTER, sz])
                    rotate([0, 90, 0])
                        cylinder(r = BOT_END_FACE_R,
                                 h = BOT_EAR_W - 2 * BOT_END_FACE_R,
                                 center = true);
        }
    }

}
// (end of body_pos)


// =====================================================================
// NEGATIVE GEOMETRY
// =====================================================================
module body_neg() {

    // ---- Tube bores ----
    rotate([0, 90, 0])
        translate([0, 0, -(LOWER_GRIP / 2 + e)])
            cylinder(d = LOWER_BORE, h = LOWER_GRIP + 2 * e);

    // ---- Lower tube exit relief (rev 38) ----
    // Past the +X collar mouth the diagonal web drooped over the bore opening.
    // Relieve a WIDER channel (radius TUBE_RELIEF_R) coaxial with the tube, from the
    // +X mouth out to the upper-collar X, so the web overhang is removed and the tube
    // exits into open space.  The collar itself (X < LOWER_GRIP/2) keeps full bore wall.
    rotate([0, 90, 0])
        translate([0, 0, LOWER_GRIP/2 - e])
            cylinder(r = TUBE_RELIEF_R, h = OFFSET_UPPER_X - LOWER_GRIP/2 + e);

    translate([OFFSET_UPPER_X, 0, OFFSET_Z])
        rotate([90, 0, 0])
            translate([0, 0, -(UPPER_GRIP / 2 + e)])
                cylinder(d = UPPER_BORE, h = UPPER_GRIP + 2 * e);

    // ---- Bore entry chamfers — rev 31: 45° × 1.5 mm at all four rim openings ----
    // Lower bore runs along X; bore face planes are at X = ±LOWER_GRIP/2.
    // rotate([0,90,0]) maps local +Z→world +X, so the −X face needs rotate([0,−90,0]).
    // Each cone base at the face plane, apex pointing inward by CHAMFER_R.
    rotate([0, -90, 0])                          // cone for −X (−Y drone) bore opening
        translate([0, 0, -(LOWER_GRIP / 2)])
            bore_chamfer_cone(LOWER_BORE / 2);
    rotate([0, 90, 0])                           // cone for +X (+Y drone) bore opening
        translate([0, 0, -(LOWER_GRIP / 2)])
            bore_chamfer_cone(LOWER_BORE / 2);

    // Upper bore runs along Y; bore face planes are at Y = ±UPPER_GRIP/2 in collar frame.
    // rotate([90,0,0]) maps local +Z→world −Y, so the +Y face needs rotate([−90,0,0]).
    translate([OFFSET_UPPER_X, 0, OFFSET_Z]) {
        rotate([-90, 0, 0])                      // cone for +Y bore opening
            translate([0, 0, -(UPPER_GRIP / 2)])
                bore_chamfer_cone(UPPER_BORE / 2);
        rotate([90, 0, 0])                       // cone for −Y bore opening
            translate([0, 0, -(UPPER_GRIP / 2)])
                bore_chamfer_cone(UPPER_BORE / 2);
    }

    // ---- Lower pinch slit — 2.5 mm in Z, opens −Y through collar + ears ----
    translate([-(LOWER_GRIP / 2 + e),
               -(BOT_EAR_Y_OUTER + e),
               -LOWER_SLIT_HALF])
        cube([LOWER_GRIP + 2 * e,
              BOT_EAR_Y_OUTER + e,
              LOWER_SLIT_W]);

    // ---- Upper pinch slit / open aperture — 2.5 mm in Z, centred at OFFSET_Z ----
    // rev 34: cut the aperture full-length in Y on the +X ear/clamping side,
    // but start the cut at the -X bore edge instead of the -X outside face.
    // Result: open front aperture, filled/solid backside hinge wall.
    translate([UPPER_SLIT_XLO,
               UPPER_SLIT_Y_LO - e,
               OFFSET_Z - UPPER_SLIT_HALF])
        cube([UPPER_SLIT_XHI - UPPER_SLIT_XLO + 2 * e,
              UPPER_GRIP + 2 * e,
              UPPER_SLIT_W]);

    // ---- Upper slit opening edge chamfers — rev 32: 45° × SLIT_CHAM_W mm ----
    // Bevels all four rim edges where the slit gap meets the two open ±Y collar faces.
    // Does not change slit width, depth, or height — cosmetic finish only.
    upper_slit_edge_chamfers();

    // ---- Upper T-clamp ears: Z-axis stepped holes (×2) ----
    // rev 36: bolt/insert sides FLIPPED — counterbore (bolt head) now on the −Z
    // BOTTOM face (Z = TOP_LOBE_ZLO); brass insert seats from the +Z top face.
    // X = mid-ear = (TOP_EAR_XHI_INNER + TOP_EAR_XHI_OUTER) / 2; Y = ±TOP_EAR_BOLT_Y.
    // rev 42: Counterbore 6 mm × 2.5 mm; 4.2 mm through-hole full ear Z-height (M3 brass hardware).
    for (by = [-TOP_EAR_BOLT_Y, TOP_EAR_BOLT_Y]) {
        translate([(TOP_EAR_XHI_INNER + TOP_EAR_XHI_OUTER) / 2,
                   by,
                   TOP_LOBE_ZLO - e])
            cylinder(d = UPPER_CB_D, h = UPPER_CB_DEPTH + e);
        translate([(TOP_EAR_XHI_INNER + TOP_EAR_XHI_OUTER) / 2,
                   by,
                   TOP_LOBE_ZLO - e])
            cylinder(d = UPPER_BOLT_D, h = TOP_LOBE_ZHI - TOP_LOBE_ZLO + 2 * e);
    }

    // ---- Lower T-clamp ear Z-axis stepped holes (×2) ----
    // rev 36: bolt/insert sides FLIPPED — counterbore (bolt head) now on the −Z
    // BOTTOM face (Z = BOT_LOBE_Z_LO); brass insert seats from the +Z top face.
    // X = ±BOT_EAR_BOLT_X; Y = −(BOT_EAR_Y_INNER + BOT_EAR_Y / 2) = mid-ear.
    // rev 42: Counterbore 6 mm × 2.5 mm; 4.2 mm through-hole full ear Z-height (M3 brass hardware).
    for (bx = [-BOT_EAR_BOLT_X, BOT_EAR_BOLT_X]) {
        translate([bx,
                   -(BOT_EAR_Y_INNER + BOT_EAR_Y / 2),
                   BOT_LOBE_Z_LO - e])
            cylinder(d = LOWER_CB_D, h = LOWER_CB_DEPTH + e);
        translate([bx,
                   -(BOT_EAR_Y_INNER + BOT_EAR_Y / 2),
                   BOT_LOBE_Z_LO - e])
            cylinder(d = LOWER_BOLT_D, h = BOT_LOBE_Z_HI - BOT_LOBE_Z_LO + 2 * e);
    }

    // ---- Aerospace web lightening window (rev 29) ----
    // Through-Y rounded slot between collar OD surfaces; web bulk only.
    if (DRONE_LIGHTEN_WEB)
        diagonal_web_lightening_window();

    // NOTE rev 29: WEB_POCKET_D diagonal channel and FACE_POCKET collar-face
    // pockets removed entirely — they added stress concentrations without
    // meaningful weight savings relative to the wall-thickness reduction.

    // ---- Branding / front-face engraving ----
    // Disabled by default to remove the small circled nub/lettering artifact.
    // Leave BRAND_ENABLE=false for the clean drone clamp.
    if (BRAND_ENABLE)
        translate([0, LOWER_OUTER / 2, 0])
            rotate([90, 0, 0])
                linear_extrude(height = BRAND_DEPTH + e)
                    mirror([1, 0, 0])
                        text("AuPt Industries", size = BRAND_SIZE,
                             font = "Helvetica",
                             halign = "center", valign = "center");
}


// =====================================================================
// MAIN CLAMP MODULE
// =====================================================================
module offset_90_clamp() {
    difference() {
        body_pos();
        body_neg();
    }
}


// =====================================================================
// REFERENCE TUBES  (preview only — not printed)
// =====================================================================
module reference_tubes() {
    color([0.05, 0.05, 0.05, 0.35]) {
        rotate([0, 90, 0])
            cylinder(d = TUBE_OD, h = REF_TUBE_LEN, center = true);
        translate([OFFSET_UPPER_X, 0, OFFSET_Z])
            rotate([90, 0, 0])
                cylinder(d = TUBE_OD, h = REF_TUBE_LEN, center = true);
    }
}


// =====================================================================
// RENDER
// =====================================================================
// Clamp shifted OFFSET_LOWER_X in X so lower bore centres at
// [OFFSET_LOWER_X, 0, 0] = [−10, 0, 0] in drone frame.
// Upper bore at [OFFSET_LOWER_X + OFFSET_UPPER_X, 0, OFFSET_Z] = [+25, 0, 58.1].
if (PART == "main") {
    // Exportable/printable part only — reference tubes are never included here.
    translate([OFFSET_LOWER_X, 0, 0])
        offset_90_clamp();
} else {
    translate([OFFSET_LOWER_X, 0, 0]) {
        color("#f2a620", 0.9) offset_90_clamp();
        if (SHOW_REF_TUBES)
            reference_tubes();
    }
}
