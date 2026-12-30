partdown 3
assembly "Horizontal bamboo stick holder" {
  param stick_d = 10 mm in 8..12 mm "Stick diameter"
  param span = 600 mm in 200..1000 mm "Distance between brackets"
  param stick_shown = 900 mm in 300..2000 mm "Stick length shown"

  use bracket = part("bracket.part", copies: 2)
  use cap = part("cap.part", copies: 2)
  use stick = part("stick.part", d: stick_d, length: stick_shown)
  use screw = part("screw.part", copies: 4)
  use clamp_screw = part("clamp_screw.part", copies: 4)
  use nut = part("nut.part", copies: 4)

  // How far a stick holds the two Vs apart
  let apart = stick_d / sin(45 deg)

  frame left_at = place(origin: [-span / 2, 0, 0], z: [0, 0, 1], x: [1, 0, 0])
  frame right_at = place(origin: [span / 2, 0, 0], z: [0, 0, 1], x: [1, 0, 0])
  frame stick_at = place(origin: [0, -bracket.seat - apart / 2, 0], z: [0, 0, 1], x: [1, 0, 0])

  joint left = fixed(left_at, bracket[0].base, same_way: true)
  joint right = fixed(right_at, bracket[1].base, same_way: true)
  joint stick_in = fixed(stick_at, stick.middle, same_way: true)
  // The caps come off toward the front
  joint left_cap = prismatic(bracket[0].vee_seat, cap[0].vee_seat, limit: 11.3..80 mm, at: apart, same_way: true)
  joint right_cap = prismatic(bracket[1].vee_seat, cap[1].vee_seat, limit: 11.3..80 mm, at: apart, same_way: true)

  joint wall_a = fixed(bracket[0].left_screw, screw[0].seat)
  joint wall_b = fixed(bracket[0].right_screw, screw[1].seat)
  joint wall_c = fixed(bracket[1].left_screw, screw[2].seat)
  joint wall_d = fixed(bracket[1].right_screw, screw[3].seat)
  joint clamp_a = fixed(cap[0].top_bolt, clamp_screw[0].seat)
  joint clamp_b = fixed(cap[0].low_bolt, clamp_screw[1].seat)
  joint clamp_c = fixed(cap[1].top_bolt, clamp_screw[2].seat)
  joint clamp_d = fixed(cap[1].low_bolt, clamp_screw[3].seat)
  joint nut_a = fixed(bracket[0].top_nut, nut[0].seat, same_way: true)
  joint nut_b = fixed(bracket[0].low_nut, nut[1].seat, same_way: true)
  joint nut_c = fixed(bracket[1].top_nut, nut[2].seat, same_way: true)
  joint nut_d = fixed(bracket[1].low_nut, nut[3].seat, same_way: true)
  fit clamp_threads = threaded(clamp_screw, nut)
  check no_collisions(sweep: [])
}
