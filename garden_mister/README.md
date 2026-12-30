# Fingertip garden mister

A tiny spray nozzle for running many on one line, up to about 12 at a time. It is 17 mm across at the umbrella and about 35 mm tall. Each one sits on the end of its own short small hose (about 6 mm), teed off the 19 mm garden hose. One body takes any of three fixed caps. There is no twist adjustment: choose the spray by choosing the cap, and screw it down tight.

| Cap | Spray | How it works |
|---|---|---|
| Orange, `spray_cap` (18 fine flutes) | gentle, 5 to 11 cm all round, by cap | one 1.5 mm hole shoots water at an umbrella that points down |
| Blue, `fine_cap` (10 deeper flutes) | finer drops and less than half the water, same reach. Not mist | the same umbrella with one 1.0 mm hole |
| Yellow, `drip_cap` (6 wide flutes) | slow trickle beside the nozzle | a maze about 1 mm wide slows the water |

The nozzle snaps into a soil spike, a pole mount or a pot-rim clamp.

**Status:** version 5 orange and blue caps (2026-12-30), not printed yet. The version 4 caps were printed and shot too far for a pot, so these point the water 35 to 60 degrees down. The yellow cap, body, barb and mounts are unchanged, so parts already printed still fit.

![Preview](preview.png)

## Files
| File | What it is |
|---|---|
| `garden_mister_body.stl` | Nozzle body with the hose barb, for all three caps |
| `pot_caps/` | Orange (`spray`) and blue (`fine`) caps, for a reach of about 5, 8 or 11 cm. One folder for each thread gap: 0.10, 0.15 and 0.20 mm |
| `garden_mister_drip_cap_gap_0.10mm.stl`, `..._0.15mm.stl`, `..._0.20mm.stl` | Drip cap in three fits |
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

- **Don't turn the parts.** The body stands on its flat outlet face with the barb up, and the caps stand on their plates or roofs.
- Print the body and several caps together, so each small layer has time to cool. That matters for a clean thread.
- Trim all the brim off the body's flat face. The caps seal on it.
- Keep the door and lid closed, and let the plate cool with the door shut. More on ASA: `../hydroponic/orca_profiles/asa_print_settings.md`

## Test in this order
Use the gap that fitted best last time, or 0.15. Print the **orange cap in all three reaches** (5, 8 and 11 cm) and mark each one, as they look alike.

1. **Drill the hole by hand**, from the open end: 1.5 mm for the orange caps, 1.0 mm for the blue ones. The holes print small on purpose, so the drill bit makes them all the same size. Turn the bit with your fingers and stop as soon as it is through, before it marks the umbrella. **Don't drill the yellow cap.**
2. **Smooth the seal.** Rub the body's flat top on fine sandpaper laid on a table until the bed texture is gone, then rinse it.
3. **Flush** the hose before any cap goes on.
4. Put the spike in the middle of the pot, pushed in to its shoulders. Screw a cap down tight by hand.
5. Open the tap slowly with your face clear. Measure how far the water lands, then try the next cap at the same tap setting.
6. Print the rest, and the blue caps, in the reach that suits the pot.

Expected reach, by hand formula. Pressure from 0.2 to 3 bar changes it by only about 1 cm on the spike or the rim clamp:

| Cap | Slope | Spike, pushed to its shoulders | Nozzle 20 cm above the soil |
|---|---|---|---|
| 5 cm | 60 degrees | 5 cm | 11 to 12 cm |
| 8 cm | 45 degrees | 7 to 8 cm | 18 to 21 cm |
| 11 cm | 35 degrees | 10 to 11 cm | 24 to 29 cm |

Stray splashes can go further: up to about 8, 14 and 20 cm on the spike. So if nothing may land beyond 15 cm, choose the 5 or 8 cm cap. These are estimates, and the estimate for version 4 was too low.

**For a spray cap, use the spike in the middle of the pot.** The rim clamp holds the nozzle only 17 mm from the pot's wall, so a third or more of the spray would land outside. The clamp suits the yellow drip cap.

Water use at 0.2 / 1 bar: orange 26 / 58 L/h, blue 12 / 26 L/h, yellow 3 / 7 L/h.

## Fitting
1. Cut the small hose square, warm the end in hot tap water, and push it over the barb up to the flange. Tug it to check that it holds.
2. Push the spike into the soil by its two shoulders, before the nozzle goes in. Check for buried pipes and cables first, and soak hard soil.
3. Turn the body so its flats face the tines, and push it in from the front until it clicks.

No cap shuts the water off, so use the tap. Take a cap off only with the water off. Tighten the rim clamp with fingers only, as a clay pot can crack.

## If something is wrong
| Problem | What to do |
|---|---|
| Cap too loose / too tight | use the next gap, or `cap_gap` down / up in the .scad |
| Water dribbles out under the cap | tighten it, then sand the body's flat top again |
| Lands too far / too near | a cap with a shorter / longer reach, or `droop` up / down (35 to 60). A lower nozzle also shortens it |
| Too much / too little water, orange or blue | `spray_d` or `fine_d` down / up, with a drill bit to match |
| Drip too slow or blocked | `maze_w` up, 0.1 at a time. Stray plastic threads in the maze can't be cleaned out, so print another |
| Nozzle too hard to snap in / too loose | `grip` up / down, 0.1 at a time |

## Checks (estimates, not tests of a printed part)
For a typical ASA print. A print with badly bonded layers would fail most of these.

| Load | Safety factor | Target | Result |
|---|---|---|---|
| 30 N knock on the nozzle, front to back | 2.1 | 1.2 | Estimated pass |
| 30 N knock on the nozzle, from the side | 1.38 | 1.2 | Estimated pass |
| 120 N push into firm soil | 1.66 | 1.5 | Estimated pass |
| 20 N sideways tug on the barb tip (version 2, same barb) | 1.58 | 1.5 | Narrow estimated pass |
| Orange cap done up too tight, 105 N | 2.59 | 1.5 | Estimated pass |
| Orange umbrella knocked at its edge, 30 N | 2.53 | 1.5 | Estimated pass (weakest reach) |
| 100 N clamping a pot rim | 1.82 | 1.5 | Estimated pass |

The blue and yellow caps were not strength tested. Not included: sun damage, creep, repeated snapping and long-term water pressure. How fine the drops are and how far they fly are untested, and it won't make a true fog. Have someone qualified check the design before relying on it.

## What earlier versions taught
- **Version 2:** friction pads and cuts in the thread broke it up and tipped the cap. The short cone was fully open after about a third of a turn, so there were only two modes.
- **Version 3:** a printed thread and pin can't be repeated closely enough for fine adjustment. The mist cap's swirl grooves were probably leaking past two printed faces that don't sit perfectly flat, so some of its 0.6 mm holes starved.
- **Version 4:** nothing to adjust, one large hole per cap that is finished with a drill bit, and a narrow raised ring as the seal. It shot too far for a pot, because orange pointed only 15 degrees down and blue threw flat.
- **Version 5:** a deeper umbrella that points down steeply, so its slope sets the reach. Every cap was screwed onto the body in a virtual test, from first contact to tight, with no real clash.

Real mist needs smaller, cleaner holes than a 0.4 mm nozzle can print. For that, a bought mist nozzle is the realistic choice.
