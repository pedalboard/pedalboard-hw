# 3D models

Source and license of the models in this folder. Most other parts use the models that come with KiCad.

| File | Source | License |
|---|---|---|
| `CM4-outline.step`, `DF40C-100DS-outline.step` | [lachlanhurst/dukki](https://github.com/lachlanhurst/dukki) | [MIT](licenses/dukki.txt), color of the sockets changed |
| `JST_PH_B3B-PH-SM4-TB.step`, `JST_PH_B4B-PH-SM4-TB.step` | [CircuitMonkey/kicad-library](https://github.com/CircuitMonkey/kicad-library) | [MIT](licenses/CircuitMonkey.txt) |
| `pedalboard-soundcard-3D.step` | exported from [pedalboard-soundcard](https://github.com/pedalboard/pedalboard-soundcard) | CC BY-SA 4.0 |
| `jack-6.35mm.step`, `encoder.step`, `tactile-button-12mm.step`, `power-jack.step` | our own, drawn in [src](src) | as this repository |
| `pedalboard-led-ring-3D.step` | our own | as this repository |

The models in `src` are simplified OpenSCAD drawings. After a change, run `make models` to update the STEP files. This needs OpenSCAD and FreeCAD.

Please don't add models of manufacturers. Use a model from the KiCad library, one with an open license, or a simple model of our own.
