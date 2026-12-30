partdown 3
assembly "Fingertip garden mister" {
  use stake = part("stake.part")
  use body = part("body.part")
  use spray_cap = part("spray_cap.part")
  use fine_body = part("body.part")
  use fine_cap = part("fine_cap.part")
  use drip_body = part("body.part")
  use drip_cap = part("drip_cap.part")
  use pole_mount = part("pole_mount.part")
  use rim_clamp = part("rim_clamp.part")
  use rim_screw = part("rim_screw.part")

  joint snap = fixed(stake.hose_line, body.waist, same_way: true)
  // Each cap is screwed down tight, until its seal ring meets the body's flat top. Nothing is adjusted
  joint spray_tight = fixed(body.top_face, spray_cap.roof)

  // The two other mounts wait beside it. The nozzle snaps into any of them
  frame pole_place = place(origin: [36 mm, 0, 0], z: [0, 0, 1], x: [1, 0, 0])
  joint pole_spare = fixed(pole_place, pole_mount.hose_line, same_way: true)
  // The same body with the finest spray cap
  joint fine_snap = fixed(pole_mount.hose_line, fine_body.waist, same_way: true)
  joint fine_tight = fixed(fine_body.top_face, fine_cap.roof)
  frame rim_place = place(origin: [68 mm, 0, 8 mm], z: [0, 0, 1], x: [1, 0, 0])
  joint rim_spare = fixed(rim_place, rim_clamp.hose_line, same_way: true)
  // The same body with the drip cap
  joint drip_snap = fixed(rim_clamp.hose_line, drip_body.waist, same_way: true)
  joint drip_tight = fixed(drip_body.top_face, drip_cap.roof)
  joint rim_turn = fixed(rim_clamp.screw_seat, rim_screw.under_knob, offset_a: place(origin: [0, 0, 7 mm], z: [0, 0, 1]))
}
