Created the [b36 KiCad schematic](<file:///home/modernmariner/Projects/Agentic%20AI%20for%20Circuit%20Design/EDA_Agent/eval/output/b36/run9/b36.kicad_sch>) with the requested power stage, selectable feedback legs, indicator, connectors, test pad, holes and logo. ERC reports **0 violations**.

The 10 kΩ upper divider uses lower legs of 1.13 kΩ, 5.90 kΩ, 3.24 kΩ and 21.3 kΩ for nominal 12 V, 3.3 V, 5 V and 1.8 V respectively. **Close exactly one bridge before applying power.**

**This is not yet a validated 36 V / 3 A build:**
- The specified AO3401A is rated 30 V VDS and can be overstressed during a 36 V reverse-polarity or short-circuit fault.
- The supplied jack footprint describes a 2.5 A connector. F1 is a footprint placeholder; a suitably rated polyfuse still needs selection.
- Verify the jack pinout, inductor saturation, diode transients, thermal performance and loop stability. The low-current indicator’s visibility also needs checking.

The input is assumed center-positive. As a buck converter, it cannot produce 12 V from a 5.5 V input.