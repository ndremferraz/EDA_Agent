Created the [b24 project](./b24.kicad_pro) and its [schematic](./b24.kicad_sch), using the supplied sensor and regulator symbols and the local sensor footprint. No PCB layout was made.

**Checks:** ERC reports 0 errors and 24 symbol-library mismatch warnings. The schematic connectivity and legibility checks passed.

**Assembly assumptions:**
- Bridge only one side of JP1, and match the host I/O voltage to the selected VDDIO.
- R4 and C3 are marked DNP for the TLV74318P. Their alternate-regulator network is an assumption; verify it against the chosen substitute before populating. The DNP marking is a value/property, not KiCad’s native DNP flag.
- The supplied sensor footprint contains an `Edge.Cuts` rectangle; review it before any future PCB layout.