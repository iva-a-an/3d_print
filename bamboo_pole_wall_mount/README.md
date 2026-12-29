# Bamboo pole wall mount (8 to 12 mm)

Holds a bamboo pole of 8 to 12 mm by one end, sticking straight out from a brick or concrete wall. Two rigid parts, a bracket and a clamp cap: matching V grooves grip the pole and four M5 screws close them. The cap moves as a whole, so no plastic has to flex to fit another pole.

**Status:** designed and checked by computer estimate only. Not printed yet, and the presets have not been test-sliced.

## Files
| File | What it is |
|---|---|
| `bamboo_mount_bracket.stl` | The bracket that screws to the wall |
| `bamboo_mount_cap.stl` | The clamp cap |
| `bamboo_pole_wall_mount.scad` | Editable OpenSCAD model. Set `part` at the top to `mount`, `cap` or `assembly`, F6 to render, F7 to export |
| `orca_profiles/` | OrcaSlicer filament and process presets for the Elegoo Centauri Carbon (ASA) |
| `source/` | The same model in Partdown, used by the online 3D design |
| `preview.png` | The assembly, drawn by OpenSCAD |

The STLs are in mm and already the right way up for printing, with no supports. They come from the online design, which is the version that was strength checked. The OpenSCAD model matches it to about 0.2 % by volume; the difference is mostly slightly smaller blends where the arm meets the plate.

## Sizes (mm)
| What | Value |
|---|---|
| Wall plate | 56 wide x 135 tall x 14 thick (at least 25 wide was needed, to span a brick joint) |
| Reach from the wall | 114 |
| Pole length in the clamp | about 80 |
| Wall screw holes | 6, in rows 117 apart, 34 side to side |
| Clamp screw holes | 5.5 |
| Solid weight, both parts (ASA) | about 337 g |

## Hardware
- 4x M5 x 70 screws and 4x M5 lock nuts, stainless
- 4x 5 x 60 mm stainless wall screws with 8 mm plugs
- 12x M5 washers, 15 mm across: one under each screw head and each lock nut

## Printing
ASA, one of each part. In OrcaSlicer: File → Import → Import Configs, and pick both files in `orca_profiles/`. Then choose `Bamboo_Mount_ASA` (filament) and `Bamboo_Mount_ASA_strong_0.20mm` (process).

| What | Full path in Orca | Value |
|---|---|---|
| Layer height | Process → Quality → Layer height → Layer height | 0.2 |
| Walls | Process → Strength → Walls → Wall loops | 6 |
| Infill | Process → Strength → Infill → Sparse infill density | 100 % |
| Supports | Process → Support → Enable support | Off |
| Brim | Process → Others → Bed adhesion → Brim type / Brim width | Outer brim only / 8 mm |
| Nozzle | Filament → Filament → Print temperature → Nozzle | 270 first layer / 265 |
| Bed | Filament → Filament → Bed temperature → Textured PEI Plate | 100 / 100 |

- **Don't turn the parts.** The bracket lies on its big flat side with the groove up, so the pole's weight bends it along the layers, not across them. The cap lies flat on its back.
- Keep the door and lid closed, and let the plate cool with the door shut. These are big solid parts, so ASA may try to lift at the corners.
- More on ASA: `../hydroponic/orca_profiles/asa_print_settings.md`

## Fitting
1. Check for cables and pipes. Hold the bracket so a level mortar joint runs behind its middle: all four holes should then land in brick. Slide it sideways if a hole falls on an upright joint.
2. Drill 8 mm holes, 60 mm deep, in brick and not in mortar. Fit the plugs and screw the bracket on with washers.
3. Hang the cap on loosely with the M5 screws, washers and lock nuts.
4. Push the thicker end of the pole in until it stops. Trim it if a knobbly joint would sit in the clamp.
5. Tighten the four screws evenly, a half turn at a time. Stop when you can't twist the pole by hand: more can crush the bamboo or crack the cap. The cap should never touch the bracket.
6. Check the screws after a day, then every few months.

## Checks (estimates, not tests of a printed part)
For a 1.5 m pole, printed in ASA.

| Load | Safety factor | Target | Result |
|---|---|---|---|
| Pulled down with 25 N m at the wall, about where the pole itself snaps | 5.9 | 2 | Estimated pass |
| Knocked sideways, 10 N at the tip | 3.6 | 3 | Estimated pass |
| 0.5 kg at the tip, 1000 hours at 60 °C | 1.56 | 1.5 | Narrow estimated pass |
| Clamp screws overtightened to about 2 N m (cap only) | 1.7 | 1.5 | Estimated pass, but 0.74 for a poor print |
| 0.5 kg at the tip for 10 years non-stop at 40 °C | 1.33 | 2 | **Fail**: ASA slowly creeps |

Don't leave 0.5 kg at the tip permanently. Wall plugs, screws and long-term sun damage are not included.

**The bamboo is the weak link.** Rough hand estimates of droop at 1.5 m:

| Pole | Nothing on it | 0.5 kg at the tip |
|---|---|---|
| 12 mm | about 2 cm | about 30 cm |
| 10 mm | about 3 cm | about 65 cm |
| 8 mm | about 4 cm | likely to break |

Have someone qualified check the design and the wall fixing before relying on it, especially where people walk underneath.
