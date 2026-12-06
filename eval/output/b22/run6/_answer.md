Created the [b22 KiCad project](./b22.kicad_pro) and [schematic](./b22.kicad_sch), using the supplied sensor and regulator symbols and FFC footprint.

ERC reports **0 errors and 23 warnings**, all concerning embedded standard symbols differing from their library copies.

Assembly assumptions:
- Bridge JP1’s center pad to **either** VIN or 1.8 V, never both. Host logic levels must match VDDIO.
- R4 and C6 are marked DNP for the TLV74318. The optional network assumes 28 kΩ from 1.8 V to pin 4 and 22 nF from pin 4 to ground; verify it against any alternate regulator before fitting.
- VIN must provide enough headroom for 1.8 V regulation and remain within the applicable device limits.