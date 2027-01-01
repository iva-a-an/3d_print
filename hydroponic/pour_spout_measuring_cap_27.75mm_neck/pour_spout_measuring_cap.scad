// Pour spouts with measuring caps, A and B, for rigid 1 L bottles with a 27.75 mm neck thread.
// A base ring screws onto the bottle and holds the spout's flat foot down on a flat seal. The cap is also the
// measuring cup: unscrew it, stand it on its flat top, pour until the top edge of a fin just goes under, tip it into the
// bucket and screw it back on. The four fins stand at 5, 10, 15 and 20 ml, and are read from above.
// The first printed version leaked at its sloped seal, kept drips round the spout, and its lines were hard to see.
// This one is printed and works well.
//
//   part = "test_ring" : PETG. Thread test, print this first and try it on both bottles.
//   part = "spout"     : PETG. Set letter to A or B. Flat foot on the bed, no supports.
//   part = "base_ring" : PETG. Print two. Narrow end on the bed, 5 mm brim, no supports.
//   part = "cap"       : PETG in a light solid color. Set letter to A or B. Open end up, no supports.
//   part = "neck_seal" : TPU. Print two, or cut from 0.3 to 2 mm sheet, 26 mm across with a 20.5 mm hole.
//   part = "cap_seal"  : TPU. Print two. The cap's rim presses on it.
//   part = "assembled" / "section" : viewing only. turns = 0 is shut.
// All dimensions in mm.

part   = "assembled"; // [assembled, section, test_ring, spout, base_ring, cap, neck_seal, cap_seal]
letter = "A";         // [A, B]
turns  = 0;           // [0:0.25:12]

/* [Bottle neck] */
neck_thread_d = 27.75; // across the outside of the threads (24.8 between them)
thread_pitch  = 4.2;  // [3.9:0.05:4.6] crest to crest. Change by 0.1 if the ring jams after one turn
thread_gap    = 0.8;  // looseness. Raise by 0.2 if the ring is too tight
thread_depth  = 1.1;  // leaves about 0.75 mm all round the neck between its threads
thread_root   = 1.6;  // flat at the bottom of the thread groove

/* [Spout] */
spout_z       = 40.5; // [39:0.5:50] tip above the bottle's rim. A lower tip keeps a full bottle from running into the collar
spout_in      = 6;    // inside radius
spout_out     = 7.5;  // outside radius
floor_slope   = 35;   // [25:1:35] slope of the drip floor, down to the drain behind the spout

/* [Cap thread] */
cap_gap       = 0.7;  // [0.4:0.1:1.2] looseness between cap and collar. Raise it if the cap is tight
cap_pitch     = 4;
cap_depth     = 1.2;

/* [Measuring cap] */
weighed_20    = 20;   // [17:0.1:23] what the 20 fin really held, in grams of water. All four fins move to suit
inside_d      = 30;   // [29:0.1:30.4] the fins move with it

/* [Seals] */
neck_seal_out = 26;
neck_seal_in  = 20.5; // must leave the spout and the drain clear
neck_seal_t   = 2;    // [0.3:0.1:2] any thickness in this range tightens fully
cap_seal_t    = 1.6;

/* [Joint between spout and base ring] */
joint_gap     = 0.7;  // [0.4:0.1:1.2] looseness. Raise it if the spout is tight in its ring

/* [Hidden] */
$fn = 144;
eps = 0.01;

// ---- Spout sizes, with heights from the bottle's rim ----
skirt_z  = -13;
skirt_r  = 17;
bore_r   = (neck_thread_d + thread_gap)/2 - thread_depth;  // crest of the bottle thread
well_r   = 16.6 + cap_gap/2;                                // crest of the cap's thread in the collar
seat_z   = 2;        // the spout's flat foot, and the step in the base ring that it lands on
drain_z  = 5;
ledge_z  = 18;
top_z    = ledge_z + 12.9;
grip_r   = 21;
spout_y  = -4;       // the spout stands forward, which leaves room for the drain behind it
drain_y  = 7;
drain_r  = 2.7;
joint_r  = 17;       // outside of the foot's thread
joint_in = 15.8 + joint_gap/2;  // crest of the base ring's thread
flare_c  = 11.4;     // the collar starts to widen here
ring_top = 12.4;

// ---- Cap sizes, with heights from its flat top, which is on the bed ----
cup_r    = inside_d/2;
cup_out  = 16.6;
floor_t  = 2.4;
slope    = 2.5;       // sloped corner, so it pours out cleanly
front    = 254;       // turns the letter to the front when the cap is shut
missing  = PI*(cup_r*cup_r*slope - (pow(cup_r, 3) - pow(cup_r - slope, 3))/3);
// Fins that step up round the cup. Their tops are narrow, so they vanish cleanly
fin_t    = 2.6;
edge_t   = 0.8;
taper    = 3;
fin_in   = 7;         // from the cup's middle to a fin
doses    = [5, 10, 15, 20];
// Heights of a dose above the floor, from the real room less the sloped corner and every fin that stands in the liquid
fin_len  = cup_r - fin_in - fin_t*fin_t/(24*cup_r);
fin_area = fin_t*fin_len;
fin_cor  = fin_t*slope*slope/2;
fin_top  = (fin_t - edge_t)*taper/2*fin_len;
room_a   = PI*cup_r*cup_r;
dose     = 5000*20/weighed_20;
h5  = (dose + missing - 4*fin_cor - fin_top)/(room_a - 4*fin_area);
h10 = (2*dose + missing - 4*fin_cor - 2*fin_top + fin_area*h5)/(room_a - 3*fin_area);
h15 = (3*dose + missing - 4*fin_cor - 3*fin_top + fin_area*(h5 + h10))/(room_a - 2*fin_area);
h20 = (4*dose + missing - 4*fin_cor - 4*fin_top + fin_area*(h5 + h10 + h15))/(room_a - fin_area);
fins = [h5, h10, h15, h20];
rim_z    = floor_t + h20 + 22.5;  // leaves room for the spout's tip above the tallest fin
band_z   = rim_z - 11.2;          // the thread's band starts here

// ---- Helpers ----
// Right-hand 45 degree thread groove. r_open is the open side's radius and r_root the groove's floor,
// so it works in a bore or on a shaft. mid0 is its middle's height at angle 0. It runs from z0 to z1.
module thread_cut(r_open, r_root, root, pitch, mid0, z0, z1) {
    n  = 72;
    i0 = round((z0 - mid0)/pitch*n);
    i1 = round((z1 - mid0)/pitch*n);
    over = min(0.2, (pitch/2 - root/2 - abs(r_root - r_open))/2);  // cuts a little past the surface, without the turns touching
    d  = abs(r_root - r_open) + over;
    ro = r_root > r_open ? r_open - over : r_open + over;
    ho = root/2 + d;
    hr = root/2;
    k  = i1 - i0 + 1;
    pts = [for (i = [i0:i1]) let (a = i*360/n, z = mid0 + i*pitch/n)
        each [[ro*cos(a), ro*sin(a), z - ho], [r_root*cos(a), r_root*sin(a), z - hr],
              [r_root*cos(a), r_root*sin(a), z + hr], [ro*cos(a), ro*sin(a), z + ho]]];
    sides = [for (i = [0:k-2], j = [0:3]) let (m = (j+1)%4)
        each [[4*i+j, 4*(i+1)+j, 4*(i+1)+m], [4*i+j, 4*(i+1)+m, 4*i+m]]];
    faces = concat([[0,1,2],[0,2,3]], sides, [[4*k-4,4*k-2,4*k-3],[4*k-4,4*k-1,4*k-2]]);
    // On a shaft the outline runs the other way round, so its faces are turned over
    polyhedron(pts, r_root > r_open ? faces : [for (f = faces) [f[2], f[1], f[0]]], convexity = 10);
}

module bold(t, size, align = "left") text(t, size = size, font = "Liberation Sans:style=Bold", halign = align);

// ---- Parts ----
module test_ring() {
    difference() {
        linear_extrude(10) difference() {
            circle(d = 35);
            for (i = [0:19]) rotate(i*18) translate([18.2, 0]) circle(d = 3, $fn = 48);
        }
        translate([0, 0, -1]) cylinder(r = bore_r, h = 12);
        translate([0, 0, -eps]) cylinder(r1 = bore_r + 1 + eps, r2 = bore_r, h = 1 + eps);
        thread_cut(bore_r, bore_r + thread_depth, thread_root, thread_pitch, thread_pitch/2, -5, 15);
    }
}

// Drawn as used, with z = 0 at the bottle's rim
module spout_in_use(mark) {
    flare_z = spout_z - 3.6;
    difference() {
        union() {
            // Solid double bottom, with a steep floor that slopes to the drain on every side
            difference() {
                translate([0, 0, seat_z]) cylinder(r = 14.8, h = ledge_z - seat_z);
                translate([0, drain_y, drain_z]) cylinder(r1 = drain_r, r2 = drain_r + 32, h = 32*tan(floor_slope));
            }
            // Foot that screws into the base ring
            difference() {
                rotate_extrude() polygon([[11.4, seat_z], [joint_r - 0.6, seat_z], [joint_r, seat_z + 0.6], [joint_r, 16], [13.8, 16], [11.4, drain_z]]);
                thread_cut(joint_r, joint_r - 1.2, 0.6, 4, seat_z + 1.5, seat_z - 5, 13);
            }
            // Collar that the measuring cap screws into
            difference() {
                rotate_extrude() polygon([[12.9, flare_c], [joint_r, flare_c], [grip_r, flare_c + grip_r - joint_r], [grip_r, top_z - 0.8],
                    [grip_r - 0.8, top_z], [well_r + 1, top_z], [well_r, top_z - 1], [well_r, ledge_z], [14.3, ledge_z]]);
                // Grip, left plain at the front for the letter
                for (i = [0:18]) rotate(-45 + 15*i) translate([grip_r + 0.8, 0, 0]) cylinder(d = 4, h = 60, $fn = 48);
                // The bottle's letter, 0.6 mm deep
                difference() {
                    translate([0, 0, 17.5]) rotate([90, 0, 0]) linear_extrude(grip_r + 1) bold(mark, 11, "center");
                    cylinder(r = grip_r - 0.6, h = 60);
                }
                thread_cut(well_r, well_r + cap_depth, 1, cap_pitch, top_z - 6.9, top_z - 11, top_z + 5);
            }
            // Roof in front of the spout, so drips run off to both sides
            translate([0, -6, 0]) rotate([90, 0, 0]) linear_extrude(7.8)
                polygon([[-5, ledge_z + 2.5 - 5*tan(35)], [-5, ledge_z - 6], [5, ledge_z - 6], [5, ledge_z + 2.5 - 5*tan(35)], [0, ledge_z + 2.5]]);
            // Spout, a closed tube flared to a sharp edge that is meant to let go of the last drop
            translate([0, spout_y, 0]) rotate_extrude() polygon([[0, seat_z + 1], [spout_out, seat_z + 1], [spout_out, flare_z],
                [spout_out + 2.1, flare_z + 2.1], [spout_out + 2.1, spout_z], [0, spout_z]]);
        }
        // Straight way out of the bottle
        translate([0, spout_y, 0]) rotate_extrude() polygon([[0, seat_z - 1], [spout_in, seat_z - 1], [spout_in, spout_z - 3.5],
            [spout_in + 4, spout_z + 0.5], [0, spout_z + 0.5]]);
        // Slants the top, so the front edge is the pouring lip
        rotate([90, 0, 90]) linear_extrude(60, center = true)
            polygon([[spout_y - 9.6, spout_z - 0.4], [spout_y + 12, spout_z - 9], [spout_y + 12, spout_z + 5], [spout_y - 9.6, spout_z + 5]]);
        // Drain, straight down behind the spout. It also lets air in as you pour
        translate([0, 0, seat_z - 1]) linear_extrude(11) hull() for (x = [-2.8, 2.8]) translate([x, drain_y]) circle(r = drain_r);
    }
}

module spout(mark) translate([0, 0, -seat_z]) spout_in_use(mark);

// Drawn as used, with z = 0 at the bottle's rim
module base_ring_in_use() {
    bevel = 18.3;
    difference() {
        rotate_extrude() polygon([[0, skirt_z], [skirt_r, skirt_z], [skirt_r, -3], [grip_r, -3 + grip_r - skirt_r],
            [grip_r, ring_top - 0.6], [grip_r - 0.6, ring_top], [0, ring_top]]);
        for (i = [0:23]) rotate(15*i) translate([grip_r + 0.8, 0, -20]) cylinder(d = 4, h = 60, $fn = 48);
        // Room and thread for the spout's foot, down to a flat step
        rotate_extrude() polygon([[0, seat_z], [joint_in, seat_z], [joint_in, ring_top - (bevel - joint_in)], [bevel + 1, ring_top + 1], [0, ring_top + 1]]);
        intersection() {
            thread_cut(joint_in, joint_in + 1.2, 1, 4, 2, -6, ring_top + 5);
            translate([0, 0, seat_z]) cylinder(r = 30, h = 30);
        }
        // Room and thread for the bottle's neck. The thread runs right up to the step, so a thin seal gets squeezed too
        rotate_extrude() polygon([[0, -14], [bore_r + 2, -14], [bore_r, -12], [bore_r, seat_z + 1], [0, seat_z + 1]]);
        intersection() {
            thread_cut(bore_r, bore_r + thread_depth, thread_root, thread_pitch, skirt_z + thread_pitch/2, skirt_z - 5, seat_z + 5);
            translate([0, 0, skirt_z - 1]) cylinder(r = 30, h = seat_z - skirt_z + 1 + eps);
        }
    }
}

module base_ring() translate([0, 0, -skirt_z]) base_ring_in_use();

module cap(mark) {
    difference() {
        union() {
            // A plain cup with a wide foot, and a band near the rim for the thread
            difference() {
                rotate_extrude() polygon([[0, 0], [17.4, 0], [18, 0.6], [18, 7], [cup_out, 8.4], [cup_out, band_z],
                    [cup_out + cap_depth, band_z + cap_depth], [cup_out + cap_depth, rim_z - 4.8],
                    [cup_out, rim_z - 3.6], [cup_out, rim_z], [0, rim_z]]);
                for (i = [0:23]) rotate(15*i) translate([18.8, 0, -1]) cylinder(d = 3.6, h = 8.4, $fn = 48);
            }
        }
        // Room for the feed
        rotate_extrude() polygon([[0, floor_t], [cup_r - slope, floor_t], [cup_r, floor_t + slope], [cup_r, rim_z - 0.8],
            [cup_r + 1, rim_z + 0.2], [0, rim_z + 0.2]]);
        // The thread that screws into the collar
        thread_cut(cup_out + cap_depth, cup_out, 0.6, cap_pitch, rim_z - 9.2, band_z - 4, rim_z + 2);
        // The bottle's letter, on top when the bottle is shut
        rotate([180, 0, 0]) translate([0, 0, -0.6]) linear_extrude(1) rotate(-front) translate([0, -8]) bold(mark, 16, "center");
    }
    for (k = [0:3]) rotate(45 + 90*k) {
        // Fin, with its top edge at the dose
        translate([fin_in, 0, floor_t]) rotate([90, 0, 90]) linear_extrude(cup_r - fin_in + 0.4)
            polygon([[-fin_t/2, -0.4], [fin_t/2, -0.4], [fin_t/2, fins[k] - taper], [edge_t/2, fins[k]], [-edge_t/2, fins[k]], [-fin_t/2, fins[k] - taper]]);
        // Its raised number above, near the rim, where it stays dry
        intersection() {
            translate([0, 0, floor_t + h20 + 2.5]) rotate([90, 0, -90]) mirror([0, 0, 1]) linear_extrude(cup_out)
                bold(str(doses[k]), 9, "center");
            difference() { cylinder(r = cup_r + 0.3, h = rim_z); translate([0, 0, -1]) cylinder(r = cup_r - 0.6, h = rim_z + 2); }
        }
    }
}

// Plain flat ring between the bottle's rim and the spout's flat foot
module neck_seal() linear_extrude(neck_seal_t) difference() { circle(d = neck_seal_out); circle(d = neck_seal_in); }

module cap_seal() linear_extrude(cap_seal_t) difference() { circle(d = 33.8); circle(d = 28.8); }

module assembled() {
    color(letter == "A" ? "#1f8a63" : "#d9553a") spout_in_use(letter);
    color("#cfd6d3") rotate(50) base_ring_in_use();
    color("#5f6f7a") { translate([0, 0, seat_z - neck_seal_t]) neck_seal(); translate([0, 0, ledge_z]) cap_seal(); }
    color("#dfeeea") translate([0, 0, ledge_z + cap_seal_t + 0.1 + rim_z + turns*cap_pitch])
        rotate(turns*360) rotate(front) rotate([180, 0, 0]) cap(letter);
}

if (part == "assembled") assembled();
if (part == "section") difference() { assembled(); translate([0, -100, -50]) cube([100, 200, 300]); }
if (part == "test_ring") test_ring();
if (part == "spout") spout(letter);
if (part == "base_ring") base_ring();
if (part == "cap") cap(letter);
if (part == "neck_seal") neck_seal();
if (part == "cap_seal") cap_seal();
