partdown 3
assembly "Adjustable garden mister" {
  use stake = part("stake.part")
  use clip = part("clip.part")
  use body = part("body.part")
  use cap = part("cap.part")
  use stop_screws = part("stop_screw.part", copies: 2)
  use oring = part("oring.part")
  use gland = part("gland.part")
  use bolt = part("bolt.part")
  use wing_nut = part("wing_nut.part")
  use pole_mount = part("pole_mount.part")
  use rim_clamp = part("rim_clamp.part")
  use rim_screw = part("rim_screw.part")

  // 0 sprays straight up, 90 sprays level
  joint tilt = revolute(stake.pivot, clip.pivot, same_way: true, limit: 0..105 deg, at: 45 deg)
  joint snap = fixed(clip.seat, body.clip_seat)
  // Shut at 0, finest mist in the first half turn, coarse shower at a turn and a half
  joint spray = cylindrical(body.cap_axis, cap.mouth, pitch: 2 mm, limit: 0..540 deg, at: 180 deg)
  joint stop_1 = fixed(cap.stop_a, stop_screws[0].seat)
  joint stop_2 = fixed(cap.stop_b, stop_screws[1].seat)
  fit stop_threads = threaded(stop_screws, cap)
  joint seal = fixed(body.ring_seat, oring.middle, same_way: true)
  joint hose_clamp = fixed(body.hose_end, gland.seat)

  joint bolt_in = fixed(clip.bolt_seat, bolt.seat)
  joint nut_on = fixed(clip.nut_seat, wing_nut.seat)

  // The two other mounts wait beside it. The clip bolts to either one in the same way
  frame pole_place = place(origin: [90 mm, 0, 52 mm], z: [1, 0, 0], x: [0, 1, 0])
  joint pole_spare = fixed(pole_place, pole_mount.pivot, same_way: true)
  frame rim_place = place(origin: [135 mm, 0, 48 mm], z: [1, 0, 0], x: [0, 1, 0])
  joint rim_spare = fixed(rim_place, rim_clamp.pivot, same_way: true)
  joint rim_turn = fixed(rim_clamp.screw_seat, rim_screw.under_knob, offset_a: place(origin: [0, 0, 10 mm], z: [0, 0, 1]))
}
