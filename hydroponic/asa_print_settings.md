# ASA print settings (Orca Slicer): watertight NFT end cap

Printer: Elegoo Centauri Carbon, 0.4 nozzle, Textured PEI plate. Filament: Elegoo ASA.
Presets: `NFT Cap - ASA` (filament) and `NFT Cap - ASA watertight 0.20mm` (process).
Import: File → Import → Import Configs. Model: `end_cap_68mm_22.6mm_fitting.scad`. Test-sliced in Orca 2.4.0: 43 min, 15 g, no warnings.

## Process
| What | Full path in Orca | Value |
|---|---|---|
| Layer height | Process → Quality → Layer height → Layer height | 0.2 |
| Wall generator | Process → Quality → Walls and surfaces → Wall generator | Arachne |
| Seam | Process → Quality → Seam → Seam position | Back (top of the pipe; don't rotate the model) |
| Scarf seam | Process → Quality → Seam → Scarf joint seam | Contour and hole |
| Elephant foot | Process → Quality → Precision → Elephant foot compensation | 0.15 |
| Walls | Process → Strength → Walls → Wall loops | 4 |
| Top / bottom | Process → Strength → Top/bottom shells → Top / Bottom shell layers | 5 / 5 |
| Infill | Process → Strength → Infill → Sparse infill density | 100 % |
| Outer / inner wall speed | Process → Speed → Other layers speed → Outer wall / Inner wall | 60 / 90 mm/s |
| First layer speed | Process → Speed → First layer speed → First layer | 30 mm/s |
| Brim | Process → Others → Bed adhesion → Brim type / Brim width | Outer brim only / 6 mm |

## Filament
| What | Full path in Orca | Value |
|---|---|---|
| Nozzle | Filament → Filament → Print temperature → Nozzle | 270 first layer / 265 |
| Bed | Filament → Filament → Bed temperature → Textured PEI Plate | 100 / 100 |
| Shrinkage | Filament → Filament → Basic information → Shrinkage (XY) | 100 % (the model already allows 0.2 %) |
| Fan | Filament → Cooling → Part cooling fan → Fan speed min / max | 10 / 25 % |
| Fan off | Filament → Cooling → Cooling for specific layer → No cooling for the first | 3 layers |
| Volumetric limit | Filament → Filament → Volumetric speed limitation → Max volumetric speed | 10 mm³/s |

Door and lid closed; heat the bed 10-15 min first; let the plate cool with the door shut. Ventilate the room.

## Drain elbow (`drain_elbow_22.6mm_hole_19mm_hose`)
Pushes straight into the rubber grommet in the cap: no nut, no gasket. Everything is ASA with the filament preset `NFT Cap - ASA`. Test-sliced in Orca 2.4.0, no warnings. Not print-tested yet.

| Part | Process preset | Time / weight |
|---|---|---|
| grommet_test (print first) | `NFT Cap - ASA watertight 0.20mm` | 25 min, 5 g |
| elbow | `NFT Drain Elbow - ASA tree supports 0.20mm` | 1 h 50 min, 27 g with supports |
| vent | `NFT Cap - ASA watertight 0.20mm` | 20 min, 2 g |

Keep the elbow tilted as it loads, with the grommet end up. Supports: Process → Support → Enable support On, Type tree(auto), Threshold angle **42**, On build plate only On. In the preview, check that no support touches the smooth grommet end, since that is what seals.

If the fit is wrong, change `seal_d` (20.0): bigger is tighter. Measured: shop fitting 18.8 outside (a bit loose), 15.55 inside; grommet rubber 2 mm, squeezes to 1 mm.
