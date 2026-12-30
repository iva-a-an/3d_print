# Horizontal bamboo stick holder (8 to 12 mm)

Holds a bamboo stick of 8 to 12 mm level and parallel to a brick wall, for climbing plants, a hose or irrigation line, or light shade cloth. Use at least two per stick. Each one is a bracket and a clamp cap: matching V grooves grip the stick and two M5 screws close them. Undo the screws to swap the stick.

For a version without clamp screws, see `../bamboo_stick_clip/`.

**Status:** designed and checked by computer estimate only. Not printed yet, and the presets have not been test-sliced. One strength check **failed**, see [Checks](#checks-estimates-not-tests-of-a-printed-part).

## Files
| File | What it is |
|---|---|
| `bamboo_stick_bracket.stl` | The bracket that screws to the wall. Print one per holder |
| `bamboo_stick_cap.stl` | The clamp cap. Print one per holder |
| `bamboo_stick_holder_pair.3mf` | Two of each, laid out on the plate, with walls, infill and supports set |
| `bamboo_stick_horizontal_holder.scad` | Editable OpenSCAD model. Set `part` at the top to `bracket`, `cap` or `assembly`, F6 to render, F7 to export |
| `orca_profiles/` | OrcaSlicer filament and process presets for the Elegoo Centauri Carbon (ASA) |
| `source/` | The same model in Partdown, used by the [online 3D design](https://claude.ai/artifact/PGV5R42siPHPRuReb8ntn7) (private; it now shows the clip, and this one is in its version history) |
| `preview.png` | The assembly, drawn by OpenSCAD |

The STLs are in mm and already the right way up for printing, with no supports. They come from the online design, which is the version that was strength checked. The OpenSCAD model matches it to within 0.1 % by volume.

## Sizes (mm)
| What | Value |
|---|---|
| Wall plate | 76 wide x 56 tall x 8 thick |
| Clear space behind the stick | about 22 to 23. The nut slots stop it going closer |
| Wall screw holes | 2, side by side, 54 apart, 5.5 across |
| Clamp screw holes | 5.4 |
| Solid weight (ASA) | about 83 g per holder, 166 g for a pair |

## Hardware, per holder
- 2x 5 x 50 mm stainless pan head wall screws, with 10 mm washers and 6 mm plugs (8 mm plugs are too tight for a 10 mm joint)
- 2x M5 x 40 stainless button head screws, 2x M5 nuts, 4x M5 washers

## Printing
ASA. In OrcaSlicer: File → Import → Import Configs, and pick both files in `orca_profiles/`. Then choose `Bamboo_Stick_ASA` (filament) and `Bamboo_Stick_ASA_strong_0.20mm` (process).

| What | Full path in Orca | Value |
|---|---|---|
| Layer height | Process → Quality → Layer height → Layer height | 0.2 |
| Walls | Process → Strength → Walls → Wall loops | 5 |
| Infill | Process → Strength → Infill → Sparse infill density | 100 % |
| Supports | Process → Support → Enable support | Off |
| Brim | Process → Others → Bed adhesion → Brim type / Brim width | Outer brim only / 8 mm |
| Nozzle | Filament → Filament → Print temperature → Nozzle | 270 first layer / 265 |
| Bed | Filament → Filament → Bed temperature → Textured PEI Plate | 100 / 100 |

- **Don't turn the parts.** The bracket stands on its bottom edge and the cap lies on its side. Printed flat, the layers pulled apart in the strength checks.
- Keep the door and lid closed, and let the plate cool with the door shut.
- On the first print, check that an M5 nut and washer slide into the side slots, and that the slot roofs did not sag.
- More on ASA: `../hydroponic/orca_profiles/asa_print_settings.md`

## Fitting
1. Check for cables and pipes. Pick one level mortar joint for all the holders, so the stick comes out level.
2. Drill 6 mm holes in the mortar, 54 mm apart, a little deeper than the plugs and screws reach. Fit the plugs and screw the bracket on with washers.
3. **Tug hard on each bracket** before loading it. Old or crumbly mortar holds much less.
4. Slide a nut and washer into each side slot, with the washer towards the stick. Hang the cap on loosely with the M5 screws and washers.
5. Lay the stick in the groove and tighten both screws evenly, a little at a time. **Stop as soon as the stick no longer moves.** More can crack the bracket.
6. Cap any stick end that sits at face height. Check the screws after a day, then every few months.

## Checks (estimates, not tests of a printed part)
Per holder, printed in ASA. Target safety factor: 2.

| Load | Safety factor | Result |
|---|---|---|
| Gust pulls the stick outward, 200 N at 50 °C | 2.6 bracket, 3.5 cap | Estimated pass |
| Gust pulls the stick down, 200 N at 50 °C | 2.25 | Estimated pass |
| 4 kg for 3,000 hours at 60 °C | 2.34 | Estimated pass |
| 4 kg for 10 years at 35 °C | 2.93 | Estimated pass |
| Clamp screws overtightened to about 0.5 N m, cap | 2.09 | Estimated pass |
| Clamp screws overtightened to about 0.5 N m, bracket | **1.51** | **Fail**, and 0.92 for a poor print |

- The gust checks assume lightly tightened clamp screws, 100 N each. An earlier shape failed a hot gust with 300 N each, and that was not rerun on this shape.
- Shade cloth: 200 N is very roughly 0.8 m² of cloth per holder in a 70 km/h wind (hand estimate). Twice the wind speed pulls about four times harder, so take the cloth down before storms.
- Not included: how well plugs hold in mortar (possibly the weakest point), the bamboo itself, repeated flapping, and long-term sun damage.

Have someone qualified check the design and the wall fixing before relying on it, especially where people walk underneath.
