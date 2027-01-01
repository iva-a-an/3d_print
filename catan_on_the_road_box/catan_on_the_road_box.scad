// Box for the card game CATAN On the Road: two piles of cards side by side, rules flat on top.
// The inside is as big as the outside of the original carton (116 x 90.5 x 24.5), plus the divider.
//
//   part = "box"      : PETG, open side up, no supports.
//   part = "lid"      : PETG, top face down on the plate (already turned over), no supports.
//   part = "rim_test" : PETG. Just the top of the box, to try the lid's click before printing the box.
//   part = "assembled" / "open" / "section" : viewing only.
// All dimensions in mm.

part = "open"; // [assembled, open, section, box, lid, rim_test]

/* [Cards and rules] */
pile_w    = 58;    // one pile, side to side (half of the carton's 116)
pile_l    = 90.5;  // one pile, end to end
inside_h  = 25;    // cards plus rules
divider_h = 20;    // the rules lie flat above this, across both piles
divider_t = 1.6;
push_hole = 24;    // hole under each pile, to push the cards up. 0 = none

/* [Shell] */
floor_t   = 1.6;
lid_t     = 1.8;
tongue_t  = 1.4;   // rim of the box that goes inside the lid
skirt_t   = 1.4;   // edge of the lid
skirt_h   = 6;
lid_gap   = 0.2;   // per side. Raise by 0.05 if the lid is too tight
click     = 0.45;  // ridge that holds the lid. Lower to 0.35 for a softer click

/* [Lettering] */
font      = "Liberation Sans:style=Bold"; // comes with OpenSCAD
top_depth  = 0.6;
side_depth = 0.8;

/* [Hidden] */
$fn = 64;
eps = 0.01;
wall    = tongue_t + lid_gap + skirt_t;
in_x    = 2*pile_w + divider_t;
in_y    = pile_l;
out_x   = in_x + 2*wall;
out_y   = in_y + 2*wall;
in_r    = 1;
rim_z   = floor_t + inside_h;      // underside of the lid
seam_z  = rim_z - skirt_h;         // the lid's edge rests here
total_h = rim_z + lid_t;
top_gap = 0.3;                     // so the lid rests on its edge, not on the rim
click_z = seam_z + 2.6;
edge    = 0.8;                     // chamfer on the outer edges
side_z  = 9.6;                     // middle of the side lettering
paint   = "ivory";                  // letter colour in the "assembled" and "open" views only

module plan(grow) { offset(r = in_r + grow) square([in_x - 2*in_r, in_y - 2*in_r], center = true); }
module slab(grow, z0, z1) { translate([0, 0, z0]) linear_extrude(z1 - z0) plan(grow); }

// ---- Lettering ----
module name_side() {   // about 84 wide and 11.5 high, centred
  translate([-42, 0]) text("CATAN", size = 11.5, font = font, valign = "center");
  translate([16, 3.25]) text("ON THE", size = 4.9, font = font, valign = "center");
  translate([16, -3.25]) text("ROAD", size = 4.9, font = font, valign = "center");
}
module name_top() {
  translate([0, 11]) text("CATAN", size = 23, font = font, halign = "center", valign = "center");
  translate([0, -17]) text("ON THE ROAD", size = 10, font = font, halign = "center", valign = "center");
}
module on_sides() {
  for (a = [0, 180]) rotate(a) translate([0, -out_y/2, side_z]) rotate([90, 0, 0])
    translate([0, 0, -side_depth]) linear_extrude(side_depth + 1) name_side();
  for (a = [90, 270]) rotate(a) translate([0, -out_x/2, side_z]) rotate([90, 0, 0])
    translate([0, 0, -side_depth]) linear_extrude(side_depth + 1) scale(0.94) name_side();
}

// ---- Click ridge: a 45 degree bead along the middle of the two long sides ----
module bead(h, l, y) {
  for (s = [1, -1]) scale([1, s, 1]) translate([0, y, click_z]) rotate([90, 0, 90])
    linear_extrude(l, center = true) polygon([[-0.3, -h - 0.3], [h, 0], [-0.3, h + 0.3]]);
}

// ---- Parts, in their assembled places ----
module box() {
  difference() {
    union() {
      hull() { slab(wall - edge, 0, eps); slab(wall, edge, seam_z); }
      slab(tongue_t, seam_z - eps, rim_z - top_gap - 0.5);
      hull() { slab(tongue_t, rim_z - top_gap - 0.6, rim_z - top_gap - 0.5); slab(tongue_t - 0.5, rim_z - top_gap - eps, rim_z - top_gap); }
      bead(click, 50, in_y/2 + tongue_t);
    }
    slab(0, floor_t, rim_z + 1);
    on_sides();
    // Thumb dips under the lid's edge, on the two short ends
    for (s = [1, -1]) scale([s, 1, 1]) translate([out_x/2, 0, seam_z]) rotate([90, 0, 0])
      linear_extrude(24, center = true) polygon([[-1.1, 0], [0.1, -2.6], [1, -2.6], [1, 1], [-1.1, 1]]);
    if (push_hole > 0) for (s = [1, -1])
      translate([s*(pile_w + divider_t)/2, 0, -1]) cylinder(d = push_hole, h = floor_t + 2);
  }
  translate([-divider_t/2, -in_y/2 - eps, floor_t - eps]) cube([divider_t, in_y + 2*eps, divider_h + eps]);
}
module lid() {
  difference() {
    hull() { slab(wall, seam_z, total_h - edge); slab(wall - edge, total_h - eps, total_h); }
    slab(tongue_t + lid_gap, seam_z - 1, rim_z);
    // Lead-in, so the lid finds the rim
    hull() { slab(tongue_t + lid_gap + 0.4, seam_z - eps, seam_z); slab(tongue_t + lid_gap, seam_z + 0.4, seam_z + 0.4 + eps); }
    bead(click + 0.05, 52, in_y/2 + tongue_t + lid_gap);
    translate([0, 0, total_h - top_depth]) linear_extrude(top_depth + 1) name_top();
  }
}

if (part == "box") box();
if (part == "lid") translate([0, 0, total_h]) rotate([180, 0, 0]) lid();
if (part == "rim_test") translate([0, 0, 4 - seam_z]) intersection() {
  difference() { box(); slab(0, -1, rim_z + 1); }
  translate([-200, -200, seam_z - 4]) cube([400, 400, 50]);
}
module show_box() { color("firebrick") box(); color(paint) intersection() { on_sides(); slab(wall - side_depth + 0.15, 1, seam_z - 3); } }
module show_lid() { color("firebrick") lid(); color(paint) translate([0, 0, total_h - top_depth]) linear_extrude(top_depth - 0.1) name_top(); }
if (part == "assembled") { show_box(); show_lid(); }
if (part == "open") { show_box(); translate([0, 0, 45]) show_lid(); }
if (part == "section") difference() { union() { box(); lid(); } translate([20, -200, -1]) cube([400, 400, 100]); }
