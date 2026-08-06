
intersection(){
  translate([0,0,16])
  import("/home/collin/Storage/Projects/Modelling/3d/train whistle/v3/flue.stl");
  translate([0,0,21])
    cube([32,32,42], center = true);
}   
