partdown 3
assembly "Adjustable bamboo pole wall mount" {
  param pole_d = 10 mm in 8..12 mm "Pole diameter"
  param pole_shown = 400 mm in 200..1500 mm "Pole length shown"

  // How far a round pole pushes the two V grooves apart
  let apart = pole_d / sin(60 deg)

  use mount = part("mount.part")
  use cap = part("cap.part")
  use pole = part("pole.part", d: pole_d, length: pole_shown)
  use clamp_screw = part("clamp_screw.part", copies: 4)
  use lock_nut = part("lock_nut.part", copies: 4)
  use wall_screw = part("wall_screw.part", copies: 4)

  // The cap closes until it meets the pole, never the mount
  joint close_cap = prismatic(mount.clamp, cap.face, limit: 1.6..6.3 mm, at: apart - 7.6 mm)

  frame pole_place = place(origin: [-5.8 mm + apart / 2, -mount.plate_t - 18 mm, 0], z: [0, -1, 0], x: [1, 0, 0])
  joint pole_seat = fixed(pole_place, pole.tail)
  joint screw_seat = fixed(cap.screw_seats, clamp_screw.seat)
  joint nut_seat = fixed(mount.nut_seats, lock_nut.seat)
  joint wall_fix = fixed(mount.wall_holes, wall_screw.seat)
  fit nut_threads = threaded(clamp_screw, lock_nut)
  check no_collisions(sweep: [])
  check clearance(cap, mount) >= 1 mm
}
