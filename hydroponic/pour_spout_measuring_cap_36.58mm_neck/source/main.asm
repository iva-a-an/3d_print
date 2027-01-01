partdown 3
assembly "Pour spout with 15 ml measuring cap" {
  // Set these to your bottle and the parts follow
  param neck_thread_d = 36.58 mm in 35.5..37.6 mm "Bottle neck, across the threads (measured)"
  param neck_core_d = 31.7 mm in 30.5..32.7 mm "Bottle neck, between the threads (measured)"
  param thread_pitch = 4.2 mm in 3.5..6.5 mm "Bottle thread pitch, crest to crest (about 4, rough)"
  param thread_gap = 0.8 mm in 0.3..1.4 mm "Bottle thread looseness"
  param neck_h = 17.3 mm in 15..26 mm "Bottle neck height, rim to shoulder (measured)"
  param opening_d = 27 mm in 24..29.5 mm "Opening inside the bottle's rim (GUESS)"

  use spout = part("spout.part")
  use ring = part("base_ring.part", neck_thread_d: neck_thread_d, neck_core_d: neck_core_d, thread_pitch: thread_pitch, thread_gap: thread_gap, neck_h: neck_h)
  use cap = part("cup.part")
  use neck_seal = part("neck_seal.part", inner_d: opening_d - 3 mm)
  use cap_seal = part("cap_seal.part")
  use test_ring = part("test_ring.part", neck_thread_d: neck_thread_d, neck_core_d: neck_core_d, thread_pitch: thread_pitch, thread_gap: thread_gap)

  frame spot = place(origin: [0, 0, 0], z: [0, 0, 1], x: [1, 0, 0])
  frame spot_test = place(origin: [54 mm, 0, -13 mm], z: [0, 0, 1], x: [1, 0, 0])
  joint spout_place = fixed(spot, spout.base, same_way: true)
  joint test_place = fixed(spot_test, test_ring.base, same_way: true)
  joint neck_seal_in = fixed(spout.rim, neck_seal.foot, same_way: true)
  joint cap_seal_in = fixed(spout.ledge, cap_seal.foot)

  // The spout is screwed down tight into its base ring, with the foot flat on the ring's step, and stays there in use
  joint ring_on = fixed(spout.seat, ring.seat, same_way: true)

  // The cap unscrews. 0 is shut
  joint cap_turn = cylindrical(spout.cap_seat, cap.rim, limit: 0..12 rev, at: 0 rev, pitch: 4 mm)
  pose shut = [cap_turn: 0 rev]
}
