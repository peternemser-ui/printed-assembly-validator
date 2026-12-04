// =====================================================================
// ARRIS M900  -  Offset 90-deg Tube Clamp, 20 mm OD CF Tubes  (rev 27)
// =====================================================================
// Pinch-style clamp connecting two 20 mm OD 3K carbon-fibre tubes at
// 90 degrees with a 38.1 mm (1.5 in) vertical offset.  Lower tube runs
// along +X (cross-brace axis); upper tube runs along +Y (magnetometer
// sub-arm axis).  Upper collar is displaced +15 mm in X (OFFSET_UPPER_X)
// relative to the lower collar.  The assembled clamp is further shifted
// −10 mm in X at the translate() call (OFFSET_LOWER_X), placing the lower
// bore centre at [−10, 0, 0] and the upper bore at [+5, 0, 38.1] in
// drone coordinates.
//
// Upper collar: ASYMMETRIC T-CLAMP design (rev 16: −X solid extension removed).
// +X side: two ear lobes protrude +X from the collar face, centred at Y = ±TOP_EAR_BOLT_Y.
//   Each ear is split into +Z and −Z lobes by a 2.5 mm Z-axis pinch slit at
//   Z = OFFSET_Z ± 1.25 mm.  One Z-AXIS M3×10 SHCS per ear enters from the
//   +Z top face (Z = TOP_LOBE_ZHI = 51.4 mm); counterbore 8.0 mm × 2.5 mm
//   from +Z face; 4.8 mm through-hole runs full ear height (~26.6 mm).
//   Tightening compresses the ±Z lobes to grip the Y-axis tube.
// Tube loads axially along Y (no aperture needed).  Total upper bolts: 2.
// Lower collar: TRUE T-CLAMP ear design (rev 14).  Two ear lobe pairs protrude
// −Y from the collar, one centred at X = −BOT_EAR_BOLT_X and one at X = +BOT_EAR_BOLT_X.
// Each ear is split into +Z and −Z lobes by the 2.5 mm Z-axis pinch slit.
// One Z-AXIS M3×10 SHCS per ear enters from the +Z top face (counterbore 8.0 mm
// × 2.5 mm from Z = BOT_LOBE_Z_HI = +13.3 mm); 4.8 mm through-hole runs full
// ear height (26.6 mm).  Tightening compresses both lobes, gripping the tube.
// Total lower bolts: 2.  No large aperture void — slit is 2.5 mm wide in Z only.
//
// Fastener BoM: 2 × M3×10 SHCS upper (Z-axis, entering +Z top face of +X ears)
//             + 2 × M3×10 SHCS lower (Z-axis, entering +Z top face of −Y ears)
//             = 4 total bolts.
//               2 × M3×5 brass inserts upper + 2 × M3×5 brass inserts lower = 4 inserts.
//               NO steel, NO zinc plating — mag-hygiene.
//
// rev 1: conformed to project skeleton; M3 × 16 insert pockets on ±Y
//        faces of lower collar.
// rev 2: Minkowski-hull body replacing three-block geometry.  Pinch bolts
//        to outer faces; OFFSET_UPPER_X = −10 mm.
// rev 3: Four protruding lug bosses (2 per bore) at ±15 mm; entire clamp
//        shifted −10 mm X; organic weight-reduction pockets.
// rev 4: Replace rev 3 Minkowski-hull design with T-clamp architecture
//        (body_pos / body_neg pattern).  3.0 mm walls, 32 mm grip,
//        M3×16 threaded insert ears (bottom −Z, ring +Z).  −10 mm X-shift.
//        Slits toward −Y (lower) and +X (upper).  Weight reduction pockets
//        in web and collar faces.
// rev 5: Shift upper collar to +15 mm offset. Remove ear bosses and
//        branding. Add side-clamp block with two Z-axis M3×20 bolts and
//        M3×8 inserts. Add lower pinch bolt through −Y slit.
//        Bore positions: lower [−10, 0, 0], upper [+5, 0, 38.1].
// rev 6: Add symmetric side-clamp blocks on ±Y faces of lower collar,
//        each with two Z-axis M3×10 bolts at X = ±8 mm and M3×5 inserts.
//        Remove single lower pinch bolt (superseded by lower side blocks).
//        Update all inserts to M3×5 (5.5 mm pocket).  All bolts M3×10.
//        rev 6 (geometry simplification): Remove lower −Y side-clamp block;
//        lower collar now has +Y block only.  Total bolts 4 (down from 8).
//        rev 6 (corrected): Undo above simplification — restore −Y block,
//        remove +Y block.  Lower collar now has −Y block only (correct side).
//        Total bolts: 2 upper + 2 lower = 4 M3×10.
//        rev 6 (fillet): Add Section 5a transition hull in body_pos() to fill
//        wedge-shaped void between −Y block flat inner face (Y = −13.3 mm) and
//        curved lower collar outer surface.  Hull of arc-slice + CORNER_R pad.
//        rev 6 (counterbore): Add 6.0 mm dia x 2.5 mm deep counterbores on top
//        (+Z) face of -Y side-clamp block at X = +/-8 mm, Y = -18.3 mm, so
//        M3x10 SHCS bolt heads seat flush and can be driven from above.
//        rev 6 (stepped-through-hole): Fix −Y block bolt holes. Replace the
//        previous three-cylinder approach (blind insert pocket + clearance hole
//        + separate counterbore, leaving 1.75 mm of uncut material between
//        pocket top and counterbore bottom) with a proper two-cylinder stepped
//        through-hole: 6.5 mm dia × 2.5 mm deep counterbore from top face;
//        4.8 mm dia (insert OD) full through-hole from block bottom to top.
//        Insert seats in counterbore; bolt passes cleanly all the way through.
//        LOWER_CB_D updated 6.0 → 6.5 mm to match revised counterbore spec.
//        rev 6 (organic end face): Replace Y-axis cylinder hull in Section 5
//        with an 8-sphere-corner hull (LOWER_END_FACE_R = 3.5 mm) so all four
//        edges of the −Y end face — and every block corner — are organically
//        rounded instead of sharp.  CORNER_R still governs the long ±X/±Z
//        edges; END_FACE_R governs the end-face profile.
//        rev 6 (upper block stepped holes + end face): Mirror lower block
//        improvements onto upper block.  Bolt holes in upper block changed
//        from blind insert pocket + clearance hole to proper stepped through-
//        holes: 6.5 mm dia × 2.5 mm counterbore from top face; 4.8 mm dia
//        through-hole full block height.  +X end face of upper block changed
//        from 4-cylinder hull to 8-sphere hull (UPPER_END_FACE_R = 3.5 mm)
//        for organic rounding matching lower block aesthetic.
//        rev 6 (upper fillet): Add Section 4a transition hull in body_pos()
//        to fill wedge-shaped void between +X block flat inner face
//        (X = 28.3 mm, SIDE_BLOCK_X0) and curved upper collar outer surface.
//        Hull of arc-slice (intersection of upper collar cylinder with +X
//        half / block Y-Z footprint) + CORNER_R flat pad at X = SIDE_BLOCK_X0.
//        Mirrors Section 5a approach for lower -Y block.
//        rev 6 (upper ±Z side-clamp blocks): Replace ±Z face through-hole
//        bolts with two integrated side-clamp blocks on ±Z faces of upper
//        collar, mirroring the lower −Y block design.  +Z block protrudes
//        10 mm upward from Z = 51.4 mm; −Z block protrudes 10 mm downward
//        from Z = 24.8 mm.  Each block: 26 mm wide (X), 22 mm tall (Y),
//        8-sphere-hull organic rounding (END_FACE_R = 3.5 mm), transition
//        fillet merging to collar body, two X-axis M3×10 SHCS at Y = ±8 mm
//        with stepped through-holes (6.5 mm counterbore × 2.5 mm + 4.8 mm
//        through in Y).  Removes UCZ bolt section; total remains 8 bolts /
//        8 inserts.  Grand total: 8 × M3×10 SHCS + 8 × M3×5 brass inserts.
//        rev 6 (remove +Z block, reposition −Z block): Remove +Z side-clamp
//        block (Sections 6 and 6a) entirely.  Reposition −Z block upward so
//        bolt centreline sits at slit centre (Z ≈ 26 mm, the aperture plane)
//        rather than below the collar.  Block now spans Z = 15 to 37 mm
//        (centre = OFFSET_Z − UPPER_OUTER/2 + UPPER_SLIT_W/2 ≈ 26.05 mm).
//        Total bolts: 6 (down from 8); total inserts: 6.
//        rev 6 (−Z block aperture slit): Add Y-direction pinch-gap through the
//        −Z block centre — 2.5 mm wide in Y (UPPER_SLIT_W), full block width in X
//        (LCZ_BLOCK_X0 to X0+LCZ_BLOCK_W), full block height in Z.  Orthogonal
//        to the existing Z-slit continuation; allows the two block halves to
//        compress and pinch the tube when Y-axis bolts are tightened.
//        rev 6 (+X block corner trim): Add 2 mm tall trim cube in body_neg()
//        removing the lower-front corner protrusions at the base of the +X
//        side-clamp block (Z = SIDE_CLAMP_Z0 − 2 to SIDE_CLAMP_Z0, full Y
//        and X extent).  Eliminates overhang artefacts without affecting bolt
//        holes, slits, or transition fillets.
//        rev 6 (corrected aperture placement): Remove Y-direction aperture slit
//        from −Z block (it was misplaced — the −Z block clamps via Y-axis bolts
//        at the existing Z-slit continuation, not via an internal gap of its own).
//        Add horizontal aperture slit to lower collar instead: 2.5 × 2.5 mm
//        square, running the full LOWER_GRIP (32 mm) in X, centred at Y = 0 and
//        Z = 0 (bore centreline).  This is the actual pinch gap that lets the
//        lower collar flex and clamp around the tube when the −Y block bolts are
//        tightened.  −Z block remains solid except for its Z-slit continuation
//        and Y-axis bolt holes.
//
// PRINT  Orient flat on the −Y face of the lower collar (ear lobe tips down).
//        5 mm brim.  Supports inside both tube bores.  Upper collar +X ears
//        print as horizontal overhangs — light supports under lobe tips may help.
//        PETG 235/80, 0.24 mm layers, 3 perimeters, 30% gyroid.
//
// COORDS  +X drone right, +Y drone forward, +Z up.
//         Z = 0 is the lower tube centreline.
//         Upper tube centreline at X = OFFSET_UPPER_X, Z = OFFSET_Z.
//         Post-shift bore centres in drone frame:
//           lower = [OFFSET_LOWER_X, 0, 0]          = [−10, 0, 0]
//           upper = [OFFSET_LOWER_X + OFFSET_UPPER_X, 0, OFFSET_Z]
//                 = [+5, 0, 38.1]
//
//        rev 6 (counterbore shoulder): All counterbore diameters increased from
//        6.5 mm to 8.0 mm.  Previous 6.5/4.8 ratio gave only 0.85 mm shoulder
//        (insufficient for insert torque retention); 8.0/4.8 gives 1.6 mm — adequate.
//        Affects SIDE_CB_D, LOWER_CB_D, LCZ_CB_D.
//        rev 6 (raised +X block): SIDE_CLAMP_Z0 changed from
//        OFFSET_Z − UPPER_OUTER/2 − 5 (= 19.8 mm) to OFFSET_Z − UPPER_OUTER/2
//        (= 24.8 mm), eliminating the 5 mm unsupported overhang below the upper
//        collar underside.  Block now spans Z = 24.8 to 46.8 mm.
//        rev 6 (branding): Added "AuPt Industries" engraving on +Y face of lower
//        collar, 1.1 mm deep, cap height 6.5 mm, mirrored X so text reads correctly
//        from drone +Y direction.  Per CLAUDE.md mandatory branding requirement.
//
// rev 7: Fix lower collar aperture slit — Y extent changed from LOWER_SLIT_W
//        (2.5 mm, only cut a narrow tunnel) to LOWER_OUTER + 2*e (26.6 mm),
//        spanning the full collar width from −Y outer face to +Y outer face.
//        Slit now cuts a 32 mm (X) × 26.6 mm (Y) × 2.5 mm (Z) slot completely
//        through the lower collar, allowing the two halves to flex and clamp.
// rev 8: Fix lower collar aperture slit Z extent — was LOWER_SLIT_W (2.5 mm),
//        leaving solid material at top and bottom of the bore.  Changed to
//        LOWER_OUTER + 2*e (26.6 mm) re-centred at Z = 0, so the slit cuts a
//        full 32 mm (X) × 26.6 mm (Y) × 26.6 mm (Z) aperture through the collar
//        in both Y and Z, completely splitting it into two flexing halves.
// rev 9: Fix lower collar aperture Y extent — was LOWER_OUTER + 2*e (26.6 mm),
//        cutting all the way through to the +Y face (wrong).  Changed to
//        LOWER_OUTER / 2 + e (~13.3 mm), so aperture runs from the −Y outer face
//        to the bore centreline (Y = 0) only.  +Y side of collar remains solid.
//        Aperture is now 32 mm (X) × ~13.3 mm (Y) × 26.6 mm (Z).
// rev 10: Fix lower collar aperture Z extent — was ±(LOWER_OUTER/2 + e) = ±13.3 mm,
//         which only spanned the collar height and left the −Y block Z extents
//         (LOWER_BLOCK_Z0/Z1 = ±11 mm) without a full-depth cut.  Extended to
//         ±(LOWER_OUTER/2 + LOWER_SIDE_CLAMP_D + e) = ±23.3 mm, encompassing both
//         the collar and the full protruding −Y block depth.  Aperture is now
//         32 mm (X) × ~13.3 mm (Y) × ~46.6 mm (Z).
// rev 11: Cap lower collar aperture Z extent to block height only — previous
//         ±23.3 mm span (collar radius + LOWER_SIDE_CLAMP_D) created a large void
//         cutting far beyond the block into surrounding geometry.  Changed to
//         ±(LOWER_SIDE_CLAMP_H / 2 + e) = ±11 mm, matching the block Z extents
//         (LOWER_BLOCK_Z0/Z1 = ±11 mm) exactly.  Aperture is now a clean
//         32 mm (X) × ~13.3 mm (Y) × 22 mm (Z) slot — no void beyond block height.
// rev 12: Fix lower collar aperture Y extent — was LOWER_OUTER/2 + e (≈ 13.31 mm),
//         cutting all the way from the −Y outer face to the bore centreline (Y = 0).
//         That span passes through the bore itself and removes all wall material on
//         the −Y side, so there is nothing for the bolts to pinch.  Changed Y extent
//         to LOWER_OUTER/2 − (LOWER_BORE/2 − 0.5) + e ≈ 3.5 mm, which opens the
//         aperture from the −Y outer face (−13.3 mm) inward only to just past the
//         bore wall surface (−LOWER_BORE/2 + 0.5 = −9.8 mm).  The 0.5 mm overcut
//         ensures the slit fully breaches the wall.  Result: a ~3.5 mm deep pinch
//         gap that runs from the outer face to the bore edge, leaving the +Y side
//         and the interior bore intact.  The two collar halves now flex and clamp.
// rev 13: Extend lower collar aperture Y extent from ~3.5 mm back to
//         LOWER_OUTER/2 + e (≈ 13.31 mm) — the full depth from −Y outer face to
//         bore centre (Y = 0).  Rev 12's shallow gap (outer face to bore wall only)
//         leaves too much material for the −Y block bolts to flex; a full half-depth
//         split is needed for the clamp to pinch effectively.  The +Y half of the
//         collar (Y = 0 to +13.3 mm) remains solid and intact.  Aperture is now
//         32 mm (X) × 13.3 mm (Y) × 22 mm (Z).
// rev 14: Replace lower collar −Y side-clamp block with True T-clamp ear design
//         matching brace_arm_t_clamp_AI.scad.  Delete large aperture void
//         (32 × 13.3 × 22 mm) and all associated block geometry (Sections 5, 5a).
//         Add two ear lobe pairs at X = ±BOT_EAR_BOLT_X (= ±8 mm) protruding −Y;
//         each ear split into +Z and −Z lobes by the 2.5 mm Z-slit.  Y-axis bolt
//         (one per ear, at Z = 0) compresses both lobes, closing the slit and
//         gripping the tube.  Slit Y extent extended through the ears.
//         Lower bolt count unchanged: 2 × M3×10 SHCS + 2 × M3×5 brass inserts.
// rev 15: Replace upper collar +X side-clamp block and −Z side-clamp block with
//         True T-clamp ear design, adapted for Y-axis tube.  Delete Sections 4,
//         4a, 7, 7a (positive geometry) and all associated subtractions in
//         body_neg.  Add two ear pairs at Y = ±TOP_EAR_BOLT_Y (= ±8 mm) each
//         protruding ±X from the collar; each ear split into +Z and −Z lobes by
//         the 2.5 mm Z-slit (at Z = OFFSET_Z ± 1.25 mm).  X-axis bolt
//         (one per ear pair, at Y = ±8 mm, Z = OFFSET_Z) compresses the ±Z lobes,
//         closing the Z slit and gripping the Y-axis tube.  Assembly aperture
//         added from −X face inward (~13.3 mm, 22 mm tall, full Y grip) to allow
//         side-loading of the upper tube.  Total upper bolts: 2.  Grand total:
//         4 × M3×10 SHCS + 4 × M3×5 brass inserts.
//         rev 15 (corrected orientation): Rotated upper ear pair 90° around Y
//         relative to the original rev 15 draft.  Ears now protrude ±X instead
//         of ±Z.  Slit now in Z (not X).  Bolt axis changed from Z to X.
//         Assembly aperture added (−X face, 13.3 mm deep, 22 mm tall, 32 mm Y).
//         rev 15 (asymmetric upper collar): Replace symmetric ±X ear design with
//         asymmetric layout.  −X side: solid cylindrical extension (UPPER_SOLID_X_EXT
//         = 18 mm) — no slit, no bolt holes, clean aerodynamic outer surface.
//         +X side: two ear lobes (at Y = ±8 mm) only, split into +Z/−Z by Z-slit.
//         Clamping bolt enters from +X outer face; M3×5 insert seats in ear at
//         collar face depth.  Tube loads axially along Y (no aperture needed).
//         Removed assembly aperture.  TOP_EAR_X_EXT updated 11 → 18 mm to balance
//         the solid −X extension visually (later reduced to 12 mm, see below).
//         Grand total: 4 bolts, 4 inserts.
//         rev 15 (narrower upper ears): TOP_EAR_W 18 → 10 mm (reversed in rev 16).
//         rev 15 (compact upper ear X-protrusion): TOP_EAR_X_EXT 18 → 12 mm.
//         Upper +X ear lobes now protrude 6 mm less in the +X direction.
//         TOP_EAR_XHI_OUTER drops from 46.3 mm to 40.3 mm.  UPPER_SOLID_X_EXT
//         remains 18 mm (no longer equal to TOP_EAR_X_EXT — asymmetric by design).
//
// rev 16: Removed upper collar solid −X extension (Section 4b).
//         Upper collar is now bore collar body + +X clamping ears only.
//         Deleted UPPER_SOLID_X_EXT parameter, UPPER_SOLID_X_END derived value,
//         and Section 4b geometry block from body_pos().  Lighter, no useless
//         solid protrusion opposite the functional clamping side.
//         rev 16 (wide upper ears): TOP_EAR_W 10 → 18 mm.  Upper ears now
//         match lower ear style (BOT_EAR_Y = 18 mm protrusion, "green" profile).
//         Bolt centres unchanged at Y = ±8 mm; each ear now spans ±9 mm in Y
//         from its centre (was ±5 mm, the narrow "red" profile from rev 15).
//         rev 16 (perpendicular Z-axis bore holes): Replace all parallel bolt
//         holes with Z-axis stepped holes entering from +Z top face on both
//         ear sets.  Lower ears: Z-axis holes at X = ±8 mm, Y = −18.3 mm;
//         counterbore 8.0 mm × 2.5 mm deep from +Z face; 4.8 mm through-hole
//         full ear height (22 mm, Z = −13.3 to +13.3 mm).  Upper ears: Z-axis
//         holes at Y = ±8 mm, X = OFFSET_UPPER_X (15 mm); counterbore 8.0 mm
//         × 2.5 mm deep from +Z top of ear (Z = TOP_LOBE_ZHI = 51.4 mm);
//         4.8 mm through-hole full ear height (~26.6 mm, Z = TOP_LOBE_ZLO to
//         TOP_LOBE_ZHI).  Bolts enter from +Z, tighten vertically to close
//         the pinch slits.  All bolts M3×10 SHCS brass, M3×5 inserts brass —
//         NO STEEL, NO ZINC per magnetic hygiene.
//
// rev 17: Reorient bore holes back to Z-axis (perpendicular to slit), entering
//         from +Z top face as shown by green dots in reference images #49-50.
//         Reverts the tip-face (Y-axis lower / X-axis upper) approach of the
//         previous rev 17 draft; reinstates the Z-axis geometry from rev 16 but
//         positioned at the actual ear centres of the current (wider ear) geometry.
//
//         Lower ears: one Z-axis hole per ear, entering from +Z top face at
//           Z = BOT_LOBE_Z_HI (= +13.3 mm).  Position: X = ±BOT_EAR_BOLT_X
//           (= ±13 mm), Y = −(BOT_EAR_Y_INNER + BOT_EAR_Y/2) (= −22.3 mm,
//           mid-length of ear protrusion).  Counterbore 8.0 mm × 2.5 mm from +Z
//           face downward; 4.8 mm through-hole full ear Z-height (26.6 mm).
//           Insert seats in lower end of through-hole (pressed from −Z face).
//
//         Upper ears: one Z-axis hole per ear, entering from +Z top face at
//           Z = TOP_LOBE_ZHI (= 51.4 mm).  Position: Y = ±TOP_EAR_BOLT_Y
//           (= ±9 mm at rev 17; updated to ±13 mm in rev 19), X = (TOP_EAR_XHI_INNER
//           + TOP_EAR_XHI_OUTER) / 2 (= 34.3 mm, mid-length of ear protrusion).
//           Counterbore 8.0 mm × 2.5 mm from +Z face downward; 4.8 mm through-hole
//           full ear Z-height (26.6 mm).  Insert seats in lower end (pressed from −Z face).
//
//         Both sets use standard Z-axis cylinders (no rotate needed).
//         All hardware unchanged: M3×10 brass SHCS + M3×5 brass inserts, NO STEEL.
//
//         rev 17 (smooth lower ears): Apply same organic 8-sphere-corner hull
//         geometry to lower ears as upper ears.  Replace flat rrect() tip pads
//         in Section 5 with two cylinders at ±Z lobe extents (inset BOT_END_FACE_R
//         = 3.5 mm), axis along X, centered — hull over these creates smooth rounded
//         end faces on the −Y tip and all four Z/X corners of each lobe, matching
//         the green-circle profile visible on the upper ears.  BOT_END_FACE_R = 3.5
//         added to [Lower T-clamp ears] parameter block.
//
// rev 18: BOT_EAR_W 12 → 18 mm — lower ears now match upper ear width (TOP_EAR_W).
//         More material around bore holes; proportions unified across both clamp sides.
// rev 19: TOP_EAR_BOLT_Y 9 → 13 mm — upper ear bore hole spacing now matches lower
//         ear spacing (BOT_EAR_BOLT_X = ±13 mm).  Moves holes further apart for
//         better material distribution around counterbores (matched green-circle spacing).
//
// rev 20: LOWER_GRIP and UPPER_GRIP increased 32 → 45 mm for increased tube engagement.
// rev 21: LOWER_GRIP and UPPER_GRIP increased 45 → 55 mm for maximum tube engagement.
// rev 22: Small radius fillets (4.0 mm) to smooth web-to-collar sharp edges.
//         Full 360° torus fillet (rotate_extrude of circle(r=FILLET_R)) at each
//         of four web/collar junctions: lower collar ±X sides and upper collar ±Y sides.
//         New Section 3a in body_pos().  New [Fillets] Customizer block.
//         FILLET_R increased 2.5 → 4.0 mm to cover remaining jagged serrated gaps
//         visible in image #63.
// rev 23: Removed Section 3b edge filler (arc-slice + Y-axis rod hull at upper collar
//         −X/top corner) — unsuccessful approach, deleted cleanly.  EDGE_FILL_R param
//         removed.  All other geometry identical to rev 22.
// rev 24: Added two solid filler blocks to close upper collar-to-web void areas
//         (left and right).  Section 3c in body_pos(): two hull() blocks, one on each
//         ±X side of the upper collar, filling the open triangular voids visible at
//         the bottom-left and bottom-right of the upper collar where it meets the web
//         (image #74, red circles).  Each block spans Z = TOP_LOBE_ZLO to
//         VOID_FILL_ZHI and is ~VOID_FILL_W mm wide in Y.
//         rev 24 (adjusted): Added bottom-surface bridging filler (Section 3d) to close
//         web-to-collar-underside gap.  A single hull() spans the full Y extent of the
//         upper collar underside (Z = TOP_LOBE_ZLO) down to the web upper anchor,
//         filling the jagged void on the underside of the upper collar shown in red
//         in images #76-77.
// rev 25: Enlarged Section 3 web hull cylinders to eliminate void gaps at web-to-collar junction.
// rev 26: (no change — rev 25 was the last committed revision before this session)
// rev 27: Added upper_side_gap_filler() helper module to fill side gaps between upper collar
//         and central web on both left/right sides (image #84 red circles).
// AuPt Industries LLC - rev 27 - 2026-06-15
// =====================================================================


/* [Output] */
PART = "main";                  // "main" | "preview"


/* [Tube geometry — 20 mm OD 3K CF, locked] */
TUBE_OD      = 20;              // confirmed 20 mm OD, not 22 mm (see CLAUDE.md)
TUBE_CLR     = 0.6;             // diametric clearance for printed bore


/* [Collar geometry] */
LOWER_WALL   = 3.0;             // radial wall around lower bore
UPPER_WALL   = 3.0;             // radial wall around upper bore
LOWER_GRIP   = 55;              // lower collar length along X (rev 21: was 45 mm; rev 20: was 32 mm)
UPPER_GRIP   = 55;              // upper collar length along Y (rev 21: was 45 mm; rev 20: was 32 mm)


/* [Offset] */
// Vertical offset between bore centrelines: 1.5 in = 38.1 mm.
OFFSET_Z        = 38.1;
// X-shift of upper collar relative to lower collar (+15 mm = right).
OFFSET_UPPER_X  = 15.0;        // rev 5: was −10 mm
// X-shift of entire clamp in drone frame, applied at translate() below.
OFFSET_LOWER_X  = -10.0;


/* [Rounding] */
CORNER_R     = 2.0;             // hull-corner radius on collar cylinders and clamp blocks


/* [Fillets] */
// Radius of the torus fillet that smooths the sharp ledge where the
// diagonal web hull transitions into each collar cylinder (rev 22).
// Full 360° minor-circle torus at each junction: 4 fillets total.
// Increased to 4.0 mm (was 2.5 mm) to fully cover jagged serrated gaps at
// web/collar junction (image #63).  4.0 mm is still well clear of the 10.3 mm
// bore radius, so no inner wall material is removed beyond what body_neg() cuts.
FILLET_R     = 4.0;            // web-to-collar transition fillet radius (mm)


/* [Web hull — rev 25] */
// Diameter of the anchor cylinders used in the Section 3 hull that forms the
// diagonal web between lower and upper collars.  Increasing beyond LOWER_OUTER
// (26.6 mm) widens the hull ramps so they completely fill the diagonal space
// and eliminate the void at the web-to-upper-collar junction (image #79).
// 32 mm chosen: wide enough to close the void, still clear of bore walls.
// Does NOT affect LOWER_BORE, UPPER_BORE, or any slit geometry.
WEB_HULL_D = 32.0;             // anchor cylinder dia for Section 3 hull (mm); rev 25: was LOWER/UPPER_OUTER (26.6 mm)


/* [Upper collar void fillers — rev 24] */
// Two solid hull() blocks fill the open triangular voids at the +-X sides of
// the upper collar where the collar bottom edge meets the web surface
// (image #74 red circles, left = -X side, right = +X side).
// Each block: hull of the collar cylinder arc-slice at the void corner +
// a flat rectangular pad sitting on the web surface below.
// Z range: TOP_LOBE_ZLO (24.8 mm) up to VOID_FILL_ZHI.
// Y width: VOID_FILL_W mm, centred at Y = 0.
// X depth: from collar +-X face inward VOID_FILL_X_DEPTH mm.
VOID_FILL_ZHI    = 32.0;       // top of filler block (mm); mid-way up collar so block
                                //   does not swamp the ear geometry above
VOID_FILL_W      = 6.0;        // Y width of each filler block (mm); ~6 mm covers the
                                //   visible void opening without reaching ear bolt zones
VOID_FILL_X_DEPTH = 5.0;       // how far the flat pad extends inward from the collar +-X face (mm)

// Upper side gap fillers (rev 27) — close the ±X lateral gaps between upper collar
// wall and the central web body (image #84, red circles).
// Pad A: small cylinder sitting on the collar outer wall at the ±X equator.
// Pad B: small cylinder sitting on the web body, offset inward in X and lower in Z.
// A hull() of Pad A + Pad B creates a smooth solid gusset.
// Z for Pad A chosen mid-way between TOP_LOBE_ZLO (24.8) and the slit (36.85):
//   ~30 mm — well clear of both the collar underside void fillers and the pinch slit.
SIDE_GAP_PAD_R   = 4.0;        // radius of each filler pad cylinder (mm); 4 mm fills gap cleanly
SIDE_GAP_PAD_H   = 2.0;        // height (Y depth) of each filler pad cylinder (mm)
SIDE_GAP_A_Z     = 30.0;       // Z centre of Pad A on collar outer wall (mm);
                                //   below slit (36.85) and above Section 3c fillers
SIDE_GAP_B_Z     = 26.5;       // Z centre of Pad B on web body (mm); near TOP_LOBE_ZLO + 1.7
SIDE_GAP_B_X_IN  = 4.0;        // how far Pad B is inset from the collar ±X face toward bore centre (mm)


/* [Slits — 2.5 mm pinch gap, M3 brass / aluminium SHCS — NO STEEL] */
LOWER_SLIT_W = 2.5;            // lower slit, 2.5 mm wide in Z, centred at Z=0, opens −Y
UPPER_SLIT_W = 2.5;            // upper slit, 2.5 mm wide in Z, centred at OFFSET_Z — rev 15 corrected


/* [Upper T-clamp ears — M3×10 brass SHCS, M3×5 inserts — NO STEEL, NO ZINC] */
// Two ear lobes at Y = ±TOP_EAR_BOLT_Y, protruding +X from the collar +X face.
// Each ear is split into +Z and −Z lobes by the 2.5 mm Z-slit at OFFSET_Z ± 1.25 mm.
// rev 17: One Z-axis bolt per ear enters from the +Z top face (Z = TOP_LOBE_ZHI
//   = 51.4 mm) at Y = ±TOP_EAR_BOLT_Y, X = mid-ear protrusion (~34.3 mm).
//   Counterbore 8.0 mm × 2.5 mm from +Z face downward; 4.8 mm through-hole
//   full ear Z-height (26.6 mm).  Tightening pulls +Z and −Z lobes together,
//   closing the Z-slit and gripping the Y-axis tube.
//   −X side: plain collar face, no extension (rev 16).
// Tube loads axially along Y — no aperture needed.
TOP_EAR_BOLT_Y  = 13;          // ±Y from bore centre; ear lobe centre Y (mm) — rev 19: 9→13 mm, matches BOT_EAR_BOLT_X
TOP_EAR_W       = 18;          // ear width in Y, centred at ±TOP_EAR_BOLT_Y (mm)
                                //   rev 16 (wide): 10→18 mm — matches lower ear "green" profile
TOP_EAR_X_EXT   = 12;          // ear protrusion in +X beyond collar outer face (mm); 18→12 rev 15 (compact ear)
TOP_EAR_R       = 2.0;         // corner radius on ear cross-section hull
UPPER_BOLT_D    = 4.8;         // Z-axis through-hole diameter (M3×5 insert OD)
UPPER_CB_D      = 8.0;         // counterbore dia on +Z top ear face; 8.0/4.8 = 1.6 mm shoulder
UPPER_CB_DEPTH  = 2.5;         // counterbore depth from +Z top ear face downward (bolt head seats here)

/* [Lower T-clamp ears — M3×10 brass SHCS, M3×5 inserts — NO STEEL, NO ZINC] */
// Two ear lobe pairs protrude −Y, centred at X = ±BOT_EAR_BOLT_X.
// Each ear is split into +Z and −Z lobes by the 2.5 mm pinch slit.
// rev 17: One Z-axis bolt per ear enters from the +Z top face
//   (Z = BOT_LOBE_Z_HI = +13.3 mm) at X = ±BOT_EAR_BOLT_X (= ±13 mm),
//   Y = mid-ear protrusion = −(BOT_EAR_Y_INNER + BOT_EAR_Y/2) = −22.3 mm.
//   Counterbore 8.0 mm × 2.5 mm from +Z face downward; 4.8 mm through-hole
//   full ear Z-height (26.6 mm).  Bolt compresses the ±Z lobes via the slit.
BOT_EAR_BOLT_X  = 13;          // ±X centre of ear lobe pair (mm)
BOT_EAR_W       = 18;           // ear width in X, centred at ±BOT_EAR_BOLT_X; 12→18 rev 18 (matches TOP_EAR_W)
BOT_EAR_Y       = 18;           // ear protrusion in −Y from collar outer face (−13.3 mm outward)
                                //   ear outer face at Y = −(LOWER_OUTER/2 + BOT_EAR_Y) = −31.3 mm
// Lobe Z extents (each lobe is one side of the slit):
//   +Z lobe: Z = +LOWER_SLIT_HALF (+1.25) to +LOWER_OUTER/2 (+13.3 mm) → 12.05 mm tall
//   −Z lobe: Z = −LOWER_OUTER/2 (−13.3 mm) to −LOWER_SLIT_HALF (−1.25)  → 12.05 mm tall
BOT_EAR_R       = 2.0;          // corner radius on ear cross-section hull (long ±X/±Z edges)
BOT_END_FACE_R  = 3.5;         // radius of cylinder pair at −Y tip: rounds end face + Z corners
                                //   lobe height 12.05 mm → inset 3.5 mm leaves 5.05 mm hull span, OK
                                //   BOT_EAR_W 18 mm → cylinder h = 18 − 2×3.5 = 11 mm centred in X
LOWER_BOLT_D    = 4.8;          // Z-axis through-hole diameter (M3×5 insert OD)
LOWER_CB_D      = 8.0;          // counterbore dia on +Z top ear face; 8.0/4.8 = 1.6 mm shoulder — adequate
LOWER_CB_DEPTH  = 2.5;          // counterbore depth from +Z top ear face downward


/* [Weight reduction] */
WEB_POCKET_D  = 8;              // diagonal web lightening channel diameter
FACE_POCKET_W = 10;             // collar face pocket width (X for lower, Y for upper)
FACE_POCKET_L = 26;             // collar face pocket length (Y for lower, X for upper)
FACE_POCKET_D = 3;              // collar face pocket depth


/* [Preview] */
SHOW_REF_TUBES = true;          // ghost tubes for fit-check; false before STL export
REF_TUBE_LEN   = 100;


/* [Rendering] */
$fn = 96;
e   = 0.01;


// =====================================================================
// DERIVED VALUES
// =====================================================================
LOWER_BORE  = TUBE_OD + TUBE_CLR;          // 20.6 mm
UPPER_BORE  = TUBE_OD + TUBE_CLR;          // 20.6 mm
LOWER_OUTER = LOWER_BORE + 2 * LOWER_WALL; // 26.6 mm  → half = 13.3 mm
UPPER_OUTER = UPPER_BORE + 2 * UPPER_WALL; // 26.6 mm

// Lower T-clamp ear derived geometry
LOWER_SLIT_HALF   = LOWER_SLIT_W / 2;          // 1.25 mm — half the pinch slit width
// Ear Y extents (−Y direction from collar outer face)
BOT_EAR_Y_INNER   = LOWER_OUTER / 2;           // 13.3 mm — ear root (flush with collar OD)
BOT_EAR_Y_OUTER   = LOWER_OUTER / 2 + BOT_EAR_Y; // 31.3 mm — ear tip (bolt face)
// Lobe Z extents — each lobe sits above or below the 2.5 mm slit
BOT_LOBE_Z_HI     = LOWER_OUTER / 2;           // +13.3 mm — top of +Z lobe
BOT_LOBE_Z_LO     = -LOWER_OUTER / 2;          // −13.3 mm — bottom of −Z lobe

// Upper T-clamp ear derived geometry (rev 15 asymmetric: ears protrude +X only)
UPPER_SLIT_HALF   = UPPER_SLIT_W / 2;              // 1.25 mm — half the Z-slit width
// Ear X extents from bore centre at OFFSET_UPPER_X (collar centred there)
TOP_EAR_X_INNER   = UPPER_OUTER / 2;               // 13.3 mm — ear root at +X collar face
TOP_EAR_X_OUTER   = UPPER_OUTER / 2 + TOP_EAR_X_EXT; // 25.3 mm — ear tip (+X bolt face)
// Absolute X positions of +X ear root and tip
TOP_EAR_XHI_INNER = OFFSET_UPPER_X + TOP_EAR_X_INNER; // = 28.3 mm — +X collar face
TOP_EAR_XHI_OUTER = OFFSET_UPPER_X + TOP_EAR_X_OUTER; // = 40.3 mm — +X ear tip (bolt head)
// −X collar face; no −X ear, no −X solid extension (rev 16: removed)
TOP_EAR_XLO_INNER = OFFSET_UPPER_X - TOP_EAR_X_INNER; // =  1.7 mm — −X collar face
// Z-lobe extents centred at OFFSET_Z; slit is 2.5 mm wide in Z
TOP_LOBE_ZHI      = OFFSET_Z + UPPER_OUTER / 2;    // = 51.4 mm — top of +Z lobe
TOP_LOBE_ZLO      = OFFSET_Z - UPPER_OUTER / 2;    // = 24.8 mm — bottom of −Z lobe
// Y footprint of each ear (centred at ±TOP_EAR_BOLT_Y)
TOP_EAR_Y_LO      = -TOP_EAR_W / 2;               // −9.0 mm relative to ear Y centre (rev 16: 18 mm wide, matches lower ear style)
TOP_EAR_Y_HI      =  TOP_EAR_W / 2;               // +9.0 mm relative to ear Y centre (rev 16: 18 mm wide, matches lower ear style)

// Web pocket: diagonal axis runs from lower bore centre toward upper bore centre.
WEB_START = [0, 0, LOWER_BORE / 2 + 3];
WEB_END   = [OFFSET_UPPER_X, 0, OFFSET_Z - UPPER_BORE / 2 - 3];


// =====================================================================
// HELPERS
// =====================================================================
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

// rounded_block(w, d, h, r): box with CORNER_R rounding on all four
// vertical (Z-axis) edges.  Origin at corner [0, 0, 0].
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
// body on one ±X side (image #84, red circles).
//
// side =  1 → right (+X) side; Pad A sits on the +X collar face at X = TOP_EAR_XHI_INNER,
//              Pad B sits SIDE_GAP_B_X_IN mm inward toward bore centre.
// side = −1 → left  (−X) side; Pad A sits on the −X collar face at X = TOP_EAR_XLO_INNER,
//              Pad B sits SIDE_GAP_B_X_IN mm inward toward bore centre.
//
// Both pads are small cylinders (r = SIDE_GAP_PAD_R, h = SIDE_GAP_PAD_H) with their
// axes along Y (centred at Y = 0).  A hull() of the two pads forms a smooth solid
// gusset that fills the visible gap.
//
// Constraints met:
//   • Pad A is on the collar outer wall surface — never inside the bore
//     (bore radius = UPPER_BORE/2 = 10.3 mm; Pad A is at collar OD face ≥ 13.3 mm from centre).
//   • SIDE_GAP_A_Z (30.0 mm) is below the Z-slit lower edge (OFFSET_Z − UPPER_SLIT_HALF
//     = 36.85 mm) — slit is untouched; body_neg() would remove any accidental overlap.
//   • Pad Y extent (SIDE_GAP_PAD_H = 2 mm, centred at Y = 0) does not reach bolt positions
//     at Y = ±TOP_EAR_BOLT_Y (= ±13 mm).
//   • body_neg() bore subtraction removes any material that accidentally overlaps the bore.
module upper_side_gap_filler(side = 1) {
    // Derived X positions of the collar face on the requested side (world coords)
    pad_a_x = (side > 0)
        ? TOP_EAR_XHI_INNER                       // +X collar face = 28.3 mm
        : TOP_EAR_XLO_INNER;                      // −X collar face =  1.7 mm
    pad_b_x = (side > 0)
        ? TOP_EAR_XHI_INNER - SIDE_GAP_B_X_IN    // inset from +X face toward bore
        : TOP_EAR_XLO_INNER + SIDE_GAP_B_X_IN;   // inset from −X face toward bore

    hull() {
        // Pad A — on the collar outer wall at the ±X equator, mid-collar Z
        translate([pad_a_x, 0, SIDE_GAP_A_Z])
            rotate([90, 0, 0])
                cylinder(r = SIDE_GAP_PAD_R,
                         h = SIDE_GAP_PAD_H,
                         center = true);

        // Pad B — on the web body, inset inward and slightly lower
        translate([pad_b_x, 0, SIDE_GAP_B_Z])
            rotate([90, 0, 0])
                cylinder(r = SIDE_GAP_PAD_R,
                         h = SIDE_GAP_PAD_H,
                         center = true);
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
    // Lower anchor: slab tangent to lower collar, diameter WEB_HULL_D.
    // Upper anchor: slab at upper collar centre, diameter WEB_HULL_D.
    // rev 25: Both anchor cylinders enlarged from LOWER/UPPER_OUTER (26.6 mm)
    // to WEB_HULL_D (32 mm) so the convex hull ramps are wide enough to fully
    // span the diagonal and close the void at the web-to-upper-collar junction.
    // Bore diameters and slit geometry are unaffected — only the outer hull shape
    // is widened.  body_neg() removes any overlap with the bore as before.
    hull() {
        // Lower anchor: X-axis slab centred at Z=0, widened to WEB_HULL_D
        rotate([0, 90, 0])
            translate([0, 0, -(WEB_HULL_D / 2)])
                cylinder(d = WEB_HULL_D, h = WEB_HULL_D);
        // Upper anchor: Y-axis slab at upper collar centre, widened to WEB_HULL_D
        translate([OFFSET_UPPER_X, 0, OFFSET_Z])
            rotate([90, 0, 0])
                translate([0, 0, -(WEB_HULL_D / 2)])
                    cylinder(d = WEB_HULL_D, h = WEB_HULL_D);
    }

    // ---- Section 3a: Web-to-collar fillet blends (rev 22) ----
    // Sharp stepped ledges appear where the diagonal web hull (Section 3) ends and
    // the plain collar cylinders continue.  A full 360° torus fillet (rotate_extrude
    // of a circle with r = FILLET_R) is placed at each of the four junctions:
    //   • Lower collar, +X side:  world X = +LOWER_OUTER/2 (+13.3 mm)
    //   • Lower collar, −X side:  world X = −LOWER_OUTER/2 (−13.3 mm)
    //   • Upper collar, +Y side:  world Y = +UPPER_OUTER/2 (+13.3 mm) from collar centre
    //   • Upper collar, −Y side:  world Y = −UPPER_OUTER/2 (−13.3 mm) from collar centre
    //
    // Torus geometry: minor-circle centre at (r = collar_OD/2 − FILLET_R) from the
    // collar axis, placed at the junction Z in the collar's LOCAL coordinate frame.
    // The torus outer surface reaches exactly the collar OD (no protrusion beyond it).
    // The bore negative (body_neg) removes any inner material that overlaps the bore.
    //
    // Lower collar fillets — collar local frame: rotate([0,90,0]) maps local +Z → world +X.
    // Junction is at local Z = ±LOWER_OUTER/2 (= ±13.3 mm).
    for (sz = [-1, 1])
        rotate([0, 90, 0])
            translate([0, 0, sz * LOWER_OUTER / 2])
                rotate_extrude()
                    translate([LOWER_OUTER / 2 - FILLET_R, 0])
                        circle(r = FILLET_R);

    // Upper collar fillets — collar local frame: rotate([90,0,0]) maps local +Z → world −Y.
    // Junction is at local Z = ±UPPER_OUTER/2 (= ±13.3 mm).
    translate([OFFSET_UPPER_X, 0, OFFSET_Z])
        rotate([90, 0, 0])
            for (sz = [-1, 1])
                translate([0, 0, sz * UPPER_OUTER / 2])
                    rotate_extrude()
                        translate([UPPER_OUTER / 2 - FILLET_R, 0])
                            circle(r = FILLET_R);

    // ---- Section 3c: Upper collar ±X void fillers (rev 24) ----
    // Two solid blocks close the open void areas visible at the left (−X) and right (+X)
    // sides of the upper collar where it meets the web (image #74, red circles).
    // The web hull (Section 3) terminates at the collar OD but leaves corner voids at
    // the ±X extremes of the collar underside (near Z = TOP_LOBE_ZLO = 24.8 mm).
    //
    // Each filler is a hull() of:
    //   (a) an arc-slice of the upper collar cylinder at the ±X void corner,
    //       clipped to a VOID_FILL_W (6 mm) Y band centred at Y=0 and the void Z range,
    //   (b) a flat rectangular pad at the web surface directly below (at Z = TOP_LOBE_ZLO),
    //       extending VOID_FILL_X_DEPTH (5 mm) inward from the collar ±X face.
    //
    // The hull() blends (a) and (b) into a smooth wedge that fills the void without
    // protruding beyond the collar OD or the web outer face.
    //
    // Derived X positions of the collar ±X faces (world coords, collar centre at OFFSET_UPPER_X):
    //   +X collar face: OFFSET_UPPER_X + UPPER_OUTER/2 = 15 + 13.3 = 28.3 mm
    //   -X collar face: OFFSET_UPPER_X - UPPER_OUTER/2 = 15 - 13.3 =  1.7 mm
    //
    // Z range of each filler: TOP_LOBE_ZLO (24.8 mm) → VOID_FILL_ZHI (32.0 mm).
    //   Upper bound kept below OFFSET_Z - UPPER_SLIT_HALF (36.85 mm) so the filler
    //   does not reach the pinch slit or the ear lobe geometry.

    // ----- +X void filler (right side) -----
    hull() {
        // (a) arc-slice of upper collar cylinder, +X side, void Z range, Y band
        intersection() {
            translate([OFFSET_UPPER_X, 0, OFFSET_Z])
                rotate([90, 0, 0])
                    cylinder(r = UPPER_OUTER / 2,
                             h = UPPER_GRIP + 2 * e, center = true);
            translate([OFFSET_UPPER_X,
                       -VOID_FILL_W / 2 - e,
                       TOP_LOBE_ZLO - e])
                cube([UPPER_OUTER / 2 + e,
                      VOID_FILL_W + 2 * e,
                      VOID_FILL_ZHI - TOP_LOBE_ZLO + e]);
        }
        // (b) flat pad at collar +X face, web surface level, extending inward
        translate([OFFSET_UPPER_X + UPPER_OUTER / 2 - VOID_FILL_X_DEPTH,
                   -VOID_FILL_W / 2,
                   TOP_LOBE_ZLO - e])
            cube([VOID_FILL_X_DEPTH,
                  VOID_FILL_W,
                  e]);
    }

    // ----- -X void filler (left side) -----
    hull() {
        // (a) arc-slice of upper collar cylinder, -X side, void Z range, Y band
        intersection() {
            translate([OFFSET_UPPER_X, 0, OFFSET_Z])
                rotate([90, 0, 0])
                    cylinder(r = UPPER_OUTER / 2,
                             h = UPPER_GRIP + 2 * e, center = true);
            translate([OFFSET_UPPER_X - UPPER_OUTER / 2 - e,
                       -VOID_FILL_W / 2 - e,
                       TOP_LOBE_ZLO - e])
                cube([UPPER_OUTER / 2 + e,
                      VOID_FILL_W + 2 * e,
                      VOID_FILL_ZHI - TOP_LOBE_ZLO + e]);
        }
        // (b) flat pad at collar -X face, web surface level, extending inward
        translate([OFFSET_UPPER_X - UPPER_OUTER / 2,
                   -VOID_FILL_W / 2,
                   TOP_LOBE_ZLO - e])
            cube([VOID_FILL_X_DEPTH,
                  VOID_FILL_W,
                  e]);
    }

    // ---- Section 3d: Upper collar underside bridging filler (rev 24 adjusted) ----
    // The web hull (Section 3) uses a short Y-axis slab (UPPER_OUTER = 26.6 mm wide) as
    // its upper anchor.  The upper collar grip is 55 mm long in Y, so the collar underside
    // (Z = TOP_LOBE_ZLO = 24.8 mm) is exposed for the ~14 mm overhang on each ±Y side
    // of the web slab — visible as a jagged void in images #76-77 (red area).
    //
    // Fix: one hull() that simultaneously touches:
    //   (a) the FULL underside of the upper collar — a thin (e mm) intersection of
    //       the collar cylinder with a slab at Z = TOP_LOBE_ZLO, spanning the entire
    //       UPPER_GRIP in Y and UPPER_OUTER in X, so the hull base covers every point
    //       on the collar bottom face regardless of Y position, and
    //   (b) the web upper anchor — the same Y-axis cylinder slab used in Section 3
    //       (dia = UPPER_OUTER, h = UPPER_OUTER, centred at [OFFSET_UPPER_X, 0, OFFSET_Z]),
    //       which is already solid web material.
    //
    // The hull() creates a smooth ramp from the web anchor upward to the full collar
    // underside perimeter.  body_neg() then removes the bore from any overlap.
    // The filler never exceeds the collar OD in X (UPPER_OUTER/2 from collar centre)
    // and stops at Z = TOP_LOBE_ZLO — it does not enter the collar interior.
    hull() {
        // (a) Thin strip at collar underside — full Y grip × full collar X diameter
        intersection() {
            // Full collar cylinder (Y-axis, full grip length)
            translate([OFFSET_UPPER_X, 0, OFFSET_Z])
                rotate([90, 0, 0])
                    cylinder(r = UPPER_OUTER / 2,
                             h = UPPER_GRIP + 2 * e, center = true);
            // Thin slab clipped to the bottom face (Z = TOP_LOBE_ZLO), full Y, full X span
            translate([OFFSET_UPPER_X - UPPER_OUTER / 2 - e,
                       -(UPPER_GRIP / 2 + e),
                       TOP_LOBE_ZLO - e])
                cube([UPPER_OUTER + 2 * e,
                      UPPER_GRIP + 2 * e,
                      e]);                    // e-thick: just enough to give hull a surface
        }
        // (b) Web upper anchor — Y-axis slab at collar centre, matching Section 3 anchor
        translate([OFFSET_UPPER_X, 0, OFFSET_Z])
            rotate([90, 0, 0])
                translate([0, 0, -(UPPER_OUTER / 2)])
                    cylinder(d = UPPER_OUTER, h = UPPER_OUTER);
    }

    // ---- Section 3e: Upper side gap fillers — ±X lateral web-to-collar gaps (rev 27) ----
    // Two gusset wedges close the visible gaps at the left (−X) and right (+X) sides of the
    // upper collar where the cylindrical collar wall meets the angled central web body
    // (image #84, red circles).  Each filler is a hull() of two small pad cylinders —
    // Pad A on the collar outer wall, Pad B on the web body — producing a smooth solid bridge.
    // The Z range (SIDE_GAP_B_Z to SIDE_GAP_A_Z = 26.5–30.0 mm) is below the pinch slit
    // (36.85 mm) and clear of the bolt zones.  body_neg() removes any bore overlap.
    upper_side_gap_filler( 1);   // right / +X side
    upper_side_gap_filler(-1);   // left  / −X side

    // ---- Section 4: Upper T-clamp ear lobes (+X side only, rev 16: no −X extension) ----
    // Two ear pairs at Y = ±TOP_EAR_BOLT_Y protrude +X from the collar face.
    // Each ear is split into +Z and −Z lobes by the Z-slit (2.5 mm at OFFSET_Z
    // ±1.25 mm); body_neg() cuts the slit through the collar and +X ear protrusions.
    //
    //   +X protrusions: tip at X = TOP_EAR_XHI_OUTER (= 40.3 mm), counterbore face
    //   +Z lobe Z range: OFFSET_Z + UPPER_SLIT_HALF → TOP_LOBE_ZHI
    //   −Z lobe Z range: TOP_LOBE_ZLO → OFFSET_Z − UPPER_SLIT_HALF
    //
    // Outer-face pad: hull of two cylinders (axes along Y) at the ±Z lobe extents,
    // positioned at TOP_EAR_XHI_OUTER.  TOP_EAR_R rounds the Z-edges.
    // −X side: plain collar face only (solid extension removed rev 16).

    for (by = [-TOP_EAR_BOLT_Y, TOP_EAR_BOLT_Y]) {
        // ---- +X protrusion, +Z lobe ----
        hull() {
            // Root: arc-slice of upper collar, +X side, +Z lobe Z range
            intersection() {
                translate([OFFSET_UPPER_X, 0, OFFSET_Z])
                    rotate([90, 0, 0])
                        cylinder(r = UPPER_OUTER / 2,
                                 h = UPPER_GRIP + 2 * e, center = true);
                // Clip: +X half of collar, this Y band, +Z lobe Z range
                translate([OFFSET_UPPER_X - e,
                           by - TOP_EAR_W / 2 - e,
                           OFFSET_Z + UPPER_SLIT_HALF])
                    cube([TOP_EAR_X_INNER + e,
                          TOP_EAR_W + 2 * e,
                          TOP_LOBE_ZHI - (OFFSET_Z + UPPER_SLIT_HALF) + e]);
            }
            // Tip: YZ-plane pad at +X outer face, +Z lobe Z range
            for (sz = [OFFSET_Z + UPPER_SLIT_HALF + TOP_EAR_R,
                       TOP_LOBE_ZHI - TOP_EAR_R])
                translate([TOP_EAR_XHI_OUTER, by, sz])
                    rotate([90, 0, 0])
                        cylinder(r = TOP_EAR_R, h = TOP_EAR_W - 2 * TOP_EAR_R,
                                 center = true);
        }
        // ---- +X protrusion, −Z lobe ----
        hull() {
            // Root: arc-slice of upper collar, +X side, −Z lobe Z range
            intersection() {
                translate([OFFSET_UPPER_X, 0, OFFSET_Z])
                    rotate([90, 0, 0])
                        cylinder(r = UPPER_OUTER / 2,
                                 h = UPPER_GRIP + 2 * e, center = true);
                // Clip: +X half of collar, this Y band, −Z lobe Z range
                translate([OFFSET_UPPER_X - e,
                           by - TOP_EAR_W / 2 - e,
                           TOP_LOBE_ZLO - e])
                    cube([TOP_EAR_X_INNER + e,
                          TOP_EAR_W + 2 * e,
                          (OFFSET_Z - UPPER_SLIT_HALF) - TOP_LOBE_ZLO + e]);
            }
            // Tip: YZ-plane pad at +X outer face, −Z lobe Z range
            for (sz = [TOP_LOBE_ZLO + TOP_EAR_R,
                       (OFFSET_Z - UPPER_SLIT_HALF) - TOP_EAR_R])
                translate([TOP_EAR_XHI_OUTER, by, sz])
                    rotate([90, 0, 0])
                        cylinder(r = TOP_EAR_R, h = TOP_EAR_W - 2 * TOP_EAR_R,
                                 center = true);
        }
    }

    // ---- Section 5: Lower T-clamp ear lobes (rev 17 smooth) ----
    // Two ear pairs protrude −Y from the lower collar, one centred at X = −BOT_EAR_BOLT_X
    // and one at X = +BOT_EAR_BOLT_X.  Each ear is a hull() of two sub-lobes — +Z and −Z —
    // split by the 2.5 mm slit.
    //
    // rev 17 (smooth lower ears): Tip pads changed from flat rrect() to two cylinders
    // (axis along X, r = BOT_END_FACE_R = 3.5 mm) at the ±Z extents of each lobe,
    // placed at the −Y outer face (Y = −BOT_EAR_Y_OUTER).  Hull over root arc-slice +
    // two cylinders creates an organically rounded end face and smooth Z/X corners —
    // matching the upper ear geometry (Section 4) and the green-circle profile.
    //
    // +Z lobe Z range: LOWER_SLIT_HALF (+1.25 mm) → BOT_LOBE_Z_HI (+13.3 mm), 12.05 mm tall.
    //   Cylinder centres inset BOT_END_FACE_R from each Z extent:
    //     bottom cylinder: Z = LOWER_SLIT_HALF + BOT_END_FACE_R = 4.75 mm
    //     top    cylinder: Z = BOT_LOBE_Z_HI  − BOT_END_FACE_R = 9.80 mm
    // −Z lobe Z range: BOT_LOBE_Z_LO (−13.3 mm) → −LOWER_SLIT_HALF (−1.25 mm), 12.05 mm tall.
    //   Cylinder centres:
    //     bottom cylinder: Z = BOT_LOBE_Z_LO  + BOT_END_FACE_R = −9.80 mm
    //     top    cylinder: Z = −LOWER_SLIT_HALF − BOT_END_FACE_R = −4.75 mm
    for (bx = [-BOT_EAR_BOLT_X, BOT_EAR_BOLT_X]) {
        // +Z lobe — root arc-slice hulled with organic cylinder pair at −Y tip
        hull() {
            // Root: arc-slice of collar cylinder, clipped to −Y half and +Z lobe Z range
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
            // Tip: two X-axis cylinders at −Y outer face, one at each Z lobe extent
            // (inset BOT_END_FACE_R).  Hull between them creates smooth rounded end face.
            for (sz = [LOWER_SLIT_HALF + BOT_END_FACE_R,
                       BOT_LOBE_Z_HI - BOT_END_FACE_R])
                translate([bx, -BOT_EAR_Y_OUTER, sz])
                    rotate([0, 90, 0])
                        cylinder(r = BOT_END_FACE_R,
                                 h = BOT_EAR_W - 2 * BOT_END_FACE_R,
                                 center = true);
        }
        // −Z lobe — root arc-slice hulled with organic cylinder pair at −Y tip
        hull() {
            // Root: arc-slice of collar cylinder, clipped to −Y half and −Z lobe Z range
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
            // Tip: two X-axis cylinders at −Y outer face, one at each Z lobe extent
            // (inset BOT_END_FACE_R).  Hull creates smooth rounded end face and Z corners.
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
    // Lower bore: along X, centred at Z=0
    rotate([0, 90, 0])
        translate([0, 0, -(LOWER_GRIP / 2 + e)])
            cylinder(d = LOWER_BORE, h = LOWER_GRIP + 2 * e);

    // Upper bore: along Y, centred at (OFFSET_UPPER_X, 0, OFFSET_Z)
    translate([OFFSET_UPPER_X, 0, OFFSET_Z])
        rotate([90, 0, 0])
            translate([0, 0, -(UPPER_GRIP / 2 + e)])
                cylinder(d = UPPER_BORE, h = UPPER_GRIP + 2 * e);

    // ---- Lower pinch slit — 2.5 mm wide in Z, opens −Y through collar + ears ----
    // Centred at Z = 0 (±LOWER_SLIT_HALF = ±1.25 mm).
    // Spans full LOWER_GRIP in X; Y extent runs from bore centreline (Y = 0)
    // all the way through the ear outer face (Y = −BOT_EAR_Y_OUTER = −31.3 mm),
    // so the slit splits both collar body and ear lobes simultaneously.
    translate([-(LOWER_GRIP / 2 + e),
               -(BOT_EAR_Y_OUTER + e),
               -LOWER_SLIT_HALF])
        cube([LOWER_GRIP + 2 * e,
              BOT_EAR_Y_OUTER + e,   // from bore centre through ear tip
              LOWER_SLIT_W]);

    // ---- Upper pinch slit — 2.5 mm wide in Z, centred at OFFSET_Z (rev 16) ----
    // Horizontal slit at Z = OFFSET_Z ± UPPER_SLIT_HALF (= ±1.25 mm), dividing the
    // upper collar and +X ear protrusions into +Z and −Z lobes.
    // Y extent: full UPPER_GRIP (55 mm), centred at Y = 0 — slit runs full grip.
    // X extent: from −X collar face (TOP_EAR_XLO_INNER = 1.7 mm) to +X ear tip
    //           (TOP_EAR_XHI_OUTER = 40.3 mm).  Collar body spans this range entirely.
    translate([TOP_EAR_XLO_INNER - e,
               -(UPPER_GRIP / 2 + e),
               OFFSET_Z - UPPER_SLIT_HALF])
        cube([TOP_EAR_XHI_OUTER - TOP_EAR_XLO_INNER + 2 * e,
              UPPER_GRIP + 2 * e,
              UPPER_SLIT_W]);

    // ---- Upper T-clamp ears: Z-axis stepped holes (×2, rev 17 perpendicular) ----
    // One Z-axis bolt per ear, entering from +Z top face at Z = TOP_LOBE_ZHI (51.4 mm).
    // Position: Y = ±TOP_EAR_BOLT_Y (= ±13 mm, rev 19: was ±9 mm), X = mid-ear protrusion
    //   = (TOP_EAR_XHI_INNER + TOP_EAR_XHI_OUTER) / 2 = (28.3 + 40.3) / 2 = 34.3 mm.
    // M3×5 brass insert pressed from −Z end (bottom of through-hole) before assembly.
    //
    // Stepped hole (Z-axis default, no rotate needed):
    //   Step A — counterbore: UPPER_CB_D (8.0 mm) × UPPER_CB_DEPTH (2.5 mm)
    //            from +Z top face (TOP_LOBE_ZHI), going downward (−Z).
    //            Bolt head (M3 SHCS) seats here; shoulder = (8.0−4.8)/2 = 1.6 mm.
    //   Step B — 4.8 mm through-hole: full ear Z-height (TOP_LOBE_ZHI − TOP_LOBE_ZLO
    //            = 26.6 mm) + overcut (2×e), from bottom (TOP_LOBE_ZLO − e) upward.
    //            Insert pressed from bottom (−Z) end before assembly.
    for (by = [-TOP_EAR_BOLT_Y, TOP_EAR_BOLT_Y]) {
        // Step A — counterbore from +Z top face, going downward
        translate([(TOP_EAR_XHI_INNER + TOP_EAR_XHI_OUTER) / 2,
                   by,
                   TOP_LOBE_ZHI - UPPER_CB_DEPTH])
            cylinder(d = UPPER_CB_D,
                     h = UPPER_CB_DEPTH + e);   // 8.0 mm dia, 2.5 mm deep from +Z top face

        // Step B — 4.8 mm through-hole, full ear Z-height from bottom face upward
        translate([(TOP_EAR_XHI_INNER + TOP_EAR_XHI_OUTER) / 2,
                   by,
                   TOP_LOBE_ZLO - e])
            cylinder(d = UPPER_BOLT_D,
                     h = TOP_LOBE_ZHI - TOP_LOBE_ZLO + 2 * e); // 26.6 mm + overcut
    }

    // ---- Lower T-clamp ear Z-axis stepped through-holes (×2, rev 17 perpendicular) ----
    // One Z-axis bolt per ear, entering from +Z top face at Z = BOT_LOBE_Z_HI (13.3 mm).
    // Position: X = ±BOT_EAR_BOLT_X (= ±13 mm),
    //           Y = −(BOT_EAR_Y_INNER + BOT_EAR_Y / 2) = −22.3 mm (mid-ear protrusion).
    // M3×5 brass insert pressed from −Z end (bottom of through-hole) before assembly.
    //
    // Stepped hole (Z-axis default, no rotate needed):
    //   Step A — counterbore: LOWER_CB_D (8.0 mm) × LOWER_CB_DEPTH (2.5 mm)
    //            from +Z top face (BOT_LOBE_Z_HI), going downward (−Z).
    //            Bolt head (M3 SHCS) seats here; shoulder = (8.0−4.8)/2 = 1.6 mm.
    //   Step B — 4.8 mm through-hole: full ear Z-height (BOT_LOBE_Z_HI − BOT_LOBE_Z_LO
    //            = 26.6 mm) + overcut (2×e), from bottom (BOT_LOBE_Z_LO − e) upward.
    //            Insert pressed from bottom (−Z) end before assembly.
    for (bx = [-BOT_EAR_BOLT_X, BOT_EAR_BOLT_X]) {
        // Step A — counterbore from +Z top face, going downward
        translate([bx,
                   -(BOT_EAR_Y_INNER + BOT_EAR_Y / 2),
                   BOT_LOBE_Z_HI - LOWER_CB_DEPTH])
            cylinder(d = LOWER_CB_D,
                     h = LOWER_CB_DEPTH + e);   // 8.0 mm dia, 2.5 mm deep from +Z top face

        // Step B — 4.8 mm through-hole, full ear Z-height from bottom face upward
        translate([bx,
                   -(BOT_EAR_Y_INNER + BOT_EAR_Y / 2),
                   BOT_LOBE_Z_LO - e])
            cylinder(d = LOWER_BOLT_D,
                     h = BOT_LOBE_Z_HI - BOT_LOBE_Z_LO + 2 * e); // 26.6 mm + overcut
    }

    // ---- Weight reduction: web diagonal channel ----
    // 8 mm dia cylinder along the web axis between the two bore centres.
    web_dx = WEB_END[0] - WEB_START[0];
    web_dz = WEB_END[2] - WEB_START[2];
    web_len = sqrt(web_dx * web_dx + web_dz * web_dz);
    web_angle = atan2(web_dx, web_dz); // angle of axis from +Z in X-Z plane
    web_mid = [(WEB_START[0] + WEB_END[0]) / 2,
               0,
               (WEB_START[2] + WEB_END[2]) / 2];
    translate(web_mid)
        rotate([0, web_angle, 0])
            translate([0, 0, -(web_len / 2)])
                cylinder(d = WEB_POCKET_D, h = web_len);

    // ---- Weight reduction: lower collar +Z face pocket ----
    // 10 mm wide (X), 26 mm long (Y), depth trimmed to 2 mm to keep 1 mm
    // wall above bore (bore top at ~10.3 mm, collar top at 13.3 mm).
    translate([-FACE_POCKET_W / 2,
               -FACE_POCKET_L / 2,
               LOWER_OUTER / 2 - FACE_POCKET_D + 1])
        cube([FACE_POCKET_W, FACE_POCKET_L, FACE_POCKET_D]);

    // ---- Weight reduction: upper collar −Z face pocket (REMOVED rev 6) ----
    // Pocket was at Z = 23.8 to 26.8 mm and conflicted with the repositioned
    // −Z clamping block (Z = 15.05 to 37.05 mm).  Since the −Z block is now
    // a critical clamping interface at the aperture level, the pocket is removed.
    // Minimal weight penalty (pocket volume ~780 mm³ ≈ 2 g PETG).

    // ---- AuPt Industries branding — +Y face of lower collar ----
    // rev 23 (adjusted): Scaled again 0.8× — cap height 4.2 mm (was 5.2 mm → 64% of original 6.5 mm),
    // depth 0.7 mm (was 0.88 mm → 64% of original 1.1 mm).  Still legible at print scale.
    // Mirrored on X so the legend reads correctly from the drone +Y direction.
    translate([0, LOWER_OUTER / 2 + e, 0])
        rotate([90, 0, 0])
            linear_extrude(height = 0.7)
                mirror([1, 0, 0])
                    text("AuPt Industries",
                         size = 4.2,
                         font = "Helvetica:style=Bold",
                         halign = "center",
                         valign = "center");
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
        // Lower tube along X
        rotate([0, 90, 0])
            cylinder(d = TUBE_OD, h = REF_TUBE_LEN, center = true);
        // Upper tube along Y at (OFFSET_UPPER_X, 0, OFFSET_Z)
        translate([OFFSET_UPPER_X, 0, OFFSET_Z])
            rotate([90, 0, 0])
                cylinder(d = TUBE_OD, h = REF_TUBE_LEN, center = true);
    }
}


// =====================================================================
// RENDER
// =====================================================================
// Entire clamp shifted OFFSET_LOWER_X in X so lower bore centres at
// [OFFSET_LOWER_X, 0, 0] = [−10, 0, 0] in drone frame.
// Upper bore centres at [OFFSET_LOWER_X + OFFSET_UPPER_X, 0, OFFSET_Z]
//                     = [+5, 0, 38.1] in drone frame.
// =====================================================================
if (PART == "main") {
    translate([OFFSET_LOWER_X, 0, 0]) {
        offset_90_clamp();
        if (SHOW_REF_TUBES)
            reference_tubes();
    }
} else {
    // "preview" — amber tint + ghost tubes
    translate([OFFSET_LOWER_X, 0, 0]) {
        color("#f2a620", 0.9) offset_90_clamp();
        reference_tubes();
    }
}
