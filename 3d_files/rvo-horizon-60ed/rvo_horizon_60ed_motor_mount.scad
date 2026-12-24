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
$fn  = 72;

// -- MEASURE THESE ON YOUR TELESCOPE -----------------------------------------
knob_d     = 27.6;   // outside diameter the gear grips (recorded July 2026)
knob_clear = 0.3;    // added to knob_d for the bore
under_drop = 18;     // knob centre down to focuser underside. 11-25 fits as is;
                     // only affects the assembly view
// Optional exact fixing holes, as [x, y] from the bracket's outer edge and
// centreline, e.g. [[-20,-10],[-20,10]]. Empty = universal slots.
mount_holes = [];

// -- 28BYJ-48 (typical drawing values; clones vary slightly) ------------------
motor_d       = 28.2;
motor_len     = 19.2;
shaft_offset  = 8;     // shaft is NOT central: 8 mm off the body centre
tab_pitch     = 35;
tab_w         = 7;
tab_span      = 42;
shaft_d       = 5.0;
shaft_flats   = 3.0;   // two flats, 3 mm across
shaft_len     = 10;    // from mounting face
shaft_fit     = 0.15;  // bore clearance, total

// -- Gears: 20 deg involute spur, 4:1 ----------------------------------------
gear_m   = 1.25;
z_big    = 48;
z_small  = 12;
shift    = 0.25;       // profile shift: + pinion, - gear (avoids undercut)
backlash = 0.12;       // tooth thinning per gear, mm
gear_w   = 7;
pinion_w = 10;
cd       = gear_m * (z_big + z_small) / 2;   // 37.5

// -- Bracket and plate ---------------------------------------------------------
base_t = 6;   base_w = 62;   base_l = 80;
leg_t  = 6;   leg_h  = 41;   leg_in = 23.5;  // legs run from |Y|=23.5 to 40
plate_t = 5;  pocket = 1.5;  bolt_y = 30;
bolt_z = [-38, -52];
m4 = 4.5;

// -- Electronics box -----------------------------------------------------------
wall = 2.4;
box_x = 72;  box_y = 67;  box_z = 30;         // internal
nano = [45, 18];  uln = [35, 32];  brd_clear = 0.6;  ledge = 5;

// ============================================================================
// Involute gear
// ============================================================================
function inv(a)  = tan(a) * 180 / PI - a;                       // degrees
function pol(r,a) = [r * cos(a), r * sin(a)];
module gear2d(z, x) {
    pa = 20;
    rp = gear_m * z / 2;  rb = rp * cos(pa);
    ra = rp + gear_m * (1 + x);
    rf = rp - gear_m * (1.25 - x);
    // half tooth angle at the pitch circle
    hp = (PI * gear_m / 2 + 2 * x * gear_m * tan(pa) - backlash) / (2 * rp) * 180 / PI;
    hb = hp + inv(pa);                       // half angle at the base circle
    r0 = max(rb, rf);  n = 10;
    flank = [for (i = [0:n]) let (r = r0 + (ra - r0) * i / n) [r, hb - inv(acos(min(1, rb / r)))]];
    circle(r = rf, $fn = 180);
    for (k = [0:z-1]) rotate(k * 360 / z)
        polygon(concat([pol(rf - 0.3, -flank[0][1])],
                       [for (p = flank) pol(p[0], -p[1])],
                       [for (i = [n:-1:0]) pol(flank[i][0], flank[i][1])],
                       [pol(rf - 0.3, flank[0][1])]));
}
module double_d(c = shaft_fit) {
    intersection() { circle(d = shaft_d + c); square([shaft_d + 2, shaft_flats + c], center = true); }
}
module slot(len, d) { hull() for (s = [-1, 1]) translate([s * len / 2, 0]) circle(d = d); }

// ============================================================================
// Parts, each in print orientation (flat face at Z=0, no supports)
// ============================================================================

// Print FIRST: a 3 mm ring for the knob, with a motor-shaft hole in the tab.
module fit_gauge() linear_extrude(3) difference() {
    union() { circle(d = knob_d + 8); translate([0, -6]) square([32, 12]); }
    circle(d = knob_d + knob_clear);
    translate([24.5, 0]) double_d();
}

// Slides over the coarse knob. The fingers are squeezed by clamp_ring.
hub_od = knob_d + knob_clear + 6;  hub_h = 11;
module knob_gear() difference() {
    union() {
        linear_extrude(gear_w, convexity = 8) gear2d(z_big, -shift);
        cylinder(d = hub_od, h = gear_w + hub_h);
        translate([0, 0, gear_w + hub_h - 1]) cylinder(d1 = hub_od, d2 = hub_od + 0.8, h = 1);
    }
    translate([0, 0, -1]) cylinder(d = knob_d + knob_clear, h = 40);
    translate([0, 0, -0.01]) cylinder(d1 = knob_d + knob_clear + 1, d2 = knob_d + knob_clear, h = 0.6);
    for (a = [0:60:359]) rotate(a) translate([0, -0.8, gear_w + 0.6]) cube([40, 1.6, 40]);
}

// Split ring round the gear's fingers, closed with one M3x16 and nut.
module clamp_ring() difference() {
    linear_extrude(8) difference() {
        union() { circle(d = hub_od + 8.6); translate([0, -6.5]) square([hub_od/2 + 12, 13]); }
        circle(d = hub_od + 0.6);
        translate([0, -1.5]) square([40, 3]);
    }
    translate([hub_od/2 + 8, 10, 4]) rotate([90, 0, 0]) cylinder(d = 3.4, h = 20);
}

// Flexible strap half. The T end stops in the slot; two halves overlap and
// are joined with two M3 screws and nuts. 2 pairs bracket, 1 pair box.
strap_len = 150;
module strap() linear_extrude(1.2) difference() {
    union() {
        translate([0, -5.5]) square([strap_len, 11]);
        translate([0, -8]) square([6, 16]);
    }
    for (x = [30:6:strap_len - 5]) translate([x, 0]) circle(d = 3.4, $fn = 24);
}

// Bore opens on the motor side; blind end stops the pinion sliding inwards.
// Printed bore-up.
module pinion() difference() {
    linear_extrude(pinion_w, convexity = 8) gear2d(z_small, shift);
    translate([0, 0, pinion_w - 6.4]) linear_extrude(10) double_d();
    translate([0, 0, pinion_w - 0.4]) linear_extrude(0.5) offset(0.25) double_d();
}

// Carries the motor. Drawn in the YZ plane, outer face down on the bed.
module motor_plate() {
    zc = -cd - shaft_offset;                       // motor body centre
    difference() {
        linear_extrude(plate_t) difference() {
            translate([-39, -64]) offset(4) offset(-4) square([78, 35]);
            translate([0, -cd]) circle(d = 10.4);  // motor boss
            for (s = [-1, 1]) {
                translate([s * tab_pitch / 2, zc]) circle(d = 4.4);
                for (z = bolt_z) translate([s * bolt_y, z]) circle(d = m4);
            }
        }
        // locating pocket on the motor side
        translate([0, 0, plate_t - pocket]) linear_extrude(5) {
            translate([0, zc]) circle(d = motor_d + 0.6);
            translate([0, zc]) square([tab_span + 1, tab_w + 1], center = true);
            translate([-9, -70]) square([18, 70 + zc]);         // cable block
        }
    }
}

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

module corner_posts(b) {   // open corner cradle with a ledge under each corner
    c = b + [brd_clear, brd_clear];
    for (sx = [0, 1], sy = [0, 1]) translate([sx * c[0], sy * c[1], 0]) mirror([sx, 0, 0]) mirror([0, sy, 0]) {
        cube([3, 3, ledge]);
        translate([-1.6, -1.6, 0]) cube([1.6, 5.6, ledge + 3]);
        translate([-1.6, -1.6, 0]) cube([4.6, 1.6, ledge + 3]);
    }
}
bx = box_x + 2*wall;  by = box_y + 2*wall;
boss = [for (x = [wall + 3, bx - wall - 3], y = [wall + 3, by - wall - 3]) [x, y]];
nano_y = wall + 8;
module ebox() difference() {
    union() {
        difference() {
            cube([bx, by, box_z + wall]);
            translate([wall, wall, wall]) cube([box_x, box_y, box_z + 1]);
        }
        for (p = boss) translate([p[0], p[1], 0]) cylinder(d = 7.4, h = box_z + wall);
        // fill the corner behind each boss
        for (x = [0.5, bx - 5.5], y = [0.5, by - 5.5]) translate([x, y, 0]) cube([5, 5, box_z + wall]);
        translate([wall + 0.8, nano_y, wall - 0.01]) corner_posts(nano);
        translate([wall + 28, nano_y + 22, wall - 0.01]) corner_posts(uln);
        // strap ears
        for (x = [-9, bx - 1]) translate([x, by/2 - 12, 0]) cube([10, 24, 4]);
    }
    for (p = boss) translate([p[0], p[1], wall + box_z - 12]) cylinder(d = 2.7, h = 20);   // M3 self-tap
    // USB-C plug, sized for the Nano fitted either way up
    translate([-1, nano_y + nano[1]/2 + brd_clear/2 - 6.5, wall + 0.2]) cube([wall + 2, 13, 11.5]);
    // motor lead drops in from the top
    translate([bx - wall - 1, by/2 - 4, wall + box_z - 9]) cube([wall + 2, 8, 20]);
    for (i = [0:5]) translate([18 + i * 8, by - wall - 1, 12]) cube([3, wall + 2, 12]);     // vents
    for (x = [-6, bx + 2.5]) translate([x, by/2 - 6.25, -1]) cube([3.5, 12.5, 8]);
}
module ebox_lid() difference() {
    union() {
        cube([bx, by, wall]);
        difference() {     // locating rim
            translate([wall + 0.3, wall + 0.3, 0]) cube([box_x - 0.6, box_y - 0.6, wall + 2]);
            translate([wall + 2, wall + 2, wall]) cube([box_x - 4, box_y - 4, 5]);
            for (p = boss) translate([p[0], p[1], wall]) cylinder(d = 8.4, h = 5);
        }
    }
    for (p = boss) translate([p[0], p[1], -1]) cylinder(d = 3.4, h = 9);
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
module a_motor()   translate([pocket, 0, -cd]) {
    translate([0, 0, -shaft_offset]) rotate([0, -90, 0]) cylinder(d = motor_d, h = motor_len);
    translate([-0.8, -tab_span/2, -shaft_offset - tab_w/2]) cube([0.8, tab_span, tab_w]);
    translate([-17, -7.5, -shaft_offset - 17.5]) cube([17, 15, 10]);
    yz(0) cylinder(d = 9, h = 1.5);
    yz(0) cylinder(d = shaft_d, h = shaft_len - 6);
    yz(0) linear_extrude(shaft_len) rotate(90) double_d(0);
}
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
