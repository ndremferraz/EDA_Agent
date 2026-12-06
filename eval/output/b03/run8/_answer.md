Created the **b03** project and [schematic](./b03.kicad_sch), using the supplied `nand_programmator` symbols.

The schematic includes both 2×7 sockets, with J2 unconnected, plus flash decoupling and inactive RESET and WP connections. The design assumes the programmer supplies regulated 3.3 V.

The verified netlist matches the requested pin mapping. **ERC passed with 0 errors and 0 warnings.**