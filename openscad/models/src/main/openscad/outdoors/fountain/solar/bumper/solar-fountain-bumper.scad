 
use <../../../../shapes/geometry/arc/extruded/extruded-arc.scad>

module solarFountainBumper()
{
    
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

    translate([10, -10, 0])
    rotate([0, 90, -45])
    oneStrawConnector();

    color("red")
    translate([10, 10, 0])
    rotate([0, 90, 45])
    oneStrawConnector();
}

module oneStrawConnector()
{    
    cylinder(h = 7, r = 2, $fn = 10);                
}
