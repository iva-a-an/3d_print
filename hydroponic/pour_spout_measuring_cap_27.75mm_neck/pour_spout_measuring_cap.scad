// Pour spouts with measuring caps, A and B, for rigid 1 L bottles with a 27.75 mm neck thread.
// The spout screws onto the bottle. Its cap is also the measuring cup: unscrew it, stand it on its
// flat top, pour to the line, tip it into the bucket and screw it back on.
// Not printed or tested yet: try it with plain water first.
//
//   part = "test_ring" : PETG. Thread test, print this first and try it on both bottles.
//   part = "spout"     : PETG. Set letter to A or B. Skirt on the bed, 5 mm brim, no supports.
//   part = "cap"       : PETG, clear is best. Set letter to A or B. Open end up, no supports.
//   part = "neck_seal" : TPU. Print two. Presses on the bottle's rim.
//   part = "cap_seal"  : TPU. Print two. The cap's rim presses on it.
//   part = "assembled" / "section" : viewing only. turns = 0 is shut.
// All dimensions in mm.

part   = "assembled"; // [assembled, section, test_ring, spout, cap, neck_seal, cap_seal]
letter = "A";         // [A, B]
turns  = 0;           // [0:0.25:12]

/* [Bottle neck] */
neck_thread_d = 27.75; // across the outside of the threads (24.8 between them)
thread_pitch  = 4.2;  // [3.9:0.05:4.6] crest to crest. Change by 0.1 if the ring jams after one turn
thread_gap    = 0.8;  // looseness. Raise by 0.2 if the ring is too tight
thread_depth  = 1.1;  // leaves about 0.75 mm all round the neck between its threads
thread_root   = 1.6;  // flat at the bottom of the thread groove
thread_l      = 12.5; // how far up the skirt the thread runs

/* [Spout] */
spout_z       = 55.5; // [49.5:0.5:55.5] tip above the bottle's rim. It has to fit inside the cap
spout_in      = 6;    // inside radius
spout_out     = 7.5;  // outside radius

/* [Cap thread] */
cap_gap       = 0.7;  // [0.4:0.1:1.2] looseness between cap and collar. Raise it if the cap is tight
cap_pitch     = 4;
cap_depth     = 1.2;

/* [Measuring cap] */
inside_d      = 30;   // [29:0.1:30.4] the lines move with it

/* [Seals] */
neck_seal_in  = 17;   // hole in the bottle seal
cap_seal_t    = 1.6;

/* [Hidden] */
$fn = 144;
eps = 0.01;

// ---- Spout sizes, with heights from the bottle's rim ----
skirt_z  = -13;
skirt_r  = 17;
bore_r   = (neck_thread_d + thread_gap)/2 - thread_depth;  // crest of the bottle thread
cone_z   = 1.2;
well_r   = 16.6 + cap_gap/2;                                // crest of the cap's thread in the collar
ledge_z  = 15.1;
top_z    = 28;
grip_r   = 21;

// ---- Cap sizes, with heights from its flat top, which is on the bed ----
cup_r    = inside_d/2;
cup_out  = 16.6;
floor_t  = 2.4;
slope    = 2.5;       // sloped corner, so it pours out cleanly
rim_z    = 45.2;
band_z   = 34;        // the thread's band starts here
front    = 254;       // turns the letter and numbers to the front when the cap is shut
missing  = PI*(cup_r*cup_r*slope - (pow(cup_r, 3) - pow(cup_r - slope, 3))/3);
function level(ml) = floor_t + (ml*1000 + missing)/(PI*cup_r*cup_r);  // height of a dose
doses    = [5, 10, 15, 20];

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
            difference() {
                // A slim skirt round the neck that opens into a wider collar
                rotate_extrude() polygon([[0, skirt_z], [skirt_r, skirt_z], [skirt_r, 2], [grip_r, 2 + grip_r - skirt_r],
                    [grip_r, top_z - 0.8], [grip_r - 0.8, top_z], [0, top_z]]);
                // Grip, left plain at the front for the letter
                for (i = [0:18]) rotate(-45 + 15*i) translate([grip_r + 0.8, 0, -20]) cylinder(d = 4, h = 60, $fn = 48);
                // The bottle's letter, 0.6 mm deep
                difference() {
                    translate([0, 0, 12]) rotate([90, 0, 0]) linear_extrude(grip_r + 1) bold(mark, 11, "center");
                    translate([0, 0, -20]) cylinder(r = grip_r - 0.6, h = 60);
                }
                // The well that the measuring cap screws into
                translate([0, 0, ledge_z]) cylinder(r = well_r, h = 20);
                translate([0, 0, top_z - 1]) cylinder(r1 = well_r, r2 = well_r + 1 + eps, h = 1 + eps);
                // Drip floor, sloping in to the spout and down to the slot at the back
                translate([0, 0, 7.9]) rotate([-7, 0, 0]) rotate_extrude()
                    polygon([[0, 0], [13.9, 13.9*tan(20)], [13.9, 11], [0, 11]]);
            }
            // Spout, flared to a sharp edge that is meant to let go of the last drop
            rotate_extrude() polygon([[0, 6.9], [spout_out, 6.9], [spout_out, flare_z],
                [spout_out + 2.1, flare_z + 2.1], [spout_out + 2.1, spout_z], [0, spout_z]]);
        }
        // Runs smoothly from the bottle into the spout
        rotate_extrude() polygon([[0, -14], [bore_r + 2, -14], [bore_r, -12], [bore_r, cone_z],
            [spout_in, cone_z + bore_r - spout_in], [spout_in, spout_z - 3.5], [spout_in + 4, spout_z + 0.5], [0, spout_z + 0.5]]);
        // Slants the top, so the front edge is the pouring lip
        rotate([90, 0, 90]) linear_extrude(30, center = true)
            polygon([[-9.6, spout_z - 0.4], [12, spout_z - 9], [12, spout_z + 5], [-9.6, spout_z + 5]]);
        // Slot at the back, to let drips back in, and air in while pouring
        rotate([90, 0, 90]) linear_extrude(5, center = true)
            polygon([[3, 8.5], [8.2, 9.7], [10, 10.3], [10, spout_z], [3, spout_z]]);
        // The bottle's thread, then the cap's
        thread_cut(bore_r, bore_r + thread_depth, thread_root, thread_pitch, skirt_z + thread_pitch/2, skirt_z - 5, skirt_z + thread_l);
        thread_cut(well_r, well_r + cap_depth, 1, cap_pitch, top_z - 6.9, top_z - 11, top_z + 5);
    }
}

module spout(mark) translate([0, 0, -skirt_z]) spout_in_use(mark);

module cap(mark) {
    difference() {
        union() {
            difference() {
                // A plain cup with a wide foot, and a band near the rim for the thread
                rotate_extrude() polygon([[0, 0], [17.4, 0], [18, 0.6], [18, 7], [cup_out, 8.4], [cup_out, band_z],
                    [cup_out + cap_depth, band_z + cap_depth], [cup_out + cap_depth, rim_z - 4.8],
                    [cup_out, rim_z - 3.6], [cup_out, rim_z], [0, rim_z]]);
                for (i = [0:23]) rotate(15*i) translate([18.8, 0, -1]) cylinder(d = 3.6, h = 8.4, $fn = 48);
            }
            // Raised numbers, each with a line at its level
            intersection() {
                rotate(front) rotate([90, 0, 180]) linear_extrude(cup_out + 2) for (v = doses) {
                    translate([-9, level(v) - 0.4]) square([7, 0.8]);
                    translate([0, level(v) - (v < 10 ? 1.2 : 1.8)]) bold(str(v), 3.6);
                }
                difference() { cylinder(r = cup_out + 0.6, h = band_z); translate([0, 0, -1]) cylinder(r = cup_out - 0.3, h = band_z + 2); }
            }
        }
        // Room for the feed
        rotate_extrude() polygon([[0, floor_t], [cup_r - slope, floor_t], [cup_r, floor_t + slope], [cup_r, rim_z - 0.8],
            [cup_r + 1, rim_z + 0.2], [0, rim_z + 0.2]]);
        // Fine lines inside at each dose
        for (v = doses) rotate_extrude() polygon([[cup_r - 0.2, level(v) - 0.5], [cup_r + 0.3, level(v)], [cup_r - 0.2, level(v) + 0.5]]);
        // The thread that screws into the collar
        thread_cut(cup_out + cap_depth, cup_out, 0.6, cap_pitch, 36, band_z - 4, rim_z + 2);
        // The bottle's letter, on top when the bottle is shut
        rotate([180, 0, 0]) translate([0, 0, -0.6]) linear_extrude(1) rotate(-front) translate([0, -8]) bold(mark, 16, "center");
    }
}

// Flat on the bottle's rim, and sloped on top to centre itself in the spout
module neck_seal() {
    ro = (neck_thread_d + thread_gap - 2.3)/2;
    ri = neck_seal_in/2;
    rotate_extrude() polygon([[ri, 0], [ro, 0], [ro, 1.2], [ri, 1.2 + ro - ri]]);
}

module cap_seal() linear_extrude(cap_seal_t) difference() { circle(d = 33.8); circle(d = 28.8); }

module assembled() {
    color(letter == "A" ? "#1f8a63" : "#d9553a") spout_in_use(letter);
    color("#5f6f7a") { neck_seal(); translate([0, 0, ledge_z]) cap_seal(); }
    color("#dfeeea") translate([0, 0, ledge_z + cap_seal_t + 0.1 + rim_z + turns*cap_pitch])
        rotate(turns*360) rotate(front) rotate([180, 0, 0]) cap(letter);
}

if (part == "assembled") assembled();
if (part == "section") difference() { assembled(); translate([0, -100, -50]) cube([100, 200, 300]); }
if (part == "test_ring") test_ring();
if (part == "spout") spout(letter);
if (part == "cap") cap(letter);
if (part == "neck_seal") neck_seal();
if (part == "cap_seal") cap_seal();
