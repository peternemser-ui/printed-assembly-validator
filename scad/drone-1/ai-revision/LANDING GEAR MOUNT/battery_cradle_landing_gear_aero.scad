// =====================================================================
// ARRIS M900  -  Battery Cradle + Landing Gear, AERO LIGHTWEIGHT  (rev 7)
// =====================================================================
// Aeronautically-lightened derivative of battery_cradle_landing_gear.scad
// rev 8 (kept untouched alongside this file).  EVERY interface, fitting,
// and clearance is carried over VERBATIM -- same 8-bolt plate pattern,
// standoffs, strap slots, rope holes, socket positions/angle/bore/floor,
// pinch-clamp slot + ear geometry, battery keep-out, branding.  Only
// non-mating material is removed, aerospace style: solid billets become
// shells, webs become spars with lightening windows, and every new edge
// is rounded -- no harsh angles.
//
// TARGET  >= 30 % volume reduction vs rev 8 (440.3 cm3 -> <= 308 cm3),
//         verified against the exported STL, while biasing every cut
//         toward low-stress core material (skins, chords, and load-path
//         walls all retained).
//
// LIGHTENING / STYLING CHANGES vs rev 8 (everything else is verbatim):
//   1. FLANGE OPENINGS -- the 7 hexes are replaced by 5 large rounded
//      slots (pill/superellipse look, r >= 4 everywhere), plus a smooth
//      concave SCALLOP waisting each Y-end of the flange between the
//      corner lobes.  All old clearances re-derived and kept: >= 5.6 mm
//      web to strap slots, >= 2.9 mm to the middle-standoff base fillet
//      footprint, >= 3 mm to the branding text box, >= 5.7 mm to every
//      corner lobe.  Battery still lands on a continuous perimeter frame
//      + rib grid.
//   2. CORNER BLOCK SHELLS -- each rev 3-8 corner gusset block (root
//      collar + wing-root hull) is hollowed from its DOWN-facing face
//      into a 2.5-2.8 mm-walled shell (aero monocoque instead of
//      billet).  Hard keep-outs inside the void: the full barrel wall
//      (nothing inside SOCKET_OD/2 + 0.5 of the socket axis is touched),
//      the wing wrap sector (+6 deg margin), a closed 3 mm boss tube
//      around each rope hole, and 2.8 mm of deck under the standoff-fin
//      landing zone.  In the flipped print orientation the shell mouth
//      faces UP -- prints support-free.  KNOWN INTERNAL CAVITIES
//      (verified on the exported STL, deliberate): the barrel + wing
//      keep-outs seal off one ~411 mm3 lobe of each corner void from
//      the open mouth -- 4 fully-enclosed internal hollows total.
//      They never reach a surface, no support can enter them, and any
//      slicer just walls them off; they are part of the lightening,
//      not a mesh defect (mesh is 2-manifold, CGAL "Simple: yes").
//   3. RAIL SPAR WINDOWS + NARROWER RAIL -- 5 stadium windows per side
//      rail (24 x 5.5, full-round ends) turn each solid rail into a
//      top/bottom-chord spar (2.25 mm chords, 6 mm posts, full RAIL_T
//      10 section height KEPT); RAIL_X0 58 -> 61 (the old 58 was a
//      counterbore-clearance bound, not structure -- clearance improves
//      2.3 -> 5.3 mm, rope holes stay enclosed in the 61..70.7 band).
//   4. WING FAIRINGS SLIMMED -- WING_T 6 -> 3.8, WING_ARC 130 -> 95,
//      WING_SOCK_FRAC 0.85 -> 0.65.  Same faired wrap + root blend +
//      mouth taper, buffer to the pinch-clamp ears GROWS to 112.5 deg.
//   5. ROOT COLLAR SLIMMED -- COLLAR_Z_MAX 14 -> 10 (ear buffer grows
//      2 -> 6 mm); pad footprint X1 96 -> 86, Y half 18 -> 14, R 12 ->
//      6 (billet-era sizing; as a shell the old footprint was dead
//      volume).  Fins 2/3 shortened 44 -> 36 / 30 -> 24 so their tips
//      keep landing ON the pad deck -- tip-corner math re-verified by
//      hand (see FINS).  Rev 4 ledge fix (pad to flange top) KEPT.
//   6. SOFTER SILHOUETTE -- PLAT_R 5 -> 10 flange corner rounding; end
//      scallops blend the outline between the corner lobes; top-face
//      relief pods + deck ports read as machined panels.
//
// rev 2 (user request): SOCKET_ANGLE 60 -> 65 deg from horizontal --
//      steeper legs.  Fully parametric change: SOCK_ROT_Y, the collar
//      hull, shell-void keep-outs, and the rope-tunnel depth
//      (COLLAR_Z_DEEPEST, now -49.76) all re-derive automatically.
//      Socket mouths move to [+/-105.75, +/-94, -72.00]; print height
//      ~78.8 mm; bed X footprint SHRINKS slightly (steeper legs pull
//      the ear bosses inboard, ~262 -> ~259 mm).  Barrel topmost point
//      in the collar span drops to -27.17, still safely below the
//      flange top (-22.49).  Re-verified on the rev 2 STL: volume
//      305,253 mm3 = 30.7 % lighter than the rev 8 baseline (440,288),
//      mesh 2-manifold; the internal sealed cavities consolidate to
//      ONE ~411 mm3 lobe per corner (the rev 1 micro-pockets are gone).
//      !! COMPANION MISMATCH: landing_gear_skid_joint.scad (and the
//      _rounded variant) are still cut for STRUT_ANGLE = 60 -- their
//      own headers flag that this must match.  Bump them to 65 before
//      printing a matching set, or the skids won't sit flat.
//
// rev 3 (user request): PINCH-CLAMP HARDWARE + EARS.
//   a. FASTENER  M3 brass pinch bolt + M3 brass heat-set insert -> M4
//      NYLON bolt + captive M4 NYLON hex nut.  The far ear's insert
//      counterbore is replaced by a hex pocket (7.0 mm across-flats +
//      0.4 clearance, 4.0 mm deep) that traps the nut against rotation,
//      so it's a bolt-head-only tighten.  Through-bore opened 3.6 -> 4.5
//      for the M4 shank.  All-nylon: no metal at all near the sensor.
//   b. BEEFIER EARS  EAR_BOSS_D 15 -> 18, EAR_THICK 10 -> 12,
//      EAR_ROOT_FILLET_D 20 -> 24 -- more bearing area under the head
//      and nut, and a fatter barrel-blend disk for a stiffer ear root.
//      Re-verified clearances: the ear half-angle at the barrel grows
//      ~20.6 -> ~24.2 deg, so the wing-wrap buffer (wing edge +/-47.5)
//      shrinks 112.5 -> ~108.5 deg -- still huge, ears are on the
//      opposite (180) side.  First ear now spans local z 14..26 (was
//      15..25); the collar top is at COLLAR_Z_MAX 10, so the clamp-to-
//      collar buffer eases 5 -> 4 mm, still clear.  SLOT_REACH is
//      derived, so the pinch slot auto-lengthens to fully split the
//      wider ears.  Bed X footprint grows ~3 mm (ear bosses reach
//      1.5 mm further out per side): ~259 -> ~262 mm, still fine.
//      No other interface changes; not re-run for volume (this rev ADDS
//      material at the ears, it is not a lightening pass).
//
// rev 4 (user request): ROOT GUSSET RIB -- an additional structural
//   "stability ridge" per leg.  A new fin-style buttress (same rev 5/6
//   three-zone ridge profile as the standoff fins, but wider/taller/
//   longer) bridges each corner standoff out to the socket collar pad,
//   bracing the leg where the angled socket cantilevers off the flat
//   flange.  Aimed at az 33 -- the only clear lane through the congested
//   corner (rope hole at [65,85], fins at -25 and +35): it clears the
//   rope-hole top (~1.7 mm) on its inboard edge and fuses with fin 2 on
//   its outboard edge into one combined buttress.  Tip lands on the pad
//   deck (78.3, 101.9).  Wholly outboard of the battery (X >= 51.5 vs
//   battery |X| <= 48) and below the standoff tops, so no interference.
//   See the [Root gusset ribs] parameter block for all clearance math.
//
// rev 5 (user request): SECOND gusset rib per leg.  Adds a fin on the
//   direct standoff -> socket-root line (az 15) that runs OVER the rope
//   hole (user explicitly OK'd crossing the holes).  rope_cuts still
//   bores its 6 mm hole through the rib -> a reinforced eyelet.  Fills
//   the gap between fin -25 and the rev-4 rib (az 33).  Same fin-style
//   construction; GUSSET_RIBS is now a [az,len,w,ridge] list (2 entries).
//   Tip (80.5, 92.3), on the pad; all other clearances as the rev-4 rib.
//
// rev 6 (user request): both gusset ribs THINNER (W 6.5/6.0 -> 4.5) and
//   EXTENDED to the collar/barrel edge (len 32/30 -> 37.5/34.5) so they
//   reach out to where the strut tube inserts, feathering into the collar
//   blend.  Tips kept at X <= 85 (still on the pad deck) so the rib base
//   never floats off the collar.  See [Root gusset ribs] for the math.
//
// rev 7 (user request): LEG-STABILITY GUSSET BEEF-UP (top face).  The
//   user wants stiffer legs.  Design finding this rev: the socket BARREL
//   itself is a poor place to add material -- it is already a 5.8 mm-wall
//   billet wrapped by the collar at the root (a fin hugging it is
//   geometrically buried and adds ZERO volume, verified on the STL), and
//   any fin further down the leg runs into the pinch-clamp grip zone
//   (slot + ears at stations 20/34) where extra hoop stiffness fights the
//   weak M4-NYLON clamp bolt and could spoil the CF-tube grip.  So the
//   stiffening goes where it does real work and touches nothing critical:
//   the TOP-face gusset ribs that tie each leg's collar back into the
//   corner standoff (the nearest plate bolt) -- the direct leg -> plate
//   load path.  Changes to GUSSET_RIBS: both existing ribs WIDENED
//   (rib A 4.5 -> 6.5, rib B 4.5 -> 7.0) and their ridge raised 11 -> 12;
//   a THIRD rib added at az 24 (len 36, w 6.5) threading the direct
//   standoff -> socket-root lane between the old az 15 and az 33 ribs, so
//   the three now merge into one gusset fan off the standoff.  All tips
//   still land at X <= 85 on the pad deck.  As in rev 6 the ribs live
//   ABOVE the flange-top plane and simply BRIDGE OVER the rope-hole /
//   deck-port openings (which stop at that plane) -- nothing is bored
//   through, so no clearance to those holes is required.  Ribs sit below
//   the standoff tops (ridge 12 vs standoff 22.49) and outboard of the
//   battery (X >= ~55 vs |X| <= 48) -- zero interference, no clamp
//   interaction, and they print exactly as the existing standoff fins do
//   (no new supports).  STIFFNESS-FIRST (user's call): this rev ADDS
//   material -- the ~30 % aero weight target is intentionally NOT held.
//   New STL volume 326.7 cm3 (25.8 % lighter than the rev 8 baseline
//   440.3 cm3; +6.2 cm3 vs the TRUE rev-6 figure 320.5 -- the old header's
//   305 was the rev-2 baseline, before rev 3-6 added the ears + ribs).
//   Footprint unchanged: the ribs stay within the barrel's Y envelope
//   (bed still ~259 x 224 mm, height ~78.8 mm).
//
// NOT touched (strength- or fit-critical, per rev 2-8 history):
//   SOCKET_OD 32 barrel + 4.5 floor + SOCKET_L, ear bosses/root
//   fillets (rev 7), fin azimuths/profile (rev 5/6), all coves (rev 8,
//   fully parametric -- they follow the slimmed pad automatically),
//   RAIL_T, standoff base fillets, FLANGE_T (battery plane), all
//   fastener stacks, battery keep-out.
//
// PRINT  Same plan as rev 8: modeled +Z up, PRINTED UPSIDE-DOWN (flip
//        180 deg in the slicer; 8 standoff tips on the bed).  Bed
//        footprint ~259 x 224 mm, height ~78 mm.  FULL supports under
//        the flange underside + socket blind floors + ear bosses
//        (MANDATORY, unchanged); support BLOCKER over the pinch slots.
//        NEW in this rev: the corner-shell voids open TOWARD THE PRINT
//        TOP -- support-free, keep auto-supports out of them with a
//        blocker if the slicer tries; rail spar windows print as
//        horizontal bridges (cosmetic sag OK, no reaming needed -- they
//        are not bores); flange slots print as vertical walls.  Ear
//        bolt bores: ream to 4.5 mm post-print (rev 3, M4 nylon); the
//        hex-nut pockets print as a downward-facing (in the flipped
//        orientation, UPWARD) cavity in the far ear -- support-free,
//        drop the nut in before threading the bolt.
//        REV 7: the widened / added top-face gusset ribs print exactly as
//        the existing standoff fins -- ridge lines on the (flipped:
//        downward-facing) flange top, no new supports.
//        PETG 235/80, 0.24 mm layers, 5 perimeters, 40-50 % gyroid.
//
// COORDS  +X drone right, +Y drone forward, +Z up toward the plate.
//         Flange spans Z = -28.44 .. -22.49.  Socket roots at
//         [+/-88, +/-94, -33.94] (identical to the rev 8 parent);
//         axes 65 deg down-outboard (rev 2), mouths at
//         [+/-105.75, +/-94, -72.00].
//
// HARDWARE  Plate stack unchanged: 8x M3x35 SHCS + nylock.  PINCH CLAMP
//           (rev 3): 8x M4 NYLON pinch bolts (~M4x20) + 8x M4 NYLON hex
//           nuts, captive in the far-ear hex pockets -- no heat-set
//           inserts anymore.  ALL nylon/brass/aluminum -- NO steel, NO
//           zinc (magnetometer hygiene, whole airframe).
//
// COMPANION PARTS  20 mm OD CF strut tubes down to
//           landing_gear_skid_joint.scad.  !! rev 2: that part (and the
//           _rounded variant) still carry STRUT_ANGLE = 60 -- they must
//           be bumped to 65 to match this file before printing a set.
//
// AuPt Industries LLC - rev 7 - 2026-07-19
// =====================================================================


/* [Output] */
PART = "main";                 // "main" | "preview"


/* [Battery - reference only] */
BAT_L = 215.9;
BAT_W = 96;
BAT_H = 69;


/* [Drone mount - carried over verbatim from battery_cradle_landing_gear.scad rev 8] */
INNER_DX      = 103;           // corner pair X-spacing  (H-A and E-D)
INNER_Y       = 84.49;         // corner pair Y          (derived from A-B = 74.5)
MIDDLE_DX     = 105.4;         // middle pair X-spacing  (G-B and F-C)
MIDDLE_X      = MIDDLE_DX/2;   // +/-52.7
MIDDLE_Y_HALF = 10;            // middle pair half-Y    (B-C = 20 / 2)
PLATE_T       = 3.55;
BOLT_D        = 3.6;           // M3 shaft clearance
CBORE_D       = 6.0;           // M3 socket head + slop
CBORE_H       = 2.0;           // shallow recess
STANDOFF_H    = 22.49;         // wire-cover clearance stem
STANDOFF_D    = 10;


/* [Platform outline] */
FLANGE_T     = 5.95;
FLANGE_EXT_X = 18;
FLANGE_EXT_Y = 18;
PLAT_R       = 10;             // aero rev 1: 5 -> 10, softer outline corners
END_LOBE_R   = 18;             // organic lobe around each corner bolt


/* [Aero lightening - flange openings] */
// Rounded slots [x, y, w, l, corner_r] replacing the rev 8 hex cutouts.
// Clearances (verified by hand, see header item 1): center slot edge
// X 41 vs middle-standoff fillet footprint edge 43.7 (2.9 mm) and cbore
// edge 49.7 (8.9 mm); row-2 slot edge X 46 vs strap slot inner face
// 50.6 (4.6 mm full-thickness web -- the lightly-loaded inboard side of
// the strap bridge); row-3 slot corner (31, 74.5) vs corner lobe
// (22.8 mm to lobe centre, r 18 -> 4.8 mm margin) and vs branding caps
// (~77+) 2.5 mm.
LIGHT_CUTOUTS = [
    [  0,   0, 82, 56, 18],    // central bay
    [  0,  47, 92, 26, 11],    // fwd bay (between center rib and straps)
    [  0, -47, 92, 26, 11],    // aft bay
    [  0,  70, 62,  9,  4.5],  // fwd accent slot (below brand zone)
    [  0, -70, 62,  9,  4.5],  // aft accent slot
];
// Top-face relief pods -- shallow recessed panels milled into the
// flange TOP face outboard of the strap slots (over the rail band, so
// a full built-up section remains beneath).  2.8 deep, 3.15 mm skin
// left.  Margins: strap slot outer face X 53.6 -> 3.4 mm; flange edge
// 70.7 -> 3.7 mm; rope holes at |Y| 85 far clear.  Print: floors sit
// on the same supports-everywhere region as the rest of the flange top.
TOP_PODS = [ [62, 47], [-62, 47], [62, -47], [-62, -47] ];
TOP_POD_W = 10;
TOP_POD_L = 22;
TOP_POD_R = 4;
TOP_POD_DEPTH = 3.0;

// Deck ports: one small rounded through-port per corner block deck,
// opening into the shell void -- inspection / drainage / a way to dig
// support material out if any sneaks in.  Sits in the fin-free deck
// zone (fin 2's path crosses X 72..82 at Y >= 98.8, port stays at
// Y <= 92.5 -- > 6 mm margin; fins 1/3 never enter the zone).
DECK_PORT_POS = [77, 88];      // canonical (+X,+Y); four_corners() mirrors
DECK_PORT_W = 10;
DECK_PORT_L = 9;
DECK_PORT_R = 3.5;
// End scallop: smooth concave arc waisting each Y-end of the flange
// between the corner lobes.  Chord half-width / sagitta; the cut circle
// radius + centre are derived (see derived section).  Clears the corner
// lobes by 7.7 mm and the branding box by ~4.5 mm (verified by hand).
SCALLOP_HALF_CHORD = 33;
SCALLOP_SAG        = 14;


/* [Aero lightening - rail spar windows] */
// Stadium windows through the rail (world X direction), full-round
// ends, centred on the rail's Z mid-plane: solid rail -> top/bottom
// chord spar.  Chords (RAIL_T - H)/2 = 2.5 mm; posts between windows
// 8 mm; outermost window edge Y 71, collar zone starts 76.  Window top
// edge sits 0.5 mm below the rail cove's lowest reach (verified:
// -30.94 vs -30.44).
RAIL_WIN_Y = [-60, -30, 0, 30, 60];   // window centres along Y, per rail
RAIL_WIN_L = 24;                      // stadium overall length (Y);
                                      // 6 mm posts between windows
RAIL_WIN_H = 5.5;                     // stadium height (Z); end r = H/2;
                                      // chords (RAIL_T - H)/2 = 2.25,
                                      // window top -30.69 stays below
                                      // the rail cove reach (-30.44)


/* [Aero lightening - corner shell voids] */
// Each corner block is hollowed from its bottom (pad-floor) face into a
// shell.  In the flipped print orientation the mouth faces up --
// support-free.  Keep-outs inside the void (see corner_void_neg()):
// full barrel + 0.5 margin, wing sector + margin, rope-hole boss tube,
// deck web under the fin landing zone.
VOID_WALL     = 2.5;    // perimeter wall left standing (pad sides)
VOID_DECK_WEB = 2.8;    // web left under the collar deck / flange top
VOID_R        = 6;      // void plan-corner rounding
VOID_BARREL_CLEAR = 0.5;// void never comes closer than this to the
                        // barrel OUTER surface -- the 5.8 mm barrel
                        // wall (leg strength, rev 2) is never thinned
VOID_ROPE_WALL = 3.0;   // closed boss tube left around each rope hole


/* [Cutouts - retired] */
// The rev 8 hex CUTOUTS table is replaced by LIGHT_CUTOUTS above; hex
// cutter kept out of this file entirely (aero: no polygonal corners).


/* [Strap slots - carried over verbatim, two 7/8" nylon straps] */
STRAP_W      = 24;
STRAP_H      = 3;
STRAP_X      = 52.1;
STRAP_Y_HALF = 47.24;


/* [Rope holes - carried over verbatim] */
ROPE_HOLE_D = 6;
ROPE_HOLES = [
    [-65,  85], [ 65,  85],
    [-65, -85], [ 65, -85],
];
ROPE_HOLE_PP = [65, 85];       // the canonical (+X,+Y) rope hole -- used
                               // by the corner void's boss keep-out
                               // (four_corners() mirrors it to the rest)


/* [Landing gear sockets - design-memo numbers, locked, verbatim] */
SOCKET_ANGLE   = 65;           // deg from HORIZONTAL -- rev 2: 60 -> 65
                               // per user (steeper legs).  Everything
                               // downstream (SOCK_ROT_Y, collar hull,
                               // shell-void keep-outs, rope-tunnel
                               // depth) derives from this parameter.
SOCKET_OD      = 32;           // wall 5.8 mm -- strength upgrade, locked
SOCKET_L       = 42;           // along the socket's own axis
SOCKET_BORE_D  = 20.4;         // 20 mm CF strut tube + FDM clearance
FLOOR_T        = 4.5;          // blind floor at the root end
SOCK_ROOT_X    = 88;
SOCK_ROOT_Y    = 94;
SOCK_ROOT_Z    = -33.94;


/* [Pinch clamp - rev 3: M4 nylon bolt + captive nut, beefier ears] */
SLOT_W   = 2.5;
EAR_BOSS_D = 18;               // rev 3: 15 -> 18 (more substantial ear)
EAR_THICK  = 12;               // rev 3: 10 -> 12 (thicker plate, more
                               // bearing area under the nut/bolt head)
EAR_STANDOFF = 4;
EAR_ROOT_FILLET_D = 24;        // rev 3: 20 -> 24 (bigger barrel-blend
                               // disk -> stiffer ear root, no notch)
EAR_Z_POS  = [20, 34];
// rev 3: M3 brass heat-set insert -> M4 NYLON bolt + captive M4 NYLON
// hex nut.  The bolt runs through both ears (local +Y); a hex pocket in
// the far (+Y) ear traps the nut against rotation, so you tighten from
// the bolt-head side only.  All-nylon is even BETTER for magnetometer
// hygiene than the old brass (zero ferrous, zero permeability either
// way, but no metal near the sensor at all now).
EAR_HOLE_D  = 4.5;             // M4 nylon shaft clearance (model value;
                               // ream to 4.5 post-print if it closes up)
EAR_NUT_AF     = 7.0;          // M4 hex nut width across flats (DIN 934)
EAR_NUT_CLEAR  = 0.4;          // print clearance on the flats (per side
                               // total) so the nut drops in but can't spin
EAR_NUT_DEPTH  = 4.0;          // pocket depth: a full M4 nut (3.2 mm)
                               // seats flush + slop; bump to 5.5 for a
                               // nyloc lock nut


/* [Gussets - keep-out and side rails, carried over verbatim] */
KEEPOUT_X = 55;                // HARD battery keep-out: no material
                               // below Z_FLANGE_BOT with |X| < 55
RAIL_X0 = 61;                  // aero rev 1: 58 -> 61 (rail narrowed
                               // 12.7 -> 9.7 wide; the old 58 was a
                               // clearance bound, not a structural
                               // number -- the middle-bolt counterbore
                               // clearance IMPROVES 2.3 -> 5.3 mm, and
                               // the rope holes at |X| 65 stay fully
                               // enclosed inside the 61..70.7 band)
RAIL_Y0 = -SOCK_ROOT_Y;
RAIL_Y1 =  SOCK_ROOT_Y;
RAIL_T  = 10;                  // rev 4 reinforcement height KEPT -- the
                               // spar windows live between full-height
                               // chords instead of shaving the section
RAIL_TAB_OVERSHOOT = 6;
RAIL_EDGE_R = 3;


/* [Root collar - pad slimmed, aero rev 1] */
// The rev 4-8 pad (X1 96, Y half 18, R 12) was sized when the block was
// a solid billet; as a 2.5 mm-walled shell the same footprint is dead
// volume.  Slimmed to X1 86 / Y half 14 / R 6 -- still wraps the full
// barrel root circumference (the hull does that regardless of pad
// size), still spans flange-bottom to flange-top (rev 4 ledge fix
// kept), still shares the rail's inboard face.  Fins 2/3 are shortened
// in step so their tips keep landing ON the pad deck (see FINS).
COLLAR_PAD_X0 = RAIL_X0;
COLLAR_PAD_X1 = 86;            // aero rev 1: 96 -> 86
COLLAR_PAD_Y_HALF = 14;        // aero rev 1: 18 -> 14 (pad Y 80..108)
COLLAR_PAD_R = 6;              // aero rev 1: 12 -> 6
COLLAR_Z_MAX = 10;             // aero rev 1: 14 -> 10 -- slimmer hull
                               // blend; first ear boss starts at local
                               // z 16, so the rev 8 clamp-safety buffer
                               // grows 2 -> 6 mm

/* [End wing - slimmed fairing, aero rev 1] */
WING_T         = 3.8;          // aero rev 1: 6 -> 3.8
WING_ARC       = 95;           // aero rev 1: 130 -> 95; ears occupy
                               // azimuth 180 +/-20, wrap edge now at
                               // +/-47.5 -> 112.5 deg clamp buffer
WING_SOCK_FRAC = 0.65;         // aero rev 1: 0.85 -> 0.65
WING_TAPER     = 4;


/* [Standoff fins - carried over verbatim from rev 5/6] */
FIN_W            = 4;
FIN_Z_MAX        = -1.0;
FIN_OUTER_SLIVER = 0.4;
FIN_INNER_R      = 5;
FIN_EMBED        = 1.5;
FIN_RIDGE_H   = 8;
FIN_TAPER_IN  = 6;
FIN_TAPER_OUT = 6;
// aero rev 1: fins 2/3 shortened 44 -> 36 and 30 -> 24 to keep landing
// ON the slimmed pad deck (same rev 5/6 design intent: reach across the
// corner block).  Tip-corner math re-verified by hand for the new pad
// (X 61..86, Y 80..108, R 6):
//   fin 2 (35 deg, 36): tip (81.0, 105.1); worst tip corner
//     (82.2, 106.7) -> 5.2 mm from the (80, 102) R6 corner-arc centre,
//     inside.  fin 3 (60 deg, 24): tip (63.5, 105.3); worst corner
//     (61.8, 106.3) -> 4.8 mm from the (64, 102) corner centre, inside.
//   fin 1 unchanged (flange-edge-limited, not pad-limited).
// Rope-hole clearance is unchanged by length (azimuths untouched).
FINS = [ [-25, 20], [35, 36], [60, 24] ];


/* [Root gusset ribs - leg stability ridges, standoff -> collar/barrel] */
// Slim buttresses in the standoff-fin style (same rev 5/6 three-zone
// ridge profile), each bridging the corner standoff out to the socket
// collar to brace the leg where the angled socket cantilevers off the
// flat flange -- the real stress concentration.
// Each entry: [azimuth_deg, length, width, ridge_height].
//   rib A (az 33): threads the inboard lane past the rope hole [65,85]
//     (inboard edge Y ~= 90.6 at X 65, ~2.6 mm clear) and fuses with
//     fin 2 into one buttress.  rev 6: len 32 -> 37.5 so the tip reaches
//     the forward pad edge; tip (83.0, 104.9), still inside the pad
//     (X 61..86, Y 80..108).
//   rib B (az 15): the direct standoff -> socket-root line; grazes the
//     top of the rope hole (user OK'd crossing holes).  rev 6: len 30 ->
//     34.5 so the tip reaches the pad's outboard (barrel) edge; tip
//     (84.8, 93.4), where it feathers into the collar/barrel blend.
// rev 6 also thins both ribs (W 6.5 / 6.0 -> 4.5) per user.  NOTE the
// rope-hole and deck-port cuts both stop at the flange-top plane, and the
// ribs live ABOVE it, so the ribs are NOT bored through -- they simply
// bridge over those openings (which stay open below).  All tips stay at
// X <= 85 so the rib base always lands on the pad deck (collar top = flange
// top there); running onto the barrel root (X > 86, where the collar top
// drops below the flange plane) would float the rib -- deliberately avoided.
// Both sit at X >= 51.5, wholly outboard of the battery (|X| <= 48) and
// below the standoff tops (ridge 12 vs standoff 22.49) -- no interference.
// rev 7: both ribs WIDENED and ridge raised 11 -> 12, and a THIRD rib
// added at az 24 (the direct standoff -> socket-root lane, between the old
// 15 and 33) so the three merge into one gusset fan off the corner
// standoff -- the leg-stability beef-up.  All tips still land at X <= 85:
//   rib A az33 len37.5 -> tip (82.95, 104.91); rib C az24 len36 -> tip
//   (84.39, 99.13); rib B az15 len34.5 -> tip (84.82, 93.42).  The ribs
//   bridge OVER the rope-hole/deck-port openings (both stop at the
//   flange-top plane), so widening them past those holes is free -- no
//   bore, no clearance needed.  Ridge 12 < standoff top 22.49; inner
//   bases at X ~55 stay outboard of the battery (|X| <= 48).
GUSSET_RIBS = [
    [33, 37.5, 6.5, 12],  // rib A: widened 4.5->6.5, to fwd pad / fin 2
    [24, 36.0, 6.5, 12],  // rib C (rev 7): mid-fan, direct standoff->collar
    [15, 34.5, 7.0, 12],  // rib B: widened 4.5->7.0, to the barrel edge
];


/* [Cove transitions - carried over verbatim from rev 8] */
COLLAR_COVE_R = 10;
RAIL_COVE_R = 2.0;
COVE_OVERLAP = 0.2;


/* [Branding - carried over verbatim] */
BRAND_TEXT  = "AuPt Industries";
BRAND_FONT  = "Helvetica";
BRAND_SIZE  = 7;
BRAND_DEPTH = 1.2;
BRAND_POS   = [0, 82];


/* [Preview] */
SHOW_REF_TUBES = true;
REF_TUBE_LEN   = 120;


/* [Rendering] */
$fn = 96;
e = 0.01;


// -------- derived --------
PLAT_W = max(INNER_DX, MIDDLE_DX) + 2*FLANGE_EXT_X;      // ~141.4 mm
PLAT_L = 2*INNER_Y + 2*FLANGE_EXT_Y;                     // ~205 mm

RAIL_X1 = PLAT_W/2;             // rail outboard face, flush with flange edge

Z_FLANGE_TOP = -STANDOFF_H;
Z_FLANGE_BOT = Z_FLANGE_TOP - FLANGE_T;

FIN_TALL_H = FIN_Z_MAX - Z_FLANGE_TOP;

BOLT_POSITIONS = [
    [-INNER_DX/2,  INNER_Y], [ INNER_DX/2,  INNER_Y],
    [-MIDDLE_X,  MIDDLE_Y_HALF], [ MIDDLE_X,  MIDDLE_Y_HALF],
    [-MIDDLE_X, -MIDDLE_Y_HALF], [ MIDDLE_X, -MIDDLE_Y_HALF],
    [-INNER_DX/2, -INNER_Y], [ INNER_DX/2, -INNER_Y],
];

END_BOLT_POSITIONS = [
    [-INNER_DX/2,  INNER_Y], [ INNER_DX/2,  INNER_Y],
    [-INNER_DX/2, -INNER_Y], [ INNER_DX/2, -INNER_Y],
];

SLOT_POSITIONS = [
    [-STRAP_X,  STRAP_Y_HALF], [ STRAP_X,  STRAP_Y_HALF],
    [-STRAP_X, -STRAP_Y_HALF], [ STRAP_X, -STRAP_Y_HALF],
];

SOCK_ROOT = [SOCK_ROOT_X, SOCK_ROOT_Y, SOCK_ROOT_Z];
SOCK_ROT_Y = 90 + SOCKET_ANGLE;   // maps local +Z onto the SOCKET_ANGLE-
                                  // from-horizontal socket axis (rev 8
                                  // proof; th = 90 + A, NOT th = -A)

RAIL_Z0 = Z_FLANGE_BOT - RAIL_T;
RAIL_Z1 = Z_FLANGE_BOT;

COLLAR_PAD_Z0 = Z_FLANGE_BOT - RAIL_T;
COLLAR_PAD_Z1 = Z_FLANGE_TOP;

SLOT_REACH = SOCKET_OD/2 + EAR_STANDOFF + EAR_BOSS_D/2 + 2;

// rev 3: circum-diameter of the captive hex-nut pocket.  A cylinder with
// $fn = 6 is drawn to its across-CORNERS diameter, so scale the target
// across-FLATS up by 1/cos(30) to land the flats at EAR_NUT_AF + clear.
EAR_NUT_CORNER_D = (EAR_NUT_AF + EAR_NUT_CLEAR) / cos(30);

// Parametric worst-case collar depth (rev 3 formula, verbatim) -- the
// rope-hole tunnel floor.  COLLAR_Z_MAX 14 -> 10 makes this SHALLOWER
// (-50.60 vs rev 8's -54.06); still comfortably below COLLAR_PAD_Z0
// (-38.44), so the rope tunnels stay full-depth.
COLLAR_Z_DEEPEST = SOCK_ROOT_Z - (SOCKET_OD/2)*cos(SOCKET_ANGLE)
                                - COLLAR_Z_MAX*sin(SOCKET_ANGLE);

// rev 8 cove geometry (verbatim)
COVE_WALL_Y = SOCK_ROOT_Y - COLLAR_PAD_Y_HALF;   // 76
COVE_ARC_X0 = COLLAR_PAD_X0 + COLLAR_PAD_R;      // 70
COVE_ARC_X1 = COLLAR_PAD_X1 - COLLAR_PAD_R;      // 84
COVE_ARC_Y  = COVE_WALL_Y + COLLAR_PAD_R;        // 88
COVE_THETA_SAFE = 180 + acos((COVE_ARC_X0 - KEEPOUT_X)
                              / (COLLAR_PAD_R + COLLAR_COVE_R)) + 2;

// aero rev 1: end scallop cut circle -- radius/centre from chord +
// sagitta.  R = (c^2 + s^2) / 2s with c = half chord.  With the locked
// numbers: R = (33^2 + 14^2)/28 = 45.89, centre Y = 134.38.  Lobe
// clearance: |(51.5, 84.49) - (0, 134.38)| = 71.7 -> 7.8 mm outside
// the cut circle even including the 18 mm lobe radius; deepest reach
// Y 88.5 at X = 0 -> ~3 mm above the branding caps.
SCALLOP_R  = (SCALLOP_HALF_CHORD*SCALLOP_HALF_CHORD + SCALLOP_SAG*SCALLOP_SAG)
             / (2*SCALLOP_SAG);
SCALLOP_CY = PLAT_L/2 - SCALLOP_SAG + SCALLOP_R;

// aero rev 1: corner shell void box (canonical +X,+Y corner)
VOID_X0 = RAIL_X0 + 3;                                  // 64 -- inboard wall
VOID_X1 = COLLAR_PAD_X1 - VOID_WALL;                    // 83.5 outboard
VOID_Y0 = COVE_WALL_Y + VOID_WALL;                      // 82.5 fore wall
VOID_Y1 = SOCK_ROOT_Y + COLLAR_PAD_Y_HALF - VOID_WALL;  // 105.5 aft wall
VOID_Z_TOP = Z_FLANGE_TOP - VOID_DECK_WEB;              // deck web above


// ---------- helpers ----------
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

// 2D rounded rectangle -- the aero flange openings (no polygon corners
// anywhere on this part).
module rrect2d(w, l, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r)])
                circle(r = r);
}

// four_corners(): one canonical (+X,+Y) child mirrored to all four
// corners -- no per-corner re-authoring (rev 8, verbatim).
module four_corners() {
    children();
    mirror([1, 0, 0]) children();
    mirror([0, 1, 0]) children();
    mirror([1, 0, 0]) mirror([0, 1, 0]) children();
}

module two_sides() {
    children();
    mirror([1, 0, 0]) children();
}

// keepout_clip() (rev 2 item A, verbatim): battery envelope guarantee.
module keepout_clip() {
    BIG = 1000;
    union() {
        translate([-BIG, -BIG, Z_FLANGE_BOT])
            cube([2*BIG, 2*BIG, 2*BIG]);
        translate([KEEPOUT_X, -BIG, -BIG])
            cube([BIG - KEEPOUT_X, 2*BIG, 2*BIG]);
        translate([-BIG, -BIG, -BIG])
            cube([BIG - KEEPOUT_X, 2*BIG, 2*BIG]);
    }
}

module angular_wedge(azimuth_centre, arc, big) {
    a0 = azimuth_centre - arc/2;
    a1 = azimuth_centre + arc/2;
    linear_extrude(height = 2*big, center = true)
        polygon(points = [[0, 0],
                           [big*cos(a0), big*sin(a0)],
                           [big*cos(a1), big*sin(a1)]]);
}

// rev 8 cove machinery, verbatim
module cove_profile(r) {
    difference() {
        translate([-COVE_OVERLAP, -r])
            square([r + COVE_OVERLAP, r + COVE_OVERLAP]);
        translate([r, -r])
            circle(r = r);
    }
}

module cove_wedge_yconst(x0, x1, wall_y, r) {
    translate([x0, wall_y, Z_FLANGE_BOT])
        rotate([0, 0, 90])
            rotate([90, 0, 0])
                mirror([1, 0, 0])
                    linear_extrude(height = x1 - x0)
                        cove_profile(r);
}

module cove_wedge_xconst(y0, y1, wall_x, r) {
    translate([wall_x, y0, Z_FLANGE_BOT])
        rotate([-90, 0, 0])
            linear_extrude(height = y1 - y0)
                rotate([0, 0, 180])
                    cove_profile(r);
}


// =====================================================================
// AERO FLANGE OPENINGS  (replaces the rev 8 hex varied_cutouts())
// =====================================================================
module aero_cutouts() {
    for (c = LIGHT_CUTOUTS)
        translate([c[0], c[1], Z_FLANGE_BOT - e])
            linear_extrude(height = FLANGE_T + 2*e)
                rrect2d(c[2], c[3], c[4]);
}

// End scallops -- one smooth concave arc per Y-end, cut full flange
// depth.  Standoffs/fins/lobes/brand all verified clear (see derived
// section + header item 1).
module end_scallop_cuts() {
    for (sy = [-1, 1])
        translate([0, sy*SCALLOP_CY, Z_FLANGE_BOT - e])
            cylinder(r = SCALLOP_R, h = FLANGE_T + 2*e);
}

// Top-face relief pods (see TOP_PODS) -- recessed rounded panels cut
// from the flange TOP face only.
module top_pod_cuts() {
    for (p = TOP_PODS)
        translate([p[0], p[1], Z_FLANGE_TOP - TOP_POD_DEPTH])
            linear_extrude(height = TOP_POD_DEPTH + e)
                rrect2d(TOP_POD_W, TOP_POD_L, TOP_POD_R);
}

// Deck port -- rounded through-opening in the corner block's deck web,
// into the shell void (canonical +X,+Y -- use four_corners()).
module deck_port_cuts() {
    translate([DECK_PORT_POS[0], DECK_PORT_POS[1], VOID_Z_TOP - 1])
        linear_extrude(height = VOID_DECK_WEB + 1 + e)
            rrect2d(DECK_PORT_W, DECK_PORT_L, DECK_PORT_R);
}


// =====================================================================
// RAIL SPAR WINDOWS  (aero rev 1, canonical +X rail -- use two_sides())
// =====================================================================
module rail_window_cuts() {
    zc = (RAIL_Z0 + RAIL_Z1)/2;
    for (wy = RAIL_WIN_Y)
        hull()
            for (sy = [-1, 1])
                translate([RAIL_X0 - 1, wy + sy*(RAIL_WIN_L/2 - RAIL_WIN_H/2), zc])
                    rotate([0, 90, 0])
                        cylinder(d = RAIL_WIN_H, h = RAIL_X1 - RAIL_X0 + 2);
}


// =====================================================================
// CORNER SHELL VOID  (aero rev 1, canonical +X,+Y -- use four_corners())
// Hollow the corner block from its bottom face, leaving a monocoque
// shell.  Built as (rounded slab) MINUS the keep-outs; the result is
// SUBTRACTED from the part, so material survives exactly at the shell
// walls and inside every keep-out:
//   - barrel keep-out: nothing inside SOCKET_OD/2 + VOID_BARREL_CLEAR
//     of the socket axis is removed -- the 5.8 mm leg wall is intact
//   - wing keep-out: the wing wrap sector (+10 deg / +0.5 mm margins)
//     is left solid behind the fairing
//   - rope boss: a VOID_ROPE_WALL tube stays closed around the rope
//     hole so the rope still runs in an enclosed bore
//   - deck web: void stops VOID_DECK_WEB below Z_FLANGE_TOP, keeping a
//     continuous plate under the standoff-fin landing zone
// =====================================================================
module corner_void_neg() {
    difference() {
        // The hollowing core: hull of (a) the inset pad slab and (b) an
        // inset copy of the collar's barrel-root slice (d and z-span
        // both shrunk by VOID_WALL).  Because both pieces are true
        // erosions of the collar hull's own generators, the hull of the
        // two stays >= VOID_WALL inside the collar's outer surface
        // everywhere (erosion property) -- so this also shells the hull
        // material that bulges BELOW the pad floor toward the barrel,
        // which a plain box void would miss.  The inset slice itself
        // lies entirely inside the barrel keep-out below and is
        // subtracted straight back out -- it only serves to pull the
        // core's envelope down around the barrel's flanks.  The core
        // crosses the pad's bottom face, so the shell opens downward
        // (upward in the flipped print orientation -- support-free).
        hull() {
            translate([(VOID_X0 + VOID_X1)/2, (VOID_Y0 + VOID_Y1)/2,
                       COLLAR_PAD_Z0 - e])
                rrect(VOID_X1 - VOID_X0, VOID_Y1 - VOID_Y0,
                      VOID_Z_TOP - COLLAR_PAD_Z0 + e, VOID_R);
            translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
                translate([0, 0, VOID_WALL])
                    cylinder(d = SOCKET_OD - 2*VOID_WALL,
                             h = max(COLLAR_Z_MAX - 2*VOID_WALL, e));
        }

        // barrel keep-out (full length + generous overshoot both ways)
        translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
            translate([0, 0, -30])
                cylinder(d = SOCKET_OD + 2*VOID_BARREL_CLEAR,
                         h = SOCKET_L + 60);

        // wing-wrap keep-out -- the faired sector stays solid-backed
        translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
            translate([0, 0, -30])
                intersection() {
                    cylinder(d = SOCKET_OD + 2*WING_T + 0.6, h = SOCKET_L + 60);
                    angular_wedge(0, WING_ARC + 6, SOCKET_OD + 2*WING_T + 20);
                }

        // rope-hole boss tube -- starts 8 below the pad floor so it
        // also covers any dip of the scoop core below COLLAR_PAD_Z0 at
        // the rope-hole XY (the core bottom there stays above ~-40.5;
        // 8 mm is comfortable overkill)
        translate([ROPE_HOLE_PP[0], ROPE_HOLE_PP[1], COLLAR_PAD_Z0 - 8])
            cylinder(d = ROPE_HOLE_D + 2*VOID_ROPE_WALL,
                     h = VOID_Z_TOP - COLLAR_PAD_Z0 + 10);
    }
}


// =====================================================================
// LANDING GEAR SOCKET + STRENGTHENING -- canonical (+X,+Y) corner,
// carried over verbatim from rev 8 except where a parameter above
// (WING_*, COLLAR_Z_MAX) feeds it.
// =====================================================================
module corner_unit_pos() {
    // Socket barrel
    translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
        cylinder(d = SOCKET_OD, h = SOCKET_L);

    // Pinch-clamp ear bosses (rev 7 geometry, verbatim) -- hull()ed to
    // a root-fillet disk so no reentrant notch at the barrel.
    translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
        for (ez = EAR_Z_POS)
            hull() {
                translate([-(SOCKET_OD/2), 0, ez - EAR_THICK/2])
                    cylinder(d = EAR_ROOT_FILLET_D, h = EAR_THICK);
                translate([-(SOCKET_OD/2 + EAR_STANDOFF), 0, ez - EAR_THICK/2])
                    cylinder(d = EAR_BOSS_D, h = EAR_THICK);
            }

    corner_collar_pos();
    corner_wing_pos();
    corner_standoff_fins_pos();
    corner_gusset_rib_pos();       // rev 4/5/7: leg stability ridge fan
    corner_cove_pos();
}

// standoff_fin (rev 6 three-zone ridge profile, verbatim)
module standoff_fin(azimuth, len) {
    translate([INNER_DX/2, INNER_Y, Z_FLANGE_TOP])
        rotate([0, 0, azimuth])
            rotate([90, 0, 0])
                linear_extrude(height = FIN_W, center = true)
                    polygon(points = [
                        [FIN_INNER_R - FIN_EMBED, 0],
                        [FIN_INNER_R - FIN_EMBED, FIN_TALL_H],
                        [FIN_INNER_R + FIN_TAPER_IN, FIN_RIDGE_H],
                        [len - FIN_TAPER_OUT, FIN_RIDGE_H],
                        [len, FIN_OUTER_SLIVER],
                        [len, 0],
                    ]);
}

module corner_standoff_fins_pos() {
    for (f = FINS)
        standoff_fin(f[0], f[1]);
}

// rev 4: root gusset rib -- same construction as standoff_fin (rev 5/6
// three-zone ridge), parameterised so it can be made wider/taller than a
// plain fin.  Braces the corner standoff to the socket collar pad.
module gusset_rib(azimuth, len, w, ridge_h) {
    translate([INNER_DX/2, INNER_Y, Z_FLANGE_TOP])
        rotate([0, 0, azimuth])
            rotate([90, 0, 0])
                linear_extrude(height = w, center = true)
                    polygon(points = [
                        [FIN_INNER_R - FIN_EMBED, 0],
                        [FIN_INNER_R - FIN_EMBED, FIN_TALL_H],
                        [FIN_INNER_R + FIN_TAPER_IN, ridge_h],
                        [len - FIN_TAPER_OUT, ridge_h],
                        [len, FIN_OUTER_SLIVER],
                        [len, 0],
                    ]);
}

module corner_gusset_rib_pos() {
    for (g = GUSSET_RIBS)
        gusset_rib(g[0], g[1], g[2], g[3]);
}

// Root collar (rev 3/4 construction, verbatim; slice length now
// COLLAR_Z_MAX = 10)
module corner_collar_pos() {
    hull() {
        translate([(COLLAR_PAD_X0 + COLLAR_PAD_X1)/2, SOCK_ROOT_Y, COLLAR_PAD_Z0])
            rrect(COLLAR_PAD_X1 - COLLAR_PAD_X0, 2*COLLAR_PAD_Y_HALF,
                  COLLAR_PAD_Z1 - COLLAR_PAD_Z0, COLLAR_PAD_R);
        translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
            cylinder(d = SOCKET_OD, h = COLLAR_Z_MAX);
    }
}

// End wing (rev 4 construction, verbatim; slimmed by WING_* above)
module corner_wing_pos() {
    wing_len = SOCKET_L * WING_SOCK_FRAC;
    wing_d   = SOCKET_OD + 2*WING_T;

    // 1. Root-end fillet -- explicit hull to the collar's pad box.
    hull() {
        translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
            intersection() {
                cylinder(d = wing_d, h = COLLAR_Z_MAX);
                angular_wedge(0, WING_ARC, wing_d + 20);
            }
        translate([COLLAR_PAD_X0, SOCK_ROOT_Y - COLLAR_PAD_Y_HALF, COLLAR_PAD_Z0])
            cube([COLLAR_PAD_X1 - COLLAR_PAD_X0, 2*COLLAR_PAD_Y_HALF,
                  COLLAR_PAD_Z1 - COLLAR_PAD_Z0]);
    }

    // 2. Main wrap body, arc-clipped, tapered at the mouth end.
    translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
        intersection() {
            union() {
                cylinder(d = wing_d, h = max(wing_len - WING_TAPER, e));
                hull() {
                    translate([0, 0, wing_len - WING_TAPER])
                        cylinder(d = wing_d, h = e);
                    translate([0, 0, wing_len])
                        cylinder(d = SOCKET_OD, h = e);
                }
            }
            angular_wedge(0, WING_ARC, wing_d + 20);
        }
}

// Cove transitions (rev 8, verbatim)
module corner_cove_pos() {
    cove_wedge_yconst(COVE_ARC_X0 - COVE_OVERLAP, COVE_ARC_X1 + COVE_OVERLAP,
                       COVE_WALL_Y, COLLAR_COVE_R);

    translate([COVE_ARC_X1, COVE_ARC_Y, 0])
        rotate([0, 0, 270])
            rotate_extrude(angle = 90)
                translate([COLLAR_PAD_R, Z_FLANGE_BOT])
                    cove_profile(COLLAR_COVE_R);

    translate([COVE_ARC_X0, COVE_ARC_Y, 0])
        rotate([0, 0, COVE_THETA_SAFE])
            rotate_extrude(angle = 270 - COVE_THETA_SAFE)
                translate([COLLAR_PAD_R, Z_FLANGE_BOT])
                    cove_profile(COLLAR_COVE_R);

    hull() {
        translate([COVE_ARC_X0, COVE_ARC_Y, 0])
            rotate([0, 0, COVE_THETA_SAFE])
                rotate_extrude(angle = 3)
                    translate([COLLAR_PAD_R, Z_FLANGE_BOT])
                        cove_profile(COLLAR_COVE_R);
        cove_wedge_xconst(COVE_ARC_Y - 3, COVE_ARC_Y, RAIL_X0, RAIL_COVE_R);
    }
}

// Rail profile / rail (rev 6 construction, verbatim)
module rail_profile() {
    hull() {
        translate([RAIL_X0, RAIL_Z0]) square([e, e]);
        translate([RAIL_X0, RAIL_Z1]) square([e, e]);
        translate([RAIL_X1 - RAIL_EDGE_R, RAIL_Z0 + RAIL_EDGE_R])
            circle(r = RAIL_EDGE_R);
        translate([RAIL_X1 - RAIL_EDGE_R, RAIL_Z1 - RAIL_EDGE_R])
            circle(r = RAIL_EDGE_R);
    }
}

module side_rail_pos() {
    rail_len = (RAIL_Y1 - RAIL_Y0) + 2*RAIL_TAB_OVERSHOOT;
    translate([0, RAIL_Y1 + RAIL_TAB_OVERSHOOT, 0])
        rotate([90, 0, 0])
            linear_extrude(height = rail_len)
                rail_profile();
}

module rail_cove_pos() {
    cove_wedge_xconst(-COVE_ARC_Y, COVE_ARC_Y, RAIL_X0, RAIL_COVE_R);
}

// Socket negatives (rev 8, verbatim)
module corner_unit_neg() {
    translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
        translate([0, 0, FLOOR_T])
            cylinder(d = SOCKET_BORE_D, h = SOCKET_L - FLOOR_T + e);

    translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
        translate([-SLOT_REACH, -SLOT_W/2, FLOOR_T])
            cube([SLOT_REACH, SLOT_W, SOCKET_L - FLOOR_T + e]);

    translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
        for (ez = EAR_Z_POS) {
            // M4 nylon bolt clearance -- full ear width, both halves
            translate([-(SOCKET_OD/2 + EAR_STANDOFF), -(EAR_BOSS_D/2 + 2), ez])
                rotate([-90, 0, 0])
                    cylinder(d = EAR_HOLE_D, h = EAR_BOSS_D + 4);
            // captive M4 nylon hex-nut pocket, cut into the far (+Y) ear
            // outer face; flats set vertical (rotate 30) so the nut can't
            // spin -- tighten from the bolt-head (-Y) side only
            translate([-(SOCKET_OD/2 + EAR_STANDOFF), EAR_BOSS_D/2 + e, ez])
                rotate([90, 0, 0])
                    rotate([0, 0, 30])
                        cylinder(d = EAR_NUT_CORNER_D, h = EAR_NUT_DEPTH + e,
                                 $fn = 6);
        }
}

module landing_gear_sockets_pos() { four_corners() corner_unit_pos(); }
module landing_gear_sockets_neg() { four_corners() corner_unit_neg(); }

// All landing-gear positives, keep-out-clipped (rev 2 item A, verbatim)
module landing_gear_structure_pos() {
    intersection() {
        union() {
            two_sides() side_rail_pos();
            two_sides() rail_cove_pos();
            landing_gear_sockets_pos();
        }
        keepout_clip();
    }
}

module ghost_tube_unit() {
    translate(SOCK_ROOT) rotate([0, SOCK_ROT_Y, 0])
        translate([0, 0, FLOOR_T])
            cylinder(d = SOCKET_BORE_D - 0.4, h = REF_TUBE_LEN);
}


// =====================================================================
// PLATFORM  (base cradle additive geometry, verbatim except PLAT_R)
// =====================================================================
module base_flange_and_standoffs() {
    translate([0, 0, Z_FLANGE_BOT])
        rrect(PLAT_W, PLAT_L, FLANGE_T, PLAT_R);
    for (p = END_BOLT_POSITIONS)
        translate([p[0], p[1], Z_FLANGE_BOT])
            cylinder(r = END_LOBE_R, h = FLANGE_T);
    for (p = BOLT_POSITIONS) {
        translate([p[0], p[1], Z_FLANGE_TOP])
            cylinder(d = STANDOFF_D, h = STANDOFF_H);
        translate([p[0], p[1], Z_FLANGE_TOP])
            cylinder(d1 = STANDOFF_D + 8, d2 = STANDOFF_D,
                     h = min(6, STANDOFF_H));
    }
}

module bolt_cuts() {
    for (p = BOLT_POSITIONS)
        translate([p[0], p[1], Z_FLANGE_BOT - e]) {
            cylinder(d = BOLT_D,  h = STANDOFF_H + FLANGE_T + 2*e);
            cylinder(d = CBORE_D, h = CBORE_H + e);
        }
}

module strap_cuts() {
    GUSSET_Z_BOT = RAIL_Z0;
    for (sp = SLOT_POSITIONS)
        translate([sp[0] - STRAP_H/2, sp[1] - STRAP_W/2, GUSSET_Z_BOT - e])
            cube([STRAP_H, STRAP_W, (Z_FLANGE_BOT + FLANGE_T) - GUSSET_Z_BOT + 2*e]);
}

module rope_cuts() {
    GUSSET_Z_BOT = COLLAR_Z_DEEPEST;
    for (rh = ROPE_HOLES)
        translate([rh[0], rh[1], GUSSET_Z_BOT - e])
            cylinder(d = ROPE_HOLE_D,
                     h = (Z_FLANGE_BOT + FLANGE_T) - GUSSET_Z_BOT + 2*e);
}

module brand_cut() {
    translate([BRAND_POS[0], BRAND_POS[1], Z_FLANGE_BOT - e])
        linear_extrude(height = BRAND_DEPTH + e)
            mirror([1, 0, 0])
                text(BRAND_TEXT, size = BRAND_SIZE, font = BRAND_FONT,
                     halign = "center", valign = "center");
}

module platform() {
    difference() {
        union() {
            base_flange_and_standoffs();
            landing_gear_structure_pos();
        }
        aero_cutouts();
        end_scallop_cuts();
        top_pod_cuts();
        two_sides() rail_window_cuts();
        four_corners() corner_void_neg();
        four_corners() deck_port_cuts();
        bolt_cuts();
        strap_cuts();
        rope_cuts();
        landing_gear_sockets_neg();
        brand_cut();
    }
}


// =====================================================================
// PREVIEW
// =====================================================================
module preview() {
    color("#3a3a3a")
        translate([-200, -200, 0])
            cube([400, 400, PLATE_T]);
    color("#555555")
        translate([0, 0, -11.11])
            cylinder(d = 100, h = 11.11);
    color("#f2a620") platform();
    if (SHOW_REF_TUBES)
        color([0.6, 0.6, 0.6, 0.4])
            four_corners() ghost_tube_unit();
}


// =====================================================================
if (PART == "main") platform();
else                 preview();
