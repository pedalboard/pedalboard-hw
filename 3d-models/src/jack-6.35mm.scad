// SPDX-License-Identifier: CERN-OHL-P-2.0
// 6.35 mm jack, right angle, like Neutrik NMJ6HCD2
// Simplified: outline, pins and height are right, details are left out.
// Origin and axes are those of the footprint, z = 0 is the surface of the board.

$fn = 64;

axis = [0, -8.115, 8.14]; // middle of the hole
body_x = [-3.91, 16.7];
width = 18.2;
height = 15.67;
collar_d = 11.4;
collar_end = 19.7;

module along_x(d, from, to) translate([from, axis[1], axis[2]]) rotate([0, 90, 0]) cylinder(d = d, h = to - from);

color([0.16, 0.16, 0.17]) difference() {
    union() {
        translate([body_x[0], axis[1] - width / 2, 0]) cube([body_x[1] - body_x[0], width, axis[2]]);
        along_x(2 * (height - axis[2]), body_x[0], body_x[1]);
        translate([-6.83, -12.465, 4]) cube([3, 8.7, 8]);
    }
    along_x(6.5, 0, 30);
}

color([0.55, 0.55, 0.57]) difference() {
    along_x(collar_d, body_x[1], collar_end);
    along_x(8.3, 0, 30);
}

color([0.55, 0.55, 0.53]) for (x = [0, 6.35, 12.7], y = [0, -16.23]) translate([x - 0.5, y - 0.25, -4]) cube([1, 0.5, 4]);
