// =====================================================================
// EFT E616P  -  Battery Riser / Spacer Plate  (rev 01-AI, 2026-09-27)
// =====================================================================
// rev 01c (2026-09-28, user request): the left and right vent windows
//      grow 5 mm on ALL four sides (VENT_GROW), 30 x 44 -> 40 x 54, same
//      centres, because a washer sits too close to the old edge.  Centre
//      column stays 30 x 44.  Resulting walls: 20 mm to the side rim,
//      16 mm to the end rim, 25 mm to the centre window, ~5.8 mm to the
//      nearest diagonal window.  (Supersedes rev 01b, which only
//      stretched them 5 mm toward the centreline.)
//
// A flat plate that sits ON TOP of the E616P carbon battery board and
// UNDER the battery.  Its only job is to lift the battery clear of M3
// bolt heads + washers that stand proud of the carbon board, so the
// battery sits flat instead of rocking on the hardware.
//
// Held down with double-sided tape (user decision) -> the underside is
// dead flat, no pegs, and the solid areas between windows are the tape
// landing strips.
//
// PRINT (user's setup): Bambu Lab A2L, 0.6 mm nozzle, CF-PETG.
//   * Print flat, top face up.  No supports.  0.3 mm layers.
//   * Every wall in this part is >= 3 mm, every slot >= 11 mm wide, so
//     the 0.6 mm nozzle has nothing fiddly to do.
//   * 3-4 walls + 25-40 % gyroid is plenty; the battery load is spread
//     over the whole face.
//
// MEASURED FROM THE SCAN (Scan_20260927.png, 300 dpi, letter paper as
// the reference - paper height checked at 3320 px ~= 279.4 mm):
//   * The carbon board overhangs the scanner on all four sides, so its
//     total width is NOT known (it is > 220 mm).  Its main BODY is
//     246 mm long between the two end-tab notches, and the slot pattern
//     is centred on that body.
//   * Slot pattern (origin = pattern centre, x across the board,
//     y along the board / toward the end tabs):
//       - 3 columns at x = -60, 0, +60
//       - 2 groups of 5 fine slots, 27.5 x 2.3 mm, rows y = +-60..+-100,
//         10 mm pitch (M3 cannot pass these - no bolts here)
//       - 3 wide slots 30 x 4.2 mm at y = 0 (M3 fits)
//       - 2 chevron bands of 7 diagonal slots ~43 x 5 mm at 45 deg,
//         centred y = +-29.3, x = -60..+60, 20 mm pitch (M3 fits)
//   * Tab holes on the end tabs are outside this spacer.
//
// HOW THE SPACER RELATES TO THE BOARD:
//   The spacer is a W x L rounded rectangle centred on the slot pattern.
//   Every board slot that an M3 can pass through gets an OVERSIZE window
//   in the spacer (11 mm wide vs. a 7 mm M3 washer) so a bolt head
//   anywhere along those slots pokes up through the spacer instead of
//   lifting it.  The fine-slot groups get one vent window each so air
//   can still reach the battery underside (VENT_WINDOWS = false makes
//   those areas solid for more tape surface).
//   If your bolts are somewhere else (drilled holes), add them to
//   EXTRA_POCKETS below as [x, y, diameter] in pattern coordinates.
//
// THICKNESS RULE:
//   T must exceed  bolt-head height + washer + tape thickness - the
//   spacer sits on the tape, the bolt head sits on the board.
//     M3 socket cap head 3.0 + washer 0.5 = 3.5 mm  -> T = 4.0 (default)
//     M3 button head     1.65 + 0.5      = 2.2 mm  -> T = 3.0 is enough
//   Tape thickness actually HELPS (lifts the spacer), so ignore it.
//
// PARTS:  set PART = "plate" (default) for the one-piece spacer.
//   If the plate is too big for the bed, PART = "left" / "right" gives
//   two halves split along the y axis with dovetail keys (glue or just
//   tape both halves down).
// =====================================================================

/* [Plate] */
W = 200;            // width across the board (x).  Battery is ~157 wide; board is > 220.
L = 246;            // length along the board (y).  246 = carbon board body between tab notches.
T = 4.0;            // thickness = battery lift.  See THICKNESS RULE.
CORNER_R = 8;       // outline corner radius
TOP_CHAMFER = 1.0;  // chamfer on the top perimeter edge (0 = none)

/* [Windows] */
BOLT_WIN_W  = 11;   // width of the windows over the M3-capable slots (washer 7 + 2 each side)
MID_WIN_L   = 36;   // window over the 30 mm centre slots
DIAG_WIN_L  = 46;   // window over the ~43 mm diagonal slots (overall length)
VENT_WINDOWS = true;// windows over the fine-slot groups (airflow / weight); false = solid tape area
VENT_W = 30;        // fine-slot group is 27.5 wide ...
VENT_L = 44;        // ... and 42.3 tall (5 rows @ 10 mm + 2.3)
VENT_R = 3;         // corner radius of the vent windows
VENT_GROW = 5;      // rev 01c: outer (left/right) vent windows grow this much on ALL four sides

/* [Extra bolt pockets] */
// [x, y, diameter] in pattern coordinates (mm).  Through-holes.
EXTRA_POCKETS = [];

/* [Output] */
PART = "plate";     // "plate" | "left" | "right"
SHOW_BOARD_PATTERN = false;  // ghost the measured carbon-board slots for a visual check

/* [Split joint] */
KEY_Y = [-112, -53, 53, 112];  // dovetail positions along the split (solid bands only)
KEY_D = 6;      // key depth into the right half
KEY_W = 12;     // key width at the tip
KEY_NECK = 8;   // key width at the neck
KEY_CLR = 0.15; // clearance per side on the socket

/* [Hidden] */
$fn = 48;
EPS = 0.01;
// measured board pattern
COL_X   = [-60, 0, 60];
FINE_Y  = [60, 70, 80, 90, 100];
FINE_L  = 27.5;  FINE_W = 2.3;
MID_L   = 30;    MID_W  = 4.2;
DIAG_Y  = 29.3;  DIAG_L = 43;  DIAG_W = 5;  DIAG_ANG = 45;
DIAG_X  = [-60, -40, -20, 0, 20, 40, 60];
VENT_YC = (FINE_Y[0] + FINE_Y[4]) / 2;   // 80

// ---------------------------------------------------------------------
// 2D helpers
// ---------------------------------------------------------------------
module rrect(w, l, r) {
    offset(r = r) square([w - 2*r, l - 2*r], center = true);
}
// stadium slot, overall length len, width w, centred, along +x, rotated a
module slot2d(len, w, a = 0) {
    rotate(a) hull() {
        translate([-(len - w)/2, 0]) circle(d = w);
        translate([ (len - w)/2, 0]) circle(d = w);
    }
}

// ---------------------------------------------------------------------
// windows (2D), in pattern coordinates
// ---------------------------------------------------------------------
module windows2d() {
    // centre wide slots (y = 0)
    for (x = COL_X) translate([x, 0]) slot2d(MID_WIN_L, BOLT_WIN_W);
    // chevron bands: "/" on +y, "\" on -y (mirror image of each other)
    for (s = [1, -1]) for (x = DIAG_X)
        translate([x, s * DIAG_Y]) slot2d(DIAG_WIN_L, BOLT_WIN_W, s * DIAG_ANG);
    // vent windows over the fine-slot groups
    // outer columns get VENT_GROW added on every side (centre column stays 30 x 44)
    if (VENT_WINDOWS)
        for (s = [1, -1]) for (x = COL_X) {
            g = (x == 0) ? 0 : VENT_GROW;
            translate([x, s * VENT_YC]) rrect(VENT_W + 2*g, VENT_L + 2*g, VENT_R);
        }
    // user pockets
    for (p = EXTRA_POCKETS) translate([p[0], p[1]]) circle(d = p[2]);
}

// ghost of the real carbon-board cut-outs, for eyeballing alignment
module board_pattern2d() {
    for (x = COL_X) {
        translate([x, 0]) slot2d(MID_L, MID_W);
        for (s = [1, -1]) for (y = FINE_Y) translate([x, s * y]) slot2d(FINE_L, FINE_W);
    }
    for (s = [1, -1]) for (x = DIAG_X)
        translate([x, s * DIAG_Y]) slot2d(DIAG_L, DIAG_W, s * DIAG_ANG);
}

// ---------------------------------------------------------------------
// 3D body
// ---------------------------------------------------------------------
module slab() {
    c = min(TOP_CHAMFER, T - 0.6);
    if (c > 0) {
        hull() {
            linear_extrude(T - c) rrect(W, L, CORNER_R);
            translate([0, 0, T - EPS]) linear_extrude(EPS)
                rrect(W - 2*c, L - 2*c, max(CORNER_R - c, 0.5));
        }
    } else {
        linear_extrude(T) rrect(W, L, CORNER_R);
    }
}

module plate() {
    difference() {
        slab();
        translate([0, 0, -1]) linear_extrude(T + 2) windows2d();
    }
}

// dovetail key profile (2D), pointing +x, base on x = 0
module key2d(clr = 0) {
    polygon([
        [-EPS,        -(KEY_NECK/2 + clr)],
        [KEY_D + clr, -(KEY_W/2 + clr)],
        [KEY_D + clr,  (KEY_W/2 + clr)],
        [-EPS,         (KEY_NECK/2 + clr)]
    ]);
}

module half(side) {   // side = -1 left (keys), +1 right (sockets)
    big = max(W, L) + 20;
    if (side < 0) {
        union() {
            intersection() {
                plate();
                translate([-big, -big/2, -1]) cube([big, big, T + 2]);
            }
            for (y = KEY_Y) translate([0, y, 0]) linear_extrude(T) key2d(0);
        }
    } else {
        difference() {
            intersection() {
                plate();
                translate([0, -big/2, -1]) cube([big, big, T + 2]);
            }
            for (y = KEY_Y) translate([0, y, -1]) linear_extrude(T + 2) key2d(KEY_CLR);
        }
    }
}

// ---------------------------------------------------------------------
// output
// ---------------------------------------------------------------------
if (PART == "plate")      plate();
else if (PART == "left")  half(-1);
else if (PART == "right") translate([6, 0, 0]) half(1);   // shown 6 mm apart; print as-is

if (SHOW_BOARD_PATTERN)
    %color("red") translate([0, 0, -1.5]) linear_extrude(1.5) board_pattern2d();
