use <notch.scad>;
$fn = 20;

module flex_load_block(length=2, width=6, height = 1, notch_length=0, center = false){
    difference(){
        cube([length, width, height],center=center);
        notch_group(length, width, height, notch_length, notch_radius=0, notch_spiral=0, hollow=false);
    }
}

flex_load_block(center = false, notch_radius=0.2, notch_length=0.8);