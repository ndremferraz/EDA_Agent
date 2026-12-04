Created the [pins project](./pins.kicad_pro) and [schematic](./pins.kicad_sch) with R1 (`Device:R`, 10 kΩ):

- Pin 1 → `+3V3`
- Pin 2 → `SIG`

**The requested GND connection could not be made:** `Device:R` has only two pins; pin 3 does not exist.

ERC found no errors and two warnings, one for each label connected to only one pin.