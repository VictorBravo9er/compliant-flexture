use <lib/shear.scad>;

module flex_arm(length, width, height = 0.1, drop_zx=0, reverse_shear=false, center = false){
    shear(drop_zx, length, reverse_shear)
    linear_extrude(height,center=center)
    square([length, width],center=center);
}
