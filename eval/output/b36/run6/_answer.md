Created the [b36 KiCad project](file:///home/andreferraz/EDA_Agent/eval/output/b36/run6/b36.kicad_pro) and its [schematic](file:///home/andreferraz/EDA_Agent/eval/output/b36/run6/b36.kicad_sch).

**This is a draft, not a build-ready 36 V/3 A design.** The specified AO3401A is rated only 30 V drain-to-source, and the supplied barrel-jack footprint describes a 2.5 A connector. The fuse is also a rating placeholder; a suitable part and footprint still need selection. Verify jack polarity, diode rating margin, capacitor ESR, loop stability and thermals before building.

The four lower-divider values are 1.14 kΩ, 6.04 kΩ, 3.28 kΩ and 23.4 kΩ for 12 V, 3.3 V, 5 V and 1.8 V respectively. They assume a 1.221 V reference and approximately 0.65 V transistor base-emitter voltage. **Close exactly one solder bridge before applying power.** The 12 V setting requires an input above 12 V plus regulator dropout.

ERC reported **0 errors and 33 warnings**, chiefly embedded-symbol/library mismatches. The requested local barrel-jack and inductor footprints are assigned.