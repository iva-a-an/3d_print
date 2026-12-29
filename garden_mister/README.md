# Adjustable garden mister

A small twist-cap nozzle that goes from a fine spray to a coarse sprinkle. It runs off a small hose of about 6 mm, fed from the 19 mm garden hose. A tilting clip holds it on any of three mounts: a soil stake, a pole mount or a pot-rim clamp.

**Status:** designed and checked by computer estimate only. Not printed yet, and the presets have not been test-sliced.

![Preview](preview.png)

## Files
| File | What it is |
|---|---|
| `garden_mister_body.stl` | Nozzle body with the hose barb |
| `garden_mister_cap.stl` | Twist cap with the spray hole |
| `garden_mister_gland.stl` | Screw-on collar that grips the hose |
| `garden_mister_clip.stl` | Tilting clip that the nozzle snaps into |
| `garden_mister_stake.stl` | Mount for soil |
| `garden_mister_pole_mount.stl` | Mount for poles of about 8 to 50 mm |
| `garden_mister_rim_clamp.stl`, `garden_mister_rim_screw.stl` | Mount for pot rims up to 22 mm thick |
| `garden_mister.scad` | Editable OpenSCAD model. Set `part` at the top, F6 to render (up to a couple of minutes for threaded parts), F7 to export |
| `orca_profiles/` | OrcaSlicer filament and process presets (ASA) |
| `source/` | The same model in Partdown, used by the online 3D design |

The STLs are in mm and already the right way up, with no supports. They come from the online design, which is the version that was strength checked. The OpenSCAD parts match them to within 1 % by volume.

## Sizes (mm)
| What | Value | Name in the .scad |
|---|---|---|
| Barb shank / mushroom, measured | 5.1 / 6.3 | `shank_d`, `barb_d` |
| Small hose, **outside** | 6 to 7 | `hose_od` (6.5) |
| Spray hole | 2.0 | `orifice_d` |

**Measure the outside of the small hose first.** "About 6 mm" has not been confirmed as the outside size. If it isn't 6 to 7 mm, change `hose_od` and export the gland again.

## Hardware
- 1x O-ring, 9 x 2 mm (inside diameter x thickness), and a dab of silicone grease
- 2x M3 x 5 grub screws, stainless (1.5 mm hex key)
- 1x M5 x 25 bolt and wing nut, stainless
- 2x UV-proof cable ties, up to 5.4 mm wide, for the pole mount only
- 1x take-off fitting to join the small hose to the 19 mm hose

## Printing
ASA. **Print the body, cap and gland first** and test them before the mounts. In OrcaSlicer: File → Import → Import Configs, and pick both files in `orca_profiles/`. Then choose `Garden_Mister_ASA` (filament) and `Garden_Mister_ASA_watertight_0.20mm` (process).

| What | Full path in Orca | Value |
|---|---|---|
| Layer height | Process → Quality → Layer height → Layer height | 0.2 |
| Walls | Process → Strength → Walls → Wall loops | 4 |
| Infill | Process → Strength → Infill → Sparse infill density | 100 % |
| Supports | Process → Support → Enable support | Off |
| Brim | Process → Others → Bed adhesion → Brim type / Brim width | Outer brim only / 5 mm |
| Nozzle | Filament → Filament → Print temperature → Nozzle | 270 first layer / 265 |
| Bed | Filament → Filament → Bed temperature → Textured PEI Plate | 100 / 100 |

- **Don't turn the parts.** The stake and pole mount lie on their backs and the rim clamp on its side, so they bend along the layers.
- The barb touches the bed on a ring only about 1 mm wide, inside the body's skirt. Watch the first few layers of the body, and clean any brim out of the skirt.
- Keep the door and lid closed, and let the plate cool with the door shut. More on ASA: `../hydroponic/orca_profiles/asa_print_settings.md`

## Putting it together
1. Clear any strings from the barb and the three small ports by the needle. Don't widen the holes.
2. Grease the O-ring and roll it over the needle into its groove, without a twist.
3. Slide the gland onto the hose, thread towards the end. Warm the hose end in hot tap water, push it right over the barb, and screw the gland in by hand.
4. Run water through for a few seconds to flush it, then turn the tap off.
5. Grease the cap thread and screw the cap on until it just touches. That is shut. Turn it back one turn.
6. Drive the two grub screws into the cap's side holes until they are level with the bottom of the flutes. The cap must still turn freely, and stop at just over one and a half turns. **Don't open the tap until it does:** these screws are meant to stop water pressure pushing the cap off.
7. Open the tap slowly and look for leaks. Then turn it off, snap the body into the clip and bolt the clip to a mount.

About half a turn from shut is meant to give the finest spray, and one and a half turns the coarsest. Turn the water off at the tap, not with the cap. Check for buried pipes and cables before pushing in the stake. Tighten the rim clamp with fingers only, as a clay pot can crack.

## If the fit is wrong
| Problem | Change in the .scad |
|---|---|
| Hose slips or won't go in | `hose_od` |
| Leaks past the O-ring | `ring_groove_d` up or `seal_bore_d` down, 0.1 at a time |
| Cap too stiff | the opposite of the above |
| Clip too loose / too hard to snap | `mouth` down / up |

## Checks (estimates, not tests of a printed part)
For a typical ASA print. A print with badly bonded layers would fail all five.

| Load | Safety factor | Target | Result |
|---|---|---|---|
| 400 N foot on one side of the stake bar | 1.96 | 1.5 | Estimated pass |
| 100 N sideways knock at the nozzle, on the stake | 2.02 | 1.2 | Estimated pass |
| 20 N sideways tug on the bare barb | 1.72 | 1.5 | Estimated pass |
| 400 N on the body where the cap stops | 2.08 | 2 | Narrow estimated pass |
| 250 N clamping a pot rim | 2.77 | 1.5 | Estimated pass |

Not included: the grub screws' grip in the plastic, the clip's arms, constant water pressure, creep and sun damage. Fineness and reach of the spray are untested, and a true fog is unlikely at low pressure. Have someone qualified check the design before relying on it.
