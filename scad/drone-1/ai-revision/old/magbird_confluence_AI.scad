// =====================================================================
// MAGBIRD - CONFLUENCE PLATE  (print 1)       rev 2-AI
// =====================================================================
// Vertical triangle where the two bridle legs (bottom corners) and the main
// cord (apex) meet.  The apex hole carries the NON-FERROUS SWIVEL that stops
// drone yaw from spinning the bird.
//
// PRINT  Flat on the bed as modelled (53 x 6 x 55).  5 walls / 50% infill -
//        this is a single-point load path for the whole bird.
// TUNE   CONF_BASE = fore/aft bridle hole span; CONF_H = apex height.
//        CONF_HOLE for your cord/swivel; raise CONF_EDGE for more margin.
//
// rev 2-AI: holes were inset CONF_EDGE in X/Y from each corner, which gave
//   almost no PERPENDICULAR clearance to the slanted edges - the apex hole was
//   sliced open and the two base holes sat ~0.1 mm from the side wall.  Holes
//   are now placed on each corner's ANGLE BISECTOR and inset by the true
//   perpendicular clearance (hole radius + CONF_EDGE wall), so every hole keeps
//   a full CONF_EDGE of material to BOTH adjacent edges at any corner angle.
// =====================================================================
include <magbird_common_AI.scad>


/* [Confluence plate] */
CONF_BASE = 60;            // base width (outer triangle base)
CONF_H    = 64;            // height base -> apex
CONF_T    = 6.0;           // plate thickness
CONF_HOLE = 6.5;           // the three cord/swivel bores
CONF_EDGE = 4;             // PERPENDICULAR material wall around each hole


// inward angle-bisector hole placement: at corner P (neighbours A,B) inset along
// the bisector so the hole centre clears each edge by clr (= radius + wall).
function _unit(v) = v / norm(v);
function _bisector_pt(P, A, B, clr) =
    let (d1 = _unit(A - P),
         d2 = _unit(B - P),
         bis = _unit(d1 + d2),
         sinHalf = sqrt((1 - (d1 * d2)) / 2))   // d1*d2 = dot product
    P + bis * (clr / sinHalf);


module confluence() {
    pts = [[-CONF_BASE/2,0],[CONF_BASE/2,0],[0,CONF_H]];
    clr = CONF_HOLE/2 + CONF_EDGE;              // perpendicular centre->edge dist
    holes = [_bisector_pt(pts[0], pts[1], pts[2], clr),   // fore bridle leg
             _bisector_pt(pts[1], pts[0], pts[2], clr),   // aft bridle leg
             _bisector_pt(pts[2], pts[0], pts[1], clr)];  // swivel / main cord
    rotate([90,0,0]) translate([0,0,-CONF_T/2])
    difference() {
        linear_extrude(CONF_T) offset(r=6) offset(r=-6) polygon(pts);
        for (h = holes)
            translate([h[0], h[1], -e]) cylinder(d=CONF_HOLE, h=CONF_T+2*e);
        translate([0, CONF_H*0.42, -e])
            cylinder(d=CONF_BASE*0.34, h=CONF_T+2*e);   // lightening window
        translate([0, CONF_H*0.16, CONF_T-0.8]) linear_extrude(1.0)
            text("AuPt", size=4.5, font=BRAND_FONT,
                 halign="center", valign="center");
    }
}

confluence();
