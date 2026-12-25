// vivo X300 Ultra case + slim camera lid  (v21: ONE-PIECE all-TPU case = Python generator v9 -- gap 8.95, lip 1.2, wall 1.55,
// per-side fit (long sides 0.30, ends 0.15), corner hooks +0.6, open button pockets, no bow, no relief notches; v20: gap 8.85; v19: gap 8.7, lip 1.92, heights from phone_t (cut-case measurements); v18: bow fades out below the lip; v17: chamfered corner guards, lip 2.1; v16: preview fix; v15: flash LED hole in the plate; v14: side walls pre-bowed inwards for grip, rounder edges; v13: flush back -- plate level with a flat TPU border, locked by a 45-degree bevel, no glue; strip plate; v12: split back plate; v11: corner bulges rounded into the faces; v10: 1.4 mm wall, user-aligned buttons/openings, 1.7 lip; v9: easier buttons, lens-style back plate; v8: squeeze fit, 1.5 mm screen lip, rounded edges, slimmer wall; raised button covers + measured openings, reinforced corners, shrinking hex vents, swivel ring holder)
// All dimensions in mm. Measurements and test results: x300_ultra_measurements.md.
//
// ONE-PIECE CASE (case_type = "onepiece", the default since v21): all TPU 95A, one print, back face down, no supports.
//   part = "case"             : the whole case -- back, walls and screen lip in one piece.
//   part = "middle_band_test" : 25 mm slice across the middle (fit check).
//   part = "button_band_test" : 45 mm slice over both buttons.
//   part = "corner_test"      : one corner (bottom corner on the button side).
//   Set "label" (Test pieces section) to engrave a number on the phone side of a test piece's back.
//   Orca: filament "X300 Case - TPU 95A", process "X300 Case - TPU fuzzy 0.16mm" (known-good presets). Print the case alone.
//
// TWO-PART CASE (case_type = "two_part", older design kept for reference). Parts, printed separately:
//   part = "bumper"     : TPU 95A. Edges, corners, front lip, back rim. Back rim down on the bed.
//   part = "back_plate" : PETG. Rigid back with the camera hole.
//                         plate_pattern = "strip" / "split" / "lens" / "plain": printed outer face down (textured matte finish).
//                         plate_pattern = "hex_vent": printed phone side down, pattern up.
//   part = "lid"        : TPU 95A. Plain push-on cap (no tab, mountain line engraved on the roof) that grips the camera module. Roof down.
//   part = "turntable"  : PETG. 360-degree swivel base for the ring (ring_swivel = true). Small end down.
//                         Rests on a 45-degree seat in the plate, 0.3 mm clear of the phone (never touches it).
//                         It carries the metal-plate boss and the hinge blocks.
//   part = "retainer"   : PETG. Flat ring that drops into the socket over the turntable's edge.
//                         Glue it to the plate (super glue) with the turntable in place.
//   part = "ring"       : PETG. Fold-out finger ring / kickstand (ring_holder = true). Flat on the bed.
//                         Hinge pin: a piece of 1.75 mm filament through the hinge blocks and the ring.
//                         Stick a thin metal plate (magnetic mounts) into the recess on the round boss.
//   part = "assembled"  : cutaway view of everything on a phone dummy (viewing only).
//
// Assembly (flush_back = true): drop the plate into the bumper from the inside (screen side), phone side up.
// Its 45-degree edge seats on the matching bevel of the flat TPU border, outer faces level. Then fit the phone,
// which holds the plate in. No glue.
//
// To pick a part: Window -> Customizer -> "part" drop-down, or edit the line below.
// Phone coordinates: phone centred, top edge = +Y, z = 0 on the back glass, screen at +z,
// camera module sticks out towards -z.

/* [What to show / print] */
part = "assembled";  // [assembled, case, middle_band_test, button_band_test, corner_test, lid, bumper, back_plate, turntable, retainer, ring]
case_type = "onepiece";  // [onepiece, two_part]  onepiece = parts "case" / tests; two_part = parts "bumper" + "back_plate"

/* [Phone (measured + tests)] */
cav_w   = 76.7;    // 77 x 162.98 reduced 0.15 per side (template test)
cav_l   = 162.68;
cav_r   = 7.85;    // corner radius
gap_t   = 8.95;    // height under the screen lip (prints ~0.15 low -> ~8.8 for the 8.65 phone; 8.85 was too low)
phone_t = 8.65;    // measured phone thickness (button/port heights are taken from its screen face)
mod_from_top = 5.9;
mod_body_d   = 62.15;
mod_h        = 7.9;
phone_l_nom  = 162.98;

/* [Back plate (PETG)] */
plate_t   = 1.2;
groove_d  = 0.6;    // groove depth into the bumper wall (v10: 0.8 -> 0.6 for the 1.4 mm wall; plate shrinks with it)
plate_clr = 0.15;   // plate edge clearance in the groove
cam_hole  = 63.5;   // clears the module's 63 mm base lip

/* [Back plate pattern] */
flush_back    = true;        // v13: plate outer face level with a flat TPU border, bevel-locked (false = old groove + back rim)
border_in     = 1.6;         // plate edge on the outer face sits this far inside the phone outline
plate_fit     = 0.05;        // horizontal gap between the plate bevel and the TPU bevel
wall          = 1.55;        // TPU wall, phone outline -> outside (one-piece and flush_back); v9: 1.25 real wall on the long sides
plate_pattern = "strip";     // [strip, split, lens, hex_vent, plain]  strip = grooved strip on one side, rest plain (bed texture)

/* [Flash LED (seen from the back: top-left corner)] */
led_from_top  = 6.1;  // LED top edge from the phone's top edge (moved down 1.1 after the test print)
led_from_left = 6;    // LED left edge from the phone's left edge (seen from the back)
led_w = 3;  led_h = 10;     // LED size, standing vertically
led_clr   = 0.5;      // hole clearance on the phone side ...
led_flare = 0.7;      // ... widening by this much per side at the outer face (keeps the flash beam clear)

/* [Strip back plate (plate_pattern = "strip"), as seen from the back] */
strip_side    = "left";      // [left, right]
strip_w       = 23;          // strip width, from the plate's visible edge
strip_engrave = 0.4;  strip_groove = 0.8;  strip_pitch = 1.2;   // grooves like the lid's band
strip_margin  = 1.0;         // grooves stop this far from the plate edge ...
strip_cam_gap = 1.0;         // ... and from the camera hole

/* [Split back plate (plate_pattern = "split"), as seen from the back] */
split_engrave   = 0.4;    // engraving depth into the outer face
split_line_w    = 0.8;    // the dividing line
split_plain_side = "left";  // [left, right] side of the plain strip (seen from the back)
split_plain_w   = 23;     // plain strip width (line this far in from the visible edge)
grain_pitch     = 2.5;    // leather grain: dimple spacing ...
grain_jitter    = 0.3;    // ... random shift
grain_r         = [0.45, 0.6];   // dimple radius range
grain_gap_line  = 1.2;  grain_gap_edge = 0.8;  grain_gap_cam = 2.0;
grain_seed      = 7;

/* [Lens back plate (plate_pattern = "lens")] */
lens_engrave  = 0.4;              // engraving depth into the outer face
knurl_r       = [32.75, 35.75];   // knurled ring around the camera hole (radius)
knurl_count   = 120;
knurl_groove  = 0.8;              // groove width
tick_r0       = 37;               // scale ticks start radius ...
tick_short    = 1.8;  tick_long = 3.0;  tick_wd = 0.7;
tick_span     = 60;   tick_step = 6;    tick_long_every = 3;   // degrees either side of straight down
slot_h        = 1.4;  slot_pitch = 3.0;  // grip slots (through, also vents)
slot_x        = [2.5, 30];        // each row: two slots from x = 2.5 to 30 either side of the centre line
slot_from_top = 95.5;             // first row (distance from the phone's top edge)
slot_to_top   = 153.5;            // last row no further than this (20 rows)
vent_layout   = "shrink";    // [shrink, gradient, full]  shrink = holes everywhere, smaller towards the bottom; gradient = holes -> raised hexes -> smooth; full = same size everywhere
shrink_full_to = 75;         // shrink: full-size holes down to here (distance from the top edge) ...
shrink_to      = 158;        // ... then shrinking to hole_min by here
hole_max  = 4.0;    // hex vent hole size across flats (near the camera)
hole_min  = 1.6;    // smallest vent hole
web       = 1.2;    // PETG between neighbouring holes
full_to   = 80;     // full-size holes down to this distance from the phone's top edge
holes_to  = 110;    // holes shrink until here, then raised hexes start
bump_max  = 3.0;    // raised hex size where they start
bump_min  = 1.4;    // ... and where they end
bumps_to  = 135;    // smooth below this (room for a ring holder)
bump_h    = 0.5;    // stays below the bumper's back rim (0.85 proud of the plate)
edge_keep = 3.5;    // pattern stays this far inside the phone outline
cam_keep  = 2.0;    // solid ring around the camera hole

/* [Ring holder (PETG)] */
ring_holder  = false;    // on hold (printed ring too flexible)
ring_swivel  = true;     // ring holder on a 360-degree turntable set into the plate
view_turn    = 30;       // turntable angle in the assembled view (viewing only)
ring_from_top = 112;     // ring centre, distance from the phone's top edge
metal_d      = 30;       // stick-on metal plate diameter (round) ...
metal_t      = 0.6;      // ... and thickness
boss_wall    = 1.2;      // boss wall around the metal plate
boss_h       = 1.6;      // boss height above the plate's outer face (= ring thickness)
ring_clr     = 0.6;      // gap between the folded ring and the boss
ring_w       = 4.0;      // ring band width
ring_tab     = 2.0;      // ring edge -> hinge axis
hinge_kw     = 8;        // hinge tube length on the ring
ear_w        = 3;        // hinge blocks
ear_gap      = 0.4;
barrel_r     = 1.6;
ear_hole_d   = 1.9;      // 1.75 mm filament pin: free in the blocks ...
ring_hole_d  = 1.8;      // ... snug in the ring, so it stays at any angle
axis_above   = 1.125;    // hinge axis height above the plate's outer face
island_margin = 2.0;     // no vents this close to the ring holder
tt_bot       = 0.3;      // turntable bottom above the plate's phone side (stays clear of the phone)
seat_z0      = 0.35;     // 45-degree seat in the plate starts here ...
seat_h       = 0.6;      // ... and rises this much
tt_clr_r     = 0.3;      // turntable radial clearance where it isn't seated
tt_gap_top   = 0.15;     // gap between the turntable top and the retainer
lip_over     = 1.8;      // retainer overlap on the turntable edge
ret_t        = 0.8;      // retainer thickness (below the bumper rim's 0.85)
ret_land     = 3.0;      // retainer glue land on the plate
sock_clr     = 0.2;      // socket wall around the retainer
sock_w       = 0.8;

/* [Bumper (TPU)] */
behind      = 0.8;  // TPU behind the groove (outside = groove_d + behind from the phone outline)
squeeze     = 0.25; // bumper inner surface sits this far inside the phone outline (stretch fit, more = tighter)
flange_t    = 0.8;  // back rim under the plate edge
flange_w    = 2.0;
lip_t       = 1.2;  // front lip over the screen edge (v9: 1.2, ~70% stiffer than 1.0; stands 1.5 above the screen)
lip_w       = 1.92; // overlap over the screen edge (prints ~0.18 longer -> ~2.1, factory case 72.5 between the lips)
edge_rf     = 1.35; // front outer edge radius (keep below wall)
edge_rb     = 1.4;  // back outer edge radius (ends in a 45-degree chamfer at the bed)
side_bow    = 0;    // (two-part only; tested and dropped: straightening the bow lifts the lip) left/right walls bow inwards this much at the middle (cosine to 0 at the corners);
                    // the phone straightens them, so they press on its sides. 0 = straight walls.
bow_ramp    = 2.0;  // the bow fades in over this height above the back glass (plate seat stays straight)
bow_top     = 2.0;  // ... and fades out over this height below the screen lip (lip line stays straight)
bow_step    = 3;    // slice length used to build the bow (smaller = smoother, slower)
/* [Buttons (right side, seen from the screen)] */
btn_from_screen = 4.64;               // button centre measured from the screen surface
btn_h      = 4;                       // button height across the edge
buttons    = [[30.5, 20], [56, 13]];  // [start from the top edge, length]: volume, power
pad_h      = 0.6;    // raised cover on the outside (45-degree ends)
pad_ext    = 0.25;   // cover extends past the button along the edge ...
pad_zext   = 0.2;    // ... and across it
pocket_in  = 1.0;    // pocket inside the wall over each button (keeps the wall off the button)
pocket_ext = 1.5;    // pocket margin around the button, along the edge
pocket_ext_z = 1.2;  // ... and across it
flex_t     = 0.4;    // thin flexible ring around each raised cover (cover itself stays thick)
nub_d      = 0.6;    // inner pressing pad stops this far from the phone frame
nub_shrink = 1.0;    // pressing pad is this much shorter than the button at each end
nub_hh     = 1.0;    // half-height of the pressing pad
nub_on     = false;  // v21: no pressing pad (it pushed the buttons) -- the full pocket_in over each button stays free

/* [One-piece fit (case_type = "onepiece")] */
clr_long   = 0.30;   // inner wall offset from the phone outline on the long (left/right) sides: ~0.2 mm free per side printed
clr_short  = 0.15;   // ... on the short (top/bottom) ends: snug there; blended round the corners
corner_lip = 0.6;    // screen lip this much wider at the middle of each corner ("corner hooks")
arc_step   = 2;      // degrees per point on the corner arcs of the inner outlines

/* [Test pieces (one-piece)] */
band_y         = [-12.5, 12.5];  // middle_band_test: y range (0 = middle of the phone)
button_band_y  = [9, 54];        // button_band_test: covers both buttons
corner_test_xy = [27, -45];      // corner_test: x > 27 and y < -45
label      = "";     // text engraved on the phone side of a test piece's back, e.g. "3" ("" = none)
label_size = 5;
label_d    = 0.3;    // engraving depth

/* [Port and microphone openings] */
// [edge (-1 bottom, +1 top), x from, x to, z from, z to]; x = 0 at the phone's centre line, +x = right seen from the screen
port_zc = phone_t - btn_from_screen;  // ports and mics are centred at the same height as the buttons
openings = [
    [-1,  -6.5,   6.5, 0.9,           7.4],             // USB-C incl. the cable plug body (13 x 6.5)
    [-1, -10.2,  -8.2, port_zc - 1,   port_zc + 1],     // mic hole left of USB (centre -9.19)
    [-1,   8.0, 26.0, port_zc - 1.5, port_zc + 1.5],   // mic + speaker holes right of USB (aligned on the phone)
    [ 1, -19, -11.2, port_zc - 1,   port_zc + 1]      // top mic group (6.86 wide, starts ~20 from the left edge)
];

/* [Corner protection] */
corner_extra = 0.8;          // extra TPU outside each corner (0 = off)
corner_style = "block";      // [block, round]  block = square guards with a big 45-degree cut on the outer corner
block_len    = 4.0;          // guard runs this far along each side past the start of the corner curve
corner_cut   = 6.0;          // 45-degree cut on the guard's outer corner (leg length)
pocket_d     = [0.8, 1.4];   // sealed air pocket inside each corner wall (distance out from the phone)
pocket_z     = [1.2, 7.35];  // pocket height range (above the back glass)
pocket_ang   = [10, 80];     // pocket spans these degrees of each 90-degree corner

/* [Lid (TPU)] */
lid_bore   = 61.80; // v2: tighter (61.95 medium test cap was too loose); smaller = tighter
lid_wall   = 1.0;
lid_skirt  = 1.5;   // skirt stops 1.5 out from the back glass (0.3 clear of the plate)
lid_gap    = 0.5;   // air above the module
lid_roof   = 1.5;   // thicker top for protection (was 1.0)
lid_leadin = 0.4;
engrave    = 0.4;   // roof engraving depth
line_w     = 0.8;   // engraved line width (2 nozzle widths)
ring_from_edge = 5; // outer band starts this far in from the lid's outer edge ...
band_n = 4;  band_pitch = 1.2;   // ... filled with concentric grooves (line_w wide)
mountains  = [[-26, -7], [-18, 0], [-14.5, -3], [-7, 9], [-3.5, 4.5], [0.5, 7.5],
              [6, 0], [10.5, 4], [15.5, -1.5], [19.5, 1], [26, -7]];   // ridge line on the roof (seen from outside); ends meet the circle

$fn = 120;

d_out  = (case_type == "onepiece" || flush_back) ? wall : groove_d + behind;
gz0    = -plate_t - 0.05;      // groove band (flush_back = false only)
gz1    = 0.05;
z_bot  = (case_type == "onepiece" || flush_back) ? -plate_t : gz0 - flange_t;
z_top  = gap_t + lip_t;
d_plate = groove_d - plate_clr;
mod_cy = phone_l_nom/2 - (mod_from_top + mod_body_d/2);

echo(str("Case outside: ", cav_w + 2*d_out, " x ", cav_l + 2*d_out, " x ", z_top - z_bot, " mm across the sides; ",
          cav_w + 2*(d_out + corner_extra), " x ", cav_l + 2*(d_out + corner_extra), " mm over the corner guards"));
echo(str("Corners: +", corner_extra, " mm outside, with a sealed air pocket in each"));
echo(flush_back ? str("Plate (bevelled): outer face ", cav_w - 2*(border_in + plate_fit), " x ", cav_l - 2*(border_in + plate_fit),
                       ", phone side ", cav_w - 2*(border_in + plate_fit) + 2*plate_t, " x ", cav_l - 2*(border_in + plate_fit) + 2*plate_t, " x ", plate_t, " mm")
                 : str("Plate: ", cav_w + 2*d_plate, " x ", cav_l + 2*d_plate, " x ", plate_t, " mm"));
echo(str("Lid OD: ", lid_bore + 2*lid_wall, " mm, lid top ", mod_h + lid_gap + lid_roof, " mm out from the back glass"));

// outline of the phone cavity grown by d (d < 0 shrinks it)
module rr(d) offset(r = cav_r + d) square([cav_w - 2*cav_r, cav_l - 2*cav_r], center = true);
module ring(d0, d1, z0, z1) translate([0, 0, z0]) linear_extrude(z1 - z0) difference() { rr(d1); rr(d0); }
module slab(d, z0, z1) translate([0, 0, z0]) linear_extrude(z1 - z0) rr(d);

corners = [[ 1,  1,   0], [-1,  1,  90], [-1, -1, 180], [ 1, -1, 270]];   // x sign, y sign, start angle

// outside outline: normal wall plus a circle around each corner centre (corner bulge)
module outer2d() {
    a = cav_w/2 - cav_r;  b = cav_l/2 - cav_r;
    union() {
        rr(d_out);
        if (corner_extra > 0)
            for (c = corners) translate([c[0]*a, c[1]*b])
                if (corner_style == "block") scale([c[0], c[1]]) corner_block(0);
                else circle(r = cav_r + d_out + corner_extra);
    }
}
// corner guard (corner-local, +x/+y quadrant), shrunk by inset for the rounded front/back edges
module corner_block(inset) offset(delta = -inset) {
    wo = cav_r + d_out;  bo = wo + corner_extra;  l0 = -block_len;  ce = corner_extra;
    polygon([[l0 - ce - 1, 0], [l0 - ce - 1, wo], [l0 - ce, wo], [l0, bo], [bo - corner_cut, bo], [bo, bo - corner_cut],
             [bo, l0], [wo, l0 - ce], [wo, l0 - ce - 1], [0, l0 - ce - 1]]);
}
module oring(d0, z0, z1) translate([0, 0, z0]) linear_extrude(z1 - z0) difference() { outer2d(); rr(d0); }

module corner_pockets() {
    a = cav_w/2 - cav_r;  b = cav_l/2 - cav_r;
    if (corner_extra > 0)
        for (c = corners)
            translate([c[0]*a, c[1]*b, pocket_z[0]]) rotate([0, 0, c[2] + pocket_ang[0]])
                rotate_extrude(angle = pocket_ang[1] - pocket_ang[0])
                    translate([cav_r + pocket_d[0], 0]) square([pocket_d[1] - pocket_d[0], pocket_z[1] - pocket_z[0]]);
}

// rounded outer edges: how far the outside is pulled in at height z
// (front: radius edge_rf; back: radius edge_rb down to 45 degrees, then a 45-degree chamfer to the bed)
// (the corner bulges use rf/rb + corner_extra, so they blend into the front and back faces)
function edge_inset(z, rf = edge_rf, rb = edge_rb) =
    let(zf = z - (z_top - rf), zb = (z_bot + rb) - z, z45 = rb*(1 - sqrt(0.5)))
    zf > 0 ? rf - sqrt(max(rf*rf - zf*zf, 0))
  : zb > 0 ? ((z - z_bot) >= z45 ? rb - sqrt(max(rb*rb - zb*zb, 0)) : z45 + (z45 - (z - z_bot)))
  : 0;

// one 0.1 mm slice of the rounded outside at height zm
module edge_slice(zm) {
    a = cav_w/2 - cav_r;  b = cav_l/2 - cav_r;
    offset(r = -edge_inset(zm)) rr(d_out);
    if (corner_extra > 0) for (c = corners)
        translate([c[0]*a, c[1]*b])
            if (corner_style == "block") scale([c[0], c[1]]) corner_block(edge_inset(zm, edge_rf + corner_extra, edge_rb + corner_extra));
            else circle(r = cav_r + d_out + corner_extra - edge_inset(zm, edge_rf + corner_extra, edge_rb + corner_extra));
}

// trims the outside of the bumper to the rounded edge profile (0.1 mm slices)
module edge_envelope() {
    st = 0.1;
    rb = edge_rb + corner_extra;  rf = edge_rf + corner_extra;
    translate([-100, -200, z_bot + rb]) cube([200, 400, (z_top - rf) - (z_bot + rb)]);
    for (zz = [z_bot : st : z_bot + rb - st/2])
        translate([0, 0, zz]) linear_extrude(st + 0.001) edge_slice(zz + st/2);
    for (zz = [z_top - rf : st : z_top - st/2])
        translate([0, 0, zz - 0.001]) linear_extrude(st + 0.001) edge_slice(zz + st/2);
}

// bumper with the long side walls pre-bowed inwards (built from short slices of the straight bumper)
function bow_at(y) = side_bow * cos(90 * y / (cav_l/2 - cav_r));
// render() turns the bumper into one cached mesh, so F5 preview doesn't try to expand
// the ~200 slice intersections of the bow into a CSG tree (that aborted at 200000 elements).
module bumper() render(convexity = 6) bumper_bowed();
module bumper_bowed() {
    b = cav_l/2 - cav_r;
    if (side_bow <= 0) bumper_body();
    else {
        difference() {                                   // everything except the long walls above the back glass
            bumper_body();
            for (sx = [-1, 1]) translate([sx > 0 ? 0 : -100, -b, 0]) cube([100, 2*b, gap_t]);
        }
        n = ceil(2*b / bow_step);
        for (i = [0 : n - 1], sx = [-1, 1]) {
            y0 = -b + i*2*b/n;  y1 = y0 + 2*b/n;  k = bow_at((y0 + y1)/2);
            box_x = sx > 0 ? 0 : -100;
            intersection() {                             // fade-in: shear from 0 at z = 0 to k at bow_ramp
                multmatrix([[1, 0, -sx*k/bow_ramp, 0], [0, 1, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]]) bumper_body();
                translate([box_x, y0 - 0.005, 0]) cube([100, y1 - y0 + 0.01, bow_ramp]);
            }
            intersection() {                             // full bow in the middle of the wall height
                translate([-sx*k, 0, 0]) bumper_body();
                translate([box_x, y0 - 0.005, bow_ramp - 0.001]) cube([100, y1 - y0 + 0.01, gap_t - bow_top - bow_ramp + 0.002]);
            }
            intersection() {                             // fade-out: shear from k at gap_t - bow_top back to 0 at the lip
                multmatrix([[1, 0, sx*k/bow_top, -sx*k*gap_t/bow_top], [0, 1, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]]) bumper_body();
                translate([box_x, y0 - 0.005, gap_t - bow_top]) cube([100, y1 - y0 + 0.01, bow_top]);
            }
        }
    }
}

module bumper_body() render(convexity = 6) bumper_body_csg();
module bumper_body_csg() {
    a = cav_w/2 - cav_r;  b = cav_l/2 - cav_r;
    btn_zc = phone_t - btn_from_screen;
    union() {
        intersection() {
        edge_envelope();
        difference() {
            union() {
                oring(-squeeze, flush_back ? 0 : gz0, z_top);   // wall (squeezes the phone)
                if (flush_back) translate([0, 0, z_bot]) linear_extrude(plate_t) outer2d();   // flat back border (bevel cut below)
                else oring(-flange_w, z_bot, gz0);          // back rim
                oring(-lip_w, gap_t, z_top);                // front lip
                for (bt = buttons) {                        // raised button covers
                    y1 = phone_l_nom/2 - bt[0];  y0 = y1 - bt[1];
                    translate([cav_w/2 + d_out - 0.01, 0, btn_zc - btn_h/2 - pad_zext]) hull() {
                        translate([0, y0 - pad_ext - pad_h, 0]) cube([0.01, (y1 - y0) + 2*(pad_ext + pad_h), btn_h + 2*pad_zext]);
                        translate([pad_h, y0 - pad_ext, 0])     cube([0.01, (y1 - y0) + 2*pad_ext, btn_h + 2*pad_zext]);
                    }
                }
            }
            if (flush_back)                                 // 45-degree bevel seat for the plate
                hull() {
                    translate([0, 0, z_bot - 0.01]) linear_extrude(0.01) rr(-border_in);
                    translate([0, 0, 0.001]) linear_extrude(0.01) rr(-border_in + plate_t + 0.011);
                }
            else {
                slab(groove_d, gz0, gz1);                   // groove for the plate edge
                for (i = [0 : round((groove_d + squeeze)/0.2) - 1])   // 45-degree stepped ramp above it
                    slab(groove_d - 0.2*(i + 1), gz1 + 0.2*i, gz1 + 0.2*(i + 1));
            }
            corner_pockets();                               // sealed air cushions
            for (o = openings)                              // ports and microphones
                if (o[0] < 0) translate([o[1], -cav_l/2 - 10, o[3]]) cube([o[2] - o[1], 10 + cav_l/2 - b, o[4] - o[3]]);
                else          translate([o[1], b, o[3]])              cube([o[2] - o[1], 10 + cav_l/2 - b, o[4] - o[3]]);
            for (bt = buttons) {                            // pocket behind each cover
                y1 = phone_l_nom/2 - bt[0];  y0 = y1 - bt[1];
                translate([cav_w/2 - squeeze - 0.01, y0 - pocket_ext, btn_zc - btn_h/2 - pocket_ext_z])
                    cube([pocket_in + squeeze + 0.01, (y1 - y0) + 2*pocket_ext, btn_h + 2*pocket_ext_z]);
                difference() {                              // flexible ring: wall thinned to flex_t around the cover
                    translate([cav_w/2 - squeeze - 0.01, y0 - pocket_ext, btn_zc - btn_h/2 - pocket_ext_z])
                        cube([d_out - flex_t + squeeze + 0.01, (y1 - y0) + 2*pocket_ext, btn_h + 2*pocket_ext_z]);
                    translate([cav_w/2 - squeeze - 1, y0 - pad_ext, btn_zc - btn_h/2 - pad_zext])
                        cube([d_out + 2, (y1 - y0) + 2*pad_ext, btn_h + 2*pad_zext]);
                }
            }
        }
        }
        if (nub_on) for (bt = buttons) {                    // pressing pad inside each pocket
            y1 = phone_l_nom/2 - bt[0];  y0 = y1 - bt[1];
            translate([cav_w/2 + nub_d, y0 + nub_shrink, btn_zc - nub_hh])
                cube([pocket_in - nub_d + 0.01, (y1 - y0) - 2*nub_shrink, 2*nub_hh]);
        }
    }
}

// ---------- one-piece case (case_type = "onepiece") = Python make_x300u_monolith.py v9 ----------
// Inner outlines whose offset from the phone outline changes round the corners. t = direction of the outline's normal
// (0 = right side, 90 = top); nx2 = cos^2(t) = 1 on the long sides, 0 on the short ends, blended on the corner arcs.
function nx2(t) = pow(cos(t), 2);
function op_off(kind, t) = kind == 0 ? clr_short + (clr_long - clr_short)*nx2(t)     // 0: phone cavity (per-side fit)
                                     : -(lip_w + corner_lip*abs(sin(2*t)));          // 1: opening inside the screen lip
module op_outline(kind) {
    a = cav_w/2 - cav_r;  b = cav_l/2 - cav_r;  n = round(90/arc_step);
    polygon([for (c = corners, i = [0 : n]) let(t = c[2] + 90*i/n, r = cav_r + op_off(kind, t))
             [c[0]*a + r*cos(t), c[1]*b + r*sin(t)]]);
}

module onepiece() render(convexity = 6) onepiece_csg();
module onepiece_csg() {
    b = cav_l/2 - cav_r;
    btn_zc = phone_t - btn_from_screen;
    pk = 1;   // button pockets start this far inside the phone outline (open cavity), so they always cut through the wall
    union() {
        intersection() {
            edge_envelope();                                // rounded front/back edges
            difference() {
                union() {
                    translate([0, 0, z_bot]) linear_extrude(z_top - z_bot) outer2d();   // solid block: back + walls + lip
                    for (bt = buttons) {                    // raised button covers
                        y1 = phone_l_nom/2 - bt[0];  y0 = y1 - bt[1];
                        translate([cav_w/2 + d_out - 0.01, 0, btn_zc - btn_h/2 - pad_zext]) hull() {
                            translate([0, y0 - pad_ext - pad_h, 0]) cube([0.01, (y1 - y0) + 2*(pad_ext + pad_h), btn_h + 2*pad_zext]);
                            translate([pad_h, y0 - pad_ext, 0])     cube([0.01, (y1 - y0) + 2*pad_ext, btn_h + 2*pad_zext]);
                        }
                    }
                }
                linear_extrude(gap_t) op_outline(0);                                        // phone cavity
                translate([0, 0, gap_t - 0.01]) linear_extrude(z_top - gap_t + 1) op_outline(1);   // opening inside the lip
                translate([0, mod_cy, z_bot - 1]) cylinder(d = cam_hole, h = 1 - z_bot + 0.01);     // camera
                mirror([0, 0, 1]) led_hole();               // flash LED, wider towards the outer face
                if (plate_pattern == "strip")               // grooved strip on the outer (bed) face
                    translate([0, 0, z_bot - 0.01]) linear_extrude(strip_engrave + 0.01) strip_engraving();
                corner_pockets();                           // sealed air cushions in the corner guards
                for (o = openings)                          // ports and microphones
                    if (o[0] < 0) translate([o[1], -cav_l/2 - 10, o[3]]) cube([o[2] - o[1], 10 + cav_l/2 - b, o[4] - o[3]]);
                    else          translate([o[1], b, o[3]])              cube([o[2] - o[1], 10 + cav_l/2 - b, o[4] - o[3]]);
                for (bt = buttons) {                        // pocket behind each cover
                    y1 = phone_l_nom/2 - bt[0];  y0 = y1 - bt[1];
                    translate([cav_w/2 - pk - 0.01, y0 - pocket_ext, btn_zc - btn_h/2 - pocket_ext_z])
                        cube([pocket_in + pk + 0.01, (y1 - y0) + 2*pocket_ext, btn_h + 2*pocket_ext_z]);
                    difference() {                          // flexible ring: wall thinned to flex_t around the cover
                        translate([cav_w/2 - pk - 0.01, y0 - pocket_ext, btn_zc - btn_h/2 - pocket_ext_z])
                            cube([d_out - flex_t + pk + 0.01, (y1 - y0) + 2*pocket_ext, btn_h + 2*pocket_ext_z]);
                        translate([cav_w/2 - pk - 1, y0 - pad_ext, btn_zc - btn_h/2 - pad_zext])
                            cube([d_out + pk + 2, (y1 - y0) + 2*pad_ext, btn_h + 2*pad_zext]);
                    }
                }
            }
        }
        if (nub_on) for (bt = buttons) {                    // optional pressing pad inside each pocket
            y1 = phone_l_nom/2 - bt[0];  y0 = y1 - bt[1];
            translate([cav_w/2 + nub_d, y0 + nub_shrink, btn_zc - nub_hh])
                cube([pocket_in - nub_d + 0.01, (y1 - y0) - 2*nub_shrink, 2*nub_hh]);
        }
    }
}

// test pieces cut from the one-piece case; the label is engraved into the phone side of the back
module test_piece(kind) {
    lp = kind == "band" ? [-20, (band_y[0] + band_y[1])/2] : kind == "buttons" ? [-24, 18] : [33, -60];
    render(convexity = 6) difference() {
        intersection() {
            onepiece();
            if (kind == "band")         translate([-100, band_y[0], -50]) cube([200, band_y[1] - band_y[0], 100]);
            else if (kind == "buttons") translate([-100, button_band_y[0], -50]) cube([200, button_band_y[1] - button_band_y[0], 100]);
            else                        translate([corner_test_xy[0], -200, -50]) cube([100, 200 + corner_test_xy[1], 100]);
        }
        if (label != "")
            translate([lp[0], lp[1], -label_d]) linear_extrude(label_d + 0.01)
                text(label, size = kind == "corner" ? min(label_size, 4) : label_size, halign = "center", valign = "center");
    }
}

// signed distance from the phone cavity outline (negative = inside)
function off_d(x, y) = let(a = cav_w/2 - cav_r, b = cav_l/2 - cav_r, qx = abs(x) - a, qy = abs(y) - b)
    norm([max(qx, 0), max(qy, 0)]) + min(max(qx, qy), 0) - cav_r;

// 2D hexes of one kind ("hole" or "bump") for the hex-vent gradient
module hexvent(kind) {
    pitch = hole_max + web;
    rows = floor(200 / (pitch*sqrt(3)/2)) + 2;
    cols = floor(100 / pitch) + 2;
    for (j = [-rows : rows], i = [-cols : cols]) {
        cy = mod_cy + j*pitch*sqrt(3)/2;
        cx = i*pitch + ((j % 2 != 0) ? pitch/2 : 0);
        t  = phone_l_nom/2 - cy;                    // distance from the top edge
        ft = vent_layout == "full" ? 9999 : vent_layout == "shrink" ? shrink_full_to : full_to;
        ht = vent_layout == "full" ? 9999 : vent_layout == "shrink" ? shrink_to : holes_to;
        bt = vent_layout == "full" ? 9999 : vent_layout == "shrink" ? shrink_to : bumps_to;
        k  = t < ht ? "hole" : (t < bt ? "bump" : "none");
        sz = t < ft ? hole_max
           : t < ht ? hole_max + (hole_min - hole_max)*(t - ft)/(ht - ft)
           : bump_max + (bump_min - bump_max)*(t - ht)/(bt - ht);
        rc = sz/sqrt(3);
        if (k == kind && off_d(cx, cy) + rc <= -edge_keep && norm([cx, cy - mod_cy]) >= cam_hole/2 + cam_keep + rc
            && !(ring_holder && in_island(cx, cy, rc + 0.5)))
            translate([cx, cy]) rotate(30) circle(r = rc, $fn = 6);
    }
}

// ---------- ring holder geometry ----------
ring_cy  = phone_l_nom/2 - ring_from_top;
rec_d    = metal_d + 0.2;
rec_h    = metal_t + 0.1;
boss_d   = rec_d + 2*boss_wall;
r_ri     = boss_d/2 + ring_clr;
r_ro     = r_ri + ring_w;
axis_y   = ring_cy - (r_ro + ring_tab);
ear_x0   = hinge_kw/2 + ear_gap;
ear_x1   = ear_x0 + ear_w;
axis_r   = r_ro + ring_tab;
r_hinge  = norm([ear_x1, axis_r + barrel_r]);    // furthest point of the hinge blocks
r_lip    = r_hinge + 0.6;                         // retainer inner edge
r_tt     = r_lip + lip_over;                      // turntable top radius
r_b      = r_tt + tt_clr_r;                       // plate hole, upper part
r_a      = r_b - seat_h;                          // plate hole, lower part (seat start)
r_hub    = r_a - tt_clr_r;                        // turntable hub
r_ret    = r_b + ret_land;
r_sock0  = r_ret + sock_clr;
r_sock1  = r_sock0 + sock_w;
tt_top   = plate_t - tt_gap_top;
function in_island(x, y, pad) =
    ring_swivel ? norm([x, y - ring_cy]) < r_sock1 + island_margin + pad
    : (norm([x, y - ring_cy]) < r_ro + island_margin + pad
       || (abs(x) < ear_x1 + 1.5 + pad && y > axis_y - barrel_r - 1.5 - pad && y < ring_cy));

// boss (metal-plate recess) + hinge blocks, centred at the origin, standing on z = top; hinge on the -y side
module holder_top(top) {
    translate([0, 0, top - 0.01]) difference() {
        cylinder(d = boss_d, h = boss_h + 0.01);
        translate([0, 0, boss_h + 0.01 - rec_h]) cylinder(d = rec_d, h = rec_h + 1);
    }
    az = top + axis_above;
    for (sx = [-1, 1]) {
        x0 = sx > 0 ? ear_x0 : -ear_x1;
        difference() {
            union() {
                translate([x0, -axis_r - barrel_r, top - 0.01]) cube([ear_w, 2*barrel_r, az - top + 0.01]);
                translate([x0, -axis_r, az]) rotate([0, 90, 0]) cylinder(r = barrel_r, h = ear_w);
            }
            translate([x0 - 1, -axis_r, az]) rotate([0, 90, 0]) cylinder(d = ear_hole_d, h = ear_w + 2);
        }
    }
}
module hinge_slot() translate([-(hinge_kw/2 + 0.3), -axis_r - barrel_r - 0.3]) square([hinge_kw + 0.6, 2*barrel_r + 0.6]);

// swivel base, own print coordinates: hub on the bed (z = 0 here is tt_bot in the plate)
module turntable_part() {
    s0 = seat_z0 - tt_bot;  top = tt_top - tt_bot;
    difference() {
        rotate_extrude() polygon([[0, 0], [r_hub, 0], [r_hub, s0], [r_a, s0], [r_tt, s0 + (r_tt - r_a)], [r_tt, top], [0, top]]);
        translate([0, 0, -1]) linear_extrude(top + 2) hinge_slot();
    }
    holder_top(top);
}

// retaining ring: glued into the socket on the plate, over the turntable's edge
module retainer_part() difference() {
    cylinder(r = r_ret, h = ret_t);
    translate([0, 0, -1]) cylinder(r = r_lip, h = ret_t + 2);
}

// plate in print coordinates: phone side at z = 0, outer face at z = plate_t, features above
module lens_ray(a, r0, r1, w) rotate([0, 0, a]) translate([r0, -w/2]) square([r1 - r0, w]);
module lens_engraving() {
    for (i = [0 : knurl_count - 1]) lens_ray(i*360/knurl_count, knurl_r[0], knurl_r[1], knurl_groove);
    nt = round(tick_span/tick_step);
    for (k = [-nt : nt]) lens_ray(-90 + k*tick_step, tick_r0, tick_r0 + (k % tick_long_every == 0 ? tick_long : tick_short), tick_wd);
}
module lens_slots() {
    y_top = phone_l_nom/2 - slot_from_top;
    for (k = [0 : floor((slot_to_top - slot_from_top)/slot_pitch)]) for (sx = [-1, 1])
        hull() for (x = [slot_x[0] + slot_h/2, slot_x[1] - slot_h/2]) translate([sx*x, y_top - k*slot_pitch]) circle(d = slot_h, $fn = 24);
}

// split plate, phone coordinates (seen from the back, the right side is -x)
split_vis  = cav_w/2 - flange_w;                    // visible half-width inside the bumper's back rim
split_sgn  = split_plain_side == "left" ? 1 : -1;  // seen from the back the left side is +x
split_x    = split_sgn*(split_vis - split_plain_w); // the line
module split_engraving() {
    rc = cam_hole/2 + 1;
    yy = sqrt(max(rc*rc - split_x*split_x, 0));
    y_top = cav_l/2 - flange_w + 1;  y_bot = -y_top;              // line ends hidden under the rim
    segs = abs(split_x) < rc ? [[mod_cy + yy, y_top], [y_bot, mod_cy - yy]] : [[y_bot, y_top]];
    for (sg = segs) translate([split_x - split_line_w/2, sg[0]]) square([split_line_w, sg[1] - sg[0]]);
    rows = floor((cav_l - 2*flange_w) / (grain_pitch*sqrt(3)/2));
    cols = floor((cav_w - 2*flange_w) / grain_pitch) + 1;
    for (j = [0 : rows], i = [0 : cols]) {
        k  = j*1000 + i;
        rj = rands(-grain_jitter, grain_jitter, 2, grain_seed + k);
        r  = rands(grain_r[0], grain_r[1], 1, grain_seed + 50000 + k)[0];
        px = -split_vis + i*grain_pitch + (j % 2 == 1 ? grain_pitch/2 : 0) + rj[0];
        py = -(cav_l/2 - flange_w) + j*grain_pitch*sqrt(3)/2 + rj[1];
        if (split_sgn*(px - split_x) + r <= -(split_line_w/2 + grain_gap_line)
            && off_d(px, py) + r <= -(flange_w + grain_gap_edge)
            && norm([px, py - mod_cy]) - r >= cam_hole/2 + grain_gap_cam)
            translate([px, py]) rotate(rands(0, 45, 1, grain_seed + 90000 + k)[0]) circle(r = r, $fn = 8);
    }
}

module plate_print() render(convexity = 4) difference() {
    plate_print_body();
    if (plate_pattern == "lens")
        translate([0, mod_cy, plate_t - lens_engrave]) linear_extrude(lens_engrave + 0.01) lens_engraving();
    if (plate_pattern == "split")
        translate([0, 0, plate_t - split_engrave]) linear_extrude(split_engrave + 0.01) split_engraving();
    if (plate_pattern == "strip")
        translate([0, 0, plate_t - strip_engrave]) linear_extrude(strip_engrave + 0.01) strip_engraving();
}

// plate blank, print coordinates (phone side z = 0): bevelled for flush_back, straight edge otherwise
module plate_blank() {
    if (flush_back) hull() {
        linear_extrude(0.01) rr(-border_in - plate_fit + plate_t);                       // phone side (larger)
        translate([0, 0, plate_t - 0.01]) linear_extrude(0.01) rr(-border_in - plate_fit);   // outer face
    }
    else linear_extrude(plate_t) rr(d_plate);
}

// flash LED opening, phone coordinates (seen from the back the left side is +x)
led_xc = cav_w/2 - led_from_left - led_w/2;
led_y0 = phone_l_nom/2 - led_from_top - led_h;  led_y1 = phone_l_nom/2 - led_from_top;
module led2d(e) hull() for (y = [led_y0 + led_w/2, led_y1 - led_w/2]) translate([led_xc, y]) circle(r = led_w/2 + e, $fn = 32);
module led_hole() hull() {                         // print coordinates: narrow on the phone side, wider at the outer face
    translate([0, 0, -0.01]) linear_extrude(0.01) led2d(led_clr);
    translate([0, 0, plate_t]) linear_extrude(0.01) led2d(led_clr + led_flare);
}

// grooved strip (seen from the back; the left side is +x)
module strip_engraving() {
    sg   = strip_side == "left" ? 1 : -1;
    edge = cav_w/2 - border_in - plate_fit;
    a = cav_w/2 - cav_r;  b = cav_l/2 - cav_r;
    rin  = cav_r - border_in - plate_fit - strip_margin;
    ylim = cav_l/2 - border_in - plate_fit - strip_margin;
    rc   = cam_hole/2 + strip_cam_gap;
    for (k = [0 : floor((strip_w - strip_groove - strip_margin)/strip_pitch)]) {
        x  = edge - strip_w + strip_groove/2 + k*strip_pitch;
        xo = x + strip_groove/2;  xi = x - strip_groove/2;
        yt = xo <= a ? ylim : b + sqrt(max(rin*rin - (xo - a)*(xo - a), 0));
        yy = xi < rc ? sqrt(rc*rc - xi*xi) : 0;
        segs0 = xi < rc ? [[-yt, min(yt, mod_cy - yy)], [max(-yt, mod_cy + yy), yt]] : [[-yt, yt]];
        lg  = led_clr + led_flare + strip_cam_gap;                     // keep clear of the flash LED opening
        lx0 = sg*led_xc - led_w/2 - lg;  lx1 = sg*led_xc + led_w/2 + lg;
        ly0 = led_y0 - lg;  ly1 = led_y1 + lg;
        segs = (xo > lx0 && xi < lx1)
             ? concat([for (s_ = segs0) [s_[0], min(s_[1], ly0)]], [for (s_ = segs0) [max(s_[0], ly1), s_[1]]])
             : segs0;
        for (s_ = segs) if (s_[1] - s_[0] > 3)                       // skip tiny stubs
            translate([sg > 0 ? xi : -xo, s_[0]]) square([strip_groove, s_[1] - s_[0]]);
    }
}

module plate_print_body() {
    difference() {
        plate_blank();
        translate([0, 0, -1]) linear_extrude(plate_t + 2) plate_holes2d();
        led_hole();
    }
    plate_extras();
}

module plate_holes2d() {
    union() {
        translate([0, mod_cy]) circle(d = cam_hole);
        if (plate_pattern == "hex_vent") hexvent("hole");
        if (plate_pattern == "lens") lens_slots();
        if (ring_holder && ring_swivel) translate([0, ring_cy]) circle(r = r_b);         // turntable opening
        if (ring_holder && !ring_swivel) translate([0, ring_cy]) hinge_slot();          // slot under the ring's hinge tube
    }
}

module plate_extras() {
    if (plate_pattern == "hex_vent")
        translate([0, 0, plate_t - 0.01]) linear_extrude(bump_h + 0.01) hexvent("bump");
    if (ring_holder && ring_swivel) translate([0, ring_cy, 0]) {
        // 45-degree seat the turntable rests on
        rotate_extrude() polygon([[r_a, 0], [r_b + 0.3, 0], [r_b + 0.3, seat_z0 + seat_h], [r_b, seat_z0 + seat_h], [r_a, seat_z0]]);
        // socket wall that locates the glued retainer
        translate([0, 0, plate_t - 0.01]) difference() {
            cylinder(r = r_sock1, h = ret_t + 0.01);
            translate([0, 0, -1]) cylinder(r = r_sock0, h = ret_t + 2);
        }
    }
    if (ring_holder && !ring_swivel) translate([0, ring_cy]) holder_top(plate_t);
}

// modelled in phone coordinates: phone side at z = 0, outer face at z = -plate_t
module back_plate() mirror([0, 0, 1]) plate_print();

// fold-out ring, print coordinates: centre at the origin, flat on z = 0, hinge on the -y side
module ring_part() {
    ay = -(r_ro + ring_tab);
    ty = ay + ring_hole_d/2 + 0.15;              // tab stops short of the pin hole
    linear_extrude(boss_h) difference() {
        union() {
            circle(r = r_ro);
            translate([-hinge_kw/2, ty]) square([hinge_kw, -ty - r_ri + 0.5]);
        }
        circle(r = r_ri);
    }
    intersection() {                              // hinge tube, flat underneath
        translate([0, ay, axis_above]) rotate([0, 90, 0]) difference() {
            cylinder(r = barrel_r, h = hinge_kw, center = true);
            cylinder(d = ring_hole_d, h = hinge_kw + 1, center = true);
        }
        translate([-hinge_kw, ay - 5, 0]) cube([2*hinge_kw, 10, 10]);
    }
}

// lid modelled pointing +z (distances out from the back glass)
module lid_up() render(convexity = 4) difference() { lid_body(); lid_engraving(); }

module lid_body() {
    r_c = lid_bore/2;  r_o = r_c + lid_wall;
    l_ceil = mod_h + lid_gap;  l_top = l_ceil + lid_roof;
    rotate_extrude() polygon([
        [r_c + lid_leadin, lid_skirt], [r_o, lid_skirt], [r_o, l_top], [0, l_top],
        [0, l_ceil], [r_c, l_ceil], [r_c, lid_skirt + lid_leadin]
    ]);
}

// simple mountain-ridge line engraved on the roof
module lid_engraving() {
    l_top = mod_h + lid_gap + lid_roof;
    rc = lid_bore/2 + lid_wall - ring_from_edge;
    translate([0, 0, l_top - engrave]) linear_extrude(engrave + 0.01) {
        for (k = [0 : band_n - 1]) difference() { circle(r = rc + k*band_pitch + line_w/2); circle(r = rc + k*band_pitch - line_w/2); }
        for (i = [0 : len(mountains) - 2])
            hull() { translate(mountains[i]) circle(d = line_w, $fn = 16); translate(mountains[i + 1]) circle(d = line_w, $fn = 16); }
    }
}

module phone_dummy() {
    color("lightsteelblue", 0.6) linear_extrude(gap_t) rr(-0.05);
    color("gray") translate([0, mod_cy, -mod_h]) cylinder(d = mod_body_d, h = mod_h);
}

if (part == "case") translate([0, 0, -z_bot]) onepiece();
else if (part == "middle_band_test") translate([0, 0, -z_bot]) test_piece("band");
else if (part == "button_band_test") translate([0, 0, -z_bot]) test_piece("buttons");
else if (part == "corner_test") translate([0, 0, -z_bot]) test_piece("corner");
else if (part == "bumper") translate([0, 0, -z_bot]) bumper();
else if (part == "back_plate") {
    if (plate_pattern == "hex_vent" || ring_holder) plate_print();         // phone side down, pattern up
    else translate([0, 0, plate_t]) mirror([0, 0, 1]) plate_print();      // plain: outer face down
}
else if (part == "turntable") turntable_part();
else if (part == "retainer") retainer_part();
else if (part == "ring") ring_part();
else if (part == "lid") translate([0, 0, mod_h + lid_gap + lid_roof]) rotate([180, 0, 0]) lid_up();   // roof down, not mirrored
else if (part == "assembled")
    difference() {
        union() {
            if (case_type == "onepiece") color("dimgray") onepiece();
            else { color("dimgray") bumper(); color("royalblue") back_plate(); }
            if (ring_holder) mirror([0, 0, 1]) translate([0, ring_cy, 0]) {
                rotate(ring_swivel ? view_turn : 0) {
                    if (ring_swivel) color("steelblue") translate([0, 0, tt_bot]) turntable_part();
                    color("royalblue") translate([0, 0, ring_swivel ? tt_top : plate_t]) ring_part();
                }
                if (ring_swivel) color("lightsteelblue") translate([0, 0, plate_t]) retainer_part();
            }
            color("orange") translate([0, mod_cy, 0]) mirror([0, 0, 1]) lid_up();
            phone_dummy();
        }
        translate([0, -100, -20]) cube([60, 200, 40]);   // cut away the right half
    }
