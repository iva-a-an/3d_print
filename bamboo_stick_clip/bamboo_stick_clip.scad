// Small push-in wall clip for a bamboo stick, 8 to 12 mm, held level and parallel to the wall. Use at least two per stick.
// One piece, under 40 mm every way, one wall screw. Push the stick down from the top: the thin folded spring gives way,
// then pushes the stick forward under the lip. To take it out, push the stick towards the wall and lift.
// Set "part" below, render (F6), then export the STL (F7). "clip" is drawn lying on its side, the way it prints, no supports.
// All sizes in mm. Drawn as mounted: wall at y = 0, front towards -y, z up, stick along x, z = 0 under the stick.

part = "clip";        // [clip, assembly]

/* [Stick] */
stick_d = 10;         // [8:0.5:12] only for the "assembly" view, one clip fits 8 to 12

/* [Clip] */
wide = 27;            // [24:34] clip width
plate_t = 5;          // [4:6] wall plate thickness
pad_t = 9;            // [7:10] thickness under the screw
hook_t = 5;           // [4:7] hook thickness
overhang = 4;         // [3:0.1:4.2] how far the lip reaches over the stick
leaf_t = 1.4;         // [1.2:0.1:1.8] spring thickness
screw_d = 5.5;        // [4.5:0.1:6] wall screw hole

/* [Hidden] */
$fn = 64;
web = 7;              // solid web on one side, which ties the hook to the wall plate
spring_w = wide - web - 2;
front = -32;          // front wall of the pocket: 20 mm behind a 12 mm stick
out = front - hook_t;
lip = front + overhang;
roof = 12.6;
top = 15.8;
arm_top = -9.6;
low = arm_top - 4.4;
high = 25.7;
screw_x = 3;
screw_z = 20.6;

// Polygon with its own radius at each corner
function unit(v) = v/norm(v);
function corner(a, b, c, r) = r == 0 ? [b] :
    let (u = unit(a - b), v = unit(c - b), half = acos(u*v)/2, m = b + unit(u + v)*r/sin(half),
         p = b + u*r/tan(half), q = b + v*r/tan(half),
         s = atan2(p[1] - m[1], p[0] - m[0]), e = atan2(q[1] - m[1], q[0] - m[0]),
         d = e - s > 180 ? e - s - 360 : e - s < -180 ? e - s + 360 : e - s)
    [for (i = [0:12]) m + r*[cos(s + d*i/12), sin(s + d*i/12)]];
function xy(p) = [p[0], p[1]];
module rounded(p) { n = len(p); polygon([for (i = [0:n - 1]) each corner(xy(p[(i + n - 1) % n]), xy(p[i]), xy(p[(i + 1) % n]), p[i][2])]); }

module along_x(from, to) translate([from, 0, 0]) rotate([90, 0, 90]) linear_extrude(to - from) children();

// Side view: [y, z, corner radius]
module side_view() rounded([
    [0, low, 1], [0, high, 1], [-pad_t, high, 1.5], [-pad_t, 15.5, 1], [-plate_t, 13, 2], [-plate_t, arm_top, 2],
    [-24.8, arm_top, 1], [-24.8, 0, 0.8], [front, 0, 1.5], [front, roof, 1], [lip, roof, 0.35], [lip, roof + 1.4, 0.6],
    [lip - 2.6, top, 1.5], [out, top, 2], [out, low + 5, 3], [out + 5, low, 3]]);

// Middle line of the spring, from the plate, down, forward, and up behind the stick
spring_line = [[-4, 13.2, 0], [-7.8, 9.5, 0], [-7.8, -6.7, 3.25], [-20.5, -6.7, 3.25], [-22.7, 9.5, 3], [-18.3, 14.8, 0]];
module spring_view() {
    n = len(spring_line);
    pts = [xy(spring_line[0]), for (i = [1:n - 2]) each corner(xy(spring_line[i - 1]), xy(spring_line[i]), xy(spring_line[i + 1]), spring_line[i][2]), xy(spring_line[n - 1])];
    for (i = [0:len(pts) - 2]) hull() { translate(pts[i]) circle(d = leaf_t, $fn = 32); translate(pts[i + 1]) circle(d = leaf_t, $fn = 32); }
}

module web_view() rounded([[-26, arm_top - 1, 0], [-26, 0, 0], [-17, 0, 4], [-pad_t, 10, 4], [-pad_t, 17, 0], [-4, 17, 0], [-4, arm_top - 1, 0]]);

module clip() difference() {
    union() {
        along_x(-wide/2, wide/2) side_view();
        along_x(-wide/2, -wide/2 + spring_w) spring_view();
        along_x(wide/2 - web, wide/2) web_view();
        // 1.5 mm blend where the web meets the hook and the plate
        intersection() {
            for (i = [0:11]) let (t = i/8, r = 1.5 - sqrt(max(0, 2.25 - pow(1.5 - t - 0.0625, 2))))
                along_x(wide/2 - web - t - 0.125, wide/2 - web - t + 0.001) offset(delta = r) side_view();
            along_x(-wide, wide) web_view();
        }
    }
    translate([screw_x, 0, screw_z]) rotate([90, 0, 0]) cylinder(d = screw_d, h = 200, center = true);
}

if (part == "clip") translate([0, 0, wide/2]) rotate([0, -90, 0]) clip();
if (part == "assembly") {
    color("#2f6b57") clip();
    color("#c9a766") translate([0, front + stick_d/2, stick_d/2 + 24]) rotate([0, 90, 0]) cylinder(d = stick_d, h = 110, center = true);
}
