Created the [b37 KiCad project](./b37.kicad_pro) and [schematic](./b37.kicad_sch). The schematic includes the 18-key matrix, nice!nano and nice!view connections, switched battery input, and reset button, using the supplied reversible footprints.

**Verification:** the netlist matches the requested pin assignments, and ERC reports **0 errors and 0 warnings**.

Assumptions: a single-cell LiPo battery and firmware-enabled column pull-ups. The module and display footprint jumpers must be bridged for the selected mounting side.