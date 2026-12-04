Created the [b28 KiCad project](./b28.kicad_pro) and [schematic](./b28.kicad_sch). The netlist confirms the requested castellated pin orders, USB data pads, protection, power path, and MCU support connections.

**ERC:** 0 errors, 2 warnings: the grounded bidirectional HWB pin, and a mismatch between the embedded and project-local USB-C symbol. The custom `USB_C_16P_S1` symbol was created to match the supplied footprint’s shield-pad numbering; its pinout should be checked against the selected connector datasheet.

**Design assumptions and checks:**
- The crystal is specified as 16 MHz, 16 pF load, with 22 pF capacitors assuming about 5 pF stray capacitance.
- The polyfuse is specified by its 500 mA hold current; it is not a precise current limiter.
- The Schottky and fuse reduce VCC. Verify the minimum loaded VCC against the MCU’s 16 MHz operating range before building, and configure its clock fuses for the crystal.
- No 3.3 V regulator, PCB layout, or manufacturing files were created.