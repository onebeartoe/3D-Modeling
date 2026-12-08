 
use <../../../../shapes/geometry/arc/extruded/extruded-arc.scad>

module solarFountainBumper(radius = 100)
{
    difference()
    {
        solarFountainBumperWhole(radius = radius);
        
        bottomCutoff(radius = radius);
    }
}

module bottomCutoff(radius)
{
    height = 5;

    side = radius * 2 + 30;

    xyTranslate = -side / 2.0;

    translate([xyTranslate, xyTranslate, -height])
    cube([side, side, height]);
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
        
        strawConnectors(radius = radius);
    }
}

module strawConnectors(radius)
{
    length = 10;

    xTranslate = radius - length;
    yTranslate = radius - length;

    translate([xTranslate, 0, 0])
    rotate([0, 90, 0])
    oneStrawConnector(length = length);

    color("red")
    translate([0, yTranslate, 0])
    rotate([0, 90, 90])
    oneStrawConnector(length = length);
}

module oneStrawConnector(length)
{    
    cylinder(h = length, r = 2, $fn = 10);                
}
