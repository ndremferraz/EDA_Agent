Created the [b31 KiCad project](file:///home/andreferraz/EDA_Agent/eval/output/b31/run6/b31.kicad_pro) and its [schematic](file:///home/andreferraz/EDA_Agent/eval/output/b31/run6/b31.kicad_sch).

The schematic includes the requested buck charger, connector pin order, sensing dividers, LEDs, supervisor and direct battery rail. The supervisor asserts reset; it does **not** disconnect the battery.

**Treat this as a draft before building:**
- Verify the created DMP1045U-7 and APX803L-31SA symbols’ pinouts and footprints against their datasheets, along with the CN3801 compensation values.
- The 300k/100k divider gives 1.30 V at a 5.2 V panel voltage. The actual MPP threshold depends on the CN3801 reference, which remains to be verified.
- Confirm the external ESP32 tolerates the full charged-battery voltage; there is no regulator.

ERC reported **0 errors and 29 symbol-library mismatch warnings**.