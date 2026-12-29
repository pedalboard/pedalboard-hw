# Six switched jacks on mainboard 4.0.1-RC

**Check two samples before pricing these as interchangeable.** [BOM row 17][bom] names NMJ6HCD2 but links to 4833.2320. The board uses both contact rows. The case template marks six 10 mm holes. Neither combination is ready for a 300-piece order on those facts alone.

| Jack | PCB drawing | Case |
| --- | --- | --- |
| [Neutrik NMJ6HCD2][n] | The 36 [drilled positions][drill] and [pad labels][cu] agree with the component-side layout. Two 6.35 mm steps, rows 16.23 mm apart, 1.40 mm holes. | The drawing calls for an 11.4 mm panel opening and the [product page][product] specifies a panel thinner than 4.7 mm. Check thread engagement with the board in place. |
| [Schurter 4833.2320, page 2][s] | Two 6.30 mm steps, rows 16.20 mm apart and 1.60 mm holes. Even centered, the end pins are offset by 0.05 mm along the row and 0.015 mm across it. Try a plated sample without forcing it. | Confirm the finished opening and fixing details with the supplier. The drawing shows a separate 11.2 mm circle. The 6.5 mm dimension is the plug entry. |

A single idealized Schurter tab measuring 1.3 × 0.4 mm has a 1.36 mm diagonal. The whole array matters. At the extreme corner the required radius is √((0.65 + 0.05)² + (0.20 + 0.015)²) ≈ 0.732 mm. The board drawing gives 0.700 mm. Pin shape, flexibility, plating and tolerances need a physical check.

## Check the case before machining

Face each side from outside with the top up. The expression jacks are nearest the USB/MIDI rear. The [template][case] prints the same [front legend][legend] on both strips. Rear is left on the left strip and right on the right strip.

| Distance from rear | 25 mm | 66 mm | 86.2 mm |
| --- | --- | --- | --- |
| Left | J8 EXP2 | J20 OUT R | J19 OUT L |
| Right | J5 EXP1 | J18 IN R | J22 IN L |

For the [PCB][pcb] origin at pad T, use Y(T) − 8.115 on the left and Y(T) + 8.115 on the right. Subtract 20 for the rear board edge. All six marks agree within 0.015 mm **if** that edge sits 3.10 mm from the rear of the strip.

Dry-fit J8 and J5 together. With the board centered, the [1590DD model][box] leaves about 3.45 mm from Neutrik shoulder to inner wall. The 3.0 mm nose may fall short. Check full plug seating and fastening without bending the board. Also check the closest pair at 20.2 mm pitch.

The template places the axes 11.6 mm below the top, including a 1 mm jig correction. Above the board, Schurter shows 8.0 mm and Neutrik 8.14 mm. Measure the actual centers. A new 11.4 mm circle covers an existing 10 mm circle only if the centers are within 0.70 mm before tolerances.

## Check the contacts with the board unpowered

1. Meter a loose jack with an isolated stereo TRS breakout. Each [normally closed contact][circuit] should open with a plug fully seated and close again on withdrawal. Check tip, ring and sleeve separately. An empty-jack test alone can miss reversed rows.
2. On Neutrik's component-side drawing with the mouth right, T R S sit above TN RN SN. Verify the physical terminals on the supplied part. Check the switch configuration against [Neutrik][product] even if a catalog filter disagrees.
3. On J5 and J8, trace the ring to the ADC input. J18 and J22 tip and ring should disconnect from their grounded normals on insertion. Check sleeve switching on J22 and J19 against the actual JP4 and JP3 settings.

## Compare the cost after the fit check

For 50 boards at six each, the [Schurter listing](https://www.digikey.com/en/products/detail/schurter-inc/4833-2320/2644235) gives USD 1,292.56 at the 300-piece break. The [Neutrik listing](https://www.digikey.com/en/products/detail/neutrik-americas-inc/NMJ6HCD2/29371264) gives USD 544.83 using the 200-piece price of USD 1.81610. The USD 747.73 difference allows about USD 14.95 per board for all changes before it disappears. These are indexed US prices reviewed on 2026-12-29. Confirm current terms and availability. See the [mainboard estimate](mainboard-reorder.md).

[bom]: https://github.com/pedalboard/pedalboard-hw/blob/209924a3d3f5743e8ba88685d6ff0ba07cc27fae/latest/BoM/Generic/pedalboard-hw-bom.csv#L18
[pcb]: https://github.com/pedalboard/pedalboard-hw/blob/a5da295ab9cdf77b1722d2244231fc5e60a1fc20/pedalboard-hw.kicad_pcb#L3453-L3945
[drill]: https://github.com/pedalboard/pedalboard-hw/blob/209924a3d3f5743e8ba88685d6ff0ba07cc27fae/latest/Gerbers_and_Drill/pedalboard-hw-drill.drl#L440-L476
[cu]: https://github.com/pedalboard/pedalboard-hw/blob/209924a3d3f5743e8ba88685d6ff0ba07cc27fae/latest/Gerbers_and_Drill/pedalboard-hw-F_Cu.gbr#L883-L899
[case]: https://github.com/pedalboard/pedalboard-case/blob/02a0683fc313dc0a80d9ff47aa4655732aa83e83/parts/side-panel-template.py#L26-L100
[legend]: https://github.com/pedalboard/pedalboard-case/blob/02a0683fc313dc0a80d9ff47aa4655732aa83e83/parts/side-panel-template.py#L226-L251
[box]: https://github.com/pedalboard/pedalboard-case/blob/02a0683fc313dc0a80d9ff47aa4655732aa83e83/1590DD.stp#L13464-L13474
[n]: https://www.neutrik.com/media/8582/download/st-nmj6hcd2.PDF?v=3
[product]: https://www.neutrik.com/en/product/nmj6hcd2
[circuit]: https://www.neutrik.com/media/8557/download/jacks---circuits.pdf?v=1
[s]: https://www.schurter.com/en/datasheet/typ_4833.2320.pdf#page=2
