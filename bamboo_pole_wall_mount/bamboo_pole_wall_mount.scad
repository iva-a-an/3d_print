// Wall mount for a bamboo pole, 8 to 12 mm, held at one end and sticking straight out from the wall.
// Two rigid parts, bracket ("mount") and clamp cap. Matching V grooves grip the pole and four M5 screws close them.
// The cap moves as a whole, so no plastic has to flex to fit another pole.
// Set "part" below, render (F6), then export the STL (F7). "mount" and "cap" are drawn the way up they print, no supports.
// All sizes in mm. Drawn as mounted: wall at y = 0, pole towards -y, z up.

part = "mount";       // [mount, cap, assembly]

/* [Pole] */
pole_d = 10;          // [8:0.5:12] only moves the cap in the "assembly" view, both parts fit 8 to 12
groove = 3.8;         // depth of each V groove

/* [Mount] */
grip = 84;            // [70:110] length of the pole in the clamp
plate_t = 14;         // [12:16] wall plate thickness
plate_left = 31;      // plate width is plate_left + plate_right (56). Needs at least 25 to span a brick joint
plate_right = 25;
plate_top = 63;
plate_bottom = 72;
wall_screw_d = 6;     // [5:0.1:7] hole for 5 mm wall screws
wall_x = [-19, 15];
wall_z = [54, -63];   // 117 apart, so a level mortar joint can run between the rows

/* [Clamp] */
cap_t = 20;           // [15:20] cap thickness at the screws
clamp_d = 5.5;        // hole for M5 screws
clamp_z = 13;         // screws above and below the pole

/* [Hidden] */
$fn = 96;
e = 0.01;
side = -plate_left;                  // the flat side that goes on the bed
face = -2;                           // clamping face of the mount
front = -(plate_t + 16 + grip);      // free end of the arm
half_h = 21;                         // half height of the arm and the cap

// Sweep under the arm, and a smaller one above it
run = 60;  drop = 31;
sweep_r = (run*run + drop*drop)/(2*drop);
low_y = -plate_t - run;
rise = 22;
top_r = (40*40 + rise*rise)/(2*rise);
top_c = -plate_t - 40;

// Side buttresses
brace_y = -plate_t - 28;
brace_z = 27;
slope_r = (25*25 + 28*28)/(2*25);
top_start = top_c + sqrt(top_r*top_r - (top_r - 6)*(top_r - 6));
top_dy = -plate_t - top_start;
top_slope_r = (19*19 + top_dy*top_dy)/(2*19);

function arc(c, r, a, b, n = 48) = [for (i = [0:n]) let (t = a + (b - a)*i/n) c + r*[cos(t), sin(t)]];
function ang(c, p) = atan2(p[1] - c[1], p[0] - c[0]);

module yz(x0, len) translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(len) children();   // draw in y,z
module xz(y0, len) translate([0, y0, 0]) rotate([90, 0, 0]) linear_extrude(len) children();    // draw in x,z, grows to -y

// 120 degree V with a round root, opening towards +x from a tip at x = 0
module vee(open) {
    r = 2.5;
    c = [r/sin(60), 0];
    polygon(concat([[open, open*tan(60)]], arc(c, r, 150, 210, 24), [[open, -open*tan(60)]]));
}

module plate() {
    outline = [[side + 5, -plate_bottom], [plate_right - 5, -plate_bottom], [plate_right, 5 - plate_bottom], [plate_right, plate_top - 5],
               [plate_right - 5, plate_top], [side + 5, plate_top], [side, plate_top - 5], [side, 5 - plate_bottom]];
    hull() {
        xz(0, plate_t - 1.5) polygon(outline);
        xz(0, plate_t) offset(delta = -1.5) polygon(outline);
    }
}

low_c = [low_y, -half_h - sweep_r];
up_c = [top_c, half_h + top_r];

module arm() yz(side, face - side) polygon(concat(
    [[-plate_t/2, half_h + rise]],
    arc(up_c, top_r, ang(up_c, [-plate_t, half_h + rise]), -90),
    arc([front + 6, half_h - 6], 6, 90, 180, 16),
    arc([front + 6, 6 - half_h], 6, 180, 270, 16),
    arc(low_c, sweep_r, 90, ang(low_c, [-plate_t, -half_h - drop])),
    [[-plate_t/2, -half_h - drop]]));

// Plan view (x,y) of what is left of a buttress: it leaves the arm smoothly and runs out into the plate
module slope(y0, dx, r) {
    c = [face + r, y0];
    polygon(concat([[face - 1, 0], [face - 1, y0]], arc(c, r, 180, ang(c, [face + dx, -plate_t])), [[face + dx, 0]]));
}

module lower_brace() intersection() {
    yz(face - 1, 40) polygon(concat([[-plate_t/2, -brace_z], [brace_y, -brace_z]],
        arc(low_c, sweep_r, acos((brace_y - low_y)/sweep_r), ang(low_c, [-plate_t, -half_h - drop])),
        [[-plate_t/2, -half_h - drop]]));
    translate([0, 0, -80]) linear_extrude(80) slope(brace_y, 25, slope_r);
}

module upper_brace() intersection() {
    yz(face - 1, 40) polygon(concat([[-plate_t/2, brace_z], [-plate_t/2, half_h + rise]],
        arc(up_c, top_r, ang(up_c, [-plate_t, half_h + rise]), ang(up_c, [top_start, brace_z]))));
    linear_extrude(80) slope(top_start, 19, top_slope_r);
}

// Material that fills an inside corner at [0,0], towards +,+
module inside_corner(r) difference() {
    translate([-e, -e]) square(r + e);
    translate([r, r]) circle(r);
}

module fillets() {
    // arm to plate, between the buttresses
    translate([face, -plate_t, -brace_z]) linear_extrude(2*brace_z) mirror([0, 1]) inside_corner(15);
    // buttresses to arm
    intersection() {
        xz(-plate_t + e, 60) translate([face, -brace_z]) inside_corner(6);
        translate([0, 0, -80]) linear_extrude(80) slope(brace_y, 25, slope_r);
    }
    intersection() {
        xz(-plate_t + e, 60) translate([face, brace_z]) mirror([0, 1]) inside_corner(6);
        linear_extrude(80) slope(top_start, 19, top_slope_r);
    }
}

// The groove stops 16 mm before the plate, with a rounded end. That end is the pole's stop.
module mount_groove() {
    end = front + grip;
    tip = face - groove;
    r = 1.5;
    n = 8;
    translate([tip, 0, 0]) {
        xz(end - r, grip + 5) vee(groove + 4);
        for (i = [0:n - 1]) hull() for (k = [i, i + 1]) {
            t = r*(1 - cos(90*k/n));                      // distance from the end
            in = r*(1 - sin(90*k/n));                     // how far the walls come in there
            xz(end - t, e) offset(delta = -in) vee(groove + 4);
        }
        hull() {                                          // eased mouth
            xz(front + 2, e) vee(groove + 4);
            xz(front + e, 2*e) offset(delta = 2) vee(groove + 4);
        }
    }
}

module mount() difference() {
    union() { plate(); arm(); lower_brace(); upper_brace(); fillets(); }
    mount_groove();
    for (y = [front + 11, -plate_t - 27], z = [-clamp_z, clamp_z])
        translate([side - 1, y, z]) rotate([0, 90, 0]) cylinder(d = clamp_d, h = 100);
    for (x = wall_x, z = wall_z) translate([x, 1, z]) rotate([90, 0, 0]) cylinder(d = wall_screw_d, h = plate_t + 2);
    // shallow gap behind the plate, so it can straddle a proud mortar joint
    translate([-100, -0.8, -31]) cube([200, 2, 30]);
}

// Drawn with its clamping face at x = 0 and centred on the grip
module cap() difference() {
    c = 2;
    hull() {
        translate([0, -grip/2, -half_h]) cube([cap_t - c, grip, 2*half_h]);
        translate([0, -grip/2 + c, -half_h + c]) cube([cap_t, grip - 2*c, 2*half_h - 2*c]);
    }
    translate([groove, 0, 0]) mirror([1, 0, 0]) {
        xz(grip/2 + 1, grip + 2) vee(groove + 4);
        for (s = [0, 1]) mirror([0, s, 0]) hull() {       // eased ends
            xz(-grip/2 + 2, e) vee(groove + 4);
            xz(-grip/2 + e, 2*e) offset(delta = 2) vee(groove + 4);
        }
    }
    // relief in the middle: the pole bears only next to the screws, so tightening doesn't bow the cap
    translate([groove + 0.6, 0, 0]) mirror([1, 0, 0]) xz((grip - 56)/2, grip - 56) vee(groove + 4.6);
    for (y = [-1, 1]*(grip/2 - 11), z = [-clamp_z, clamp_z])
        translate([-1, y, z]) rotate([0, 90, 0]) cylinder(d = clamp_d, h = cap_t + 2);
}

if (part == "mount") translate([0, 0, plate_left]) rotate([0, -90, 0]) mount();
if (part == "cap") translate([0, 0, cap_t]) rotate([0, 90, 0]) cap();
if (part == "assembly") {
    apart = pole_d/sin(60);
    color("#2f6b57") mount();
    color("#3d8a70") translate([face + apart - 2*groove, front + grip/2, 0]) cap();
    color("#d3ae63") translate([face - groove + apart/2, front + grip - 2, 0]) rotate([90, 0, 0]) cylinder(d = pole_d, h = 300);
}
