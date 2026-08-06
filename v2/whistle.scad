include <params.scad>
module whistle(){ 
  union(){
    translate([-132.95,-95.3,0])
      import("/home/collin/Storage/Projects/Modelling/3d/train whistle/v2/whistle body.stl");
    translate([0,0,50])
      adapter();
  }
}

module mouth(){ 
  horizontal_cut = chime_inner_r + wall_thickness;
  
  translate([0,chime_inner_r + wall_thickness,0]){ 
    rotate([90,0,0]){ 
      linear_extrude(h=2*(chime_inner_r + wall_thickness)){ 
        polygon([ 
            [0,0], 
            [horizontal_cut,0], 
            [horizontal_cut, horizontal_cut * tan(60)] 
          ]);
      } 
    } 
  }
}

module adapter(){

  difference(){
    union(){
      //adapting cone
      translate([0,0,-collar_overlap_height/2]){
        cylinder(h = collar_overlap_height, r1 = chime_inner_r + wall_thickness, r2 = chime_inner_r +  2*chime_wall_thickness, center = true);
      }
      //adapter
      translate([0,0,collar_height/2]){
        difference(){
          cylinder(h = collar_height, r = chime_inner_r + 2*chime_wall_thickness, center = true);
          cylinder(h = collar_height, r = chime_inner_r + chime_wall_thickness, center = true);
        }
      }
    }
    translate([0,0,-collar_overlap_height])
    cylinder(h = collar_height + collar_overlap_height, r = chime_inner_r);
  }
}

//adapter();
whistle();
