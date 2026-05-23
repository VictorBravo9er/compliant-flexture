use <parts/base_frame.scad>;
use <parts/friction_pad.scad>;
use <parts/flex.scad>;

module compliant(length = 16, width = 10, height = 1, gutter_length=12.5, gutter_pos=1,  gutter_gap = 1, pillar_length = 01, pillar_height = 0.6, max_flex=0.6){
    let(
        friction_pad_width = width - 2*(gutter_gap + gutter_pos),
        friction_pad_length = length/4,
        friction_pad_height = height/5,
        friction_pad_z_pos = -max_flex,
        flex_arm_thickness = height/20
    )
    union(){
        base_frame(length, width, height, gutter_length, gutter_pos, pillar_length, pillar_height);
        translate([(length-friction_pad_length)/2,(width-friction_pad_width)/2,friction_pad_z_pos])
        friction_load(friction_pad_length, friction_pad_width, height, friction_pad_height, ceil(length/2), friction_pad_length/10, friction_pad_height*2, friction_pad_height, notch_spiral=2);
        let(
            x_pos = [(length-gutter_length)/2, (length+friction_pad_length)/2],
            shear = [false, true],
            z_pos = [height-flex_arm_thickness, 0]
        ){
            for(i=[0 : len(x_pos)-1], z = z_pos){
                let(x = x_pos[i], s = shear[i]){
                    translate([x,(width-friction_pad_width)/2,z])
                    flex_arm((gutter_length-friction_pad_length)/2, friction_pad_width, flex_arm_thickness, drop_zx=friction_pad_z_pos, reverse_shear=s);
          
                }
            }
        }        
    }
}
;
cam_angle = $t * 360;
max_flex=0.6 * sin($t*2000);
rotate([100*sin($t*360),cam_angle/3,cam_angle])
compliant(max_flex = max_flex);
