        $fn  = 100;

        module oval(w, d) scale([w, d]) circle(d = 1);

        module transition(w1, d1, w2, d2, h, e = 0.01) {
              hull() {
                  linear_extrude(e) oval(w1, d1);
                  translate([0, 0, h - e]) linear_extrude(e) oval(w2, d2);
              }
          }

       // outside: bottom w,d then top w,d
       module circle_oval(bottom_w = 20, bottom_d = 20, top_w = 40, top_d = 25, h = 20, wall = 2) {
          difference() {
              transition(bottom_w, bottom_d, top_w, top_d, h);   

              // inside, extended slightly so both ends open cleanly
              translate([0, 0, -0.1])
                  transition(bottom_w - 2*wall, bottom_d - 2*wall, top_w - 2*wall, top_d - 2*wall, h + 0.2);
          }
        }
        circle_oval();