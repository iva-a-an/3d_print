partdown 3
assembly "Screw-on 20 mL nutrient dosers, A and B" {
  // Set these to your bottles and the parts follow
  param dose = 20 mL in 15..25 mL "Dose"
  param neck_thread_d = 24.7 mm in 24..26 mm "Bottle neck, across the threads"
  param thread_pitch = 4.2 mm in 3.6..4.6 mm "Thread pitch, crest to crest"
  param tube_length = 200 mm in 100..400 mm "Dip tube length, trim to fit"

  use doser_a = assembly("doser.asm", dose: dose, neck_thread_d: neck_thread_d, thread_pitch: thread_pitch, tube_length: tube_length, letter: 0)
  use doser_b = assembly("doser.asm", dose: dose, neck_thread_d: neck_thread_d, thread_pitch: thread_pitch, tube_length: tube_length, letter: 1)
  use cap_a = part("cap_a.part")
  use cap_b = part("cap_b.part")
  use test_ring = part("test_ring.part", neck_thread_d: neck_thread_d, thread_pitch: thread_pitch)

  frame spot_a = place(origin: [-50 mm, 0, 0], z: [0, 0, 1], x: [1, 0, 0])
  frame spot_b = place(origin: [50 mm, 0, 0], z: [0, 0, 1], x: [1, 0, 0])
  frame spot_test = place(origin: [0, -40 mm, 0], z: [0, 0, 1], x: [1, 0, 0])
  joint a_place = fixed(spot_a, doser_a.body.base, same_way: true)
  joint b_place = fixed(spot_b, doser_b.body.base, same_way: true)
  joint test_place = fixed(spot_test, test_ring.base, same_way: true)
  joint cap_a_on = fixed(doser_a.body.spout_top, cap_a.seat)
  joint cap_b_on = fixed(doser_b.body.spout_top, cap_b.seat)
}
