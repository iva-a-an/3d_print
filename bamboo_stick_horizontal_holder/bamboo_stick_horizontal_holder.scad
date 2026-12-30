// Wall holder for a bamboo stick, 8 to 12 mm, held level and parallel to the wall. Use at least two per stick.
// Two rigid parts, bracket and clamp cap. Matching V grooves grip the stick and two M5 screws close them.
// Set "part" below, render (F6), then export the STL (F7). "bracket" and "cap" are drawn the way up they print, no supports.
// All sizes in mm. Drawn as mounted: wall at y = 0, front towards -y, z up, stick along x.

part = "bracket";     // [bracket, cap, assembly]

/* [Stick] */
stick_d = 10;         // [8:0.5:12] only moves the cap in the "assembly" view, both parts fit 8 to 12

/* [Bracket] */
gap = 23;             // [23:40] wall to the back of a 12 mm stick. Below 23 the nut slots cut into the plate
plate_w = 76;         // [72:90]
plate_h = 56;         // [45:76] reaches over the bricks above and below the mortar joint
plate_t = 8;          // [7:12]
screw_gap = 54;       // [52:64] between the two wall screws, both in one level joint
screw_d = 5.5;        // [4.5:0.1:6.5] hole for 5 mm wall screws

/* [Cap] */
back_t = 15;          // [15:18] thickness behind the V

/* [Hidden] */
$fn = 96;
e = 0.01;
wide = 32;            // width of the block and the cap
vee = 5;              // depth of each V
clamp_z = 11;         // M5 screws above and below the stick
clamp_d = 5.4;
top = 20;             // top of the block
seat = gap + 6 - 6/sin(45);     // bottom of the V, from the wall
front = seat + vee;
nut_front = front - 11.5;       // 11.5 mm of plastic in front of each nut
w2 = plate_w/2;
h2 = plate_h/2;

// Extrudes an xz outline from y = -from to y = -to
module out(from, to) translate([0, -from, 0]) rotate([90, 0, 0]) linear_extrude(to - from) children();

module plate_plan() hull() {
    for (s = [-1, 1]) {
        translate([s*(w2 - 14), h2 - 14]) circle(14);
        // lower corners slope at 45 degrees, since it prints standing on its bottom edge
        translate([s*(w2 - 6), -h2 + 10 + 6*tan(22.5)]) circle(6);
        translate([s*(w2 - 10) - (s > 0 ? e : 0), -h2]) square(e);
    }
}

module block_plan() hull() {
    for (s = [-1, 1]) {
        translate([s*(wide/2 - 5), top - 5]) circle(5);
        translate([s > 0 ? wide/2 - e : -wide/2, -h2]) square(e);
    }
}

module bracket() difference() {
    union() {
        out(0, plate_t - 1.5) plate_plan();
        hull() {
            out(plate_t - 1.5 - e, plate_t - 1.5) plate_plan();
            out(plate_t - e, plate_t) offset(delta = -1.5) plate_plan();
        }
        out(0, front - 1) block_plan();
        hull() {
            out(front - 1 - e, front - 1) block_plan();
            out(front - e, front) offset(delta = -1) block_plan();
        }
        // 4 mm blend where the block meets the plate
        intersection() {
            for (i = [0:15]) let (t = i/4, r = 4 - sqrt(16 - pow(4 - t - 0.125, 2)))
                out(plate_t + t - e, plate_t + t + 0.25) offset(r = r) block_plan();
            translate([-w2, -front, -h2]) cube([plate_w, front, plate_h]);
        }
    }
    // V groove for the stick
    rotate([90, 0, 90]) linear_extrude(100, center = true)
        polygon([[-seat, 0], [-front - 1, vee + 1], [-front - 1, -vee - 1]]);
    // wall screws
    for (s = [-1, 1]) translate([s*screw_gap/2, 0, 0]) rotate([90, 0, 0]) cylinder(d = screw_d, h = 200, center = true);
    // clamp screws, with nuts and washers that slide in from the side
    for (s = [-1, 1]) translate([0, 0, s*clamp_z]) {
        rotate([90, 0, 0]) cylinder(d = clamp_d, h = 200, center = true);
        translate([-5.3, -nut_front, -4.2]) cube([27.3, 6, 8.4]);
        translate([-5.3, -nut_front, -5.6]) cube([27.3, 1.6, 11.2]);
    }
}

module cap_plan() offset(5) square([wide - 10, 30], center = true);

// Bottom of the V at the origin, wall towards +y
module cap() difference() {
    union() {
        hull() {
            out(-vee, -vee + e) offset(delta = -0.6) cap_plan();
            out(-vee + 0.6, -vee + 0.6 + e) cap_plan();
        }
        out(-vee + 0.6, back_t - 2.5) cap_plan();
        for (a = [0:7.5:82.5]) hull() {
            out(back_t - 2.5 + 2.5*sin(a) - e, back_t - 2.5 + 2.5*sin(a)) offset(r = -2.5*(1 - cos(a))) cap_plan();
            out(back_t - 2.5 + 2.5*sin(a + 7.5) - e, back_t - 2.5 + 2.5*sin(a + 7.5)) offset(r = -2.5*(1 - cos(a + 7.5))) cap_plan();
        }
    }
    rotate([90, 0, 90]) linear_extrude(100, center = true)
        polygon([[0, 0], [vee + 1, vee + 1], [vee + 1, -vee - 1]]);
    for (s = [-1, 1]) translate([0, 0, s*clamp_z]) rotate([90, 0, 0]) {
        cylinder(d = clamp_d, h = 100, center = true);
        translate([0, 0, 10]) cylinder(d = 10.6, h = 50);                             // sunk head and washer
        translate([0, 0, -vee - e]) cylinder(d1 = clamp_d + 1.2, d2 = clamp_d, h = 0.6);
    }
}

if (part == "bracket") translate([0, 0, h2]) bracket();
if (part == "cap") translate([0, 0, wide/2]) rotate([0, 90, 0]) cap();
if (part == "assembly") {
    reach = stick_d/2/sin(45);
    color("#2f6b57") bracket();
    color("#3f8a70") translate([0, -seat - 2*reach, 0]) cap();
    color("#c9a766") translate([0, -seat - reach, 0]) rotate([0, 90, 0]) cylinder(d = stick_d, h = 160, center = true);
}
