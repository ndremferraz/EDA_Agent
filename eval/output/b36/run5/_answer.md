Created [b36.kicad_pro](./b36.kicad_pro) and [b36.kicad_sch](./b36.kicad_sch), using the supplied jack and inductor footprints.

**The schematic is not ready to build for the requested 5.5–36 V range.** The specified AO3401A is rated for only 30 V VDS. The supplied jack footprint identifies a 2.5 A connector, and the SS34’s 40 V rating leaves little margin for switching overshoot at 36 V. F1 still needs a selected 60 V-rated polyfuse and matching footprint. The 12 V setting also requires an input above 12 V plus dropout.

The four lower-divider values are 1.13 kΩ, 5.90 kΩ, 3.24 kΩ and 21.0 kΩ for 12 V, 3.3 V, 5 V and 1.8 V respectively. Close **exactly one** bridge before applying power.

ERC reports **0 errors and 33 symbol-library mismatch warnings**. The schematic passed structural validation; electrical and thermal performance remain unverified.