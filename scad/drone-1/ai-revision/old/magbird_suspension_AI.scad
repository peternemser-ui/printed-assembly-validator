// =====================================================================
// ARRIS M900  -  MAGBIRD : suspended fluxgate "bird" kit  (rev 1-AI)
// =====================================================================
// Converts the rigid boom payload into a Geometrics-MagArrow-style
// SUSPENDED BIRD hung 3 m below the drone on a single cord, so the
// fluxgate sits far from the airframe's motor/ESC/steel magnetic field.
//
// WHY A BIRD (and the one rule that makes it safe):
//   A mass on a cord is a pendulum, f = (1/2pi)*sqrt(g/L).  The drone's
//   position loop has authority ~0.3-1 Hz.  A ~1 m cord = 0.5 Hz = EXACTLY
//   the diverging pitch oscillation that crashed the boom on 2026-06-30.
//   So the main cord MUST be >= 3 m (f <= 0.29 Hz, below the control band).
//   3 m is also the Geometrics MagArrow factory rope length.  This kit is
//   designed around that >= 3 m cord; the printed parts make the bird hang
//   level, trail nose-first, damp swing, and not spin.
//
// THE SPINE is your existing tubes + existing connectors (no new couplers):
//   [fluxgate] - magnetometer_mount_clamp_AI on the 20 mm sub-arm (500)
//      |-- tube_clamp_connector DESIGN 3 (26<->20)
//   [26 mm tube #1 (500)]
//      |-- tube_clamp_connector DESIGN 1 (26<->26, 22 mm internal splint)
//   [26 mm tube #2 (500)]
//      |-- tube_clamp_connector DESIGN 2 (26<->22)
//   [22 mm tail tube (250)] - data-logger-platform-22_AI  + FIN_HUB at tip
//   Fluxgate (heavy, fwd) is balanced by the data-logger (aft) so the CG
//   lands in the middle 26<->26 region, which is where the bridle goes.
//
// THIS FILE ADDS (PART selector below):
//   "yoke"       x2  split-collar bridle clamp on a 26 mm tube, raised eye.
//                    Two of them, fore & aft of the CG -> a 2-leg bridle in
//                    the pitch plane that keeps the bird LEVEL (pitch-locked)
//                    while the high eye keeps it roll-stable (apex above CG).
//   "confluence" x1  the bridle legs + main cord meet here; carries the
//                    NON-FERROUS SWIVEL that stops drone yaw spinning the bird.
//   "fin_hub"    x1  split-collar on the 22 mm tail tube, 4 radial fin slots.
//   "fin"        x4  cruciform tail feathers (your "wings"): weathervane the
//                    bird nose-into-wind and aerodynamically DAMP the swing.
//   "nose"       x1  optional ogive nose fairing so the boxy sensor trails
//                    cleanly instead of fluttering edge-on.
//   "anchor"     x1  drone-belly cord anchor with a WEAK-LINK slot: a snagged
//                    bird breaks the link instead of pulling the drone down.
//   "assembly"       full ghosted preview of the whole bird (for a render).
//
// MAGNETIC HYGIENE  PETG (plain / CF) or nylon only.  ALL hardware brass or
//   nylon - NO steel, NO zinc plating, NO ferrous swivel.  Use a BRASS or
//   plastic fishing swivel + ball-bearing barrel swivel (non-magnetic).
//
// PRINT (Bambu A2L, 256 bed, PETG 245/70, textured PEI, glue as release):
//   yoke        ears DOWN / eye UP, as modelled (Z=0 is the ear base). 5 mm
//               brim. 4-5 walls (carries the full bird weight in tension).
//   confluence  flat on the bed as modelled. 5 walls, 50% infill (load part).
//   fin_hub     ear flat side DOWN as modelled, slots/eyes self-support.
//   fin         FLAT on the bed (large face down). 4 walls; quick.
//   nose        base down, hollow ogive bridges fine; light tree support in
//               the socket mouth only.
//   anchor      flat on the bed.  5 walls (safety part).
//
// COORDS  +X = aft along the spine (X=0 = sensor nose in assembly).
//         +Y = starboard.  +Z = up.
//
// Peter Freedman / AuPt Industries - MAGBIRD rev 1-AI - 2026-06-30
// =====================================================================


/* [Output] */
PART = "assembly";   // assembly | yoke | confluence | fin_hub | fin | nose | anchor


/* [Cord / pendulum spec - NOT printed, stated here so it lives with the kit] */
MAIN_CORD_LEN_M   = 3.5;   // >= 3.0 m HARD MINIMUM (pendulum f <= 0.29 Hz)
BRIDLE_APEX_Z     = 220;   // mm above spine where the bridle legs converge
                           //   (taller = pitch/roll stiffer, but heavier swing arm)


/* [Tubes being clamped] */
TUBE_MAIN = 26;            // 26 mm CF spine (yokes clamp here)
TUBE_TAIL = 22;            // 22 mm CF tail tube (fin hub clamps here)
BORE_FIT  = 0.4;           // house convention: bore = OD + 0.4 slip, clamp closes it


/* [Split-collar clamp - shared by yoke + fin_hub, house top-pinch style] */
COLLAR_WALL   = 4.0;       // radial wall over the tube OD
YOKE_LEN      = 46;        // yoke grip length along the tube (~1.8x OD)
HUB_LEN       = 50;        // fin-hub grip length
CLAMP_JOIN    = 8;         // un-slit length at the hinge end
SLIT_W        = 2.0;       // pinch-slit width
EAR_W         = 9;         // ear width each side of the slit
EAR_H         = 9;         // ear height beyond the collar OD


/* [Fasteners - M3 NYLON (your bolts: 3.26 x 22.35, head 6.30, nut 6.45 AF)] */
NYLON_BOLT_D  = 3.6;       // 3.26 + slip
NYLON_NUT_AF  = 6.6;       // 6.45 + drop-in
NYLON_NUT_T   = 4.0;       // captive pocket depth


/* [Bridle yoke pylon + eye] */
PYLON_H       = 72;        // height of the eye post above the collar OD
PYLON_TX      = 14;        // post thickness along X (tube axis)
PYLON_TY      = 11;        // post thickness along Y
EYE_OD        = 17;        // cord eye outer
EYE_ID        = 6.5;       // cord eye bore (4 mm cord + knot/thimble)
EYE_T         = 9;         // eye thickness (along Y)
PYLON_LIGHTEN = true;      // window through the post


/* [Confluence plate - vertical triangle, swivel at apex] */
CONF_BASE     = 60;        // base width (fore-aft bridle hole span)
CONF_H        = 64;        // height base -> apex
CONF_T        = 6.0;       // plate thickness
CONF_HOLE     = 6.5;       // the three cord/swivel bores
CONF_EDGE     = 7;         // material around each hole


/* [Tail fins - cruciform, 4 off] */
FIN_N         = 4;         // cruciform
FIN_SPAN      = 100;       // root -> tip (radial out from tube surface)
FIN_ROOT      = 135;       // root chord (along X)
FIN_TIP       = 62;        // tip chord
FIN_SWEEP     = 55;        // LE sweep: tip leading edge moved aft this much
FIN_T         = 3.6;       // fin thickness (tapers to FIN_T_TIP at the edges)
FIN_T_TIP     = 2.0;
FIN_TONGUE_L  = 26;        // tongue that plugs into the hub slot (radial)
FIN_TONGUE_W  = 40;        // tongue width (along X)
FIN_LIGHTEN   = true;


/* [Fin hub] */
HUB_SLOT_CLR  = 0.35;      // slot clearance over the fin tongue
HUB_PIN_D     = 3.6;       // M3 nylon retaining pin per fin (cross hole)
FIN_CLOCK     = 45;        // fins at 45/135/225/315 so the pinch slit sits in
                           //   the clean bottom gap (270 deg)


/* [Nose fairing - optional] */
NOSE_BASE     = 42;        // base diameter (covers the 32 mm sensor front)
NOSE_LEN      = 85;        // ogive length
NOSE_WALL     = 2.4;
NOSE_SOCKET_W = 33.2;      // square socket that slips over the sensor front
NOSE_SOCKET_D = 18;        // socket depth


/* [Drone anchor + weak link] */
ANC_W         = 46;
ANC_L         = 60;
ANC_T         = 6.0;
ANC_HOLE      = 4.5;       // M4 mount holes
ANC_EYE_ID    = 7;         // main cord eye
ANC_WEAK_W    = 3.0;       // sacrificial weak-link bridge width (tune to break
                           //   below the drone's safe pull; see notes)


/* [Branding / render] */
BRAND      = "AuPt Industries";
BRAND_FONT = "Helvetica";
$fn = 96;
e   = 0.01;


// ---------- derived ----------
function collar_od(tube) = tube + 2*COLLAR_WALL;


// =====================================================================
// HELPERS  (house style: rrect, xcyl, half_cyl)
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
// Tube axis = X.  Collar centred on origin.  Slit + ears on -Z (bottom),
// so the +Z crown is solid for a pylon / fin sockets.  Bolts run along X.
module split_collar(tube, len, with_ears=true) {
    od   = collar_od(tube);
    bore = tube + BORE_FIT;
    botZ = -od/2;                       // collar bottom
    earZ = botZ - EAR_H/2;              // ear centre
    earW = SLIT_W + 2*EAR_W;            // total ear block (Y)
    boltZ = botZ - EAR_H*0.45;          // pinch bolt height (in the ears)
    boltX = [-len/2 + 11, len/2 - 11];  // two pinch bolts along the tube

    difference() {
        union() {
            translate([-len/2,0,0]) xcyl(od, len);  // barrel, centred on origin
            // ears block under the slit
            if (with_ears)
              translate([0, 0, botZ - EAR_H/2])
                rrect(len - 2*CLAMP_JOIN, earW, EAR_H, 2);
        }
        // tube bore with lead-in chamfers
        translate([-len/2-e,0,0]) xcyl(bore, len+2*e);
        translate([-len/2-e,0,0]) xcyl(bore+4, 4);
        translate([len/2-4+e,0,0]) xcyl(bore+4, 4);
        // pinch slit (open from the bottom up into the bore), left joined
        // CLAMP_JOIN at each end so the jaw cantilevers from solid material
        translate([-len/2+CLAMP_JOIN, -SLIT_W/2, botZ - EAR_H - 1])
            cube([len-2*CLAMP_JOIN, SLIT_W, od/2 + EAR_H + 1]);
        // bolts + captive nuts
        if (with_ears)
        for (bx = boltX) {
            translate([bx, earW/2+e, boltZ]) rotate([90,0,0])
                cylinder(d=NYLON_BOLT_D, h=earW+2*e);
            translate([bx, -(earW/2+e), boltZ]) rotate([-90,0,0])
                cylinder($fn=6, d=NYLON_NUT_AF/cos(30), h=NYLON_NUT_T+e);
        }
    }
}
// NOTE split_collar body runs X = 0..len when called via xcyl? xcyl starts at
// origin and extends +X.  We translate callers so the collar is centred.


// =====================================================================
// 1) BRIDLE YOKE
// =====================================================================
module yoke() {
    od = collar_od(TUBE_MAIN);
    difference() {
        union() {
            // collar centred on origin
            split_collar(TUBE_MAIN, YOKE_LEN);
            // pylon rising from the +Z crown to the eye
            hull() {
                translate([0,0,od/2-2]) rrect(PYLON_TX+6, PYLON_TY+4, 2, 2);
                translate([0,0,od/2+PYLON_H-EYE_OD/2])
                    rrect(PYLON_TX, PYLON_TY, 2, 2);
            }
            // eye
            translate([0,0,od/2+PYLON_H]) eye(EYE_OD, EYE_ID, EYE_T);
        }
        // lighten the pylon
        if (PYLON_LIGHTEN)
            translate([0,0,od/2+PYLON_H*0.46])
                rotate([90,0,0])
                    hull() for (dz=[-1,1])
                        translate([0, dz*PYLON_H*0.18, -PYLON_TY])
                            cylinder(d=PYLON_TX-7, h=2*PYLON_TY, $fn=40);
        // branding on the pylon face
        translate([0, PYLON_TY/2-0.8, od/2+PYLON_H*0.72])
            rotate([90,0,0]) linear_extrude(1.0)
                text("AuPt", size=4.5, font=BRAND_FONT,
                     halign="center", valign="center");
    }
}


// =====================================================================
// 2) CONFLUENCE PLATE  (vertical triangle; swivel at apex)
// =====================================================================
module confluence() {
    // triangle in XZ: base corners at +/-CONF_BASE/2 (Z=0), apex at Z=CONF_H
    pts = [[-CONF_BASE/2,0],[CONF_BASE/2,0],[0,CONF_H]];
    holes = [[-CONF_BASE/2+CONF_EDGE, CONF_EDGE],          // fore bridle leg
             [ CONF_BASE/2-CONF_EDGE, CONF_EDGE],          // aft bridle leg
             [0, CONF_H-CONF_EDGE]];                       // swivel / main cord
    rotate([90,0,0]) translate([0,0,-CONF_T/2])
    difference() {
        linear_extrude(CONF_T)
            offset(r=6) offset(r=-6)                       // round the corners
                polygon(pts);
        for (h = holes)
            translate([h[0], h[1], -e]) cylinder(d=CONF_HOLE, h=CONF_T+2*e);
        // centre lightening window
        translate([0, CONF_H*0.42, -e])
            cylinder(d=CONF_BASE*0.34, h=CONF_T+2*e);
        // branding
        translate([0, CONF_H*0.16, CONF_T-0.8]) linear_extrude(1.0)
            text("AuPt", size=4.5, font=BRAND_FONT,
                 halign="center", valign="center");
    }
}


// =====================================================================
// 3) TAIL FIN  (printed flat; tongue + cross-pin into the hub)
// =====================================================================
// Fin lies in the XZ plane: chord along X, span along Z (radial out).
// Z = 0 is the tongue root (plugs into the hub); Z>0 is the aero surface.
module fin_2d() {
    // trapezoid: root chord FIN_ROOT at Z=0, tip chord FIN_TIP at Z=FIN_SPAN,
    // leading edge swept aft by FIN_SWEEP.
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
                linear_extrude(FIN_T, center=true) offset(r=-1) offset(r=1)
                    fin_2d();
                translate([0,0,0]) linear_extrude(FIN_T_TIP, center=true)
                    offset(r=-3) offset(r=3) fin_2d();
            }
            // root tongue (thicker, plugs into hub slot)
            translate([FIN_ROOT/2 - FIN_TONGUE_W/2, -FIN_TONGUE_L, 0])
                cube([FIN_TONGUE_W, FIN_TONGUE_L+2, FIN_T+1.2], center=false);
        }
        // cross-pin hole through the tongue
        translate([FIN_ROOT/2, -FIN_TONGUE_L/2, 0])
            cylinder(d=HUB_PIN_D, h=FIN_T+4, center=true);
        // lightening windows
        if (FIN_LIGHTEN)
            for (i=[0:2])
                translate([FIN_ROOT*0.30 + i*FIN_ROOT*0.16,
                           FIN_SPAN*0.30 + i*FIN_SPAN*0.16, 0])
                    cylinder(d=12 - i*2, h=FIN_T+2, center=true, $fn=6);
    }
}


// =====================================================================
// 4) FIN HUB  (split collar on 22 mm tail + 4 radial fin sockets)
// =====================================================================
module fin_hub() {
    od = collar_od(TUBE_TAIL);
    slotW = FIN_TONGUE_W + 2*HUB_SLOT_CLR;
    slotT = FIN_T + 1.2 + 2*HUB_SLOT_CLR;
    difference() {
        union() {
            split_collar(TUBE_TAIL, HUB_LEN);
            // socket bosses around the collar at each fin clock angle
            for (i=[0:FIN_N-1])
                rotate([FIN_CLOCK + i*360/FIN_N, 0, 0])
                    translate([0, 0, od/2-2])
                        rrect(slotW+8, slotT+8, FIN_TONGUE_L, 3);
        }
        // radial fin slots + cross-pin holes
        for (i=[0:FIN_N-1])
            rotate([FIN_CLOCK + i*360/FIN_N, 0, 0]) {
                translate([0,0,od/2-3])
                    rrect(slotW, slotT, FIN_TONGUE_L+1, 1.5);
                translate([0,0,od/2 + FIN_TONGUE_L/2 - 1])
                    rotate([0,90,0])
                        translate([0,0,-(slotW)/2-3])
                            cylinder(d=HUB_PIN_D, h=slotW+6);
            }
        // re-open the tube bore the sockets just covered
        translate([-HUB_LEN/2-e,0,0]) xcyl(TUBE_TAIL+BORE_FIT, HUB_LEN+2*e);
        // re-open the bottom pinch slit the sockets may have bridged
        translate([-HUB_LEN/2+CLAMP_JOIN, -SLIT_W/2, -collar_od(TUBE_TAIL)-EAR_H-1])
            cube([HUB_LEN-2*CLAMP_JOIN, SLIT_W, collar_od(TUBE_TAIL)/2+EAR_H+1]);
    }
}


// =====================================================================
// 5) NOSE FAIRING  (optional ogive)
// =====================================================================
module nose() {
    difference() {
        // ogive-ish: hull of stacked shrinking discs
        union() {
            for (i=[0:9]) {
                z0 = i*NOSE_LEN/10;
                z1 = (i+1)*NOSE_LEN/10;
                r0 = NOSE_BASE/2 * sqrt(1 - (z0/NOSE_LEN)^2);
                r1 = NOSE_BASE/2 * sqrt(1 - (z1/NOSE_LEN)^2);
                translate([z0,0,0]) rotate([0,90,0])
                    cylinder(r1=max(r0,0.6), r2=max(r1,0.4), h=NOSE_LEN/10+e);
            }
        }
        // hollow shell
        for (i=[0:9]) {
            z0 = i*NOSE_LEN/10;
            r0 = max(NOSE_BASE/2 * sqrt(1-(z0/NOSE_LEN)^2) - NOSE_WALL, 0.3);
            translate([z0-e,0,0]) rotate([0,90,0])
                cylinder(r=r0, h=NOSE_LEN/10+2*e);
        }
        // square socket at the base to slip over the sensor front
        translate([-e, -NOSE_SOCKET_W/2, -NOSE_SOCKET_W/2])
            cube([NOSE_SOCKET_D, NOSE_SOCKET_W, NOSE_SOCKET_W]);
    }
}


// =====================================================================
// 6) DRONE ANCHOR + WEAK LINK
// =====================================================================
module anchor() {
    difference() {
        union() {
            rrect(ANC_W, ANC_L, ANC_T, 5);
            // downward eye lug
            translate([0, -ANC_L/2, 0]) rotate([90,0,0])
                translate([0,0,-6]) cylinder(d=16, h=6);
        }
        // 4 mount holes
        for (sx=[-1,1]) for (sy=[-1,1])
            translate([sx*(ANC_W/2-8), sy*(ANC_L/2-9), -e])
                cylinder(d=ANC_HOLE, h=ANC_T+2*e);
        // main cord eye through the lug
        translate([0, -ANC_L/2-6-e, -ANC_T/2-0]) rotate([-90,0,0])
            cylinder(d=ANC_EYE_ID, h=8);
        // WEAK-LINK slot: a thin sacrificial bridge the final cord loops
        // through; sized so it shears below the drone's safe pull (file note)
        translate([0, ANC_L/2-9, -e]) {
            translate([-ANC_W/4,0,0]) cylinder(d=6, h=ANC_T+2*e);
            translate([ ANC_W/4,0,0]) cylinder(d=6, h=ANC_T+2*e);
            translate([0,0,0]) cube([ANC_W/2, ANC_WEAK_W, ANC_T+2*e], center=true);
        }
        translate([0, 2, ANC_T-0.8]) linear_extrude(1.0)
            text(BRAND, size=4, font=BRAND_FONT, halign="center", valign="center");
    }
}


// =====================================================================
// ASSEMBLY PREVIEW  (the whole bird, ghosted)
// =====================================================================
// Spine X stations (X=0 = sensor nose, +X aft), approximate to scale.
SENSOR_L = 146;
X_SUBARM0 = 150;  X_SUBARM1 = 650;      // 20 mm sub-arm 500
X_T1_0 = 660;     X_T1_1 = 1160;        // 26 mm tube #1
X_T2_0 = 1160;    X_T2_1 = 1660;        // 26 mm tube #2
X_TAIL0 = 1665;   X_TAIL1 = 1915;       // 22 mm tail 250
X_CG   = 1110;                          // approx balance point (trim in field)
X_YOKE_F = 1040;  X_YOKE_A = 1240;      // yokes bracket the CG
X_LOGGER = 1800;
X_FINHUB = 1900;

module ghost_tube(od, x0, x1, col=[0.15,0.15,0.15]) {
    color(col, 0.5) translate([x0,0,0]) xcyl(od, x1-x0);
}
module cord(p0, p1) {
    hull() { translate(p0) sphere(1.2); translate(p1) sphere(1.2); }
}

module assembly() {
    // ---- ghost spine ----
    color([0.1,0.1,0.1]) translate([0,-16,-16]) cube([SENSOR_L,32,32]); // sensor
    ghost_tube(20, X_SUBARM0, X_SUBARM1);
    ghost_tube(26, X_T1_0, X_T1_1);
    ghost_tube(26, X_T2_0, X_T2_1);
    ghost_tube(22, X_TAIL0, X_TAIL1);
    // data logger block (aft counterweight)
    color([0.2,0.2,0.25]) translate([X_LOGGER-60,-45,14]) cube([120,90,30]);

    apex = [X_CG, 0, BRIDLE_APEX_Z];

    // ---- yokes (fore + aft) on the 26 mm tubes ----
    color("#f2a620") translate([X_YOKE_F,0,0]) yoke();
    color("#f2a620") translate([X_YOKE_A,0,0]) yoke();

    // eye world positions (collar OD top + pylon)
    eyeF = [X_YOKE_F, 0, collar_od(26)/2 + PYLON_H];
    eyeA = [X_YOKE_A, 0, collar_od(26)/2 + PYLON_H];

    // ---- bridle legs up to the confluence ----
    color("#cccccc") { cord(eyeF, apex); cord(eyeA, apex); }

    // ---- confluence at apex ----
    color("#e09020") translate(apex) confluence();

    // ---- main cord up to the drone (shown truncated; real >= 3 m) ----
    color("#aaaaaa") cord(apex + [0,0,CONF_H],
                          apex + [0,0,CONF_H + 320]);
    color([0.6,0.6,0.6]) translate(apex + [0,0,CONF_H+340])
        text3d_placeholder();

    // ---- tail: hub + 4 fins ----
    color("#f2a620") translate([X_FINHUB,0,0]) fin_hub();
    for (i=[0:FIN_N-1])
        color("#d98c14")
        translate([X_FINHUB,0,0]) rotate([FIN_CLOCK + i*360/FIN_N,0,0])
            translate([-FIN_ROOT/2, 0, collar_od(22)/2 - 2])
                rotate([90,0,0]) fin();   // stand the fin up radially
}

module text3d_placeholder() { } // (keeps assembly tidy; no-op marker)


// =====================================================================
if      (PART == "yoke")       yoke();
else if (PART == "confluence") confluence();
else if (PART == "fin_hub")    fin_hub();
else if (PART == "fin")        fin();
else if (PART == "nose")       nose();
else if (PART == "anchor")     anchor();
else                           assembly();
