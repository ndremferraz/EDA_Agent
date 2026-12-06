Created the [b18 KiCad project](./b18.kicad_pro) and its [schematic](./b18.kicad_sch).

The schematic contains eleven plated M3 mounting holes on one GND net, one reset cutout, two logos and two name/version artworks, using the supplied footprints. It contains no keyboard electronics or reset switch circuit. ERC reports **0 violations**.

The supplied cutout footprint specifies a 2.8 mm non-plated hole. Board outline and placement remain unspecified. Because standard symbol libraries were unavailable, I created project-local mechanical symbols; the mounting symbol’s pin 1 should be checked against the footprint before layout.