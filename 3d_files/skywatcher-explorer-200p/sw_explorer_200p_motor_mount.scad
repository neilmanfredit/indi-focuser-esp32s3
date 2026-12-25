// ============================================================================
// Sky-Watcher Explorer 200P - 28BYJ-48 motor focuser mount     (rev 4)
// ============================================================================
// Same approach as the RVO and NexStar mounts: the large gear grips the outside
// of a focus knob, and nothing on the focuser is dismantled.
//
// The bracket fixes under the block that carries the knob shaft, using the
// block's own four screws, replaced with longer ones. Two sliding bars take the
// screws, so the exact hole spacing does not matter. The window between them
// leaves the tension and lock screws reachable.
//
// Everything on the telescope side (Y-) is kept short to clear the main tube;
// the motor plate is held on the Y+ side only.
//
// Assembly frame: knob axis = X axis (X+ = outboard), Y+ = away from the main
//                 tube, Z- = the side of the block carrying the four screws.
//                 X = 0 is the outer face of the bracket leg.
//
// Export one part:  openscad -D 'part="bracket"' -o bracket.stl <this file>
// Parts: template bracket clamp_bar (x2) motor_plate knob_gear clamp_ring
//        pinion ebox ebox_lid strap (x6)    assembly (view only)
// ============================================================================
part = "assembly";
include <../common/focuser_common.scad>

// -- MEASURE THESE ON YOUR TELESCOPE -----------------------------------------
knob_d     = 40;     // knob diameter: an ESTIMATE, measure before printing
under_drop = 15;     // knob centre to the face with the four screws. 11-25
                     // fits as is; only affects the assembly view
mirrored   = false;  // true builds the bracket for the opposite knob

// -- Bracket --------------------------------------------------------------------
base_t = 6;   base_w = 70;   base_y = [-21, 49];
win_x  = [-64, -20];         win_y  = [-13, 13];
leg_t  = 6;   leg_h  = 41;   leg_y0 = 23.5;
bar_t  = 5;   bar_w  = 10;   bar_l  = 40;
plate_u     = [-24, 47];     // motor plate, short on the telescope side
plate_bolts = [29, 40];

ring_reach = norm([hub_od/2 + 12, 6.5]);  // sweep of the clamp ring's lugs

module flip_u() { mirror([mirrored ? 1 : 0, 0, 0]) children(); }
module flip_y() { mirror([0, mirrored ? 1 : 0, 0]) children(); }

// Printed upside down: the face that meets the focuser is on the bed.
module bracket() flip_y() difference() {
    union() {
        translate([-base_w, base_y[0], 0]) cube([base_w, base_y[1] - base_y[0], base_t]);
        translate([-leg_t, leg_y0, 0]) cube([leg_t, base_y[1] - leg_y0, base_t + leg_h]);
        translate([0, base_y[1], base_t]) rotate([90, 0, 0]) linear_extrude(4)
            polygon([[-leg_t, -1], [-leg_t - 24, -1], [-leg_t - 24, 0], [-leg_t, 32]]);
    }
    translate([win_x[0], win_y[0], -1]) cube([win_x[1] - win_x[0], win_y[1] - win_y[0], base_t + 2]);
    for (y = plate_bolts) translate([1, y, base_t + 21]) rotate([0, -90, 0])
        linear_extrude(leg_t + 2) slot(28, m4);
}

// Bridges the window; each bar takes two of the focuser's four screws.
module clamp_bar() linear_extrude(bar_t) difference() {
    translate([-bar_l/2, -bar_w/2]) square([bar_l, bar_w]);
    slot(21, 3.5);
}

// Thin card with everything that sits beside the focuser: gear, clamp ring
// sweep and motor plate. Slide it over the knob to check clearance and fit.
module template() flip_u() linear_extrude(1.2) difference() {
    union() {
        circle(r = max(ring_reach, 31.2));
        translate([plate_u[0], -64]) square([plate_u[1] - plate_u[0], 40]);
    }
    circle(d = knob_d + knob_clear);
    translate([0, -cd]) double_d();
}

// ============================================================================
// Assembly (shared with build_plate.py via part="asm_...")
// ============================================================================
gx = 7;                                  // inner face of the large gear
module yz(x) translate([x, 0, 0]) rotate([90, 0, 90]) children();
module a_bracket() translate([0, 0, -under_drop]) mirror([0, 0, 1]) bracket();
module a_bars()    for (x = [-25, -59]) translate([x, 0, -under_drop - base_t - bar_t]) {
    rotate(90) clamp_bar();
    for (s = [-1, 1]) translate([0, s * 9, -3]) cylinder(d = 5.6, h = 3);   // screw heads
}
module a_plate()   yz(0) flip_u() translate([0, 0, plate_t]) mirror([0, 0, 1]) motor_plate();
module a_gear()    yz(gx) rotate(90 + 180/z_big) knob_gear();
module a_ring()    yz(16) rotate(90) clamp_ring();
module a_pinion()  translate([plate_t + 0.5 + pinion_w, 0, -cd]) mirror([1, 0, 0]) yz(0) rotate(90) pinion();
module a_motor()   translate([pocket, 0, -cd]) yz(0) motor_solid();
module a_knob()    yz(4) cylinder(d = knob_d, h = 22);

if (part == "template")    template();
if (part == "bracket")     bracket();
if (part == "clamp_bar")   clamp_bar();
if (part == "motor_plate") flip_u() motor_plate();
if (part == "knob_gear")   knob_gear();
if (part == "clamp_ring")  clamp_ring();
if (part == "pinion")      pinion();
if (part == "ebox")        ebox();
if (part == "ebox_lid")    ebox_lid();
if (part == "strap")       strap();
if (part == "asm_bracket") a_bracket();
if (part == "asm_bars")    a_bars();
if (part == "asm_plate")   a_plate();
if (part == "asm_gear")    a_gear();
if (part == "asm_ring")    a_ring();
if (part == "asm_pinion")  a_pinion();
if (part == "asm_motor")   a_motor();
if (part == "asm_knob")    a_knob();
if (part == "assembly") {
    color("#33507a") a_bracket();
    color("#7f9cc4") a_bars();
    color("#5f86b8") a_plate();
    color("#c8a82c") a_gear();
    color("#5f86b8") a_ring();
    color("#e08a2c") a_pinion();
    color("silver")  a_motor();
    color("#333")    a_knob();
}
