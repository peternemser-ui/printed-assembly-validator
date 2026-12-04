// ============================================================================
//  EFT E616  -  ARM SENSOR CLAMP,  rev 12
// ----------------------------------------------------------------------------
//  rev 12 adds part = "top_loop": the rev9-11 top clamp half carrying a big
//  circular LIFTING LOOP, for centre-of-gravity work. Fit one to each of the
//  two side arms (the pair that lie on the airframe's lateral centreline),
//  push a rod or two slings through the loops, and the airframe hangs from a
//  line that runs along those arms. It is then free to pivot in pitch, so the
//  nose dropping or rising tells you which way the CG sits off the arm line,
//  and how far (tan of the hang angle x the drop from pivot to CG).
//
//  Everything from rev 9/10/11 is kept verbatim - "top_tfmini", "top_gps",
//  "top_wide", "top_tab12" and "bottom" render exactly as before.
//
//  Geometry (all in the "top_loop" part)
//    a. Ring stands in the X-Z plane, i.e. ACROSS the arm, centred over the
//       arm axis (x = 0). Default Ø60 clear hole, 10 mm radial section, so
//       Ø80 outside. Ring thickness along the arm = the clamp depth (20), so
//       the whole part has two flat Y faces.
//    b. Ring root is sunk 1.5 mm into the shell top (plate_bottom, the same
//       datum the rev10d mast column roots on) so the solids share material.
//    c. A tapered web fills under the ring's lower quadrants, from a 22 mm
//       footprint on the shell top out to the 45 deg points of the ring. It
//       widens the ring-to-shell throat and stops the ring ovalising.
//    d. Clamp-bolt access. The ring overhangs the ears, so the M3 cap heads
//       at x = +/-29.5 sit in a bay under the ring's lower quadrants. The
//       part computes the free height straight above the counterbore
//       (loop_clear, echoed at render) and asserts it exceeds loop_key_h, the
//       short arm of a 2.5 mm hex key. With the defaults it is ~30 mm. The
//       long arm of the key lies along X or Y - nothing is in its way there.
//
//  Load path
//    The TOP half cradles the arm from above, so when the airframe hangs from
//    the loop the load goes ring -> web -> shell -> arm top flat in bearing.
//    The two M3 clamp bolts only keep the bottom half on; they are not in the
//    lifting load path.
//
//  PRINT IT ON ITS SIDE. The part is a 20 mm extrusion along Y (plus the two
//  vertical bolt holes), so laid on either Y face it prints with no supports
//  and every wall vertical. Layers then lie in the X-Z plane, which puts the
//  ring's hoop tension IN the layers, not across them. Printed upright like
//  the other tops, the lower outside of the ring and the web are >45 deg
//  overhangs and would need support. The Ø3.5 through-holes and Ø5.9
//  counterbores become short horizontal holes, which print fine.
//
//  Hardware: unchanged, 2 x M3 through the top ears into the heat-set inserts
//  in the standard "bottom" half.
//
//  rev 12b
//    - Hoop 15 % smaller: clear hole Ø60 -> Ø51, outside Ø80 -> Ø71.
//    - Hoop raised 5 in (127 mm) on a 22 x 20 mm stem rooted in the shell
//      top. Ring bottom is now 151.5 above the joint, ring top 222.5, so the
//      part lying on its side needs a bed at least 223 mm long on one axis.
//      The web now flares out of the stem top instead of the shell top.
//    - Bolt access is no longer an issue (the ring is far above the ears)
//      but the loop_clear check is kept.
//    - Hanging load is pure tension in the stem (440 mm2 of section), fine.
//      Treat the stem as a handle with care: 127 mm of PLA/PETG lever on a
//      22 mm wide root will snap if the drone is swung sideways by the hoop.
//
//  Render:
//    openscad -o out.stl -D part=\"top_loop\" EFT_E616_arm_clamp_rev12.scad
//  part = "top_loop" | "top_tfmini" | "top_gps" | "top_wide" | "top_tab12" | "bottom"
// ============================================================================

// ---- rev 11 header, retained for the TFmini notes --------------------------
// ============================================================================
//  EFT E616  -  ARM SENSOR CLAMP,  rev 11
// ----------------------------------------------------------------------------
//  rev 11 adds part = "top_tfmini": the rev10 clamp + mast, carrying a
//  Benewake TFmini Plus on a VERTICAL mounting plate so the LiDAR looks
//  horizontally. For the FRONT-LEFT arm of an EFT E616P; it is the mirror of
//  the front-right GPS mast (rev10g).
//
//  Everything from rev 10 is kept verbatim - "top_gps", "top_wide",
//  "top_tab12" and "bottom" render exactly as before.
//
//  rev 11 changes (all confined to the new "top_tfmini" part)
//    a. +50 mm. rev10g's pad TOP face sat 84.7 mm above the z = 0 joint; the
//       new plate's TOP edge sits at 134.7 mm. Datum plane is unchanged
//       (z = plate_top = 28.5), so tf_rise = 106.2 vs rev10g's gps_rise 56.2.
//    b. Column 16.5 -> 20 mm. Tip deflection of a cantilever goes as L^3 and
//       stiffness as d^4, so doubling the free length costs ~8x; Ø20 buys
//       (20/16.5)^4 = 2.2x back. Net ~3.6x springier than rev10g, not 8x.
//    c. The round tape pad is replaced by a 42 x 27 x 5 vertical plate on a
//       lofted neck. Plate FRONT face is tangent to the column (x = +10 in
//       the build frame) so the mounting surface is flat and the neck's front
//       is one continuous vertical wall - no support needed anywhere.
//    d. TFmini Plus interface, from Benewake SJ-PM-TFmini Plus-T-01 A01,
//       Figure 4 "Constructional Drawing":
//         body            35 x 18.5 x 21 mm, R2 corners
//         lens face       the 35 x 18.5 face
//         mounting        2-M2 depth 4, on the face OPPOSITE the lenses
//         pattern         DIAGONALLY OPPOSED, 28 mm apart along the 35 axis
//                         and 11.5 mm apart along the 18.5 axis
//         cable           exits the middle of a 35 mm edge, perpendicular
//       The pattern is centrosymmetric, so the sensor can be fitted cable-up
//       or cable-down on the same two screws. Mount it cable-DOWN: the lead
//       then drops clear in front of the plate and hugs the mast.
//    e. 1 mm deep locating pocket, 35.8 x 19.3, R2.4. Two screws on a
//       diagonal cannot set the roll angle on their own - the pocket does.
//    f. tf_rot = 55 deg. rev10g sat at gps_pad_rot = 125. The two front arms
//       are mirror images about the airframe's fore-aft plane; in the clamp's
//       own frame that mirror is x -> -x, which maps an angle t to 180 - t.
//       180 - 125 = 55. tf_rot aims the BEAM (the plate's outward normal),
//       measured CCW about Z from +X, where +Y runs along the arm.
//
//  Hardware
//    2 x M2 x 8 socket head  (5 mm plate - 1 mm pocket = 4 mm of material,
//    so 4 mm of thread engagement - exactly the tapped depth. M2 x 6 also
//    fits with 2 mm engagement; do NOT use M2 x 10, it will bottom out.)
//    Clamp bolts are unchanged: 2 x M3 through the top ears into the
//    heat-set inserts in the bottom half.
//
//  If the sensor will not sit on the two screws, the diagonal is handed the
//  other way in your unit: set tf_diag = -1 and re-render. Nothing else moves.
//
//  Render:
//    openscad -o out.stl -D part=\"top_tfmini\" EFT_E616_arm_clamp_rev12.scad
//  part = "top_tfmini" | "top_gps" | "top_wide" | "top_tab12" | "bottom"
// ============================================================================

part = "top_loop";

/* [Arm] ---------------------------------------------------------------- */
arm_w     = 38;    // arm width  across flats
arm_h     = 39;    // arm height across flats
tf        = 15;    // top/bottom flat width
sf        = 18;    // side flat height
clearance = 0.40;  // print clearance around the arm

/* [Clamp body] --------------------------------------------------------- */
depth  = 20;       // clamp length along the arm axis (Y)
wall   = 6.5;
ear_w  = 12;
ear_h  = 15;       // full ear height, split 7.5 above / 7.5 below the joint

/* [Platform] ----------------------------------------------------------- */
plate_across = 40; // X
plate_along  = 25; // Y, measured from the clamp centreline out to the tip
plate_t      = 7;  // Z  (used by the tab12 tongue)
plate_t_wide = 5;  // Z  "top_wide" only - 2 mm thinner than rev9/v8 (was 7)
rib_t        = 4.5;

/* [M3 clamp bolts] ----------------------------------------------------- */
m3_clear  = 3.5;   // TOP: through-hole (proven fit from v8)
cb_d      = 5.9;   // TOP: socket-head counterbore dia  (M3 cap head is 5.5)
cb_depth  = 3.2;   // TOP: counterbore depth -> 4.3 mm of material left

// How the BOTTOM ear retains the bolt.
//   "insert" - M3 heat-set insert pocket, EXACTLY as measured in the original
//              BOTTOM_matching_v7 mesh. This is your existing proven hardware.
//   "hexnut" - captive M3 nut trap in the outer face instead (no insert needed).
bottom_retention = "insert";

ins_d        = 4.6;    // insert pocket dia, cut down from the Z=0 mating face
ins_depth    = 6.075;  // insert pocket depth   (both as-measured from v7)
ins_relief_d = 3.1;    // bolt runout below the insert
hex_af       = 5.7;    // "hexnut" only: M3 nut across-flats + print clearance
hex_depth    = 2.7;    // "hexnut" only: nut is 2.4 thick -> 4.8 mm left

/* [Overhang mounting - "top_wide"] ------------------------------------- */
m275_d     = 2.75;
m275_pitch = 8.5;    // centre-to-centre
m275_axis  = "x";    // "x" = pair sits across the plate width
                     // "y" = pair runs out along the overhang

/* [GPS platform - "top_gps"] ------------------------------------------- */
gps_base_disc   = false;   // rev10d: false = no base disc and no foot flare,
                           //         bare column straight off the clamp shell.
                           //         true = rev10c geometry (disc + flare).
gps_plate_shape = "round"; // "round" | "square" - NEO 3 Pro base is round
gps_plate_d     = 44;      // rev10: was 64. Radius 32 -> 22 mm. Disc only.
gps_plate_t     = 4;       // base disc thickness, and the height datum: the
                           //         gps_rise reference plane stays at
                           //         plate_bottom + gps_plate_t whether or not
                           //         the disc is actually drawn.
gps_access      = false;   // rev10: disc no longer reaches the clamp bolts,
                           //        so the Ø7 access slots are not needed
gps_access_d    = 7;       // clamp-bolt access: M3 cap head is Ø5.5
gps_access_len  = 10;      // slot runs this far inward from the bolt axis

/* [GPS mast - "top_gps", rev 10] --------------------------------------- */
gps_rise    = 56.2;  // rev10g: was 66.2 (rev10d/e/f), 76.2 (3 in) at rev10c.
                     // Datum plane (z = 28.5) -> pad TOP face.
gps_pad_d   = 54;    // tape pad at the top of the mast. r 27 (was 44 / r 22)
gps_pad_t   = 4;
gps_pad_rot = 125;   // pad AND cable notch clocked this many deg CCW about Z.
                     // 0 = notch points +X (clamp-bolt axis), as rev9 sat.
                     // 90 = notch points +Y, i.e. along the arm  (rev10d).
                     // rev10f: 125 = 90 - 325 mod 360, i.e. rev10d's notch
                     // turned 35 deg CCW. Pad is round, so this moves the
                     // notch only.  (rev10e was 55 - same angle, wrong way.)
mast_d      = 16.5;  // rev10d: was 19.5. 3 mm narrower (r 9.75 -> 8.25).
                     // Print solid, let infill set the weight
mast_foot_d = 38;    // flared root, gps_base_disc = true only
mast_foot_h = 10;    // flare height,  gps_base_disc = true only
mast_head_d = 46;    // flare back out under the pad (no support needed).
                     // Grown with the pad to keep the rim ledge at 4 mm.
mast_head_h = 15;    // rev10d: was 13. 44.5 deg from vertical at mast_d 16.5
                     // (13 mm would have been 48.6 deg - past the 45 deg limit)

/* [Cable notch - top pad] ---------------------------------------------- */
cable_notch   = true;
cable_notch_w = 8;    // GH-connector bundle + clearance
cable_notch_r = 17.5; // slot inner edge at r 13.5; 5.25 mm clear of the 16.5 shaft


/* [TFmini Plus sensor mast - "top_tfmini", rev 11] --------------------- */
// Beam aim. Measured CCW about Z from +X, with +Y running along the arm.
// This is the outward normal of the mounting plate, i.e. the direction the
// LiDAR looks. 55 = the mirror of rev10g's 125 (mirror is x -> -x, so
// t -> 180 - t) for the opposite front arm.
tf_rot        = 58;       // rev11b: 55 + 3 (CCW in plan = 3 deg to the LEFT
                          //   looking along the beam). Set 52 for 3 deg right.


// Height. rev10g's pad top face was at 84.7; +50 mm put the plate's TOP edge
// at 134.7 in rev11. rev11b adds a further 30 mm (3 cm) of post, so the top
// edge is at 164.7. Same datum plane as rev10 (plate_top = 28.5). All 30 mm
// goes into the straight column: tf_col_h 65.2 -> 95.2, neck and plate are
// untouched.
tf_rise       = 136.2;    // datum plane -> plate TOP edge  (84.7 - 28.5 + 80)

tf_mast_d     = 20;       // column dia. rev10g was 16.5; see header note (b)
tf_neck_h     = 18;       // lofted flare, column top -> plate bottom

/* [Mounting plate] ----------------------------------------------------- */
tf_plate_w    = 42;       // across the beam, horizontal
tf_plate_h    = 27;       // vertical
tf_plate_t    = 5;        // thickness along the beam
tf_corner_r   = 3;        // plate corner radius

/* [Benewake TFmini Plus - datasheet Figure 4] -------------------------- */
tf_body_w     = 35;       // along the face, the long axis
tf_body_h     = 18.5;     // along the face, the short axis
tf_body_r     = 2;        // R2 corners
tf_hole_long  = 28;       // hole pitch along the 35 axis
tf_hole_short = 11.5;     // hole pitch along the 18.5 axis
tf_m2_clear   = 2.4;      // M2 clearance through the plate
tf_m2_cb_d    = 0;        // optional head counterbore dia in the back face
tf_m2_cb_h    = 2;        //   (0 = none; plain through-hole, head sits proud)

tf_pocket     = 1.0;      // locating recess depth (0 = flat plate face)
tf_pocket_c   = 0.4;      // per-side clearance added to the body outline

// Handedness of the diagonal, looking ALONG the beam with Z up:
//   +1 : holes at UPPER-LEFT and LOWER-RIGHT   (as drawn in Figure 4)
//   -1 : the opposite diagonal
// Flip this if the sensor will not drop onto both screws.
tf_diag       = 1;

/* [Lifting loop - "top_loop", rev 12] ---------------------------------- */
// Ring stands in the X-Z plane, ACROSS the arm, centred over the arm axis.
// A rod through the loops on the two opposite side arms runs along those
// arms, so the airframe pivots freely in pitch about that line.
loop_id      = 51;    // clear inside diameter. rev12b: 60 * 0.85
loop_rad     = 10;    // ring radial section -> OD = loop_id + 2*loop_rad = 71
loop_raise   = 127;   // rev12b: ring bottom this far above the shell top datum
                      //         (plate_bottom). 127 = 5 in. 0 = rev12 geometry.
loop_stem_w  = 22;    // stem width in X; 22 is the most the shell's rounded
                      //         shoulder will hide at the root
loop_depth   = 20;    // ring thickness along the arm (Y). Keep = depth so the
                      // whole part has one flat Y face to print on.
loop_web     = true;  // tapered web under the lower quadrants (see header c)
loop_web_w   = 22;    // web footprint width where it leaves the stem
loop_web_drop= 20;    // web root sits this far below the ring bottom
loop_web_ang = 45;    // web meets the ring's outside this far below horizontal
loop_key_h   = 22;    // hex-key short arm the bolt access is asserted against

/* [Overhang mounting - "top_tab12"] ------------------------------------ */
tab_w       = 12;   // tongue width in X
tab_flare   = 3;    // length of the 40 -> 12 taper at the tab root
insert_d    = 4.0;  // M3 heat-set insert OD  (M3 x 5.0 x 4.0 kit size)
insert_len  = 5.2;  // pocket depth, measured up from the tab underside
insert_lead = 0.6;  // conical lead-in at the pocket mouth
insert_thru = 3.4;  // M3 shank clearance bored on through to the TOP face,
                    // so a bolt can drop in from above. 0 = blind pocket.
insert_cb_d = 0;    // optional cap-head recess in the top face (0 = none)
insert_cb_h = 3.2;

$fn = 64;

// ============================================================================
//  Arm profile and shell
// ============================================================================
module p2(e = 0){
 w = arm_w + e; h = arm_h + e; f = tf + e; s = sf + e;
 polygon([[-f/2, h/2],[ f/2, h/2],[ w/2, s/2],[ w/2,-s/2],
          [ f/2,-h/2],[-f/2,-h/2],[-w/2,-s/2],[-w/2, s/2]]);
}
module armvoid(){
 rotate([90,0,0]) linear_extrude(height = depth + 3, center = true) p2(clearance);
}
module shell(){
 difference(){
  rotate([90,0,0]) linear_extrude(height = depth, center = true) offset(r = wall) p2();
  armvoid();
 }
}

ow = arm_w + 2*wall;            // 51
oh = arm_h + 2*wall;            // 52
ex = ow/2 + ear_w/2 - 2;        // 29.5  - clamp bolt axis
ear_top = ear_h/2;              // 7.5

module ears(){
 for(s = [-1,1])
  translate([s*ex, 0, 0]) cube([ear_w, depth, ear_h], center = true);
}

// Half of (shell + ears), clipped at the Z=0 joint face.
module half(up = true){
 d = up ? 1 : -1;
 intersection(){
  union(){ shell(); ears(); }
  translate([0, 0, d*oh/2]) cube([ow + 40, depth + 2, oh], center = true);
 }
}

// ============================================================================
//  M3 clamp bolt features
// ============================================================================
module hexprism(af, h){
 // across-flats = af;  OpenSCAD sizes a $fn=6 cylinder by circumradius
 rotate([0,0,30]) cylinder(h = h, d = af/cos(30), $fn = 6);
}

module m3_bolts_top(){
 for(s = [-1,1]) translate([s*ex, 0, 0]){
  cylinder(h = 70, d = m3_clear, center = true);          // through-hole
  translate([0,0, ear_top - cb_depth])
   cylinder(h = cb_depth + 1, d = cb_d);                  // head counterbore
 }
}

module m3_bolts_bottom(){
 for(s = [-1,1]) translate([s*ex, 0, 0]){
  if (bottom_retention == "hexnut"){
   cylinder(h = 70, d = m3_clear, center = true);         // through-hole
   translate([0,0, -ear_top - 1])
    hexprism(hex_af, hex_depth + 1);                      // captive nut trap
  } else {
   cylinder(h = 70, d = ins_relief_d, center = true);     // bolt runout
   translate([0,0, -ins_depth])
    cylinder(h = ins_depth + 1, d = ins_d);               // heat-set insert pocket
  }
 }
}

// ============================================================================
//  Platform
// ============================================================================
plate_bottom = arm_h/2 + wall - 1.5;   // 24.5
plate_z      = plate_bottom + plate_t/2;
plate_y      = -plate_along/2;

body_edge = -depth/2;                  // -10, where the overhang starts
tip_y     = plate_y - plate_along/2;   // -25, outer tip
oh_mid    = (body_edge + tip_y)/2;     // -17.5
oh_len    = body_edge - tip_y;         // 15, free overhang length

module ribnode(x, y, z, r = 3){
 translate([x,y,z]) rotate([90,0,0]) cylinder(h = rib_t, d = 2*r, center = true);
}
// to_mast = false : v8/rev10c path - the rib runs straight in at constant Y
//                   and dies on the underside of a plate/disc at plate_bottom.
// to_mast = true  : rev10d path - there is no disc to land on, so the rib keeps
//                   climbing past plate_bottom and walks inboard in Y as it
//                   goes, so it lands ON the mast column instead of beside it.
//                   The last node sits inside the column and is swallowed.
module curved_rib(s = 1, y = 0, to_mast = false){
 pts = to_mast
  ? [[s*(ow/2 + 2),  y,       4,  4.8],
     [s*(ow/2 - 1),  y,      10,  4.5],
     [s*(ow/2 - 5),  y,      17,  4.0],
     [s*15,          y*0.90, 22,  3.8],
     [s*9,           y*0.55, 26,  3.4],
     [s*4,           y*0.25, 30,  3.0]]
  : [[s*(ow/2 + 2),            y,  4,                 4.8],
     [s*(ow/2 - 1),            y, 10,                 4.5],
     [s*(ow/2 - 5),            y, 17,                 4.0],
     [s*(plate_across/2 - 1),  y, plate_bottom - 1.5, 3.8],
     [s*13,                    y, plate_bottom,       3.4]];
 for(i = [0:len(pts)-2])
  hull(){ ribnode(pts[i][0],   pts[i][1],   pts[i][2],   pts[i][3]);
          ribnode(pts[i+1][0], pts[i+1][1], pts[i+1][2], pts[i+1][3]); }
}
module gussets(){
 for(s = [-1,1]) curved_rib(s, -(depth/2 - rib_t/2));
}
// "top_gps" plate extends fore AND aft, so brace both sides
module gussets_both(to_mast = false){
 for(s = [-1,1], y = [-1,1]) curved_rib(s, y*(depth/2 - rib_t/2), to_mast);
}

// Full-width 40 x 25 half-platform (v8 geometry), plate_t_wide thick.
// The underside stays at plate_bottom so the gussets still land flush - the
// 2 mm comes off the TOP face.
wide_z = plate_bottom + plate_t_wide/2;
module plate_wide(){
 translate([0, plate_y, wide_z]) cube([plate_across, plate_along, plate_t_wide], center = true);
}

// Flat GPS base disc centred on the clamp (Y = 0) so it overhangs evenly
// instead of cantilevering off one side. Underside stays at plate_bottom so
// the gussets land flush, same as the wide plate.
gps_z     = plate_bottom + gps_plate_t/2;
// Height datum for the mast. Still plate_bottom + gps_plate_t = 28.5 even when
// gps_base_disc is false, so rev10d heights stay directly comparable to rev10c.
plate_top = plate_bottom + gps_plate_t;          // 28.5
module disc(d, h, shape){
 if (shape == "square") cube([d, d, h], center = true);
 else                   cylinder(h = h, d = d, center = true, $fn = 128);
}
module plate_gps(){
 translate([0, 0, gps_z]) disc(gps_plate_d, gps_plate_t, gps_plate_shape);
}
// At gps_plate_d = 44 the disc stops at r = 22 and the bolt axes are at
// x = +/-29.5, so nothing roofs the cap heads. Kept for the old Ø64 disc.
module gps_access_holes(){
 for(s = [-1,1])
  hull() for(x = [ex, ex - gps_access_len])
   translate([s*x, 0, gps_z])
    cylinder(h = gps_plate_t + 4, d = gps_access_d, center = true);
}

// ---- 3 in mast -------------------------------------------------------------
// "3 inches above the clamp" is taken as: pad TOP face (the taped surface)
// sits gps_rise above the base-disc TOP face.
pad_top_z = plate_top + gps_rise;                       //  84.7  (was 94.7)
pad_bot_z = pad_top_z - gps_pad_t;                      //  80.7
// rev10d: with no disc and no foot flare the column starts at plate_bottom,
// i.e. 1.5 mm down inside the clamp shell (whose top flat is at z = 26), so the
// two solids share real material instead of meeting on a single plane.
shaft_z0  = gps_base_disc ? plate_top + mast_foot_h     //  38.5 (rev10c)
                          : plate_bottom;               //  24.5 (rev10d)
shaft_h   = pad_bot_z - mast_head_h - shaft_z0;         //  41.2

module gps_mast(){
 assert(shaft_h > 0, "gps_rise too small for mast_foot_h + mast_head_h");
 if (gps_base_disc){
  translate([0, 0, plate_bottom])
   cylinder(h = gps_plate_t, d = mast_foot_d);                     // root, in the disc
  translate([0, 0, plate_top])
   cylinder(h = mast_foot_h, d1 = mast_foot_d, d2 = mast_d);       // foot flare
 }
 translate([0, 0, shaft_z0])
  cylinder(h = shaft_h, d = mast_d);                               // column
 translate([0, 0, pad_bot_z - mast_head_h])
  cylinder(h = mast_head_h, d1 = mast_d, d2 = mast_head_d);        // head flare
}

// Tape pad, clocked gps_pad_rot about Z so its orientation is independent of
// the clamp.
module gps_pad(){
 rotate([0, 0, gps_pad_rot])
  translate([0, 0, pad_bot_z + gps_pad_t/2])
   disc(gps_pad_d, gps_pad_t, gps_plate_shape);
}

// Cable notch: a round-ended slot open at the pad rim, carried on down through
// the head flare to the top of the straight shaft, so the GPS lead drops
// vertically and then hugs the Ø16.5 column. Clocked with the pad.
notch_z0 = pad_bot_z - mast_head_h;                     // 65.7, top of shaft
module cable_notch_cut(){
 rotate([0, 0, gps_pad_rot])
  translate([0, 0, notch_z0 - 1])
   hull() for(r = [cable_notch_r, gps_pad_d/2 + mast_head_d])
    translate([r, 0, 0])
     cylinder(h = pad_top_z - notch_z0 + 2, d = cable_notch_w);
}

// 40 mm root over the clamp body, tapering to a 12 mm tongue over the overhang.
module plate_tab(){
 translate([0, body_edge/2, plate_z])
  cube([plate_across, -body_edge, plate_t], center = true);      // root, Y -10..0
 translate([0, oh_mid, plate_z])
  cube([tab_w, oh_len, plate_t], center = true);                 // tongue, Y -25..-10
 hull(){                                                         // 40 -> 12 flare
  translate([0, body_edge - 0.01, plate_z])
   cube([plate_across, 0.02, plate_t], center = true);
  translate([0, body_edge - tab_flare, plate_z])
   cube([tab_w, 0.02, plate_t], center = true);
 }
}

// ============================================================================
//  Overhang mounting features
// ============================================================================
module m275_holes(){
 for(s = [-1,1]){
  x = (m275_axis == "x") ? s*m275_pitch/2 : 0;
  y = (m275_axis == "x") ? oh_mid         : oh_mid + s*m275_pitch/2;
  translate([x, y, plate_z])
   cylinder(h = plate_t + 4, d = m275_d, center = true);
 }
}

module insert_pocket(){
 translate([0, oh_mid, plate_bottom - 0.01]){
  cylinder(h = insert_len, d = insert_d);                        // insert body
  cylinder(h = insert_lead, d1 = insert_d + 0.6, d2 = insert_d); // melt-in lead
 }
 // bore on through to the top face so an M3 bolt can enter from above
 if (insert_thru > 0)
  translate([0, oh_mid, plate_z])
   cylinder(h = plate_t + 4, d = insert_thru, center = true);
 if (insert_cb_d > 0)
  translate([0, oh_mid, plate_bottom + plate_t - insert_cb_h])
   cylinder(h = insert_cb_h + 1, d = insert_cb_d);
}

// ============================================================================
//  Parts
// ============================================================================
// The first gusset node is a dia 9.6 ball centred at z=4, so it hangs 0.8 mm
// below the z=0 mating plane (this was present in v8 and stopped the lower
// clamp seating flush). Everything the top half owns lives at z >= 0, so just
// trim the whole assembly at the joint.
module clip_at_joint(){
 intersection(){
  children();
  translate([0,0,300]) cube([400,400,600], center = true);   // keeps 0 <= z <= 600
  // rev12b: was 200 tall, which lopped the top off the raised loop (z 222.5)
 }
}

module top_wide(){
 difference(){
  clip_at_joint() union(){ half(true); plate_wide(); gussets(); }
  m3_bolts_top();
  m275_holes();
 }
}

module top_tab12(){
 difference(){
  clip_at_joint() union(){ half(true); plate_tab(); gussets(); }
  m3_bolts_top();
  insert_pocket();
 }
}

module top_gps(){
 difference(){
  clip_at_joint() union(){
   half(true);
   if (gps_base_disc) plate_gps();
   gussets_both(!gps_base_disc);
   if (gps_rise > 0){ gps_mast(); gps_pad(); }
  }
  m3_bolts_top();
  if (gps_access) gps_access_holes();
  if (gps_rise > 0 && cable_notch) cable_notch_cut();
 }
}

// ============================================================================
//  TFmini Plus mast  -  "top_tfmini", rev 11
// ----------------------------------------------------------------------------
//  Built in a local frame with the BEAM along +X, then clocked tf_rot about Z.
//  The plate's FRONT face (the mounting surface) is tangent to the column, at
//  x = tf_face_x, so that face and the whole front of the neck are one flat
//  vertical wall. Looking along +X with +Z up, page-right is -Y: that is the
//  view Figure 4 draws, so the diagonal maps straight across.
// ============================================================================
tf_face_x    = tf_mast_d/2;                    //  10   mounting surface
tf_plate_tz  = plate_top + tf_rise;            // 134.7 plate TOP edge
tf_plate_bz  = tf_plate_tz - tf_plate_h;       // 107.7 plate bottom edge
tf_plate_cz  = (tf_plate_tz + tf_plate_bz)/2;  // 121.2 plate / sensor centre
tf_col_top   = tf_plate_bz - tf_neck_h;        //  89.7 top of the straight column
tf_col_h     = tf_col_top - plate_bottom;      //  65.2 (rooted 1.5 mm into the shell)

// Rounded slab lying in the Y-Z plane, thickness along X, back face at x0.
module tf_slab(x0, t, w, h, r, zc){
 hull() for(a = [-1,1], b = [-1,1])
  translate([x0, a*(w/2 - r), zc + b*(h/2 - r)])
   rotate([0,90,0]) cylinder(h = t, r = r, $fn = 48);
}

module tf_plate(){
 tf_slab(tf_face_x - tf_plate_t, tf_plate_t,
         tf_plate_w, tf_plate_h, tf_corner_r, tf_plate_cz);
}

// Loft the Ø tf_mast_d column up into the back of the plate. The target slice
// is taken tf_corner_r above the plate's bottom edge so the hull stays inside
// the plate's rounded outline and the two solids interpenetrate.
// Back wall rises 15 mm over 21 mm = 35.5 deg from vertical, narrowing as it
// climbs, so it is self-supporting; the front stays a vertical plane at
// x = tf_face_x.
module tf_neck(){
 hull(){
  translate([0, 0, tf_col_top - 0.01])
   cylinder(h = 0.01, d = tf_mast_d, $fn = 96);
  translate([tf_face_x - tf_plate_t/2, 0, tf_plate_bz + tf_corner_r])
   cube([tf_plate_t, tf_plate_w, 0.01], center = true);
 }
}

// Straight column, rooted 1.5 mm inside the clamp shell (shell top flat is at
// z = 26, plate_bottom is 24.5) so the two solids share real material.
module tf_column(){
 translate([0, 0, plate_bottom]) cylinder(h = tf_col_h, d = tf_mast_d, $fn = 96);
}

// Locating recess for the sensor body, cut into the plate face.
module tf_pocket_cut(){
 if (tf_pocket > 0)
  tf_slab(tf_face_x - tf_pocket, tf_pocket + 1,
          tf_body_w  + 2*tf_pocket_c,
          tf_body_h  + 2*tf_pocket_c,
          tf_body_r  + tf_pocket_c, tf_plate_cz);
}

// 2 - M2, diagonally opposed. s = +1 is the UPPER hole: looking along the
// beam that is page-LEFT, and page-left is +Y, hence the tf_diag*(+long/2).
module tf_m2_holes(){
 for(s = [-1,1])
  translate([tf_face_x - tf_plate_t - 1,
             s*tf_diag*tf_hole_long/2,
             tf_plate_cz + s*tf_hole_short/2]){
   rotate([0,90,0]) cylinder(h = tf_plate_t + 2, d = tf_m2_clear, $fn = 32);
   if (tf_m2_cb_d > 0)
    rotate([0,90,0]) cylinder(h = tf_m2_cb_h + 1, d = tf_m2_cb_d, $fn = 32);
  }
}

// Everything that has to be clocked with the beam.
module tf_head()     { tf_neck(); tf_plate(); }
module tf_head_cuts(){ tf_pocket_cut(); tf_m2_holes(); }

module top_tfmini(){
 assert(tf_col_h > 0, "tf_rise too small for tf_neck_h + tf_plate_h");
 difference(){
  clip_at_joint() union(){
   half(true);
   gussets_both(true);                 // rev10d ribs - they climb onto the column
   tf_column();
   rotate([0, 0, tf_rot]) tf_head();
  }
  m3_bolts_top();
  rotate([0, 0, tf_rot]) tf_head_cuts();
 }
}

// ============================================================================
//  Lifting loop  -  "top_loop", rev 12
// ----------------------------------------------------------------------------
//  Drawn as a 2D profile in the X-Z plane and extruded loop_depth along Y,
//  exactly as the shell is, so the part is one flat-faced slab.
// ============================================================================
loop_ro    = loop_id/2 + loop_rad;                 //  35.5 outer radius
loop_sz0   = plate_bottom - 2;                     //  22.5 stem root, buried in the shell
loop_bot   = plate_bottom + loop_raise;            // 151.5 ring bottom (outside)
loop_zc    = loop_bot + loop_ro;                   // 187   ring centre
loop_top_z = loop_zc + loop_ro;                    // 222.5 top of the part
loop_wx    = loop_ro*cos(loop_web_ang);            //  25.1 web tip, x
loop_wz    = loop_zc - loop_ro*sin(loop_web_ang);  // 161.9 web tip, z
loop_wz0   = max(loop_bot - loop_web_drop, loop_sz0); // 131.5 web root

// Height of the lowest ring/web material straight above a point at |x|.
// Both the web's lower edge and the ring's lower surface rise with |x|, so
// the tightest spot over a bolt is its INNER counterbore edge.
function loop_web_z(x)  = loop_wz0 + (x - loop_web_w/2) * (loop_wz - loop_wz0)/(loop_wx - loop_web_w/2);
function loop_ring_z(x) = loop_zc - sqrt(loop_ro*loop_ro - x*x);
function loop_surf_z(x) =
   (x < loop_stem_w/2)                             ? loop_sz0
 : (loop_web && x <  loop_web_w/2)                 ? loop_wz0
 : (loop_web && x <= loop_wx)                      ? loop_web_z(x)
 : (x < loop_ro)                                   ? loop_ring_z(x)
 :                                                   1e9;
loop_clear = loop_surf_z(ex - cb_d/2) - ear_top;   // ~30 mm free above the cap head

module loop_2d(){
 difference(){
  union(){
   translate([0, loop_zc]) circle(r = loop_ro, $fn = 240);
   translate([-loop_stem_w/2, loop_sz0])                       // stem
    square([loop_stem_w, loop_zc - loop_sz0]);
   if (loop_web) hull(){
    translate([-loop_web_w/2, loop_wz0]) square([loop_web_w, 0.01]);
    for(s = [-1,1]) translate([s*loop_wx, loop_wz]) circle(r = 0.3, $fn = 12);
   }
  }
  translate([0, loop_zc]) circle(r = loop_id/2, $fn = 240);
 }
}
module loop(){
 rotate([90,0,0]) linear_extrude(height = loop_depth, center = true) loop_2d();
}

module top_loop(){
 echo(str("top_loop: ring OD ", 2*loop_ro, " / ID ", loop_id,
          ", top of part z = ", loop_top_z,
          ", free height above clamp-bolt head = ", loop_clear, " mm"));
 assert(loop_clear >= loop_key_h,
        "lifting loop roofs the clamp bolts - raise loop_id, shrink loop_web_w, or lower loop_key_h");
 difference(){
  clip_at_joint() union(){ half(true); loop(); }
  m3_bolts_top();
 }
}

module bottom(){
 difference(){
  half(false);
  m3_bolts_bottom();
 }
}

if      (part == "top_loop")   top_loop();
else if (part == "top_tfmini") top_tfmini();
else if (part == "top_wide")  top_wide();
else if (part == "top_tab12") top_tab12();
else if (part == "top_gps")   top_gps();
else if (part == "bottom")    bottom();
else                          echo("set part to top_loop | top_tfmini | top_wide | top_tab12 | top_gps | bottom");
