$fn = 200;

/* [main] */  
num_chimes = 3;
chime_freqs = [440,512];

/* [chime] */  
chime_inner_r = 6.5;
wall_thickness = 1.5;
clearance = 1.5;
slide_tolerance = 0.2;
base_thickness = 2;

/* [chime base] */  
cone_height = 25;
cone_slope = 6/26;
top_thickness = 5;

slide_adjust_height = 10;

/* [whistle base] */ 
base_total_height = 15;
air_passage_slope_fraction = 0.45;

/* [mouthpiece] */
mouthpiece_inner_radius = 5;
mouthpiece_length = 10;

pattern_chimes = num_chimes;
chime_outer_r = chime_inner_r + wall_thickness;


if(num_chimes < 3){
  pattern_chimes = 3;
}

pattern_radius = ((chime_outer_r + clearance)/(sin(180/pattern_chimes)));
top_radius = pattern_radius + chime_outer_r + 2*clearance;
base_radius = top_radius - clearance - cone_slope*cone_height;


module at_each_chime(){
  for(i = [0:num_chimes-1]){
    angle = i*360/num_chimes;
    translate([pattern_radius*cos(angle),pattern_radius*sin(angle),0]){
      rotate([0,0,angle]){
        children();
      }
    }
    
  }
}

module base_plate(){
  //key
  translate([-base_radius,0,-1]){
    cube([4,4,base_thickness], center = true);
  }
  //base
  translate([0,0,-1]){
    cylinder(h=base_thickness,r=base_radius,center=true);
  }
}