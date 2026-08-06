include <params.scad>

include <params.scad>

module whistle_base() {
  difference(){
    union() {
      difference(){
      
        cylinder(h = base_total_height, r = top_radius, center = true);
        // Air inlet through the bottom.
      cylinder(h = base_total_height,r = mouthpiece_inner_radius +wall_thickness, center = true);
      
      at_each_chime(){
        chime_air_passage();
      }
        
      }
      
      
      cylinder(h = base_total_height, r1 = mouthpiece_inner_radius/2, r2 = mouthpiece_inner_radius +2*wall_thickness, center = true);
      
    }
    
    
    
    // Recess for the mating chime-base plate.
    translate([0, 0, base_total_height / 2]){
      base_plate();
    }
  }
}


module chime_air_passage() {
    passage_height = base_total_height - base_thickness;
    slope_height = air_passage_slope_fraction * passage_height;
    tube_height = passage_height - slope_height;
    
    passage_start = pattern_radius - chime_inner_r/2;
    
    translate([-pattern_radius,0,base_thickness/2]){
    
      union(){
        intersection(){
          
          translate([pattern_radius,0,-tube_height/2]){
            difference(){
              union(){
                translate([-pattern_radius,0,0]){
                  cylinder(h = slope_height, r1 = mouthpiece_inner_radius +wall_thickness, r2 = pattern_radius + chime_inner_r, center = true);
                }
                translate([0,0,(passage_height)/2]){
                  cylinder(h = tube_height, r = chime_inner_r + wall_thickness/2, center = true);
                }
             }
             translate([0,0, slope_height/2 +tube_height]){
                  cylinder(h = base_thickness, r = chime_inner_r, center = true);
             }
             
           }
         }
         
         linear_extrude(height = base_total_height, center = true){
          polygon([
                  [passage_start,0],
                  [top_radius,-chime_inner_r*12/8],
                  [top_radius,chime_inner_r*12/8],
                  [passage_start,0]
                  ]);
         }
       }
       translate([(passage_start + 2)/2,0,0]){
        cube([passage_start + 2,2,passage_height], center = true);
       }
     }
   }
}


//chime_air_passage();

intersection(){
  whistle_base();
//  translate([0,top_radius/2,0]){
//    cube([top_radius *2, top_radius, base_total_height],center = true);
//  }
}