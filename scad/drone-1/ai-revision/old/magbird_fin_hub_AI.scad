// =====================================================================
// MAGBIRD - FIN HUB  (print 1)                rev 3-AI
// =====================================================================
// Split-collar on the 22 mm tail tube with 4 radial sockets for the cruciform
// fins.  Mount it at the EXTREME tail (behind the data-logger) for the longest
// weathervane moment arm.  Each fin tongue drops into a socket and is locked by
// an M3 NYLON BOLT through the tongue into a captive nut.
//
// PRINT  Ears flat side DOWN as modelled; sockets/eyes self-support.  5 mm
//        brim, 4-5 walls.
// TUNE   HUB_LEN = grip length.  The fin SOCKET is sized from the common
//        FIN_* interface block (FIN_TONGUE_W/L, FIN_T, HUB_SLOT_CLR, HUB_PIN_D)
//        so it always matches magbird_fin - tune those in the common file.
//
// HARDWARE  1x M3 nylon x 20 mm  -> tube clamp (single AFT-END pinch bolt)
//           4x M3 nylon x ~10 mm -> one per fin, through the tongue
//           5x M3 nylon hex nuts (all captive in printed traps)
//
// rev 2-AI (2026-06-30): fixed the cross-pin orientation (was crossed 90 deg).
// rev 3-AI (2026-06-30): (1) fin retention upgraded from a friction cross-pin to
//   a through M3 nylon BOLT + captive nut - the socket now has a real head
//   pocket + nut trap so each fin is bolted, not pressed.  (2) Tube clamp is now
//   a SINGLE 20 mm M3 (was two bolts): ear widened to 23 mm, head counterbored,
//   nut fully captive.
// rev 4-AI (2026-06-30): ACCESS FIX - the clamp bolt was buried between the two
//   lower fin sockets (no room for a driver).  The 4 fin sockets are now pushed
//   forward (SOCKET_X) and the barrel extended aft, so the clamp ear + bolt live
//   on a BARE aft stretch with nothing flanking them - clear access from the open
//   tail end.  Assemble clamp-first, fins last; to re-tighten with fins on, the
//   two lower fins pop off (2 bolts each).  AuPt Industries LLC / AuPt.
// =====================================================================
include <magbird_common_AI.scad>


/* [Fin hub] */
HUB_LEN  = 72;             // barrel length: fin cluster (~49) forward + bare aft
                           //   clamp zone, so the bolt clears the fin sockets
SOCKET_X = 11;             // fin cluster pushed forward (+X) off the aft clamp
CLAMP_X  = -24;            // clamp ear + single bolt, on the bare aft end
CLAMP_EAR_LEN = 16;        // localized ear (just enough for the 20 mm M3 + nut)

/* [Clamp - overrides the shared ear width for a single 20 mm M3] */
// earW = SLIT_W + 2*EAR_W = 2 + 21 = 23 mm.  With a 3 mm head pocket on one face
// and a 4 mm captive-nut trap on the other, a 20 mm M3 threads fully through the
// nut with its tip flush at the far face.
EAR_W = 10.5;


module fin_hub() {
    od    = collar_od(TUBE_TAIL);
    slotW = FIN_TONGUE_W + 2*HUB_SLOT_CLR;
    slotT = FIN_T + 1.2 + 2*HUB_SLOT_CLR;
    Tb    = slotT + 8;                   // socket boss thickness (tangential, Y)
    zc    = od/2 - 2 + FIN_TONGUE_L/2;   // seated tongue centre (radial)
    difference() {
        union() {
            // single 20 mm M3 pinch bolt on the bare AFT end (head counterbored,
            // nut captive); ear localised there so it clears the fin sockets
            split_collar(TUBE_TAIL, HUB_LEN, bolt_x=[CLAMP_X], head_pocket=true,
                         ear_x=CLAMP_X, ear_len=CLAMP_EAR_LEN);
            // socket bosses, pushed forward so the aft clamp zone stays bare
            translate([SOCKET_X, 0, 0])
            for (i=[0:FIN_N-1])
                rotate([FIN_CLOCK + i*360/FIN_N, 0, 0])
                    translate([0, 0, od/2-2])
                        rrect(slotW+8, slotT+8, FIN_TONGUE_L, 3);
        }
        // radial fin slots + M3 nylon retaining bolt (through the tongue).
        // Socket boss spans z = [od/2-2 .. od/2-2+FIN_TONGUE_L]; the fin blade
        // shoulders on the boss top, so the seated tongue centre (and the bolt)
        // sits at zc = od/2-2 + FIN_TONGUE_L/2.
        // The bolt runs THROUGH-THICKNESS (tangential, the boss's thin Y axis)
        // to match the fin's tongue hole, which is drilled through the blade
        // thickness: head pocket on +Y, clearance through both walls + tongue,
        // captive hex nut on -Y -> each fin is BOLTED, not pressed.
        translate([SOCKET_X, 0, 0])
        for (i=[0:FIN_N-1])
            rotate([FIN_CLOCK + i*360/FIN_N, 0, 0]) {
                // tongue socket
                translate([0,0,od/2-3])
                    rrect(slotW, slotT, FIN_TONGUE_L+1, 1.5);
                // bolt clearance through boss + tongue
                translate([0, Tb/2+e, zc]) rotate([90,0,0])
                    cylinder(d=NYLON_BOLT_D, h=Tb+2*e);
                // bolt-head counterbore (+Y face)
                translate([0, Tb/2+e, zc]) rotate([90,0,0])
                    cylinder(d=NYLON_HEAD_D, h=NYLON_HEAD_T+e);
                // captive hex nut trap (-Y face)
                translate([0, -(Tb/2+e), zc]) rotate([-90,0,0])
                    cylinder($fn=6, d=NYLON_NUT_AF/cos(30), h=NYLON_NUT_T+e);
            }
        // re-open the tube bore the sockets covered
        translate([-HUB_LEN/2-e,0,0]) xcyl(TUBE_TAIL+BORE_FIT, HUB_LEN+2*e);
        // re-open the bottom pinch slit the sockets may have bridged
        translate([-HUB_LEN/2+CLAMP_JOIN, -SLIT_W/2, -od-EAR_H-1])
            cube([HUB_LEN-2*CLAMP_JOIN, SLIT_W, od/2+EAR_H+1]);
    }
}

fin_hub();
