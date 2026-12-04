include <voronoi_cells_cyl_open.scad>   // dense RANDOM voronoi, HIGH open-area (thin struts, wide band)
// =====================================================================
// ARRIS M900  -  Clamshell Tube Clamp / Connector  (ORGANIC-OPEN voronoi series, rev 2)
// =====================================================================
// STIFF replacement for the internal-spigot + tape couplers
// (tube-coupler-26_AI / tube-reducer-22-26_AI / tube-reducer-20-26).
// Those flex because the load path across the joint runs through a
// printed PETG spigot and tape can't stop the joint hinging.  This part
// is a TWO-PIECE BOLTED CLAMSHELL that grips the carbon tube ODs over a
// long span, so the bending load travels carbon-to-carbon and the
// printed shell only has to stop pull-out and hinging.
//
// THREE DESIGNS in one file, pick with DESIGN:
//   DESIGN 1  26<->26  (24/26 cross-brace to 24/26 cross-brace)
//             External clamp + an INTERNAL 22 mm OD CF SPLINT (the 6 in
//             tube you mentioned) that slides inside both 24 mm bores and
//             bridges the butt joint.  All-CF load path = stiffest option.
//   DESIGN 2  26<->22  (24/26 cross-brace to 20/22 sub-arm)
//             TELESCOPING joint: the 22 mm sub-arm tube slides directly
//             into the 24 mm bore of the 26 mm tube; the clamp grips the
//             overlap.  Here the 6 in 22 mm tube IS the splint AND the
//             sub-arm.  Also all-CF.
//   DESIGN 3  26<->20  (24/26 cross-brace to 18/20 sub-arm)
//             A 22 mm splint won't fit the 18 mm bore, so this one keeps a
//             short INTEGRAL printed stepped spigot to register the tube
//             ends, but adds the long external clamp the old reducer
//             lacked (that clamp is what kills the hinging / flex).
//
// HARDWARE  6 x M4 NYLON bolts (M4x16) + 6 x M4x8 mm brass heat-set inserts
//           per clamp (3 stations x top+bottom ear).  Magnetic hygiene:
//           NO STEEL, NO ZINC plating, NO ferrous washers - nylon bolts
//           also remove metal from the fastener body entirely.
//           Nylon torque limit: snug + 1/4 turn; grip comes from the long
//           clamp span on the CF tube, not bolt tension.
//
// PRINT  Two IDENTICAL halves per clamp.  rev 2: halves mate by FLIPPING
//        one 180 deg about the tube axis (not mirroring) - each bolt passes
//        a clearance Ø4.4 top ear and threads into an M4x8 brass insert
//        seated in the mating half's bottom ear.  Heat-set the 6 inserts
//        from the ear OUTER faces before assembly.
//        Lay each half SEAM FACE DOWN on the bed -> both tube grooves open
//        upward, no supports.  5 mm brim.
//        HIGH STRENGTH: PETG 245/80, 0.24 mm layers, 5 perimeters,
//        50% gyroid, 6 top/bottom layers.  +10 C for layer adhesion since
//        the bolt-clamp load pulls across the print layers.
//
// COORDS  +X drone right (tube axis), +Y drone forward (seam normal),
//         +Z up.  Origin at the joint centre.
//
// ORGANIC-OPEN VORONOI SERIES (rev 1):  High open-area variant of the ORGANIC
//   series.  Same fully-RANDOM rounded-cell mesh look, but opened up: THIN
//   (~1.5 mm) struts and a WIDER crest band (theta 16-164, vs 22-158) so a much
//   larger fraction of the body is cut away.  This is the "webby / dragonfly-
//   wing" version - lots of open space, minimal material between cells.
//
//   The cell field is a POISSON-DISC random voronoi generated off-cylinder in
//   the unrolled (x, arc) plane, corner-rounded, then cut radially through the
//   wall (gen_cyl_voronoi_organic.py -> voronoi_cells_cyl_open.scad):
//     args = X_HALF th_lo th_hi R_MIN inset min_area sizevar seed out
//     (this rev: "56 16 164 9.0 0.75 16 0.55 3").  `inset` IS the half-strut
//     width - drop it for thinner walls / more open (0.75 -> ~1.5 mm struts;
//     do not go below ~0.6 or struts pinch to non-manifold slivers).  Change
//     `seed` for a different random pattern; lower `R_MIN` = more/smaller cells.
//
//   SAME structure preserved: full 5 mm grip wall, bolt-ear roots, end caps and
//   the seam mating-land (cells live in theta 16-164, leaving ~4.3 mm solid
//   parting land either side of the seam).  Lighter by ~26-29% per half
//   (DESIGN 1 37.1 -> 26.3 cm3 / 47 -> 33 g; DESIGN 2 40.8 -> 28.8; DESIGN 3
//   53.0 -> 39.2).  Verified single, manifold solid at this inset.
//   NOTE: the ~1.5 mm struts are light-duty - the clamp's grip/stiffness lives
//   in the solid bolt-ear bands; print at >=3 perimeters so struts stay solid.
//
//   Branding OFF by default (BRAND_ENABLE) - engraving breaks up over cells.
//   Set VORONOI=false for the plain rev-1 solid clamp.
//
// rev 2 (M4 nylon + heat-set inserts): deleted the nut recesses - top ears
//   are now Ø4.4 clearance + Ø7.6x4.5 head recess (project M4-nylon standard
//   dims: head Ø7.0 x 4.0 seats just below flush) on the OUTER face only; bottom
//   Also added a voronoi EAR KEEPOUT (VOR_EAR_TH/VOR_EAR_M): seam-edge cells that
//   overlapped a bolt station notched the ear boss to <2 mm right above the insert
//   bore - those cells are now skipped so all six ear bosses stay solid.
//   ears are a Ø5.6 press-fit bore for an M4x8 brass insert (OD ~6 mm),
//   installed from the outer face so bolt tension drives it deeper, never
//   out.  The halves remain ONE identical print - they're assembled by
//   flipping one 180 deg about X (top<->bottom swap pairs each clearance
//   ear with an insert ear) instead of mirroring.  An M4x16 nylon bolt gives
//   ~6-7.5 mm of thread engagement in the insert across the 2 mm SEAM_GAP.
//   Assembly preview switched mirror() -> rotate() to match the real fit.
//
// Peter Freedman / AuPt Industries - ORGANIC-OPEN series rev 2 - 2026-07-03
// =====================================================================


/* [Design selector] */
DESIGN = 1;                 // 1: 26<->26   2: 26<->22   3: 26<->20


/* [Output] */
PART = "assembly";          // "half" (one print) | "assembly" (fit preview)
SHOW_TUBES  = true;         // ghost CF tubes + splint in assembly preview


/* [Tube A - big end, 24 mm ID / 26 mm OD cross-brace] */
OD_A = 26;
ID_A = 24;


/* [Tube B - small end, set automatically by DESIGN] */
//   DESIGN 1 -> 26/24    DESIGN 2 -> 22/20    DESIGN 3 -> 20/18
OD_B = (DESIGN == 1) ? 26 : (DESIGN == 2) ? 22 : 20;
ID_B = (DESIGN == 1) ? 24 : (DESIGN == 2) ? 20 : 18;


/* [Internal CF splint - the 22 mm x 6 in tube] */
SPLINT_OD = 22;
SPLINT_ID = 20;
SPLINT_L  = 152.4;          // 6 in
// DESIGN 1 uses a separate CF splint inside both bores (shown as ghost).
// DESIGN 2 the sub-arm tube itself telescopes in (no separate splint).
// DESIGN 3 uses an integral printed spigot instead (22 won't fit 18 ID).


/* [Clamp body] */
CLAMP_L   = 120;            // clamp length along X (tube axis); splint is longer
WALL      = 5;              // radial wall over the tube OD
BORE_CLR  = 0.2;            // diametral slip clearance on the tube OD
SEAM_GAP  = 2.0;            // designed gap at the parting line so bolts can
                            //   draw the halves DOWN onto the tube (the grip)
CHAMFER   = 1.5;            // bore mouth lead-in + body end chamfer
TRANS     = 8;              // axial length of the OD step / cone (designs 2,3)


/* [Bolt ears - M4 nylon bolts + M4x8 brass heat-set inserts, NON-FERROUS ONLY] */
BOLT_X      = [-42, 0, 42]; // X stations; top + bottom ear at each -> 6 bolts
EAR_W       = 16;           // ear size along X
EAR_H       = 11;           // ear radial height beyond the body OD (along Z)
EAR_Y       = 22;           // ear depth along Y (bolt runs through this)
EAR_R       = 3;            // ear corner radius
BOLT_D      = 4.4;          // M4 nylon clearance - top/clearance ears (rev 2: project
                            //   M4-nylon standard dims; hole prints vertical, no ream needed)
INSERT_D    = 5.6;          // rev 2: press-fit hole for M4x8 brass heat-set insert (bottom/insert ears)
CBORE_D     = 7.6;          // nylon M4 SHCS head recess (head Ø7.0), clearance-ear outer
                            //   face only (rev 2: was Ø8.0 head+nut recess both faces)
CBORE_DEPTH = 4.5;          // head Ø7.0 × 4.0 seats just below flush (rev 2: was 4.0)


/* [Design-3 integral stepped spigot] */
SP3_SHOULDER = 3.0;         // half-thickness of the central registration web
SP3_A_L      = 35;          // spigot length into the 24 mm bore (A side)
SP3_B_L      = 40;          // spigot length into the 18 mm bore (B side, longer:
                            //   the cantilevered sub-arm sees the bending)
SP3_FIT      = 0.4;         // diametral under-size of spigot vs tube ID
SP3_CABLE_D  = 10.0;        // through bore for the DB-9 sensor cable


/* [Voronoi lightening - rev 2] */
VORONOI   = true;           // true: skeletonise the crests | false: rev-1 solid clamp
VOR_R_IN  = 10.5;           // inner radius the cell cutters reach (< bore wall, so holes punch through)
VOR_R_OUT = 22.0;           // outer radius of the cutters (> body OD 18, with margin for the
                            //   chord dip across wide cells so windows fully open at the surface)
VOR_PEG_R = 0.5;            // radius of the per-vertex radial peg (small; rounding comes from the 2D cell field)
// rev 2: EAR KEEPOUT — cells hugging the theta edges (near the ±Z seams) dip to
// z ≈ ±21 at VOR_R_OUT, which notches the bolt-ear bosses right above the Ø5.6
// insert bore (boss roof is only ~2.7 mm).  Any cell that reaches within
// VOR_EAR_TH deg of either seam AND overlaps a BOLT_X station band (±EAR_W/2 +
// VOR_EAR_M) is skipped, leaving the ear bands solid.  Mid-span edge cells are
// untouched.
VOR_EAR_TH = 35;            // keepout angle from each seam (deg); 35 -> cutters stop ~z 18, clear of bores
VOR_EAR_M  = 1.0;           // extra x margin around each ear station (mm)
// The cell field itself (positions / density / strut width) lives in
// voronoi_cells_cyl.scad - regenerate with gen_cyl_voronoi.py <spacing> <inset>.


/* [Branding] */
BRAND_ENABLE = false;       // rev 2: off on the voronoi skeleton (engraving breaks over cells)
BRAND_TEXT  = "AuPt Industries";
BRAND_FONT  = "Helvetica";
BRAND_SIZE  = 5;
BRAND_DEPTH = 1.1;


/* [Rendering] */
$fn = 96;
e   = 0.01;


// =====================================================================
// DERIVED
// =====================================================================
BORE_A  = OD_A + BORE_CLR;          // bore that grips tube A OD
BORE_B  = OD_B + BORE_CLR;          // bore that grips tube B OD
OUTER_D = OD_A + 2 * WALL;          // 36 - constant body OD (small end just
                                    //   gets a thicker, stiffer wall)
EAR_Z   = OUTER_D / 2 + EAR_H / 2;  // ear centre height

STEP_X    = (DESIGN == 2) ? 8 : 0;  // telescoping pushes the OD step off-centre
USE_SPIGOT = (DESIGN == 3);

// Design-3 spigot diameters (fit the tube IDs)
SP3_A_OD = ID_A - SP3_FIT;          // 23.6 into 24 ID
SP3_B_OD = ID_B - SP3_FIT;          // 17.6 into 18 ID


// =====================================================================
// HELPERS
// =====================================================================
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

// rounded tab in the Y=0 seam plane: w along X, h along Z, y along Y
module rounded_ear(w, h, y, r) {
    hull()
        for (sx = [-1, 1]) for (sz = [-1, 1])
            translate([sx*(w/2 - r), 0, sz*(h/2 - r)])
                rotate([90, 0, 0])
                    translate([0, 0, -y/2])
                        cylinder(r = r, h = y);
}

// solid cylinder lying along X from x0 to x1
module xcyl(d, x0, x1) {
    translate([x0, 0, 0]) rotate([0, 90, 0]) cylinder(d = d, h = x1 - x0);
}

// solid cone lying along X (d0 at x0 -> d1 at x1)
module xcone(d0, d1, x0, x1) {
    translate([x0, 0, 0]) rotate([0, 90, 0])
        cylinder(d1 = d0, d2 = d1, h = x1 - x0);
}


// =====================================================================
// VORONOI CREST SKELETON  (rev 2)
// =====================================================================
// One radial "peg" per cell vertex: a thin cylinder running from VOR_R_IN out
// to VOR_R_OUT along the local radial direction at axial x and angle theta.
// hull() over a cell's pegs makes a wedge that punches that (convex) cell clean
// through the wall.  theta convention matches the cell file: 0 deg = +Z top
// seam, 90 deg = -Y crest, 180 deg = -Z bottom seam.
module vor_peg(x, theta) {
    translate([x, 0, 0])
        rotate([theta, 0, 0])
            translate([0, 0, VOR_R_IN])
                cylinder(r = VOR_PEG_R, h = VOR_R_OUT - VOR_R_IN, $fn = 10);
}

// rev 2 ear-keepout helpers: cell bounding extents in (x, theta)
function cell_xmin(c)  = min([for (v = c) v[0]]);
function cell_xmax(c)  = max([for (v = c) v[0]]);
function cell_thmin(c) = min([for (v = c) v[1]]);
function cell_thmax(c) = max([for (v = c) v[1]]);
// true when the cell hugs a seam-side theta edge AND overlaps an ear station in x
function cell_in_ear_band(c) =
    (cell_thmin(c) < VOR_EAR_TH || cell_thmax(c) > 180 - VOR_EAR_TH)
    && len([for (bx = BOLT_X)
            if (cell_xmin(c) < bx + EAR_W/2 + VOR_EAR_M
             && cell_xmax(c) > bx - EAR_W/2 - VOR_EAR_M) 1]) > 0;

module vor_cells_one_crest() {
    for (cell = cyl_cells)
        if (!cell_in_ear_band(cell))     // rev 2: keep ear bosses solid
            hull() for (v = cell) vor_peg(v[0], v[1]);
}

// Cut both crests: the generated field is the -Y crest (theta 25-155); mirror
// across Y to skeletonise the +Y crest the same way.  Symmetric, so both
// printed halves get an identical cell pattern.
module voronoi_cut() {
    vor_cells_one_crest();
    mirror([0, 1, 0]) vor_cells_one_crest();
}


// =====================================================================
// BOLT EARS  (top + bottom tab at every BOLT_X, fused to the body)
// =====================================================================
module ears_pos() {
    for (x = BOLT_X)
        for (sz = [-1, 1])
            // Clip the gusset back to the ear's Y depth: the body-slice hull
            // fuses the ear to the barrel (no floating ear), but left unclipped
            // it widens the ear out to the body OD in Y and would BURY the bolt
            // holes.  Clipping to EAR_Y keeps a flat ±EAR_Y/2 face the bolt and
            // counterbore break through cleanly.
            intersection() {
                hull() {
                    xcyl(OUTER_D, x - EAR_W/2, x + EAR_W/2);
                    translate([x, 0, sz * EAR_Z])
                        rounded_ear(EAR_W, EAR_H, EAR_Y, EAR_R);
                }
                translate([x - EAR_W/2 - e, -EAR_Y/2, -OUTER_D])
                    cube([EAR_W + 2*e, EAR_Y, 2*OUTER_D]);
            }
}

module bolt_holes() {
    for (x = BOLT_X) {
        // TOP (+Z) ear: clearance + head recess — nylon bolt enters from this
        // half's outer (-Y) face.  (+Y side of these cuts is discarded by half().)
        translate([x, -(EAR_Y/2 + e), EAR_Z])
            rotate([-90, 0, 0]) cylinder(d = BOLT_D, h = EAR_Y + 2*e);
        translate([x, -(EAR_Y/2 + e), EAR_Z])
            rotate([-90, 0, 0]) cylinder(d = CBORE_D, h = CBORE_DEPTH + e);
        // BOTTOM (-Z) ear: press-fit bore for the M4x8 brass insert, heat-set
        // from the outer face so bolt tension pulls it deeper, never out.
        translate([x, -(EAR_Y/2 + e), -EAR_Z])
            rotate([-90, 0, 0]) cylinder(d = INSERT_D, h = EAR_Y + 2*e);
    }
}


// =====================================================================
// BORE PROFILE  (subtracted from the shell to grip the tube ODs)
// =====================================================================
module grip_bores() {
    if (USE_SPIGOT) {
        // design 3: grip bores stop short of centre, leaving a web
        xcyl(BORE_A, -CLAMP_L/2 - e, -SP3_SHOULDER);
        xcyl(BORE_B,  SP3_SHOULDER,  CLAMP_L/2 + e);
    } else {
        xcyl(BORE_A, -CLAMP_L/2 - e, STEP_X - TRANS/2);
        xcone(BORE_A, BORE_B, STEP_X - TRANS/2, STEP_X + TRANS/2);
        xcyl(BORE_B,  STEP_X + TRANS/2, CLAMP_L/2 + e);
    }
    // mouth lead-in chamfers so the tubes start easily
    xcone(BORE_A + 2*CHAMFER, BORE_A, -CLAMP_L/2 - e, -CLAMP_L/2 + CHAMFER);
    xcone(BORE_B, BORE_B + 2*CHAMFER, CLAMP_L/2 - CHAMFER, CLAMP_L/2 + e);
}


// =====================================================================
// FULL (UN-SPLIT) BODY
// =====================================================================
module full_body() {
    difference() {
        union() {
            // ---- outer shell with the tube ODs bored out ----
            difference() {
                union() {
                    // chamfered cylindrical body
                    xcone(OUTER_D - 2*CHAMFER, OUTER_D,
                          -CLAMP_L/2, -CLAMP_L/2 + CHAMFER);
                    xcyl(OUTER_D, -CLAMP_L/2 + CHAMFER, CLAMP_L/2 - CHAMFER);
                    xcone(OUTER_D, OUTER_D - 2*CHAMFER,
                          CLAMP_L/2 - CHAMFER, CLAMP_L/2);
                    ears_pos();
                }
                grip_bores();
            }

            // ---- design-3 only: central web + stepped registration spigot ----
            if (USE_SPIGOT) {
                // web disk linking the two spigots (fills the gap between bores)
                xcyl(BORE_A - 0.4, -SP3_SHOULDER - e, SP3_SHOULDER + e);
                // spigot into tube A (24 ID), extends back into the A grip zone
                xcyl(SP3_A_OD, -(SP3_SHOULDER + SP3_A_L), -SP3_SHOULDER + e);
                // spigot into tube B (18 ID)
                xcyl(SP3_B_OD, SP3_SHOULDER - e, SP3_SHOULDER + SP3_B_L);
            }
        }

        // ---- design-3 cable bore straight through the spigot core ----
        if (USE_SPIGOT)
            xcyl(SP3_CABLE_D, -CLAMP_L/2 - e, CLAMP_L/2 + e);

        // ---- voronoi crest skeleton (rev 2) ----
        if (VORONOI) voronoi_cut();

        // ---- bolts ----
        bolt_holes();
    }
}


// =====================================================================
// ONE PRINTABLE HALF  (the -Y side, set back by SEAM_GAP/2)
// =====================================================================
// The seam is cut SEAM_GAP/2 short of Y=0 so that when the two halves are
// bolted together they pinch the tube BEFORE the parting faces touch -
// that residual squeeze is the clamping grip.
module half() {
    difference() {
        intersection() {
            full_body();
            translate([-300, -300, -300]) cube([600, 300 - SEAM_GAP/2, 600]);
        }
        // branding engraved AXIALLY along the -Y barrel crest (Z=0), which runs
        // clear of the ears (at Z=+-23.5) for the full body length.  The glyph
        // extrude points +Y (away from a viewer on the -Y side), so per the
        // project's branding-mirror rule it is NOT mirrored - it reads correctly
        // as engraved.  rev 2: off by default on the voronoi skeleton (the cell
        // field is exactly where this text used to sit), gate with BRAND_ENABLE.
        if (BRAND_ENABLE)
        translate([0, -OUTER_D/2 + BRAND_DEPTH, 0])
            rotate([90, 0, 0])
                linear_extrude(height = BRAND_DEPTH + 1)
                    text(BRAND_TEXT, size = BRAND_SIZE, font = BRAND_FONT,
                         halign = "center", valign = "center");
    }
}


// =====================================================================
// ASSEMBLY PREVIEW
// =====================================================================
module ghost_tube(od, id, x0, x1) {
    color([0.2, 0.2, 0.2], 0.35)
        difference() {
            xcyl(od, x0, x1);
            xcyl(id, x0 - e, x1 + e);
        }
}

module assembly() {
    color("#f2a620")             half();
    // rev 2 - halves now mate by a 180 deg flip about the tube axis
    // (top<->bottom swap pairs each clearance ear with an insert ear);
    // mirror() no longer represents a physically identical print.
    color("#c98512") rotate([180, 0, 0]) half();

    if (SHOW_TUBES) {
        L = 70;
        if (DESIGN == 1) {
            ghost_tube(OD_A, ID_A, -CLAMP_L/2 - L,  0);     // tube A
            ghost_tube(OD_B, ID_B,  0, CLAMP_L/2 + L);      // tube B
            // 22 mm CF splint inside both bores, bridging the joint
            color([0.1, 0.1, 0.1], 0.55)
                ghost_tube(SPLINT_OD, SPLINT_ID, -SPLINT_L/2, SPLINT_L/2);
        } else if (DESIGN == 2) {
            // tube A from the left, tube B telescoped inside it past centre
            ghost_tube(OD_A, ID_A, -CLAMP_L/2 - L, STEP_X + 5);
            ghost_tube(OD_B, ID_B, -CLAMP_L/2 + 20, CLAMP_L/2 + L);
        } else {
            ghost_tube(OD_A, ID_A, -CLAMP_L/2 - L, -SP3_SHOULDER);
            ghost_tube(OD_B, ID_B,  SP3_SHOULDER,  CLAMP_L/2 + L);
        }
    }
}


// =====================================================================
if (PART == "half") half();
else                assembly();
