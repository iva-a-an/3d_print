partdown 3
assembly "Flip-over 20 mL nutrient dosers, A and B" {
  // Set these to your bottles and the parts follow
  param dose = 20 mL in 15..25 mL "Dose"
  param neck_thread_d = 27.75 mm in 27..28.6 mm "Bottle neck, across the threads"
  param neck_core_d = 24.8 mm in 24..25.4 mm "Bottle neck, between the threads"
  param thread_pitch = 4.2 mm in 3.6..4.6 mm "Thread pitch, crest to crest"

  use doser_a = assembly("doser.asm", dose: dose, neck_thread_d: neck_thread_d, neck_core_d: neck_core_d, thread_pitch: thread_pitch, letter: 0)
  use doser_b = assembly("doser.asm", dose: dose, neck_thread_d: neck_thread_d, neck_core_d: neck_core_d, thread_pitch: thread_pitch, letter: 1)
  use cap_a = part("cap_a.part", dose: dose)
  use cap_b = part("cap_b.part", dose: dose)
  use low_oring_a = part("oring.part")
  use top_oring_a = part("oring.part")
  use low_oring_b = part("oring.part")
  use top_oring_b = part("oring.part")
  use test_ring = part("test_ring.part", neck_thread_d: neck_thread_d, thread_pitch: thread_pitch)

  frame spot_a = place(origin: [-50 mm, 0, 0], z: [0, 0, 1], x: [1, 0, 0])
  frame spot_b = place(origin: [50 mm, 0, 0], z: [0, 0, 1], x: [1, 0, 0])
  frame spot_test = place(origin: [0, -36 mm, 0], z: [0, 0, 1], x: [1, 0, 0])
  joint a_place = fixed(spot_a, doser_a.body.base, same_way: true)
  joint b_place = fixed(spot_b, doser_b.body.base, same_way: true)
  joint test_place = fixed(spot_test, test_ring.base, same_way: true)

  // Pushed in, the chamber fills from the bottle. Pulled out, the bottle is shut and the spout is open
  joint pull_a = prismatic(doser_a.body.spout_top, cap_a.seat, limit: 0..15.5 mm, at: 0 mm, same_way: true)
  joint pull_b = prismatic(doser_b.body.spout_top, cap_b.seat, limit: 0..15.5 mm, at: 0 mm, same_way: true)
  joint low_oring_a_on = fixed(cap_a.ring_low, low_oring_a.middle, same_way: true)
  joint top_oring_a_on = fixed(cap_a.ring_top, top_oring_a.middle, same_way: true)
  joint low_oring_b_on = fixed(cap_b.ring_low, low_oring_b.middle, same_way: true)
  joint top_oring_b_on = fixed(cap_b.ring_top, top_oring_b.middle, same_way: true)
  pose filling = [pull_a: 0 mm, pull_b: 0 mm]
  pose pouring = [pull_a: 15.5 mm, pull_b: 15.5 mm]
}
