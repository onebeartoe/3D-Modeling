 
use <../../../../shapes/geometry/arc/extruded/extruded-arc.scad>

module solarFountainBumper(radius = 100)
{
//    difference()
    {
        solarFountainBumperWhole(radius = radius);
        
        bottomCutoff();
    }
}

module bottomCutoff()
{
    height = 5;

    translate([-100, -100, -height])
    cube([200, 200, height]);
}

module solarFountainBumperWhole(radius)
{
    union()
    {
        rotate([0, 0, 45])
        roundedRectangularArc(angle = 90,
                            height = 1,
                            radius = radius, 
                            radiusExtension = 2,
                            minkowskiFn = 10,
                            minkowskiRadius = 1);
        
        strawConnectors(offset = radius);
    }
}

module strawConnectors(offset)
{
    xTranslate = offset / 2.0 ;
    yTranslate = offset / 2.0;

    length = 10;

    translate([offset, 0, 0])
    rotate([0, 90, 0])
    oneStrawConnector(length = length);

    color("red")
    translate([0, offset, 0])
    rotate([0, 90, 90])
    oneStrawConnector(length = length);
}

module oneStrawConnector(length)
{    
    cylinder(h = length, r = 2, $fn = 10);                
}
