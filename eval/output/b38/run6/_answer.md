Created the [b38 KiCad project](./b38.kicad_pro) and [schematic](./b38.kicad_sch). The requested socket, resistor, switch, ICSP, LED-driver, clock, reset and power connections are present.

**Before building:** the requested direct PC5-to-socket-power connection may exceed the MCU’s GPIO current limit. Verify the DRAM’s supply current or revise the power switching. Firmware must release PC5, A2 and A3 when their corresponding switches pull those nodes high. Use one DUT at a time and remove it during ICSP programming.

ERC reported **0 errors and 41 warnings**, including cached-symbol/library mismatches. The DIP socket, ZIP socket and two-contact USB symbols were created locally; check their pinouts against the chosen physical parts. Several footprints remain unassigned, including the sockets, USB interface, fuse, switch and LED.

Assumptions: 16 MHz crystal with 22 pF load capacitors, 5 V USB supply and a 0.5 A hold-current fuse. Configure the MCU’s clock fuses for the crystal.