Created [b30.kicad_pro](./b30.kicad_pro) and its [schematic](./b30.kicad_sch). The requested interfaces, pin assignments, ISP/reset support, buzzer, test pads and isolated service-pad net are connected.

**Verification:** ERC reports 0 errors and 30 symbol-library mismatch warnings. The schematic passed structural and legibility checks.

**Before building:**
- The project-local HT7550-1 SOT-89 symbol was created; verify its pinout against the selected part’s datasheet.
- The LIN master pull-up assumes a **12 V LIN bus**; confirm compatibility with the desk.
- The SMBJ26A clamp can exceed the 7812’s input rating during a surge. Validate and, if needed, redesign the input protection and check regulator thermals.
- Panel contacts are assumed active-low, and the buzzer is assumed to be a 5 V active type drawing no more than 30 mA.