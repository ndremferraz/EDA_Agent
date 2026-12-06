Created [b17.kicad_pro](./b17.kicad_pro) and its [schematic](./b17.kicad_sch). The schematic contains the requested four BSS138s, pull-ups, gate-bias network, headers and fiducials. It assumes **open-drain signals and a common ground**.

**Important limitation:** The specified VCC/2 gate bias does not guarantee BSS138 switching at the 1.65 V lower limit. The circuit needs device- and logic-threshold verification before use across the requested range; it should not be treated as a guaranteed full-range level shifter.

ERC reported **0 errors and 11 symbol-library mismatch warnings**, which remained after a library refresh. The verified nets are VCC, VDD, GND, GATE_BIAS, CH1_DRAINS, CH2_DRAINS, and the two channel nets for each domain.