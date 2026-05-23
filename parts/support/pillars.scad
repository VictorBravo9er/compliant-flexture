module pillar(length = 2, width = 2, height = 1, thickness = 0.2, center= false) {
    let($fa = 10, $fs = 0.1){
        linear_extrude(height, center=center){
            difference(){
                square([length, width], center=true);
                let(gap_length=length-2*thickness, gap_width=width-2*thickness)
                if(min(gap_length, gap_width)>0)
                    square([gap_length, gap_width],center=true);
            }
        }
    }
}
function get_pillar_positions(distance, slack) = (
    [slack, distance-slack]
);
module pillar_group(length, width, pillar_length, pillar_height){
    let(
        slack = pillar_length/2,
        notch_x_pos = get_pillar_positions(length, slack),
        notch_y_pos = get_pillar_positions(width, slack)
    ){
        for(x=notch_x_pos, y=notch_y_pos){
            translate([x,y,-pillar_height])
            pillar(length = pillar_length, width = pillar_length, height = pillar_height, thickness = min(pillar_height, pillar_length)/2);
        }
    }
}

pillar(length=4);