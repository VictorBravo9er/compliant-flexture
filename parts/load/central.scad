use <notch.scad>;
$fn = 20;

module flex_load_block(length=2, width=6, height = 1, notch_length=0, notch_radius=0, center = false){
    let(x_off = center ? -length/2 : 0, y_off = center ? -width/2 : 0, z_off = center ? -height/2 : 0) {
        difference(){
            cube([length, width, height], center=center);
            translate([x_off, y_off, z_off])
            notch_group(length, width, height, notch_length, notch_radius=notch_radius, notch_spiral=0, hollow=false);
        }
    }
}
