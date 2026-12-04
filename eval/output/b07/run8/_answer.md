Created the [b07 KiCad project](./b07.kicad_pro) and its [schematic](./b07.kicad_sch).

The schematic uses the supplied translator symbol and footprint, matches both requested header pinouts, and includes 100 nF decoupling on each supply. All direction controls and nOE are exposed without straps. **ERC passed with zero violations.**

Assumptions: the host supplies both rails and common ground, and drives all control inputs. Place the decoupling capacitors close to U1 when laying out the board. The supplied footprint references a 3D model that was not present in the provided files.