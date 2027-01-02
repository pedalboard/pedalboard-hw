// SPDX-License-Identifier: CERN-OHL-P-2.0
// Rotary encoder with push switch, 25 mm shaft with a flat, like Bourns PEC11R-4225F-S0024
// Simplified: outline, pins and height are right, details are left out.
// Origin and axes are those of the footprint, z = 0 is the surface of the board.

$fn = 64;

middle = [7.5, -2.5];
body = [12, 11.6, 6];
bushing_d = 7;
bushing_top = 11.5;
shaft_d = 6;
shaft_top = 25;
flat = 4.5; // thickness of the shaft at the flat
flat_length = 12;

color([0.5, 0.5, 0.52]) {
    translate([middle[0] - body[0] / 2, middle[1] - body[1] / 2, 1]) cube([body[0], body[1], body[2] - 1]);
    translate([middle[0], middle[1], body[2] - 1]) cylinder(d = bushing_d, h = bushing_top - body[2] + 1);
    for (y = [3.1, -8.1]) translate([middle[0] - 1, y - 0.3, -3]) cube([2, 0.6, 5]);
}

color([0.16, 0.16, 0.17]) translate([middle[0] - body[0] / 2, middle[1] - body[1] / 2, 0]) cube([body[0], body[1], 1]);

color([0.42, 0.42, 0.44]) difference() {
    translate([middle[0], middle[1], bushing_top]) cylinder(d = shaft_d, h = shaft_top - bushing_top);
    translate([middle[0] - 5, middle[1] - shaft_d / 2 - 5 + shaft_d - flat, shaft_top - flat_length]) cube([10, 5, flat_length + 1]);
}

color([0.55, 0.55, 0.53]) {
    for (y = [0, -2.5, -5]) translate([-0.15, y - 0.4, -3.5]) cube([1.65, 0.8, 4]);
    for (y = [0, -5]) translate([13.5, y - 0.4, -3.5]) cube([1.15, 0.8, 4]);
}
