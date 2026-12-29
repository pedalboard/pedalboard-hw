# Mainboard parts budget for 4.0.1-RC

Use the [49-line worksheet](mainboard-reorder.csv) to budget the mainboard, then confirm which components the assembler supplies. Prices below are in USD. The figures include unresolved choices. [J27](https://github.com/pedalboard/pedalboard-hw/blob/a5da295ab9cdf77b1722d2244231fc5e60a1fc20/pedalboard-hw.kicad_pcb#L44880-L45453) still needs a soundcard and mating connector decision, so its 52-pad footprint has no price here.

| Mainboard parts | 1 board | 10 boards | 50 boards |
| --- | ---: | ---: | ---: |
| 29 reference selections | 26.53 | 212.33 | 958.64 |
| 15 awaiting design or supply decisions | 66.72 | 500.29 | 2,134.22 |
| 4 indicative resistor prices | 1.12 | 2.98 | 8.15 |
| **Parts subtotal excluding J27** | **94.37** | **715.60** | **3,101.01** |
| **Per board** | **94.37** | **71.56** | **62.02** |
| Six bottom spacers per board, priced separately | 6.06 | 50.88 | 236.40 |

A single order for 50 costs 476.99 less than five orders for 10 if these prices hold. Combining only the 29 reference lines saves 103.01 while keeping other decisions open. The four resistor estimates cover 27 Ω, 3.9 kΩ, 12 kΩ and 36 kΩ. They price the nominal value and package only.

## Before asking for an assembly quote

- **Jacks and controls** [Check a board and panel together](jack-fit.md). The six large jacks account for 1,292.56 of the 50-board subtotal. Confirm encoder height and button force. The [160 g switch](https://www.digikey.com/en/products/detail/w%C3%BCrth-elektronik/430172043816/9950805) had the same price as the 260 g option at all three quantities.
- **Availability** Ask for lead times on U6 and U11. Both selected DigiKey listings showed zero stock in the indexed copies.
- **Electrical** Resolve F1 (1.8 A label, 1.5 A hold), the 22 × 10 µF parts (35 V note, 25 V link), D2/D6 (Y vs green) and U5 (NCP vs AZ). Check [U7 pin 5](https://github.com/pedalboard/pedalboard-hw/blob/a5da295ab9cdf77b1722d2244231fc5e60a1fc20/pedalboard-hw.kicad_pcb#L38257-L38264) on the [CM4 3.3 V net](https://github.com/pedalboard/pedalboard-hw/blob/a5da295ab9cdf77b1722d2244231fc5e60a1fc20/pedalboard-hw.kicad_pcb#L31795-L31814) against [4.5–5.5 V operation](https://www.diodes.com/part/view/74AHCT1G32). Keep [gate package](https://github.com/pedalboard/pedalboard-hw/issues/30), [socket alignment](https://github.com/pedalboard/pedalboard-hw/issues/31) and [capacitor change](https://github.com/pedalboard/pedalboard-hw/issues/32) open.
- **Assembly** [OpenPnP](https://github.com/pedalboard/pedalboard-hw/blob/a5da295ab9cdf77b1722d2244231fc5e60a1fc20/pnp/pedalboard-hw.board.xml) enables 105 default sites. At 50 boards their parts cost USD 1,060.12. The other USD 2,040.89 covers 23 pieces per board including two CM1 sockets. Specify who supplies and fits each. Keep [SW3](https://github.com/pedalboard/pedalboard-hw/blob/a5da295ab9cdf77b1722d2244231fc5e60a1fc20/pico.kicad_sch#L19522-L19524) and [SW4](https://github.com/pedalboard/pedalboard-hw/blob/a5da295ab9cdf77b1722d2244231fc5e60a1fc20/pico.kicad_sch#L14030-L14032) unpopulated despite their enabled flags. Confirm whether to fit [H8–H13 underneath](https://github.com/pedalboard/pedalboard-hw/blob/209924a3d3f5743e8ba88685d6ff0ba07cc27fae/latest/Position/pedalboard-hw-bottom_pos.csv#L2-L7). [9774027151R](https://www.digikey.com/en/products/detail/w%C3%BCrth-elektronik/9774027151R/5320687), 732-7082-1-ND, costs USD 1.01/USD 0.848/USD 0.788 each at 1/50/100 pieces. Quote bottom-side work separately.

## CM1 connector selection

For [the proposed footprint change](https://github.com/pedalboard/pedalboard-hw/issues/31), check field 8 in Hirose’s Part Number Configuration for a standard receptacle. Both suffixes are embossed packaging. Under Packaging Specifications, [DF40C-100DS-0.4V(51)](https://www.hirose.com/en/product/p/CL0684-4033-4-51) lists 5,000 per reel and [(58)](https://www.hirose.com/en/product/p/CL0684-4033-4-58) lists 1,000. Both list a 22.6 × 3.38 × 1.45 mm body. Hirose’s indexed mechanical specifications list no positioning boss on either part. The four 2.7 mm [CM1 holes](https://github.com/pedalboard/pedalboard-hw/blob/a5da295ab9cdf77b1722d2244231fc5e60a1fc20/pedalboard-hw.kicad_pcb#L30635-L32899) mount the module. Before adding locator holes, require a part drawing with post coordinates and check a sample. Distributor cut quantities can be smaller than a factory reel. This worksheet uses (51) cut tape.

## Reorder basis

[Main](https://github.com/pedalboard/pedalboard-hw/tree/a5da295ab9cdf77b1722d2244231fc5e60a1fc20) and [default CSV](https://github.com/pedalboard/pedalboard-hw/blob/209924a3d3f5743e8ba88685d6ff0ba07cc27fae/latest/BoM/Generic/pedalboard-hw-bom.csv) differ from [v4.0.0](https://github.com/pedalboard/pedalboard-hw-site/blob/a464f852fb3a5e6c1c15251a96e7e359d74d81e0/v4.0.0/BoM/Generic/pedalboard-hw-bom.csv). Match by reference, value and footprint. At 50 boards the repeated 1 kΩ URL masks demand for 250 × 1 kΩ, 100 × 12 kΩ and 250 × 36 kΩ.

Indexed US prices read 2026-12-29, up to five months old. Check each SKU, minimum and stock. Blank MOQ means unknown. Multiply pieces by boards, then use the highest observed break at or below that quantity. Round each line half up to cents, sum, then divide. No inventory deducted. For U11 also request [LCSC C90627](https://www.lcsc.com/product-image/C90627.html?whichImg=pcb) pricing and freight. The indexed 1/10/30 breaks were USD 0.4593/USD 0.3585/USD 0.3155 each. One listing showed a minimum and multiple of one. [Another](https://www.lcsc.com/pl/product-detail/C90627.html) showed five. Confirm both before combining orders.

Use the [kit scenarios](kit-packing.md) for the other boards and hardware. This mainboard subtotal excludes PCBs, compute module, display and OLEDs, cables, power entry, enclosure, actuators, knobs, fasteners, [assembly](https://github.com/pedalboard/.github/issues/2), programming, tests, spares, packing, freight, duty and tax. Confirm the [MIDI test](https://github.com/pedalboard/.github/issues/5) connection since DIN sites J2/J4 are unpopulated.

## Updating the worksheet

Import `sku` and `mpn` as text. Filter `pricing` for `hold`, `proxy` and `unknown` before releasing a line. Keep the number of physical pieces separate from the number of footprint references. For example, use two receptacles per CM1. For each build size replace the correct price break and unit rate, recalculate each line as `ROUND(quantity × unit price, 2)`, then sum the line totals. Preserve blanks for unresolved quantities and keep a copy of the source revision. No alternate part is approved by this estimate.

Based on the Open Pedalboard RC BOM linked above. Modified on 2026-12-29 by epistemedeus to separate piece counts, price breaks and sourcing decisions. [CERN-OHL-P-2.0](../LICENSE.txt).
