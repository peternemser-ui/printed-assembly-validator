// =====================================================================
// ARRIS M900  -  Diagonal Sensor-Boom Brace  (rev 12)
// =====================================================================
// Two-connector structural triangle: a 14 mm OD CF diagonal brace runs
// from the M900 upper centre plate down/outboard to the existing 22 mm
// OD CF sensor boom.  Assembly A bolts flat to the top plate and holds
// the upper end of the brace in a split clamp.  Assembly B is a split
// clamp around the 22 mm boom carrying a second split clamp for the
// lower end of the brace.  Neither CF tube is drilled or bonded - both
// pull straight out when the caps are removed.
//
// REV 12 LOWER NODE GOES M6 NYLON.  Same argument as rev 4, one size
//        up: nylon is soft, so the extra section buys back strength,
//        and M6 nylon hex hardware is the common stock size.  An "M6"
//        row is added to hw_row (DIN 933 / 934: 10 mm A/F, 11.5 A/C,
//        4.0 head, 5.0 nut) and `hardware` defaults to it.  Everything
//        downstream - ear depth, bolt circle, spotfaces, traps - is
//        derived from the row, so no geometry was hand-edited.  The
//        boom and brace clamp ears widen and deepen (nut trap now
//        6.2 mm, ears ~7.7 mm).  Upper bracket is untouched (M3 brass).
//        Export: arris_m900_diagonal_brace_lower_m6-nylon.stl.  The
//        rev 11 M5 lower set is kept as arris_m900_diagonal_brace_lower.stl.
//
// REV 11 SOLVED FROM THE TUBE LENGTH.  Supersedes revs 8, 9 and 10,
//        which all failed the same way and are recorded only so the
//        mistake is not made a fourth time.
//
//        The 14 mm tube is 874 mm long and the plate-to-boom gap is
//        about 220 mm.  The tube length is the one HARD number in this
//        joint - it is cut stock, not an estimate - so the geometry is
//        solved from it:
//
//            stop-to-stop = 874 + 1 end relief = 875.0 mm
//            drop         = 34 - (-220 + 30)   = 224.0 mm
//            angle        = asin(224/875)      =  14.83 deg
//            run          = sqrt(875^2-224^2)  = 845.84 mm
//            boom x       = 95 + 845.84        = 940.84 mm
//
//        The calculated cut then comes back out at 874.0 mm, which is
//        the check that the whole thing closes.
//
//        WHAT WENT WRONG BEFORE.  Revs 8, 9 and 10 each solved for the
//        run from soft numbers - a 151.5 mm trial-fit offset and a
//        "roughly 16.5 deg" - and landed on 305, 305 and 511.5 mm.  The
//        real run is 845.8 mm, so rev 10 was 341.5 mm short: it would
//        have had a 874 mm tube cut down to 532 mm.  Drive this joint
//        from the tube, not from an angle estimate.
//
//            rev 7   run 305.0  drop 144.0 ->  25.27 deg  (photo)
//            rev 10  run 511.5  drop 151.5 ->  16.50 deg  (inferred)
//            rev 11  run 845.8  drop 224.0 ->  14.83 deg  (from the tube)
//
//        Renders with NO warnings.  upper_brace_point stays at z = 34,
//        so the rev 7 upper bracket - footprint, trapezoid hole pattern,
//        counterbores - is untouched.
//
//        WATCH THE FREE SPAN.  795 mm of unsupported 14 mm OD / 1 mm
//        wall CF between the two socket mouths is a long slender column.
//        It is fine in tension but it will be soft in buckling and it
//        has a low first bending mode, so expect it to be the thing
//        that rings.  If it resonates in flight the fix is a mid-span
//        tie or a fatter tube, not more clamp torque.
//
// REV 7  THE BASE STOPS AT THE AFT HOLES.  Measured on the aircraft,
//        the rev 5/6 inboard run-out did not fit the top plate - it
//        ran into structure inboard of the aft bolt row.  base_extend_
//        rear goes 14 -> 0, so the footprint now ends 9 mm past the aft
//        hole centres, which is 2.8 mm of material outboard of the aft
//        bolt bosses.  Base length 74.54 -> 60.54 mm.
//
//        This costs nothing structurally.  The lever that matters is
//        measured from the OUTBOARD bearing toe back to the aft bolt
//        row, and the toe has not moved: the console still reports
//        51.54 mm against 22.54 mm on the bolt rows alone.  The rear
//        run-out was only ever backing material behind the aft row.
//
//        BRANDING HAD TO MOVE AGAIN.  It was in the gap between the
//        gusset webs on the inboard half, sized to the clear run in
//        front of the clamp.  Cutting 14 mm off the back leaves that
//        band 15.3 mm long, which auto-shrinks the wordmark to 1.85 mm
//        - too small to read and too narrow to print at any sensible
//        depth.  It moves to the clear wing of the OUTBOARD bolt pad,
//        outboard of the clamp ear and inboard of the bolt boss, set
//        in two lines.  That is the largest patch of base top face the
//        clamp does not sit over, and it still only gives about 2.5 mm
//        of cap height against the house 6 mm.  There is no 50 mm
//        clear straight run left on this part - the alternatives are
//        raising hole_pad_radius, or text that runs under the clamp
//        where it cannot be read.  Engrave depth now scales with the
//        letter so the stroke stays wider than it is deep.
//
// REV 6  THE EXPORTED upper_set WAS NOT PRINTABLE.  Two separate faults,
//        both in geometry that only shows up once the pieces are laid
//        out for the bed rather than viewed as an assembly.
//
//        THE TWO PIECES OVERLAPPED.  The upper_set layout pushed the cap
//        clear of the base by base_wid/2 + upper_ear_half + 10.  But
//        upper_ear_half is the cap's half-width across the EARS, which
//        after cap_print_pose lies along X, while the offset is applied
//        along Y - and along Y the posed cap is a full upper_socket_length
//        (40 mm) long and hangs entirely on the -Y side of its origin.
//        So the real clearance was 47.63 + 20.65 + 10 - 40 = 38.28 mm
//        against a base edge at 47.12 mm: the cap sat 8.8 mm INSIDE the
//        base and the exporter welded them into one solid, 1 shell, no
//        split face, nothing a slicer could separate.  The offset is now
//        derived from the cap's length, and cap_print_pose carries a
//        note on what the pose actually does to the footprint.
//
//        THE CAP BRANDING WAS BURIED.  cap_ear_brand cut "AuPt" 0.6 mm
//        deep from the y = hw_ear_out plane.  That plane is not the
//        surface: clamp_solid hulls a profile whose barrel is fatter
//        than the ear, so the crown ramps out over the ear face and on
//        the upper cap it stands 1.2 mm proud right where the text sits.
//        The cut never reached air, so all four glyphs exported as
//        sealed voids inside the ear - CGAL reported six volumes on a
//        part that should have two.  The cut now starts at the crown.
//        This module is shared, so the lower caps are fixed with it -
//        re-export arris_m900_diagonal_brace_lower.stl as well.
//
// REV 5  REAL MEASURED PLATE PATTERN, AND M3 HEADS RECESSED INTO THE
//        BASE.  The upper mount no longer sits on the placeholder
//        69.52 x 26.05 rectangle.  It sits on the four holes traced
//        onto paper and scanned (bolt pattern.pdf), which are NOT a
//        rectangle: they are an isoceles trapezoid whose sides splay
//        16.55 deg per side, the signature of a hole group lying on
//        two radial lines out of the plate centre.  Outboard pair
//        77.27 mm apart, inboard pair 63.87 mm, rows 22.53 mm apart.
//        Scan scale was checked against the sheet itself - the 11 in
//        edge measures 279.53 mm, so 0.05 % - and the pattern was then
//        symmetrised, since the 0.8-1.5 mm of skew left in the traced
//        dots is marker error, not real hole position.
//
//        FASTENING FLIPS.  Rev 3 put heat-set inserts in the base and
//        drove the screws UP from under the plate.  Rev 5 drops the
//        bolts DOWN from above, heads recessed into the base, nut and
//        washer underneath the carbon.  A through-bolt in shear and
//        tension beats a 5.7 mm insert melted into PETG, and the head
//        no longer hangs below the plate where it can foul anything
//        routed under there.  Each hole gets a local boss so the
//        counterbore has depth to sink into without thickening the
//        whole slab.  Brass insert mode is kept and still works - set
//        plate_fastening back to "insert".
//
//        THE FOOTPRINT HAD TO GROW.  The measured pattern is 77 mm
//        WIDE and only 22.53 mm long along the brace, the opposite way
//        round from the placeholder it replaces.  Reacting the brace's
//        overturning moment on a 22.53 mm bolt-row spacing alone would
//        roughly triple the rear-row bolt tension, so the base now
//        extends past the holes at both ends: outboard it puts a
//        bearing toe on the plate for the brace to pry against, which
//        moves the pivot off the front bolt row and out to the toe,
//        and inboard it gives the rear row backing material.  See
//        base_extend_front / base_extend_rear.
//
// REV 4  LOWER NODE GOES M5 NYLON, BOLT AND NUT.  The node clamps the
//        magnetometer boom itself - it is the closest hardware in the
//        build to the sensors - and nylon is the one common fastener
//        material with no magnetic signature at all.  M5 rather than
//        M4 because nylon gives up roughly an order of magnitude of
//        strength against steel and the extra section is how that gets
//        bought back.  The ears grow to 7.0 mm to keep a roof over the
//        taller nylon nut, the bolt circle and ears widen to carry the
//        bigger head, and the head is NO LONGER COUNTERBORED: sinking
//        an M5 head would leave under 2 mm of ear beneath it, and the
//        ear is the last thing to thin on a soft-fastener joint.  The
//        head now bears on a flat spotfaced washer face instead.
//        Nylon creeps under sustained tension - see the NYLON CREEPS
//        note the console prints, and the liner option it points at.
//
// REV 3  UPPER MOUNT GOES M3 + HEAT-SET INSERTS.  Hardware is now
//        declared per assembly rather than once for the whole file.
//        The lower node keeps M4 into captive hex traps.  The upper
//        bracket runs M3 throughout: the four clamp bolts thread into
//        brass heat-set inserts blind-bored into the saddle ears, and
//        the four plate screws come UP from under the M900 plate into
//        inserts set in the base, so nothing has to be reached with a
//        spanner once the aircraft is together.  Both insert bores are
//        oriented so tightening drives the insert against solid backing
//        instead of trying to pull it out of its hole.  Brass inserts
//        are non-ferrous, so the magnetic hygiene rule still holds.
//
// REV 2  FASTENER SEATS.  In rev 1 every clamp bolt landed on an ear
//        face that was too narrow to hold it.  The barrel fillet climbed
//        into the fastener footprint on the inboard side and the rounded
//        ear tip fell away on the outboard side, so neither the head /
//        washer nor the hex trap had a full flat seat and no socket
//        driver could sit square (22 mm clamp: 5.7 mm of flat under a
//        9.8 mm head).  Rev 2 widens the ears to carry the whole
//        footprint plus the edge break, and spotfaces every bolt on both
//        faces so anything proud of the ear face - fillet, barrel
//        shoulder, node flank - is cut back to a flat landing with a
//        clear straight run for the driver.  Bolt positions, bores and
//        tube geometry are unchanged, so the calculated tube cut length
//        from rev 1 still stands.
//
// REFERENCE  In-flight photo with the intended brace drawn in pink:
//            shallow diagonal, upper end at the top plate near the arm
//            roots, lower end well outboard on the magnetometer boom
//            (roughly 20 deg below horizontal).  Default endpoints
//            below are scaled off that photo and are PLACEHOLDERS.
//
// MAGNETIC HYGIENE  The 22 mm boom is the magnetometer boom.  Per the
//            project rules, nothing ferrous goes near it - brass,
//            titanium, aluminium or nylon fasteners only.  That is why
//            nonmetallic_hardware defaults TRUE in this file.
//
// PRINT  See PRINT ORIENTATION notes at the foot of this file.
//        upper_main  : base flat on bed, no supports.
//        all caps    : split face flat on bed, no supports.
//        lower_main  : boom split face flat on bed, light tree support
//                      under the downhill lip of the 14 mm socket only.
//        PETG-CF on Bambu A2L, 0.24 mm layers (0.2 mm for the caps),
//        5 perimeters, 40 % gyroid, 260/80.  Hardened nozzle required.
//
// COORDS  THIS FILE USES THE AIRFRAME CONVENTION REQUESTED FOR THE
//         BRACE:  +X aircraft FORWARD, +Y aircraft RIGHT, +Z UP.
//         (Note: battery_cradle.scad and the other payload parts in
//         this project use +X right / +Y forward.  Different frame -
//         coordinates must be rotated before reuse between files.)
//         Global origin = centre of the M900 upper plate, on its TOP
//         surface.  z = 0 is the plate top face.
//
// AuPt Industries LLC - rev 12 - 2026-08-17
// =====================================================================


/* [Output] */
// Which piece to render / export
part = "assembly";      // ["assembly","upper_set","lower_set","upper_main","upper_cap","lower_main","lower_boom_cap","lower_brace_cap","lower_caps","14mm_test","22mm_test","plate"]

// Rotate single parts into their recommended print pose
print_orientation = true;

// Blow the assembly apart along the clamp split normals
exploded_view = false;
explode_distance = 26;

/* [Assembly preview toggles - preview geometry only, never exported] */
show_plate      = true;     // simplified M900 upper plate
show_boom       = true;     // 22 mm sensor boom
show_brace_tube = true;     // 14 mm diagonal brace tube
show_fasteners  = true;     // bolt axes / mock hardware
show_keepouts   = false;    // battery / electronics / arm clearance blocks
show_axes       = false;    // brace + boom centrelines


// =====================================================================
// ===== MEASURE THESE ON THE ACTUAL ARRIS M900 =====
// =====================================================================
// Everything in this block is a placeholder.  Nothing here is safe to
// print for flight until it has been measured on the aircraft.
// Numbering matches the checklist in the build notes.
// =====================================================================

/* [MEASURE - M900 upper plate] */
// (1) Upper carbon plate thickness
top_plate_thickness = 2.0;              // VERIFY ON AIRCRAFT BEFORE PRINTING

// (2) Mounting hole pattern actually available on the plate.
//     Either a symmetric 4-hole rectangle...
use_explicit_holes    = true;           // (rev 5) TRUE - the real pattern
                                        // is a trapezoid, see below
top_mount_hole_spacing_x = 69.52;       // legacy placeholder, unused now
top_mount_hole_spacing_y = 26.05;       // legacy placeholder, unused now

//     ...or explicit [x,y] coordinates relative to the bracket origin.
//     Set use_explicit_holes = true to use this list instead.
//
// (rev 5) MEASURED.  Traced onto an 8.5 x 11 sheet, scanned, and
// scaled off the sheet's own edges - the 11 in dimension came out at
// 279.53 mm against a true 279.40, so the scale is good to 0.05 %,
// about 0.04 mm across this pattern.
//
// This is an ISOCELES TRAPEZOID, not a rectangle.  Raw traced spans
// were 77.27 mm outboard / 63.87 mm inboard with the two rows 22.53 mm
// apart; the sides splay 16.55 deg each and converge 107 mm inboard of
// the near row, which is what a hole group sitting on two radial lines
// out of the plate centre looks like.  The traced dots were 0.8-1.5 mm
// off perfect mirror symmetry - that is marker width, not real - so
// the numbers below are the symmetrised best fit.
//
// ORIENTATION  Bracket local +X runs along the brace heading, i.e.
// OUTBOARD.  The WIDE pair (77.27) is the outboard pair, at +X.
//
//        +X outboard (toward the boom)
//              o                 o      <- wide pair,   77.27 apart
//                                          x = +11.27
//                o             o          <- narrow pair, 63.87 apart
//                                          x = -11.27
mount_holes = [ [  11.27, -38.63 ],     // outboard, port
                [  11.27,  38.63 ],     // outboard, starboard
                [ -11.27, -31.93 ],     // inboard,  port
                [ -11.27,  31.93 ] ];

// Plate fastener size (the M900's own frame screws, usually M3)
plate_bolt_diameter  = 3.0;             // VERIFY ON AIRCRAFT BEFORE PRINTING
plate_bolt_clearance = 3.4;
plate_washer_dia     = 8.0;             // OD of the washer under the head

// (3) Where the bracket origin (centre of the bolt pattern) sits on
//     the plate, relative to plate centre.
//     IMPORTANT: this also sets where the socket sits ON the bracket.
//     Put the origin slightly BEHIND upper_brace_point so the socket
//     mouth overhangs the front edge of the base and the tube leaves
//     into free air instead of scraping across the plate.
upper_mount_origin = [87, 0, 0];        // VERIFY ON AIRCRAFT BEFORE PRINTING

/* [MEASURE - brace geometry] */
// How the diagonal is defined.
//   "endpoints" - preferred; you measure both ends on the aircraft
//   "angle"     - you pick an angle, heading and length
geometry_mode = "endpoints";            // ["endpoints","angle"]

// (4) UPPER end of the brace centreline, global coords.
//     CONVENTION: this is the SOCKET STOP FACE - the deepest point the
//     tube can reach inside the upper clamp, ON the tube centreline.
//     Not the plate surface, not the clamp mouth.
//     The clamp barrel must clear the plate all the way to the socket
//     mouth, so this point has to sit roughly
//     upper_socket_length*sin(angle) + 11 + 2 mm above the plate.
//     The validation block checks it and tells you the minimum.
// (rev 10) BACK TO 34 mm, the rev 7 value.  The rev 9 raise to 50 mm
// only existed to make a 44 deg brace fit, and 44 deg was wrong.  At
// 16.5 deg the socket mouth falls just 11.4 mm over its engagement, so
// 34 mm clears the plate with room to spare - upper_axis_z_required
// comes out at 24.5 mm.
upper_brace_point = [ 95, 0,  34];      // VERIFY ON AIRCRAFT BEFORE PRINTING

// (5) LOWER end of the brace centreline, global coords.
//     Same convention: the socket stop face inside the lower clamp.
//
// (rev 11) DRIVEN BY THE TUBE ITSELF.  The 14 mm tube is 874 mm long
// and the plate-to-boom gap is about 220 mm.  The tube length is the
// hard number here - it is a cut piece of stock, not an estimate - so
// the geometry is solved FROM it rather than the other way round:
//
//     stop-to-stop = 874 + 1 mm end relief          = 875.0 mm
//     lower cup z  = -220 (boom axis) + 30 standoff = -190.0
//     drop         = 34 - (-190)                    =  224.0 mm
//     angle        = asin(224 / 875)                =   14.83 deg
//     run          = sqrt(875^2 - 224^2)            =  845.84 mm
//     boom x       = 95 + 845.84                    =  940.84 mm
//
// That makes the calculated cut come back out at 874 mm, which is the
// check that the whole thing closes.
//
// SUPERSEDES REV 10, whose 511.5 mm run was inferred from 151.5 mm and
// 16.5 deg and came out 341.5 mm short of the actual tube.  Revs 8, 9
// and 10 all failed the same way: they solved for the run from soft
// numbers.  The tube length is the only hard constraint in this joint -
// use it.
//
// IF THE 220 mm WAS MEASURED TO THE LOWER CUP rather than to the boom
// axis, set boom_axis_point z to -250 and this to -220: the brace then
// reads 16.88 deg on a 837.3 mm run.  Both pass every check in this
// file, so the choice is a measurement question, not a design one.
lower_brace_point = [940.84, 0, -190];   // VERIFY ON AIRCRAFT BEFORE PRINTING

// Angle-mode inputs (ignored when geometry_mode == "endpoints")
// (rev 10) Kept in step with the measured endpoints above, so flipping
// geometry_mode to "angle" does not silently resurrect the rev 4 slope.
brace_angle       = 14.83;  // deg below horizontal, + = pointing down
brace_rotation_xy = 0;      // deg heading, 0 = straight forward (+X), + toward +Y
brace_length      = 875.0;  // mm along the centreline, stop face to stop face

/* [MEASURE - 22 mm sensor boom] */
// (5) A point ON the boom centreline, global coords.
//     NOTE the default has the boom running FORWARD (+X).  If your
//     sensor boom actually runs across the aircraft, set
//     boom_azimuth = 90 and swap X/Y in the two brace points.
// (rev 10) Follows lower_brace_point, keeping the 30 mm standoff between
// the boom axis and the brace socket stop that the node has always had.
// If the real standoff is not 30 mm, set this from the aircraft and let
// the node re-derive - do not fudge it here.
boom_axis_point = [940.84, 0, -220];     // VERIFY ON AIRCRAFT BEFORE PRINTING

// Boom direction.  Do not assume horizontal - measure it.
boom_azimuth   = 0;     // deg in XY from +X toward +Y
boom_elevation = 0;     // deg from horizontal, + = tip above root

// (8) Slide the lower clamp along the boom without moving anything
//     else.  Positive = outboard along boom_direction.
boom_station_offset = 0;

// (18) Override the roll of the lower node around the boom.
//      When false, the roll is derived from lower_brace_point.
//      When true, lower_brace_point is RE-DERIVED onto this radial at
//      the measured standoff, and the brace direction follows.
use_boom_clamp_rotation_override = false;
boom_clamp_rotation = 0;    // deg about the boom axis, 0 = straight up
boom_clamp_standoff = 30;   // brace socket stop distance from boom axis

/* [MEASURE - clearances, preview blocks only] */
// (9)(10)(11) Rough keepout volumes to eyeball interference.
//     [size_xyz, centre_xyz]
keepout_electronics = [[110,  90, 60], [  0,   0, 35]];
keepout_battery     = [[216,  96, 69], [  0,   0,-75]];
keepout_arm         = [[220,  30, 24], [130,  70,-14]];


// =====================================================================
// DESIGN PARAMETERS
// =====================================================================

/* [Tubes and fits] */
brace_tube_od = 14.0;       // 14 mm OD CF diagonal brace - KNOWN
boom_tube_od  = 22.0;       // 22 mm OD CF sensor boom    - KNOWN

// Diametral clearance added to the bore.  Tune with the test coupons.
// Positive = slip fit, which is what "tubes must stay removable" asks
// for; the 2 mm split gap is what actually delivers the grip when the
// bolts are torqued.  magnetometer_mount_clamp_22_AI.scad takes the
// other route (-0.15 interference so the arcs bite first) - go that
// way only if a slip-fit clamp ever proves to creep in service.
brace_clearance = 0.30;
boom_clearance  = 0.35;

// Optional soft liner (TPU / EPDM / neoprene / friction tape) wrapped
// on the tube before clamping.  Bore grows by 2x this automatically.
brace_liner_thickness = 0;
boom_liner_thickness  = 0;

// Extra radial relief cut into the clamp for the liner to sit in,
// leaving hard shoulders at each end of the socket.  0 = no recess.
liner_recess_depth = 0;
liner_recess_inset = 6;     // hard shoulder length at each socket end

/* [Clamp sizing] */
upper_socket_length = 40;   // 14 mm tube engagement, upper clamp
lower_socket_length = 40;   // 14 mm tube engagement, lower clamp
boom_clamp_length   = 38;   // axial grip on the 22 mm boom

clamp_wall      = 4.0;      // min radial wall around a clamped tube
structural_wall = 5.0;      // webs, gussets, node material
clamp_gap       = 2.0;      // split face separation before torque
socket_end_wall = 5.0;      // material behind the tube stop face

// Flat clamp ears.  Per half, after the split gap is taken out.
// FLOOR value only.  Each clamp works out the ear depth its own
// hardware actually needs (a nut roof, or an insert plus its backing)
// and takes whichever is greater - see hw_build.  The M5 nylon nut on
// the node drives its ears to 7.0 mm on its own.
ear_thickness   = 6.5;
ear_bolt_margin = 3.5;      // material between bolt hole and any edge

/* [Fasteners - lower node] */
// (rev 3) Hardware is specified PER ASSEMBLY.  Everything downstream is
// derived from these declarations - see the hw_* helpers in DERIVED
// GEOMETRY.
// (rev 4) The node is M5 NYLON, bolt and nut.  It sits on the
// magnetometer boom itself, the closest hardware in the whole build to
// the sensors, and nylon is the only common fastener material with no
// magnetic signature at all - better here than the brass used up top.
// M5 rather than M4 because nylon gives up roughly an order of
// magnitude of strength against steel, and the extra section is how
// that is bought back.
//
// SIZE ASSUMED: a plain M5 nylon HEX head and hex nut, 8 mm across the
// flats.  The seat is cut for the head measured ACROSS CORNERS, so a
// wider-headed nylon bolt (flange, pan, washer head) needs its real
// diameter typed into hw_row - the ears then re-derive themselves.
hardware = "M6";            // ["M6","M5","M4","M3"]  lower node clamp bolts  (rev 12: M6 nylon)

// (24) Brass / titanium / nylon hardware instead of steel.
// TRUE for this aircraft - the 22 mm boom is the magnetometer boom.
nonmetallic_hardware = true;

// Sink the bolt head into the ear where the ear can spare the depth.
// hw_build overrides this to false for hardware whose head would leave
// under 3 mm of material beneath it - which is what the M5 head does.
counterbore_heads = true;

/* [Fasteners - upper mount] */
// (rev 3) The upper bracket is M3 throughout, threading into heat-set
// inserts rather than nuts.  The clamp bolts pull the cap down onto the
// 14 mm tube; the plate screws come UP from under the M900 plate, which
// is why the base needs inserts and not through-holes - there is no
// getting a spanner onto a nut up there once the aircraft is built.
upper_hardware  = "M3";     // ["M3","M4"]
upper_fastening = "insert"; // ["insert","trap","through"]

// (rev 5) The base-to-plate joint reverses.  "counterbore" drops the
// bolt DOWN from above with its head sunk into the base and a washer
// and nyloc under the carbon.  That is a through-bolt in shear and
// tension rather than a melted insert loaded in pull-out, and it keeps
// the head out of the space under the plate.  "insert" is the rev 3
// behaviour (screw comes up from below into a brass insert) and is
// still fully supported.  "through" is a plain clearance hole with an
// optional shallow washer recess.
plate_fastening = "counterbore";  // ["counterbore","insert","through"]

// M3 brass heat-set insert, standard length (CNC Kitchen / McMaster).
// MEASURE YOURS - lengths of 3.0, 4.0, 5.7 and 8.0 mm all get sold as
// "M3", and the hole size is what decides whether it grips or spins.
insert_od   = 4.6;          // knurl OD, the widest part
insert_len  = 5.7;
insert_hole = 4.0;          // PRINTED hole - insert melts itself in
// Extra bore depth past the insert nose.  This is not slack: it is what
// lets a STANDARD screw length land inside the usable window instead of
// bottoming out.  1.0 mm here is what puts an M3x10 in range.
insert_lead = 1.0;

// Shallow relief at the mouth so the melt flange cannot stand proud of
// the face and hold the joint open.
insert_flange_relief = 0.4;

// Material left behind a blind insert.  This is what sets the ear
// thickness on an insert clamp, so it is not a free number.
insert_backing = 2.0;

/* [Fastener seats] */
// (rev 2) Every clamp bolt gets a spotface: a flat landing on the ear
// face, cleared of the barrel fillet and of any node material, with a
// straight run out for the driver.  Without it the head sits half on
// the fillet and a socket cannot reach the bolt at all.

// Flat material left around the fastener footprint before the edge
// break starts eating into it.
seat_margin = 0.8;

// How far the driver runs straight out from the seat before it may
// hit anything.  Enough to clear a socket, not so much that the cut
// carves up the node.
driver_reach = 14;

// Clearance for the bolt tail poking past the nut.
tail_clear   = 5.0;

// Captive hex pocket with a side-entry slot, vs a plain through hole
// for a nyloc on the far side.
nut_style = "trap";         // ["trap","through"]

/* [Upper mount base] */
base_thickness   = 5.0;     // structural thickness of the plate foot
base_edge_margin = 9.0;     // material outboard of a mount hole
base_corner_r    = 6.0;     // plan-view corner radius
base_edge_fillet = 1.6;     // chamfer where the base meets the plate

// Footprint style.  "spine" = a pad around each mount hole tied by a
// central spine - lightest, no wide flat panels to drum in vibration.
// "hull" = convex wrap of all pads, maximum contact area.
// "rect" = plain rounded rectangle of the size given below.
base_shape         = "spine";   // ["spine","hull","rect"]
base_auto_size     = true;      // rect mode: derive size from the holes
plate_mount_length = 92;        // X, rect mode with base_auto_size=false
plate_mount_width  = 46;        // Y, rect mode with base_auto_size=false
hole_pad_radius    = 8.5;       // hull mode: pad radius around each hole

// (rev 5) Footprint run-out PAST the bolt holes, along the brace.
// The measured pattern only spans 22.53 mm in X, which is a very short
// arm to react the socket's overturning moment on.  Extending the base
// OUTBOARD lands a bearing toe on the carbon: the brace then pries
// about that toe instead of about the front bolt row, which roughly
// doubles the effective lever and halves the tension in the rear
// bolts.  It is also what gives the gusset webs a foot long enough to
// be worth having.  Extending INBOARD is cheaper - it is there to back
// up the rear bolt row, not to carry load.
// Set both to 0 to get the old behaviour (footprint stops at the
// holes plus base_edge_margin).
// (rev 7) The rear run-out is GONE - it fouled the top plate.  The
// base now stops at base_edge_margin past the aft hole centres, which
// is 2.8 mm of material outboard of the aft bolt bosses.  Do not push
// this below 0 without dropping base_edge_margin too, or the bosses
// will hang over the edge.
// Losing it costs nothing structurally: the pry lever is measured from
// the OUTBOARD toe to the aft bolt row, so it is base_extend_FRONT
// that buys the lever, and that is untouched.
base_extend_front = 20;         // extra footprint outboard (+X)
base_extend_rear  = 0;          // extra footprint inboard  (-X)

// (8) Soft gasket between PETG-CF and the carbon plate.
plate_protection_pad  = true;
gasket_thickness      = 0.8;    // 0.5 - 1.0 mm TPU / neoprene / fibre

// Shallow recess under the bolt head on the base ("through" mode only)
base_washer_recess       = true;
base_washer_recess_depth = 1.0;

// (rev 5) Counterbore for a recessed M3 socket head cap screw, used
// when plate_fastening == "counterbore".
// An M3 SHCS head is 5.5 mm across and 3.0 mm tall (DIN 912 / ISO
// 4762).  6.4 mm gives the head clearance and still lets a 2.5 mm hex
// key drop straight in; the 0.5 mm of sink puts the head safely BELOW
// the base face so nothing proud of it can catch the brace tube.
plate_cbore_dia   = 6.4;    // counterbore diameter
plate_cbore_sink  = 0.5;    // head sits this far below the boss face
plate_cbore_depth = 3.0 + plate_cbore_sink;
// Material left UNDER the head, between the counterbore floor and the
// base underside.  This is the bearing shoulder the whole joint pulls
// against, so it is not a free number - do not thin it below ~2 mm.
plate_cbore_floor = 2.5;
// Chamfer at the counterbore mouth so the head self-centres and the
// top edge does not print as a knife edge.
plate_cbore_lead  = 0.6;
// What stacks up UNDER the carbon plate: washer + nyloc.  Used for the
// preview and for the bolt-length calculation, so keep it honest.
// M3: 0.5 mm washer + 4.0 mm nyloc.
plate_nut_stack   = 4.5;

// NOTE  The height of the brace centreline above the plate and its
// position along the bracket are NOT parameters - they are derived
// from upper_mount_origin and upper_brace_point, so the socket always
// lands exactly on the measured centreline.  Move upper_mount_origin
// to slide the bracket along the plate.  These two are validation
// limits only.
upper_socket_axis_z_min = 16;   // warn if the centreline sits lower
upper_socket_x_max      = 60;   // warn if the socket overhangs this far

/* [Structure] */
gusset_thickness = 5;       // each web
gusset_count     = 3;       // 3 = centre spine + 2 flankers
gusset_spread    = 15;      // +/- Y of the flanking webs
fillet_radius    = 4;       // concave fillet at every load transition
edge_round       = 2.5;     // convex edge break

// Lower node
node_web_thickness = 5.5;   // web between boom clamp and brace socket
node_fillet        = 5.0;

/* [Weight reduction - low stress regions only] */
base_lightening      = true;
base_pocket_dia      = 13;
base_pocket_floor    = 2.0; // material left under a pocket
base_pocket_keepout  = 6.0; // clear of holes, webs and edges

/* [Branding] */
brand_text  = "AuPt Industries";
brand_font  = "Helvetica";
brand_size  = 6.0;          // cap height
brand_depth = 1.1;          // engrave depth

// (rev 7) The base branding moved to the OUTBOARD pad wing, and it is
// set in two lines, because that is now the only clear top-face area
// left that the clamp does not overhang - see the note by
// brand_pad_size in DERIVED GEOMETRY.  It comes out around 2.5 mm cap
// height rather than the house 6 mm.  Growing it means either
// hole_pad_radius going up, or accepting text that runs under the
// clamp where it cannot be read.
brand_pad_margin = 1.5;     // clear of the pad edge, the ear and the boss
brand_pad_lines  = ["AuPt", "Industries"];

/* [Validation] */
strict_assertions = false;  // true = abort render instead of warning

/* [Rendering] */
$fn = 96;
e   = 0.01;


// =====================================================================
// DERIVED GEOMETRY
// ---------------------------------------------------------------------
// Nothing below here should need editing.  Every value traces back to
// the parameter blocks above.
// =====================================================================

// ---------- small vector helpers ----------
function dot3(a, b) = a[0]*b[0] + a[1]*b[1] + a[2]*b[2];
function unit(v)    = v / norm(v);
function xy(v)      = [v[0], v[1]];

// ---------- bores and bodies ----------
brace_bore    = brace_tube_od + 2*brace_liner_thickness + brace_clearance;
boom_bore     = boom_tube_od  + 2*boom_liner_thickness  + boom_clearance;
brace_body_od = brace_bore + 2*clamp_wall;
boom_body_od  = boom_bore  + 2*clamp_wall;

// ---------- hardware specs (rev 3 / rev 4) ----------
// One clamp's entire fastener story in a single value, so the three
// clamps can run different hardware without any of them growing a
// parallel set of globals.
//
//   [ 0 name      1 bolt dia   2 clearance   3 head dia   4 head depth
//     5 driver    6 style      7 nut A/F     8 nut depth
//     9 insert OD 10 insert L  11 insert hole
//    12 ear thickness this style needs      13 counterbore the head? ]
//
function hw_name(h)=h[0];  function hw_bolt(h)=h[1];   function hw_clear(h)=h[2];
function hw_head(h)=h[3];  function hw_hdep(h)=h[4];   function hw_driver(h)=h[5];
function hw_style(h)=h[6]; function hw_nutw(h)=h[7];   function hw_nutd(h)=h[8];
function hw_iod(h)=h[9];   function hw_ilen(h)=h[10];  function hw_ihole(h)=h[11];
function hw_eart(h)=h[12]; function hw_cbore(h)=h[13];

// Outer face of an ear slab for this hardware
function hw_ear_out(h) = hw_eart(h) + clamp_gap/2;

// Depth of the blind insert bore, measured DOWN FROM THE SPLIT FACE:
// mouth funnel + the insert itself + a little relief past its nose.
function hw_ibore(h) = insert_flange_relief + hw_ilen(h) + insert_lead;

// (rev 4) Bare metric sizes, before the non-ferrous allowance.
//   head is HEX ACROSS CORNERS - that is the footprint a hex head
//   actually plants on the ear, and it is what the seat has to carry.
//   driver is the swing envelope of a socket on that head.
//        [ bolt, clearance, head A/C, head height, driver, nut A/F, nut H ]
function hw_row(size) =
    (size == "M3") ? [3.0, 3.4, 6.4, 3.2,  8.0, 5.5, 2.6] :
    (size == "M5") ? [5.0, 5.5, 9.3, 5.2, 11.0, 8.2, 4.3] :
    (size == "M6") ? [6.0, 6.6, 11.5, 4.0, 13.0, 10.2, 5.0] :   // rev 12
                     [4.0, 4.4, 8.2, 4.2, 10.0, 7.2, 3.5];   // M4

function hw_build(size, style, cbore = undef) =
    let (r    = hw_row(size),
         // Non-ferrous heads and nuts run larger and softer than steel:
         // a wider washer face and a deeper pocket.  Nylon is the far
         // end of that - see the NYLON note in the header.
         head = r[2] + (nonmetallic_hardware ? 1.6 : 0),
         nutd = r[6] + (nonmetallic_hardware ? 1.2 : 0),
         // An insert clamp is sized by its SADDLE ear, which is
         // hw_eart + clamp_gap deep because the split plane sits at
         // +clamp_gap/2 and the saddle keeps everything below it.
         need = (style == "insert")
                ? insert_flange_relief + insert_len + insert_lead
                  + insert_backing - clamp_gap
                : nutd + 1.5,
         eart = max(ear_thickness, need),
         // (rev 4) Sinking the head costs ear depth, and on a nylon
         // joint the ear is the thing you least want to thin: an M5
         // counterbore would leave under 2 mm under the head.  Default
         // to counterboring only where the ear can spare it.
         cb   = (cbore != undef) ? cbore
              : (counterbore_heads && eart - r[3] >= 3.0))
    [ size, r[0], r[1], head, r[3], r[4], style, r[5], nutd,
      insert_od, insert_len, insert_hole, eart, cb ];

HW_LOWER = hw_build(hardware,       nut_style);
HW_UPPER = hw_build(upper_hardware, upper_fastening);

// Legacy single-hardware names, kept pointing at the lower node so the
// preview and console code below reads the same as it always did.
bolt_diameter   = hw_bolt(HW_LOWER);
bolt_clearance  = hw_clear(HW_LOWER);
nut_width       = hw_nutw(HW_LOWER);
nut_depth       = hw_nutd(HW_LOWER);
bolt_head_dia   = hw_head(HW_LOWER);
bolt_head_depth = hw_hdep(HW_LOWER);
driver_dia      = hw_driver(HW_LOWER);

// Bolt offset from a clamped tube's axis: clear the bore, keep material
// around the hole, and stay outside the clamp body.
function clamp_bolt_offset(bore, h = HW_LOWER) =
    max(bore/2 + hw_clear(h)/2 + ear_bolt_margin,
        bore/2 + clamp_wall + hw_clear(h)/2 + 0.5);

// (rev 2) Diameters of the two flat landings a bolt needs.  The head
// side has to carry the head or its washer AND let the driver spin;
// the nut side only has to carry the hex flats of the trap.
// (rev 3) An insert clamp has no nut side to seat - the far face is
// solid material with a blind bore in it - so that landing drops out.
function hw_nut_ac(h)     = hw_nutw(h) / cos(30);
function hw_head_seat(h)  = max(hw_head(h), hw_driver(h)) + 2*seat_margin;
function hw_nut_seat(h)   = (hw_style(h) == "insert") ? 0
                          : max(hw_nut_ac(h), hw_head(h)) + 2*seat_margin;
function hw_seat_max(h)   = max(hw_head_seat(h), hw_nut_seat(h));

nut_across_corners = hw_nut_ac(HW_LOWER);
head_seat_dia = hw_head_seat(HW_LOWER);
nut_seat_dia  = hw_nut_seat(HW_LOWER);
seat_dia_max  = hw_seat_max(HW_LOWER);

// Half-width of an ear slab, measured from the tube axis.
// (rev 2) The ear now has to be wide enough that the WHOLE fastener
// landing sits on flat material, with the convex edge break outboard
// of it.  Rev 1 sized on the bolt hole alone, so the head hung over
// the rounded ear tip.
function clamp_ear_half(bore, h = HW_LOWER) =
    clamp_bolt_offset(bore, h)
    + max(hw_clear(h)/2 + ear_bolt_margin, hw_seat_max(h)/2 + edge_round);

// Where the barrel-to-ear fillet stops and the flat ear face begins,
// measured from the tube axis.  Anything inboard of this is a slope,
// not a seat - the spotface exists to cut it back.
function clamp_fillet_tangent(bore, hw = HW_LOWER) =
    let (R = bore/2 + clamp_wall, h = hw_ear_out(hw), f = fillet_radius)
    (R <= h) ? 0 : sqrt(pow(R + f, 2) - pow(h + f, 2));

// Where the bore breaks the ear-face plane.  A spotface must stay
// outboard of this or it would open into the tube.
function clamp_bore_at_ear(bore, hw = HW_LOWER) =
    (bore/2 <= hw_ear_out(hw)) ? 0
                               : sqrt(pow(bore/2, 2) - pow(hw_ear_out(hw), 2));

// How deep the inboard lip of the spotface bites into the barrel
// shoulder.  Some bite is normal and is exactly what makes the seat
// flat; a lot of it means the bolts are crowding the barrel.
function clamp_seat_scallop(bore, bolt_off, hw = HW_LOWER) =
    let (R = bore/2 + clamp_wall, x = bolt_off - hw_seat_max(hw)/2)
    (x >= R) ? 0 : max(0, sqrt(pow(R, 2) - pow(x, 2)) - hw_ear_out(hw));

// Lower node - M4 (HW_LOWER)
brace_bolt_off = clamp_bolt_offset(brace_bore);
brace_ear_half = clamp_ear_half(brace_bore);
boom_bolt_off  = clamp_bolt_offset(boom_bore);
boom_ear_half  = clamp_ear_half(boom_bore);

// (rev 3) Upper mount - same 14 mm bore, different hardware, so it gets
// its own bolt circle and ear.  Do NOT reuse brace_ear_half up there.
upper_bolt_off = clamp_bolt_offset(brace_bore, HW_UPPER);
upper_ear_half = clamp_ear_half(brace_bore, HW_UPPER);

// Bolt stations along a socket: two bolts, inset from the ends
function socket_bolt_stations(len, end_wall) =
    [ end_wall + 0.22*len, end_wall + 0.86*len ];

// ---------- boom line and its local frame ----------
boom_dir = unit([ cos(boom_elevation)*cos(boom_azimuth),
                  cos(boom_elevation)*sin(boom_azimuth),
                  sin(boom_elevation) ]);

// "Up" perpendicular to the boom; falls back sensibly for a vertical boom
_boom_up_raw = [0,0,1] - boom_dir * dot3([0,0,1], boom_dir);
boom_up   = (norm(_boom_up_raw) < 1e-6) ? [1,0,0] : unit(_boom_up_raw);
boom_side = cross(boom_up, boom_dir);   // right handed: dir x side = up

// ---------- brace endpoints ----------
U = upper_brace_point;                  // upper socket STOP FACE, on axis

// Angle mode builds the lower point from angle / heading / length
_dir_from_angles = [ cos(brace_angle)*cos(brace_rotation_xy),
                     cos(brace_angle)*sin(brace_rotation_xy),
                    -sin(brace_angle) ];
_P_raw = (geometry_mode == "angle")
       ? U + _dir_from_angles * brace_length
       : lower_brace_point;

// Decompose the lower point about the boom axis
_w        = _P_raw - boom_axis_point;
_w_axial  = dot3(_w, boom_dir);
_w_perp   = _w - boom_dir * _w_axial;
_standoff = norm(_w_perp);
_roll     = (_standoff < 1e-6) ? 0
          : atan2(dot3(_w_perp, boom_side), dot3(_w_perp, boom_up));

// (18) roll / standoff override re-derives the lower point
node_roll     = use_boom_clamp_rotation_override ? boom_clamp_rotation : _roll;
node_standoff = use_boom_clamp_rotation_override ? boom_clamp_standoff : _standoff;
node_station  = _w_axial + boom_station_offset;

node_radial = boom_up*cos(node_roll) + boom_side*sin(node_roll);
node_origin = boom_axis_point + boom_dir*node_station;   // on the boom axis
P           = node_origin + node_radial*node_standoff;   // lower STOP FACE

// ---------- the brace itself ----------
brace_vec        = P - U;
brace_len_calc   = norm(brace_vec);
brace_dir        = unit(brace_vec);              // upper -> lower
horizontal_run   = norm(xy(brace_vec));
vertical_drop    = -brace_vec[2];
brace_angle_calc = atan2(vertical_drop, horizontal_run);
heading_calc     = atan2(brace_vec[1], brace_vec[0]);

// Free (unsupported) span of tube between the two socket mouths
brace_free_span  = brace_len_calc - upper_socket_length - lower_socket_length;

// (19) Tube cut length.  Both sockets have a hard stop at U and P, so
// the stop-to-stop distance IS the cut length, less a small relief at
// each end so the tube seats on the clamp rather than on the stop.
tube_end_relief = 0.5;
recommended_brace_cut_length = brace_len_calc - 2*tube_end_relief;

// ---------- upper bracket frame ----------
// Bracket local frame: origin on the plate top at upper_mount_origin,
// local +X along the brace heading, +Z up.  The socket position inside
// that frame is derived, never guessed.
_rel_U = U - [upper_mount_origin[0], upper_mount_origin[1], 0];
upper_socket_x =  _rel_U[0]*cos(heading_calc) + _rel_U[1]*sin(heading_calc);
upper_socket_y = -_rel_U[0]*sin(heading_calc) + _rel_U[1]*cos(heading_calc);
upper_socket_z =  _rel_U[2];            // above the plate TOP surface

// The base underside floats on the gasket
base_z0 = plate_protection_pad ? gasket_thickness : 0;

// ---------- plate fastening: counterbore (rev 5) or insert (rev 3) ----
// Both modes sink something into the base from its TOP face, so the
// mating face against the carbon stays perfectly flat either way, and
// both need more depth than a 5 mm slab has.  Rather than thicken the
// whole slab, each hole gets a local boss.
//
// "counterbore" (rev 5 default): bolt drops DOWN from above, head sunk
// into the boss, washer and nyloc under the carbon.  Depth needed is
// the head plus its sink, and the floor under it is the shoulder the
// joint actually pulls against.
//
// "insert" (rev 3): screw comes UP from under the plate into a brass
// heat-set insert.  Tightening then drives the insert DOWN onto the
// shoulder left under it instead of trying to pull it out of its hole.
plate_insert     = (plate_fastening == "insert");
plate_cbore      = (plate_fastening == "counterbore");

// The insert mode uses a tighter lead than the clamp - an M3x8 already
// lands in range down here, and every extra millimetre of bore is a
// taller boss for the brace tube to clear on its way past.
plate_bore_depth = plate_cbore ? plate_cbore_depth
                               : insert_flange_relief + insert_len + 0.5;
plate_bore_floor = plate_cbore ? plate_cbore_floor : 1.2;

base_boss_h      = (plate_insert || plate_cbore)
                 ? max(0, plate_bore_depth + plate_bore_floor - base_thickness)
                 : 0;
base_boss_dia    = (plate_cbore ? plate_cbore_dia : insert_od) + 2*3.0;
base_top_z       = base_z0 + base_thickness + base_boss_h;

// The socket mouth is the low point of the upper clamp.  Its barrel
// must stay above the plate, which sets a floor on upper_brace_point z.
upper_axis_z_required = upper_socket_length*sin(brace_angle_calc)
                      + brace_body_od/2 + 2;

// Where the brace centreline crosses the plate top plane, measured
// along local +X from the bracket origin.  Must be clear of the plate.
_tan_a = tan(brace_angle_calc);
brace_crosses_plate_at_x = (_tan_a < 1e-6) ? 1e6
                         : upper_socket_x + upper_socket_z/_tan_a;

// The tube is 7 mm fat and its clearance channel fatter still, so the
// channel scrapes the top of the base well before the centreline gets
// anywhere near the plate.  This is where that starts.
// (rev 3) measured off the insert bosses, not the bare slab - they are
// the highest thing on the base now.
tube_clears_base_to_x = (_tan_a < 1e-6) ? 1e6
    : upper_socket_x
      + (upper_socket_z - base_top_z - (brace_bore/2 + 1.2))/_tan_a;

// (split_z_at_base_front is derived below, once base_len exists)

// ---------- upper base footprint ----------
holes_used = use_explicit_holes ? mount_holes
           : [ for (sx = [-1,1], sy = [-1,1])
                 [ sx*top_mount_hole_spacing_x/2,
                   sy*top_mount_hole_spacing_y/2 ] ];

_hole_y_max = max([ for (h = holes_used) abs(h[1]) ]);

// (rev 5) The footprint is no longer symmetric about the bracket
// origin.  base_x1 is the OUTBOARD edge - the bearing toe the brace
// pries against - and base_x0 the inboard edge.  Everything that used
// to read base_len/2 for "the front edge" now reads base_x1, and
// -base_len/2 reads base_x0.
_hole_x_fwd = max([ for (h = holes_used) h[0] ]);
_hole_x_aft = min([ for (h = holes_used) h[0] ]);

base_x1 = base_auto_size
        ? _hole_x_fwd + base_edge_margin + base_extend_front
        :  plate_mount_length/2;
base_x0 = base_auto_size
        ? _hole_x_aft - base_edge_margin - base_extend_rear
        : -plate_mount_length/2;

base_len = base_x1 - base_x0;
base_cx  = (base_x0 + base_x1)/2;       // footprint centre along X
base_wid = base_auto_size
         ? 2*max(_hole_y_max + base_edge_margin, upper_ear_half + 4)
         : plate_mount_width;

// (rev 7) Branding lives on the clear wing of the OUTBOARD bolt pad,
// at +Y, outboard of the clamp ear and inboard of the bolt boss.  With
// the rear run-out gone that is the largest patch of base top face the
// clamp does not sit over, and it is a small one - hence two lines.
// 0.55 em is about the average glyph advance in Helvetica, so it is a
// close enough estimate of the set width.
brand_pad_x0 = _hole_x_fwd - hole_pad_radius + brand_pad_margin;
brand_pad_x1 = _hole_x_fwd + hole_pad_radius - brand_pad_margin;
brand_pad_y0 = upper_ear_half + brand_pad_margin;
brand_pad_y1 = _hole_y_max - base_boss_dia/2 - brand_pad_margin;
brand_pad_cx = (brand_pad_x0 + brand_pad_x1)/2;
brand_pad_cy = (brand_pad_y0 + brand_pad_y1)/2;

_brand_longest = max([ for (s = brand_pad_lines) len(s) ]);
brand_pad_size = min(brand_size,
                     (brand_pad_x1 - brand_pad_x0) / (0.55 * _brand_longest),
                     (brand_pad_y1 - brand_pad_y0) / (1.2 * len(brand_pad_lines)));
// A 1.1 mm cut into a 2.5 mm letter is a slot, not an engraving.  Keep
// the depth proportional so the stroke stays wider than it is deep.
brand_pad_depth = min(brand_depth, brand_pad_size/3);

// Lever the brace's overturning moment actually works against: from
// the outboard bearing toe back to the rear (tension) bolt row.  On
// the measured pattern the bolt rows alone are only 22.53 mm apart, so
// this is the number that matters, not the row spacing.
base_pry_lever = base_x1 - _hole_x_aft;

// Height of the clamp split plane above the base at the base's front
// edge.  If this drops below the base top face the parting plane saws
// through the base itself.
split_z_at_base_front = upper_socket_z
                      - (base_x1 - upper_socket_x) * _tan_a;

// ---------- lower node ----------
// Lower local frame: X along the boom, Z along node_radial, origin on
// the boom axis at the clamp centre.  The brace socket axis in that
// frame points from P back up towards U.
_e = -brace_dir;                        // lower -> upper
lower_socket_dir = [ dot3(_e, boom_dir), dot3(_e, boom_side), dot3(_e, node_radial) ];

// Elevation of the brace socket above the local XY plane, and its
// heading within it.  Used to aim the socket in the lower node.
lower_socket_heading   = atan2(lower_socket_dir[1], lower_socket_dir[0]);
lower_socket_elevation = atan2(lower_socket_dir[2], norm([lower_socket_dir[0], lower_socket_dir[1]]));

// Angle between the brace and the boom - a shallow angle makes for a
// long, weak node; a near-90 angle wastes the triangle.
brace_boom_angle = acos(min(1, max(-1, abs(dot3(brace_dir, boom_dir)))));

// When lower_main is printed with the boom split face on the bed, the
// brace socket's split normal tilts away from vertical by exactly the
// socket elevation.  That tilt IS the overhang angle of the downhill
// groove lip, so a shallow brace prints with no support at all.
lower_socket_overhang = abs(lower_socket_elevation);


// =====================================================================
// CONSOLE REPORT
// =====================================================================
echo(str("=== ARRIS M900 diagonal brace - calculated geometry ==="));
echo(str("Geometry mode                 = ", geometry_mode));
echo(str("Calculated brace length       = ", brace_len_calc, " mm  (stop face to stop face)"));
echo(str("Calculated downward angle     = ", brace_angle_calc, " deg below horizontal"));
echo(str("Calculated XY heading         = ", heading_calc, " deg from +X"));
echo(str("Vertical drop                 = ", vertical_drop, " mm"));
echo(str("Horizontal run                = ", horizontal_run, " mm"));
echo(str("Upper socket engagement       = ", upper_socket_length, " mm"));
echo(str("Lower socket engagement       = ", lower_socket_length, " mm"));
echo(str("Free unsupported tube span    = ", brace_free_span, " mm"));
echo(str(">>> CUT THE 14 mm TUBE TO     = ", recommended_brace_cut_length, " mm <<<"));
echo(str("    (stop-to-stop distance less ", 2*tube_end_relief, " mm total end relief)"));
echo(str("--- upper bracket ---"));
echo(str("Bracket origin on plate       = ", upper_mount_origin));
echo(str("Socket stop, bracket frame    = [", upper_socket_x, ", ", upper_socket_y, ", ", upper_socket_z, "]"));
echo(str("Base footprint (L x W)        = ", base_len, " x ", base_wid, " mm"));
echo(str("Footprint spans local X       = ", base_x0, " .. ", base_x1, " mm"));
echo(str("Bolt rows at local X          = ", _hole_x_aft, " / ", _hole_x_fwd,
         " mm  (", _hole_x_fwd - _hole_x_aft, " mm apart)"));
echo(str("Pry lever, toe to rear row    = ", base_pry_lever,
         " mm  (vs ", _hole_x_fwd - _hole_x_aft, " mm on the bolt rows alone)"));
echo(str("Brace crosses plate level at  = ", brace_crosses_plate_at_x, " mm along local +X"));
echo(str("--- lower node ---"));
echo(str("Boom station of clamp centre  = ", node_station, " mm along boom from boom_axis_point"));
echo(str("Node roll about boom          = ", node_roll, " deg from vertical"));
echo(str("Brace socket standoff         = ", node_standoff, " mm from boom axis"));
echo(str("Brace-to-boom included angle  = ", brace_boom_angle, " deg"));
echo(str("Lower socket elevation        = ", lower_socket_elevation, " deg above the boom-perp plane"));
echo(str("--- bores as drawn ---"));
echo(str("14 mm socket bore             = ", brace_bore, " mm"));
echo(str("22 mm boom bore               = ", boom_bore, " mm"));
echo(str("Hardware                      = ", hardware,
         nonmetallic_hardware ? "  (NON-FERROUS - brass/Ti/nylon)" : "  (steel)"));
echo(str("--- fastener seats and ears (upper / brace / boom) ---"));
for (c = [ ["upper 14 mm", brace_bore, upper_bolt_off, upper_ear_half, HW_UPPER],
           ["brace 14 mm", brace_bore, brace_bolt_off, brace_ear_half, HW_LOWER],
           ["boom  22 mm", boom_bore,  boom_bolt_off,  boom_ear_half,  HW_LOWER] ])
    echo(str("  ", c[0], "  ", hw_name(c[4]), " ", hw_style(c[4]),
             "   ear ", hw_eart(c[4]), " x ", c[3],
             " mm   bolt circle +/-", c[2],
             " mm   seat ", hw_seat_max(c[4]),
             " mm   spotface bite ", clamp_seat_scallop(c[1], c[2], c[4]), " mm"));
if (plate_insert)
    echo(str("  base insert  M", plate_bolt_diameter,
             " x ", insert_len, " mm in a ", insert_hole,
             " mm hole, boss ", base_boss_h,
             " mm tall, shoulder ", plate_bore_floor, " mm"));
if (plate_cbore)
    echo(str("  base counterbore  M", plate_bolt_diameter,
             " SHCS head recessed: ", plate_cbore_dia, " mm dia x ",
             plate_cbore_depth, " mm deep, head ", plate_cbore_sink,
             " mm below the face, boss ", base_boss_h,
             " mm tall, shoulder under the head ", plate_cbore_floor, " mm"));


// =====================================================================
// VALIDATION  (33)
// =====================================================================
module warn(ok, msg) {
    if (!ok) {
        echo(str("*** WARNING: ", msg));
        if (strict_assertions) assert(false, msg);
    }
}

warn(clamp_wall >= 3.5,
     str("clamp_wall = ", clamp_wall, " mm is below the 3.5 mm minimum"));
warn(ear_thickness >= 4.5,
     str("ear_thickness = ", ear_thickness, " mm is below the 4.5 mm minimum"));
warn(structural_wall >= 4.0,
     str("structural_wall = ", structural_wall, " mm is below the 4 mm minimum"));
warn(gusset_thickness >= 4.0,
     str("gusset_thickness = ", gusset_thickness, " mm is thin for PETG-CF"));
warn(brace_angle_calc > 8 && brace_angle_calc < 70,
     str("brace angle ", brace_angle_calc, " deg is outside the useful 8-70 deg band"));
warn(brace_free_span > 0,
     "the two sockets overlap - the brace is shorter than the engagement");
warn(brace_free_span > 20,
     str("only ", brace_free_span, " mm of free tube between sockets"));
warn(brace_bolt_off - bolt_clearance/2 >= brace_bore/2 + 1.0,
     "14 mm clamp bolt holes break into the tube bore");
warn(boom_bolt_off - bolt_clearance/2 >= boom_bore/2 + 1.0,
     "22 mm clamp bolt holes break into the boom bore");
warn(nut_depth + 1.5 <= hw_eart(HW_LOWER) + 1e-6,
     str("nut trap (", nut_depth, " mm) breaks through a ",
         hw_eart(HW_LOWER), " mm ear"));

// (rev 2) fastener seats.  This is the check rev 1 did not have and
// the reason its bolt heads landed half on the barrel fillet.
// (rev 3) now runs over all three clamps, each with its own hardware.
for (c = [ ["14 mm upper", brace_bore, upper_bolt_off, upper_ear_half, HW_UPPER],
           ["14 mm brace", brace_bore, brace_bolt_off, brace_ear_half, HW_LOWER],
           ["22 mm boom ", boom_bore,  boom_bolt_off,  boom_ear_half,  HW_LOWER] ]) {
    hwc = c[4];
    warn(c[3] - c[2] >= hw_clear(hwc)/2 + 2.5,
         str(c[0], " clamp: not enough material outboard of the bolts"));
    warn(c[3] - edge_round >= c[2] + hw_seat_max(hwc)/2,
         str(c[0], " clamp: the fastener seat runs off the rounded ear ",
             "tip - ear reaches ", c[3] - edge_round,
             " mm of flat, the seat needs ", c[2] + hw_seat_max(hwc)/2, " mm"));
    warn(c[2] - hw_seat_max(hwc)/2 >= clamp_bore_at_ear(c[1], hwc) + clamp_wall/2,
         str(c[0], " clamp: the bolt spotface is cutting in towards the ",
             "bore - move the bolts outboard or shrink driver_dia"));
    warn(clamp_seat_scallop(c[1], c[2], hwc) <= 0.5 * clamp_wall,
         str(c[0], " clamp: the spotface bites ",
             clamp_seat_scallop(c[1], c[2], hwc),
             " mm into the barrel shoulder - move the bolts outboard"));

    // (rev 3) insert-specific geometry
    if (hw_style(hwc) == "insert") {
        warn(hw_eart(hwc) + clamp_gap >= hw_ibore(hwc) + insert_backing - 1e-6,
             str(c[0], " clamp: a ", hw_ilen(hwc),
                 " mm insert needs a saddle ear of ",
                 hw_ibore(hwc) + insert_backing, " mm, this one is ",
                 hw_eart(hwc) + clamp_gap, " mm"));
        warn(c[2] - (hw_iod(hwc)/2 + 1.2) >= c[1]/2 + clamp_wall*0.5,
             str(c[0], " clamp: the insert bore is too close to the tube bore"));
        warn(hw_ihole(hwc) < hw_iod(hwc) && hw_ihole(hwc) > hw_bolt(hwc) + 0.4,
             str(c[0], " clamp: insert_hole ", hw_ihole(hwc),
                 " mm must sit between the bolt (", hw_bolt(hwc),
                 ") and the insert OD (", hw_iod(hwc), ")"));
    }
}

// (rev 5) plate bolts recessed into the base from above
if (plate_cbore) {
    warn(base_top_z - base_z0 >= plate_cbore_depth + plate_cbore_floor - 1e-6,
         str("the base is only ", base_top_z - base_z0,
             " mm deep at a plate hole but a recessed M", plate_bolt_diameter,
             " head needs ", plate_cbore_depth + plate_cbore_floor, " mm"));
    warn(plate_cbore_floor >= 2.0,
         str("only ", plate_cbore_floor, " mm of material under the bolt head - ",
             "that shoulder carries the whole joint preload, keep it >= 2 mm"));
    warn(hole_pad_radius >= plate_cbore_dia/2 + 3.0,
         str("hole_pad_radius ", hole_pad_radius,
             " mm leaves too little material round a ", plate_cbore_dia,
             " mm counterbore"));
    warn(plate_cbore_dia > plate_bolt_clearance,
         "the counterbore must be wider than the bolt clearance hole");
    warn(base_boss_dia <= 2*hole_pad_radius,
         str("the boss (", base_boss_dia, " mm) is wider than its pad (",
             2*hole_pad_radius, " mm) - it will hang over the footprint edge"));
}

// (rev 3) plate screws into base inserts
if (plate_insert) {
    warn(base_top_z - base_z0 >= plate_bore_depth + plate_bore_floor - 1e-6,
         str("the base is only ", base_top_z - base_z0,
             " mm deep at a plate hole but a ", insert_len,
             " mm insert needs ", plate_bore_depth + plate_bore_floor, " mm"));
    warn(hole_pad_radius >= insert_od/2 + 3.0,
         str("hole_pad_radius ", hole_pad_radius,
             " mm leaves too little material round a plate insert"));
    warn(plate_bolt_clearance < insert_hole,
         str("the screw clearance under a plate insert (",
             plate_bolt_clearance, " mm) is not narrower than the insert ",
             "bore (", insert_hole, " mm) - there would be no shoulder ",
             "for the insert to bottom out on"));
}
warn(upper_socket_z >= upper_socket_axis_z_min,
     str("brace centreline is only ", upper_socket_z,
         " mm above the plate - the clamp body will foul the plate"));
warn(upper_socket_z >= upper_axis_z_required,
     str("upper_brace_point z = ", upper_socket_z, " mm but the socket mouth ",
         "needs at least ", upper_axis_z_required,
         " mm to clear the plate.  Raise the brace point, shorten ",
         "upper_socket_length, or move the bracket to the plate edge"));
warn(abs(upper_socket_x) <= upper_socket_x_max,
     str("socket stop is ", upper_socket_x,
         " mm from the bracket origin - move upper_mount_origin"));
warn(abs(upper_socket_y) < base_wid/4,
     str("socket is offset ", upper_socket_y, " mm sideways from the bracket centreline"));
warn(tube_clears_base_to_x > base_x1,
     str("the tube clearance channel starts eating the top of the base at ",
         tube_clears_base_to_x, " mm, inside the ", base_x1,
         " mm front edge.  Raise upper_brace_point, or move ",
         "upper_mount_origin BACK so the socket mouth overhangs the base."));
// (rev 5) With the heads recessed from ABOVE, a driver has to reach
// straight down onto every plate bolt.  The boss is now the thing in
// the way, not a washer.
warn(tube_clears_base_to_x > _hole_x_fwd + base_boss_dia/2,
     str("the brace tube passes over the outboard plate bolts at ",
         _hole_x_fwd, " mm - you will not get a hex key down onto them ",
         "once the tube is fitted.  Fit and torque the plate bolts BEFORE ",
         "the brace tube goes in, or move upper_mount_origin."));
warn(split_z_at_base_front > base_z0 + base_thickness,
     str("the clamp split plane cuts into the base - shorten the base, ",
         "raise the socket, or reduce the brace angle"));
warn(node_standoff >= boom_bore/2 + clamp_wall + brace_body_od/2 + 2,
     str("brace socket standoff ", node_standoff,
         " mm is too small - the 14 mm clamp collides with the boom clamp"));
warn(brace_boom_angle > 12,
     str("brace meets the boom at only ", brace_boom_angle, " deg - poor load transfer"));
warn(base_shape != "rect"
     || min([ for (h = holes_used)
                min(base_x1 - h[0], h[0] - base_x0,
                    base_wid/2 - abs(h[1])) ])
        >= max(plate_washer_dia, base_boss_dia)/2 + 2,
     "a mount hole sits too close to the base edge - grow the footprint");
warn(hole_pad_radius >= plate_washer_dia/2 + 2.5,
     "hole_pad_radius leaves too little material around a plate screw");
// (rev 3/4) Both assemblies are deliberately non-ferrous now, so these
// are stated as NOTES rather than fired as warnings on every render.
echo(str("NOTE  upper clamp ", upper_hardware, " into brass inserts; ",
         "lower node ", hardware, " nylon bolt and nut."));
echo(str("NOTE  NYLON CREEPS.  A nylon bolt sheds preload over days ",
         "under steady tension, so a clamp that grips only by bolt ",
         "tension will go slack on the boom.  Re-check the node bolts ",
         "after the first flight and again after a week of sitting ",
         "rigged.  If it keeps loosening, do not just torque harder - ",
         "nylon strips - set boom_liner_thickness to 0.5-0.8 and put a ",
         "TPU or rubber liner in the bore so friction, not preload, is ",
         "carrying the load."));
warn(!(nonmetallic_hardware && hardware == "M3"),
     "M3 nylon/brass hardware is marginal for the LOWER node - go up a size");
warn(lower_socket_overhang <= 45,
     str("lower brace socket lip overhangs at ", lower_socket_overhang,
         " deg from vertical - print lower_main with tree support ",
         "touching build plate under the socket, or reduce the brace angle"));
warn(abs(sin(lower_socket_heading)) < 0.42,
     str("the brace leaves the boom ", lower_socket_heading,
         " deg off the boom plane - the node webs are no longer edge-on ",
         "to the load.  Re-check the two brace points."));


// =====================================================================
// GENERIC HELPERS
// =====================================================================

// House rounded rectangle (project convention)
module rrect(w, l, h, r) {
    hull()
        for (sx = [-1, 1]) for (sy = [-1, 1])
            translate([sx*(w/2 - r), sy*(l/2 - r), 0])
                cylinder(r = r, h = h);
}

// 2D closing: fills concave corners with radius f (creates fillets)
module fillet2d(f) { offset(r = -f) offset(r = f) children(); }

// 2D opening: rounds convex corners with radius r
module round2d(r) { offset(r = r) offset(r = -r) children(); }

// Engrave text into the surface at the local XY plane.  The cut runs
// downward from z=0, so place the origin ON the face being engraved.
// mir = true for a face you look at from -Z after rotating it into
// place (side faces); mir = false for a face read from +Z (top faces).
module brand(txt = brand_text, size = brand_size, depth = brand_depth,
             mir = true) {
    translate([0, 0, -depth])
        linear_extrude(height = depth + e)
            mirror([mir ? 1 : 0, 0, 0])
                text(txt, size = size, font = brand_font,
                     halign = "center", valign = "center");
}

// Engrave into a face whose outward normal is +Y, reading correctly
// when you look at that face.  spin rotates the text within the face:
// 0 = baseline along -X, 90 = baseline along -Z.
module brand_face_y(txt, size, spin = 0, depth = brand_depth) {
    rotate([-90, 0, 0])
        rotate([0, 0, 180 + spin])
            brand(txt = txt, size = size, depth = depth, mir = false);
}


// =====================================================================
// GENERIC SPLIT CLAMP
// ---------------------------------------------------------------------
// Clamp local frame:
//     +Z  = tube axis, tube inserted from +Z towards the origin
//      Z  = 0 is the STOP FACE (through clamps ignore this)
//     +Y  = split normal.  Cap lives at y >= +clamp_gap/2,
//           saddle at y <= -clamp_gap/2.  Bolts run along Y.
//     +X  = ear direction, ears symmetric about the axis
// Every clamp in this design is an instance of these five modules.
// =====================================================================

// (rev 3) Ear thickness is a property of the hardware, not of the file:
// an insert clamp has to be as deep as the insert plus its backing.
// ear_y_out stays as the lower node's value so the node code reads
// unchanged; anything generic takes hw_ear_out(hw) instead.
ear_y_out = hw_ear_out(HW_LOWER);           // outer face of an ear slab

// --- outer cross section, filleted where the ears meet the barrel ---
module clamp_profile(bore, ear_half, hw = HW_LOWER) {
    round2d(edge_round)
        fillet2d(fillet_radius)
            union() {
                circle(d = bore + 2*clamp_wall);
                square([2*ear_half, 2*hw_ear_out(hw)], center = true);
            }
}

// --- outer solid between z0 and z1, 45 deg chamfer at both ends ---
module clamp_solid(bore, ear_half, z0, z1, ch = 1.2, hw = HW_LOWER) {
    len = z1 - z0;
    hull() {
        translate([0, 0, z0 + ch]) linear_extrude(len - 2*ch)
            clamp_profile(bore, ear_half, hw);
        translate([0, 0, z0]) linear_extrude(len)
            offset(r = -ch) clamp_profile(bore, ear_half, hw);
    }
}

// --- bore, mouth lead-in chamfer and optional liner recess ---
module clamp_bore(bore, z0, z1, lead = 1.2, liner = 0, inset = 0,
                  lead_both = false) {
    translate([0, 0, z0 - e])
        cylinder(d = bore, h = z1 - z0 + 2*e);

    // lead-in so the tube starts square without scraping the mouth
    translate([0, 0, z1 - lead])
        cylinder(d1 = bore, d2 = bore + 2*lead, h = lead + e);

    if (lead_both)
        translate([0, 0, z0 - e])
            cylinder(d1 = bore + 2*lead, d2 = bore, h = lead + e);

    // shallow relief for a soft liner, hard shoulders left at each end
    if (liner > 0 && (z1 - z0) > 2*inset + 2)
        translate([0, 0, z0 + inset])
            cylinder(d = bore + 2*liner, h = (z1 - z0) - 2*inset);
}

// --- one bolt: through hole, head counterbore (+Y), nut pocket (-Y) ---
// (rev 2) Both faces are spotfaced first.  The barrel is fatter than
// the ear slab on every clamp here, so its fillet climbs out past the
// ear face right where the fastener wants to sit; on the lower node the
// web flanks do the same.  These two cuts remove everything proud of
// the ear face inside the fastener landing and leave the driver a
// straight run, which is what rev 1 was missing.
// (rev 3) The far side is now one of three things: a captive hex trap,
// a plain nyloc face, or a blind heat-set insert.  The insert is bored
// from the SPLIT face, the same side the bolt arrives from, so tightening
// drives it deeper into its own backing instead of trying to pull it out
// of the ear.  That orientation is what sets hw_eart() on an insert clamp.
module clamp_bolt(x, z, ear_half, bore = 0, hw = HW_LOWER) {
    eo    = hw_ear_out(hw);
    ins   = (hw_style(hw) == "insert");
    // barrel crown height above the ear face, so the head-side cut is
    // always deep enough to break out into free air
    crown = max(0, (bore > 0 ? bore/2 + clamp_wall : 0) - eo);

    // head-side spotface + driver run
    translate([x, eo, z]) rotate([-90, 0, 0])
        cylinder(d = hw_head_seat(hw), h = crown + driver_reach);

    // head end, +Y (cap side)
    if (hw_cbore(hw))
        translate([x, eo - hw_hdep(hw), z]) rotate([-90, 0, 0])
            cylinder(d = hw_head(hw), h = hw_hdep(hw) + 1);
    else
        // flat spotfaced washer face - the head stands proud and the
        // ear keeps its full depth under it
        translate([x, eo - 0.6, z]) rotate([-90, 0, 0])
            cylinder(d = hw_head(hw), h = 0.6 + 1);

    if (ins) {
        // The split plane is at +clamp_gap/2: the CAP is everything above
        // it, the SADDLE everything below.  Both the clearance and the
        // insert bore are measured off that plane, not off the origin -
        // getting this wrong buries the insert bore inside the ear and
        // leaves a sealed void instead of a hole.
        ys = clamp_gap/2;

        // --- cap ear: clearance right through ---
        translate([x, ys - e, z]) rotate([-90, 0, 0])
            cylinder(d = hw_clear(hw), h = hw_eart(hw) + 2*e);

        // --- saddle ear: blind insert bore down from the split face ---
        translate([x, ys - hw_ibore(hw), z]) rotate([-90, 0, 0])
            cylinder(d = hw_ihole(hw), h = hw_ibore(hw) - insert_flange_relief + e);
        // funnel at the mouth: starts the insert square under the iron
        // and swallows the melt flange so it cannot hold the joint open
        translate([x, ys - insert_flange_relief, z]) rotate([-90, 0, 0])
            cylinder(d1 = hw_ihole(hw), d2 = hw_iod(hw) + 0.6,
                     h = insert_flange_relief + e);
    } else {
        // nut-side spotface, carried past the full depth of the trap so
        // the nut is surrounded by air and a nyloc works here too
        translate([x, -eo, z]) rotate([90, 0, 0])
            cylinder(d = hw_nut_seat(hw), h = crown + hw_nutd(hw) + 0.6);
        translate([x, -eo, z]) rotate([90, 0, 0])
            cylinder(d = hw_clear(hw) + 2.4,
                     h = crown + hw_nutd(hw) + tail_clear);

        // through hole
        translate([x, -(eo + 1), z]) rotate([-90, 0, 0])
            cylinder(d = hw_clear(hw), h = 2*eo + 2);

        if (hw_style(hw) == "trap") {
            // hex pocket, flat roof for a clean bridge
            translate([x, -(eo + e), z]) rotate([-90, 0, 0])
                rotate([0, 0, 30])
                    cylinder(d = hw_nut_ac(hw), h = hw_nutd(hw) + e, $fn = 6);
            // side entry slot so the nut drops in after printing
            slot_x = (x < 0) ? -(ear_half + 1) : (ear_half + 1);
            translate([min(x, slot_x), -(eo + e), z - hw_nutw(hw)/2])
                cube([abs(slot_x - x), hw_nutd(hw) + e, hw_nutw(hw)]);
        } else {
            // plain washer face for a nyloc on the outside
            translate([x, -(eo + e), z]) rotate([-90, 0, 0])
                cylinder(d = hw_head(hw), h = 0.6);
        }
    }
}

// --- both bolts of a socket clamp ---
module clamp_bolts(bore, ear_half, stations, hw = HW_LOWER) {
    for (z = stations) for (sx = [-1, 1])
        clamp_bolt(sx * clamp_bolt_offset(bore, hw), z, ear_half, bore, hw);
}

// --- everything on the cap side of the split plane, unbounded ---
// (rev 2) clamp_cut_box is deliberately bounded so it cannot bite into
// the rest of a part while the cap is being built.  A SADDLE, though,
// must have nothing at all below its own parting plane, or the two
// halves cannot close and the piece will not sit on the bed on the face
// the print notes name.  Rev 1's lower node webs hung 3.3 mm past the
// boom parting plane for exactly this reason.
module clamp_split_halfspace(m = 500) {
    translate([-m/2, clamp_gap/2, -m/2]) cube([m, m, m]);
}

// --- volume occupied by the cap, plus the split gap ---
// Subtracting this from the combined solid yields the saddle; keeping
// the intersection yields the cap.  Bounded so it cannot bite into the
// rest of the part.
module clamp_cut_box(bore, ear_half, z0, z1, m = 3, hw = HW_LOWER) {
    y_hi = max((bore + 2*clamp_wall)/2, hw_ear_out(hw)) + m;
    translate([-(ear_half + m), clamp_gap/2, z0 - m])
        cube([2*(ear_half + m), y_hi - clamp_gap/2, (z1 - z0) + 2*m]);
}

// --- house branding on the flat top face of a cap ear ---
// The crown is the one place a cap must not be thinned, so the text
// goes on the ear, which is 6.5 mm thick and just as visible.
// (rev 2) Centred on the flat land between the barrel fillet and the
// edge break, instead of a fixed inset from the ear tip.  On the rev 1
// ears that fixed inset put the text half onto the rounded tip, which
// sliced the letters and left their counters as loose islands.
// (rev 6) THE EAR FACE IS NOT FLAT, so this cut has to start above it.
// clamp_solid hulls a profile whose barrel is fatter than the ear slab,
// which means the crown ramps out past y = hw_ear_out all the way to the
// ear tip - the same ramp clamp_bolt has to spotface away before a bolt
// head will sit down.  Rev 5 cut the text 0.6 mm deep from the ear plane
// and on the upper cap that plane is up to 1.2 mm UNDER the ramp, so
// nothing broke the surface: all four glyphs came out as sealed voids
// buried inside the ear, exactly the failure the insert-bore note warns
// about.  Start the cut at the crown instead and run it down to the same
// 0.6 mm below the ear plane, so the floor stays flat and legible and
// the letters break out through whatever is proud of it.
module cap_ear_brand(bore, z_center, txt = "AuPt", hw = HW_LOWER) {
    x_in  = clamp_fillet_tangent(bore, hw);
    x_out = clamp_ear_half(bore, hw) - edge_round;
    eo    = hw_ear_out(hw);
    crown = max(0, bore/2 + clamp_wall - eo);   // ramp height over the ear
    translate([(x_in + x_out)/2, eo + crown, z_center])
        brand_face_y(txt, size = min(4.5, (x_out - x_in) - 1.6),
                     spin = 90, depth = crown + 0.6);
}

// --- clearance channel for the tube where it leaves the socket ---
module tube_exit_channel(bore, z_start, length, extra = 1.2) {
    translate([0, 0, z_start])
        cylinder(d = bore + 2*extra, h = length);
}


// =====================================================================
// ASSEMBLY A  -  UPPER M900 FRAME MOUNT
// ---------------------------------------------------------------------
// Bracket local frame: origin on the plate TOP surface at
// upper_mount_origin, +X along the brace heading, +Z up.  The base
// underside floats at z = base_z0 on the optional gasket.
// =====================================================================

upper_z0 = -socket_end_wall;            // behind the tube stop face
upper_z1 = upper_socket_length;         // socket mouth
upper_stations = socket_bolt_stations(upper_socket_length, 0);

// Put the clamp frame onto the brace centreline
module upper_place_clamp() {
    translate([upper_socket_x, upper_socket_y, upper_socket_z])
        rotate([0, 90 + brace_angle_calc, 0])
            rotate([0, 0, 90])
                children();
}

// ---------- base footprint ----------
_holes_front = [ for (h = holes_used) if (h[0] >= 0) h ];
_holes_rear  = [ for (h = holes_used) if (h[0] <  0) h ];

// (rev 5) Feet run between the real footprint edges, not a symmetric
// pair about the origin.  The front foot is deliberately taken right
// out to 4 mm shy of the bearing toe - that toe is the pivot the whole
// joint works against, and a gusset that stops short of it just leaves
// the base slab to bend on its own.
web_foot_x0 = base_x0 + 4;              // rear end of the gusset feet
web_foot_x1 = base_x1 - 4;
spine_width = 2*gusset_spread + gusset_thickness + 10;

module upper_base_profile() {
    round2d(base_corner_r)
        union() {
            if (base_shape == "rect") {
                translate([base_cx, 0])
                    square([base_len, base_wid], center = true);
            } else if (base_shape == "hull") {
                hull() {
                    for (h = holes_used) translate(h) circle(r = hole_pad_radius);
                    translate([(web_foot_x0 + web_foot_x1)/2, upper_socket_y])
                        square([web_foot_x1 - web_foot_x0, spine_width], center = true);
                }
            } else {
                // "spine" - pads front and rear tied by a central spine.
                // Same bolt reach, noticeably less material and no wide
                // flat areas to drum in vibration.
                if (len(_holes_front) > 0)
                    hull() for (h = _holes_front) translate(h) circle(r = hole_pad_radius);
                if (len(_holes_rear) > 0)
                    hull() for (h = _holes_rear)  translate(h) circle(r = hole_pad_radius);
                // (rev 5) The spine now runs the FULL footprint, out to
                // the bearing toe at base_x1 and back to base_x0, so the
                // run-out past the holes is real material and not a
                // number that only exists in the console report.
                translate([base_cx, upper_socket_y])
                    square([base_len, spine_width], center = true);
            }
        }
}

// ---------- gusset web profile, drawn in the bracket XZ plane ----------
// One closed outline from the base foot up to the socket barrel, with
// every concave corner filleted.  Extruded along Y to make a web.
module upper_web_profile() {
    fillet2d(fillet_radius)
        hull() {
            // foot sitting on the base
            translate([web_foot_x0, base_z0])
                square([web_foot_x1 - web_foot_x0, base_thickness]);

            // barrel envelope swept along the socket axis.  Hulling the
            // two together fills the wedge between them - that wedge IS
            // the gusset, and it carries the socket bending moment down
            // into the base as pure in-plane shear.
            for (t = [upper_z0, upper_z1])
                translate([upper_socket_x + t*cos(brace_angle_calc),
                           upper_socket_z - t*sin(brace_angle_calc)])
                    circle(d = brace_body_od);
        }
}

// Everything on the saddle side of the split plane
module upper_saddle_halfspace() {
    upper_place_clamp()
        translate([-600, -600 - clamp_gap/2, -600])
            cube([1200, 600, 1200]);
}

module upper_webs() {
    // Trimmed at the split plane so no web can stand proud of the
    // saddle's mating face and foul the cap.  The trimmed tops become
    // extra bearing area under the cap, which is free stiffness.
    intersection() {
        for (i = [0 : gusset_count - 1]) {
            y = (gusset_count <= 1) ? 0
              : -gusset_spread + i * (2*gusset_spread / (gusset_count - 1));
            translate([0, upper_socket_y + y, 0])
                rotate([90, 0, 0])
                    linear_extrude(height = gusset_thickness, center = true)
                        upper_web_profile();
        }
        upper_saddle_halfspace();
    }
}

// ---------- positive volume ----------
module upper_positive() {
    // base slab with a chamfered underside so no sharp edge lands on CF
    hull() {
        translate([0, 0, base_z0 + base_edge_fillet])
            linear_extrude(base_thickness - base_edge_fillet)
                upper_base_profile();
        translate([0, 0, base_z0])
            linear_extrude(e)
                offset(r = -base_edge_fillet) upper_base_profile();
    }

    upper_webs();

    // (rev 3) local boss over each plate hole, deep enough to swallow a
    // heat-set insert.  Coned rather than square so it prints without a
    // support ledge and blends into the slab.
    if (base_boss_h > 0)
        for (h = holes_used)
            translate([h[0], h[1], base_z0 + base_thickness - e])
                cylinder(d1 = base_boss_dia,
                         d2 = base_boss_dia - 2*min(base_boss_h, 1.6),
                         h  = base_boss_h + e);

    upper_place_clamp()
        clamp_solid(brace_bore, upper_ear_half, upper_z0, upper_z1,
                    hw = HW_UPPER);
}

// ---------- negative volume ----------
module upper_negative() {
    // plate fasteners
    for (h = holes_used) {
        // screw clearance, all the way up through slab and boss
        translate([h[0], h[1], base_z0 - 1])
            cylinder(d = plate_bolt_clearance, h = base_top_z - base_z0 + 2);

        // lead-in chamfer on the plate side, for the screw coming up
        translate([h[0], h[1], base_z0 - e])
            cylinder(d1 = plate_bolt_clearance + 1.6, d2 = plate_bolt_clearance,
                     h = 0.8);

        if (plate_cbore) {
            // (rev 5) counterbore down from the boss top.  The head
            // lands on a floor of plate_cbore_floor, which is the
            // shoulder the whole joint pulls against.
            translate([h[0], h[1], base_top_z - plate_cbore_depth])
                cylinder(d = plate_cbore_dia, h = plate_cbore_depth + e);
            // lead-in at the mouth so the head self-centres and the top
            // edge is not printed as a knife edge
            translate([h[0], h[1], base_top_z - plate_cbore_lead])
                cylinder(d1 = plate_cbore_dia,
                         d2 = plate_cbore_dia + 2*plate_cbore_lead,
                         h  = plate_cbore_lead + e);
        } else if (plate_insert) {
            // (rev 3) blind insert bore down from the boss top, sitting
            // on a shoulder of plate_bore_floor
            translate([h[0], h[1], base_top_z - plate_bore_depth])
                cylinder(d = insert_hole, h = plate_bore_depth + e);
            // funnel at the mouth - starts the insert square and takes
            // the melt flange below the boss face
            translate([h[0], h[1], base_top_z - insert_flange_relief])
                cylinder(d1 = insert_hole, d2 = insert_od + 0.6,
                         h = insert_flange_relief + e);
        } else if (base_washer_recess) {
            translate([h[0], h[1], base_top_z - base_washer_recess_depth])
                cylinder(d = plate_washer_dia + 1.0,
                         h = base_washer_recess_depth + 1);
        }
    }

    // lightening pockets, only where nothing structural is near
    if (base_lightening) upper_base_pockets();

    // tube bore, mouth chamfer, liner recess
    upper_place_clamp()
        clamp_bore(brace_bore, 0, upper_z1,
                   liner = liner_recess_depth, inset = liner_recess_inset);

    // clamp bolts - M3 into heat-set inserts (rev 3)
    upper_place_clamp()
        clamp_bolts(brace_bore, upper_ear_half, upper_stations, HW_UPPER);

    // guarantee the tube never touches the base or the plate
    upper_place_clamp()
        tube_exit_channel(brace_bore, upper_z1 - e, 400);

    // Branding along the free strip outboard of the gusset webs and
    // inboard of the base outline - reads from above with the part in
    // its print orientation.
    // (rev 7) Two lines on the clear wing of the outboard bolt pad.
    // Auto-sized to that wing, which the measured hole pattern sets -
    // so this is not a number that can be fixed once and left alone.
    translate([brand_pad_cx, brand_pad_cy, base_z0 + base_thickness])
        for (i = [0 : len(brand_pad_lines) - 1])
            translate([0, (len(brand_pad_lines) - 1 - 2*i)
                          * brand_pad_size * 0.6, 0])
                brand(txt   = brand_pad_lines[i],
                      size  = brand_pad_size,
                      depth = brand_pad_depth,
                      mir   = false);
}

// Candidate pockets on a grid, rejected if they come near a hole, a
// web or the outline.  With a narrow base this correctly yields none.
module upper_base_pockets() {
    r  = base_pocket_dia/2;
    ko = base_pocket_keepout;
    web_edge = gusset_spread + gusset_thickness/2;
    for (px = [base_x0 + r + ko : base_pocket_dia + ko : base_x1 - r - ko])
        for (py = [-base_wid/2 + r + ko : base_pocket_dia + ko : base_wid/2 - r - ko])
            if (abs(py - upper_socket_y) > web_edge + ko + r
                && min([ for (h = holes_used) norm([px,py] - h) ])
                   > max(plate_washer_dia, base_boss_dia)/2 + ko + r)
                translate([px, py, base_z0 + base_pocket_floor])
                    cylinder(r = r, h = base_thickness);
}

// ---------- the two printed pieces ----------
module upper_main() {
    difference() {
        difference() {
            upper_positive();
            upper_place_clamp()
                clamp_cut_box(brace_bore, upper_ear_half, upper_z0, upper_z1,
                              hw = HW_UPPER);
        }
        upper_negative();
    }
}

module upper_cap() {
    difference() {
        intersection() {
            upper_place_clamp()
                clamp_solid(brace_bore, upper_ear_half,
                            upper_z0 + socket_end_wall, upper_z1,
                            hw = HW_UPPER);
            upper_place_clamp()
                clamp_cut_box(brace_bore, upper_ear_half, upper_z0, upper_z1,
                              hw = HW_UPPER);
        }
        upper_negative();
        upper_place_clamp()
            cap_ear_brand(brace_bore, (upper_stations[0] + upper_stations[1])/2,
                          hw = HW_UPPER);
    }
}

module upper_mount_assembly() {
    color("#f2a620") upper_main();
    color("#d98800")
        translate(exploded_view
                  ? explode_distance * [ sin(brace_angle_calc), 0, cos(brace_angle_calc) ]
                  : [0,0,0])
            upper_cap();
}


// =====================================================================
// ASSEMBLY B  -  22 MM BOOM NODE
// ---------------------------------------------------------------------
// Lower local frame: origin ON the boom axis at the clamp centre,
// +X along the boom, +Z along node_radial (out towards the brace),
// +Y = Z x X.  The brace socket stop face sits at [0, 0, node_standoff].
//
// Three printed pieces:
//   lower_main       boom saddle (+Z half) + node + brace saddle
//   lower_boom_cap   -Z half of the 22 mm clamp,   2 stations x 2 bolts
//   lower_brace_cap  outer half of the 14 mm clamp, 2 stations x 2 bolts
// The two bolt groups are structurally separate, so torquing the brace
// clamp does not squeeze the boom.
// =====================================================================

boom_z0 = -boom_clamp_length/2;
boom_z1 =  boom_clamp_length/2;
boom_bolt_inset = 9;

// (rev 2) The boom clamp is a THROUGH clamp - the boom runs on past it
// in both directions - but the node hull and its webs also run past the
// clamp ends, and in rev 1 nothing trimmed them back to the tube.  The
// bore therefore has to be carried right through the node, not just
// through the clamp barrel.
boom_channel_reach = 150;       // half length of the through channel
boom_stations = [ boom_z0 + boom_bolt_inset, boom_z1 - boom_bolt_inset ];

lower_z0 = -socket_end_wall;            // behind the tube stop face
lower_z1 = lower_socket_length;
lower_stations = socket_bolt_stations(lower_socket_length, 0);

// Boom clamp: axis -> local X, cap -> local -Z, ears -> local +/-Y
module lower_place_boom() {
    rotate([-90, 0, 0]) rotate([0, 90, 0]) children();
}

// Brace socket: axis -> lower_socket_dir, cap -> tilted local +Z
module lower_place_socket() {
    translate([0, 0, node_standoff])
        rotate([0, 0, lower_socket_heading])
            rotate([0, 90 - lower_socket_elevation, 0])
                rotate([0, 0, 90])
                    children();
}

/* [Lower node shaping] */
node_core_len   = boom_clamp_length - 4;    // node blends inside the clamp
node_web_count  = 3;
node_web_spread = 9;        // +/- Y of the outer webs
node_collar     = 7;        // full-width material this far off each barrel

// Smooth convex envelope from the boom barrel up to the brace socket
module lower_node_core() {
    hull() {
        lower_place_boom()
            translate([0, 0, -node_core_len/2])
                cylinder(d = boom_body_od, h = node_core_len);
        lower_place_socket()
            translate([0, 0, lower_z0])
                cylinder(d = brace_body_od, h = lower_z1 - lower_z0);
    }
}

// Waist the envelope down to webs in the mid span, but keep it full
// width where it meets either barrel so there is no abrupt shoulder.
module lower_node_keep() {
    big = 400;
    for (i = [0 : node_web_count - 1]) {
        y = (node_web_count <= 1) ? 0
          : -node_web_spread + i * (2*node_web_spread / (node_web_count - 1));
        translate([0, y, 0])
            cube([big, node_web_thickness, big], center = true);
    }
    lower_place_boom()
        translate([0, 0, -node_core_len/2])
            cylinder(d = boom_body_od + 2*node_collar, h = node_core_len);
    lower_place_socket()
        translate([0, 0, lower_z0])
            cylinder(d = brace_body_od + 2*node_collar,
                     h = (lower_z1 - lower_z0) * 0.55);
}

module lower_node() {
    intersection() {
        lower_node_core();
        lower_node_keep();
    }
}

// ---------- positive volume ----------
module lower_positive() {
    lower_place_boom()
        clamp_solid(boom_bore, boom_ear_half, boom_z0, boom_z1);
    lower_place_socket()
        clamp_solid(brace_bore, brace_ear_half, lower_z0, lower_z1);
    lower_node();
}

// ---------- negative volume ----------
module lower_negative() {
    // 22 mm boom bore, chamfered at both ends, optional liner relief
    lower_place_boom()
        clamp_bore(boom_bore, boom_z0, boom_z1,
                   liner = liner_recess_depth, inset = liner_recess_inset,
                   lead_both = true);

    // (rev 2) ...carried on through the node.  The webs and the hull
    // blend both overhang the ends of the clamp barrel, and in rev 1
    // they closed back in on the tube just outboard of it, so the node
    // would not slide onto the boom at all.
    lower_place_boom()
        translate([0, 0, -boom_channel_reach])
            cylinder(d = boom_bore, h = 2*boom_channel_reach);

    // 14 mm socket bore
    lower_place_socket()
        clamp_bore(brace_bore, 0, lower_z1,
                   liner = liner_recess_depth, inset = liner_recess_inset);

    // the two independent bolt groups
    lower_place_boom()   clamp_bolts(boom_bore,  boom_ear_half,  boom_stations);
    lower_place_socket() clamp_bolts(brace_bore, brace_ear_half, lower_stations);

    // keep the node clear of the tube as it leaves the socket
    lower_place_socket()
        tube_exit_channel(brace_bore, lower_z1 - e, 400);

    // Branding on the boom clamp's ear face, in the clear band between
    // the two nut pockets.  The node's own flanks are swallowed by the
    // collar, so there is no reliable flat out there.  Short form -
    // the full name lives on the upper mount's base.
    //
    // (rev 7) SAME BURIAL BUG REV 6 FOUND ON THE CAPS, on a part rev 6
    // did not look at.  This face is the boom clamp's ear, and it is no
    // flatter than the cap's: clamp_solid hulls a barrel fatter than the
    // ear slab, so the crown ramps out past z = ear_y_out.  Cutting a
    // flat 0.7 mm from the ear plane left the two glyphs nearest the
    // barrel sealed inside the ear - two internal voids, 0.7 mm deep,
    // which is what took lower_main to four CGAL volumes on a part that
    // should have two.  Start above the crown and run down to the same
    // 0.7 mm below the ear plane, exactly as cap_ear_brand now does.
    boom_crown = max(0, boom_body_od/2 - ear_y_out);
    translate([0, (boom_body_od/2 + boom_ear_half)/2,
               ear_y_out + boom_crown])
        brand(txt = "AuPt", size = 4.0, depth = boom_crown + 0.7,
              mir = false);
}

// ---------- the three printed pieces ----------
module lower_main() {
    difference() {
        difference() {
            lower_positive();
            // (rev 2) half-spaces, not boxes - see clamp_split_halfspace
            lower_place_boom()   clamp_split_halfspace();
            lower_place_socket() clamp_split_halfspace();
        }
        lower_negative();
    }
}

module lower_boom_cap() {
    difference() {
        intersection() {
            lower_place_boom()
                clamp_solid(boom_bore, boom_ear_half, boom_z0, boom_z1);
            lower_place_boom()
                clamp_cut_box(boom_bore, boom_ear_half, boom_z0, boom_z1);
        }
        lower_negative();
        lower_place_boom()
            cap_ear_brand(boom_bore, 0, "AuPt Ind");
    }
}

module lower_brace_cap() {
    difference() {
        intersection() {
            lower_place_socket()
                clamp_solid(brace_bore, brace_ear_half,
                            lower_z0 + socket_end_wall, lower_z1);
            lower_place_socket()
                clamp_cut_box(brace_bore, brace_ear_half, lower_z0, lower_z1);
        }
        lower_negative();
        lower_place_socket()
            cap_ear_brand(brace_bore, (lower_stations[0] + lower_stations[1])/2);
    }
}

module lower_mount_assembly() {
    color("#f2a620") lower_main();
    color("#d98800") {
        translate(exploded_view ? [0, 0, -explode_distance] : [0,0,0])
            lower_boom_cap();
        translate(exploded_view
                  ? explode_distance * [ -sin(lower_socket_elevation)*cos(lower_socket_heading),
                                         -sin(lower_socket_elevation)*sin(lower_socket_heading),
                                          cos(lower_socket_elevation) ]
                  : [0,0,0])
            lower_brace_cap();
    }
}


// =====================================================================
// PLACEMENT INTO THE AIRCRAFT FRAME  (preview only)
// =====================================================================
module place_upper_assembly() {
    translate([upper_mount_origin[0], upper_mount_origin[1], 0])
        rotate([0, 0, heading_calc])
            children();
}

module place_lower_assembly() {
    multmatrix([
        [boom_dir[0], boom_side[0], node_radial[0], node_origin[0]],
        [boom_dir[1], boom_side[1], node_radial[1], node_origin[1]],
        [boom_dir[2], boom_side[2], node_radial[2], node_origin[2]],
        [0, 0, 0, 1] ])
            children();
}


// =====================================================================
// PREVIEW GEOMETRY  -  never part of an exported STL
// =====================================================================
plate_preview_size = [300, 220];    // rough M900 upper plate outline

module m900_plate_preview() {
    color("#202020", 0.30)
        difference() {
            translate([0, 0, -top_plate_thickness])
                linear_extrude(top_plate_thickness)
                    offset(r = 12) offset(r = -12)
                        square(plate_preview_size, center = true);
            for (h = holes_used)
                place_upper_assembly()
                    translate([h[0], h[1], -top_plate_thickness - 1])
                        cylinder(d = plate_bolt_diameter, h = top_plate_thickness + 2);
        }
}

module boom_preview(back = 260, fwd = 700) {
    color("#1a1a1a", 0.45)
        translate(boom_axis_point - boom_dir*back)
            multmatrix([[boom_dir[0], boom_side[0], node_radial[0], 0],
                        [boom_dir[1], boom_side[1], node_radial[1], 0],
                        [boom_dir[2], boom_side[2], node_radial[2], 0],
                        [0,0,0,1]])
                rotate([0, 90, 0])
                    cylinder(d = boom_tube_od, h = back + fwd);
}

module brace_preview() {
    // the tube as actually cut, seated against both stop faces
    color("#1a1a1a", 0.55)
        translate(U + brace_dir*tube_end_relief)
            rotate([0, 0, heading_calc])
                rotate([0, 90 + brace_angle_calc, 0])
                    cylinder(d = brace_tube_od, h = recommended_brace_cut_length);
}

module tube_preview() { brace_preview(); boom_preview(); }

module axes_preview() {
    color("#ff2d78")
        translate(U) rotate([0,0,heading_calc]) rotate([0, 90+brace_angle_calc, 0])
            cylinder(d = 1.2, h = brace_len_calc);
    color("#37b6ff")
        translate(boom_axis_point - boom_dir*260)
            multmatrix([[boom_dir[0], boom_side[0], node_radial[0], 0],
                        [boom_dir[1], boom_side[1], node_radial[1], 0],
                        [boom_dir[2], boom_side[2], node_radial[2], 0],
                        [0,0,0,1]])
                rotate([0, 90, 0]) cylinder(d = 1.2, h = 960);
}

module keepout_preview() {
    color("#ff0000", 0.12)
        for (k = [keepout_electronics, keepout_battery, keepout_arm]) {
            translate(k[1]) cube(k[0], center = true);
            translate([k[1][0], -k[1][1], k[1][2]]) cube(k[0], center = true);
        }
}

// --- mock hardware ---
module mock_bolt(x, z, hw = HW_LOWER) {
    eo  = hw_ear_out(hw);
    ins = (hw_style(hw) == "insert");
    // shank: to the back of the nut, or to the bottom of the insert
    tail = ins ? -clamp_gap/2 + insert_flange_relief + hw_ilen(hw)
               : eo + hw_nutd(hw) + 1;
    color("#b5a642") {                      // brass
        translate([x, -tail, z]) rotate([-90, 0, 0])
            cylinder(d = hw_bolt(hw), h = eo + tail + 1);
        translate([x, eo - (hw_cbore(hw) ? hw_hdep(hw) : 0), z])
            rotate([-90, 0, 0])
                cylinder(d = hw_head(hw) - 0.5, h = hw_hdep(hw));
    }
    if (ins)
        color("#c8a24a")                    // brass heat-set insert
            translate([x, clamp_gap/2 - insert_flange_relief - hw_ilen(hw), z])
                rotate([-90, 0, 0])
                difference() {
                    cylinder(d = hw_iod(hw) - 0.1, h = hw_ilen(hw));
                    translate([0, 0, -e])
                        cylinder(d = hw_bolt(hw) + 0.2, h = hw_ilen(hw) + 2*e);
                }
    else
        color("#8c7a2f")                    // nut
            translate([x, -(eo + e), z]) rotate([-90, 0, 0]) rotate([0, 0, 30])
                cylinder(d = hw_nut_ac(hw) - 0.3, h = hw_nutd(hw), $fn = 6);
}

module mock_clamp_bolts(bore, stations, hw = HW_LOWER) {
    for (z = stations) for (sx = [-1, 1])
        mock_bolt(sx * clamp_bolt_offset(bore, hw), z, hw);
}

module fastener_preview() {
    place_upper_assembly() {
        upper_place_clamp()
            mock_clamp_bolts(brace_bore, upper_stations, HW_UPPER);
        // (rev 5) counterbore mode: the bolt drops DOWN from the sunk
        // head, through base and carbon, into a washer and nyloc under
        // the plate.  Insert / through modes still run UP from below.
        for (h = holes_used) {
            if (plate_cbore)
                let (head_z = base_top_z - plate_cbore_depth,   // head underside
                     tail_z = base_z0 - top_plate_thickness - plate_nut_stack) {
                    color("#b5a642") {
                        translate([h[0], h[1], tail_z])
                            cylinder(d = plate_bolt_diameter, h = head_z - tail_z);
                        translate([h[0], h[1], head_z])       // sunk SHCS head
                            cylinder(d = plate_cbore_dia - 0.5, h = 3.0);
                    }
                    color("#8c7a2f")                          // washer + nyloc
                        translate([h[0], h[1], tail_z])
                            cylinder(d = plate_washer_dia, h = plate_nut_stack);
                }
            else
                color("#b5a642")
                    translate([h[0], h[1], base_z0 - top_plate_thickness - 3])
                        cylinder(d = plate_bolt_diameter,
                                 h = top_plate_thickness + 3
                                     + (plate_insert
                                        ? (base_top_z - base_z0) - plate_bore_floor
                                        : base_thickness + 1));
            if (plate_insert)
                color("#c8a24a")
                    translate([h[0], h[1], base_top_z - plate_bore_depth])
                        difference() {
                            cylinder(d = insert_od - 0.1, h = insert_len);
                            translate([0, 0, -e])
                                cylinder(d = plate_bolt_diameter + 0.2,
                                         h = insert_len + 2*e);
                        }
        }
    }
    place_lower_assembly() {
        lower_place_boom()   mock_clamp_bolts(boom_bore,  boom_stations);
        lower_place_socket() mock_clamp_bolts(brace_bore, lower_stations);
    }
}


// =====================================================================
// FULL ASSEMBLY
// =====================================================================
module full_assembly() {
    place_upper_assembly() upper_mount_assembly();
    place_lower_assembly() lower_mount_assembly();

    if (show_plate)       m900_plate_preview();
    if (show_boom)        boom_preview();
    if (show_brace_tube)  brace_preview();
    if (show_fasteners)   fastener_preview();
    if (show_keepouts)    keepout_preview();
    if (show_axes)        axes_preview();
}


// =====================================================================
// CALIBRATION COUPONS  (27)
// ---------------------------------------------------------------------
// Print the strip, slide each ring onto the real tube.  The right one
// slides on with light hand pressure and no rock.  Then set
// brace_clearance / boom_clearance = (that bore) - (nominal OD).
// =====================================================================
coupon_bores_14 = [14.20, 14.30, 14.40, 14.50];
coupon_bores_22 = [22.20, 22.30, 22.40, 22.50];
coupon_wall  = 3.0;
coupon_len   = 8;
coupon_tab_t = 2.4;

module coupon(bore, txt) {
    od = bore + 2*coupon_wall;
    difference() {
        union() {
            cylinder(d = od, h = coupon_len);
            hull() {
                cylinder(d = od, h = coupon_tab_t);
                translate([0, -(od/2 + 15), 0])
                    rrect(26, 13, coupon_tab_t, 3);
            }
        }
        translate([0, 0, -e]) cylinder(d = bore, h = coupon_len + 2*e);
        translate([0, -(od/2 + 13), coupon_tab_t])
            brand(txt = txt, size = 6, depth = 0.7, mir = false);
    }
}

module coupon_strip(bores) {
    for (i = [0 : len(bores) - 1])
        translate([i * (max(bores) + 2*coupon_wall + 9), 0, 0])
            coupon(bores[i], str(bores[i]));
}

module calibration_coupon_14() { coupon_strip(coupon_bores_14); }
module calibration_coupon_22() { coupon_strip(coupon_bores_22); }


// =====================================================================
// PRINT POSES
// ---------------------------------------------------------------------
// Each pose puts the surface named in the PRINT NOTES flat on z = 0.
// =====================================================================
module unplace_upper_clamp() {
    rotate([0, 0, -90])
        rotate([0, -(90 + brace_angle_calc), 0])
            translate(-[upper_socket_x, upper_socket_y, upper_socket_z])
                children();
}

module unplace_lower_socket() {
    rotate([0, 0, -90])
        rotate([0, -(90 - lower_socket_elevation), 0])
            rotate([0, 0, -lower_socket_heading])
                translate([0, 0, -node_standoff])
                    children();
}

// A cap sits at y >= +clamp_gap/2 in clamp space.  Roll it onto its
// mating face, which then lands on the bed.
//
// (rev 6) WHAT THIS POSE DOES TO THE FOOTPRINT, because the multi-part
// layouts below get it wrong if they assume otherwise.  rotate([90,0,0])
// sends clamp +Z - the tube axis - onto world -Y.  So a cap that runs
// z = 0 .. L along its socket comes to rest occupying
//
//     x = -ear_half .. +ear_half        (ears, across the bed)
//     y = -L        .. 0                (socket length, ALL of it in -Y)
//     z =  0        .. barrel crown
//
// It does NOT straddle the origin in Y.  Anything that shifts a posed
// cap in Y has to clear the cap's whole length, not half of anything.
module cap_print_pose() {
    translate([0, 0, -clamp_gap/2]) rotate([90, 0, 0]) children();
}

// Clear air left between two pieces of a multi-part layout.  Enough for
// a brim on each and for a knife between them if they tack together.
set_layout_gap = 12;

// Upper set: base spans y = -base_wid/2 .. +base_wid/2, the posed cap
// spans y = -upper_socket_length .. 0, so pushing the cap out by the
// base half-width plus the cap's own length plus the gap puts its near
// edge exactly set_layout_gap clear of the base edge.
upper_set_cap_offset = base_wid/2 + upper_socket_length + set_layout_gap;

module pose(name) {
    if (name == "upper_main")
        translate([0, 0, -base_z0]) upper_main();
    else if (name == "upper_cap")
        cap_print_pose() unplace_upper_clamp() upper_cap();
    else if (name == "lower_main")
        // (rev 2) +gap/2, not -gap/2.  The saddle's split face sits at
        // z = -clamp_gap/2 in the node frame, so it has to be lifted
        // onto the bed, not pushed further under it.
        translate([0, 0, clamp_gap/2]) lower_main();
    else if (name == "lower_boom_cap")
        translate([0, 0, -clamp_gap/2]) rotate([180, 0, 0]) lower_boom_cap();
    else if (name == "lower_brace_cap")
        cap_print_pose() unplace_lower_socket() lower_brace_cap();
}

module raw(name) {
    if (name == "upper_main")           upper_main();
    else if (name == "upper_cap")       upper_cap();
    else if (name == "lower_main")      lower_main();
    else if (name == "lower_boom_cap")  lower_boom_cap();
    else if (name == "lower_brace_cap") lower_brace_cap();
}

module one(name) { if (print_orientation) pose(name); else raw(name); }


// =====================================================================
// PART SELECTOR
// =====================================================================
if      (part == "assembly")        full_assembly();
else if (part == "upper_main")      one("upper_main");
else if (part == "upper_cap")       one("upper_cap");
else if (part == "lower_main")      one("lower_main");
else if (part == "lower_boom_cap")  one("lower_boom_cap");
else if (part == "lower_brace_cap") one("lower_brace_cap");
else if (part == "lower_caps") {
    one("lower_boom_cap");
    translate([0, 2*boom_ear_half + 12, 0]) one("lower_brace_cap");
}
// --- one STL per connector assembly, pieces laid out flat and clear
//     of each other.  Import, then "Split to objects" in the slicer. ---
else if (part == "upper_set") {
    // (rev 5) The base got much wider when the real hole pattern went
    // in - 95 mm across instead of 44 - so a fixed 75 mm offset no
    // longer clears it.  Derive the spacing from the base instead.
    //
    // (rev 6) ...but derive it from the RIGHT dimension.  See
    // set_layout_gap above: rev 5 spaced on upper_ear_half, which is the
    // cap's half-width in X, while the offset is applied in Y, where the
    // posed cap is a full upper_socket_length long and sits entirely on
    // the -Y side of the origin.  The cap landed 8.8 mm inside the base
    // and the two pieces came out of the exporter fused into one solid.
    one("upper_main");
    translate([0, upper_set_cap_offset, 0]) one("upper_cap");
}
else if (part == "lower_set") {
    one("lower_main");
    translate([0,  62, 0]) one("lower_boom_cap");
    translate([0, -60, 0]) one("lower_brace_cap");
}
else if (part == "14mm_test")       calibration_coupon_14();
else if (part == "22mm_test")       calibration_coupon_22();
else if (part == "plate") {
    // Rough single-plate layout - nudge the parts apart in the slicer,
    // this is only meant to show that the set fits an A2L bed.
    translate([-85,  60, 0]) one("upper_main");
    translate([-85, -45, 0]) one("lower_main");
    translate([ 65,  75, 0]) one("upper_cap");
    translate([ 65,  15, 0]) one("lower_boom_cap");
    translate([ 65, -45, 0]) one("lower_brace_cap");
    translate([-60, -110, 0]) calibration_coupon_14();
}
else full_assembly();


// =====================================================================
// HARDWARE LIST  (echoed, non-ferrous where called for)
// =====================================================================
// (rev 3) Screw length is now a RANGE, not a minimum.  A blind insert
// has a floor: a screw that is too long bottoms out in the bore and the
// joint never clamps, however hard you turn it.  Rounding a length up
// "to be safe" is exactly the wrong instinct here.
STD_SCREW_LEN = [4,5,6,8,10,12,14,16,18,20,22,25,30,35,40,45,50];
function pick_len(lmin, lmax) =
    let (ok = [ for (L = STD_SCREW_LEN)
                  if (L >= lmin - 1e-6 && L <= lmax + 1e-6) L ])
    (len(ok) > 0) ? ok[0] : 0;

// Distance from under the head down to the split plane at +clamp_gap/2
function bolt_grip(h) =
    hw_ear_out(h) - (hw_cbore(h) ? hw_hdep(h) : 0) - clamp_gap/2;

// ...and the saddle ear below it is hw_eart + clamp_gap deep
function bolt_len_min(h) =
    (hw_style(h) == "insert")
    ? bolt_grip(h) + insert_flange_relief + max(1, hw_ilen(h) - 1.0)
    : bolt_grip(h) + hw_eart(h) + clamp_gap + hw_nutd(h) + 1.5;

function bolt_len_max(h) =
    (hw_style(h) == "insert")
    ? bolt_grip(h) + hw_ibore(h) - 0.3               // do not bottom out
    : 1e6;

clamp_bolt_len_min = bolt_len_min(HW_LOWER);
upper_bolt_len_min = bolt_len_min(HW_UPPER);
upper_bolt_len_max = bolt_len_max(HW_UPPER);
// (rev 5) In counterbore mode the length is measured from UNDER the
// sunk head: the shoulder left under it, then the gasket, then the
// carbon, then the washer and nyloc, plus a couple of threads showing.
// base_top_z is measured from the plate TOP face (z = 0), so it
// already carries the gasket - do not add it again.
plate_bolt_grip = base_top_z - plate_cbore_depth + top_plate_thickness;
plate_bolt_len_min =
      plate_cbore  ? plate_bolt_grip + plate_nut_stack + 1.5
    : plate_insert ? top_plate_thickness + gasket_thickness
                     + max(1, insert_len - 1.0)
    : base_thickness + gasket_thickness + top_plate_thickness + nut_depth + 1.5;
plate_bolt_len_max =
      plate_cbore  ? plate_bolt_grip + plate_nut_stack + 4.0  // don't run out too far
    : plate_insert ? top_plate_thickness + gasket_thickness + plate_bore_depth - 0.3
    : 1e6;

_upper_pick = pick_len(upper_bolt_len_min, upper_bolt_len_max);
_plate_pick = pick_len(plate_bolt_len_min, plate_bolt_len_max);

echo(str("--- hardware ---"));
echo(str("8x  ", hardware, " NYLON bolt, min length ", clamp_bolt_len_min,
         " mm -> use ", hardware, "x",
         pick_len(clamp_bolt_len_min, 1e6),
         "  (4 boom, 4 lower brace).  Hex head, heads stand proud on a ",
         "spotfaced washer face - they are NOT counterbored"));
echo(str("8x  ", hardware, " nylon nut, captive in the trap, + 8x nylon ",
         "washer under each head"));
echo(str("4x  ", upper_hardware, " cap screw ", upper_bolt_len_min, " - ",
         upper_bolt_len_max, " mm -> use ", upper_hardware, "x", _upper_pick,
         "  (upper brace clamp, threads into the inserts)"));
echo(str("4x  ", upper_hardware, " brass heat-set insert ", insert_od,
         " OD x ", insert_len, " mm  (upper clamp saddle ears)"));
echo(str("4x  M", plate_bolt_diameter, " plate screw ", plate_bolt_len_min,
         " - ", plate_bolt_len_max, " mm -> use M", plate_bolt_diameter, "x",
         _plate_pick,
         plate_cbore  ? "  SOCKET HEAD - dropped DOWN from ABOVE, head recessed"
       : plate_insert ? "  - fitted UP from UNDER the plate" : ""));
if (plate_cbore)
    echo(str("4x  M", plate_bolt_diameter, " washer + 4x M",
             plate_bolt_diameter, " nyloc nut, UNDER the carbon plate.  ",
             "NON-FERROUS ONLY - brass, titanium, aluminium or nylon.  ",
             "No steel and no zinc-plated hardware anywhere on this aircraft."));
if (plate_insert)
    echo(str("4x  M", plate_bolt_diameter, " brass heat-set insert ",
             insert_od, " OD x ", insert_len, " mm  (upper mount base)"));
warn(_upper_pick > 0,
     str("no standard screw fits the upper clamp - it needs ",
         upper_bolt_len_min, " to ", upper_bolt_len_max, " mm"));
warn(_plate_pick > 0,
     str("no standard screw fits the base-to-plate joint - it needs ",
         plate_bolt_len_min, " to ", plate_bolt_len_max, " mm"));
echo(str(nonmetallic_hardware
         ? "ALL FASTENERS BRASS / TITANIUM / NYLON - no steel, no zinc plating"
         : "Steel hardware selected - NOT suitable near the magnetometer"));


// =====================================================================
// PRINT NOTES
// ---------------------------------------------------------------------
// Material   PETG-CF, hardened nozzle, 0.4 mm.  Dry the filament.
// Profile    0.24 mm layers (0.20 mm for the caps), 5 perimeters,
//            40 % gyroid, 260 C / 80 C bed, 4 top / 4 bottom.
//            Slow the first layer and use a 5 mm brim on lower_main.
//
// upper_main       base flat on the bed, socket pointing up.
//                  No supports.  The gusset webs print as vertical
//                  walls, which is the strongest orientation for the
//                  bending load they carry.
//                  (rev 5) The base is now 95 mm across, so it is the
//                  widest thing in the set - check it fits the plate
//                  before slicing the whole tray.  The four plate-bolt
//                  counterbores open UPWARD and their floors bridge a
//                  1.5 mm ledge each side; that prints clean at 0.24 mm
//                  and needs no support, but do not turn on "detect
//                  bridging perimeters only" for this part or the
//                  shoulder under each head goes hollow.
// upper_cap        split face on the bed, groove opening upward.
//                  No supports.
// lower_main       boom split face on the bed, node pointing up.
//                  No supports while the brace socket elevation stays
//                  under 45 deg - the console warns if it does not.
// lower_boom_cap   split face on the bed.  No supports.
// lower_brace_cap  split face on the bed.  No supports.
// coupons          flat, 2 walls, 15 % infill, no brim.
//
// Layer lines in every piece run across the clamping bolts rather than
// along them, so bolt tension is carried in-plane, not by inter-layer
// adhesion.  Do not rescale or re-orient the caps.
//
// ---------------------------------------------------------------------
// FITTING THE BRACKET TO THE PLATE  (rev 5)
// ---------------------------------------------------------------------
// The four plate bolts drop DOWN through the base, through the carbon,
// and pick up a washer and a nyloc underneath.  Heads sit 0.5 mm below
// the boss faces on a 2.5 mm shoulder.
//
// ORDER MATTERS.  Fit and torque all four plate bolts BEFORE the 14 mm
// brace tube goes into the socket.  Once the tube is in it lies over
// the outboard pair and a hex key will not reach them.  The console
// checks this and warns if the tube crosses a bolt.
//
// The hole pattern is a TRAPEZOID and it is NOT symmetric front to
// back - the wide pair (77.27 mm) goes OUTBOARD, toward the boom, the
// narrow pair (63.87 mm) inboard toward the plate centre.  The bracket
// only fits one way round.  If it seems to want to go on backwards,
// stop: it does not, and forcing it will wallow out the holes.
//
// Do not skip the gasket.  PETG-CF bearing straight onto carbon weave
// under a bolt is how you start a delamination in the plate.
//
// ---------------------------------------------------------------------
// HEAT-SET INSERTS  (rev 3, upper mount only - 4 off in rev 5)
// ---------------------------------------------------------------------
// 4 in the saddle ears of upper_main, set from the SPLIT face.
// (rev 5) The base no longer takes inserts - the plate joint is a
// through-bolt now.  Set plate_fastening = "insert" to bring the other
// 4 back, in which case they go into the base bosses from the TOP face.
// Both bores are funnelled, so the insert self-centres and its melt
// flange finishes below the surface.  Nothing goes into upper_cap.
//
// Iron at 220-240 C for PETG-CF.  Press slowly and STOP when the
// funnel closes up - driving it deeper does not add grip, it just
// pushes a bead of melt out around the mouth.  Let each one freeze
// before the next.  Check squareness against the face by eye while it
// is still soft; a cocked insert will not pull the joint flat.
//
// Fit every insert BEFORE the first assembly - the base ones become
// unreachable once the bracket is on the plate.
//
// Screw lengths are a RANGE, not a minimum, and the console prints
// both ends of it.  These are blind bores: a screw that is too long
// bottoms out and the joint never clamps however hard you turn it.
// Do not "round up to be safe" here.
// =====================================================================
