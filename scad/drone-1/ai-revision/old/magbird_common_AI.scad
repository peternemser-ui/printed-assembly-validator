// =====================================================================
// MAGBIRD - COMMON  (shared params + helpers)   rev 1-AI
// =====================================================================
// include <magbird_common_AI.scad> at the top of every magbird part file.
// Holds the conventions that MUST stay consistent across parts (tube fits,
// split-collar clamp geometry, fastener sizes, fin tongue<->hub interface)
// plus the shared helper modules.  This file renders NOTHING on its own.
//
// TUNING  Per-part SHAPE knobs live in each part file (e.g. PYLON_H in the
//   yoke).  The values HERE are shared.  To override one for a single part,
//   re-assign it in that part file AFTER the include line (OpenSCAD takes the
//   last assignment) - but remember the fin TONGUE must match the hub SLOT,
//   so keep the FIN_* interface block identical for fin + fin_hub.
//
// MAGNETIC HYGIENE  PETG/nylon prints, brass/nylon hardware only - no steel,
//   no zinc, no ferrous swivels.
//
// rev 2-AI: split-collar ears rebuilt - now a solid block that embeds up into
//   the round barrel (EAR_EMBED) and drops a full EAR_H below the OD, so the M3
//   bolt + nut are fully captured and the jaws weld across their whole width.
// rev 3-AI: pinch slit now runs the FULL barrel length (through both ends).  It
//   was inset CLAMP_JOIN at each end, tying the two jaws together around the
//   ends so the bore could never close - the clamp was effectively solid.
// rev 4-AI: split_collar gains bolt_x (choose pinch-bolt positions, e.g. [0] for
//   a single central bolt) + head_pocket (counterbore the head so it seats flush
//   and the driver clears) + ear_x/ear_len (localise the ear to a bare stretch of
//   barrel so the bolt sits clear of mounted hardware).  Captive hex nut is always
//   trapped on the far face.  New NYLON_HEAD_* params.  Defaults keep the yoke's
//   two-bolt full-length clamp unchanged.
//
// Peter Freedman / AuPt Industries - MAGBIRD common rev 4-AI - 2026-06-30
// =====================================================================


/* [Cord / pendulum spec - NOT printed; lives here as the kit's design rule] */
// f = (1/2pi)*sqrt(g/L).  Drone position loop ~0.3-1 Hz.  1 m cord = 0.5 Hz
// = the 2026-06-30 crash frequency.  KEEP THE MAIN CORD >= 3 m (f<=0.29 Hz).
MAIN_CORD_LEN_M = 3.5;     // >= 3.0 m HARD MINIMUM
BRIDLE_APEX_Z   = 220;     // mm above spine where the two bridle legs converge


/* [Tubes being clamped] */
TUBE_MAIN = 26;            // 26 mm CF spine (yokes clamp here)
TUBE_TAIL = 22;            // 22 mm CF tail tube (fin hub clamps here)
BORE_FIT  = 0.4;           // house convention: bore = OD + 0.4 slip, clamp closes it


/* [Split-collar clamp - shared by yoke + fin_hub (top-pinch, hinge at top)] */
COLLAR_WALL = 4.0;         // radial wall over the tube OD
CLAMP_JOIN  = 8;           // ear-block inset from each barrel end (the slit
                           //   itself now runs FULL length - jaws hinge at top)
SLIT_W      = 2.0;         // pinch-slit width
EAR_W       = 9;           // ear width each side of the slit
EAR_H       = 14;          // SOLID ear depth BELOW the collar OD (must enclose
                           //   the M3 nut + bolt with wall: >= NUT_AF + 2 walls).
                           //   rev 2-AI: 12->14 so the hex nut keeps ~3 mm wall
                           //   below it, matching the end margin.
EAR_EMBED   = 6;           // how far the ear merges UP into the round barrel
                           //   wall, so the jaws weld across their full width
EAR_END     = CLAMP_JOIN + 7; // bolt/nut inset from each ear end -> ~3 mm wall
                              //   from the hex corner to the end edge


/* [Fasteners - M3 NYLON (head 6.30, nut 6.45 AF). Clamp screw = 20 mm M3,
   fin retaining screws = ~10 mm M3 - both nylon, both into captive nuts.] */
NYLON_BOLT_D = 3.6;        // 3.26 + slip
NYLON_NUT_AF = 6.6;        // 6.45 + drop-in
NYLON_NUT_T  = 4.0;        // captive pocket depth
NYLON_HEAD_D = 6.8;        // 6.30 head + clearance -> counterbore so it seats
NYLON_HEAD_T = 3.0;        // head-pocket depth (driver clears, head sits flush)


/* [Fin <-> hub INTERFACE - MUST match between magbird_fin + magbird_fin_hub] */
FIN_N        = 4;          // cruciform
FIN_CLOCK    = 45;         // fins at 45/135/225/315 -> pinch slit sits in the
                           //   clean bottom gap (270 deg)
FIN_T        = 3.6;        // fin root thickness
FIN_T_TIP    = 2.0;        // fin edge/tip thickness
FIN_TONGUE_L = 26;         // tongue depth (radial) into the hub socket
FIN_TONGUE_W = 40;         // tongue width (along the tube axis)
HUB_PIN_D    = 3.6;        // M3 nylon retaining pin per fin
HUB_SLOT_CLR = 0.35;       // slot clearance over the fin tongue


/* [Branding / render] */
BRAND      = "AuPt Industries";
BRAND_FONT = "Helvetica";
$fn = 96;
e   = 0.01;


// ---------- derived ----------
function collar_od(tube) = tube + 2*COLLAR_WALL;


// =====================================================================
// HELPERS
// =====================================================================
module rrect(w, l, h, r) {
    hull() for (sx=[-1,1]) for (sy=[-1,1])
        translate([sx*(w/2-r), sy*(l/2-r), 0]) cylinder(r=r, h=h);
}
module xcyl(d, len) { rotate([0,90,0]) cylinder(d=d, h=len); }

// flat ring/eye in the XZ plane (hole axis along Y)
module eye(od, id, th) {
    rotate([90,0,0]) translate([0,0,-th/2])
    difference() {
        cylinder(d=od, h=th);
        translate([0,0,-e]) cylinder(d=id, h=th+2*e);
    }
}


// =====================================================================
// SPLIT-COLLAR CLAMP  (bottom pinch slit, hinge at top, M3 nylon ears)
// =====================================================================
// Tube axis = X, collar centred on origin.  Slit + ears on -Z (bottom) so the
// +Z crown is solid for a pylon (yoke) / fin sockets (hub).  Bolts run along X.
// bolt_x      : list of X positions for the pinch bolts.  Default = the two
//               original positions; pass e.g. [0] for a single central bolt.
// head_pocket : true counterbores the +Y face so the bolt head seats flush and
//               the driver clears (the captive hex nut is always trapped on -Y).
// ear_x/ear_len : centre + length of the down-hanging ear block.  Default spans
//               the whole barrel; localise it (e.g. to a bare end) to put the
//               bolt clear of anything mounted further along the barrel.
module split_collar(tube, len, with_ears=true, bolt_x=undef, head_pocket=false,
                    ear_x=0, ear_len=undef) {
    od      = collar_od(tube);
    bore    = tube + BORE_FIT;
    botZ    = -od/2;
    earW    = SLIT_W + 2*EAR_W;
    earTopZ = botZ + EAR_EMBED;          // weld up into the barrel wall
    earBotZ = botZ - EAR_H;              // full EAR_H of solid ear below the OD
    boltZ   = botZ - EAR_H/2;            // bolt+nut centred in the ear, enclosed
    boltX   = is_undef(bolt_x) ? [-len/2 + EAR_END, len/2 - EAR_END] : bolt_x;
    earLen  = is_undef(ear_len) ? len - 2*CLAMP_JOIN : ear_len;

    difference() {
        union() {
            translate([-len/2,0,0]) xcyl(od, len);   // barrel, centred
            if (with_ears)
              translate([ear_x, 0, earBotZ])
                rrect(earLen, earW, earTopZ - earBotZ, 2);
        }
        // tube bore + lead-in chamfers
        translate([-len/2-e,0,0]) xcyl(bore, len+2*e);
        translate([-len/2-e,0,0]) xcyl(bore+4, 4);
        translate([len/2-4+e,0,0]) xcyl(bore+4, 4);
        // pinch slit (bottom -> bore centre), FULL LENGTH through both end
        // faces so the collar splits into two real jaws hinged only at the +Z
        // crown.  (Was inset CLAMP_JOIN at each end, which tied the jaws
        // together around the ends -> the bore could not close, "closed clamp".)
        translate([-len/2-e, -SLIT_W/2, botZ - EAR_H - 1])
            cube([len+2*e, SLIT_W, od/2 + EAR_H + 1]);
        // pinch bolts + captive nuts
        if (with_ears)
        for (bx = boltX) {
            // bolt clearance hole, full ear width
            translate([bx, earW/2+e, boltZ]) rotate([90,0,0])
                cylinder(d=NYLON_BOLT_D, h=earW+2*e);
            // head counterbore (+Y face) so the head seats flush + driver clears
            if (head_pocket)
                translate([bx, earW/2+e, boltZ]) rotate([90,0,0])
                    cylinder(d=NYLON_HEAD_D, h=NYLON_HEAD_T+e);
            // captive hex nut trap (-Y face)
            translate([bx, -(earW/2+e), boltZ]) rotate([-90,0,0])
                cylinder($fn=6, d=NYLON_NUT_AF/cos(30), h=NYLON_NUT_T+e);
        }
    }
}
