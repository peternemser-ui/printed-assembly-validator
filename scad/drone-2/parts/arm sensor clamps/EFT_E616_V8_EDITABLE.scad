// EFT E616 TOP V8
// 7 mm thick half-platform with curved gussets.

arm_w=38; arm_h=39; tf=15; sf=18; clearance=.40;
depth=20; wall=6.5; ear_w=12;
plate_across=40; plate_along=25; plate_t=7;
m3=3.5; rib_t=4.5; $fn=64;

module p2(e=0){
 w=arm_w+e; h=arm_h+e; f=tf+e; s=sf+e;
 polygon([[-f/2,h/2],[f/2,h/2],[w/2,s/2],[w/2,-s/2],
 [f/2,-h/2],[-f/2,-h/2],[-w/2,-s/2],[-w/2,s/2]]);
}
module armvoid(){
 rotate([90,0,0]) linear_extrude(height=depth+3,center=true) p2(clearance);
}
module shell(){
 difference(){
  rotate([90,0,0]) linear_extrude(height=depth,center=true) offset(r=wall) p2();
  armvoid();
 }
}
ow=arm_w+2*wall; oh=arm_h+2*wall; ex=ow/2+ear_w/2-2;

module ears(){
 for(s=[-1,1])
  translate([s*ex,0,0]) cube([ear_w,depth,15],center=true);
}

module upper(){
 intersection(){
  union(){shell();ears();}
  translate([0,0,oh/2]) cube([ow+40,depth+2,oh],center=true);
 }
}

plate_bottom=arm_h/2+wall-1.5;
plate_z=plate_bottom+plate_t/2;

// Remaining half of original 50 mm platform is Y=-25 to 0.
plate_y=-plate_along/2;

module ribnode(x,y,z,r=3){
 translate([x,y,z])
  rotate([90,0,0])
   cylinder(h=rib_t,d=2*r,center=true);
}

module curved_rib(s=1,y=0){
 pts=[
  [s*(ow/2+2),y,4,4.8],
  [s*(ow/2-1),y,10,4.5],
  [s*(ow/2-5),y,17,4.0],
  [s*(plate_across/2-1),y,plate_bottom-1.5,3.8],
  [s*13,y,plate_bottom,3.4]
 ];
 for(i=[0:len(pts)-2])
  hull(){
   ribnode(pts[i][0],pts[i][1],pts[i][2],pts[i][3]);
   ribnode(pts[i+1][0],pts[i+1][1],pts[i+1][2],pts[i+1][3]);
  }
}

module topPart(){
 difference(){
  union(){
   upper();

   // Flat 40 x 25 x 7 mm drillable half-platform
   translate([0,plate_y,plate_z])
    cube([plate_across,plate_along,plate_t],center=true);

   // Curved gussets on remaining platform side
   curved_rib(-1,-(depth/2-rib_t/2));
   curved_rib( 1,-(depth/2-rib_t/2));
  }

  // M3 clamp screw clearance holes
  for(s=[-1,1])
   translate([s*ex,0,0])
    cylinder(h=70,d=m3,center=true);
 }
}

topPart();
