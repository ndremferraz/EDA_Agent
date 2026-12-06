Created the [b15 KiCad project](./b15.kicad_pro) and its [schematic](./b15.kicad_sch). The schematic includes the supplied Framework plug footprint, the always-enabled 3.3 V regulator, CC resistor, capacitors, mounting holes, ground pads, and named USB data stubs.

**Verification:** ERC reports no errors and 13 warnings: two for the intentionally single-pin USB stubs and 11 symbol-library mismatch warnings. Standard footprint lookup was unavailable, so those footprint assignments should be checked in KiCad.

Assumptions: VBUS is nominally 5 V, the plug shield is grounded, and VCONN is unused. Select the 10 µF capacitors with DC-bias derating in mind. No PCB layout was made.