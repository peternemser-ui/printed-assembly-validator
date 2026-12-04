// ============================================================================
//  EFT E616  -  ARM SENSOR CLAMP,  rev 10
// ----------------------------------------------------------------------------
//  Derived from EFT_E616_V8_EDITABLE.scad (top) and EFT_E616_BOTTOM_matching_v7
//  (bottom, re-authored parametrically - the v7 mesh had no source).
//
//  Changes vs v7 / v8
//    1. M3 clamp bolts are now captive:
//         TOP    ear - counterbore so the socket head sits flush
//         BOTTOM ear - hex trap so the nut cannot spin (no wrench needed)
//    2. TOP "wide" version   - 2 x M2.75 holes on the overhang, 8.5 mm pitch
//    3. TOP "tab12" version  - overhang narrowed to a 12 mm tongue carrying a
//                              single M3 heat-set insert in its underside
//    4. TOP "gps" version    - flat disc centred on the clamp for a CUAV
//                              NEO 3 Pro (Ø60 x 16 puck, 33 g) stuck down with
//                              double-sided tape. Gussets mirrored to the rear.
//
//  Changes vs rev 9  (rev 10, "top_gps" only - clamp body is untouched)
//    a. Base disc Ø64 -> Ø44  (radius cut 10 mm, per request)
//    b. Bolt-access holes deleted. At r = 22 the disc no longer roofs the
//       clamp bolts at x = +/-29.5, so the M3 cap heads are open from above.
//    c. New mast: Ø26 column on a flared foot raises a Ø44 tape pad so its
//       TOP face sits 76.2 mm (3 in) above the base-disc top face.
//    d. Pad is clocked gps_pad_rot (90 deg) about Z relative to the clamp.
//    e. rev10b: pad Ø44 -> Ø54, head flare Ø40 -> Ø46, and a cable notch
//       cut through the pad rim + head flare at the 90 deg position (+Y,
//       along the arm) measured from where rev9 sat.
//    f. rev10c: mast column Ø26 -> Ø19.5 (25% narrower). Foot flare, head
//       flare, base disc and pad are unchanged, so the only effect is a
//       slimmer straight section and a steeper head-flare cone.
//    g. rev10d: base disc AND foot flare deleted (gps_base_disc = false). The
//       mast is now a bare column straight off the clamp shell, rooted 1.5 mm
//       into it at z = plate_bottom. Set gps_base_disc = true for rev10c.
//       Column Ø19.5 -> Ø16.5 (3 mm narrower, per request).
//       gps_rise 76.2 -> 66.2 (10 mm shorter). The datum plane is unchanged
//       (z = 28.5, where the old disc top face was), so the pad top drops
//       104.7 -> 94.7 - exactly 1 cm, and overall part height 104.7 -> 94.7.
//       Gussets re-aimed: with no disc to land on they now sweep in AND
//       inboard in Y so they merge into the Ø16.5 column. At the old
//       y = +/-7.75 rib plane that column is only 5.7 mm wide, so a
//       straight-in rib would have ended in mid-air.
//       mast_head_h 13 -> 15 to hold the head flare at 44.5 deg from vertical;
//       at 13 mm the narrower column made it 48.6 deg, an unprintable
//       overhang.
//    h. rev10e: cable notch re-clocked 325 deg from where rev10d put it, taking
//       rev10d's notch as the 0 deg datum. rev10d sat at gps_pad_rot = 90.
//       rev10e read the 325 as CCW -> 90 + 325 = 415 = 55 deg. Wrong way.
//    i. rev10f: same 325 deg, taken the other way round (CW in the model's
//       frame) -> 90 - 325 = -235 = 125 deg, i.e. the notch swings 35 deg CCW
//       off rev10d instead of 35 deg CW. Nothing else changed - the pad is
//       round, so only the notch moves. Set gps_pad_rot = 90 for rev10d.
//    j. rev10g: gps_rise 66.2 -> 56.2, another 10 mm off the stem. The datum
//       plane (z = 28.5) and the clamp are untouched, so the pad TOP face
//       drops 94.7 -> 84.7 and overall part height goes with it. Only the
//       straight column gets shorter: shaft_h 51.2 -> 41.2. Head flare, pad,
//       notch and gussets are unchanged.
//
//  Render:
//    openscad -o out.stl -D part=\"top_gps\" EFT_E616_arm_clamp_rev9.scad
//  part = "top_wide" | "top_tab12" | "top_gps" | "bottom"
// ============================================================================

part = "top_gps";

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
  translate([0,0,100]) cube([400,400,200], center = true);   // keeps z >= 0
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

module bottom(){
 difference(){
  half(false);
  m3_bolts_bottom();
 }
}

if      (part == "top_wide")  top_wide();
else if (part == "top_tab12") top_tab12();
else if (part == "top_gps")   top_gps();
else if (part == "bottom")    bottom();
else                          echo("set part to top_wide | top_tab12 | top_gps | bottom");
