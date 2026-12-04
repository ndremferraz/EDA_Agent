Created the [b10 KiCad project](./b10.kicad_pro) and its [schematic](./b10.kicad_sch).

All four socket interfaces were checked against the requested pin lists. P20 is GND, unused contacts are marked no-connect, and ERC reports **0 violations**. The ZIP rows use 2.54 mm socket-strip footprints.

**Before PCB design:** Select actual SOJ socket parts and assign matching footprints; the standard SOJ device footprints are not assumed to fit them. Also verify the ZIP row spacing and stagger against the chosen sockets and devices. Use one device under test at a time, since all interfaces share the tester nets.