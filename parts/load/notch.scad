module notch(radius = 1, length = 1, spiral = 1, center= false, hollow = true) {
    let($fa = 15, $fs = 0.5){
        linear_extrude(length, center=center, twist=360*spiral*length, slices=50*length){
            difference(){
                union(){
                    circle(radius);
                    if(spiral>0){
                        translate([0.90*radius,0,0])
                        scale([1,2,1])
                        circle(radius/8);
                    }
                }
                if(hollow)
                circle(radius*0.85);
            }
        }
    }
}
function get_notch_positions(distance, slack, long=true) = (
    long ? [slack, distance/2, distance-slack] : [slack, distance-slack]
);
module notch_group(length, width, height, notch_length, notch_radius, notch_spiral=0, hollow=true){
    let(
        x_long = length>width,
        slack = 3* notch_radius,
        notch_x_pos = get_notch_positions(length, slack, x_long),
        notch_y_pos = get_notch_positions(width, slack, !x_long)
    ){
        for(x=notch_x_pos, y=notch_y_pos){
            translate([x,y,0])
            notch(radius = notch_radius, length = notch_length, spiral = notch_spiral, hollow=hollow);
        }
    }
}
