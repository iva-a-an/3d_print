// Push-in wall clip for a bamboo stick, 8 to 12 mm, held level and parallel to the wall. Use at least two per stick.
// One piece, no clamp screws: push the stick down from the top. The spring behind it gives way, then pushes it under the lip.
// To take it out, push the stick towards the wall and lift.
// Set "part" below, render (F6), then export the STL (F7). "clip" and "fit_test" are drawn lying on their side, the way they print, no supports.
// All sizes in mm. Drawn as mounted: wall at y = 0, front towards -y, z up, stick along x, z = 0 under the stick.

part = "clip";        // [clip, fit_test, assembly]

/* [Stick] */
stick_d = 10;         // [8:0.5:12] only for the "assembly" view, one clip fits 8 to 12

/* [Clip] */
gap = 22;             // [22:40] wall to the back of a 12 mm stick
wide = 27;            // [25:36] clip width
plate_t = 7;          // [7:10] wall plate thickness
pad_t = 12;           // [10:14] thickness under the upper screw
seat = 21;            // [18:22] plastic under the lower screw's head
screw_d = 5.5;        // [4.5:0.1:6.5] hole for 5 mm wall screws

/* [Spring and lip] */
leaf_root = 2.8;      // [2.4:0.1:3.2] spring thickness at its foot
leaf_tip = 1.8;       // [1.6:0.1:2.2] spring thickness at its top
overhang = 5.2;       // [4.5:0.1:5.5] how far the lip reaches over the stick

/* [Hidden] */
$fn = 96;
web = 14;                     // solid side web that ties the hook to the wall plate
back_t = 4;                   // thinner plate behind the spring, so it can swing back
front = -gap - 12;            // front wall of the pocket
out = front - 10;
roof = 13;
lip = front + overhang;
foot_z = -36;
foot = front + 10.7;
nose = front + 6.8;
nose_z = 7.5;
crest = front + 12.7;
crest_z = 16.5;
floor_end = front + 6.4;
low = -58;
high = 40;
upper_z = 30;                 // wall screws, 77 apart, one above the other
lower_z = -47;
bay = wide/2 - web;

// Polygon with its own radius at each corner
function unit(v) = v/norm(v);
function corner(a, b, c, r) = r == 0 ? [b] :
    let (u = unit(a - b), v = unit(c - b), half = acos(u*v)/2, m = b + unit(u + v)*r/sin(half),
         p = b + u*r/tan(half), q = b + v*r/tan(half),
         s = atan2(p[1] - m[1], p[0] - m[0]), e = atan2(q[1] - m[1], q[0] - m[0]),
         d = e - s > 180 ? e - s - 360 : e - s < -180 ? e - s + 360 : e - s)
    [for (i = [0:12]) m + r*[cos(s + d*i/12), sin(s + d*i/12)]];
module rounded(pr) {
    n = len(pr);
    p = [for (i = pr) [i[0], i[1]]];
    polygon([for (i = [0:n - 1]) each corner(p[(i + n - 1) % n], p[i], p[(i + 1) % n], pr[i][2])]);
}

// Side view: [y, z, corner radius]
module side_view() rounded([
    [0, low, 1], [0, high, 1], [-pad_t, high, 3], [-pad_t, 24, 2], [-back_t, 19, 3], [-back_t, -4, 4], [-plate_t, -10, 4], [-plate_t, foot_z, 3],
    [foot + leaf_root, foot_z, 3], [nose + leaf_tip, nose_z, 4], [crest + leaf_tip + 0.5, crest_z, 0.8], [crest, crest_z, 0.5], [nose, nose_z, 5], [foot, foot_z, 1.6],
    [floor_end, foot_z, 1.6], [floor_end, 0, 0.5], [front, 0, 3], [front, roof, 3], [lip, roof, 0.6], [lip, roof + 2, 0.8], [lip - 7, roof + 9, 3], [out, roof + 9, 3],
    [out, low + 13, 5], [out + 13, low, 5]]);

module along_x(from, to) translate([from, 0, 0]) rotate([90, 0, 90]) linear_extrude(to - from) children();

module clip() difference() {
    union() {
        difference() {
            along_x(-wide/2, wide/2) side_view();
            // the spring stops 1.4 mm short of the web
            along_x(bay - 1.4, wide/2 + 1) polygon([[floor_end, foot_z + 1.6], [floor_end, high], [-pad_t, high], [-pad_t, 24],
                [-back_t, 19], [-back_t, -4], [-plate_t, -10], [-plate_t, foot_z + 1.6]]);
        }
        along_x(bay, wide/2) rounded([[floor_end - 2, foot_z - 1, 0], [floor_end - 2, 0, 0], [-15, 0, 3], [-pad_t - 1, 12, 3],
            [-pad_t, 24, 0], [-3, 24, 0], [-3, foot_z - 1, 0]]);
    }
    for (z = [upper_z, lower_z]) translate([0, 0, z]) rotate([90, 0, 0]) cylinder(d = screw_d, h = 200, center = true);
    // the lower screw and its driver go in through the foot of the hook
    translate([0, -seat, lower_z]) rotate([90, 0, 0]) cylinder(d = 12, h = 100);
    // 1 mm bevels on the outer edges
    for (s = [-1, 1]) {
        translate([s*wide/2, out, 0]) rotate(45) cube([sqrt(2), sqrt(2), 200], center = true);
        translate([s*wide/2, 0, roof + 9]) rotate([0, 45, 0]) translate([0, out - 1 + (lip - 7 - out + 2)/2, 0]) cube([sqrt(2), lip - 7 - out + 2, sqrt(2)], center = true);
        translate([s*wide/2, -pad_t/2, high]) rotate([0, 45, 0]) cube([sqrt(2), pad_t + 1, sqrt(2)], center = true);
        translate([s*wide/2, out + 6.5, low + 6.5]) rotate([45, 0, 0]) rotate([0, 0, 45]) cube([sqrt(2), sqrt(2), 30], center = true);
    }
}

// The spring, pocket and lip alone, at full size: a quick print to try the push and the fit
module fit_test() along_x(-wide/2, bay - 1.4) intersection() {
    side_view();
    translate([out - 1, -44]) square([-out - 11, 100]);
}

if (part == "clip") translate([30, 0, wide/2]) rotate([0, -90, 0]) clip();
if (part == "fit_test") translate([0, 0, wide/2]) rotate([0, -90, 0]) fit_test();
if (part == "assembly") {
    color("#2f6b57") clip();
    color("#c9a766") translate([0, front + stick_d/2, stick_d/2 + 45]) rotate([0, 90, 0]) cylinder(d = stick_d, h = 160, center = true);
}
