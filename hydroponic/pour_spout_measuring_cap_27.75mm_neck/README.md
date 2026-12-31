# Pour spouts with measuring caps, A and B

A screw-on pour spout for each 1 L nutrient bottle, green for A and red for B. Each is closed by a cap that is also the measuring cup. Four fins inside mark 5, 10, 15 and 20 ml, and are read from above, so the cap doesn't need to be clear.

**Status:** the first version was printed and tested on the bottle. The neck thread fits well, but it had three faults, and this version changes the parts behind them. It isn't printed yet.

| What the test showed | Likely cause | Change |
|---|---|---|
| Liquid stayed round the spout, then ran out past the cap on the next pour | The floor sloped only gently to a slot. With a nearly full bottle that slot is lower than the pouring lip | Floor slopes about 35° to a wide drain behind a closed, shorter spout |
| The bottle seal didn't seal well | It sat on a sloped, printed overhang | Flat double bottom, printed face down on the bed, on a flat seal |
| The cap wasn't see-through, and its inside lines were hard to see | Printed PETG scatters light, and the lines were only 0.3 mm deep | Four fins that step up round the inside, each with a 9 mm number above it |

**Reprint:** both spouts, both measuring caps, two base rings (new) and two bottle seals (or cut them). **Keep:** cap seals and test ring.

![Preview](preview.png)

Inside the cap, from above, and filled to 10 ml:

![Inside the cap](preview_cap_inside.png)

## Files
| File | What it is | Print |
|---|---|---|
| `pour_spout_test_ring.stl` | Short thread test. Print this first | 1 |
| `pour_spout_A.stl`, `pour_spout_B.stl` | Spout with its collar and flat foot | 1 each |
| `pour_spout_base_ring.stl` | Screws onto the bottle and holds the spout | 2 |
| `pour_spout_measuring_cap_A.stl`, `pour_spout_measuring_cap_B.stl` | Cap and measuring cup | 1 each |
| `pour_spout_bottle_seal_tpu.stl` | Flat seal for the bottle's rim. It can be cut from sheet instead | 2 |
| `pour_spout_cap_seal_tpu.stl` | Soft seal for the cap's rim | 2 |
| `pour_spout_measuring_cap.scad` | Editable OpenSCAD model of all parts. Set `part` at the top (and `letter` for a spout or cap), then render and export | |
| `source/` | The same model in Partdown, used by the online 3D design | |

The STLs are in mm and already the right way up, with no supports. There is no hardware to buy.

## Printing
Import the presets with File → Import → Import Configs. They have not been test-sliced.

| Part | Filament | Process preset in `orca_profiles/` |
|---|---|---|
| Spouts | PETG | `Pour_Spout_PETG_0.20mm` |
| Base rings, test ring | PETG | `Pour_Spout_base_ring_PETG_0.20mm` |
| Measuring caps | PETG, white or another light solid colour | `Pour_Spout_measuring_cap_PETG_0.20mm` |
| Seals | TPU | `Pour_Spout_seals_TPU_0.20mm` |

What the presets set:

| What | Full path in Orca | Spouts | Base rings | Caps | Seals |
|---|---|---|---|---|---|
| Layer height | Process → Quality → Layer height → Layer height | 0.2 | 0.2 | 0.2 | 0.2 |
| Walls | Process → Strength → Walls → Wall loops | 5 | 5 | 4 | 4 |
| Infill | Process → Strength → Infill → Sparse infill density | 100 % | 100 % | 100 % | 100 % |
| Outer / inner wall speed | Process → Speed → Other layers speed → Outer wall / Inner wall | default | default | default | 18 / 22 mm/s |
| Supports | Process → Support → Enable support | Off | Off | Off | Off |
| Brim | Process → Others → Bed adhesion → Brim type / Brim width | No-brim | Outer brim only / 5 mm | default | default |
| Elephant foot | Process → Quality → Precision → Elephant foot compensation | 0.15 | default | default | default |

They set the process only. For temperatures and cooling, choose your own PETG preset, and for the seals `X300 Case - TPU 95A` from the phone case's `orca_profiles/` folder. Dry the filament first. ASA suits the spouts and base rings if the bottles live outdoors. Clear any strings from the drain hole behind the spout.

## Trying the fit
The neck thread hasn't changed, so a test ring that fitted before still counts. Try it on both bottles. It should spin on by hand for about two turns.
- Too tight: raise `thread_gap` by 0.2 mm in the `.scad`, and export the base ring again.
- Spout tight in its base ring: raise `joint_gap` by 0.2 mm and print the ring again.
- Measuring cap tight in its collar: raise `cap_gap` by 0.2 mm and print the spout again.

## Cutting the bottle seal from sheet
Cut a flat ring **26 mm across with a 20.5 mm hole**. Any thickness from **0.3 to 2 mm** should tighten fully, as the bottle's thread runs right up to the seat.
- Thin silicone, rubber or closed-cell foam, 0.5 to 2 mm, should last best.
- Plain paper soaks up feed and goes soft, so use it only for a quick trial with water.
- Keep the hole's full size, or it covers the edge of the spout and the drain.

## Putting it together
1. Screw the spout down into the wide end of a base ring until its flat foot stops hard on the step inside. If the two ever come apart in use, put a drop of glue on this thread, away from the flat foot.
2. Push the bottle seal up from below, past the thread, flat against the foot.
3. Drop the cap seal over the spout, flat on the ledge inside the collar.
4. Screw the cap on, open end down, until its rim presses on the soft seal.

## Testing with water
Before the leak test, trim any plastic flash off the bottle's rim and wipe off dried nutrient. The soft seal needs a smooth, clean rim.

1. Fill an empty bottle with water. Turn the base ring to tighten it on, then screw on the cap.
2. Lay it on its side over a sink for ten minutes. If it weeps at the neck, tighten the base ring. If it weeps at the cap, tighten the cap.
3. Check the 20 ml fin, as under "Reading and checking the cap".
4. Pour from a nearly full bottle, stand it up for a few seconds, then look round the spout. The drips should have run back.

## Reading and checking the cap
Stand the cap on something level and look in from above. Pour until the **top edge of your fin just goes under**, then stop. The shortest fin is 5 ml and the tallest is 20 ml.

| Mark | Volume in the exported STL | If the inside prints 0.2 mm too narrow | If you stop 0.5 mm high |
|---|---|---|---|
| 5 | 5.00 ml | 0.07 ml less | 0.3 ml more |
| 10 | 9.99 ml | 0.13 ml less | 0.3 ml more |
| 15 | 14.99 ml | 0.20 ml less | 0.3 ml more |
| 20 | 19.99 ml | 0.27 ml less | 0.35 ml more |

These are calculated. Expect about ±0.5 ml at any mark until you've checked yours:
1. Stand the empty cap on a scale and zero it. A 0.1 g scale is best.
2. Pour in plain water until the 20 fin just goes under, and note the grams. 1 g is 1 ml. Do it three times and take the average.
3. If it's more than 0.5 g off, set `weighed_20` in the `.scad` to that average, and print the cap again. All four fins move to suit. If you correct it a second time, multiply: new setting = old setting × new average ÷ 20.

Don't weigh feed for this, as it's heavier than water.

## Using it
1. Wear gloves. Hold the coloured collar while you unscrew the cap.
2. Stand the cap on something flat. Pour with the letter side down, and tilt a full bottle slowly. Stop when the top edge of your fin just goes under.
3. Stand the bottle up and let the drips run back before you pour again.
4. Tip the cap right over into the bucket and rinse it there, as about 1 ml can stay behind. Then screw it back on.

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
- The new cap is calculated, not printed. Check that the fins are easy to see and weigh the 20 ml mark.
- The new drain, flat seal and base ring joint are calculated, not printed. On the model no puddle is left round the spout, though a thin film always clings.
- With a brim-full bottle the drain is only just higher than the pouring lip, so tilt slowly for the first few doses.
- The ring was tried on one bottle in the photo. Check that it also fits the other.
