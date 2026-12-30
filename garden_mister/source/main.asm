partdown 3
assembly "Fingertip garden mister" {
  use stake = part("stake.part")
  use body = part("body.part")
  use cap = part("cap.part")
  use mist_body = part("body.part")
  use mist_cap = part("mist_cap.part")
  use pole_mount = part("pole_mount.part")
  use rim_clamp = part("rim_clamp.part")
  use rim_screw = part("rim_screw.part")

  joint snap = fixed(stake.hose_line, body.waist, same_way: true)
  // Shut at 0, wide open at two turns. The pin opens the seat a little at a time all the way
  joint spray = cylindrical(body.cap_axis, cap.mouth, pitch: 1.5 mm, limit: 0..720 deg, at: 360 deg)

  // The two other mounts wait beside it. The nozzle snaps into any of them
  frame pole_place = place(origin: [36 mm, 0, 0], z: [0, 0, 1], x: [1, 0, 0])
  joint pole_spare = fixed(pole_place, pole_mount.hose_line, same_way: true)
  // The mist version: the same body, with the other cap done up tight
  joint mist_snap = fixed(pole_mount.hose_line, mist_body.waist, same_way: true)
  joint mist_tight = fixed(mist_body.top_face, mist_cap.roof)
  frame rim_place = place(origin: [68 mm, 0, 8 mm], z: [0, 0, 1], x: [1, 0, 0])
  joint rim_spare = fixed(rim_place, rim_clamp.hose_line, same_way: true)
  joint rim_turn = fixed(rim_clamp.screw_seat, rim_screw.under_knob, offset_a: place(origin: [0, 0, 7 mm], z: [0, 0, 1]))
}
