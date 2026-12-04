// =====================================================================
// Internal Mount Table  (rev 02-AI)
// =====================================================================
// A three-sided rectangular "table": a flat top with two side plates
// (legs) hanging off opposite ends.  No bottom, no end walls.  Printed
// on the Bambu A2L in PETG-CF.
//
// rev 02 (2026-09-30, user request): the legs now sit on the WIDTH
//      ends and the width is specified as the INSIDE clear span
//      between the legs, 42.00 mm.  With 3 mm walls the outside width
//      is 48.00 mm.  rev 01 had the legs on the length ends and a
//      43 mm outside width.
//
// Dimensions:
//
//   TOP_LEN     41.22  outside length of the top (X).  The legs are
//                      this wide.
//   INSIDE_WID  42.00  clear span between the two legs (Y, inside)
//   TOP_WID     48.00  outside width = INSIDE_WID + 2*WALL (derived)
//   SIDE_DEPTH  38.00  outside height from the top's outer face to the
//                      free edge of the legs (Z)
//   WALL         3.00  thickness of the top and both legs
//
// Modelled in PRINT ORIENTATION: the top lies flat on the build plate
// (Z = 0) and the two legs rise straight up as walls.  Nothing
// overhangs, so it prints with no supports.  Flip it over in use.
//
// INNER_FILLET adds a small radius on the two inside corners where the
// legs meet the top.  Layer lines run parallel to the bed, so those
// corners are the weak point if the legs get pried apart; 1.5 mm is a
// sensible value if the clear span can afford it.  0 = sharp corners.
// =====================================================================

TOP_LEN      = 41.22;
INSIDE_WID   = 42.00;
SIDE_DEPTH   = 38.00;
WALL         = 3.00;
INNER_FILLET = 0;          // mm, 0 for none

TOP_WID = INSIDE_WID + 2 * WALL;   // 48.00

$fn = 48;
EPS = 0.01;

echo(str("Outside: ", TOP_LEN, " x ", TOP_WID, " x ", SIDE_DEPTH,
         "   Inside span between legs: ", INSIDE_WID,
         "   Inside height under top: ", SIDE_DEPTH - WALL));

module table() {
    union() {
        // top plate on the bed
        cube([TOP_LEN, TOP_WID, WALL]);
        // legs at the Y ends, each TOP_LEN wide
        cube([TOP_LEN, WALL, SIDE_DEPTH]);
        translate([0, TOP_WID - WALL, 0])
            cube([TOP_LEN, WALL, SIDE_DEPTH]);
        // optional inside corner fillets
        if (INNER_FILLET > 0) {
            r = INNER_FILLET;
            // fillet against the near leg (Y = WALL)
            translate([0, WALL, WALL])
                difference() {
                    cube([TOP_LEN, r, r]);
                    translate([-EPS, r, r])
                        rotate([0, 90, 0])
                            cylinder(r = r, h = TOP_LEN + 2 * EPS);
                }
            // fillet against the far leg (Y = TOP_WID - WALL)
            translate([0, TOP_WID - WALL - r, WALL])
                difference() {
                    cube([TOP_LEN, r, r]);
                    translate([-EPS, 0, r])
                        rotate([0, 90, 0])
                            cylinder(r = r, h = TOP_LEN + 2 * EPS);
                }
        }
    }
}

table();
