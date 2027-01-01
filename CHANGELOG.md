# Change Log

## TODO

- 2nd USB out
- Bypass USB for MIDI-only controller
- SMD Debug connectors (angled)
- Consistent clearance around mounting holes
- Larger (cheaper) EEPROM

## 4.0.1-RC - -

- Upgrade to KiCad 9
- Tested with CM5
- U1, U7: SN74LV1T32 instead of 74AHCT1G32, because U7 is supplied with 3.3 V and U1 with 5 V
- Corrected labels to match the linked parts: F1 (1.5 A), 10 µF capacitors (25 V), U5 (AZ1117IH-3.3), D2 and D6 (green)
- Input voltage is 9 V to 18 V, because the fuse is rated for 24 V and the capacitors for 25 V
- D3 (SMAJ18CA) protects the power input against voltage spikes
- Input voltage range printed next to the power input
- Expression pedal inputs are protected against static discharge (D4, D5, R30, R32) and filtered (C53, C54)
- R31 and R33 (470K) are optional places, not fitted
- Data lines of the USB-A port are protected against static discharge (D8)
- MIDI out (D12) and the audio outputs (D13) are protected against static discharge
- The metal tabs of the encoders SW1 and SW2 are connected to ground
- Mounting hole H3 is connected to ground, for a wire to the metal case
- Two 1.6 mm holes (H17, H18) for a jig that positions the compute module connectors
- J9 is a USB-C socket instead of Micro-USB (R34, R35 on the CC pins), D9 (USBLC6-2SC6) replaces U11
- The power switch of the USB-A port is controlled by its own hub port
- Both audio inputs have a 1 MOhm buffer for passive guitar pickups (U13, U14) and protection against static discharge (D10, D11)
- Solder jumpers JP7 to JP10 connect the audio inputs directly to the sound card, without the buffer
- Button SW11 (rpiboot) connects nRPIBOOT of the compute module to ground, to flash it over USB (J9)
- The buttons SW3 (bootsel) and SW4 (reset) are fitted
- Every part has its InvenTree part number (IPN), manufacturer and supplier are listed in parts.csv
- 10 µF capacitors are X5R, J6 is a Würth terminal, as built in v4.0.0
- J27 is only the place for the sound card, the pin headers are in the parts list of the sound card
- The build generates the files for assembly quotes (positions, parts list, assembly drawings)
- Solder paste layers are in the zip files for the board makers
- 3D models come from the KiCad 10 library where it has a suitable one, missing models are fixed
- 3D model of the sound card updated, placed at the height of the soldered pin headers

## 4.0.0 - Pedalboard Display and USB - 2024.10.16

### Added

- USB Device in and USB out
- OSHW Symbol
- Silkscreen text for reset/boot switches
- Silkscreen text for MIDI controller inputs
- Git revision is added to schematics and PCB
- Pull-up resistors for I2C bus
- Two more mounting holes (for development)
- 3D model for JST (Stemma)
- One more mounting hole in the center
- User (Test) LED on RP2040
- EEPROM for storing configuration

## Changed

- Change title to Open Pedalboard Mainboard
- Use "knowout" text style for better visibility of connectors
- Swap power symbol to better reflect the terminal connector
- Replace HiFi Berry by pedalboard-soundcard
- Upgrade to KiCad 8
- use smaller XTAL ABM8-272-T3

## Removed

- Fiducials and holes from BOM
- Direct USB connection to RP2040
- LEDs are removed (only 5V adapter left) in favour of the pedalboard-display

## [3.1.1] - Cost Optimisation:  Bug Fixes - 2023-12-05

### Changed

- Increase min. through hole size to 0.3mm

## [3.1.0] - Cost Optimisation:  Bug Fixes - 2023-12-04

### Added

- Stemma connector for displays
- Switch for boot mode and reset of RP2040
- 2 more LED rings for rotary encoders

### Changed

- Increase activity LED resistor to reduce brigtness
- Stemma compatibility for LED out
- Smaller JST PH connectors for MIDI IN/OUT

### Fixed

- Fix USB boot mode bug (wrong wiring)
- Fix CM4 Power LED (invert logic)
- Use power supply based on CM4 IO Board V5
- Decrease stencil sizes (10%) for RP2040- and CM4 connector pads

## [3.0.1] - Cost optimization: Prototype Production Release - 2023-10-20

### Changed

- Increase slot size to (restriction of PCBway)

## [3.0.0] - Cost optimization - 2023-10-19

### Changed

- Use SMD components for MIDI I/O
- Use SMD actuator buttons
- Use concrete PSU implemented with SMD components.
- Use MOS FET instead of diode for reverse polarity protection.
- Use official solder jumper instead of homegrown PCB fuses.
- Increase size of PCB and use 5V zone around the edges.
- Use Connector_JST (XH) for MIDI and LED Ext.
- Directly interface CM4 (Remove CM4 Nano carrier)
- Replace the Pico by directly use RP2040

### Added

- Compatibility with the [Hammond Manufacturing 1590DD](https://www.hammfg.com/files/parts/pdf/1590DD.pdf) case.
- Additional analog (EXP 2) input
- Fidcuials for PnP
- Alternative screw terminal for power input

## [2.1.0] - LED rings - 2023-08-09

### Added

- [Pedalboard LED Ring](https://github.com/pedalboard/pedalboard-led-ring) added.

### Changed

- Use of [SMD Spacers](https://www.digikey.ch/de/products/detail/w%C3%BCrth-elektronik/9774027151R/5320625)
  under the foot buttons for improved mechanical stability.
- The power supply for LEDs from 3.3V to 5V. Allows the use of much larger LED matrices.
- Therefore, a level shifter from 3.3V to 5V had to be added.

## [2.0.0] - 2023-04-24

### Added

- Silkscreen information for connectors to avoid having to refer to the schematics
- Reverse power protection circuit added to Power input.
- Power Raspberry Pico from 5V power supply
- Add internal MIDI connection to free up USB.

### Changed

- BOM: Change LEDs which support 3.3V
- Swap SW A with SW D to cleanup connections

### Fixed

## [1.0.2] - 2023-04-04

### Fixed

- Fix the USB connection between Raspberry Pi and Pico

## [1.0.1] - 2023-03-27

First manufactured version
