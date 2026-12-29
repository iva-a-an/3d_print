# Pipe wall clip (65 mm and 60.65 mm)

Snap-in saddle clip that holds a pipe 9 mm off the wall. A brace under the ring carries the pipe's weight into the wall, so only the top arm flexes when the pipe snaps in. Fixed with two 4 mm pan-head screws behind the pipe.

**Status:** designed and checked by computer estimate only. Not printed yet.

## Files
| File | What it is |
|---|---|
| `pipe_clip_65mm.stl` | Clip for 65 mm outside-diameter pipe |
| `pipe_clip_60.65mm.stl` | Clip for 60.65 mm outside-diameter pipe |
| `pipe_clip_65mm.scad`, `pipe_clip_60.65mm.scad` | Editable OpenSCAD models. Same file, only `pipe_d` differs. Change sizes in Window → Customizer, F6 to render, F7 to export |
| `orca_profiles/` | OrcaSlicer filament and process presets for the Elegoo Centauri Carbon (ASA) |

The STLs are in mm and already lying on their side, the strong way round, with no supports.

## Sizes
| | 65 mm | 60.65 mm |
|---|---|---|
| Pipe outside diameter | 65 | 60.65 |
| Bore (with 0.4 clearance) | 65.4 | 61.05 |
| Ring thickness / clip width | 4.5 / 20 | 4.5 / 20 |
| Opening at the front | 120° | 120° |
| Screw holes / head recess | 4.2 / 12.5 | 4.2 / 12.5 |
| Screw spacing | 24 | 24 |
| Solid weight (ASA) | about 35 g | about 34 g |

## Printing
- ASA, 6 walls, 100 % infill, 0.20 mm layers, outer brim 5 mm. See `orca_profiles/` and `../orca_profiles/asa_print_settings.md`.
- Print it lying on its side, as in the STL. The snap arm then bends along the layers, not across them.
- The screw-head recesses print sideways, so their tops may sag a little. Trim if a screw head catches.

## Fitting
1. Put both screws in through the front opening, then snap the pipe in.
2. Use wall plugs that suit your wall. The bottom screw carries most of the load.

## Checks (estimates, not tests of a printed part)
- **Strength:** 60 N on the ring (about a full pipe over a 1.2 m span between clips), with ASA's strength reduced to 70 % for summer sun. Estimated safety factor 2.98 (65 mm) and 3.35 (60.65 mm) against a target of 2. Screws, plugs, knocks and long-term creep are not included.
- **Snap fit:** with the 120° opening, the top arm has to spread about 7 mm (65) or 6.5 mm (60.65) to let the pipe in. Rough hand estimate of the peak stretch at the root of that arm: about 2.1 % (65) and 2.4 % (60.65), compared with about 1 % at the earlier 140° opening. That is near the usual limit for printed ASA, so print one first and snap a pipe in. If the root of the arm turns white or cracks, raise `opening` to about 130° in the .scad.

Have someone qualified check the design and the wall fixing before relying on it.
