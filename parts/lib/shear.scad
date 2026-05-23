// Generalized Shear Module
// Parameters represent the axis to shear, and the axis it depends on.
// Example: xy shears the X axis relative to the Y axis.

module shear(delta_z, length_x, reverse = false) {
    zx_i = atan2(delta_z,length_x);
    zx = reverse ? -zx_i : zx_i;
    
    // Apply Z-translation if reverse is true to correct the pivot
    z_shift = reverse ? delta_z : 0;
    
    translate([0, 0, z_shift])
    multmatrix([
        [1,       0,       0,       0],
        [0,       1,       0,       0],
        [tan(zx), 0,       1,       0],
        [0,       0,       0,       1]
    ]) children();
}
// Implementation Example: Standard Shear
translate([0, 20, 0])
shear(9, 20) {
    cube([20, 10, 1]);
}

// Implementation Example: Reversed Shear
translate([0,0,-9])
shear(9, 20, reverse=true) {
    cube([20, 10, 1]);
}