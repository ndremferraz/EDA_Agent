Created the [b34 project](./b34.kicad_pro) and [schematic](./b34.kicad_sch).

**Do not build or energize this version yet.** The requested PC5/socket-power node ties the DRAM supply directly to an MCU pin. DRAM current can exceed the pin’s capability, and the power-option switch can short against PC5 if it drives low. That power arrangement needs redesign.

The requested pin mappings and socket connections were checked against the netlist. ERC reported **0 errors and 36 warnings**, including symbol-library mismatches.

Assumptions and remaining work:
- The A2 and A3 options use 10 kΩ series pull-ups to limit contention; they do not override an actively driven low output.
- Only one memory is fitted at a time. Crystal load capacitors are assumed to be 22 pF.
- Created local USB-C and dual-common-anode LED symbols; check their pinouts against the selected parts. Footprints remain unassigned for those parts, the sockets, switches, and crystal.