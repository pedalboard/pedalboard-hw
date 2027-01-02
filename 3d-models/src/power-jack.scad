// SPDX-License-Identifier: CERN-OHL-P-2.0
// Power jack 5.5 x 2.0 mm, right angle, like Würth 694106301002
// Simplified: outline, pins and height are right, details are left out.
// Origin and axes are those of the footprint, z = 0 is the surface of the board.

$fn = 64;

width = 9;
back = 0.9;
front = -13.6;
height = 10.4;
axis = 6.2;
hole_d = 6.4;
pin_d = 2;

module along_y(d, from, to) translate([0, to, axis]) rotate([90, 0, 0]) cylinder(d = d, h = to - from);

color([0.16, 0.16, 0.17]) difference() {
    union() {
        translate([-width / 2, front, 0]) cube([width, back - front, axis]);
        along_y(7.7, front, back);
        translate([-width / 2, front, 0]) cube([width, 3, height]);
    }
    along_y(hole_d, front - 1, -3.5);
}

color([0.55, 0.55, 0.53]) {
    along_y(pin_d, front + 1, -3.4);
    translate([-1.5, -0.4, -4]) cube([3, 0.8, 4]);
    translate([-1.25, -6.2, -4]) cube([2.5, 0.8, 4]);
    translate([4.5, -4.25, -4]) cube([0.6, 2.5, 6]);
}
