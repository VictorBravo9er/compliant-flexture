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
        dig_h=height/4,
        x_long = length>width,
        slack = 3* notch_radius,
        notch_x_pos = get_notch_positions(length, slack, x_long),
        notch_y_pos = get_notch_positions(width, slack, !x_long)
    ){
        echo("caller!!!!", length, width, height, notch_length, notch_radius, notch_spiral);

        echo(notch_x_pos, notch_y_pos);
        translate([0,0,-dig_h])
        for(x=notch_x_pos, y=notch_y_pos){
            translate([x,y,0])
            notch(radius = notch_radius, length = notch_length+dig_h, spiral = notch_spiral, hollow=hollow);
        }
    }
}

notch(length=1, radius=2, spiral=2);