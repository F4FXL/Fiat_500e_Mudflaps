/*
Fiat 500e (332) - Front mudflaps, V6.7

Designed for the factory wheel-arch mounting screws; no new holes in the car.
Includes left and right mudflaps, a fit-check template and individual cone tests.

Notes:
- Both mounting-hole positions were validated with a printed template.
- The holes have no built-in support pins; configure supports in your slicer.
- All dimensions are in millimetres.
- Check wheel clearance, screw engagement and ground clearance before use.

OpenSCAD: select the part and side in the Customizer, render (F6), then export STL.
*/

/* [Part selection] */
part = "mudflap"; // [mudflap,template,test_a,test_b]
side = "R";       // [L,R]

/* [Cone B - outer dimensions (mm)] */
// Cone depth, measured from the mudflap surface towards mounting screw B.
cone_b_depth = 10; // [5:0.5:30]
// Outer diameter at the mudflap surface.
cone_b_base_diameter = 32; // [18:0.5:45]
// Outer diameter at the screw end.
cone_b_tip_diameter = 17; // [12:0.5:35]

/* [Cone A - outer dimensions (mm)] */
// Cone A uses the same default diameters as B, but is only 4 mm deep.
cone_a_depth = 4; // [3:0.5:20]
cone_a_base_diameter = 32; // [18:0.5:45]
cone_a_tip_diameter = 17; // [12:0.5:35]

/* [Template] */
// Additional material surrounding the full base of each mounting cone.
// Example: a 32 mm base diameter with a 5 mm margin makes a 42 mm pad.
template_margin = 0; // [0:1:15]

/* [Mudflap shape and size (mm)] */
// Main body height, excluding the bottom extension.
body_height = 175; // [150:1:205]
// Extra length towards the ground. Set to 30 mm for the tested shorter version.
bottom_extension = 30; // [0:1:100]
// Bottom straight-edge width before corner rounding.
// Reducing it makes the two lower bevels larger.
bottom_edge_width = 147; // [60:1:147]
// Overall design width, plate thickness and outline corner radius.
width = 162; // [120:1:200]
thickness = 4; // [2:0.5:6]
corner_radius = 20; // [0:1:30]

/* [Hidden] */
$fn = 96;

// Mounting screw positions: validated on the vehicle with a printed template.
mount_a = [113, 158];
mount_b = [38, 58];
mount_a_hole_diameter = 6.5;
mount_b_hole_diameter = 6.5;

// Hollow conical screw recesses; both share the same internal diameters.
cone_inner_opening_diameter = 23.0; // Access opening for the screwdriver.
cone_inner_bottom_diameter = 12.8;  // Screw-head recess (estimated).
cone_floor_thickness = 1.8;        // Material under the screw head.

// The screw head must bear against the annulus around the 6.5 mm hole.
// Verify adequate screw engagement before fitting the mudflap to the car.

// Keep the bottom edge centred at its original X position.
// The two bottom corners move symmetrically when its width changes.
bottom_edge_centre_x = (10 + 137) / 2;
bottom_left_x = bottom_edge_centre_x - bottom_edge_width / 2;
bottom_right_x = bottom_edge_centre_x + bottom_edge_width / 2;

module raw_body_outline() {
    // The extension is measured in real millimetres after scaling the outline.
    // The 20 mm reinforcement at A is baked into the two upper inner points.
    assert(bottom_edge_width >= 20 && bottom_edge_width <= 147,
           "Bottom edge width must be between 20 and 147 mm");
    polygon(points = [
        [bottom_left_x, -bottom_extension * 205 / body_height],
        [bottom_right_x, -bottom_extension * 205 / body_height],
        [155, 14], [155, 193], [143, 205],
        [100, 205],   // Fixed 20 mm reinforcement: 105 - 0.25 * 20
        [95, 200],    // Fixed 20 mm reinforcement: 115 - 20
        [44, 110], [21, 78], [0, 29], [0, 10]
    ]);
}

module mudflap_outline_2d() {
    offset(r = corner_radius)
        offset(delta = -corner_radius)
            scale([width / 155, body_height / 205])
                raw_body_outline();
}

module template_outline_2d() {
    hull() {
        translate(mount_a)
            circle(d = cone_a_base_diameter + 2 * template_margin);
        translate(mount_b)
            circle(d = cone_b_base_diameter + 2 * template_margin);
    }
}

module test_a_outline_2d() {
    translate(mount_a) circle(d = 42);
}

module test_b_outline_2d() {
    translate(mount_b) circle(d = 42);
}

module validate_cone(depth, base_diameter, tip_diameter, screw_hole_diameter) {
    assert(depth > cone_floor_thickness + 1,
           "Cone depth is too small");
    assert(base_diameter > cone_inner_opening_diameter + 2,
           "Cone wall is too thin at the opening");
    assert(tip_diameter > cone_inner_bottom_diameter + 2,
           "Cone wall is too thin at the tip");
    assert(cone_inner_bottom_diameter > screw_hole_diameter + 2,
           "The cone floor may not retain the screw head");
    assert(cone_floor_thickness >= 1.4 && cone_floor_thickness <= 3.0,
           "Check the cone floor thickness");
    children();
}

module cone_outer(centre, depth, base_diameter, tip_diameter) {
    // Overlap the plate by 0.25 mm to ensure a solid union.
    translate([centre[0], centre[1], thickness - 0.25])
        cylinder(h = depth + 0.25, d1 = base_diameter, d2 = tip_diameter);
}

module cone_cavity(centre, depth, screw_hole_diameter) {
    // Open conical well on the visible surface of the mudflap.
    translate([centre[0], centre[1], -0.5])
        cylinder(h = thickness + depth - cone_floor_thickness + 0.5,
                 d1 = cone_inner_opening_diameter,
                 d2 = cone_inner_bottom_diameter);
    // Factory screw passes through the thin floor of the recess.
    translate([centre[0], centre[1],
               thickness + depth - cone_floor_thickness - 0.01])
        cylinder(h = cone_floor_thickness + 0.5,
                 d = screw_hole_diameter);
}

module complete_part() {
    validate_cone(cone_a_depth, cone_a_base_diameter,
                  cone_a_tip_diameter, mount_a_hole_diameter)
    validate_cone(cone_b_depth, cone_b_base_diameter,
                  cone_b_tip_diameter, mount_b_hole_diameter)
    difference() {
        union() {
            if (part == "mudflap")
                linear_extrude(height = thickness) mudflap_outline_2d();
            if (part == "template")
                linear_extrude(height = thickness) template_outline_2d();
            if (part == "test_b")
                linear_extrude(height = thickness) test_b_outline_2d();
            if (part == "test_a")
                linear_extrude(height = thickness) test_a_outline_2d();

            // Avoid adding an isolated cone to either single-cone test.
            if (part != "test_b")
                cone_outer(mount_a, cone_a_depth,
                           cone_a_base_diameter, cone_a_tip_diameter);
            if (part != "test_a")
                cone_outer(mount_b, cone_b_depth,
                           cone_b_base_diameter, cone_b_tip_diameter);
        }
        if (part != "test_b")
            cone_cavity(mount_a, cone_a_depth, mount_a_hole_diameter);
        if (part != "test_a")
            cone_cavity(mount_b, cone_b_depth, mount_b_hole_diameter);
    }
}

module orient_part() {
    // R corresponds to the original D side; L is the mirrored original G.
    if (side == "R") children();
    else translate([width, 0, 0]) mirror([1, 0, 0]) children();
}

orient_part() complete_part();
