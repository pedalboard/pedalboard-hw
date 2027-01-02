# Open Pedalboard Mainboard

Mainboard for processing audio and/or MIDI data on a pedalboard.

**[Documentation →](https://pedalboard.github.io/pedalboard-hw/latest/)**

![PCB 3D Render](https://pedalboard.github.io/pedalboard-hw/latest/3D/pedalboard-hw-3D_blender_1_top.png)

## Design Goals

- Modular: MIDI-only or combined MIDI + audio
- Raspberry Pi CM4/CM5 for audio processing (< 2ms latency)
- RP-2040 MIDI controller with independent firmware
- Maker friendly: common components, existing modules
- Flat design: 30mm case height target

## Links

- [Interactive schematic & PCB viewer](https://pedalboard.github.io/pedalboard-hw/latest/board/)
- [Interactive BOM](https://pedalboard.github.io/pedalboard-hw/latest/board/)
- [Downloads & releases](https://pedalboard.github.io/pedalboard-hw/latest/release/)
- [Digi-Key shared list](https://www.digikey.ch/de/mylists/list/DJ3I9KG222)
- [PCBWay manufacturing](https://www.pcbway.com/project/shareproject/Open_Source_Pedalboard_Platform_8e065d23.html)
- [Mechanical parts (3D printable)](https://github.com/pedalboard/pedalboard-case)
- [Release procedure](doc/release-procedure.md)

## License

[![OSHWA Certified](https://img.shields.io/badge/OSHWA-CH000023-blue)](https://certification.oshwa.org/ch000023.html) [![License](https://img.shields.io/badge/License-CERN--OHL--P--2.0-green)](LICENSE.txt)

### Parts by others

`Library.pretty` and `pedalboard.kicad_sym` contain symbols and footprints of the [KiCad libraries](https://www.kicad.org/libraries/license/), some of them changed. They are licensed under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/), with the KiCad exception for designs that use them. The footprints of the compute module sockets are based on the CM4IO board by [Raspberry Pi](https://www.raspberrypi.com/licensing/).

3D models: see [3d-models/README.md](3d-models/README.md).
