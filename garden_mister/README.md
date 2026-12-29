# Fingertip garden mister

A tiny adjustable spray nozzle for running many on one line, up to about 12 at a time. It is 13.6 mm across and about 29 mm tall, of which about 11 mm is the hose barb. Each one sits on the end of its own short small hose (about 6 mm), teed off the 19 mm garden hose. The nozzle snaps into any of three mounts: a soil spike, a pole mount or a pot-rim clamp.

**Status:** first version printed on 2026-12-29. The cap sat too loose, so the cap now has two friction pads inside. The tighter cap has not been printed yet, and nothing has been tested with water. **Don't use the first, loose cap with water.** Only the cap changed: bodies and mounts already printed still fit.

It replaces a much bigger first version, which was never printed and is still in the git history.

![Preview](preview.png)

## Files
| File | What it is |
|---|---|
| `garden_mister_body.stl` | Nozzle body with the hose barb, about 1.2 g |
| `garden_mister_cap.stl` | Twist cap with the spray windows, about 0.8 g. Normal tightness, `squeeze` 0.15 |
| `garden_mister_cap_squeeze_0.05mm.stl` | The same cap, easier to turn |
| `garden_mister_cap_squeeze_0.25mm.stl` | The same cap, stiffer to turn |
| `garden_mister_spike.stl` | Mount for soil, about 15 g |
| `garden_mister_pole_mount.stl` | Mount for poles of about 8 to 50 mm |
| `garden_mister_rim_clamp.stl`, `garden_mister_rim_screw.stl` | Mount for pot rims up to 18 mm thick |
| `garden_mister.scad` | Editable OpenSCAD model. Set `part` at the top, F6 to render, F7 to export |
| `orca_profiles/` | OrcaSlicer filament and process presets (ASA) |
| `source/` | The same model in Partdown, used by the online 3D design |

The STLs are in mm and already the right way up, with no supports. They come from the online design, which is the version that was strength checked. The OpenSCAD parts match them to within about 1 % by volume.

## To buy
- One take-off fitting per mister, to join its small hose to the 19 mm hose
- Two UV-proof cable ties, up to 5.4 mm wide, per pole mount

No O-rings, screws or bolts.

## Printing
ASA. **Print one body, cap and spike first.** Test the hose, thread and snap before a batch. In OrcaSlicer: File → Import → Import Configs, and pick both files in `orca_profiles/`. Then choose `Garden_Mister_ASA` (filament) and `Garden_Mister_ASA_watertight_0.20mm` (process).

| What | Full path in Orca | Value |
|---|---|---|
| Layer height | Process → Quality → Layer height → Layer height | 0.2 |
| Walls | Process → Strength → Walls → Wall loops | 4 |
| Infill | Process → Strength → Infill → Sparse infill density | 100 % |
| Supports | Process → Support → Enable support | Off |
| Brim | Process → Others → Bed adhesion → Brim type / Brim width | Outer brim only / 5 mm |
| Nozzle | Filament → Filament → Print temperature → Nozzle | 270 first layer / 265 |
| Bed | Filament → Filament → Bed temperature → Textured PEI Plate | 100 / 100 |

- **Don't turn the parts.** The body stands upside down with its barb up, the cap lies on its roof, and the mounts lie on their backs so the snap tines bend along the layers.
- For a batch, add one part and make copies of it on the bed. Printing several bodies and caps at once also gives each tiny layer time to cool.
- Clean the brim off the outlet face of the body: the cap shuts on the small bevel there.
- Keep the door and lid closed, and let the plate cool with the door shut. More on ASA: `../hydroponic/orca_profiles/asa_print_settings.md`

## Choosing the cap
How tight the cap feels depends a lot on the printer, so print all three caps and compare. They look alike, so mark each one with a pen as you take it off the bed.

1. Start with 0.05, on a body you already have. Screw it fully on and off a few times.
2. Go on to 0.15, then 0.25, only while the cap is still too easy to turn. Stop if one jams or creaks, as forcing it could crack the cap.
3. Keep the one that turns firmly with your fingers and stays where you leave it. If 0.25 is still loose, set `squeeze` to 0.3 in the .scad and export the cap again.

The pads wear with use and ASA relaxes over time, so check now and then that the cap still turns stiffly.

## Fitting
1. Pick any strings out of the water hole with a toothpick. Don't widen it.
2. Cut the small hose square, warm the end in hot tap water, and push it over the barb up to the flange. Tug it to check that it holds.
3. Before any cap goes on, run water through to flush the line. Grit blocks a 1.6 mm outlet.
4. Screw the cap on until it just touches. That is shut. Don't force it.
5. Push the spike into the soil by its two shoulders, before the nozzle goes in. Check for buried pipes and cables first, and soak hard soil.
6. Turn the body so its flats face the tines, and push it in from the front until it clicks.
7. Open the tap slowly, then open the caps one by one, starting from the far end of the line.

A cap a little open is meant to give the finest drops, and one full turn the most water. Water flies out all round. Turn the water off at the tap, as a shut cap may still drip. Tighten the rim clamp with fingers only, as a clay pot can crack.

**Water use (rough hand formula, at 1 bar at the nozzle):** about 40 to 60 L/h each when wide open, so about 500 to 700 L/h for 12.

## If something is wrong
| Problem | Change in the .scad |
|---|---|
| Hose too loose or too tight | `barb_d`, `shank_d` |
| Too much water, or the far misters are weak | `outlet_d` down (blocks more easily) |
| Nozzle too hard to snap in / too loose | `grip` up / down, 0.1 at a time |
| Cap too loose / too tight | `squeeze` up / down (0 to 0.3), 0.05 at a time |

## Checks (estimates, not tests of a printed part)
For a typical ASA print. A print with badly bonded layers would fail at least five of the six.

| Load | Safety factor | Target | Result |
|---|---|---|---|
| 30 N knock on the nozzle, front to back | 2.2 | 1.2 | Estimated pass |
| 30 N knock on the nozzle, from the side | 1.38 | 1.2 | Estimated pass |
| 120 N push into firm soil | 1.66 | 1.5 | Estimated pass |
| 20 N sideways tug on the barb | 1.58 | 1.5 | Narrow estimated pass |
| Cap shut too hard, 105 N on its cone | 1.56 | 1.5 | Narrow estimated pass |
| 100 N clamping a pot rim | 1.82 | 1.5 | Estimated pass |

Turning force at the cap's edge, simulated: about 44 N with a typical print at 0.15, but only about 2.5 N if the printer prints loose. It could be off by half. The water pushes on the cap only at the small outlet, a few newtons by hand estimate, so the pads are mainly meant to stop knocks and vibration loosening it.

Not included: sun damage, creep, repeated snapping and long-term water pressure. How fine the drops are and how far they fly are untested, and it won't make a true fog. Have someone qualified check the design before relying on it.
