// Umbrella crown, solid caps and fit test
// The first cap had four thin clip legs, and they broke. The caps are now solid.
// Set "part" below, render (F6), then export the STL.
// Every part is drawn the way up it prints. All sizes in mm.

part = "crown";   // [crown, cap, cap_tpu, fit_test, all]

/* [Pole] */
pole_1 = 11.86;    // inside, pair 1 (the walls the pin goes through)
pole_2 = 12.20;    // inside, pair 2
pole_3 = 12.40;    // inside, pair 3
pole_4 = 12.20;    // inside, pair 4
play = 0.15;       // stem is this much smaller than the pole (bigger = looser). 0.30 test print was a little loose
stem_len = 14.4;   // stem length inside the pole
pin_down = 3.7;    // pole edge to the middle of the pin
pin_d = 2.1;       // pin hole (the pin is 1.88)

/* [Crown] */
plate_d = 21.3;
plate_t = 1.4;
fin_h = 6.2;       // the pole edge is assumed to rest on the fin tips
slot_w = 3.0;      // rib slots (the ribs are 2.5 thick)
slot_in = 6.2;     // slots start this far from the centre
slot_angles = [0, 33.5, -33.5, 67, -67];  // repeated on the other side
groove_z = 3.5;    // lower edge of the wire groove above the plate
groove_h = 1.1;    // groove height at its floor
groove_deep = 1.45;
knot_w = 2.2;      // pocket for the wire knot
knot_deep = 2.3;

/* [Cap] */
cap_d = 21.3;
cap_t = 2.2;
post_d = 6.2;      // the hole in the crown is 6.5
bead_d = 7.2;      // TPU cap only: snap bead (bigger grips harder, the groove in the crown is 7.3)
bead_z = 6.8;      // TPU cap only: cap underside to the bead (smaller squeezes the fabric harder)

/* [Hidden] */
$fn = 128;
e = 0.01;
seat_z = plate_t + fin_h;

// Eight-sided pole shape, one size for each pair of walls
module stem_2d() {
  offset(r = 0.4) offset(delta = -0.4)
    intersection() {
      square([pole_1 - play, 40], center = true);
      rotate(45) square([pole_2 - play, 40], center = true);
      rotate(90) square([pole_3 - play, 40], center = true);
      rotate(135) square([pole_4 - play, 40], center = true);
    }
}

// Stem with a 0.8 chamfer on its tip
module stem(len) {
  translate([0, 0, seat_z - e]) linear_extrude(len - 0.8 + e) stem_2d();
  hull() {
    translate([0, 0, seat_z + len - 0.8 - e]) linear_extrude(e) stem_2d();
    translate([0, 0, seat_z + len - e]) linear_extrude(e) offset(delta = -0.8) stem_2d();
  }
}

// Socket for the cap. It stops above the pin, so the pin runs in solid plastic
module socket() {
  rotate_extrude()
    polygon([[0, -e], [3.65 + e, -e], [3.25, 0.4], [3.25, 6], [3.65, 6.4],
             [3.65, 7.4], [3.25, 7.8], [3.25, 8.8], [0, 8.8]]);
}

module pin_hole() {
  translate([0, 0, seat_z + pin_down]) rotate([0, 90, 0])
    cylinder(d = pin_d, h = 60, center = true, $fn = 48);
}

module crown() {
  gr = plate_d / 2 - groove_deep;
  gz = plate_t + groove_z;
  difference() {
    union() {
      cylinder(d = plate_d, h = plate_t);
      difference() {
        cylinder(d = plate_d, h = seat_z);
        // Rib slots
        for (side = [0, 180], a = slot_angles)
          rotate(side + a) translate([slot_in, -slot_w / 2, plate_t])
            cube([10, slot_w, fin_h + 1]);
        // Wire groove, with a sloped roof so it prints without support
        rotate_extrude()
          polygon([[gr, gz], [gr + 4, gz], [gr + 4, gz + groove_h + 4 * 0.48], [gr, gz + groove_h]]);
        // Pocket for the wire knot
        translate([-knot_w / 2, plate_d / 2 - knot_deep, plate_t + 1])
          cube([knot_w, 6, fin_h]);
      }
      stem(stem_len);
    }
    socket();
    pin_hole();
  }
}

// Solid cap that fits the socket in the crown.
// snap = false: for ASA. Plain post with glue rings; solid ASA can't snap in, so it has to be glued.
// snap = true: optional, for TPU only. The bead squeezes through the hole and springs out in the crown's groove.
module cap(snap = false) {
  c = 1.2;  // edge chamfer
  r = post_d / 2;
  cylinder(d1 = cap_d - 2 * c, d2 = cap_d, h = c);
  translate([0, 0, c - e]) cylinder(d = cap_d, h = cap_t - c + e);
  // Ridge that bites the fabric
  translate([0, 0, cap_t - e]) difference() {
    cylinder(d = 18.8, h = 0.4 + e);
    translate([0, 0, -1]) cylinder(d = 16.8, h = 3);
  }
  // Solid post
  difference() {
    translate([0, 0, cap_t]) rotate_extrude()
      difference() {
        if (snap)
          polygon([[0, -0.5], [r + 0.4, -0.5], [r + 0.4, 0], [r, 0.4], [r, bead_z],
                   [bead_d / 2, bead_z + bead_d / 2 - r], [bead_d / 2, 7.7], [2.4, 9.2], [0, 9.2]]);
        else
          polygon([[0, -0.5], [r + 0.4, -0.5], [r + 0.4, 0], [r, 0.4], [r, 8.5], [r - 0.6, 9.1], [0, 9.1]]);
        translate([r + 0.4, 0.4]) circle(r = 0.4, $fn = 48);  // rounded root
        // Rings that hold the glue
        if (!snap) for (z = [2.5, 4.5, 6.5]) translate([r, z]) circle(r = 0.35, $fn = 4);
      }
    // Two small grooves that let trapped air (or extra glue) out
    for (x = [-1, 1]) translate([x * (r + 0.1), 0, cap_t + 1.5]) cylinder(d = 1.2, h = 10, $fn = 24);
    if (snap) for (x = [-1, 1]) translate([x * (r + 0.1) - (x < 0 ? 1.5 : 0), -0.6, cap_t + 1.5]) cube([1.5, 1.2, 10]);
  }
}

// Same stem, pin hole and socket as the crown, but quick to print
module fit_test() {
  difference() {
    union() {
      cylinder(d = 16, h = seat_z);
      stem(10);
    }
    socket();
    pin_hole();
    // Notch that marks the pin side
    translate([7.4, -1, seat_z - 0.8]) cube([1.2, 2, 1.6]);
  }
}

if (part == "crown") crown();
else if (part == "cap") cap();
else if (part == "cap_tpu") cap(snap = true);
else if (part == "fit_test") fit_test();
else {
  crown();
  translate([28, 0, 0]) cap();
  translate([54, 0, 0]) cap(snap = true);
  translate([80, 0, 0]) fit_test();
}
