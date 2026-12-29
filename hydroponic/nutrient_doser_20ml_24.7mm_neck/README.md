# Screw-on 20 ml nutrient dosers, A and B

Two dosers that screw onto 1 L nutrient bottles. Squeeze the bottle until the chamber fills past its side windows, let go so the extra drains back to about 20 ml, then tip to pour.

**Status:** not printed yet. The fit and the dose are calculated, not tested. The bottle must be soft enough to squeeze.

![Preview](preview.png)

## Files
| File | What it is | Print |
|---|---|---|
| `nutrient_doser_test_ring.stl` | Short thread test. Print this first | 1 |
| `nutrient_doser_A.stl`, `nutrient_doser_B.stl` | Chamber with its screw ring already round it. Keep the two together in the slicer | 1 each |
| `nutrient_doser_cover_A.stl`, `nutrient_doser_cover_B.stl` | Spout covers, green for A and red for B | 1 each |
| `nutrient_doser_washer_tpu.stl` | Soft washer | 2 |
| `source/` | The model in Partdown, used by the online 3D design | |

The STLs are in mm and already the right way up, with no supports. You also need 1 m of PE tube, 6 mm outside and 4 mm inside.

## Printing
| Part | Filament | Preset in `orca_profiles/` |
|---|---|---|
| Test ring, dosers, covers | PETG (clear for the dosers) | `Nutrient Doser - PETG 0.20mm`: 5 walls, 100 % infill |
| Washers | TPU | `Nutrient Doser washer - TPU 0.20mm`: 4 walls, 100 % infill, slow |

The presets have not been test-sliced. They set the process only, so choose your own PETG or TPU filament preset. Dry the filament first, as strings can weld the ring to the chamber.

## Trying the fit
Try the test ring on both bottles. It should spin on by hand for about two turns.
- Too tight: raise `thread_gap` by 0.2 mm, in both `ring.part` and `test_ring.part`.
- Jams after one turn: change `thread_pitch` by 0.1 mm in `main.asm`.

## Putting it together
1. Hold the chamber and twist the ring until it turns and slides. It isn't meant to come off.
2. Stand the tube in the bottle, mark it at the rim, add 5 mm and cut. Cut the bottom end at a slant.
3. Push the square end into the chamber until it wedges. Turn the tube so its curl leans away from the spout.
4. Slide the washer up over the tube, flat against the foot.
5. Test with plain water. Weigh five doses, without squeezing while you pour: 20 ml is 20 g. A full bottle may add about 1 to 3 ml. If the average is off, change `dose` in `main.asm`.

## Using it
- Wear gloves. Keep doser A on A and B on B.
- Stir A into the bucket before adding B.
- The covers don't seal and aren't child-resistant. Refit the bottle's own cap for storage.
- Keep fitted bottles out of the sun, as warmth can push feed up into the chamber.
- Don't use the dosers for pH Up or Down.

## Measurements (mm)
| What | Value |
|---|---|
| Neck across the threads | 24.7 |
| Neck height | 16 |
| Thread height, turns | 12.5, about 2.5 |
| Gap between threads | about 2 |

## Assumptions to check
- The thread pitch is 4.2 mm, worked out from the measurements above.
- The neck opening is at least 15 mm wide inside.
