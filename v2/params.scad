$fn = 200;

/* [main] */  
//num_chimes = 3;
chime_freqs = [440,512];

/* [chime] */  
chime_inner_r = 6.5;
wall_thickness = 3;
chime_wall_thickness = 1.5;



/* [whistle] */
collar_overlap_height = 2;
collar_height = 10;




/* [mouthpiece] */
mouthpiece_inner_radius = 5;
mouthpiece_length = 10;

/* [holder] */
base_thickness = 2;

//pattern_chimes = num_chimes;
//chime_outer_r = chime_inner_r + wall_thickness;


//if(num_chimes < 3){
//  pattern_chimes = 3;
//}
//
//pattern_radius = ((chime_outer_r + clearance)/(sin(180/pattern_chimes)));
//top_radius = pattern_radius + chime_outer_r + 2*clearance;
//base_radius = top_radius - clearance - cone_slope*cone_height;


//module at_each_chime(){
//  for(i = [0:num_chimes-1]){
//    angle = i*360/num_chimes;
//    translate([pattern_radius*cos(angle),pattern_radius*sin(angle),0]){
//      rotate([0,0,angle]){
//        children();
//      }
//    }
//    
//  }
//}
