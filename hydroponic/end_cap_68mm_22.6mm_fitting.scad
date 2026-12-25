// Flexible, watertight ASA end cap for a 68.6 mm pipe (NFT channel) with a 22.6 mm outlet hole.
// No glue: the skirt is only 1.3 mm thick, so a hose clamp can bend it inwards and press
// three small ribs onto the pipe.
// PRINT IN ASA, outer face DOWN on the bed (as modelled), no supports.
// Seam position "Back" puts the seam at +Y = the TOP of the pipe, away from the water
// (the hole is nearer -Y = the bottom of the pipe).
// All dimensions are FINISHED sizes in mm; the model is drawn slightly bigger to allow for ASA shrinkage.

/* [Pipe fit] */
pipe_od       = 68.6;  // outside diameter of the pipe
fit_clearance = 0.28;  // added to pipe_od between the ribs: 68.88 inside, same as the original cap
rib_squeeze   = 0.2;   // ribs are this much smaller than pipe_od, on diameter (0 easier ... 0.4 tighter)
rib_z         = [10, 13.5, 17]; // rib heights, kept away from the stiff end wall
rib_tip       = 0.5;   // flat width at the rib tip
skirt_wall    = 1.3;   // thin = flexible (3 lines with a 0.4 mm nozzle)
skirt_depth   = 21;    // how far the pipe goes into the cap
lead_in       = 1.0;   // chamfer at the mouth to start the pipe

/* [Hose clamp groove] */
ridge_h       = 1.0;   // ridge that stops the clamp sliding off
band0         = 3.2;   // groove from here ...
band1         = 20.2;  // ... to here. Put the clamp at the OPEN end, over the ribs

/* [Hole] */
hole_d        = 22.6;
hole_gap      = 4.25;  // hole edge to the OUTSIDE of the pipe, at the bottom
hole_chamfer  = 0.3;
end_t         = 2.0;   // end wall

/* [Material] */
shrink_pct    = 0.2;   // ASA shrinkage (first print shrank less than 0.5). Leave shrinkage compensation at 100% in the slicer

$fn = 180;

id     = pipe_od + fit_clearance;
rib_id = pipe_od - rib_squeeze;
rib_h  = (id - rib_id)/2;
ro     = id/2 + skirt_wall;
rr     = ro + ridge_h;
H      = end_t + skirt_depth;
hole_offset = pipe_od/2 - hole_d/2 - hole_gap;
k      = 1/(1 - shrink_pct/100);

assert(hole_offset + hole_d/2 + hole_chamfer < id/2 - 1, "hole too close to the skirt - increase hole_gap");
assert(band1 + ridge_h + 1 < H, "no room for the mouth ridge");

module outer() rotate_extrude() polygon([
    [0, 0], [rr - 0.4, 0], [rr, 0.4],
    [rr, band0 - ridge_h], [ro, band0],
    [ro, band1], [rr, band1 + ridge_h],
    [rr, H], [0, H]]);

function rib(z) = [[id/2, z - rib_tip/2 - rib_h], [rib_id/2, z - rib_tip/2],
                   [rib_id/2, z + rib_tip/2], [id/2, z + rib_tip/2 + rib_h]];

module pipe_space() rotate_extrude() polygon(concat(
    [[0, end_t], [id/2, end_t]],
    [for (z = rib_z) each rib(z)],
    [[id/2, H - lead_in], [id/2 + lead_in, H], [id/2 + lead_in, H + 1], [0, H + 1]]));

scale([k, k, 1]) difference() {
    outer();
    pipe_space();
    translate([0, -hole_offset, 0]) {
        translate([0, 0, -1]) cylinder(d = hole_d, h = end_t + 2);
        translate([0, 0, -0.01])
            cylinder(d1 = hole_d + 2*hole_chamfer, d2 = hole_d, h = hole_chamfer + 0.01);
        translate([0, 0, end_t - hole_chamfer])
            cylinder(d1 = hole_d, d2 = hole_d + 2*hole_chamfer, h = hole_chamfer + 0.01);
    }
}
