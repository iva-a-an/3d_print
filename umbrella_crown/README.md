# Umbrella crown and solid cap

Replacement for the broken plastic crown at the top of a 10-rib umbrella. The crown holds the rib ends on their wire and is pinned into the 8-sided pole. A solid cap replaces the old screw-in mushroom cap and clamps the fabric.

**Status:** the crown is printed, fits well and is assembled. The first cap had four thin clip legs, and they broke, so the cap is now solid. The solid cap has not been printed yet.

## Files
| File | What it is |
|---|---|
| `umbrella_fit_test.stl` | Short test of the pole fit, the pin hole and the cap socket |
| `umbrella_crown.stl` | The crown |
| `umbrella_cap_asa.stl` | The solid cap. Tight press fit, no glue |
| `umbrella_crown.scad` | Editable OpenSCAD model of all parts. Set `part` at the top to `crown`, `cap` or `fit_test`, then render and export |
| `source/` | The same model in Partdown, used by the online 3D design |

The STLs are in mm and already the right way up for printing, with no supports.

## Printing
- ASA, 100 % infill, 0.16 mm layers
- Crown and fit test: 5 walls. Cap: 4 walls
- ASA temperatures, fan and enclosure: see `orca_profiles/` (settings explained in `../hydroponic/orca_profiles/asa_print_settings.md`)

## Trying the fit
1. Slide the fit test into the pole. The notch marks the pin side: line it up with the pin holes. The stem is 0.15 mm smaller than each pole reading. If it's tight or loose, change `play` in `umbrella_crown.scad`.
2. The pole edge should sit on the step, with the pin holes in line. If they don't line up, change `pin_down`.

## Fitting the cap
The solid cap is forced in: its 6.9 mm bead goes through the 6.5 mm hole and catches in the 7.3 mm groove behind it. It leaves 0.75 mm for the fabric under the ridge, for fabric 0.8 to 1 mm thick.

1. Clear any broken clip pieces out of the crown's socket. It should be 8.8 mm deep.
2. Try the cap in the printed fit test first. It has the same socket as the crown.
3. Press it straight into the crown through the fabric, with steady pressure.

If it won't go in, lower `bead_d` by 0.1. If the fabric is loose, lower `bead_z`. If the bead doesn't reach its groove, raise `bead_z`.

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
| Fabric thickness | 0.8 to 1 |

## Changes from the original
- The stem goes 14.4 mm into the pole, about 10.7 mm past the pin. The old one tore at the pin.
- Fins are 6.2 mm tall, so there is solid plastic above the wire groove.
- Slots are 3.0 mm wide, so the fins have thicker roots.
- The cap is solid and presses in instead of screwing in.

## Assumptions to check
- The pole edge rests on the tips of the fins, not on the round plate.
- The pin goes through the 11.86 mm pair of walls.
