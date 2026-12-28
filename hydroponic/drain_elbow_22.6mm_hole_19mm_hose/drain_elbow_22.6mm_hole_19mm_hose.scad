// Quiet drain elbow: 22.6 mm hole in the end cap -> 19 mm hose, pointing straight down.
// Made like a toilet drain: a long-radius 90 deg sweep (smoother than 45+45) into a vertical
// drop, with an open air vent going straight up, so the hose can't siphon and gulp air.
// No glue: a nut inside the cap squeezes a soft gasket against the outside of the cap.
//
//   part = "elbow"  : ASA. Tilted 45 deg as modelled, needs supports (tree, build plate only).
//   part = "vent"   : ASA. Standing up as modelled, with a brim. Pushes into the socket on top of the elbow.
//   part = "nut"    : ASA. Flat on the bed. Goes INSIDE the cap.
//   part = "gasket" : TPU 95A. Flat on the bed. Goes OUTSIDE, between the cap and the collar.
//   part = "assembled" / "section" : viewing only.
// All dimensions in mm.

part = "assembled"; // [assembled, section, elbow, vent, nut, gasket]

/* [Cap] */
hole_d      = 22.6;  // hole in the cap
cap_wall    = 2.0;   // cap wall at the hole

/* [Through the cap] */
bore        = 16.8;  // water passage in the stub and the bend
thread_d    = 22.2;  // outside of the thread (goes through hole_d)
thread_e    = 0.5;   // thread depth = 2 x this
pitch       = 2.5;
nut_t       = 5;     // thin, so the pipe still covers all three ribs of the cap
nut_d       = 29;
nut_clear   = 0.25;  // radial thread clearance
gasket_t    = 1.5;
collar_d    = 34;
collar_t    = 4;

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
barb_bore   = 15.4;  // as wide as the hose barb allows
barb_len    = 8;
barbs       = 3;
neck        = 9;     // from the end of the bend to the hose stop

$fn = 96;
od     = bore + 2*wall;
stub_l = gasket_t + cap_wall + nut_t;
bx     = collar_t + 2;          // bend starts here
ax     = bx + bend_r;           // axis of the hose and vent
z_stop = -bend_r - neck;        // hose stops here
z_end  = z_stop - barbs*barb_len;

assert(thread_d < hole_d, "stub does not fit the hole");

// Round-crested thread: an off-centre circle extruded with a twist
module thread(len, grow = 0)
    linear_extrude(height = len, twist = -360*len/pitch, slices = ceil(len/pitch*36))
        translate([thread_e, 0]) circle(r = thread_d/2 - thread_e + grow);

module along_x() rotate([0, 90, 0]) children();

module bend(d) translate([bx, 0, -bend_r]) rotate([90, 0, 0]) rotate_extrude(angle = 90)
    translate([bend_r, 0]) circle(d = d);

module outside() {
    translate([-stub_l, 0, 0]) intersection() {
        along_x() thread(stub_l + 0.5);
        along_x() cylinder(d1 = thread_d - 2.2, d2 = thread_d + 2*stub_l, h = stub_l + 0.5); // lead-in
    }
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
    along_x() translate([0, 0, -stub_l - 0.01]) cylinder(d1 = bore + 1.6, d2 = bore, h = 1.6); // smooth entry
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

module nut() difference() {
    cylinder(d = nut_d, h = nut_t);
    translate([0, 0, -0.01]) thread(nut_t + 0.02, nut_clear);
    for (z = [0, 1]) translate([0, 0, z*nut_t]) mirror([0, 0, z]) translate([0, 0, -0.01])
        cylinder(d1 = thread_d + 2*nut_clear + 0.8, d2 = thread_d - 2*thread_e, h = 1);
    for (a = [0:45:359]) rotate(a) translate([nut_d/2 + 1.2, 0, -1]) cylinder(d = 5, h = nut_t + 2, $fn = 32); // finger grips
}

module gasket() difference() {
    cylinder(d = collar_d - 1, h = gasket_t);
    translate([0, 0, -1]) cylinder(d = thread_d + 0.2, h = gasket_t + 2);
}

module assembled() {
    color("SteelBlue") elbow();
    color("LightSteelBlue") translate([ax, 0, socket_z[0]]) vent();
    color("Orange") translate([-gasket_t, 0, 0]) along_x() gasket();
    color("Tomato") translate([-stub_l, 0, 0]) along_x() nut();
}

if (part == "elbow")  rotate([0, 45, 0]) elbow();
if (part == "vent")   vent();
if (part == "nut")    nut();
if (part == "gasket") gasket();
if (part == "assembled") assembled();
if (part == "section") difference() { assembled(); translate([-100, -200, -200]) cube([400, 200, 400]); }
