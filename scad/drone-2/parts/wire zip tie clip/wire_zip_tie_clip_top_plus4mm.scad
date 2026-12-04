// Wire organizer / zip-tie clip
// Dimensions in mm
// User dimensions: long leg 25, short leg 6.25 (was 5), wire gap 4, width 14 (was 8), zip slot 4.0 x 2.8 (was 2.8 x 2.6).
// Sized for Tool City #14012 light-duty tie (~0.08 in / 2.0 mm wide).

long_leg = 25;
short_leg = 6.25;  // 25% longer than 5 mm
wire_gap = 4.0;    // original wire gap
wall = 2.0;
top_height = 6.0;  // peak height of the top bridge
depth = 14.0;      // 75% wider than 8 mm

// Convex (domed) top: bridge edges sit this much lower than the center peak.
dome_sag = 1.5;

// Zip-tie pass-through on top bridge
zip_slot_w = 4.0;   // was 2.8; ~2 mm clearance for a 2.0 mm tie
zip_slot_h = 2.8;   // was 2.6 effective; generous for tie thickness
bridge_len = 7.0;

$fn=96;

bridge_w = wire_gap + 2*wall;
bridge_z = long_leg - wall;               // bottom of the top bridge
dome_r = (dome_sag*dome_sag + (bridge_w/2)*(bridge_w/2)) / (2*dome_sag);

module convex_bridge() {
    // Flat lower part plus a cylindrical dome on top (convex across the bridge width).
    union() {
        cube([bridge_w, depth, top_height - dome_sag]);
        intersection() {
            cube([bridge_w, depth, top_height]);
            translate([bridge_w/2, -0.1, top_height - dome_r])
                rotate([-90,0,0])
                    cylinder(r=dome_r, h=depth+0.2);
        }
    }
}

module clip_profile() {
    // Side view: long vertical leg, top bridge, short retaining leg.
    union() {
        cube([wall, depth, long_leg]);
        translate([0,0,bridge_z])
            convex_bridge();
        translate([wire_gap+wall,0,long_leg-short_leg])
            cube([wall, depth, short_leg]);
    }
}

module organizer() {
    difference() {
        clip_profile();
        // Slot through the top bridge, oriented so the zip tie passes across the clip.
        translate([wall + (wire_gap-zip_slot_w)/2, -0.1, bridge_z + (top_height-zip_slot_h)/2])
            cube([zip_slot_w, depth+0.2, zip_slot_h]);
    }
}

organizer();
