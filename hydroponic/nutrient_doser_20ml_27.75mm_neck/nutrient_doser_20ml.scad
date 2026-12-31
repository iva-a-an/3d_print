// Flip-over 20 ml nutrient dosers, A and B, for rigid 1 L bottles. The neck is 24.8 mm between the threads and 27.75 mm across them.
// With the pull cap pushed in, flip the bottle and the chamber fills. Pull the cap and it is meant
// to shut the bottle first, then pour one dose. Not printed or tested yet: try it with plain water first.
//
//   part = "test_ring" : PETG. Thread test, print this first and try it on both bottles.
//   part = "doser"     : PETG. Chamber with its screw ring already round it. Set letter to A or B. No supports.
//   part = "pull_cap"  : PETG. Print two, both together, 0.16 mm layers, 5 mm brim, no supports.
//   part = "washer"    : TPU. Print two.
//   part = "assembled" / "section" : viewing only. pull = 0 is filling, pull = stroke is pouring.
// Buy: two O-rings per doser, 8 mm inside and 2 mm thick, EPDM or nitrile, and food-grade silicone grease.
// All dimensions in mm.

part   = "assembled"; // [assembled, section, test_ring, doser, pull_cap, washer]
letter = "A";         // [A, B]
pull   = 0;           // [0:0.5:15.5]

/* [Dose] */
dose_ml     = 20;     // [15:0.5:25] change it by the difference if the weighed doses are off

/* [Bottle neck] */
neck_thread_d = 27.75; // across the outside of the threads
neck_core_d   = 24.8;  // between the threads
thread_pitch  = 4.2;  // crest to crest. Change by 0.1 if the ring jams after one turn
thread_gap    = 0.8;  // looseness. Raise by 0.2 if the ring is too tight
thread_depth  = 1.1;
thread_root   = 1.6;  // flat at the bottom of the thread groove
thread_l      = 12.5;

/* [Screw ring] */
grip_d      = 35;
ring_h      = 21;
lip_r       = 10;     // the lip that pulls the chamber's foot down
neck_room   = 16.1;   // depth of the room for the bottle neck

/* [Seals and pull] */
bore_d      = 12;     // seal bores, both ends of the chamber
groove_d    = 8.4;    // floor of the O-ring grooves
stroke      = 15.5;   // shuts the bottle about 1.5 mm before the spout opens
slide_gap   = 0.3;    // gap between the pull cap and the spout

/* [Washer] */
washer_t    = 1.6;

/* [Hidden] */
$fn = 144;
eps = 0.01;

// ---- Sizes that follow from the ones above ----
foot_r    = neck_core_d/2 + 0.25;            // covers the bottle's rim, clear of the ring round it
waist_r   = 8.6;
flare_z   = 22;
bore_r    = bore_d/2;
inner_r   = 15.5;
outer_r   = 17.3;
neck_r    = 8;                                  // outside of the spout
cone_low  = flare_z + bore_r - waist_r + 2.55;  // 45 degree ends, so nothing stays behind
floor_top = cone_low + inner_r - bore_r;
// The room between the two seals, less the stem, is the dose. 8880 mm3 is all of it but the straight part,
// and leaves 0.3 ml extra for the film that stays behind. It holds for the standard bore and stem only.
straight  = (dose_ml*1000 - 8880) / 716.3;
ceiling   = floor_top + straight;
neck_z    = ceiling + outer_r - neck_r + 0.75;
spout_z   = neck_z + 22.5;

thread_r  = (neck_thread_d + thread_gap)/2 - thread_depth;  // crest of the ring's thread

// Pull cap, with heights from the spout's rim when it is pushed in
stem_r    = 3.5;
land_r    = bore_r - 0.3;
in_r      = neck_r + slide_gap;
groove_r  = in_r + 1.6;
cap_r     = 11.6;
skirt     = -22;
top_seal  = -9.5;
low_seal  = -5 - spout_z;
run_low   = -4.6 - stroke;

// ---- Helpers ----
function unit(v) = v / norm(v);
// Points of an arc of radius r that rounds the corner b between a and c
function rounded(a, b, c, r, n = 12) =
    let (u = unit(a - b), w = unit(c - b),
         half = acos(u*w)/2,
         mid = b + unit(u + w) * r/sin(half),
         p = b + u*r/tan(half), q = b + w*r/tan(half),
         a0 = atan2(p[1]-mid[1], p[0]-mid[0]),
         a1 = atan2(q[1]-mid[1], q[0]-mid[0]),
         d = ((a1 - a0 + 540) % 360) - 180)
    [for (i = [0:n]) mid + r*[cos(a0 + d*i/n), sin(a0 + d*i/n)]];

// Right-hand 45 degree thread groove, to cut out of a bore of radius thread_r.
// z0 is the height of the groove at angle 0, and it stops where its middle reaches top.
module thread_cut(z0, top) {
    n  = 72;
    i0 = -ceil((z0 + thread_root)/thread_pitch * n) - n;
    i1 = round((top - z0)/thread_pitch * n);
    ri = thread_r - 0.1;
    ro = thread_r + thread_depth;
    hi = thread_root/2 + thread_depth + 0.1;
    ho = thread_root/2;
    k  = i1 - i0 + 1;
    pts = [for (i = [i0:i1]) let (a = i*360/n, z = z0 + i*thread_pitch/n)
        each [[ri*cos(a), ri*sin(a), z - hi], [ro*cos(a), ro*sin(a), z - ho],
              [ro*cos(a), ro*sin(a), z + ho], [ri*cos(a), ri*sin(a), z + hi]]];
    sides = [for (i = [0:k-2], j = [0:3]) let (m = (j+1)%4)
        each [[4*i+j, 4*(i+1)+j, 4*(i+1)+m], [4*i+j, 4*(i+1)+m, 4*i+m]]];
    polyhedron(pts, concat([[0,1,2],[0,2,3]], sides, [[4*k-4,4*k-2,4*k-3],[4*k-4,4*k-1,4*k-2]]), convexity = 10);
}

module fluted(d, count, r_flute) {
    difference() {
        circle(d = d);
        for (i = [0:count-1]) rotate(i*360/count) translate([r_flute, 0]) circle(d = 3, $fn = 48);
    }
}

// ---- Parts, each with its lower end on z = 0 ----
module test_ring() {
    difference() {
        linear_extrude(10) fluted(35, 20, 18.2);
        translate([0, 0, -1]) cylinder(r = thread_r, h = 12);
        translate([0, 0, -eps]) cylinder(r1 = thread_r + 1 + eps, r2 = thread_r, h = 1 + eps);
        thread_cut(thread_pitch/2, 10 + thread_pitch);
    }
}

module screw_ring() {
    difference() {
        // Fluted grip with softened hand edges
        intersection() {
            linear_extrude(ring_h) fluted(grip_d, 20, grip_d/2 + 0.6);
            hull() {
                translate([0, 0, 0.8]) cylinder(r = grip_d/2, h = ring_h - 1.6);
                cylinder(r = grip_d/2 - 0.8, h = ring_h);
            }
        }
        // Room for the neck, then a 45 degree lip that prints without supports
        rotate_extrude() polygon([[0, -1], [thread_r + 2, -1], [thread_r, 1], [thread_r, neck_room],
            [lip_r, neck_room + thread_r - lip_r], [lip_r, ring_h + 1], [0, ring_h + 1]]);
        thread_cut(thread_pitch/2, thread_l + thread_pitch/4);
    }
}

module chamber(mark) {
    middle = (floor_top + ceiling)/2;
    c1 = [outer_r, flare_z + outer_r - waist_r];
    c2 = [outer_r, ceiling + 0.75];
    difference() {
        union() {
            // Flat foot, slim waist, chamber, straight spout
            rotate_extrude() polygon(concat(
                [[0, 0], [foot_r - 0.4, 0], [foot_r, 0.4], [foot_r, 2.5], [waist_r, 2.5 + foot_r - waist_r], [waist_r, flare_z]],
                rounded([waist_r, flare_z], c1, c2, 5),
                rounded(c1, c2, [neck_r, neck_z], 5),
                [[neck_r, neck_z], [neck_r, spout_z], [0, spout_z]]));
            // Two lugs that run in the pull cap's grooves and stop it at each end
            for (s = [0, 180]) rotate(s) rotate([90, 0, 90]) linear_extrude(4, center = true)
                polygon([[7, spout_z - 4.4], [neck_r, spout_z - 4.4], [neck_r + 1.4, spout_z - 3],
                         [neck_r + 1.4, spout_z - 1.2], [neck_r + 0.8, spout_z - 0.6], [7, spout_z - 0.6]]);
        }
        // Inside, with a smooth seal bore at each end
        rotate_extrude() polygon([[0, -1], [bore_r + 2, -1], [bore_r, 1], [bore_r, cone_low], [inner_r, floor_top],
            [inner_r, ceiling], [bore_r, ceiling + inner_r - bore_r], [bore_r, spout_z - 0.6],
            [bore_r + 1.6, spout_z + 1], [0, spout_z + 1]]);
        // The bottle's letter, 0.4 mm deep
        difference() {
            translate([0, 0, middle - 5]) rotate([90, 0, 0]) linear_extrude(outer_r + 1)
                text(mark, size = 10, font = "Liberation Sans:style=Bold", halign = "center");
            cylinder(r = outer_r - 0.4, h = spout_z);
        }
    }
}

module doser(mark) {
    chamber(mark);
    screw_ring();   // printed in place round the waist
}

// Drawn as used, with z = 0 at the spout's rim
module pull_cap_in_use() {
    turn_profile = [[in_r - 1, -4.9], [in_r, -4.9], [groove_r, -3.3], [groove_r, -0.2], [in_r, 0.6], [in_r - 1, 0.6]];
    fa = [15, skirt + 4];
    fb = [15, skirt + 5.6];
    difference() {
        // Sleeve that slides on the spout, with a flange to pull on
        rotate_extrude() polygon(concat(
            [[in_r, skirt], [cap_r, skirt], [cap_r, skirt + 4]],
            rounded([cap_r, skirt + 4], fa, fb, 0.7),
            rounded(fa, fb, [cap_r, skirt + 9], 0.7),
            [[cap_r, skirt + 9], [cap_r, 1], [9.4, 5], [7.2, 5], [7.2, 2], [in_r, 0.8]]));
        // Straight grooves for the lugs. Their closed ends stop the cap
        for (s = [0, 180]) rotate(s) rotate([90, 0, 90]) linear_extrude(4.8, center = true)
            polygon([[in_r - 1, run_low], [in_r, run_low], [groove_r, run_low + 1.6], [groove_r, -0.2], [in_r, 0.6], [in_r - 1, 0.6]]);
        // Quarter-turn track, to lock the cap or take it off for washing
        for (s = [0, 180]) rotate(s - 90) rotate_extrude(angle = 90) polygon(turn_profile);
        // Slots open at the skirt let the lugs in
        for (s = [0, 180]) rotate(s) translate([groove_r - 3, -4.8/2, -24.4]) cube([3, 4.8, 24]);
    }
    // A bump each way round, so the cap needs a firm twist before it comes off
    for (a = [62, 242, -62, 118]) rotate(a) translate([groove_r - 0.05 - 0.6, -0.7, -3.6]) cube([1.2, 1.4, 3.2]);
    // Three thin spokes carry the stem and leave the outlet open
    translate([0, 0, 2]) linear_extrude(3) {
        for (a = [0, 120, 240]) rotate(a) translate([0, -1.2]) square([8.4, 2.4]);
        circle(r = stem_r);
    }
    // Stem with two O-ring grooves: the lower one shuts the bottle, the upper one the spout
    g = groove_d/2;
    n = land_r - stem_r;
    rotate_extrude() polygon([[0, low_seal - 3.4], [land_r - 1, low_seal - 3.4], [land_r, low_seal - 2.4],
        [land_r, low_seal - 1.35], [g, low_seal - 1.35], [g, low_seal + 1.35], [land_r, low_seal + 1.35],
        [land_r, low_seal + 2.95], [stem_r, low_seal + 2.95 + n],
        [stem_r, top_seal - 2.95 - n], [land_r, top_seal - 2.95],
        [land_r, top_seal - 1.35], [g, top_seal - 1.35], [g, top_seal + 1.35], [land_r, top_seal + 1.35],
        [land_r, top_seal + 2.4], [stem_r, top_seal + 2.4 + n], [stem_r, 3], [0, 3]]);
}

module pull_cap() translate([0, 0, 5]) rotate([180, 0, 0]) pull_cap_in_use();  // outlet end on the bed

module washer() linear_extrude(washer_t) difference() {
    circle(d = neck_core_d + 0.4);
    circle(d = 17);
}

module o_ring() rotate_extrude() translate([bore_r - 0.9, 0]) circle(d = 1.8, $fn = 32);

module assembled() {
    color("#dfeeea") chamber(letter);
    color("#dfeeea") translate([0, 0, -14]) screw_ring();   // slid down, as when it is screwed on
    color("#5f6f7a") translate([0, 0, -washer_t]) washer();
    translate([0, 0, spout_z + pull]) {
        color(letter == "A" ? "#1f8a63" : "#d9553a") pull_cap_in_use();
        color("#3a4a55") for (z = [low_seal, top_seal]) translate([0, 0, z]) o_ring();
    }
}

if (part == "assembled") assembled();
if (part == "section") difference() { assembled(); translate([0, -100, -50]) cube([100, 200, 250]); }
if (part == "test_ring") test_ring();
if (part == "doser") doser(letter);
if (part == "pull_cap") pull_cap();
if (part == "washer") washer();
