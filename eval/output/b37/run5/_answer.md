Created the [b37 KiCad project](./b37.kicad_pro) and [schematic](./b37.kicad_sch), using the supplied dumta symbols and reversible footprints.

The verified netlist includes all 18 switch–diode pairs, the requested matrix and display pin assignments, switched battery connection, and reset button. ERC reported **0 errors and 41 symbol-library mismatch warnings**; refreshing the embedded symbols did not clear the warnings.

Assumptions: use a protected 1-cell LiPo and firmware column pull-ups. Bridge the reversible module and display jumpers for the fitted side only. The battery switch also isolates the battery from charging when off.