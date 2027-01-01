# Pour spout with a 15 ml measuring cap, 36.58 mm neck

A screw-on pour spout for a bottle with a wider neck than the 1 L nutrient bottles. It's closed by a cap that is also the measuring cup. Three fins inside mark 5, 10 and 15 ml, and are read from above, so the cap doesn't need to be clear.

**Status:** the test ring is printed and fits the bottle well. The other parts are not printed yet. It's the wider version of the [27.75 mm design](../pour_spout_measuring_cap_27.75mm_neck/), which was printed and works well.

![Preview](preview.png)

## Files
| File | What it is | Print |
|---|---|---|
| `pour_spout_test_ring.stl` | Short thread test. Print this first | 1 |
| `pour_spout.stl` | Spout with its collar and flat foot | 1 |
| `pour_spout_base_ring.stl` | Screws onto the bottle and holds the spout | 1 |
| `pour_spout_measuring_cap_15ml.stl` | Cap and measuring cup | 1 |
| `pour_spout_bottle_seal_tpu.stl` | Flat seal for the bottle's rim. It can be cut from sheet instead | 1 |
| `pour_spout_bottle_seal_petg_0.4mm.stl` | Thin bottle seal to try in PETG, in place of the TPU one. Untested | 1 |
| `pour_spout_cap_seal_tpu.stl` | Soft seal for the cap's rim. Same as the 27.75 mm design's | 1 |
| `pour_spout_measuring_cap.scad` | Editable OpenSCAD model of all parts. Set `part` at the top, then render and export | |
| `source/` | The same model in Partdown, used by the online 3D design | |

The STLs are in mm and already the right way up, with no supports. There is no hardware to buy. The cap's thread is the same as on the 27.75 mm design, so the 15 and 20 ml caps screw into either collar.

## Printing
Import the presets with File → Import → Import Configs. They are the same as for the 27.75 mm design.

| Part | Filament | Process preset in `orca_profiles/` |
|---|---|---|
| Spout | PETG | `Pour_Spout_PETG_0.20mm` |
| Base ring, test ring | PETG | `Pour_Spout_base_ring_PETG_0.20mm` |
| Measuring cap | PETG, white or another light solid colour | `Pour_Spout_measuring_cap_PETG_0.20mm` |
| Seals | TPU | `Pour_Spout_seals_TPU_0.20mm` |

What the presets set:

| What | Full path in Orca | Spout | Base ring | Cap | Seals |
|---|---|---|---|---|---|
| Layer height | Process → Quality → Layer height → Layer height | 0.2 | 0.2 | 0.2 | 0.2 |
| Walls | Process → Strength → Walls → Wall loops | 5 | 5 | 4 | 4 |
| Infill | Process → Strength → Infill → Sparse infill density | 100 % | 100 % | 100 % | 100 % |
| Outer / inner wall speed | Process → Speed → Other layers speed → Outer wall / Inner wall | default | default | default | 18 / 22 mm/s |
| Supports | Process → Support → Enable support | Off | Off | Off | Off |
| Brim | Process → Others → Bed adhesion → Brim type / Brim width | No-brim | Outer brim only / 5 mm | default | default |
| Elephant foot | Process → Quality → Precision → Elephant foot compensation | 0.15 | default | default | default |

They set the process only. For temperatures and cooling, choose your own PETG preset, and for the seals `X300 Case - TPU 95A` from the phone case's `orca_profiles/` folder. Dry the filament first. ASA suits the spout and base ring if the bottle lives outdoors. Clear any strings from the drain hole behind the spout.

## Trying the fit
Try the test ring on the bottle before you print anything else. It should spin on by hand for about two turns. It measures 34.98 mm across its ridges and 37.38 mm across its grooves.
- Jams after about one turn: the pitch is wrong. Measure it on the bottle, set `thread_pitch`, and export the ring again.
- Too tight to start: raise `thread_gap` by 0.2 mm.
- Pulls straight off: lower `thread_gap` by 0.2 mm.
- Spout tight in its base ring: raise `joint_gap` by 0.2 mm and print the ring again.
- Measuring cap tight in its collar: raise `cap_gap` by 0.2 mm and print the spout again.

## Trying a thin PETG bottle seal
`pour_spout_bottle_seal_petg_0.4mm.stl` is 0.4 mm thick, two layers, so it can bend a little to follow the rim. PETG doesn't squash like TPU or rubber, so it may weep. Do the water test before you trust it.
- Turn on ironing for a smoother top: Process → Quality → Ironing → Ironing type → Topmost surface. Put that side against the bottle's rim.
- If it weeps, tighten the base ring once. If it still weeps, use a soft seal.
- The cap seal has to stay 1.6 mm thick. `pour_spout_cap_seal_tpu.stl` can be printed in PETG for a trial, but it's less likely to seal.

## Using it with an alkaline silica supplement
This bottle holds a silica supplement with a pH of about 11, by its safety data sheet. PETG's makers' charts rate it poorly with alkalis, so treat PETG parts as a trial: rinse the spout and cap after use, and replace them if they craze, go cloudy or crack. ASA should last better.
- Silica dries to a hard crust that can jam the threads and spoil the seals. Rinse and wipe before it dries.
- Don't share the cap with A or B concentrate, even though it fits. Silica mixed with them forms solids.
- Refit the bottle's own cap for storage.

## Cutting the bottle seal from sheet
Cut a flat ring **34.5 mm across with a 24 mm hole**. Any thickness from **0.3 to 2 mm** should tighten fully.
- Thin silicone, rubber or closed-cell foam, 0.5 to 2 mm, should last best.
- Plain paper goes soft, so use it only for a quick trial with water.
- Don't make the hole smaller than 20.5 mm, or it covers the edge of the spout and the drain.

## Putting it together
1. Screw the spout down into the wide end of the base ring until its flat foot stops hard on the step inside. If the two ever come apart in use, put a drop of glue on this thread, away from the flat foot.
2. Push the bottle seal up from below, past the thread, flat against the foot.
3. Drop the cap seal over the spout, flat on the ledge inside the collar.
4. Screw the cap on, open end down, until its rim presses on the soft seal.

## Testing with water
Scrape every bit of the torn foil seal off the bottle's rim, trim any plastic flash and wipe it clean first. The soft seal needs a smooth, clean rim.

1. Fill an empty bottle with water. Turn the base ring to tighten it on, then screw on the cap.
2. Lay it on its side over a sink for ten minutes. If it weeps at the neck, tighten the base ring. If it weeps at the cap, tighten the cap.
3. Pour a few times, stand it up for a few seconds, then look round the spout. The drips should have run back.

## Reading and checking the cap
Stand the cap on something level and look in from above. Pour until the **top edge of your fin just goes under**, then stop.

| Mark | Volume in the exported STL |
|---|---|
| 5 | 5.00 ml |
| 10 | 9.99 ml |
| 15 | 14.99 ml |

Expect about ±0.5 ml at any mark until you've checked yours. Zero the empty cap on a scale, fill it with plain water to the 15 fin three times, and take the average. 15 g is 15 ml. If it's more than 0.5 g off, set `weighed_15` in the `.scad` to that average and print the cap again. All three fins move to suit.

## Using it
1. Wear gloves if the liquid is a concentrate. Hold the coloured collar while you unscrew the cap.
2. Stand the cap on something flat. Pour with the arrow at the bottom, and tilt a full bottle slowly.
3. Stand the bottle up and let the drips run back before you pour again.
4. Tip the cap right over and rinse it, as up to about 1 ml can stay behind. Then screw it back on.

- Keep the bottle upright and out of the sun.
- The cap isn't child-resistant. Refit the bottle's own cap for long storage or near children.

## Measurements (mm)
| What | Value |
|---|---|
| Neck across the threads | 36.58, measured |
| Neck between the threads | 31.70, measured |
| Thread pitch | 4.2, fits with the test ring |
| Neck height, rim to shoulder | 17.3, measured |
| Rim to the start of the thread | about 5, measured |
| Neck opening | about 29 to 30, estimated from a photo. The bottle seal still covers the rim |
