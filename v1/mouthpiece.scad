include <params.scad>

module mouthpiece(){
  difference(){
    union(){
      cylinder(h = mouthpiece_length, r = mouthpiece_inner_radius + 2*wall_thickness, center = true);
      translate([0,0,(mouthpiece_length + base_thickness)/2]){
        cylinder(h = base_thickness, r = mouthpiece_inner_radius + wall_thickness, center = true);
      }
    }
    translate([0,0,base_thickness/2]){
      cylinder(h = mouthpiece_length + base_thickness, r = mouthpiece_inner_radius, center = true);
    }
  }
}

mouthpiece();