// SPDX-License-Identifier: CERN-OHL-P-2.0
// Tactile button 12 x 12 mm, 4.3 mm high, SMT, like Würth 430162043826
// Simplified: outline, pins and height are right, details are left out.
// Origin and axes are those of the footprint, z = 0 is the surface of the board.

$fn = 64;

size = 12;
body_height = 3.5;
height = 4.3;
button_d = 7;

color([0.16, 0.16, 0.17]) {
    translate([-size / 2, -size / 2, 0]) cube([size, size, body_height - 0.2]);
    for (x = [-4.5, 4.5], y = [-4.5, 4.5]) translate([x, y, body_height - 0.5]) cylinder(d = 1.3, h = 0.8);
}

color([0.5, 0.5, 0.52]) difference() {
    translate([-5.6, -5.6, body_height - 0.2]) cube([11.2, 11.2, 0.2]);
    translate([0, 0, 1]) cylinder(d = button_d + 1, h = 5);
    for (x = [-4.5, 4.5], y = [-4.5, 4.5]) translate([x, y, 1]) cylinder(d = 1.3, h = 5);
}

color([0.78, 0.75, 0.68]) translate([0, 0, body_height - 0.2]) cylinder(d = button_d, h = height - body_height + 0.2);

color([0.55, 0.55, 0.53]) for (s = [-1, 1], y = [-2.5, 2.5]) translate([s * 6.75 - 0.75, y - 0.5, 0]) cube([1.5, 1, 0.3]);
