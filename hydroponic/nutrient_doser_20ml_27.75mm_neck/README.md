# Flip-over 20 ml nutrient dosers, A and B

Two dosers that screw onto rigid 1 L nutrient bottles. With the pull cap pushed in, flip the bottle over and the chamber fills. Pull the cap and it is meant to shut the bottle, then pour about 20 ml.

**Status:** the test ring is printed and fits the bottle, with some play. The other parts are not printed yet. The fit, the filling and the dose are calculated, not tested. This replaces an earlier version that needed a squeezable bottle.

![Preview](preview.png)

## Files
| File | What it is | Print |
|---|---|---|
| `nutrient_doser_test_ring.stl` | Short thread test. Print this first | 1 |
| `nutrient_doser_A.stl`, `nutrient_doser_B.stl` | Chamber with its screw ring already round it. Keep the two together in the slicer | 1 each |
| `nutrient_doser_pull_cap.stl` | Pull cap with its stem, green for A and red for B | 2 |
| `nutrient_doser_washer_tpu.stl` | Soft washer | 2 |
| `nutrient_doser_20ml.scad` | Editable OpenSCAD model of all parts. Set `part` at the top (and `letter` for the doser), then render and export | |
| `source/` | The same model in Partdown, used by the online 3D design | |

The STLs are in mm and already the right way up, with no supports.

## To buy
- 4 O-rings, 8 mm inside and 2 mm thick, EPDM or nitrile, plus spares
- Food-grade silicone grease. Not petroleum jelly, which swells EPDM

## Printing
| Part | Filament | Preset in `orca_profiles/` |
|---|---|---|
| Test ring, dosers | PETG (clear for the dosers) | `Nutrient_Doser_PETG_0.20mm`: 5 walls, 100 % infill |
| Pull caps | PETG | `Nutrient_Doser_pull_cap_PETG_0.16mm`: 5 walls, 100 % infill, 5 mm brim |
| Washers | TPU | `Nutrient_Doser_washer_TPU_0.20mm`: 4 walls, 100 % infill, slow |

The presets have not been test-sliced. They set the process only, so choose your own PETG or TPU filament preset. Dry the filament first, as strings can weld the ring to the chamber. Print both pull caps together so each layer can cool, with the seam in line with a spoke.

## Trying the fit
Try the test ring on both bottles. It should spin on by hand for about two turns. It has the same thread as the pour spout test ring.
- Too tight: raise `thread_gap` by 0.2 mm in `nutrient_doser_20ml.scad`, and export the test ring again.
- Jams after one turn: change `thread_pitch` by 0.1 mm there.

## Putting it together
1. Hold the chamber and twist the ring until it turns and slides. It isn't meant to come off.
2. Sand any seam off the narrow bores at each end of the chamber and off the two O-ring grooves.
3. Stretch two O-rings onto each stem and wipe on a thin smear of silicone grease.
4. Line up the slots in the cap with the lugs on the spout and push it all the way in. Looking at the outlet, turn it anticlockwise past the small bump until it slides.
5. Slip the washer over the lower plug, flat against the foot.

## Testing with water
Before the leak test, trim any plastic flash off the bottle's rim and wipe off dried nutrient. The soft seal needs a smooth, clean rim.

1. Fill an empty bottle with water, screw the ring on firmly and push the cap in.
2. Flip it over a sink for a minute. More than an odd drip means the upper O-ring or the washer isn't sealing.
3. Pull the cap. The dose should run out and stop. If it keeps running, the lower O-ring isn't sealing.
4. Weigh five doses: 20 ml is 20 g. If the average is off, change `dose_ml` in `nutrient_doser_20ml.scad` by the difference, then print the dosers and pull caps again.

## Using it
1. Wear gloves. Push the cap in and flip the bottle over the bucket, leaning it a little.
2. Wait until the bubbles stop, about 5 to 10 seconds.
3. Pull the cap to pour. Push it in and wait again for another dose.
4. After the last dose, turn the bottle upright before pushing the cap in.

- Keep doser A on A and B on B. Stir A into the bucket before adding B.
- The pull cap isn't child-resistant. Refit the bottle's own cap for storage.
- To wash it, take the doser off the bottle first. Push the cap in, turn it clockwise past the bump and pull.
- Don't use the dosers for pH Up or Down.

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
- The chamber fills and the air escapes through a 2.5 mm gap round the stem. If it stalls in the water test, that gap needs widening.
