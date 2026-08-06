include <params.scad>

module chime_base(){




  


  translate([0,0,base_thickness]){
    difference(){
      union(){
        base_plate();
        
        //cone
        translate([0,0,cone_height/2]){
          cylinder(h = cone_height, r1 = base_radius, r2 = top_radius,center = true);
        }
        //top
        translate([0,0,cone_height + top_thickness/2]){
          cylinder(h = top_thickness, r= top_radius,center=true);
        }
      }
      at_each_chime(){
        //inner diameter hole
        translate([0,0,(cone_height+top_thickness)/2]){
          cylinder(h = cone_height+top_thickness, r = chime_inner_r, center = true);
        }
        translate([0,0,cone_height + top_thickness-slide_adjust_height]  ){
          cylinder(h = slide_adjust_height,r=chime_outer_r + slide_tolerance);
        }
      }
    }
  }
}

chime_base();