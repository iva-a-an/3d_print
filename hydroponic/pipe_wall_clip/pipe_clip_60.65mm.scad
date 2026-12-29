// Wall clip for 60.65 mm pipe: snap-in saddle, two 4 mm pan-head screws
// Parametric OpenSCAD model of the pipe wall clip (3d_print/hydroponic/pipe_wall_clip). All sizes in mm.
//
// Axes of the model: x = clip width, y = out from the wall (the wall is y = 0,
// the clip sits at negative y), z = up when mounted.
// With print_orientation = true it is laid on its side, ready to slice:
// the snap arm then bends along the layers, not across them.

/* [Pipe] */
pipe_d       = 60.65;    // pipe outside diameter
clearance    = 0.4;   // extra room around the pipe

/* [Clip] */
wall         = 4.5;   // ring thickness
width        = 20;    // clip width
standoff     = 9;     // gap between the wall and the pipe
opening      = 120;   // opening at the front, degrees
brace_drop   = 54;    // how far the brace reaches down the wall, from the pipe centre

/* [Screws] */
screw_d      = 4.2;   // clearance hole for 4 mm screws
head_d       = 12.5;  // recess for pan heads
screw_gap    = 24;    // distance between the two screws

/* [Finish] */
outer_round  = 5;     // rounding of the outside corners
edge_round   = 2;     // rounding of all corners after the pipe and mouth are cut
edge_chamfer = 0.6;   // chamfer on both side faces (stops elephant foot on the bed face)
chamfer_steps = 6;    // smoothness of that chamfer

/* [Output] */
print_orientation = true;  // false = as mounted on the wall

$fn = 128;

rb      = (pipe_d + clearance) / 2;   // bore radius
ro      = rb + wall;                  // outer ring radius
yc      = -(standoff + rb);           // pipe centre, distance out from the wall
half    = opening / 2;
reach   = 2 * ro;
base_h  = screw_gap + head_d + 12;    // height of the foot on the wall
base_d  = standoff + 5;               // depth of the foot
zs      = screw_gap / 2;
recess  = standoff - 3.5;             // plastic left under the screw heads

// Side profile: ring round the pipe, flat foot on the wall, brace under the ring
module profile() {
    offset(r = edge_round) offset(r = -2 * edge_round) offset(r = edge_round)
    difference() {
        offset(r = outer_round) offset(r = -outer_round)
        union() {
            translate([yc, 0]) circle(r = ro);
            translate([-base_d, -base_h / 2]) square([base_d, base_h]);
            // the pipe's weight goes down this brace into the wall
            polygon([[0, -20], [0, -brace_drop], [-6, -brace_drop],
                     [yc - 10, -ro + 3], [yc + 8, -ro + 3], [-base_d, -20]]);
        }
        translate([yc, 0]) circle(r = rb);
        // the mouth the pipe snaps through
        polygon([[yc, 0],
                 [yc - reach * cos(half), -reach * sin(half)],
                 [yc - reach, -reach * sin(half)],
                 [yc - reach,  reach * sin(half)],
                 [yc - reach * cos(half),  reach * sin(half)]]);
    }
}

// Profile extruded across the width, with chamfered side faces
module body() {
    s = edge_chamfer / chamfer_steps;
    // maps profile (u, v) and extrusion w to model (x = w, y = u, z = v)
    multmatrix([[0, 0, 1, 0], [1, 0, 0, 0], [0, 1, 0, 0]])
    translate([0, 0, -width / 2]) {
        for (k = [0 : chamfer_steps - 1]) {
            inset = edge_chamfer - (k + 0.5) * s;
            translate([0, 0, k * s])
                linear_extrude(s + 0.001) offset(delta = -inset) profile();
            translate([0, 0, width - (k + 1) * s])
                linear_extrude(s + 0.001) offset(delta = -inset) profile();
        }
        translate([0, 0, edge_chamfer])
            linear_extrude(width - 2 * edge_chamfer) profile();
    }
}

// Two screws behind the pipe, put in through the mouth before the pipe snaps in
module screw_holes() {
    for (s = [-1, 1]) translate([0, 0, s * zs]) {
        rotate([90, 0, 0]) cylinder(d = screw_d, h = 200, center = true);
        // head recess, from 'recess' mm off the wall out towards the pipe
        translate([0, -recess, 0]) rotate([90, 0, 0]) cylinder(d = head_d, h = 100);
    }
}

module clip() difference() { body(); screw_holes(); }

if (print_orientation)
    // on its side: the face at x = -width/2 goes on the bed, centred on the origin
    translate([(ro - brace_drop) / 2, -(yc - ro * cos(half)) / 2, width / 2])
        rotate([0, -90, 0]) clip();
else
    clip();
