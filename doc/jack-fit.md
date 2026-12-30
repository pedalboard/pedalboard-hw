# Six switched jacks on mainboard 4.0.1-RC

**Try one genuine REAN NYS215 on a matching plated board before ordering six.** [The parts update][update] changes the supplier and drawing links. The footprint still has the earlier hole pattern. The unbranded jacks on the working 4.0.0 prototype give us a reference for the case.

| Dimension | [REAN drawing, rev. 1][r] | [Board][pcb] or [template][case] | What to check |
| --- | ---: | ---: | --- |
| Six pin holes | Ø1.50 | Ø1.40 | Ask the fabricator for the finished plated diameter and tolerance. |
| Row spacing | 16.50 | 16.23 | Centering the part offsets each row by 0.135. |
| Two steps along each row | 6.35 | 6.35 | Check the full six-pin pattern together. |
| Panel opening | Ø11.4 | Ø10 | The locating shoulder of washer 5 is Ø10.8. It cannot seat in a nominal Ø10 opening. |

All dimensions are in mm. The [drill file][drill] gives nominal sizes. We need the tab profile and finished holes to know whether the pins fit. The [catalog][rc] lists 8.2 to the PCB, while the end view shows 8 to the axis. Measure the actual center height before setting the case drawing.

## What to measure on the assembled 4.0.0

With power disconnected, check the two expression jacks nearest the USB/MIDI rear. Leave the board and solder joints alone. A photo with a scale helps if a dimension is hidden.

1. On **J8 (left) and J5 (right)**, measure the actual cutout diameter if visible, case wall thickness and gap from the jack face to the inner wall. Photograph the washer and nut stack. Note whether a plug seats fully on both sides.
2. Measure the axis from the **same top and rear edges** on each side. The template puts the axes 11.6 below the top, including a 1 mm jig correction. Note the distance from each socket center to the next if accessible.
3. If the underside is visible, photograph one set of six pads square on. Record any board and drill revisions you have. A soldered hole cannot tell us its original finished diameter.

## What to check on the NYS215 sample

Try all six pins at once on a spare unpopulated board or a plated test coupon with the same footprint and process. The body should sit flat without force. Compare with the recommended REAN pattern if it binds. Keep the current board intact.

Try the supplied hardware on a separate panel sample of the measured thickness with the specified Ø11.4 cutout. Check the locating washer, thread engagement and a fully seated plug with the jack at board height. Then check both sides with the board centered. The existing Ø10 circle fits inside an Ø11.4 circle only within **0.70 mm center offset** before tolerances. Keep the case uncut until the stack fits.

## Side layout

Face each side from outside with the top up. The [template][case] prints the same [front legend][legend] on both strips. Rear is left on the left strip and right on the right strip.

| Distance from rear | 25 mm | 66 mm | 86.2 mm |
| --- | --- | --- | --- |
| Left | J8 EXP2 | J20 OUT R | J19 OUT L |
| Right | J5 EXP1 | J18 IN R | J22 IN L |

For the [PCB][pcb] origin at pad T, use Y(T) − 8.115 on the left and Y(T) + 8.115 on the right. Subtract 20 for the rear board edge. All six marks agree within 0.015 mm **if** that edge sits 3.10 mm from the rear of the strip.

Check the closest pair at 20.2 mm pitch. REAN shows a 20 mm body width, leaving **0.2 mm nominal** between bodies. Try two samples together before committing the layout.

## Check the contacts with the board unpowered

1. Meter a loose jack with an isolated stereo TRS breakout. Each [normally closed contact][circuit] should open with a plug fully seated and close again on withdrawal. Check tip, ring and sleeve separately. An empty-jack test alone can miss reversed rows.
2. Compare those six terminals with the [pad labels][cu]. On the earlier Neutrik drawing, T R S sit above TN RN SN with the mouth right in component view. Check the REAN terminals directly.
3. On J5 and J8, trace the ring to the ADC input. J18 and J22 tip and ring should disconnect from their grounded normals on insertion. Check sleeve switching on J22 and J19 against the actual JP4 and JP3 settings.

## Earlier BOM references

[Row 17][bom] paired a [Neutrik NMJ6HCD2][n] value with a [Schurter 4833.2320][s] link. The Neutrik pin layout agrees with the board. Schurter shows Ø1.60 holes, 6.30 pitch and 16.20 row spacing. Its 11.2 circle and 6.5 plug entry are separate features. Use the drawing for the part in hand.

[update]: https://github.com/pedalboard/pedalboard-hw/pull/48/files
[r]: https://www.rean-connectors.com/media/9011/download/nys-215.pdf?v=1
[rc]: https://www.rean-connectors.com/en/product/nys215
[bom]: https://github.com/pedalboard/pedalboard-hw/blob/209924a3d3f5743e8ba88685d6ff0ba07cc27fae/latest/BoM/Generic/pedalboard-hw-bom.csv#L18
[pcb]: https://github.com/pedalboard/pedalboard-hw/blob/1bd1a53309076af3fa2dbface91df6875526c425/pedalboard-hw.kicad_pcb#L3453-L3945
[drill]: https://github.com/pedalboard/pedalboard-hw/blob/209924a3d3f5743e8ba88685d6ff0ba07cc27fae/latest/Gerbers_and_Drill/pedalboard-hw-drill.drl#L440-L476
[cu]: https://github.com/pedalboard/pedalboard-hw/blob/209924a3d3f5743e8ba88685d6ff0ba07cc27fae/latest/Gerbers_and_Drill/pedalboard-hw-F_Cu.gbr#L883-L899
[case]: https://github.com/pedalboard/pedalboard-case/blob/02a0683fc313dc0a80d9ff47aa4655732aa83e83/parts/side-panel-template.py#L26-L100
[legend]: https://github.com/pedalboard/pedalboard-case/blob/02a0683fc313dc0a80d9ff47aa4655732aa83e83/parts/side-panel-template.py#L226-L251
[n]: https://www.neutrik.com/media/8582/download/st-nmj6hcd2.PDF?v=3
[circuit]: https://www.neutrik.com/media/8557/download/jacks---circuits.pdf?v=1
[s]: https://www.schurter.com/en/datasheet/typ_4833.2320.pdf#page=2

