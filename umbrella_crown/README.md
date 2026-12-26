# Umbrella crown and solid cap

Replacement for the broken plastic crown at the top of a 10-rib umbrella. The crown holds the rib ends on their wire and is pinned into the 8-sided pole. A solid cap replaces the old screw-in mushroom cap and clamps the fabric.

**Status:** the crown is printed, fits well and is assembled. The first cap had four thin clip legs, and they broke, so the cap is now solid. The solid cap has not been printed yet.

## Files
| File | What it is |
|---|---|
| `umbrella_fit_test.stl` | Short test of the pole fit, the pin hole and the cap socket |
| `umbrella_crown.stl` | The crown |
| `umbrella_cap_asa_3_sizes.stl` | The solid cap in three sizes, to find the best press fit. No glue |
| `umbrella_crown.scad` | Editable OpenSCAD model of all parts. Set `part` at the top to `crown`, `caps` (three sizes), `cap` (one) or `fit_test`, then render and export |
| `source/` | The same model in Partdown, used by the online 3D design |

The STLs are in mm and already the right way up for printing, with no supports.

## Printing
- ASA, 100 % infill, 0.16 mm layers
- Crown and fit test: 5 walls. Cap: 4 walls
- ASA temperatures, fan and enclosure: see `../hydroponic/asa_print_settings.md`

## Trying the fit
1. Slide the fit test into the pole. The notch marks the pin side: line it up with the pin holes. The stem is 0.15 mm smaller than each pole reading. If it's tight or loose, change `play` in `umbrella_crown.scad`.
2. The pole edge should sit on the step, with the pin holes in line. If they don't line up, change `pin_down`.

## Fitting the cap
The solid cap is forced in: its bead goes through the 6.5 mm hole and catches in the groove behind it.

| Dimples under the cap | Bead | Fit |
|---|---|---|
| 1 | 6.7 mm | Loosest |
| 2 | 6.8 mm | Middle |
| 3 | 6.9 mm | Tightest |

1. Clear any broken clip pieces out of the crown's socket. It should be 8.8 mm deep.
2. Try the caps in the printed fit test first, starting with one dimple. It has the same socket as the crown.
3. Use the tightest one that goes in without cracking anything. Press it straight in through the fabric.

To print one size only, set `bead_d` and export `cap`.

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
- The cap is solid and presses in instead of screwing in.

## Assumptions to check
- The pole edge rests on the tips of the fins, not on the round plate.
- The pin goes through the 11.86 mm pair of walls.
