use <compliant_flexture.scad>


// modify `range` to adjust flexing (valid range: 0.0 - 0.6).
range = 0.5;

compliant(max_flex = range);
