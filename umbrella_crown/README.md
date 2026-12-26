# Umbrella crown and clip-on cap

Replacement for the broken plastic crown at the top of a 10-rib umbrella. The crown holds the rib ends on their wire and is pinned into the 8-sided pole. A clip-on cap replaces the old screw-in mushroom cap and clamps the fabric.

**Fit test printed once:** the 8-sided shape was right, but the stem was a little loose at 0.30 mm smaller than the pole. It is now 0.15 mm smaller. The crown and cap have not been printed yet.

The fit test's stem is 10 mm long. The crown's is 14.4 mm.

## Files
| File | What it is |
|---|---|
| `umbrella_fit_test.stl` | Print first. Checks the pole fit, the pin hole and the cap clip |
| `umbrella_crown.stl` | The crown |
| `umbrella_clip_cap.stl` | The cap |
| `umbrella_crown.scad` | Editable OpenSCAD model of all three parts. Set `part` at the top to `crown`, `cap` or `fit_test`, then render and export |
| `source/` | The same model in Partdown, used by the online 3D design |

The STLs are in mm and already the right way up for printing, with no supports.

## Printing
- ASA, 100 % infill
- Crown and fit test: 0.16 mm layers, 5 walls. Cap: 0.12 mm layers, 4 walls
- Temperatures, fan and enclosure: see `../hydroponic/asa_print_settings.md`

## Trying the fit
1. Slide the fit test into the pole. The notch marks the pin side: line it up with the pin holes. The stem is 0.15 mm smaller than each pole reading. If it's tight or loose, change `play` in `umbrella_crown.scad`.
2. The pole edge should sit on the step, with the pin holes in line. If they don't line up, change `pin_down`.
3. Clip the cap into the socket underneath, with the fabric in between. If it's too loose or too tight, change `bead_d`.

## Measurements (mm)
| What | Value |
|---|---|
| Pole inside, four pairs of opposite walls in order | 11.86, 12.20, 12.40, 12.20 |
| Pole edge to pin centre | 3.7 |
| Pin diameter | 1.88 |
| Clear depth below the pin | 17 |
| Old plate diameter / thickness | 21.3 / 1.4 |
| Old fin height | 5.22 |
| Old slot width, number of slots | 3.25, 10 |
| Old wire groove: width, lower edge, depth | 2.62, 3.5, 1.45 |
| Rib end: thickness, width, hole edge to tip | 2.5, 4.66, 1.62 |
| Wire diameter | 0.78 |
| Old cap post diameter | 7 |
| Fabric thickness | 0.8 |

## Changes from the original
- The stem goes 14.4 mm into the pole, about 10.7 mm past the pin. The old one tore at the pin.
- Fins are 6.2 mm tall, so there is solid plastic above the wire groove.
- Slots are 3.0 mm wide, so the fins have thicker roots.
- The cap clips in instead of screwing in.

## Assumptions to check
- The pole edge rests on the tips of the fins, not on the round plate.
- The pin goes through the 11.86 mm pair of walls.
