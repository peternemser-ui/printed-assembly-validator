// =====================================================================
// MAGBIRD - DRONE ANCHOR + WEAK LINK  (print 1)  rev 1-AI
// =====================================================================
// Mounts to the drone belly and takes the top of the main cord.  The WEAK-LINK
// bridge is sacrificial: a snagged bird shears the link instead of pulling the
// drone out of the sky.  Adapt the 4 mount holes to your frame.
//
// SAFETY  Tune ANC_WEAK_W (or thread a known weak link - fishing line of a
//   rated breaking strain - through the two weak-link holes) so it parts ABOVE
//   the bird's static weight + swing load but WELL BELOW the drone's safe pull.
//   Bench-test the break load before flying.
//
// PRINT  Flat on the bed.  5 walls (safety part).
// =====================================================================
include <magbird_common_AI.scad>


/* [Anchor] */
ANC_W      = 46;
ANC_L      = 60;
ANC_T      = 6.0;
ANC_HOLE   = 4.5;          // M4 mount holes
ANC_EYE_ID = 7;            // main cord eye
ANC_WEAK_W = 3.0;          // sacrificial bridge width (see SAFETY note)


module anchor() {
    difference() {
        union() {
            rrect(ANC_W, ANC_L, ANC_T, 5);
            translate([0, -ANC_L/2, 0]) rotate([90,0,0])
                translate([0,0,-6]) cylinder(d=16, h=6);     // downward eye lug
        }
        // 4 mount holes
        for (sx=[-1,1]) for (sy=[-1,1])
            translate([sx*(ANC_W/2-8), sy*(ANC_L/2-9), -e])
                cylinder(d=ANC_HOLE, h=ANC_T+2*e);
        // main cord eye through the lug
        translate([0, -ANC_L/2-6-e, -ANC_T/2]) rotate([-90,0,0])
            cylinder(d=ANC_EYE_ID, h=8);
        // weak-link: two holes + a thin bridge between them
        translate([0, ANC_L/2-9, -e]) {
            translate([-ANC_W/4,0,0]) cylinder(d=6, h=ANC_T+2*e);
            translate([ ANC_W/4,0,0]) cylinder(d=6, h=ANC_T+2*e);
            cube([ANC_W/2, ANC_WEAK_W, ANC_T+2*e], center=true);
        }
        translate([0, 2, ANC_T-0.8]) linear_extrude(1.0)
            text(BRAND, size=4, font=BRAND_FONT, halign="center", valign="center");
    }
}

anchor();
