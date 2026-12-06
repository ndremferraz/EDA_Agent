Created [b28.kicad_pro](./b28.kicad_pro) and its [schematic](./b28.kicad_sch). The requested header pin orders and USB connections were checked against the generated netlist.

**Verification:** ERC reports 0 errors and 24 warnings: 23 symbol-library mismatch warnings and one warning for grounding the bidirectional HWB pin.

**Important:** At 16 MHz the MCU requires at least 4.5 V. The polyfuse and Schottky drop can reduce VCC below that limit; verify the voltage at the intended USB supply and load. The crystal capacitors assume an 18 pF-load crystal and approximately 7 pF stray capacitance per pin. Set the MCU clock fuses for the external 16 MHz crystal.