# Pour spouts with measuring caps, A and B

A screw-on pour spout for each 1 L nutrient bottle, green for A and red for B. Each is closed by a clear cap that is also the measuring cup, marked at 5, 10, 15 and 20 ml.

**Status:** the test ring is printed and fits the bottle, with some play. The other parts are not printed yet. The seals and the no-drip lip are calculated, not tested. Test with plain water first.

![Preview](preview.png)

## Files
| File | What it is | Print |
|---|---|---|
| `pour_spout_test_ring.stl` | Short thread test. Print this first | 1 |
| `pour_spout_A.stl`, `pour_spout_B.stl` | Spout with its collar | 1 each |
| `pour_spout_measuring_cap_A.stl`, `pour_spout_measuring_cap_B.stl` | Cap and measuring cup | 1 each |
| `pour_spout_bottle_seal_tpu.stl` | Soft seal for the bottle's rim | 2 |
| `pour_spout_cap_seal_tpu.stl` | Soft seal for the cap's rim | 2 |
| `pour_spout_measuring_cap.scad` | Editable OpenSCAD model of all parts. Set `part` at the top (and `letter` for a spout or cap), then render and export | |
| `source/` | The same model in Partdown, used by the online 3D design | |

The STLs are in mm and already the right way up, with no supports. There is no hardware to buy.

## Printing
Import the presets with File → Import → Import Configs. They have not been test-sliced.

| Part | Filament | Process preset in `orca_profiles/` |
|---|---|---|
| Test ring, spouts | PETG | `Pour_Spout_PETG_0.20mm` |
| Measuring caps | PETG, clear | `Pour_Spout_measuring_cap_PETG_0.20mm` |
| Seals | TPU | `Pour_Spout_seals_TPU_0.20mm` |

What the presets set:

| What | Full path in Orca | Spouts | Caps | Seals |
|---|---|---|---|---|
| Layer height | Process → Quality → Layer height → Layer height | 0.2 | 0.2 | 0.2 |
| Walls | Process → Strength → Walls → Wall loops | 5 | 4 | 4 |
| Infill | Process → Strength → Infill → Sparse infill density | 100 % | 100 % | 100 % |
| Outer / inner wall speed | Process → Speed → Other layers speed → Outer wall / Inner wall | default | default | 18 / 22 mm/s |
| Supports | Process → Support → Enable support | Off | Off | Off |
| Brim | Process → Others → Bed adhesion → Brim type / Brim width | Outer brim only / 5 mm | default | default |

They set the process only. For temperatures and cooling, choose your own PETG preset, and for the seals `X300 Case - TPU 95A` from the phone case's `orca_profiles/` folder. Dry the filament first. ASA suits the spouts if the bottles live outdoors. Clear any strings from the slot down the back of the spout.

## Trying the fit
Try the test ring on both bottles. The new one is 35 mm wide outside. The old one, which was too small, was 31 mm. It should spin on by hand for about two turns.
- Too tight: raise `thread_gap` by 0.2 mm in the `.scad`, and export the test ring again.
- Jams after one turn: change `thread_pitch` by 0.1 mm there.
- Once it fits, export the spouts and the bottle seal again with the same numbers.

If the measuring cap is tight in its collar, raise `cap_gap` by 0.2 mm and print the spout again.

## Putting it together
1. Push the bottle seal up into the skirt, sloped side first, until it sits flat inside.
2. Drop the cap seal over the spout, flat on the ledge inside the collar.
3. Screw the cap on, open end down, until its rim presses on the soft seal.

## Testing with water
Before the leak test, trim any plastic flash off the bottle's rim and wipe off dried nutrient. The soft seal needs a smooth, clean rim.

1. Fill an empty bottle with water, and screw on the spout and then the cap.
2. Lay it on its side over a sink for ten minutes. If it weeps at the neck, tighten the spout. If it weeps at the cap, tighten the cap.
3. Stand a cap on a scale, letter side down, and zero it. Fill it to the 20 line at eye level: it should read about 20 g. Being 1 mm high or low is about 0.7 ml.

## Using it
1. Wear gloves. Hold the coloured collar, not the bottle, while you unscrew the cap, so the spout stays on.
2. Stand the cap on something flat and pour with the spout's slot on top.
3. Tip the cap into the bucket and rinse it there, as about 1 ml can stay behind. Then screw it back on.

- Stir A into the bucket before adding B. Never swap the caps.
- Keep the bottles upright and out of the sun.
- The caps aren't child-resistant. Refit the bottle's own cap for long storage or near children.

## Measurements (mm)
| What | Value |
|---|---|
| Neck across the threads | 27.75 |
| Neck between the threads | 24.80 |
| Neck height, rim to shoulder | about 19, estimated from a photo (first measured as 16) |
| Neck opening | about 21, estimated from a photo |
| Thread height, turns | 12.5, about 2.5 |
| Gap between threads | about 2 |

## Assumptions to check
- The ring was tried on one bottle in the photo. Check that it also fits the other.
- The seals and the no-drip lip are untested until the water test.
