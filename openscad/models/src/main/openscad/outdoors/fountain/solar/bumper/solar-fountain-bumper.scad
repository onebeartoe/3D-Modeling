 
use <../../../../shapes/geometry/arc/extruded/extruded-arc.scad>

module solarFountainBumper()
{
    difference()
    {
        solarFountainBumperWhole();
        
        bottomCutoff();
    }
}

module bottomCutoff()
{
    height = 5;

    translate([-100, -100, -height])
    cube([200, 200, height]);
}

module solarFountainBumperWhole()
{    
    roundedRectangularArc(angle = 90,
                        height = 1,
                        radius = 20, 
                        radiusExtension = 2,
                        minkowskiFn = 10,
                        minkowskiRadius = 1);
    
    strawConnectors();
}

module strawConnectors()
{
    xTranslate = 10;
    yTranslate = 10;

    translate([xTranslate, -yTranslate, 0])
    rotate([0, 90, -45])
    oneStrawConnector();

    color("red")
    translate([xTranslate, yTranslate, 0])
    rotate([0, 90, 45])
    oneStrawConnector();
}

module oneStrawConnector()
{    
    cylinder(h = 7, r = 2, $fn = 10);                
}
