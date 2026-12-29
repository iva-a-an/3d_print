// Fingertip-size garden mister: a two-part nozzle on a 5.1 mm hose barb, and three snap-in mounts
// (soil spike, pole mount, pot-rim clamp). No bought hardware, apart from cable ties for the pole mount.
// All parts: ASA, as modelled, no supports. All dimensions in mm.
//
//   part = "body", "cap", "spike", "pole_mount", "rim_clamp", "rim_screw" : one part, ready to print
//   part = "all_parts" : viewing only
// Print one body, cap and spike first, and test them before a batch.

part = "all_parts"; // [all_parts, body, cap, spike, pole_mount, rim_clamp, rim_screw]

/* [Nozzle] */
shank_d   = 5.1;   // barb shank, as measured
barb_d    = 6.3;   // barb mushroom, as measured
bore_d    = 2.4;   // water passage
outlet_d  = 1.6;   // outlet hole (smaller uses less water, but blocks more easily)
cap_d     = 13.6;
posts     = 6;     // posts between the spray windows
post_w    = 1.6;
squeeze   = 0.15;  // how hard the cap's two friction pads press on the body's thread (0 = loose, 0.3 = very stiff)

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

// ---------- nozzle body: prints upside down on its outlet face, barb up ----------
module body() translate([0, 0, 23.95]) rotate([180, 0, 0]) {
    rs = shank_d/2; ro = outlet_d/2;
    difference() {
        rotate_extrude() polygon([[0,0],[2.35,0],[barb_d/2,3.6],[barb_d/2,3.9],[rs,4.3],[rs,7.2],[rs+0.55,8.4],
            [4.9,10.6],[4.9,11.9],[4.2,12.6],[4.2,16.6],[6,16.6],[6,17.4],[4.6,18.8],[4.6,19],[5.15,19.55],[5.15,23.3],[4.5,23.95],[0,23.95]]);
        // two flats that the mount grips, so the body can't spin while the cap turns
        for (m = [0,1]) mirror([m,0,0]) rotate([90,0,0]) translate([0,0,-10]) linear_extrude(20)
            polygon([[3.6,16.6],[3.6,13.2],[4.9,11.9],[7,11.9],[7,16.6]]);
        // the bevel round the outlet is the seat that the cap's cone shuts on
        rotate_extrude() polygon([[0,-1],[bore_d/2,-1],[bore_d/2,21],[ro,21+bore_d/2-ro],[ro,23.35],[ro+0.6,23.95],[ro+0.6,25],[0,25]]);
        cut_outer_thread(5.15, 19, 24, 1.5, 0.55);
    }
}

// ---------- spray cap: roof down ----------
module cap() {
    half = 180/posts; li = half - asin(post_w/6.8); lo = half - asin(post_w/18);
    module win() polygon([[3.4*cos(li),-3.4*sin(li)],[9*cos(lo),-9*sin(lo)],[9*cos(lo),9*sin(lo)],[3.4*cos(li),3.4*sin(li)]]);
    difference() {
        union() {
            difference() {
                intersection() {
                    linear_extrude(10.8) difference() { circle(d = cap_d); spin(18) translate([cap_d/2+0.45,0]) circle(d = 1.8, $fn = 32); }
                    cylinder(r1 = cap_d/2-0.6, r2 = cap_d/2-0.6+10.8, h = 10.8);
                }
                rotate_extrude() polygon([[0,1.4],[4.85,1.4],[4.85,9.45],[6.2,10.8],[6.2,11],[0,11]]);
                // windows. Their tops step in, so the ring above prints without support
                translate([0,0,1.4])  linear_extrude(2.2) spin(posts) win();
                translate([0,0,3.45]) linear_extrude(0.5) spin(posts) offset(delta = -0.4) win();
                translate([0,0,3.8])  linear_extrude(0.5) spin(posts) offset(delta = -0.8) win();
            }
            // the cone shuts the outlet, and its lip spreads the water into a fan
            rotate_extrude() polygon([[0,1],[6,1],[6,1.6],[4.2,2.6],[4.2,3.22],[1.9,4.55],[0.5,5.95],[0,5.95]]);
            // fins tie the posts to the cone
            spin(posts) rotate(half) rotate([90,0,0]) translate([0,0,-post_w/2]) linear_extrude(post_w)
                polygon([[3,1.2],[5.6,1.2],[5.6,4.7],[4.8,4.7],[4,3.3],[3,3.3]]);
        }
        translate([0,0,4.7]) thread_rod(4.85, 7, 1.5, 0.55, inner = true);
        cap_reliefs();
    }
    // two friction pads rub on the body's thread, so the cap turns stiffly and stays where it is set
    if (squeeze > 0) for (a = [10, 190]) rotate(a) rotate([90,0,0]) translate([0,0,-1.5]) linear_extrude(3)
        polygon([[5.15-squeeze,7.6],[5.9,7.2],[5.9,10.1],[5.65,10.1],[5.15-squeeze,9.3]]);
}
// Clearance beside the pads, so that the cap's ring can bend instead of jamming
module cap_reliefs() for (a = [100, 280]) rotate(a) translate([0,0,6.6]) linear_extrude(5)
    intersection() { circle(d = 11.2); translate([3,-4]) square([4,8]); }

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
if (part == "cap") cap();
if (part == "spike") spike();
if (part == "pole_mount") pole_mount();
if (part == "rim_clamp") rim_clamp();
if (part == "rim_screw") rim_screw();
if (part == "all_parts") {
    color("#e4dfd0") translate([-40,0,0]) body();
    color("#cf5f2e") { translate([-40,-25,0]) cap(); translate([-40,-50,0]) rim_screw(); }
    color("#46604b") { spike(); translate([35,0,0]) pole_mount(); translate([70,0,0]) rim_clamp(); }
}
