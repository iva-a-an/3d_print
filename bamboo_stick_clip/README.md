# Push-in bamboo stick clip (8 to 12 mm)

Holds a bamboo stick of 8 to 12 mm level and parallel to a brick wall. One piece, no clamp screws: push the stick down from the top, and a spring strip behind it gives way, then presses it forward under a lip. To take it out, push the stick towards the wall and lift. Use at least two per stick.

This is the screw-free alternative to `../bamboo_stick_horizontal_holder/`.

**Status:** designed and checked by computer estimate only. Not printed yet, and the presets have not been test-sliced. The spring could not be fully checked, so **print the fit test first**.

## Files
| File | What it is |
|---|---|
| `bamboo_stick_clip_fit_test.stl` | Just the spring and lip, about 15 g. Print this first |
| `bamboo_stick_clip.stl` | The clip. Print at least two per stick |
| `bamboo_stick_clip_pair.3mf` | Two clips laid out, with walls and infill set |
| `bamboo_stick_clip.scad` | Editable OpenSCAD model. Set `part` at the top to `clip`, `fit_test` or `assembly`, F6 to render, F7 to export |
| `orca_profiles/` | OrcaSlicer filament and process presets for the Elegoo Centauri Carbon (ASA) |
| `source/` | The same model in Partdown, used by the [online 3D design](https://claude.ai/artifact/PGV5R42siPHPRuReb8ntn7) (private) |
| `preview.png` | The clip with a stick about to go in, drawn by OpenSCAD |

The STLs are in mm and already lying on their side, the strong way round, with no supports. The OpenSCAD model matches the clip STL to within 0.01 % by volume.

## Sizes (mm)
| What | Value |
|---|---|
| Clip | 27 wide x 98 tall x 44 deep |
| Clear space behind the stick | 22 with a 12 mm stick, 26 with an 8 mm one |
| Wall screw holes | 2, one above the other, 77 apart, 5.5 across |
| Spring thickness | 2.8 at the foot, 1.8 at the top |
| Solid weight (ASA) | about 78 g each |

## Hardware, per clip
- 2x 5 x 60 mm stainless pan head wall screws, with 10 mm washers and 6 mm plugs
- A long screwdriver bit: the lower screw sits at the bottom of a 12 mm hole through the hook

## Printing
ASA. In OrcaSlicer: File → Import → Import Configs, and pick both files in `orca_profiles/`. Then choose `Bamboo_Clip_ASA` (filament) and `Bamboo_Clip_ASA_strong_0.20mm` (process).

| What | Full path in Orca | Value |
|---|---|---|
| Layer height | Process → Quality → Layer height → Layer height | 0.2 |
| Walls | Process → Strength → Walls → Wall loops | 5 |
| Infill | Process → Strength → Infill → Sparse infill density | 100 % |
| Supports | Process → Support → Enable support | Off |
| Brim | Process → Others → Bed adhesion → Brim type / Brim width | Outer brim only / 8 mm |
| Nozzle | Filament → Filament → Print temperature → Nozzle | 270 first layer / 265 |
| Bed | Filament → Filament → Bed temperature → Textured PEI Plate | 100 / 100 |

- **Don't turn the part.** On its side, the spring and hook bend along the layers. Standing up, the spring could split.
- **Trim the brim out of the spring slot** before trying a stick.
- The side web prints as a bridge over the spring with a 1.4 mm gap. Check that the spring moves freely.
- Keep the door and lid closed, and let the plate cool with the door shut.
- More on ASA: `../hydroponic/orca_profiles/asa_print_settings.md`

## Fit test
Push your thickest and thinnest stick into the test piece several times. The spring should click and come back. If its foot turns white or cracks, don't print the clips: lower `leaf_root` or `overhang` a little in the .scad and try again. If a thin stick slips out, raise `overhang`.

## Fitting
1. Check for cables and pipes. The screws go in one **upright** mortar joint, 77 mm apart, near its top and bottom ends. Use the same brick course for every clip, so the stick comes out level.
2. Drill 6 mm holes in the mortar, fit the plugs, and screw the clip on with washers.
3. **Tug hard on each clip** before loading it. Old or crumbly mortar holds much less.
4. Push the stick straight down until it clicks under the lip.
5. For shade cloth or a windy spot, add a cable tie around the stick and hook: a gust that pushes in and up at once is just how the stick is released.
6. Cap any stick end that sits at face height.

## Checks (estimates, not tests of a printed part)
Per clip, printed in ASA.

| Load | Safety factor | Target | Result |
|---|---|---|---|
| Gust pulls the stick outward, 200 N at 50 °C | 2.06 | 2 | Narrow estimated pass |
| Gust lifts the stick, 200 N at 50 °C | 2.17 | 2 | Narrow estimated pass |
| 4 kg for 3,000 hours at 60 °C | 4.2 | 2 | Estimated pass |
| 4 kg for 10 years at 35 °C | 5.3 | 2 | Estimated pass |
| Pushing in a 12 mm stick | 2.2 | 1.5 | **Not proven**: bends too far for the solver. 0.68 for a poor print, so the spring could snap |

- In a simulation of two clips, 8, 10 and 12 mm sticks went in with about 14 to 29 N and stayed in under a 40 N upward tug.
- An 8 mm stick can lift almost 5 mm before the lip stops it, so it may rattle.
- With a 12 mm stick the spring stays slightly bent, so in hot sun it will slowly relax and press less. The lip should still hold the stick.
- Not included: how well plugs hold in mortar (a 200 N gust pulls about 240 N on the lower screw), the bamboo itself, repeated flapping, and long-term sun damage.

Have someone qualified check the design and the wall fixing before relying on it.

## Design rules used
- [Bayer snap-fit guide](https://fab.cba.mit.edu/classes/S62.12/people/vernelle.noel/Plastic_Snap_fit_design.pdf): taper the spring, round its foot, use a sloped lead-in, and allow only about 60 % of the one-time stretch for repeated use. It lists no ASA figure; its PC/ABS figure gives a 1.5 % limit, against a hand estimate of about 1.3 % here.
- [Core77](https://www.core77.com/posts/65318/How-to-Design-Snap-Fit-Components): print snap arms flat on the bed. A square catch does not release by itself.
- Not met: a snap should ideally be unloaded once closed. This spring keeps a light press on the stick instead.
