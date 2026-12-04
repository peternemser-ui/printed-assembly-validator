// =====================================================================
// Internal Mount Table  (rev 01-AI)
// =====================================================================
// A three-sided rectangular "table": a flat top with two side plates
// hanging off opposite ends.  No bottom, no end walls.  Printed on the
// Bambu A2L in PETG-CF.
//
// All dimensions are OUTSIDE dimensions:
//
//   TOP_LEN    41.22  length of the top (X)
//   TOP_WID    43.00  width of the top (Y)  - sides span this full width
//   SIDE_DEPTH 38.00  height of the side plates from the top's outer
//                     face to their free edge (Z)
//   WALL        3.00  thickness of the top and both sides
//
// Modelled in PRINT ORIENTATION: the top lies flat on the build plate
// (Z = 0) and the two sides rise straight up as walls.  Nothing
// overhangs, so it prints with no supports.  In use it is flipped so
// the top is up and the sides hang down.
//
// SIDES_ALONG selects which ends carry the side plates:
//   "length" (default) - sides at X = 0 and X = TOP_LEN, each plate is
//                        TOP_WID wide.  Clear opening between them is
//                        TOP_LEN - 2*WALL = 35.22 mm.
//   "width"            - sides at Y = 0 and Y = TOP_WID, each plate is
//                        TOP_LEN wide.  Clear opening is 37.00 mm.
//
// INNER_FILLET adds a small radius on the two inside corners where the
// sides meet the top.  Layer lines run parallel to the bed, so those
// corners are the weak point if the sides get pried apart; 1.5 mm is a
// sensible value if the clear span can afford it.  0 = sharp corners.
// =====================================================================

TOP_LEN      = 41.22;
TOP_WID      = 43.00;
SIDE_DEPTH   = 38.00;
WALL         = 3.00;
SIDES_ALONG  = "length";   // "length" or "width"
INNER_FILLET = 0;          // mm, 0 for none

$fn = 48;
EPS = 0.01;

module table() {
    // Work in a local frame where the sides are always at the X ends,
    // then rotate for the "width" option.
    span = (SIDES_ALONG == "length") ? TOP_LEN : TOP_WID;   // X in local frame
    wide = (SIDES_ALONG == "length") ? TOP_WID : TOP_LEN;   // Y in local frame

    module body() {
        union() {
            // top plate on the bed
            cube([span, wide, WALL]);
            // side plates
            cube([WALL, wide, SIDE_DEPTH]);
            translate([span - WALL, 0, 0])
                cube([WALL, wide, SIDE_DEPTH]);
            // optional inside corner fillets
            if (INNER_FILLET > 0) {
                r = INNER_FILLET;
                for (x = [WALL, span - WALL - r]) {
                    translate([x, 0, WALL])
                        difference() {
                            cube([r, wide, r]);
                            translate([(x == WALL) ? r : 0, -EPS, r])
                                rotate([-90, 0, 0])
                                    cylinder(r = r, h = wide + 2 * EPS);
                        }
                }
            }
        }
    }

    if (SIDES_ALONG == "length")
        body();
    else
        translate([TOP_LEN, 0, 0]) rotate([0, 0, 90]) body();
}

table();
