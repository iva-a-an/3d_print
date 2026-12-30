// Fingertip-size garden mister: one nozzle body on a 5.1 mm hose barb, three fixed screw-on caps (gentle
// spray, finest spray, drip), and three snap-in mounts (soil spike, pole mount, pot-rim clamp). No bought hardware, apart from cable ties for the pole mount.
// All parts: ASA, as modelled, no supports. All dimensions in mm.
//
//   part = "body", "spray_cap", "fine_cap", "drip_cap", "spike", "pole_mount", "rim_clamp", "rim_screw" : one part, ready to print
//   part = "all_parts" : viewing only
// Print one body and one of each cap first, in 0.12 mm layers, and test them before a batch.

part = "all_parts"; // [all_parts, body, spray_cap, fine_cap, drip_cap, spike, pole_mount, rim_clamp, rim_screw]

/* [Nozzle body] */
shank_d   = 5.1;   // barb shank, as measured. Fits the hose well, so leave it
barb_d    = 6.3;   // barb mushroom, as measured. Same here
bore_d    = 2.4;   // water passage
seat_d    = 2.2;   // outlet in the flat top

/* [All caps] */
cap_gap   = 0.15;  // gap round the thread, each side (smaller = firmer, 0.10 to 0.20)
cap_d     = 14;

/* [Holes, printed small and then drilled by hand] */
spray_d   = 1.3;   // gentle spray cap: drill to 1.5
fine_d    = 0.8;   // finest spray cap: drill to 1.0

/* [Reach of the two spray caps] */
droop     = 45;    // how steeply the umbrella points down: 60 for about 5 cm, 45 for about 8 cm, 35 for about 11 cm

/* [Drip cap] */
maze_w    = 1.0;   // width of the maze (wider = more water). Don't drill it

/* [Snap fit, all mounts] */
grip      = 3.35;  // half the gap between the tine heads (smaller = harder snap, 3.1 to 3.5)

/* [Spike] */
spike_depth = 90;  // length in the soil
spike_rise  = 40;  // shoulder to the hose end
spike_width = 14;  // width at the soil line

/* [Pole mount] */
tie_w     = 5.4;   // groove for the cable ties

/* [Pot-rim clamp] */
rim_gap   = 18;    // thickest rim
rim_span  = 26;    // depth over the rim
rim_screw_len = 28;

/* [Hidden] */
$fn = 72;
e = 0.01;
thread_steps = 40; // smoothness of the threads

// ---------- helpers ----------
// 90 degree V thread, right-handed, pitch p and depth d: the cross-section, twisted up the axis.
// inner = true makes the tool that cuts a thread outward from a bore of radius r.
module thread_rod(r, h, p, d, inner = false) {
    n = thread_steps;
    linear_extrude(height = h, twist = -360 * h / p, slices = ceil(h / p * n))
        polygon([for (i = [0:n-1])
            let(g = min(d, max(0, d + (p - 2*d)/4 - abs(i/n - 0.5) * p)), q = r + (inner ? 1 : -1) * g)
            [q * cos(360*i/n), q * sin(360*i/n)]]);
}
module cut_outer_thread(r, z0, z1, p, d) translate([0, 0, z0]) difference() {
    cylinder(r = r + 2, h = z1 - z0);
    translate([0, 0, -e]) thread_rod(r, z1 - z0 + 2*e, p, d);
}
module round2d(r) offset(r) offset(-2*r) offset(r) children();
module spin(n) for (i = [0:n-1]) rotate(360 * i / n) children();
// Rectangle with its own corner radii: bottom left, bottom right, top right, top left
module rr(x0, y0, x1, y1, r) hull() {
    c = [[x0,y0,1,1],[x1,y0,-1,1],[x1,y1,-1,-1],[x0,y1,1,-1]];
    for (i = [0:3]) if (r[i] > 0) translate([c[i][0] + c[i][2]*r[i], c[i][1] + c[i][3]*r[i]]) circle(r[i]);
        else translate([min(c[i][0], c[i][0]+c[i][2]*e), min(c[i][1], c[i][1]+c[i][3]*e)]) square(e);
}

// ---------- nozzle body: prints upside down on its flat outlet face, barb up. All three caps fit it ----------
module body() translate([0, 0, 27]) rotate([180, 0, 0]) {
    rs = shank_d/2; rt = seat_d/2;
    difference() {
        rotate_extrude() polygon([[0,0],[2.35,0],[barb_d/2,3.6],[barb_d/2,3.9],[rs,4.3],[rs,7.2],[rs+0.55,8.4],
            [4.9,10.6],[4.9,11.9],[4.2,12.6],[4.2,16.6],[6,16.6],[6,17.4],[4.65,18.75],[4.65,18.9],[5.3,19.55],[5.3,25.3],
            [4.6,26],[4.6,26.8],[4.4,27],[0,27]]);      // the plain rim at the end guides the cap on straight
        // two flats that the mount grips, so the body can't spin while the cap turns
        for (m = [0,1]) mirror([m,0,0]) rotate([90,0,0]) translate([0,0,-10]) linear_extrude(20)
            polygon([[3.6,16.6],[3.6,13.2],[4.9,11.9],[7,11.9],[7,16.6]]);
        // waterway
        rotate_extrude() polygon([[0,-1],[bore_d/2,-1],[bore_d/2,20],[rt,20+bore_d/2-rt],[rt,26.5],[rt+0.5,27],[rt+0.5,28],[0,28]]);
        cut_outer_thread(5.3, 18.9, 26, 1.5, 0.6);
    }
}

// ---------- fixed caps: plate or roof down. Screw each one down tight until it stops ----------
// Everything the three caps share, for a cap whose roof is at height R: the room for the body, the raised ring
// that seals on the body's flat top, and one unbroken thread
module cap_inside(R) {
    b = 4.7 + cap_gap;
    difference() {
        rotate_extrude() polygon([[0,R],[b-0.3,R],[b,R+0.3],[b,R+2.88+b],[b+1.35,R+9.08],[b+1.35,R+10],[0,R+10]]);
        rotate_extrude() polygon([[2.2,R-0.3],[3.2,R-0.3],[3.2,R],[2.95,R+0.36],[2.45,R+0.36],[2.2,R]]);
    }
    translate([0,0,R+0.6]) thread_rod(b, 9.4, 1.5, 0.6, inner = true);
}
module grip_outline(n, d, r) difference() { circle(d = cap_d); spin(n) translate([r,0]) circle(d = d, $fn = 32); }

// A grip standing on four posts over a deep, curved umbrella. One hole shoots water at the umbrella, whose edge
// points down by the angle "droop". That slope sets how far the water lands, much more than the pressure does
module umbrella_cap(hole, n, d, r) {
    t = droop; er = 8.5; bx = 2.6 - 6*sin(10); bz = 1.207 + 6*cos(10);    // curve of radius 6 about (bx, bz)
    tr = bx + 6*sin(t); tz = bz - 6*cos(t); ez = tz + (er - tr)*tan(t); nz = ez - 1.3*tan(t); R = nz + 3.4;
    difference() {
        union() {
            difference() {
                translate([0,0,nz]) linear_extrude(R + 9.08 - nz) grip_outline(n, d, r);
                rotate_extrude() polygon([[6,nz-1],[12,nz-1],[12,ez+6.8],[6,ez+0.8]]);
                rotate_extrude() polygon([[0,nz-0.2],[4.5,nz-0.2],[4.5,nz],[1.4,nz+2.2],[0,nz+2.2]]);
            }
            translate([0,0,0.6]) linear_extrude(nz - 0.3) spin(4) polygon([[3.4,0],[4.8,1.2],[6,1.2],[7.8,0],[6,-1.2],[4.8,-1.2]]);
            rotate_extrude() polygon(concat([[0,0],[8.1,0],[8.5,0.4],[8.5,ez]],
                [for (i = [0:12]) let(q = t + (10-t)*i/12) [bx + 6*sin(q), bz - 6*cos(q)]], [[1.2,0.96],[0,0.96]]));
        }
        cap_inside(R);
        translate([0,0,R-1.7]) cylinder(d = hole, h = 2.2, $fn = 32);
    }
}
// Orange: gentle spray
module spray_cap() umbrella_cap(spray_d, 18, 1.8, 7.45);
// Blue: the same shape with a smaller hole, for finer drops and less than half the water
module fine_cap() umbrella_cap(fine_d, 10, 2.6, 7.75);

// Yellow: a long maze about 1 mm wide slows the water, so there is no small hole to block or to print wrong
module drip_cap() {
    R = 7.92;
    track = [[-0.9,0],[-4.3,0],[-4.3,-1.8],[-0.9,-1.8],[-0.9,-3.6],[3,-3.6],[3,-1.8],[0.9,-1.8],[0.9,0],[4.3,0],[4.3,1.8],[0.9,1.8],
        [0.9,3.6],[-3,3.6],[-3,1.8],[-0.9,1.8]];
    module maze() for (i = [0:len(track)-2]) hull() for (p = [track[i], track[i+1]]) translate(p) square(maze_w, center = true);
    module well(x, y, z0, z1) translate([x-maze_w/2, y-maze_w/2, z0]) cube([maze_w, maze_w, z1-z0]);
    difference() {
        intersection() {
            linear_extrude(R + 9.08) grip_outline(6, 5, 8.7);
            cylinder(r1 = cap_d/2-0.5, r2 = cap_d/2-0.5+20, h = 20);
        }
        cap_inside(R);
        translate([0,0,6]) linear_extrude(0.96) maze();
        translate([0,0,4.2]) linear_extrude(0.96) maze();
        well(-0.9, 0, 6.52, 8.02);
        well(-0.9, 1.8, 4.8, 6.2);
        well(-0.9, 0, 3.0, 4.4);
        translate([0,0,0.96]) cylinder(d = 6, h = 2.4);
        translate([-8,-1,2.4]) cube([16,2,0.96]);
    }
}

// ---------- mounts: drawn with the nozzle standing at the origin, then laid on their backs ----------
module on_back(back) translate([0,0,back]) rotate([-90,0,0]) children();
module along_x(x0, x1) translate([x0,0,0]) rotate([90,0,90]) linear_extrude(x1-x0) children(); // draws in y, z
// The springy tines, in the print's own axes. low = where they start
module tines(back, low) linear_extrude(back + 3.6) for (m=[0,1]) mirror([m,0])
    polygon([[5.2,low],[9,low],[9,0],[7.6,11],[7.6,15.65],[6.8,16.45],[2.8,16.45],[2.8,13.4],[5.2,13.4]]);
// Cuts shared by all the mounts: the sloped ribs, and the pocket for the nozzle's waist
module snap_cuts(back, low) on_back(back) {
    along_x(-9.5, 9.5) polygon([[-5,-4],[-3.6,-4],[4.6,low],[4.6,-30],[-5,-30]]);
    translate([0,0,10]) linear_extrude(10) polygon([[-3.75,-2.3],[-3.75,2.3],[-3.5,2.5],[-2.8,3.3],[2.8,3.3],[3.5,2.5],[3.75,2.3],
        [3.75,-2.3],[grip,-2.7],[grip+0.7,-3.85],[-grip-0.7,-3.85],[-grip,-2.7]]);
}

module spike() {
    back = 10.9; w = spike_width/2; r = spike_rise; b = r + spike_depth;
    module shaft() polygon([[-1.5,-b],[1.5,-b],[w-1,-b+45],[w,-r],[w,-r+12],[9,-8],[9,0],[5.3,0],[5.3,3],[3.1,0],[-3.1,0],[-5.3,3],[-5.3,0],
        [-9,0],[-9,-8],[-w,-r+12],[-w,-r],[-w+1,-b+45]]);
    difference() {
        union() {
            linear_extrude(7) { round2d(0.6) shaft(); round2d(1.2) { shaft(); rr(-15,-r,15,-r+8,[3,3,3,3]); } }
            tines(back, -28);
        }
        snap_cuts(back, -24);
        on_back(back) along_x(-20, 20) polygon([[3,-b-1],[back-2,-b-1],[back-2,-b],[back-6,-b+22],[3,-b+22]]); // thins the point
    }
}

// Takes poles of about 8 to 50 mm
module pole_mount() {
    back = 12.4;
    difference() {
        union() { linear_extrude(8.5) rr(-9,-34,9,0,[2,2,0,0]); tines(back, -28); }
        snap_cuts(back, -24);
        on_back(back) translate([0,0,-40]) linear_extrude(60) polygon([[-5.5,back+1],[0,back-4.5],[5.5,back+1]]);
        for (z=[-12.5,-26]) on_back(back) along_x(-20,20) translate([2.6, z-tie_w/2]) square([2.6, tie_w]);
    }
}

module rim_clamp() {
    back = 16.9; x0 = 17; g = rim_gap; n = rim_span; zs = -16 - n*0.62;
    difference() {
        union() {
            linear_extrude(13) {
                rr(-9,-16,g+26,0,[2,3,3,0]);
                rr(x0-8,-16-n,x0,-10,[2,2,0,0]);
                rr(x0+g,-16-n,x0+g+9,-10,[2,2,0,0]);
                polygon([[x0-1,-15],[x0+g+1,-15],[x0+g+1,-20],[x0+g,-20],[x0+g-4,-16],[x0+4,-16],[x0,-20],[x0-1,-20]]);
            }
            tines(back, -16);
        }
        snap_cuts(back, -15);
        on_back(back) translate([x0+g-1, 10.4, zs]) rotate([0,90,0]) { translate([0,0,-e]) cylinder(r = 3.4, h = 12); thread_rod(3.4, 11, 2, 0.8, inner = true); }
    }
}

// Knob down
module rim_screw() {
    L = rim_screw_len;
    intersection() {
        linear_extrude(5) difference() { circle(d = 16); spin(8) translate([8.8,0]) circle(d = 3.6); }
        cylinder(r1 = 7.4, r2 = 12.4, h = 5);
    }
    difference() {
        translate([0,0,4.9]) rotate_extrude() polygon([[0,0],[3.8,0],[3.8,L-0.9],[2.8,L+0.1],[0,L+0.1]]);
        cut_outer_thread(3.8, 5, 5+L+0.1, 2, 0.8);
    }
}

if (part == "body") body();
if (part == "spray_cap") spray_cap();
if (part == "fine_cap") fine_cap();
if (part == "drip_cap") drip_cap();
if (part == "spike") spike();
if (part == "pole_mount") pole_mount();
if (part == "rim_clamp") rim_clamp();
if (part == "rim_screw") rim_screw();
if (part == "all_parts") {
    color("#e4dfd0") translate([-40,0,0]) body();
    color("#cf5f2e") { translate([-40,-25,0]) spray_cap(); translate([-40,-50,0]) rim_screw(); }
    color("#4f8fb3") translate([-60,-25,0]) fine_cap();
    color("#e0b040") translate([-60,0,0]) drip_cap();
    color("#46604b") { spike(); translate([35,0,0]) pole_mount(); translate([70,0,0]) rim_clamp(); }
}
