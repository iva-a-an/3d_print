// Adjustable garden mister: twist-cap nozzle on a 5.1 mm hose barb, a tilting clip, and three mounts
// (soil stake, pole mount, pot-rim clamp).
// All parts: ASA, as modelled, no supports. All dimensions in mm.
//
//   part = "body", "cap", "gland", "clip", "stake", "pole_mount", "rim_clamp", "rim_screw" : one part, ready to print
//   part = "all_parts" : viewing only
// Print body, cap and gland first and test them before the mounts.

part = "all_parts"; // [all_parts, body, cap, gland, clip, stake, pole_mount, rim_clamp, rim_screw]

/* [Hose] */
shank_d       = 5.1;   // barb shank, as measured
barb_d        = 6.3;   // barb mushroom, as measured
bore_d        = 2.6;   // water passage in the barb
hose_od       = 6.5;   // OUTSIDE diameter of the small hose (6.5 suits 6 to 7)

/* [Spray and seal] */
orifice_d     = 2.0;   // spray hole
ring_groove_d = 9.4;   // O-ring groove floor (bigger = tighter)
seal_bore_d   = 12.8;  // bore round the O-ring (smaller = tighter)

/* [Clip] */
grip_d        = 18.4;  // inside of the snap ring
mouth         = 15.6;  // opening the body snaps through (smaller = harder snap)
arm           = 3.2;

/* [Soil stake] */
stake_depth   = 115;   // length in the soil
stake_rise    = 60;    // pivot height above the foot bar
stake_width   = 18;
stake_thick   = 14;

/* [Pole mount] */
pole_reach    = 32;    // pivot to the pole
tie_w         = 5.4;   // slot for the cable ties

/* [Pot-rim clamp] */
rim_gap       = 22;    // thickest rim
rim_span      = 24;    // depth over the rim
rim_screw_len = 38;

/* [Hidden] */
$fn = 72;
pitch  = 2;            // all printed threads: 2 mm pitch, 0.8 mm deep, 90 deg V
depth  = 0.8;
bolt_d = 5.4;          // M5 pivot bolt
m3_d   = 2.5;          // M3 grub screws cut their own thread in this
s      = 11;           // room for the cap's stop groove
e      = 0.01;
thread_steps = 40;     // smoothness of the threads. More is slower: F6 takes a few minutes as it is

// ---------- helpers ----------
// Right-hand thread. The cross-section of a V groove, twisted up the axis.
// outer: a shaft of radius r with grooves cut into it. inner: a tool that cuts grooves outward from a bore of radius r.
function groove(t) = min(depth, max(0, depth + 0.1 - abs(t - 0.5) * pitch));  // 0.2 mm flats at crest and root
module thread_rod(r, h, inner = false) {
    n = thread_steps;
    linear_extrude(height = h, twist = -360 * h / pitch, slices = ceil(h / pitch * thread_steps))
        polygon([for (i = [0:n-1]) let(q = r + (inner ? 1 : -1) * groove(i / n)) [q * cos(360*i/n), q * sin(360*i/n)]]);
}
// Cuts grooves into a shaft of radius r between z0 and z1
module cut_outer_thread(r, z0, z1) translate([0, 0, z0]) difference() {
    cylinder(r = r + 2, h = z1 - z0);
    translate([0, 0, -e]) thread_rod(r, z1 - z0 + 2*e);
}
module round2d(r) offset(r) offset(-2*r) offset(r) children();
module spin(n) for (i = [0:n-1]) rotate(360 * i / n) children();
// Flat plate whose top edge is chamfered in 0.2 mm steps, one per printed layer
module plate(h, c) {
    linear_extrude(h - c) children();
    for (i = [1:round(c / 0.2)]) translate([0, 0, h - c + (i-1)*0.2 - e])
        linear_extrude(0.2 + e) offset(delta = -0.2 * i + 0.1) children();
}

// ---------- nozzle body: stands on the hose end ----------
module body() {
    g = ring_groove_d / 2;
    difference() {
        rotate_extrude() polygon([[0,0],[9.4,0],[10,0.6],[10,13],[9.2,13],[9.2,21],[10,21.8],[10,23],
            [6.8,23],[5.6,24.2],[5.6,30.4],[7.4,32.2],               // stop groove for the two grub screws
            [7.4,34.2],[8,34.8],[8,41],[7,42],[6.15,42],
            [6.15,37.2+s],[g,37.2+s],[g,39.9+s],[6.15,39.9+s+6.15-g], // O-ring groove
            [6.15,41.8+s],[5.65,42.3+s],[4,42.3+s],[4,46.5+s],[1.6,48.9+s],
            [0.6,48.9+s+1/tan(15)],[0,48.9+s+1/tan(15)]]);            // needle
        // hose pocket round the barb
        rotate_extrude() polygon([[2.3,-e],[barb_d/2,4],[shank_d/2,4],[shank_d/2,7],[shank_d/2+0.9,11],
            [7.05,11+6.15-shank_d/2],[7.05,-e]]);
        translate([0,0,-e]) intersection() { thread_rod(7.05, 11.5, inner = true); difference() { cylinder(r=9, h=11.5); translate([0,0,-1]) cylinder(r=7, h=14); } }
        cut_outer_thread(8, 34.3, 42.1);
        // waterway
        rotate_extrude() polygon([[0,-1],[bore_d/2,-1],[bore_d/2,33],[2.25,33+2.25-bore_d/2],[2.25,45.6+s],[0,47.85+s]]);
        // three off-centre ports swirl the water
        translate([0,0,43+s]) linear_extrude(2.2) spin(3) translate([0, 0.9]) square([6, 1.2]);
        translate([0,0,-1.5]) linear_extrude(13) spin(18) translate([10.5,0]) circle(d = 2);
    }
}

// ---------- spray cap: nose down ----------
module cap() {
    h = 40.24; r0 = orifice_d/2; r1 = seal_bore_d/2; w = 7.55;
    difference() {
        intersection() {
            linear_extrude(h) difference() { circle(d = 24); spin(16) translate([12.6,0]) circle(d = 3); }
            rotate_extrude() polygon([[0,0],[6.5,0],[12,6.5],[12,h-0.8],[11.2,h],[0,h]]);
        }
        rotate_extrude() polygon([[0,-1],[r0+0.5,-1],[r0+0.5,0],[r0,0.5],[r0,1.6],[r1,1.6+r1-r0],[r1,19.14],
            [w,19.14+w-r1],[w,h+1],[0,h+1]]);
        translate([0,0,19.14+w-r1]) thread_rod(w, h - 19.14 - w + r1 + 1, inner = true);
        // two M3 x 5 grub screws: their tips run in the body's groove and are meant to stop the cap coming off
        for (a = [0, 180]) rotate(a) translate([5, 0, h - 3]) rotate([0,90,0]) cylinder(d = m3_d, h = 10, $fn = 24);
    }
}

// ---------- hose gland: head down ----------
module gland() {
    r = hose_od/2 + 0.3;
    difference() {
        union() {
            intersection() {
                linear_extrude(6.5) difference() { circle(d = 20); spin(14) translate([10.6,0]) circle(d = 3); }
                cylinder(r1 = 9.4, r2 = 9.4 + 6.5, h = 6.5);
            }
            difference() {
                translate([0,0,6.4]) rotate_extrude() polygon([[0,0],[7.5,0],[7.5,8.7],[6.6,9.6],[0,9.6]]);
                cut_outer_thread(7.5, 6.5, 16.1);
            }
        }
        // the cone squeezes the hose behind the barb's mushroom
        rotate_extrude() polygon([[0,-e],[r+1.5,-e],[r,2.5],[r,16-(5.05-r)/tan(15)],[5.05,16+e],[0,16+e]]);
    }
}

// ---------- tilting clip: flat ----------
module clip() {
    yk = sqrt(grip_d*grip_d - mouth*mouth)/2;
    difference() {
        union() {
            linear_extrude(7.8) difference() {
                circle(d = grip_d + 2*arm);
                circle(d = grip_d);
                difference() {
                    polygon([[-mouth/2,0],[mouth/2,0],[mouth/2,yk],[mouth/2+6,18],[-mouth/2-6,18],[-mouth/2,yk]]);
                    translate([-20,-18]) square([40,20]);
                }
            }
            linear_extrude(12) difference() {
                hull() { translate([-9.7,-10]) square([19.4,3]); for (x=[-7.7,7.7]) translate([x,-27]) circle(r=2); }
                translate([-5.2,-29.5]) square([10.4,17.6]);
                circle(d = grip_d);
            }
        }
        translate([0,0,7.8]) cylinder(d = 25.4, h = 5);
        translate([-15,-23,6]) rotate([0,90,0]) cylinder(d = bolt_d, h = 30);
        translate([-9.7-e,-23,6]) rotate([0,90,0]) cylinder(d = 8.3/cos(30), h = 2.5, $fn = 6);
    }
}


// ---------- soil stake: lying on its back ----------
module stake() {
    w = stake_width/2; d = stake_depth; r = stake_rise; t = stake_thick;
    difference() {
        plate(t, 1.2) round2d(1.5) union() {
            polygon([[-2.5,-d],[2.5,-d],[w+1,-d+42],[w+8,0],[w+8,13],[w,24],[w,r-15],[5,r-11],[5,r+6],[-5,r+6],[-5,r-11],
                [-w,r-15],[-w,24],[-w-8,13],[-w-8,0],[-w-1,-d+42]]);
            translate([-31,4]) offset(4) square([62,5]);
        }
        // thins the point
        rotate([90,0,90]) translate([0,0,-10]) linear_extrude(20)
            polygon([[-d-1,t+1],[-d-1,5],[-d,5],[-d+30,t],[-d+30,t+1]]);
        for (x=[-27,27]) translate([x,6.5,-1]) cylinder(d = 4.6, h = t+2);
        translate([-15,r,t/2]) rotate([0,90,0]) cylinder(d = bolt_d, h = 30);
    }
}

// ---------- pole mount: lying on its back. The V takes poles of about 8 to 50 mm ----------
module pole_mount() {
    q = pole_reach;
    difference() {
        plate(14, 0.8) round2d(1.5)
            polygon([[-5,6],[-5,-11],[-9,-16],[-q,-16],[-q,-52],[-q+14,-52],[9,-26],[9,-15],[5,-11],[5,6]]);
        translate([0,0,7]) rotate([90,0,0]) translate([0,0,-10]) linear_extrude(80)
            polygon([[-q-1,-6],[-q+5,0],[-q-1,6]]);
        for (y=[-23,-44]) translate([-q+10.5-1.2, y-tie_w/2, -1]) cube([2.4,tie_w,16]);
        translate([-15,0,7]) rotate([0,90,0]) cylinder(d = bolt_d, h = 30);
    }
}

// ---------- pot-rim clamp: on its side, so the layers run round the hook ----------
module rim_clamp() {
    g = rim_gap; n = rim_span; zs = -24 - n*0.66;
    module rr(w, h, r) offset(r) square([w-2*r, h-2*r], center = true);
    difference() {
        union() {
            linear_extrude(10) translate([0,-5]) hull() { translate([-7,-11]) square([14,10]); for (x=[-5.5,5.5]) translate([x,9.5]) circle(r=1.5); }
            linear_extrude(20) difference() {
                translate([-g/2-6.5, -18-n/2]) rr(g+27, n+12, 4);
                translate([-g/2-6, -24-n/2-2.5]) hull() {
                    translate([-g/2, -(n+5)/2]) square([g, n]);
                    for (x=[-g/2+3, g/2-3]) translate([x, (n+5)/2-3]) circle(r = 3);
                }
            }
        }
        translate([-g-20-e, zs, 10]) rotate([0,90,0]) { cylinder(d = 11.1, h = 15); thread_rod(5.55, 15, inner = true); }
        translate([0,0,-1]) cylinder(d = bolt_d, h = 30);
    }
}

// ---------- thumbscrew for the rim clamp: knob down ----------
module rim_screw() {
    L = rim_screw_len;
    intersection() {
        linear_extrude(8) difference() { circle(d = 24); spin(8) translate([13,0]) circle(d = 5); }
        cylinder(r1 = 11.2, r2 = 19.2, h = 8);
    }
    difference() {
        translate([0,0,7.9]) rotate_extrude() polygon([[0,0],[6,0],[6,L-1.1],[4.8,L+0.1],[0,L+0.1]]);
        cut_outer_thread(6, 8, 8 + L + 0.1);
    }
}

if (part == "body") body();
if (part == "cap") cap();
if (part == "gland") gland();
if (part == "clip") clip();
if (part == "stake") stake();
if (part == "pole_mount") pole_mount();
if (part == "rim_clamp") rim_clamp();
if (part == "rim_screw") rim_screw();
if (part == "all_parts") {
    color("#46604b") { translate([-60,60,0]) stake(); translate([10,20,0]) clip(); translate([45,18,0]) gland();
        translate([40,110,0]) pole_mount(); translate([110,110,0]) rim_clamp(); }
    color("#e4dfd0") translate([10,60,0]) body();
    color("#cf5f2e") { translate([45,55,0]) cap(); translate([85,30,0]) rim_screw(); }
}
