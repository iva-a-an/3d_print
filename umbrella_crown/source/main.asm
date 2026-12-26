partdown 3
assembly "Umbrella crown and solid cap" {
  use crown = part("crown.part")
  use cap = part("cap.part")
  use fit_test = part("fit_test.part")
  frame top = place(origin: [0, 0, 22 mm], z: [0, 0, 1], x: [1, 0, 0])
  joint stand = fixed(top, crown.face_up, same_way: true)
  // At 1.15 the cap is pressed in, with 0.75 left for the 0.8 to 1 fabric under its ridge
  joint clip = prismatic(crown.face_up, cap.seat, limit: 1.15..16 mm, at: 16 mm)
  frame beside = place(origin: [30 mm, 0, 0], z: [0, 0, 1], x: [1, 0, 0])
  joint aside = fixed(beside, fit_test.foot, same_way: true)
}
