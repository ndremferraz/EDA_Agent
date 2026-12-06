Created the [b37 KiCad project](./b37.kicad_pro) and its [schematic](./b37.kicad_sch).

The schematic includes the requested 18-key matrix, nice!nano, nice!view, battery switch, and reset button, using the supplied dumta symbols and reversible footprints. The netlist was checked against the requested pin mapping. **ERC: 0 errors, 0 warnings.**

Assumptions: a single-cell LiPo is used, and firmware enables column pull-ups while scanning rows. Before assembly, verify the reversible jumper selections and mounting orientation. No PCB layout was performed.