include <../robot_settings.scad>

use <../Rear_End/dc_motor.scad>
use <gears_overlay.scad>
use <tire_apparatus.scad>
use <steering_coupler.scad>
use <spring_collar.scad>

use <../circle_oval.scad>

$fn = 50;

module full_apparatus(
      show_motor = false,
      show_turn_arm = false,
      show_coupler = false,
      show_coupler_bar = false,
      show_left_apparatus = false,
      show_right_apparatus = false,
      show_crossbar = true,
      show_stabilizer = false
 )
{
      if (show_motor) {
          translate([0, -163, 20]) {
            translate([0, 0, 10])
            rotate([0, 0, 90])
            dc_motor(motor_height = dc_motor_z);
        }
      }
      
      turn_assembly_y = -70;
      turn_assembly_z = 5;
      
      if (show_turn_arm) {
        // coupler connector
        difference() {
            translate([0, turn_assembly_y, -turn_assembly_z + 36])
            rotate([-90, 0, 0])
            cylinder(h = 20, d = ball_bearing_inner_diameter);
            
            // pilot hole
            translate([2, turn_assembly_y +8.8, -turn_assembly_z + 36])
            rotate([0, 90, 0])
              cylinder(h = 2, d = coupler_screw_d/2);
     
            // pilot hole
            translate([-4, turn_assembly_y +8.8, -turn_assembly_z + 36])
            rotate([0, 90, 0])
              cylinder(h = 2, d = coupler_screw_d/2);
         }
         
        // turn arm
       translate([-4, turn_assembly_y + 13, turn_assembly_z])
         cube([ball_bearing_inner_diameter, ball_bearing_inner_diameter, 32]);
        
        // rotation arm circle 
        difference() {
          translate([0, turn_assembly_y + 13, turn_assembly_z-4.5])
          rotate([-90, 0, 0])
          cylinder(h=8, d=ball_bearing_inner_diameter + 4);
          
          translate([0, turn_assembly_y + 12, turn_assembly_z-4.5])
          rotate([-90, 0, 0])
          cylinder(h=10, d=ball_bearing_inner_diameter + 1 );
        }
        
        // coupler
        if (show_coupler) {
          translate([0, turn_assembly_y  + .5, turn_assembly_z + 26])
          rotate([90, 0, 0])
          steering_coupler();
        }
      }
//      
      if (show_coupler_bar) {
        // coupler bar
        color("green")
        translate([0, -11, 0]){
          rotate([90, 0, 0])
          cylinder(h = 50, d = ball_bearing_inner_diameter - 0.5);
          rotate([90, 0, 0])
          cylinder(h = 3, d  = 2 * ball_bearing_inner_diameter);
          }
      }
  
    // left apparatus
    if (show_left_apparatus) {
          translate([-rail_width / 2 + 3 * ball_bearing_height, 0,0])
            rotate([180, 180, 0])
              color("yellow")
              tire_apparatus(include_ball_bearing = false, include_axle = true,  rotate = true, include_steering_coupler = false, include_motor=false, include_armature = true);

        translate([-rail_width / 2 + 3 * ball_bearing_height,  0, 37])
        spring_collar();
      }

    // right apparatus
    if (show_right_apparatus) {
        translate([rail_width / 2 - 3 *  ball_bearing_height, 0,0])
        tire_apparatus(include_ball_bearing = false, include_axle = true, rotate = false, include_steering_coupler = false, include_motor=false);

        translate([rail_width / 2 - 3 * ball_bearing_height,  0, 37])
        spring_collar();
      }
      
      l_offset = rail_width / 2;
      y_offset = -35;
      
      if (show_crossbar) {
          translate([0, 0, 13.5]) {
              difference() {
                  // top  crossbar aparatus connector
                  translate([0, y_offset, 0])
                      cube([2 * l_offset - 4 * ball_bearing_height, 10, 5], center = true);
                 
                  // top right crossbar hole cutout
                  translate([(-l_offset + 3 * ball_bearing_height) , y_offset, 0])
                    color("green")
                    cylinder  (h = 10, d = M4_diameter, center = true);
                  
                // top left crossbar hole cutout
                  translate([l_offset - 3 * ball_bearing_height, y_offset, 0])
                  color("red")
                    cylinder  (h = 10, d = M4_diameter, center = true);                
             }
           }         

         translate([0, 0, -13.5]) {
             difference() {
                   // lower  crossbar aparatus connector
                  translate([0, y_offset, 0])
                      cube([2 * l_offset - 4 * ball_bearing_height, 10, 5], center=true);
                            
                // top right crossbar hole cutout
                translate([-l_offset + 3 *  ball_bearing_height, y_offset, -2])
                    color("brown")
                    cylinder  (h = 10, d = M4_diameter, center = true);
                  
                // top left crossbar hole cutout
                  translate([l_offset - 3 * ball_bearing_height, y_offset, -2])
                    color("orange")
                    cylinder  (h = 10, d = M4_diameter, center = true);       
              }
            }
         
           // bar connector
            difference() {
              translate([-10, y_offset - 5, -15])
                cube([20, 10, 30]);

//              translate([0, y_offset + 10, 0])
//                  rotate([90, 0, 0])
//                            cylinder(h = 20, d = 8);
              translate([0, y_offset - 6, 0])
              rotate([-90, 0, 0])
              circle_oval(bottom_w = 7, bottom_d = 7, top_w = 16, top_d = 12, h=12, wall = 8);
              }
              

              
              if (show_stabilizer) {
              // anti-sway bar
              difference() {
              translate([- rail_width / 2 + 2 * ball_bearing_height, -5, -2 * ball_bearing_height - 10]) 
                  cube([2 * rail_width / 2 - 4 * ball_bearing_height, 10, 5]);
                  
                  // top right crossbar hole cutout
                  translate([-rail_width / 2 + 3 *  ball_bearing_height, 0, -2 * ball_bearing_height - 7])
                    cylinder  (h = 10, d = M4_diameter, center = true);
                  
                  // top left crossbar hole cutout
                  translate([rail_width / 2 - 4 * ball_bearing_height + 7, 0, -2 * ball_bearing_height - 7])
                    cylinder  (h = 10, d = M4_diameter, center = true); 
              }
              }
       }
}

full_apparatus();