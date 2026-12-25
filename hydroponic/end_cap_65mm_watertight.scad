// Watertight end cap for 65 mm pipe (NFT channel) with an off-centre outlet hole.
// No glue: three soft ribs squeeze the pipe and a hose clamp in the outer groove tightens them.
// PRINT IN TPU 95A, outer face DOWN on the bed (as modelled), no supports.
// Seam position "Back" puts the seam at +Y = the TOP of the pipe, away from the water
// (the hole is at -Y = the bottom of the pipe).
// All dimensions in mm.

/* [Pipe fit] */
pipe_od       = 65.0;  // MEASURE yours: OUTSIDE diameter (some "65 mm" pipe is about 69 mm outside)
fit_clearance = 0.2;   // added to pipe_od for the skirt between the ribs
rib_squeeze   = 1.0;   // ribs are this much smaller than pipe_od, on diameter (0.7 easier ... 1.3 tighter)
rib_count     = 3;
rib_pitch     = 4.0;   // rib spacing; all ribs sit under the clamp
rib_tip       = 0.6;   // flat width at the rib tip
skirt_wall    = 2.4;   // wall under the clamp
skirt_depth   = 20;    // how far the pipe goes into the cap
lead_in       = 1.2;   // chamfer at the mouth to start the pipe

/* [Hose clamp groove] */
clamp_w       = 13;    // flat width of the groove (fits clamp bands up to 12 mm)
ridge_h       = 1.2;   // ridges that stop the clamp sliding off
ridge_low_z   = 6;     // top of the lower ridge

/* [Hole] */
hole_d        = 17.5;  // same as the 90 mm cap. Try 17.2 if it still weeps, 17.7 if the fitting won't go in
hole_wall     = 2.0;   // wall thickness at the hole (same as the 90 mm cap, so the same fitting/grommet fits)
hole_pocket_d = 28;    // the thicker end wall is relieved to hole_wall inside this circle
hole_chamfer  = 0.3;
hole_offset   = pipe_od/2 - hole_d/2 - 4.25;  // hole edge 4.25 mm in from the pipe's outside, as on the 90 mm cap
end_t         = 4.0;   // end wall: stiff, so the hose can't tilt the fitting easily

$fn = 180;

id     = pipe_od + fit_clearance;
rib_id = pipe_od - rib_squeeze;
rib_h  = (id - rib_id)/2;
ro     = id/2 + skirt_wall;          // radius under the clamp
rr     = ro + ridge_h;               // radius of the ridges
H      = end_t + skirt_depth;
band0  = ridge_low_z + ridge_h;      // flat part of the groove
band1  = band0 + clamp_w;

assert(hole_offset + hole_d/2 + hole_chamfer < id/2 - 1, "hole too close to the skirt - reduce hole_offset");
assert(band1 + ridge_h + 1 < H, "no room for the upper ridge - reduce clamp_w or increase skirt_depth");
assert((rib_count - 1)*rib_pitch + 2*rib_h + rib_tip < clamp_w, "ribs are wider than the clamp groove");

module outer() rotate_extrude() polygon([
    [0, 0], [rr - 0.5, 0], [rr, 0.5],
    [rr, ridge_low_z], [ro, band0],
    [ro, band1], [rr, band1 + ridge_h],
    [rr, H], [0, H]]);

function rib(z) = [[id/2, z - rib_tip/2 - rib_h], [rib_id/2, z - rib_tip/2],
                   [rib_id/2, z + rib_tip/2], [id/2, z + rib_tip/2 + rib_h]];

module pipe_space() rotate_extrude() polygon(concat(
    [[0, end_t], [id/2, end_t]],
    [for (i = [0:rib_count-1]) each rib((band0 + band1)/2 + (i - (rib_count-1)/2)*rib_pitch)],
    [[id/2, H - lead_in], [id/2 + lead_in, H], [id/2 + lead_in, H + 1], [0, H + 1]]));

difference() {
    outer();
    pipe_space();
    translate([0, -hole_offset, 0]) {
        translate([0, 0, -1]) cylinder(d = hole_d, h = end_t + 2);
        translate([0, 0, -0.01])
            cylinder(d1 = hole_d + 2*hole_chamfer, d2 = hole_d, h = hole_chamfer + 0.01);
        translate([0, 0, hole_wall - hole_chamfer])
            cylinder(d1 = hole_d, d2 = hole_d + 2*hole_chamfer, h = hole_chamfer + 0.01);
    }
    // thin the end wall around the hole, without cutting into the skirt
    intersection() {
        translate([0, -hole_offset, hole_wall]) cylinder(d = hole_pocket_d, h = end_t);
        cylinder(d = id, h = end_t + 0.01);
    }
}
