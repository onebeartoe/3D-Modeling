 
use <../../../../shapes/geometry/arc/extruded/extruded-arc.scad>

module solarFountainBumper()
{
    roundedRectangularArc(angle = 90,
                        height = 1,
                        radius = 20, 
                        radiusExtension = 2,
                        minkowskiFn = 10,
                        minkowskiRadius = 1);
}
