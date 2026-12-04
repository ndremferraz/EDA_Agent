Created the [b12 KiCad project](</home/modernmariner/Projects/Agentic AI for Circuit Design/EDA_Agent/eval/output/b12/run8/b12.kicad_pro>) and its schematic.

The schematic has the specified MOSFET, Schottky diode and 10 kΩ pull-down, plus five individual solder connections with common grounds. The battery-to-load path bypasses the charger’s battery-current measurement path.

**Verification:** ERC reports 0 violations. The schematic is structurally valid, with no floating labels found.

**Assumptions:** The input is nominally 5 V; the TP4056 charger and battery protection are external. On input power, the load voltage is reduced by the diode’s forward drop. Check the diode’s thermal limits for the intended load.