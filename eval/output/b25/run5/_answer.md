Created the [b25 schematic](./b25.kicad_sch) and project in the requested directory. It includes the four passive PCIe lanes, separate bypassed activity-supply links, alternative sideband links, the CLKREQ# strap, and three test pads.

**Before use:**
- The M.2 and OCuLink symbols were created locally. Check their pinouts and assign verified connector footprints.
- Assembly choices are documented in the schematic and component properties; they are **not native KiCad DNP flags**.
- The design assumes PCIe transmitters provide AC coupling. Confirm cable sideband and clock compatibility, and whether the host requires M.2 configuration-pin straps; those pins are unconnected.
- ERC reports **0 errors and 16 library-symbol mismatch warnings** for the passive and test-point symbols.