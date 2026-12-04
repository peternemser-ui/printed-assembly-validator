// =====================================================================
// MAGBIRD - 4-LINE DRONE-END GATHER RING + WEAK LINK   (print 1)  rev 1-AI
// =====================================================================
// Replaces the single-eye belly anchor's job at the DRONE end of the cord.
// Four short legs run from the existing belly plate (4x M4 pattern) down to
// this ring; the ring gathers them to ONE point that carries the SWIVEL and
// the single >= 3 m main cord to the bird.
//
//   [M900 belly plate]  4x M4, holes at (+/-15, +/-21)
//        | | | |        4 legs, NON-FERROUS cord (Dyneema/Spectra),
//        | | | |        length-ADJUSTABLE (line-loc/prusik), <=150 mm, EQUAL
//     [ THIS GATHER RING ]  4 leg eyes + central WEAK LINK
//        |  swivel        <- non-ferrous ball-bearing swivel hangs here
//        |  MAIN CORD  >= 3.0 m  (3.5 m) ... the pendulum, f <= 0.29 Hz
//      [ bird confluence + 2-leg bridle + yokes ]
//
// WHY THE SWIVEL LIVES HERE (not at the bird confluence):
//   This ring sits ~just below the belly = ~3.5 m FROM THE FLUXGATE, up in
//   the drone's own (already-subtracted) magnetic signature.  That is the
//   BEST place for the one rotational-decouple point - both for hygiene and
//   because a steel-balled bearing swivel that far away is harmless.  Keep
//   exactly ONE swivel in the chain; add a second at the bird only if you
//   actually see cord wind-up.  (The old confluence swivel sat ~1 m from the
//   sensor - the worst spot; this moves it to the safest.)
//
// WHY THE LEGS SPLAY (belly WIDE -> ring NARROW):
//   4 parallel legs let the ring sway sideways as a short ~1 Hz pendulum -
//   inside the drone's 0.3-1 Hz control band, with the whole bird under it.
//   Converging the legs to a near-point pins the apex laterally, so the top
//   acts as ONE stiff hardpoint and only the 3.5 m cord below swings (safe
//   band).  This ring is deliberately a touch SMALLER than the belly plate.
//
// WEAK LINK  The central bridge (width GATH_WEAK_W) is the single sacrificial
//   element in the one load path BELOW the 4-leg convergence.  Main cord loops
//   up through both centre holes and over the bridge; an overload (snagged
//   bird) shears the bridge and the whole cord + bird drops away instead of
//   pulling the drone down.  TUNE GATH_WEAK_W (or thread a rated weak leader
//   through the two holes) to part ABOVE bird static + swing load but WELL
//   BELOW the drone's safe pull.  BENCH-TEST the break load before flying.
//
// MAGNETIC HYGIENE  PETG/nylon print, brass/nylon hardware only.  Legs + main
//   cord NON-FERROUS.  Swivel brass/plastic ball-bearing - VERIFY non-magnetic
//   (many "brass" swivels hide a steel pin/ball; spin it by a compass/the bird).
//
// PRINT  FLAT on the bed (holes through Z, no support).  5 walls (safety part),
//   40-50% infill.  Bambu A2L, PETG 245/70, textured PEI, glue as release.
//
// COORDS  Plate in XY, +Z up toward the drone.  Legs attach +Z, cord exits -Z.
//
// Peter Freedman / AuPt Industries - MAGBIRD gather rev 1-AI - 2026-06-30
// =====================================================================
include <magbird_common_AI.scad>


/* [Gather ring plate] */
GATH_W      = 40;          // X size  (smaller than belly 46 -> legs converge)
GATH_L      = 46;          // Y size  (smaller than belly 60 -> legs converge)
GATH_T      = 6.0;         // plate thickness (safety part)
GATH_R      = 7;           // corner radius


/* [Leg eyes - the four lines from the belly tie here] */
LEG_EYE_X   = 12;          // |X| of each leg eye  (belly bolts at 15 -> splay)
LEG_EYE_Y   = 15;          // |Y| of each leg eye  (belly bolts at 21 -> splay)
LEG_EYE_ID  = 6.5;         // 4-5 mm cord + knot / small non-ferrous quick-link
EYE_CHAM    = 1.4;         // funnel both hole mouths so cord can't saw on layers


/* [Centre - swivel hardpoint + weak link] */
GATH_WEAK     = true;      // true: central weak-link bridge (recommended).
                           // false: one plain centre hole (put weak link in cord)
GATH_WL_HOLE  = 5.0;       // the two weak-link / cord holes
GATH_WEAK_W   = 3.0;       // sacrificial bridge width between them (TUNE - see hdr)
CEN_HOLE      = 9.0;       // plain-centre option: passes a brass quick-link


/* [Branding] */
BRAND_TXT = "AuPt";        // short form - space-constrained part


// ---------- local helper: a through-Z hole with funnelled mouths ----------
module eye_cut(id, th, cham=EYE_CHAM) {
    translate([0,0,-e])      cylinder(d=id, h=th+2*e);
    translate([0,0,-e])      cylinder(d1=id+2*cham, d2=id, h=cham+e);   // -Z funnel
    translate([0,0,th-cham]) cylinder(d1=id, d2=id+2*cham, h=cham+e);   // +Z funnel
}


// =====================================================================
// GATHER RING
// =====================================================================
module gather() {
    wl_span = GATH_WEAK_W + GATH_WL_HOLE;   // hole-centre spacing -> bridge = GATH_WEAK_W
    difference() {
        rrect(GATH_W, GATH_L, GATH_T, GATH_R);

        // four leg eyes
        for (sx=[-1,1]) for (sy=[-1,1])
            translate([sx*LEG_EYE_X, sy*LEG_EYE_Y, 0]) eye_cut(LEG_EYE_ID, GATH_T);

        // centre: weak-link bridge (two holes leave a GATH_WEAK_W wall between)
        if (GATH_WEAK) {
            for (sx=[-1,1])
                translate([sx*wl_span/2, 0, 0]) eye_cut(GATH_WL_HOLE, GATH_T);
        } else {
            // plain hardpoint - swivel quick-link through one funnelled hole
            eye_cut(CEN_HOLE, GATH_T);
        }

        // branding, recessed 0.8 mm into the +Z (visible) face
        translate([0, GATH_L/2 - 9, GATH_T-0.8]) linear_extrude(1.0)
            text(BRAND_TXT, size=5, font=BRAND_FONT,
                 halign="center", valign="center");
    }
}

gather();
