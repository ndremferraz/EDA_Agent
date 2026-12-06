Created the [b08 schematic](./b08.kicad_sch) with the requested FFC, microSD, TRRS and two expansion-header connections. Headphone common remains separate from GND; card detection is unused.

**Remaining limitation:** J3’s TRRS footprint is unassigned. Select a matching standard-library footprint and verify its pad-to-contact mapping before building.

ERC reports **0 errors and 6 symbol-library mismatch warnings**. The design assumes the host supplies power and bus pull-ups.