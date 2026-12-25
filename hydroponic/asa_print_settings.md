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
