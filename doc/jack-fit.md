# 6.35 mm jacks: fit on the board and in the case

The six jacks J5, J8, J18, J19, J20 and J22 are **Neutrik NMJ6HCD2**. The REAN NYS215 is the alternative. Neither has been tested in an original Hammond 1590DD yet, see [Still to check](#still-to-check).

All dimensions are in mm.

## Comparison

| Dimension | [NMJ6HCD2][n] | [NYS215][r] | Board or [template][case] |
| --- | ---: | ---: | ---: |
| Pin holes | Ø1.40 | Ø1.50 | Ø1.40 |
| Distance between the two rows | 16.23 | 16.50 | 16.23 |
| Distance between the pins in a row | 6.35 | 6.35 | 6.35 |
| Hole in the case | Ø11.4 | Ø11.4 | Ø11.4 |
| Collar in front of the body | 3.0 | about 3.55, scaled from the drawing | 3.4 to the wall, calculated |
| Body width | 18.2 | 20 | 20.2 between the closest jacks |

**NMJ6HCD2, first choice:** it matches the footprint, and its collar should fit in front of the wall. It is rated for more than 10,000 matings, the NYS215 for 1,000.

**NYS215, alternative:** the pin holes of the board are 0.1 smaller than in the drawing, and the rows are 0.27 closer together. Try one on a spare board before ordering six. The collar can be slightly too long for a 1590DD. It is plastic, so sand off about 0.3 before soldering.

## Result on the 4.0.0 prototype

Measured on 30 December 2026, photo in [#42][photo]. The case is a clone of the 1590DD with the same wall thickness of 2.5. The jacks have no brand and look like copies of the NYS215.

- The jacks fit on the board and in the case
- The collar is 3.53 long and sits right against the inside of the wall, so the screw clamps the wall without pulling on the board
- The walls of an original 1590DD lean in by about 2°. In the model, this leaves 3.6 at one edge of the collar and 3.2 at the other, so it can be tighter there
- The holes in the sides were drilled by hand, so they don't confirm the template

## Positions in the case

Distance from the back edge of the case to the middle of the hole, as in the [template][case]. All holes are 11.6 below the top edge.

| Side | 26.4 | 67.4 | 87.6 |
| --- | --- | --- | --- |
| Left | J8 EXP2 | J20 OUT R | J19 OUT L |
| Right | J5 EXP1 | J18 IN R | J22 IN L |

Left and right are seen from above, with the back of the case away from you. The jack axis is 8.14 from the row with the pins T, R and S.

## Check the contacts

Do this without power, before the board goes into the case.

1. **Loose jack:** each [normally closed contact][circuit] opens when a plug is fully inserted, and closes again when it is pulled out. Check tip, ring and sleeve separately. A test without a plug can miss swapped rows
2. **Pins on the board:** T, R and S are in one row, TN, RN and SN in the other. Compare them with the labels of the pads
3. **Expression pedals J5 and J8:** the ring is connected to ground without a plug. With a plug, this connection opens
4. **Inputs J18 and J22:** tip and ring are connected to the sleeve without a plug. With a plug, both connections open
5. **Ground switching:** the sleeve contact SN of J19 goes to JP3, the one of J22 to JP4. Check them with the jumper setting you use

## Still to check

- [ ] Put the board with NMJ6HCD2 jacks into an original 1590DD
- [ ] The stepped washer sits in the 11.4 hole, and the screw grips well enough (about 2.8 of thread, calculated)
- [ ] The height under the display board. The NMJ6HCD2 is 15.67 high, about 0.17 more than the jacks on the prototype
- [ ] The hole positions, in [pedalboard-case#43](https://github.com/pedalboard/pedalboard-case/issues/43)
- [ ] One NYS215 in the same case, as the alternative

Based on the fit check by [epistemedeus](https://github.com/epistemedeus) in [#42](https://github.com/pedalboard/pedalboard-hw/pull/42).

[n]: https://www.neutrik.com/media/8582/download/st-nmj6hcd2.PDF?v=3
[r]: https://www.rean-connectors.com/media/9011/download/nys-215.pdf?v=1
[circuit]: https://www.neutrik.com/media/8557/download/jacks---circuits.pdf?v=1
[case]: https://github.com/pedalboard/pedalboard-case/blob/main/parts/side-panel-template.py
[photo]: https://github.com/pedalboard/pedalboard-hw/pull/42#issuecomment-8234172725
