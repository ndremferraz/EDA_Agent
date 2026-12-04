Created the [b32 KiCad project](./b32.kicad_pro) and [schematic](./b32.kicad_sch). The requested connections were checked against the generated netlist.

**Verification:** ERC reports **0 errors and 1 warning**: the embedded custom USB plug symbol differs from its library copy, even after a refresh. The project-local `USB_C_Plug_105444` symbol was created to match the supplied footprint’s shield-pad numbering; its pinout should be checked before fabrication.

**Assumptions:** Header VBUS is the diode-isolated USB supply. U3 flash is optional but remains in the BOM. Firmware should drive LED data low or high-impedance before disabling its regulator.