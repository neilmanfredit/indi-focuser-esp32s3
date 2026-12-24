// ============================================================================
// RVO Horizon 60 ED - 28BYJ-48 motor focuser mount            (rev 4)
// ============================================================================
// Replaces rev 1-3, which could not be assembled (see README.md).
//
// Nothing on the telescope is dismantled: the large gear grips the OUTSIDE of
// the coarse knob, and the bracket bolts or straps under the focuser.
//
// Assembly frame: knob axis = X axis (X+ = outboard), Y = optical axis, Z = up.
//                 X = 0 is the outer face of the bracket's two legs.
//
// Export one part:  openscad -D 'part="bracket"' -o bracket.stl <this file>
// Parts: fit_gauge bracket motor_plate knob_gear pinion ebox ebox_lid
//        clamp_ring strap (x6)    assembly (view only)
// ============================================================================
part = "assembly";
include <../common/focuser_common.scad>

// -- MEASURE THESE ON YOUR TELESCOPE -----------------------------------------
knob_d     = 27.6;   // outside diameter the gear grips (recorded July 2026)
knob_clear = 0.3;    // added to knob_d for the bore
under_drop = 18;     // knob centre down to focuser underside. 11-25 fits as is;
                     // only affects the assembly view
// Optional exact fixing holes, as [x, y] from the bracket's outer edge and
// centreline, e.g. [[-20,-10],[-20,10]]. Empty = universal slots.
mount_holes = [];

// -- Bracket ---------------------------------------------------------
base_t = 6;   base_w = 62;   base_l = 80;
leg_t  = 6;   leg_h  = 41;   leg_in = 23.5;  // legs run from |Y|=23.5 to 40
// ============================================================================
// Parts, each in print orientation (flat face at Z=0, no supports)
// ============================================================================

// Printed upside down: the face that meets the focuser is on the bed.
module bracket() {
    difference() {
        union() {
            translate([-base_w, -base_l/2, 0]) cube([base_w, base_l, base_t]);
            for (s = [0, 1]) mirror([0, s, 0]) {
                translate([-leg_t, leg_in, 0]) cube([leg_t, base_l/2 - leg_in, base_t + leg_h]);
                // gusset, clear of the nuts
                translate([0, base_l/2, base_t]) rotate([90, 0, 0]) linear_extrude(4)
                    polygon([[-leg_t, -1], [-leg_t - 24, -1], [-leg_t - 24, 0], [-leg_t, 32]]);
            }
        }
        // height adjustment slots in the legs
        for (s = [-1, 1]) translate([1, s * bolt_y, base_t + 21]) rotate([0, -90, 0])
            linear_extrude(leg_t + 2) slot(28, m4);
        // fixings to the focuser
        translate([0, 0, -1]) linear_extrude(base_t + 2) {
            if (len(mount_holes) > 0) for (p = mount_holes) translate(p) circle(d = m4);
            else for (y = [-15, -5, 5, 15]) translate([-base_w/2, y]) slot(42, m4);
            // slots for the printed straps
            for (s = [-1, 1], x = [-18, -base_w + 6]) translate([x, s * 27.5]) square([4, 12.5], center = true);
        }
    }
}

// ============================================================================
// Assembly placement (shared with check_fit.py via part="asm_...")
// ============================================================================
gx = 7;                                  // inner face of the large gear
module yz(x) translate([x, 0, 0]) rotate([90, 0, 90]) children();
module a_bracket() translate([0, 0, -under_drop]) mirror([0, 0, 1]) bracket();
module a_plate()   translate([plate_t, 0, 0]) mirror([1, 0, 0]) yz(0) motor_plate();
module a_gear()    yz(gx) rotate(90 + 180/z_big) knob_gear();
module a_ring()    yz(16) rotate(90) clamp_ring();
module a_pinion()  translate([plate_t + 0.5 + pinion_w, 0, -cd]) mirror([1,0,0]) yz(0) rotate(90) pinion();
module a_motor()   translate([pocket, 0, -cd]) yz(0) motor_solid();
module a_knob()    yz(4) cylinder(d = knob_d, h = 22);

if (part == "fit_gauge")   fit_gauge();
if (part == "bracket")     bracket();
if (part == "motor_plate") motor_plate();
if (part == "knob_gear")   knob_gear();
if (part == "pinion")      pinion();
if (part == "ebox")        ebox();
if (part == "ebox_lid")    ebox_lid();
if (part == "clamp_ring")  clamp_ring();
if (part == "strap")       strap();
if (part == "asm_ring")    a_ring();
if (part == "asm_bracket") a_bracket();
if (part == "asm_plate")   a_plate();
if (part == "asm_gear")    a_gear();
if (part == "asm_pinion")  a_pinion();
if (part == "asm_motor")   a_motor();
if (part == "asm_knob")    a_knob();
if (part == "assembly") {
    color("#33507a") a_bracket();
    color("#5f86b8") a_plate();
    color("#c8a82c") a_gear();
    color("#e08a2c") a_pinion();
    color("#5f86b8") a_ring();
    color("silver")  a_motor();
    color("#333")    a_knob();
}
