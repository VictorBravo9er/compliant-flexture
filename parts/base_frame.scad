use <support/pillars.scad>;

module base_frame(length = 16, width = 10, height = 1, gutter_length, gutter_pos=1, pillar_length = 01, pillar_height = 0.6, center = true) {
    let(gutter_length = gutter_length ? gutter_length : length * 0.8, gutter_pos = gutter_pos ? gutter_pos: width * 0.1){
        assert((gutter_length < length * 0.9)&&(gutter_length > length * 0.75), str("Gutter length must be < ", 0.9 * length, " and < ", 0.75*length));
        assert(gutter_pos < width * 0.2, "Gutter position must be < 20% from edge");
        difference(){
            cube([length, width, height]);
            translate([(length-gutter_length)/2, gutter_pos, -1])
            cube([gutter_length, width-2*gutter_pos, height+2]);
        }
        pillar_group(length, width, pillar_length, pillar_height);
    }
}

base_frame(gutter_length = 14);