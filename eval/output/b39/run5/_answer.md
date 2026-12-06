Created the KiCad project and schematic:

- [b39.kicad_pro](/home/andreferraz/EDA_Agent/eval/output/b39/run5/b39.kicad_pro)
- [b39.kicad_sch](/home/andreferraz/EDA_Agent/eval/output/b39/run5/b39.kicad_sch)

The schematic contains the requested key scan, LED chain, interfaces, power circuitry, recovery chord and mounting-pad beads. **It is a draft, not ready to build:** much of the drawing lies outside the sheet frame, and the available tools did not provide a way to resize the sheet or divide it into subsheets.

ERC reported **0 errors and 192 warnings**, predominantly symbol-library mismatches. The LED current limit, off-state backfeeding, USB current budget and scan timing also need engineering verification; the 500 mA-hold fuse requires firmware brightness limiting.

I created local symbols for **MB85RS64V, W25Q64JVSS and EC11_SWITCH**; their pinouts should be checked against the selected parts. I also corrected electrical pin types in the project-local Ghoul library for the socket power pins and shift-register output.