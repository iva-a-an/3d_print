# Small push-in bamboo stick clip (8 to 12 mm)

A small J hook that holds a bamboo stick of 8 to 12 mm level and parallel to a wall, for climbing plants or a hose. One piece, under 40 mm in every direction, one wall screw. Push the stick down from the top: a thin folded spring behind it gives way, then presses it forward under the lip. To take it out, push the stick towards the wall and lift. Use at least two per stick.

For light use only. For shade cloth or strong wind, see the bigger clamp version in `../bamboo_stick_horizontal_holder/`.

**Status:** designed and checked by computer estimate only. Not printed yet, and the presets have not been test-sliced. An earlier, 98 mm tall version of this clip is in the git history.

## Files
| File | What it is |
|---|---|
| `bamboo_stick_clip.stl` | One clip |
| `bamboo_stick_clip_pair.3mf` | Two clips laid out, with walls and infill set |
| `bamboo_stick_clip.scad` | Editable OpenSCAD model. Set `part` at the top to `clip` or `assembly`, F6 to render, F7 to export |
| `orca_profiles/` | OrcaSlicer filament and process presets for the Elegoo Centauri Carbon (ASA) |
| `source/` | The same model in Partdown, used by the [online 3D design](https://claude.ai/artifact/PGV5R42siPHPRuReb8ntn7) (private) |
| `preview.png` | The clip with a stick about to go in, drawn by OpenSCAD |

The STL is in mm and already lying on its side, the strong way round, with no supports. The OpenSCAD model matches it to within 0.02 % by volume.

## Sizes (mm)
| What | Value |
|---|---|
| Clip | 39.7 tall x 37 deep x 27 wide |
| Clear space behind the stick | 20 with a 12 mm stick, 24 with an 8 mm one |
| Wall screw hole | 1, 5.5 across, 3 off centre |
| Spring thickness | 1.4 |
| Solid weight (ASA) | about 20 g each |

## Hardware, per clip
- 1x 5 x 50 mm stainless pan head wall screw, with a 10 mm washer and a 6 mm plug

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

- **Don't turn the part.** On its side, the spring and hook bend along the layers, not across them.
- **Print one first.** Trim any brim around the spring, check that the spring moves freely (the side web bridges 2 mm above it), then push your thickest and thinnest stick in a few times. If the spring turns white or cracks, lower `leaf_t` or `overhang` a little in the .scad. If a thin stick slips out, raise `overhang`.
- More on ASA: `../hydroponic/orca_profiles/asa_print_settings.md`

## Fitting
1. Check for cables and pipes. Any mortar joint works, level or upright. Mount every clip the same way round, and measure between the screw holes.
2. Drill a 6 mm hole in the mortar, fit the plug, and screw the clip on with the washer. Two clips and the stick stop each other turning.
3. **Tug on each clip** before loading it. Old or crumbly mortar holds much less.
4. Push the stick straight down until it clicks under the lip.
5. With an 8 mm stick or in a windy spot, add a cable tie around the stick and hook.
6. Cap any stick end that sits at face height.

## Checks (estimates, not tests of a printed part)
Per clip, printed in ASA. Target safety factor: 2.

| Load | Safety factor | Result |
|---|---|---|
| Gust pulls the stick outward, 60 N at 50 °C | 2.33 | Estimated pass |
| Stick pulled up, 30 N at 50 °C | 2.16 | Estimated pass. Failed at 60 N (1.08), but the stick should pop out before that |
| 2 kg for 3,000 hours at 60 °C | 2.05 | Narrow estimated pass |
| 2 kg for 10 years at 35 °C | 2.64 | Estimated pass |

- **Hold against lifting is uncertain:** with low friction, a straight upward pull of only about 4 N (8 mm stick), 15 N (10 mm) or 24 N (12 mm) per clip could release it. An 8 mm stick can also rattle 4 to 5 mm.
- **Wind:** 60 N is very roughly 0.25 m² of shade cloth per clip at 70 km/h, so this is not a shade cloth mount.
- Spring stretch with a 12 mm stick: about 1.3 to 1.5 %, close to the 1.5 % limit used for repeated snapping. With a thick stick left in, the spring stays slightly bent and will slowly relax in hot sun. The lip should still hold the stick.
- Not included: how well the plug holds in mortar (a 60 N gust pulls about 120 N on the screw), the bamboo itself, repeated flapping, and long-term sun damage.

Have someone qualified check the design and the wall fixing before relying on it.

## Design rules used
- [Bayer snap-fit guide](https://fab.cba.mit.edu/classes/S62.12/people/vernelle.noel/Plastic_Snap_fit_design.pdf): round the spring's root, use a sloped lead-in, and allow only about 60 % of the one-time stretch for repeated use. It lists no ASA figure; its PC/ABS figure gives the 1.5 % limit.
- [Core77](https://www.core77.com/posts/65318/How-to-Design-Snap-Fit-Components): print snap arms flat on the bed. A square catch does not release by itself.
- Not met: a snap should ideally be unloaded once closed. This spring keeps a light press on the stick instead.
