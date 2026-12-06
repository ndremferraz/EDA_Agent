Created the [b12 project](./b12.kicad_pro) and [schematic](./b12.kicad_sch). It includes the requested MOSFET, Schottky diode, 10 kΩ pull-down, and five solder connections. The two ground connections share a net.

**Assumptions:** nominal 5 V charger input, one externally protected Li-ion cell, and an unregulated load output.

**Important limitation:** The Schottky drop can partially turn on the MOSFET, potentially allowing reverse current into the battery outside the charger’s current-control path. Validate this over the intended operating range before use; the circuit does not guarantee isolation.

ERC reported **0 errors and 8 warnings**, all concerning embedded symbols differing from their library copies.