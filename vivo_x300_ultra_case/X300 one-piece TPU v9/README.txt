X300 Ultra one-piece case - all TPU 95A - v9 (16 Dec 2026)

What changed since the last print
  - Gap under the lip 8.95 mm (was 8.85, felt too low): prints ~8.8, ~0.15 above the 8.65 phone.
  - Lip 1.2 mm thick (was 1.0): ~70 % stiffer. Lip top stands 1.5 mm above the screen.
  - Wall 1.55 from the phone outline: 1.25 mm of real wall on the long sides (as on your last print), 1.4 on the ends.
    Case outside 79.8 x 165.8 x 11.35 mm (0.3 wider/longer, 0.3 taller).
  - No relief notches (they made hinges at the lip root and at the base).
  - Kept: ~0.2 mm free per side on the long sides, snug ends, corner hooks, open button pockets.
  - Filament preset: 230 C, fan 20-40 %, overhang fan 60 % (stronger, solid-plastic look).

Files
  x300u_case_onepiece_TPU_v9.stl         the whole case (back face down, no supports)
  test slices/                           all the same as v9 except where the name says:
    1_button_band_v9_gap8.95.stl         45 mm slice over both buttons
    2_middle_v9_gap8.95_sides0.30.stl    25 mm middle slice, v9 as is (reference)
    3_middle_LOWER_gap8.85.stl           lip 0.1 lower  (if v9 lets the phone rattle up/down)
    4_middle_HIGHER_gap9.05.stl          lip 0.1 higher (if v9 still lifts the lip / wall stands off)
    5_middle_TIGHTER_sides0.20.stl       sides 0.1 tighter (if the sides feel loose)
    6_middle_LOOSER_sides0.40.stl        sides 0.1 looser  (if the sides still push the wall out)
    7_corner_v9.stl                      one corner, to check the corner hook

Plate (overnight): the case plus all 7 slices fit on the 256 x 256 bed. Drop everything in, press A (Arrange).
  More parts = more travel = a few more hairs; if you'd rather keep the case clean, print the case alone tonight.

Reading the slices in the morning (phone in, look along the side):
  gap at the TOP of the wall, lip sitting on a slant, back curved  -> too low -> slice 4 (higher)
  phone moves up and down under the lip                              -> too high -> slice 3 (lower)
  even gap down the whole side, phone slides sideways               -> too loose -> slice 5
  sides tight, wall bulges out in the middle                         -> too tight -> slice 6

Orca: filament X300 Case - TPU 95A, process X300 Case - TPU fuzzy 0.16mm (or smooth 0.12mm), Textured PEI.
Import: File > Import > Import Configs, pick the .json files, overwrite.
"Floating cantilever" warning = the screen lip; click OK, no supports.
  Filament settings > Filament > Temperature > Nozzle: 230 / 230
  Filament settings > Cooling > Cooling fan > Min / Max fan speed: 20 / 40
  Filament settings > Cooling > Cooling fan > Overhang and external bridges fan speed: 60
  Filament settings > Setting Overrides > Retraction: length 0.8, speed 25, wipe on, Z-hop 0
  Filament settings > Filament > Bed temperature > Textured PEI plate: 40 / 40
