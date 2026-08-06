include <params.scad>


function chime_length(freq, radius, temperature = 20) =
    ((331.3 + 0.606 * temperature) / (4 * freq)) * 1000
    - 0.6 * radius;


module chime(freq = 440){

  height = chime_length(freq, chime_inner_r) - whistle_height/2 + 3;
  outer_r = chime_inner_r + wall_thickness;
  
  union(){
    translate([0,0,base_thickness/2]){
      cylinder(h= base_thickness,r = outer_r, center = true);
    }
    translate([0,0,height/2 + base_thickness]){
      difference(){
        cylinder(h = height,r=outer_r, center = true);
        cylinder(h = height,r=chime_inner_r, center = true);
            
      }
    }
  }
}


for (i = [0:len(chime_freqs)-1]){
  translate([3*i*(chime_inner_r + wall_thickness),50,0]){
    chime(chime_freqs[i]);
  }
}

