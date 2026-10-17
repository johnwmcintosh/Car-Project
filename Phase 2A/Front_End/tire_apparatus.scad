include <../robot_settings.scad>

use <steering_coupler.scad>
use <axle_for_custom_hub.scad>
use <tire_rim.scad>

use <physical_ball_bearing.scad>
use <../Rear_End/dc_motor.scad>
use <../Rear_End/rear_apparatus_leaf.scad>

$fn = 50;

module tire_apparatus(
    axle_length = 41.5,
    armature_holder_width = 28,
    pull_bar_length = 25,
    rotate = false,
    motor_x_offset = 0,
    motor_z_offset = 0,

    include_ball_bearing = false,
    include_armature = true,
    include_steering_coupler = false,
    include_apparatus = true,
    include_motor = false,
    include_axle = false,
    include_rim = false
) 
{  

      translate([-ball_bearing_height, 0, 0])
      {
          if (include_axle) {
                color("blue")
                translate([axle_length + 10.9, 0, 0])
                  axle(axle_length = axle_length, rotate = true, rear_axle = false);
           }

          if (include_steering_coupler) {
              translate([-12.8, 0, 0])
              rotate([0, 90, 0])
                steering_coupler();
           }
            
          if (include_motor) {
                translate([-93.5 + motor_x_offset, 0, motor_z_offset])
                //color(rotate?"green": "red")
                dc_motor();
            }
        }
   
        
        if (include_ball_bearing) {          
          // ball bearing for tire
          
          translate([ball_bearing_height + 3.6, 0, 0])
          rotate([0, 90, 0])
          physical_ball_bearing();

        }

    if (include_apparatus) {
          if (include_armature) {
              translate([0, -8, 0])
              {
                // armature location
                 armature_edge = rotate ? armature_holder_width - 2.9 : armature_holder_width +  19.1 / 2;
                 
                 if (rotate == false) {
                     // armature
                     difference() {
                        // arm
                        translate([-ball_bearing_height,  -armature_edge,  -armature_holder_height / 2])
                        cube([2 * ball_bearing_height , armature_holder_width, armature_holder_height]);
                        // pilot hole
                         translate([0,  -27, -15])
              cylinder(30, d = 3);
                      }
                  }
                  else
                  {
                       // armature
                       difference() {
                           // arm
                          translate([-ball_bearing_height,  armature_edge,  -armature_holder_height / 2])
                          cube([2 * ball_bearing_height , armature_holder_width, armature_holder_height]);
                          // pilot hole
                           translate([0,  43, -15])
                cylinder(30, d = 3);
                        }
                  }
              }
              
              // pole
              difference() {
                translate([0,  0, 20])
                cylinder(40, d = ball_bearing_inner_diameter - .4);
              
                // peg cutout
                translate([0, 0, 55])    
                rotate([90,0,90])
                  cylinder(h = ball_bearing_outer_diameter + 2, d = apparatus_locking_peg_d, center = true);
              }
        }
     
          
          // ball bearing housing wheel
          translate([-7, 0, 0]) {
           difference() {
           
              translate([0, 0, 0])
              rotate([0, 90, 0])
              cylinder(h = 2 * ball_bearing_height, d = 2 * ball_bearing_outer_diameter);
             
              translate([-1.5, 0, 0])
              rotate([0, 90, 0])
              cylinder(h = 3 * ball_bearing_height, d = ball_bearing_outer_diameter + .19);  

              translate([-.1, 0, 0])
              rotate([0, 90, 0])
              cylinder(h = 3.1, d = ball_bearing_outer_diameter + 2);
              
              if (include_armature == false) {
                  // make the leaf cutout a little bigger than the leaf so there is a good combination of strength, steadyness, and removeability
                   w_o = rotate ? -4.8 : 9.2;
                  rotate(rotate ? 180 : 0)
                  translate([w_o, 0, 0])
                  rear_apparatus_leaf(width_offset = 5, thickness_offset = .3);
              }
              else {
                // flat bottom
                translate([-3, -14,  -ball_bearing_outer_diameter])
                cube([2 * ball_bearing_height + 4, 4 * ball_bearing_height, 5]);
                
                // pilot hole
                translate([7, 0,  -ball_bearing_outer_diameter])
                cylinder  (h = 20, d = 3, center = true);                
            }

          }
        }
          
            // add a little ring inside for the ball bearing and axle cap so it snuggly fits on wheel side
            translate([-4, 0, 0])
            rotate([0, 90, 0])
            {
              difference() {
                cylinder(h = ball_bearing_height - 3, d = ball_bearing_outer_diameter + .2);
                translate([0, 0 , -1])
                cylinder(h = ball_bearing_height + 2, d = 2 * ball_bearing_inner_diameter);
              }
           }
         }
       
   
        if (include_rim)
        {
        translate([23.5, 0, 0])
        rotate([0, 90, 180])
            tirerim();
        }
 }  
tire_apparatus();
