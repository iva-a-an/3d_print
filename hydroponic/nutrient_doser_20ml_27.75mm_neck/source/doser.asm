partdown 3
assembly "Doser" {
  param dose = 20 mL in 15..25 mL "Dose"
  param neck_thread_d = 27.75 mm in 27..28.6 mm "Bottle neck, across the threads"
  param neck_core_d = 24.8 mm in 24..25.4 mm "Bottle neck, between the threads"
  param thread_pitch = 4.2 mm in 3.6..4.6 mm "Thread pitch, crest to crest"
  param letter: count = 0 in 0..1 "0 for A, 1 for B"

  use body = part("body.part", dose: dose, neck_core_d: neck_core_d, letter: letter)
  use ring = part("ring.part", neck_thread_d: neck_thread_d, thread_pitch: thread_pitch)
  use washer = part("washer.part", outer_d: neck_core_d + 0.4 mm)

  // why: 0 is where the ring is printed, so the print file needs it there. In use it slides down
  joint ring_drop = prismatic(body.foot, ring.base, limit: 0..14 mm, at: 0 mm)
  joint washer_on = fixed(body.foot, washer.top_face)
  pose screwed_on = [ring_drop: 14 mm]
}
