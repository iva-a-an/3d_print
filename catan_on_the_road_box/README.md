# Box for CATAN On the Road

A hard case to replace the game's carton. Two piles of cards sit side by side with a divider between them, and the rules lie flat on top. The name is on the lid and on all four sides, so it can be read whichever way the box sits on the shelf.

**Status:** not printed yet. The fit is checked in the model only, against the carton's size. The cards and rules themselves were not measured.

![Preview](preview.png)

The preview shows the letters filled in with paint. They print as grooves in the same colour as the box.

## Files
| File | What it is | Print |
|---|---|---|
| `catan_lid.stl` | Lid. Print this first | 1 |
| `catan_rim_test.stl` | Just the top rim of the box, to try the lid's click | 1 |
| `catan_box.stl` | Box with the divider | 1 |
| `catan_on_the_road_box.scad` | Editable OpenSCAD model. Set `part` at the top, then render and export | |
| `orca_profiles/` | OrcaSlicer filament and process presets | |

The STLs are in mm and already the right way up, with no supports. The lid prints with its top face on the plate.

## Printing
Filament: Elegoo Rapid PETG. Import both presets with File → Import → Import Configs. They have not been test-sliced. At most about 30 g for the lid, 11 g for the test and 59 g for the box.

| What | Full path in Orca | Value |
|---|---|---|
| Layer height | Process → Quality → Layer height → Layer height | 0.2 |
| Seam | Process → Quality → Seam → Seam position | Back |
| Elephant foot | Process → Quality → Precision → Elephant foot compensation | 0.15 |
| Walls | Process → Strength → Walls → Wall loops | 3 |
| Infill | Process → Strength → Infill → Sparse infill density | 15 % |
| Supports | Process → Support → Enable support | Off |

To make the name stand out, fill the grooves with a paint marker and wipe the surface before it dries.

## Trying the fit
1. Measure one pile of cards. It should be no more than 58 wide, 90.5 long and about 20 high. If not, change `pile_w`, `pile_l`, `inside_h` and `divider_h` in the `.scad`, and export all the parts again.
2. Print the lid and the rim test, and press them together. The lid should click on and lift off by hand.
   - Too tight all round: raise `lid_gap` by 0.05.
   - Click too hard: lower `click` to 0.35. Too weak: raise it to 0.55.
3. Print the box. It grips a little more firmly than the rim test, because its walls are stiffer.

## Using it
- Open it with a thumbnail in the dip under the lid, on either short end.
- Push the cards up through the holes in the base. Set `push_hole = 0` for a closed base.
- The holes let in some dust and damp. The box isn't waterproof.

## Measurements (mm)
| What | Value |
|---|---|
| Original carton, outside | 116 x 90.5 x 24.5 |
| Each card space | 58 x 90.5 |
| Inside height | 25 |
| Divider | 1.6 thick, 20 high |
| Box closed, outside | 123.6 x 96.5 x 28.4 |

## Checks
- All three meshes are watertight. Lid and box don't touch in the model when closed.
- The click ridge overlaps the lid by 0.25 on each long side as it goes on.

## Assumptions to check
- The cards have no sleeves. Sleeved cards may not fit.
- The rules are no bigger than the carton and, with the cards, no more than about 25 high.

## Ready-made alternatives
Neither page gives the box's size.
- [Organizer Card Box](https://makerworld.com/en/models/2644240-catan-on-the-road-organizer-card-box): removable card tray, sleeved and unsleeved versions.
- [Card Box - SnapLock](https://makerworld.com/en/models/2711758-catan-on-the-road-card-box-snaplock): snap-lock lid, about 2.6 h.
