partdown 3
assembly "Pour spouts with measuring caps, A and B" {
  // Set these to your bottles and the parts follow
  param neck_thread_d = 27.75 mm in 27..28.6 mm "Bottle neck, across the threads"
  param thread_pitch = 4.2 mm in 3.9..4.6 mm "Bottle thread pitch, crest to crest"
  param thread_gap = 0.8 mm in 0.3..1.2 mm "Bottle thread looseness"

  use spout_a = part("spout_a.part")
  use spout_b = part("spout_b.part")
  use ring_a = part("base_ring.part", neck_thread_d: neck_thread_d, thread_pitch: thread_pitch, thread_gap: thread_gap)
  use ring_b = part("base_ring.part", neck_thread_d: neck_thread_d, thread_pitch: thread_pitch, thread_gap: thread_gap)
  use cap_a = part("cup.part", letter: 0)
  use cap_b = part("cup.part", letter: 1)
  use neck_seal_a = part("neck_seal.part")
  use neck_seal_b = part("neck_seal.part")
  use cap_seal_a = part("cap_seal.part")
  use cap_seal_b = part("cap_seal.part")
  use test_ring = part("test_ring.part", neck_thread_d: neck_thread_d, thread_pitch: thread_pitch, thread_gap: thread_gap)

  frame spot_a = place(origin: [-32 mm, 0, 0], z: [0, 0, 1], x: [1, 0, 0])
  frame spot_b = place(origin: [32 mm, 0, 0], z: [0, 0, 1], x: [1, 0, 0])
  frame spot_test = place(origin: [0, -40 mm, -13 mm], z: [0, 0, 1], x: [1, 0, 0])
  joint a_place = fixed(spot_a, spout_a.base, same_way: true)
  joint b_place = fixed(spot_b, spout_b.base, same_way: true)
  joint test_place = fixed(spot_test, test_ring.base, same_way: true)
  joint neck_seal_a_in = fixed(spout_a.rim, neck_seal_a.foot, same_way: true)
  joint neck_seal_b_in = fixed(spout_b.rim, neck_seal_b.foot, same_way: true)
  joint cap_seal_a_in = fixed(spout_a.ledge, cap_seal_a.foot)
  joint cap_seal_b_in = fixed(spout_b.ledge, cap_seal_b.foot)

  // The spouts are screwed down tight into their base rings, with the foot flat on the ring's step, and stay there in use
  joint ring_a_on = fixed(spout_a.seat, ring_a.seat, same_way: true)
  joint ring_b_on = fixed(spout_b.seat, ring_b.seat, same_way: true)

  // The caps unscrew. 0 is shut
  joint cap_a_turn = cylindrical(spout_a.cap_seat, cap_a.rim, limit: 0..12 rev, at: 0 rev, pitch: 4 mm)
  joint cap_b_turn = cylindrical(spout_b.cap_seat, cap_b.rim, limit: 0..12 rev, at: 11 rev, pitch: 4 mm)
  pose shut = [cap_a_turn: 0 rev, cap_b_turn: 0 rev]
}
