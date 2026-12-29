# Pedalboard Kit v1 parts and packing list

**Quote one working prototype first.** For [kit v1](https://github.com/pedalboard/.github/issues/3) this estimate uses a wireless CM5 with eMMC, line-level audio, the mainboard, display and soundcard, two OLED modules and a machined 1590DD. The CM5 and soundcard follow the [OS hardware instructions](https://github.com/pedalboard/pedalboard-os/blob/e68c9371a6ee36eac37c6ac414c1b5b4068b316c/README.md#hardware). Wireless, eMMC and the enclosure are quote assumptions. The estimate still needs the 13 lines marked `Quote` in the [packing worksheet](kit-packing.csv) and an assembly quote. The figures below are parts scenarios, before shipping, duties and tax.

## What one build costs at each quantity

USD on 2026-12-29, shown as **lot / per kit**. The [mainboard estimate](mainboard-reorder.md) includes parts awaiting design or supply decisions. The [mainboard worksheet](mainboard-reorder.csv) covers those lines. Use the packing worksheet for everything else.

| Scope | 1 | 10 | 50 |
| --- | ---: | ---: | ---: |
| Main 4.0.1-RC with sockets and six large jacks | 94.37 / 94.37 | 715.60 / 71.56 | 3,101.01 / 62.02 |
| Display electronics without OLEDs | 28.86 / 28.86 | 220.16 / 22.02 | 990.16 / 19.80 |
| Common controls, leads, entry jack and uncut case | 65.34 / 65.34 | 499.49 / 49.95 | 2,152.61 / 43.05 |
| Host antenna kit | 5.00 / 5.00 | 50.00 / 5.00 | 250.00 / 5.00 |
| Audio parts except clocks and connectors | 28.13 / 28.13 | 189.05 / 18.91 | 857.71 / 17.15 |
| **Priced subtotal before clocks, stack and CM5** | **221.70 / 221.70** | **1,674.30 / 167.43** | **7,351.49 / 147.03** |
| Clocks plus stack candidates | 14.16 / 14.16 | 125.03 / 12.50 | 568.04 / 11.36 |
| CM5 at an out-of-stock list price | 97.50 / 97.50 | 975.00 / 97.50 | 4,875.00 / 97.50 |
| **Partial audio kit with these candidates** | **333.36 / 333.36** | **2,774.33 / 277.43** | **12,794.53 / 255.89** |

The first subtotal adds `Display`, `Common`, `Host` and `Audio` to the mainboard. The second adds `Clocks`, `Stack` and `Hold`. Keep `Compare` and `Included` out of both. A preassembled board quote replaces the bare board, the parts it includes and the corresponding assembly work.

For each priced packing row take the last observed USD break at or below the buy quantity, multiply and round half up to cents. Sum lots before dividing. Import identifiers as text. Use `buyN` for pieces to buy and `eachN` for cost per kit in a lot of N. A first price tier alone does not establish MOQ. Blank minimum or multiple means unconfirmed. Single-tier prices are extended flat. Stock is a snapshot. Direct observations are from supplier pages. Indexed observations are from search results up to five months old. Recheck terms and quantities. No pooling across boards or inventory credit. DigiKey cut tape assumes no reeling service.

## Which version to quote

| Parts scenario | 1 kit | 10 kits | 50 kits |
| --- | ---: | ---: | ---: |
| Audio and MIDI as above | 333.36 / 333.36 | 2,774.33 / 277.43 | 12,794.53 / 255.89 |
| Network MIDI with CM5 | 265.27 / 265.27 | 2,276.46 / 227.65 | 10,541.79 / 210.84 |
| Preloaded controller experiment | 157.99 / 157.99 | 1,210.82 / 121.08 | 5,244.08 / 104.88 |

- **Network MIDI.** Remove the soundcard, clocks and stack. Replace the six large jacks with two for J5 and J8 using the `Two` price. Retain both host sockets. Check that the [Bridge](https://github.com/pedalboard/pedalboard-bridge/blob/1d7b7feec20d03b35c00a87f4e321a7cc2cb0b58/src/main.rs#L63-L75) can start without the codec. The [default service](https://github.com/pedalboard/pedalboard-os/blob/e68c9371a6ee36eac37c6ac414c1b5b4068b316c/services/pedalboard-jack.service#L11-L17) opens an audio device.
- **Preloaded controller.** Also subtract the host, antenna and sockets. Keep the remaining USB components in the estimate. The [first setlist instructions](https://github.com/pedalboard/.github/issues/4) use a bridge host. The [change log](https://github.com/pedalboard/pedalboard-hw/blob/a5da295ab9cdf77b1722d2244231fc5e60a1fc20/CHANGELOG.md#L12-L45) records removal of direct RP USB. Prove a separate loading, persistence and recovery path before offering this version.
- For both MIDI variants remove the audio PCB, its supports and the four audio openings from the fabrication quote. A controller without a module also drops module fasteners and cooling.

## What the assembler supplies

| Board and default BOM | Envelope | Assembly quote per kit |
| --- | --- | --- |
| [Main](https://github.com/pedalboard/pedalboard-hw/tree/a5da295ab9cdf77b1722d2244231fc5e60a1fc20) · [CSV](https://github.com/pedalboard/pedalboard-hw/blob/209924a3d3f5743e8ba88685d6ff0ba07cc27fae/latest/BoM/Generic/pedalboard-hw-bom.csv) | 174.1 × 111.1 × 1.6 | 105 default enabled sites plus 11 SMT pieces outside that set including two sockets, then 12 through-hole parts plus J27 mates. Keep SW3/SW4 empty despite placement flags. Exclude optional underside spacers. |
| [Display 1.0.1-RC](https://github.com/pedalboard/pedalboard-display/blob/816eb3e4d6d2ec51631ff4b05049299bfaa5a279/latest/BoM/Generic/pedalboard-display-bom.csv) | 174.1 × 111.1 × 1.6 | 197 front SMT, J1/J3 rear SMT, two module terminations. Leave J2 and R2/R3 empty. |
| [Soundcard 1.0.1-RC](https://github.com/pedalboard/pedalboard-soundcard/blob/c5fa95da64d607d89f0982394df98b95e6dabf98/latest/BoM/Generic/pedalboard-soundcard-bom.csv) | 65.1 × 56.11 × 1.0 | 70 SMT including two clocks, then J1/J2/J3. Leave J4/J5 and R10 empty. |

The two-layer job envelopes are in mm. Confirm the approved outlines and drill files. Request setup, stencils by side, panel yield, feeder allowances and electrical tests. Separate per-unit placement, hand assembly, imaging, functional test, packing and rework. Agree who owns leftovers. Add repeat costs to the parts, fabrication and one-time costs, then divide by accepted units.

## Decisions that change the order

1. **Host and sockets.** Price [CM5102016](https://www.digikey.com/en/products/detail/raspberry-pi/SC1588/25805592) separately from the two CM1 receptacles. Both the index and [PiShop direct](https://www.pishop.us/product/raspberry-pi-compute-module-5-wireless-2gb-ram-16gb-emmc-cm5102016/) showed no stock. The carrier leaves the [SD signals](https://github.com/pedalboard/pedalboard-hw/blob/a5da295ab9cdf77b1722d2244231fc5e60a1fc20/pedalboard-hw.kicad_pcb#L31548-L31715) open. A Lite module needs a boot plan. Check the [Hirose packaging codes](mainboard-reorder.md#cm1-connector-selection) before changing the footprint.
2. **Audio stack.** Price [J27](https://github.com/pedalboard/pedalboard-hw/blob/a5da295ab9cdf77b1722d2244231fc5e60a1fc20/pedalboard-hw.kicad_pcb#L45320-L45453) as one 2×20 GPIO pair plus two 2×3 analog pairs at 2.54 mm pitch. Stack covers all six halves. The [2222 socket](https://www.adafruit.com/product/2222) is female despite the J1 header footprint. Check socket side, pin one, equal height and clearance. [Card J3](https://github.com/pedalboard/pedalboard-soundcard/blob/7d594cbcd7cac2c3ad0b4e04500d87b630cbbb69/pedalboard-soundcard.kicad_pcb#L18639-L19318) maps to input 41–46 and J2 to output 47–52. Check the clocks before buying. The linked [X1](https://www.digikey.com/en/products/detail/kyocera-avx/KC2016Z22-5792C1KX00/11610237) and [X2](https://jlcpcb.com/partdetail/KyoceraAVX-KC2016Z245760C1KX00/C1857152) are 2.0 × 1.6 mm on nominal 2.5 × 2.0 mm lands. Confirm the priced alternatives with the designer.
3. **Displays.** Request two matched white OLED modules per kit with a confirmed controller, connector, dimensions and address selection. For the [reference module, pages 4–5](https://github.com/pedalboard/pedalboard-display/blob/1703c77e7bfb3262b7f43045487a64ee48da255b/img/GME12812.pdf), quote one of each address (0x3C and 0x3D in 7-bit notation) with the 3.3 V strap set. Match leads by signal, since module pin 1 is ground and display PCB pad 1 is SDA. Count termination labor once under either assembly or `OledFix`. The reference module holes span 30.3 × 41.5 mm. The [display PCB](https://github.com/pedalboard/pedalboard-display/blob/1703c77e7bfb3262b7f43045487a64ee48da255b/pedalboard-display.kicad_pcb#L18003-L18083) has 30 × 52 mm spacing and surface pads for the leads. Quote two supports bridging these patterns. The [rack](https://github.com/pedalboard/pedalboard-case/blob/02a0683fc313dc0a80d9ff47aa4655732aa83e83/parts/display-mounting-rack.scad#L19-L33) shows both patterns. Check case depth before adapting it.
4. **Controls.** Six [FC7125](https://www.cliffuk.co.uk/products/switches/FC7125.pdf) actuators are budgeted for the six main SMT switches. Add two knobs over the push encoders. The [display](https://github.com/pedalboard/pedalboard-display/blob/1703c77e7bfb3262b7f43045487a64ee48da255b/README.md#features) already has eight rings of twelve plus two indicators. Buy no separate ring PCBs. Test all 98 in order. Verify the [Inolux candidate](https://www.inolux-corp.com/datasheet/SMDLED/Addressable%20LED/IN-PI15TAT5R5G5B_v1.2.pdf) against timing, orientation and peak load. At 50 kits, the indexed stock of 100 FC7125 falls short of 300. Confirm availability and travel.
5. **LED quantities.** Compare buying 100 or 1,000 cut for 98 or 980 sites. The indexed difference is USD 9.49 or USD 10.83 against exact quantities. At 50 compare one 4,500 reel plus 400 cut (USD 884.17) with 4,900 at the last cut tier (USD 911.30). Another 100 on the cut line costs USD 3.01 more. Confirm split packaging and feeder loss.
6. **Case and power.** [1590DD](https://www.hammfg.com/files/parts/pdf/1590DD.pdf) includes lid and six screws. Check [jack fit](jack-fit.md) and the 37 mm stack before cutting. The [case scripts](https://github.com/pedalboard/pedalboard-case/tree/02a0683fc313dc0a80d9ff47aa4655732aa83e83/parts) describe different optical options. Choose the window and retention method before machining. Keep the panel power jack separate from the unpopulated J7 site. Confirm the complete power budget, connector ratings and cooling under load.

**Still to price.** Two display modules, three fabricated boards, rings, windows, indicator discs, top and side work, mounting hardware, display supports, power lead and cooling. Price the external power supply, data cable, MIDI adapters, expression pedals and test gear separately if required.

Original estimate and worksheet by epistemedeus, 2026-12-29. Component counts are adapted from the linked Open Pedalboard BOMs with sourcing, quantity and packing decisions added. [CERN-OHL-P-2.0](../LICENSE.txt).
