// Fingertip-size garden mister: one nozzle body on a 5.1 mm hose barb, two screw-on caps (drip/gentle spray,
// and mist), and three snap-in mounts (soil spike, pole mount, pot-rim clamp). No bought hardware, apart from cable ties for the pole mount.
// All parts: ASA, as modelled, no supports. All dimensions in mm.
//
//   part = "body", "drip_cap", "mist_cap", "spike", "pole_mount", "rim_clamp", "rim_screw" : one part, ready to print
//   part = "all_parts" : viewing only
// Print one body and one of each cap first, in 0.12 mm layers, and test them before a batch.

part = "all_parts"; // [all_parts, body, drip_cap, mist_cap, spike, pole_mount, rim_clamp, rim_screw]

/* [Nozzle body] */
shank_d   = 5.1;   // barb shank, as measured. Fits the hose well, so leave it
barb_d    = 6.3;   // barb mushroom, as measured. Same here
bore_d    = 2.4;   // water passage
seat_d    = 2.2;   // seat that the drip cap's pin closes

/* [Both caps] */
cap_gap   = 0.15;  // gap round the thread, each side (smaller = firmer, 0.10 to 0.20)
cap_d     = 14;

/* [Drip and gentle-spray cap] */
port_d    = 1.0;   // spray holes (bigger throws less far)
pin_slope = 0.1;   // slope of the pin (smaller = finer adjustment)

/* [Mist cap] */
mist_d     = 0.6;  // mist holes (smaller = finer, and blocks sooner)
mist_holes = 3;
groove     = 0.6;  // width of the swirl grooves
swirl_t    = 0.48; // depth of the swirl grooves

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
DRIP_T = 3.0;      // where the caps' threads end
MIST_T = 1.9;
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

// ---------- nozzle body: prints upside down on its flat outlet face, barb up. Both caps fit it ----------
module body() translate([0, 0, 27]) rotate([180, 0, 0]) {
    rs = shank_d/2; rt = seat_d/2;
    difference() {
        rotate_extrude() polygon([[0,0],[2.35,0],[barb_d/2,3.6],[barb_d/2,3.9],[rs,4.3],[rs,7.2],[rs+0.55,8.4],
            [4.9,10.6],[4.9,11.9],[4.2,12.6],[4.2,16.6],[6,16.6],[6,17.4],[4.65,18.75],[4.65,18.9],[5.3,19.55],[5.3,25.3],
            [4.6,26],[4.6,26.8],[4.4,27],[0,27]]);      // the plain rim at the end guides the cap on straight
        // two flats that the mount grips, so the body can't spin while the cap turns
        for (m = [0,1]) mirror([m,0,0]) rotate([90,0,0]) translate([0,0,-10]) linear_extrude(20)
            polygon([[3.6,16.6],[3.6,13.2],[4.9,11.9],[7,11.9],[7,16.6]]);
        // waterway, up to the seat that the drip cap's pin closes
        rotate_extrude() polygon([[0,-1],[bore_d/2,-1],[bore_d/2,20],[rt,20+bore_d/2-rt],[rt,26.5],[rt+0.5,27],[rt+0.5,28],[0,28]]);
        cut_outer_thread(5.3, 18.9, 26, 1.5, 0.6);
    }
}

// a drill of diameter d, entering at p towards the inside, along the outward direction v (both in x, z)
module drill(p, v, d, depth) translate([p[0],0,p[1]]) rotate([0, atan2(v[0], v[1]), 0]) translate([0,0,-depth]) cylinder(d = d, h = depth + 2, $fn = 32);

// ---------- drip and gentle-spray cap: roof down. A long tapered pin opens the seat slowly over two turns ----------
module drip_cap() translate([0,0,0.5]) {
    b = 4.7 + cap_gap; pr = seat_d/2;
    difference() {
        union() {
            difference() {
                translate([0,0,-0.5]) linear_extrude(11.6) difference() { circle(d = cap_d); spin(18) translate([cap_d/2+0.45,0]) circle(d = 1.8, $fn = 32); }
                rotate_extrude() polygon([[4.7,-0.5],[4.7,-1.5],[9,-1.5],[9,3.8]]);     // shoulder
                rotate_extrude() polygon([[0,1.3],[4.1,1.3],[b,b-2.8],[b,b+4.9],[b+1.35,11.1],[b+1.35,12],[0,12]]);
            }
            rotate_extrude() polygon([[0,1],[2.2,1],[2.2,1.3],[pr+pin_slope,2.2],[pr-4*pin_slope,7.2],[0.4,7.5],[0,7.5]]);
        }
        spin(6) drill([6.3,-0.25], [1,-1], port_d, 3.1);
        rotate(30) spin(6) drill([3.85,-0.8], [0.342,-0.94], port_d, 2.7);
        translate([0,0,DRIP_T]) thread_rod(b, 12 - DRIP_T, 1.5, 0.6, inner = true);
    }
}

// ---------- mist cap: roof down. Not adjustable: screw it down tight, so the body's flat top closes the swirl grooves ----------
module mist_cap() {
    b = 4.7 + cap_gap;
    difference() {
        intersection() {
            linear_extrude(10.4) difference() { circle(d = cap_d); spin(10) translate([cap_d/2+0.75,0]) circle(d = 2.6, $fn = 32); }
            cylinder(r1 = cap_d/2-0.5, r2 = cap_d/2-0.5+10.4, h = 10.4);
        }
        rotate_extrude() polygon([[0,1.32],[b-0.3,1.32],[b,1.62],[b,b+4.2],[b+1.35,10.4],[b+1.35,11],[0,11]]);
        spin(mist_holes) {
            translate([0,0,1.32-swirl_t]) linear_extrude(swirl_t+0.1) {
                translate([2.9,0]) circle(r = 0.9, $fn = 40);
                translate([0.9, 0.9-groove]) square([2, groove]);
            }
            translate([2.9,0,-1]) cylinder(d = mist_d, h = 3, $fn = 32);
            translate([2.9,0,-e]) cylinder(d1 = mist_d+0.8, d2 = mist_d, h = 0.4, $fn = 32);
        }
        translate([0,0,MIST_T]) thread_rod(b, 11 - MIST_T, 1.5, 0.6, inner = true);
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
if (part == "drip_cap") drip_cap();
if (part == "mist_cap") mist_cap();
if (part == "spike") spike();
if (part == "pole_mount") pole_mount();
if (part == "rim_clamp") rim_clamp();
if (part == "rim_screw") rim_screw();
if (part == "all_parts") {
    color("#e4dfd0") translate([-40,0,0]) body();
    color("#cf5f2e") { translate([-40,-25,0]) drip_cap(); translate([-40,-50,0]) rim_screw(); }
    color("#4f8fb3") translate([-60,-25,0]) mist_cap();
    color("#46604b") { spike(); translate([35,0,0]) pole_mount(); translate([70,0,0]) rim_clamp(); }
}
