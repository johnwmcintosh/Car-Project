include <../robot_settings.scad>
$fn =100;
use <steering_coupler.scad>
use <axle_for_custom_hub.scad>

//translate([-65.5, 0, 0])
//rotate([0, 90, 0])
//steering_coupler();
//axle();

              difference() {
              translate([- rail_width / 2 + 2 * ball_bearing_height, -5, 0]) 
                  cube([2 * rail_width / 2 - 4 * ball_bearing_height, 10, 5]);
                  
                  // top right crossbar hole cutout
                  translate([-rail_width / 2 + 3 *  ball_bearing_height, 0, 2.5])
                    cylinder  (h = 10, d = M4_diameter, center = true);
                  
                  // top left crossbar hole cutout
                  translate([rail_width / 2 - 4 * ball_bearing_height + 7, 0, 2.5])
                    cylinder  (h = 10, d = M4_diameter, center = true); 
              }