include <params.scad>
use <mouthpiece.scad>
use <whistle_base.scad>
use <chime_base.scad>
use <chime.scad>


intersection(){
  union(){
    translate([0,0,base_total_height/2]){
      whistle_base();
    }
    translate([0,0,base_total_height - base_thickness ]){
      chime_base();
    }
  }
//  translate([0,top_radius/2,0]){
//    cube([top_radius *2, top_radius, base_total_height + cone_height+top_thickness],center = true);
//  }
  
  translate([0,top_radius/2,0]){
    cube([top_radius *2, top_radius, 400],center = true);
  }

  
}

