// =====================================================================
// MAGBIRD - BRIDLE YOKE  (print 2)            rev 2-AI
// =====================================================================
// Split-collar clamp on a 26 mm spine tube with a raised cord eye.  TWO of
// these go fore & aft of the bird's CG -> a 2-leg bridle in the pitch plane
// that keeps the bird LEVEL; the high eye keeps it roll-stable (apex above CG).
//
// PRINT  Ears DOWN / eye UP, as modelled (tall, ~119 mm).  5 mm brim, 4-5
//        walls (carries the full bird weight in tension up the cord).  The
//        eye ring bridges; light support only if the top overhang sags.
// TUNE   PYLON_H sets bridle height; EYE_ID for your cord+thimble.  Clamp
//        conventions are in magbird_common_AI.scad.
// =====================================================================
include <magbird_common_AI.scad>


/* [Yoke clamp] */
YOKE_LEN = 46;             // grip length along the tube (~1.8x OD)

/* [Pylon + cord eye] */
PYLON_H       = 72;        // eye-post height above the collar OD
PYLON_TX      = 14;        // post thickness along X (tube axis)
PYLON_TY      = 11;        // post thickness along Y
EYE_OD        = 17;        // cord eye outer
EYE_ID        = 6.5;       // cord eye bore (4 mm cord + knot/thimble)
EYE_T         = 9;         // eye thickness (along Y)
PYLON_LIGHTEN = true;      // window through the post


module yoke() {
    od = collar_od(TUBE_MAIN);
    difference() {
        union() {
            split_collar(TUBE_MAIN, YOKE_LEN);
            // pylon rising from the +Z crown to the eye
            hull() {
                translate([0,0,od/2-2]) rrect(PYLON_TX+6, PYLON_TY+4, 2, 2);
                translate([0,0,od/2+PYLON_H-EYE_OD/2])
                    rrect(PYLON_TX, PYLON_TY, 2, 2);
            }
            translate([0,0,od/2+PYLON_H]) eye(EYE_OD, EYE_ID, EYE_T);
        }
        if (PYLON_LIGHTEN)
            translate([0,0,od/2+PYLON_H*0.46]) rotate([90,0,0])
                hull() for (dz=[-1,1])
                    translate([0, dz*PYLON_H*0.18, -PYLON_TY])
                        cylinder(d=PYLON_TX-7, h=2*PYLON_TY, $fn=40);
        // branding engraved into the +Y pylon face.  Start OUTSIDE the
        // (tapered) face and cut ~1.1 mm in so it actually breaks the surface -
        // the rev-2 placement sat fully inside the post, leaving the logo
        // invisible and 4 sealed letter-voids trapped in the print.
        translate([0, PYLON_TY/2 + 1.5, od/2+PYLON_H*0.72]) rotate([90,0,0])
            linear_extrude(2.05)
                mirror([1,0,0])   // extrude faces -Y (away from a +Y viewer) -> mirror so it reads
                text("AuPt", size=4.5, font=BRAND_FONT,
                     halign="center", valign="center");
    }
}

yoke();
