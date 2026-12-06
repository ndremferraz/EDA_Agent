Created the [b35 KiCad project](./b35.kicad_pro) and [schematic](./b35.kicad_sch). The requested headers, test pads, power path, charger, indicators, crystal and open alternate-module jumper are wired.

**Assumptions and checks**
- A protected single-cell LiPo is assumed; the 5.1 kΩ programming resistor sets approximately 196 mA charge current. The external 3.3 V switch is active-low.
- The supplied TP4057 symbol had an unnumbered PROG pin. I created a corrected project-local symbol with PROG on pin 6; **check its pinout against the selected part’s datasheet**.
- ERC reports **0 errors and 40 symbol/library mismatch warnings**. Standard footprint-library availability could not be verified in this environment.
- The regulator cannot maintain 3.3 V when the battery falls below its required input voltage.