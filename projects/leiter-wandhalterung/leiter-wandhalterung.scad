$fn = 500;


bottom_width = 150;
bottom_tube_diameter=26;
bottom_thickness = 5;
bottom_profile_width = 40;
bottom_profile_height = 30;

top_width=20;

top_part();

module top_part() {
    difference() {
        linear_extrude(top_width) top_profile();
        screw_hole([-23,0,top_width/2]);
    }
}

module bottom_part() {
    difference() {
        linear_extrude(bottom_width) bottom_profile();
        screw_hole([-19,10,(bottom_width/2)+50]);
        screw_hole([-19,10,(bottom_width/2)-50]);
    }
}

module screw_hole(translation=[0,0,0]) {
    screw_hole_diameter=5;
    screw_hole_length=30;
    screw_head_diameter=10;
    mount_diameter=10;
    mount_length=10;
    translate(translation) {
        rotate([0,90,00]) {
            cylinder(d1=screw_hole_diameter, d2=screw_head_diameter, h=screw_head_diameter/2);
            translate([0, 0, -screw_hole_length]) cylinder(h=screw_hole_length, d=screw_hole_diameter);
            translate([0,0,screw_head_diameter/2]) cylinder(h=mount_length, d=mount_diameter);
        }
    }
}

module top_profile() {
    tube_dia = 35;
    union() {
        translate([20,0]) circle(d=5);
        difference() {
            hull() {
                translate([-13,0]) square(size=[20,44], center=true);
                circle(d=tube_dia+2*bottom_thickness);
            }
            circle(d=tube_dia);
            translate([7.5,15]) square(size=[50,30], center=true);
        }
    }
}

module bottom_profile() {
    union() {
        translate([15.5,0]) circle(d=5);
        difference() {
            hull() {
                translate([-10,0]) square(size=[20,36], center=true);
                circle(d=bottom_tube_diameter+2*bottom_thickness);
            }
            circle(d=bottom_tube_diameter);
            translate([5,10]) square(size=[36,20], center=true);
        }
    }
}