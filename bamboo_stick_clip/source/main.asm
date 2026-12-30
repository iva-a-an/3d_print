partdown 3
assembly "Push-in bamboo stick holder" {
  param stick_d = 10 mm in 8..12 mm "Stick diameter"
  param span = 600 mm in 200..1000 mm "Distance between clips"
  param stick_shown = 900 mm in 300..2000 mm "Stick length shown"

  use clip = part("clip.part", copies: 2)
  use stick = part("stick.part", d: stick_d, length: stick_shown)
  use screw = part("screw.part", copies: 4)

  frame left_at = place(origin: [-span / 2, 0, 0], z: [0, 0, 1], x: [1, 0, 0])
  frame right_at = place(origin: [span / 2, 0, 0], z: [0, 0, 1], x: [1, 0, 0])
  // Where the stick ends up: on the floor, against the front wall
  frame stick_at = place(origin: [0, clip.front + stick_d / 2, stick_d / 2], z: [0, 0, 1], x: [1, 0, 0])

  joint left = fixed(left_at, clip[0].base, same_way: true)
  joint right = fixed(right_at, clip[1].base, same_way: true)
  // why: shown above the clips, ready to push in. Parts can't flex here, so a stick drawn in place would cut into the springs
  joint push_in = prismatic(stick_at, stick.middle, limit: 0..80 mm, at: 45 mm, same_way: true)

  joint wall_a = fixed(clip[0].upper, screw[0].seat)
  joint wall_b = fixed(clip[0].lower, screw[1].seat)
  joint wall_c = fixed(clip[1].upper, screw[2].seat)
  joint wall_d = fixed(clip[1].lower, screw[3].seat)
  check no_collisions(sweep: [])
}
