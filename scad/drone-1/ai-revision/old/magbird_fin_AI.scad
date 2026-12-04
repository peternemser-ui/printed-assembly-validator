// =====================================================================
// MAGBIRD - TAIL FIN  (print 4)               rev 2-AI
// =====================================================================
// One cruciform tail feather (your "wing").  Four of these weathervane the
// bird nose-into-wind and aerodynamically DAMP the pendulum swing.  Plugs
// into magbird_fin_hub via the root tongue + an M3 nylon cross-pin.
//
// PRINT  FLAT on the bed (large face down).  4 walls; fast.  Thin tapered
//        aero blade - no support needed.
// TUNE   FIN_SPAN / FIN_ROOT = fin AREA (more = more swing damping + yaw
//        authority, but more wind weathercocking).  FIN_SWEEP = rake.
//        The tongue (FIN_TONGUE_*, FIN_T) is the HUB INTERFACE and lives in
//        magbird_common_AI.scad - keep it identical to the hub.
//
// rev 2-AI (2026-06-30): CENTER the root tongue on the blade mid-plane so it
//   seats centred in the hub slot and the cross-pin hole (which is centred on
//   the blade) lines up with the hub pin.  Added "AuPt" branding.  Peter
//   Freedman / AuPt Industries.
// =====================================================================
include <magbird_common_AI.scad>


/* [Fin aero shape] */
FIN_SPAN    = 100;         // root -> tip
FIN_ROOT    = 135;         // root chord (along the tube axis)
FIN_TIP     = 62;          // tip chord
FIN_SWEEP   = 55;          // leading-edge sweep (tip LE moved aft)
FIN_LIGHTEN = true;


module fin_2d() {
    polygon([
        [0, 0],
        [FIN_ROOT, 0],
        [FIN_SWEEP + FIN_TIP, FIN_SPAN],
        [FIN_SWEEP, FIN_SPAN],
    ]);
}

module fin() {
    difference() {
        union() {
            // tapered aero blade (thins toward tip + edges via two hulls)
            hull() {
                linear_extrude(FIN_T, center=true)
                    offset(r=-1) offset(r=1) fin_2d();
                linear_extrude(FIN_T_TIP, center=true)
                    offset(r=-3) offset(r=3) fin_2d();
            }
            // root tongue (thicker, plugs into hub slot) - CENTRED on the
            // blade mid-plane (z=0) so it sits centred in the hub slot
            translate([FIN_ROOT/2 - FIN_TONGUE_W/2, -FIN_TONGUE_L, -(FIN_T+1.2)/2])
                cube([FIN_TONGUE_W, FIN_TONGUE_L+2, FIN_T+1.2]);
        }
        // cross-pin hole through the tongue (centred on the blade plane -> the
        // tongue is now centred there too, so it lines up with the hub pin)
        translate([FIN_ROOT/2, -FIN_TONGUE_L/2, 0])
            cylinder(d=HUB_PIN_D, h=FIN_T+4, center=true);
        // branding on the up-facing blade face
        translate([FIN_ROOT*0.52, FIN_SPAN*0.13, FIN_T/2 - 1.0])
            linear_extrude(1.0 + e)
                text("AuPt", size=8, font=BRAND_FONT,
                     halign="center", valign="center");
        // lightening windows
        if (FIN_LIGHTEN)
            for (i=[0:2])
                translate([FIN_ROOT*0.30 + i*FIN_ROOT*0.16,
                           FIN_SPAN*0.30 + i*FIN_SPAN*0.16, 0])
                    cylinder(d=12 - i*2, h=FIN_T+2, center=true, $fn=6);
    }
}

fin();
