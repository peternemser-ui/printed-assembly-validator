// =====================================================================
// MAGBIRD - NOSE FAIRING  (print 1, optional)  rev 2-AI
// =====================================================================
// Hollow ogive that slips over the front of the boxy fluxgate so the bird
// trails cleanly nose-first instead of fluttering edge-on.  Friction/tape fit
// over the sensor front; non-structural.
//
// PRINT  Base DOWN (open mouth on the bed, tip up).  The closing cone bridges
//        fine; NO supports needed.  3 walls.
// TUNE   NOSE_SOCKET_W to your sensor's front cross-section (32 mm + clr).
//        NOSE_LEN/NOSE_BASE set the fineness ratio (longer = lower drag).
//
// rev 2-AI (2026-06-30): rebuilt the shell with rotate_extrude so it is one
//   clean watertight body (rev 1's stacked-disc hollow left disconnected
//   slivers - CGAL reported 4 volumes).  The base is now SOLID-walled for the
//   socket depth so the square pocket truly grips the sensor, and NOSE_BASE is
//   sized to fully contain the square socket (no breached corners at the rim).
//   Peter Freedman / AuPt Industries.
// =====================================================================
include <magbird_common_AI.scad>


/* [Nose fairing] */
NOSE_BASE     = 52;        // base diameter - must clear the socket's diagonal
NOSE_LEN      = 85;        // ogive length
NOSE_WALL     = 2.4;
NOSE_SOCKET_W = 33.2;      // square socket that slips over the sensor front
NOSE_SOCKET_D = 18;        // socket depth (the grip length, base stays solid)


// elliptical ogive solid: base at x=0, tip at x=+len, axis along +X
module ogive(base, len) {
    rotate([0,90,0])
        rotate_extrude()
            polygon(concat(
                [[0,0]],
                [for (i=[0:1:48])
                    let(x = i*len/48)
                        [ max(base/2 * sqrt(max(1 - (x/len)^2, 0)), 0.05), x ] ],
                [[0,len]]
            ));
}

module nose() {
    difference() {
        ogive(NOSE_BASE, NOSE_LEN);

        // hollow only the forward cone (above the gripping socket) for weight;
        // the inner ogive follows the same curve offset inward, clipped so the
        // base NOSE_SOCKET_D stays solid around the square pocket.  Shorter
        // length keeps a solid cap at the tip.
        intersection() {
            ogive(NOSE_BASE - 2*NOSE_WALL, NOSE_LEN - 3);
            translate([NOSE_SOCKET_D, -NOSE_BASE, -NOSE_BASE])
                cube([NOSE_LEN, 2*NOSE_BASE, 2*NOSE_BASE]);
        }

        // square socket at the base - slips over and grips the sensor front
        translate([-e, -NOSE_SOCKET_W/2, -NOSE_SOCKET_W/2])
            cube([NOSE_SOCKET_D + e, NOSE_SOCKET_W, NOSE_SOCKET_W]);
    }
}

nose();
