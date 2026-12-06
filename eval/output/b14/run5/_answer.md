Created the [b14 KiCad project](./b14.kicad_pro) and [schematic](./b14.kicad_sch), using the supplied module-interface footprint library.

The netlist check confirms the requested GPIO assignments, connector pin order, crossed UART, grounded GPIO15, programming button and joined reset/enable signals. ERC reports **0 errors and 17 warnings**: 16 library-copy mismatches and one warning for GPIO15 tied to ground.

Before assembly, verify the regulator module’s assumed pinout—1 GND, 2 output, 3 input—and the external modules’ connector pinouts. Use 3.3 V UART and module logic, and power the board from **either** the 5 V input or FTDI, not both. GPIO2 must remain high during boot.