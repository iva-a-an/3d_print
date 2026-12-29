# 3d_print: notes for Claude

Home 3D-printing projects: hydroponic (NFT) fittings, household repairs, phone cases.

## Git
- Always commit and push **new parts straight to `main`**, without asking.
- Ask about a branch or merge request only when **changing a stable design**.
- Commit messages: short summary line, then what changed and why.

## Layout
- One folder per project (e.g. `hydroponic/pipe_wall_clip/`), or a subfolder of a group like `hydroponic/`.
- Each project folder holds:
  - the print-ready **STL** files, already oriented for printing (no supports unless the README says so)
  - the editable **OpenSCAD** `.scad` model, with main sizes as parameters at the top
  - `orca_profiles/` with the OrcaSlicer filament and process presets (JSON) for that part
  - a `README.md`: what it is, status (printed or not), files table, printing, fitting, measurements and checks
  - optional `source/` with the Partdown files from the online 3D design
- Several sizes of one part: one file per size, with the size in the name (`pipe_clip_65mm.stl`, `pipe_clip_60.65mm.stl`).

## File names
- **No spaces in new file or folder names.** Use underscores. Some older files have spaces; leave them unless asked.

## Printer and materials
- Printer: **Elegoo Centauri Carbon**, 0.4 mm nozzle, textured PEI plate, enclosed (no chamber heater).
- Slicer: **OrcaSlicer** on Linux. Presets inherit from the Elegoo system presets, e.g. `0.20mm Standard @Elegoo CC 0.4 nozzle`, `Elegoo ASA @ECC`.
- **ASA** for outdoor and hydroponic parts (UV, heat). PETG for less exposed parts, TPU 95A for flexible ones. See `hydroponic/orca_profiles/asa_print_settings.md`, and the PETG/TPU notes in the X300 case folder.
- The user is a beginner: when giving slicer settings, give the **full Orca path** for each one (e.g. Process → Strength → Walls → Wall loops).

## Design habits
- Orient parts on the bed for strength: flexing arms and clips bend along the layers, not across them.
- State strength figures as estimates and say what they leave out (screws, plugs, knocks, creep). Recommend a qualified check before load-bearing use.
- Note anything the user should check on the first print (fit, snap strain, seam).
