use <load/central.scad>;
use <load/friction.scad>;

module friction_load(length = 2, width=6, height=1, friction_height = 0.2, friction_steps = 10, friction_step_size = 0.4, notch_length=0.5, notch_radius=0.2, notch_spiral=2, center = false){
    let($fa=90,$fs=10,x_trans = center ? -length/2 : 0, y_trans = center ? -width/2 : 0, z_trans = center ? (friction_height-height)/2 : 0, norm_notch_length = notch_length ? notch_length : height/10) {
        assert(norm_notch_length <= height/2, str("Notch length must be <= ", height/2));
        assert(friction_height > 0, "Friction height must be > 0.");
        translate([x_trans,y_trans,z_trans]){
//        union(){
            flex_load_block(length=length, width=width, height = height, notch_length=(norm_notch_length+height)/2);
            flex_load_friction(length = length, width = width, height = friction_height, step_size = friction_step_size, steps = friction_steps, notch_length = norm_notch_length, notch_radius=notch_radius, notch_spiral=notch_spiral);
//        }
        }
    }
}
