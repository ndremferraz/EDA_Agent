Created the [b07 KiCad project](./b07.kicad_pro) and [schematic](./b07.kicad_sch) using the supplied translator symbol and footprint.

The requested header pinouts, independent supplies, four signal pairs, host-controlled DIR and nOE inputs, and two 100 nF decoupling capacitors are connected. The host must drive the control inputs and provide a common ground.

ERC reported **0 errors and 7 warnings**: the standard connector, capacitor, and power-flag symbol copies do not match their library versions. The warnings remained after a library refresh.