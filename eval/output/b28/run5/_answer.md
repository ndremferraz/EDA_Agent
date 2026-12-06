Created the [b28 KiCad project]( /home/andreferraz/EDA_Agent/eval/output/b28/run5/b28.kicad_pro) and its [schematic]( /home/andreferraz/EDA_Agent/eval/output/b28/run5/b28.kicad_sch).

The schematic includes the requested castellated pin orders, USB-C protection and sink resistors, diode-fed VCC, MCU bypassing, and raw USB data connector. J5 pin 1 is D+ and pin 2 is D−. No 3.3 V regulator is fitted.

**Verification:** ERC reports 0 errors and 25 warnings: 24 library-copy mismatch warnings and one for grounded HWB, whose symbol pin is bidirectional. The netlist was checked against the requested interfaces.

**Assumptions:** The crystal uses an 18 pF load specification. The MCU requires suitable clock fuses and a preprogrammed bootloader. Check the minimum VCC under load: the fuse and Schottky drops can put a 16 MHz MCU below its rated supply range.