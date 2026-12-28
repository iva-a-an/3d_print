// Quiet drain elbow: 22.6 mm hole in the end cap -> 19 mm hose, pointing straight down.
// Made like a toilet drain: a long-radius 90 deg sweep (smoother than 45+45) into a vertical
// drop, with an open air vent going straight up, so the hose can't siphon and gulp air.
// No nut and no glue: the end pushes straight into the rubber grommet in the cap, like a factory elbow,
// but it is slightly oversized along its whole length instead of sealing on a single barb.
//
//   part = "elbow"        : ASA. Tilted as modelled (grommet end up), needs supports (tree, build plate only).
//   part = "vent"         : ASA. Standing up as modelled, with a brim. Pushes into the socket on top of the elbow.
//   part = "grommet_test" : ASA. Just the grommet end, to check the fit before the long elbow print.
//   part = "assembled" / "section" : viewing only.
// All dimensions in mm.

part = "assembled"; // [assembled, section, elbow, vent, grommet_test]

/* [Grommet end] */
seal_d      = 20.0;  // the smooth part inside the grommet (bigger = tighter). The shop fitting is 18.8 and a bit loose
seal_l      = 13;    // length of the smooth part, from the collar
lip_d       = 20.6;  // squeezes the rubber to 1 mm on the way in; low lip behind the grommet that stops the elbow sliding out
tip_d       = 18.2;  // start of the lead-in
lead_l      = 5;     // length of the lead-in
bore        = 16.4;  // water passage in the grommet end and the bend
collar_d    = 34;    // stops against the outside of the grommet
collar_t    = 4;

/* [Cap] */
hole_d      = 22.6;  // hole in the cap, viewing only
cap_wall    = 2.0;
grommet_wall = 2.0;  // rubber thickness inside the hole, relaxed (squeezes to about 1 mm)
brim_t      = 2.5;   // grommet flange outside the cap

/* [Bend] */
bend_r      = 26;    // centreline radius, about 1.5 x bore ("long sweep")
wall        = 2.4;

/* [Vent] */
vent_bore   = 7;
vent_od     = 10;    // tube
socket_od   = 15;
socket_z    = [2, 14]; // the tube sits in the elbow between these heights
taper       = 0.3;   // the tube end and socket narrow by this much, so it wedges tight
vent_fit    = 0.1;   // added to the socket (0 tighter ... 0.2 looser)
vent_top    = 45;    // top of the vent above the hole centre (must be above the water in the pipe)

/* [Hose] */
hose_id     = 19;
barb_root   = 18.6;
barb_peak   = 20.4;
barb_bore   = 15.6;  // as wide as the hose barb allows (the shop fitting is 15.55)
barb_len    = 8;
barbs       = 3;
neck        = 9;     // from the end of the bend to the hose stop

$fn = 96;
od     = bore + 2*wall;
lip_l  = 3;                     // slope from the smooth part up to the lip
stub_l = seal_l + lip_l + 0.6 + lead_l;
print_tilt = 52;                // the grommet end stands steeper than 45 deg, so supports stay off the seal
bx     = collar_t + 2;          // bend starts here
ax     = bx + bend_r;           // axis of the hose and vent
z_stop = -bend_r - neck;        // hose stops here
z_end  = z_stop - barbs*barb_len;

assert((hole_d - lip_d)/2 >= 0.99, "lip too big for the grommet");
assert(tip_d < hole_d - 2*grommet_wall, "tip will not start in the grommet");

module along_x() rotate([0, 90, 0]) children();

module bend(d) translate([bx, 0, -bend_r]) rotate([90, 0, 0]) rotate_extrude(angle = 90)
    translate([bend_r, 0]) circle(d = d);

// Smooth, slightly oversized end. x = 0 is the face of the collar
module grommet_end() rotate([0, -90, 0]) rotate_extrude() polygon([
    [0, -0.5], [seal_d/2, -0.5], [seal_d/2, seal_l],
    [lip_d/2, seal_l + lip_l], [lip_d/2, seal_l + lip_l + 0.6],
    [tip_d/2, stub_l], [0, stub_l]]);

module outside() {
    grommet_end();
    along_x() cylinder(d = collar_d, h = collar_t);
    along_x() translate([0, 0, collar_t - 0.01]) cylinder(d1 = od + 6, d2 = od, h = 3);
    along_x() cylinder(d = od, h = bx + 0.01);
    bend(od);
    translate([ax, 0, 0]) {
        // neck + barbs
        translate([0, 0, z_stop]) cylinder(d = od + 1.6, h = 2.5);
        translate([0, 0, z_stop + 2.49]) cylinder(d1 = od + 1.6, d2 = od, h = 1.5);
        translate([0, 0, z_stop]) cylinder(d = od + 0.2, h = neck + 0.3);
        translate([0, 0, z_end]) cylinder(d = barb_root, h = barbs*barb_len + 0.01);
        for (i = [0:barbs-1]) translate([0, 0, z_end + i*barb_len]) {
            cylinder(d1 = barb_root - 0.6, d2 = barb_peak, h = barb_len - 2);
            translate([0, 0, barb_len - 2.01]) cylinder(d1 = barb_peak, d2 = barb_root, h = 1);
        }
        // vent, with a long cone blending it into the bend
        translate([0, 0, -12]) cylinder(d = socket_od, h = socket_z[1] + 12);
        translate([0, 0, -bend_r - 0.5]) cylinder(d1 = od - 0.4, d2 = socket_od, h = bend_r + 6);
    }
}

module inside() {
    along_x() translate([0, 0, -stub_l - 1]) cylinder(d = bore, h = stub_l + bx + 1.01);
    along_x() translate([0, 0, -stub_l - 0.01]) cylinder(d1 = bore + 0.5, d2 = bore, h = 0.5); // smooth entry
    bend(bore);
    translate([ax, 0, 0]) {
        translate([0, 0, z_stop + 1]) cylinder(d1 = barb_bore, d2 = bore - 0.1, h = neck - 1 + 0.3);
        translate([0, 0, z_end - 1]) cylinder(d = barb_bore, h = z_stop - z_end + 2.01);
        translate([0, 0, z_end - 0.01]) cylinder(d1 = barb_bore + 1.2, d2 = barb_bore, h = 1.2);
        translate([0, 0, -13.3]) cylinder(d = vent_bore, h = 20);
        translate([0, 0, socket_z[0]]) cylinder(d1 = vent_od + vent_fit - taper, d2 = vent_od + vent_fit, h = socket_z[1] - socket_z[0] + 0.01);
    }
}

module elbow() difference() { outside(); inside(); }

module vent() difference() {
    union() {
        cylinder(d1 = vent_od - taper, d2 = vent_od, h = socket_z[1] - socket_z[0]);
        translate([0, 0, socket_z[1] - socket_z[0] - 0.01]) cylinder(d = vent_od, h = vent_top - socket_z[1] + 0.01);
    }
    translate([0, 0, -1]) cylinder(d = vent_bore, h = vent_top + 2);
}

// The grommet end and collar on their own, printed collar down
module grommet_test() translate([0, 0, collar_t]) difference() {
    union() {
        rotate([0, 90, 0]) grommet_end();
        translate([0, 0, -collar_t]) cylinder(d = collar_d, h = collar_t);
    }
    translate([0, 0, -collar_t - 1]) cylinder(d = bore, h = stub_l + collar_t + 2);
}

// Simple picture of the grommet, viewing only
module grommet() rotate([0, -90, 0]) difference() {
    union() {
        cylinder(d = 30, h = brim_t);
        cylinder(d = hole_d, h = brim_t + 9);
    }
    translate([0, 0, -1]) cylinder(d = seal_d, h = 20);
}

module assembled() {
    color("SteelBlue") elbow();
    color("LightSteelBlue") translate([ax, 0, socket_z[0]]) vent();
    color("DimGray") grommet();
}

if (part == "elbow")  rotate([0, print_tilt, 0]) elbow();
if (part == "vent")   vent();
if (part == "grommet_test") grommet_test();
if (part == "assembled") assembled();
if (part == "section") difference() { assembled(); translate([-100, -200, -200]) cube([400, 200, 400]); }
