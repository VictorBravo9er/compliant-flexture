use <notch.scad>;

module flex_load_friction_base(length, width, height, step_size, steps) {
    let(step_size_sq2 = step_size/sqrt(2),step_size_2x = step_size * 2)
    union() {
        difference() {
            translate([-step_size_sq2,0,step_size_sq2-height])
            union()
                for(i = [0:steps]) {
                    translate([length/(steps)*i, 0,0])
                    rotate([0,45,0])
                    cube([step_size, width, step_size]);
                }
            
            union() {
                translate([-step_size_2x,-1,-height])
                cube([step_size_2x, width+2, step_size_2x]);
                
                translate([length,-1,-height])
                cube([step_size_2x, width+2, step_size_2x]);
                
                translate([-1,-1,0])
                cube([length+2, width+2, step_size_2x]);
           }
        }
        if(height>step_size){
            echo("greater height");
            height_adjust = height - step_size_sq2;
            translate([0,0,-height_adjust])
            cube([length, width, height_adjust]);
        }
    }
}
;

module flex_load_friction(length = 2, width = 6, height = 1, step_size = 1, steps = 10, notch_length=0.5, notch_radius=0.2, notch_spiral=2, center = false) {
    assert(height >= 0.1, "Error: 'height' must be at least 0.1mm to avoid slicing artifacts.");
    assert(min(length, width)/8 >= notch_radius, str("Geometry Error: 'notch_radius' is too large for these dimensions. It cannot exceed ", min(length, width)/8));
    let(x_correct = center ? -length/2 : 0, y_correct = center ? -width/2 : 0, z_correct = center ? height/2 : 0){
        translate([x_correct, y_correct, z_correct])
        union(){
            if(notch_length>0){
                echo("caller!!!!", length, width, height, notch_length, notch_radius, notch_spiral);
                notch_group(length, width, height, notch_length, notch_radius, notch_spiral);
            }
            flex_load_friction_base(length, width, height, step_size, steps);

        }
    }  
}

flex_load_friction(length = 2, width = 6, height = 0.5, step_size = 4, steps = 20, center = 0);