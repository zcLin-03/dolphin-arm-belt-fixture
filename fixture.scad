// BT-01 | 28T and 72T manual belt fixture. Dimensions in mm.
// Recheck edge clearances after changing pin sizes or travel.
$fn = 96;
width=124; height=86; thickness=6; corner=8;
pivot_x=45; pivot_y=height/2;
big_pin=8; small_pin=5; diametral_clearance=0.2;
min_span=51; max_span=56;
mount_d=4.5; inset=10;
assert(max_span>min_span && min_span>0);
assert(pivot_x+max_span+(small_pin+diametral_clearance)/2 < width);
linear_extrude(height=thickness)
difference(){
    hull() for(i=[corner,width-corner],j=[corner,height-corner])
        translate([i,j]) circle(r=corner);
    translate([pivot_x,pivot_y]) circle(d=big_pin+diametral_clearance);
    hull() for(a=[min_span,max_span])
        translate([pivot_x+a,pivot_y]) circle(d=small_pin+diametral_clearance);
    for(i=[inset,width-inset],j=[inset,height-inset])
        translate([i,j]) circle(d=mount_d);
}
