Created the [b35 KiCad project](./b35.kicad_pro) and [schematic](./b35.kicad_sch). The netlist includes the requested headers, test pads, power path, charger, regulator, indicators, crystal, and open variant jumper.

**Verification:** ERC reports **0 errors and 36 symbol-library mismatch warnings**. The schematic is structurally valid, but an annotation extends outside the sheet and needs cosmetic cleanup.

**Assumptions and checks before building:**
- A protected single-cell LiPo of at least 200 mAh is assumed. The 10 kΩ programming resistor targets approximately 100 mA charge current.
- The external 3.3 V switch is active-low and defaults on.
- The supplied TP4057 symbol had an unusable programming pin, so I replaced it with a project-local five-pin symbol. **Check its pinout and programming-current equation against the exact charger datasheet before assembly.**
- P0.09/P0.10 GPIO and P0.18 reset operation require appropriate device configuration.