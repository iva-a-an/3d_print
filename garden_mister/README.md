# Fingertip garden mister

A tiny spray nozzle for running many on one line, up to about 12 at a time. It is 14 mm across and about 30 mm tall. Each one sits on the end of its own short small hose (about 6 mm), teed off the 19 mm garden hose. One body takes either of two screw-on caps:

- **Drip cap** (18 fine flutes): adjusts from a slow drip to a gentle spray over two turns.
- **Mist cap** (10 deep flutes): fine spray only, not adjustable. Screw it down tight.

The nozzle snaps into a soil spike, a pole mount or a pot-rim clamp.

**Status:** version 3 of the nozzle (2026-12-30), not printed yet. Printed and tested so far: the hose barb fits well. The version 2 nozzle failed: its thread printed broken, the tighter caps did not sit level, and the spray either poured or splashed 1 m away. **Old bodies and old caps don't fit the new ones.** Printed spikes, pole mounts and clamps still fit.

![Preview](preview.png)

## Files
| File | What it is |
|---|---|
| `garden_mister_body.stl` | Nozzle body with the hose barb, for both caps |
| `garden_mister_drip_cap_gap_0.10mm.stl`, `..._0.15mm.stl`, `..._0.20mm.stl` | Drip and gentle-spray cap in three fits. Start with 0.15 |
| `garden_mister_mist_cap_gap_0.10mm.stl`, `..._0.15mm.stl`, `..._0.20mm.stl` | Mist cap in three fits. Start with 0.15 |
| `garden_mister_spike.stl` | Mount for soil |
| `garden_mister_pole_mount.stl` | Mount for poles of about 8 to 50 mm |
| `garden_mister_rim_clamp.stl`, `garden_mister_rim_screw.stl` | Mount for pot rims up to 18 mm thick |
| `garden_mister.scad` | Editable OpenSCAD model. Set `part` at the top, F6 to render, F7 to export |
| `orca_profiles/` | OrcaSlicer presets (ASA): 0.12 mm for the body and caps, 0.20 mm for the mounts |
| `source/` | The same model in Partdown, used by the online 3D design |

The STLs are in mm and already the right way up, with no supports. They come from the online design, which is the version that was strength checked. The OpenSCAD parts match them to within about 1 % by volume.

## To buy
- One take-off fitting per mister, to join its small hose to the 19 mm hose
- Two UV-proof cable ties, up to 5.4 mm wide, per pole mount

No O-rings, screws or bolts.

## Printing
ASA. In OrcaSlicer: File → Import → Import Configs, and pick all the files in `orca_profiles/`. Filament: `Garden_Mister_ASA`. Process: **`Garden_Mister_ASA_nozzle_0.12mm` for the body and caps**, `Garden_Mister_ASA_watertight_0.20mm` for the mounts. The presets have not been test-sliced, so look through the preview.

| What | Full path in Orca | Body and caps | Mounts |
|---|---|---|---|
| Layer height | Process → Quality → Layer height → Layer height | 0.12 | 0.2 |
| Scarf seam | Process → Quality → Seam → Scarf joint seam | None | Contour and hole |
| Walls | Process → Strength → Walls → Wall loops | 4 | 4 |
| Infill | Process → Strength → Infill → Sparse infill density | 100 % | 100 % |
| Outer / inner wall speed | Process → Speed → Other layers speed → Outer wall / Inner wall | 40 / 60 mm/s | 60 / 90 mm/s |
| Supports | Process → Support → Enable support | Off | Off |
| Brim | Process → Others → Bed adhesion → Brim type / Brim width | Outer brim only / 5 mm | same |

Nozzle 270 / 265 °C (Filament → Filament → Print temperature → Nozzle) and bed 100 °C (Filament → Filament → Bed temperature → Textured PEI Plate).

- **Don't turn the parts.** The body stands on its flat outlet face with the barb up, and the caps lie on their roofs.
- Print the body and several caps together, so each small layer has time to cool. That matters for a clean thread.
- Trim all the brim off the body's flat face. The mist cap seals on it.
- Keep the door and lid closed, and let the plate cool with the door shut. More on ASA: `../hydroponic/orca_profiles/asa_print_settings.md`

## Test in this order
Print one body, the drip cap in 0.15 and the mist cap in 0.15. Add the 0.10 and 0.20 caps if you want to compare fits in one go, and mark each one with a pen.

1. **Dry fit.** Screw each cap on. It should start straight, sit level and turn firmly. If it is loose, use the 0.10 cap. If it binds, use the 0.20 cap. If the thread is broken or uneven again, stop there.
2. **Clear the holes.** Push a 0.5 mm wire through each mist hole, and a 1 mm drill, turned by hand, through any blocked drip hole.
3. **Flush** the hose before any cap goes on.
4. **Drip cap.** Screw it on until it just touches, then open the tap slowly with your face clear. Try 1/4, 1/2, 3/4 and 1 turn open, and note how far the water goes at each.
5. **Mist cap.** Tap off, screw it down tight by hand, then open the tap.

Expected for the drip cap, by a hand formula at 1 bar at the nozzle:

| Turns open | Water | Reach |
|---|---|---|
| 0.1 | 4 L/h | drip |
| 0.25 | 9 L/h | 2 to 3 cm |
| 0.5 | 18 L/h | 7 to 13 cm |
| 0.75 | 26 L/h | 14 to 27 cm |
| 1 | 34 L/h | 24 to 45 cm |
| 2 | 59 L/h | 73 to 136 cm |

More pressure throws further: at 2 bar, 15 to 30 cm should come at roughly half to three quarters of a turn. The mist cap should use very roughly 15 L/h at 1 bar, with drops of about 0.1 to 0.2 mm by a textbook formula. That is a fine spray, not fog.

## Fitting
1. Cut the small hose square, warm the end in hot tap water, and push it over the barb up to the flange. Tug it to check that it holds.
2. Push the spike into the soil by its two shoulders, before the nozzle goes in. Check for buried pipes and cables first, and soak hard soil.
3. Turn the body so its flats face the tines, and push it in from the front until it clicks.

Turn the water off at the tap, as a shut cap may still drip. The drip cap has no seal, so some dribble down its thread is likely. Tighten the rim clamp with fingers only, as a clay pot can crack.

## If something is wrong
| Problem | Change in the .scad |
|---|---|
| Cap too loose / too tight | `cap_gap` down / up, 0.05 at a time |
| Drip cap throws too far / not far enough | `port_d` up / down, 0.1 at a time |
| Drip cap adjusts too suddenly | `pin_slope` down (0.07 at least) |
| Mist too coarse / holes keep blocking | `mist_d` down / up, 0.1 at a time |
| Nozzle too hard to snap in / too loose | `grip` up / down, 0.1 at a time |

## Checks (estimates, not tests of a printed part)
For a typical ASA print. A print with badly bonded layers would fail most of these.

| Load | Safety factor | Target | Result |
|---|---|---|---|
| 30 N knock on the nozzle, front to back | 2.2 | 1.2 | Estimated pass |
| 30 N knock on the nozzle, from the side | 1.38 | 1.2 | Estimated pass |
| 120 N push into firm soil | 1.66 | 1.5 | Estimated pass |
| 20 N sideways tug on the barb tip (version 2, same barb) | 1.58 | 1.5 | Narrow estimated pass |
| Drip cap shut too hard, 105 N | 1.56 | 1.5 | Narrow estimated pass |
| Mist cap done up too tight, 105 N | 1.68 | 1.5 | Estimated pass |
| 100 N clamping a pot rim | 1.82 | 1.5 | Estimated pass |

Not included: sun damage, creep, repeated snapping and long-term water pressure. How fine the drops are and how far they fly are untested, and it won't make a true fog. Have someone qualified check the design before relying on it.

## What went wrong in version 2
- **Two modes only:** the short cone opened the outlet fully in about a third of a turn, and after that turning changed nothing. The loose thread also let the cap shift by about as much as that whole range. The outlet always fired at full pressure, so the distance could not be turned down.
- **Broken thread:** cuts made beside the friction pads removed parts of it.
- **Caps not level:** the pads touched before enough thread had caught, and one side touched before the other.

Version 3 has one unbroken thread, a plain rim that guides the cap on straight, and a long tapered pin that opens the seat a little at a time. The caps were screwed onto the body in a virtual test, from first contact to shut, with no clashes.
