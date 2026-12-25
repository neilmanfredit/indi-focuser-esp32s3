// ============================================================================
// Celestron NexStar 8SE - 28BYJ-48 motor focuser mount         (rev 4)
// ============================================================================
// Same approach as the RVO Horizon 60 ED mount: the large gear grips the
// outside of the focus knob and the motor sits beside it, adjustable for mesh.
//
// Celestron's own cover plate STAYS ON. It holds the focuser bearing central.
// The base sits on top of it, held by three longer screws.
//
// Frame: knob axis = Z axis, Z = 0 is the outer face of Celestron's cover
//        plate, Z+ points away from the telescope. Motor lies towards -Y.
//
// Export one part:  openscad -D 'part="base"' -o base.stl <this file>
// Parts: fit_gauge template base motor_plate knob_gear clamp_ring pinion
//        riser_2 riser_4 ebox ebox_lid strap (x6)    assembly (view only)
// ============================================================================
part = "assembly";
include <../common/focuser_common.scad>

// -- MEASURE THESE ON YOUR TELESCOPE -----------------------------------------
knob_d    = 13.1;    // bare brass knob, rubber cover pulled off
cover_pcd = 31.5;    // circle through the 3 cover screws, scaled from
                     // Celestron's 94155-A guide. Slots accept 27 to 37;
                     // this value only affects the fit check

// -- Base ----------------------------------------------------------------------
base_t   = 4;
disc_r   = 23;
centre_d = 18;       // clearance round the knob
column_h = 12;       // gap for the gear, between base and motor plate
col_x    = [24, 36];
col_y    = [-59, -31];
screw_d  = 4.5;
trap     = 6;        // nut recess depth, so an M4x20 reaches

pinion_w   = 8;      // shorter than the RVO pinion, to clear the screw heads
plate_slot = 7;      // mesh adjustment, +/- 3.5 mm

module base_2d() difference() {
    hull() {
        circle(r = disc_r);
        for (s = [-1, 1], y = [-56, -34]) translate([s * 36, y]) circle(r = 3);
    }
    circle(d = centre_d);
    // six slots = six possible motor positions, 60 degrees apart
    for (a = [30:60:359]) rotate(a) translate([16, 0]) slot(5, screw_d);
    for (s = [-1, 1], y = bolt_z) translate([s * bolt_y, y]) circle(d = m4);
}

// Printed as drawn: telescope side on the bed.
module base() difference() {
    union() {
        linear_extrude(base_t) base_2d();
        for (s = [0, 1]) mirror([s, 0, 0]) translate([col_x[0], col_y[0], 0])
            cube([col_x[1] - col_x[0], col_y[1] - col_y[0], base_t + column_h]);
    }
    for (s = [-1, 1], y = bolt_z) translate([s * bolt_y, y, 0]) {
        translate([0, 0, -1]) cylinder(d = 8.3, h = trap + 1, $fn = 6);
        // 0.2 mm skin bridges the recess; the screw breaks through it
        translate([0, 0, trap + 0.2]) cylinder(d = m4, h = 30);
    }
}

// Thin copy of the base outline, to check screw positions and clearance.
module template() linear_extrude(1.2) base_2d();

// Packing between cover plate and base: 2 mm, 4 mm, or both for 6 mm. Small
// enough to stay clear of the raised centre of the rear cell, 20 mm away.
module riser(t) linear_extrude(t) difference() {
    circle(d = 39);
    circle(d = centre_d);
    for (a = [30:60:359]) rotate(a) translate([15.75, 0]) slot(1, screw_d);
}

// ============================================================================
// Assembly (shared with build_plate.py via part="asm_...")
// ============================================================================
pz = base_t + column_h;                       // underside of the motor plate
gz = base_t + 3.5;                            // underside of gear and pinion
module a_plate()  translate([0, 0, pz]) motor_plate();
module a_gear()   translate([0, 0, gz]) rotate(90 + 180/z_big) knob_gear();
module a_ring()   translate([0, 0, gz + gear_w + 2]) rotate(90) clamp_ring();
module a_pinion() translate([0, -cd, gz]) rotate(90) pinion();
module a_motor()  translate([0, -cd, pz + plate_t - pocket]) mirror([0, 0, 1]) motor_solid();
module a_knob()   cylinder(d = knob_d, h = gz + gear_w + 11);
module a_screws() for (a = [30:60:359]) rotate(a) translate([cover_pcd/2, 0, 0]) {
    cylinder(d = 3.8, h = base_t); translate([0, 0, base_t]) cylinder(d = 7, h = 3);
}

if (part == "fit_gauge")   fit_gauge();
if (part == "template")    template();
if (part == "base")        base();
if (part == "motor_plate") motor_plate();
if (part == "knob_gear")   knob_gear();
if (part == "clamp_ring")  clamp_ring();
if (part == "pinion")      pinion();
if (part == "riser_2")     riser(2);
if (part == "riser_4")     riser(4);
if (part == "ebox")        ebox();
if (part == "ebox_lid")    ebox_lid();
if (part == "strap")       strap();
if (part == "asm_base")    base();
if (part == "asm_plate")   a_plate();
if (part == "asm_gear")    a_gear();
if (part == "asm_ring")    a_ring();
if (part == "asm_pinion")  a_pinion();
if (part == "asm_motor")   a_motor();
if (part == "asm_knob")    a_knob();
if (part == "asm_screws")  a_screws();
if (part == "assembly") {
    color("#33507a") base();
    color("#5f86b8") a_plate();
    color("#c8a82c") a_gear();
    color("#5f86b8") a_ring();
    color("#e08a2c") a_pinion();
    color("silver")  a_motor();
    color("#b08d3c") a_knob();
}
