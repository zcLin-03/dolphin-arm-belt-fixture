# Dolphin arm · Adjustable belt fixture

This mechanical study started with a reproduction of the Dolphin arm tutorial by **阿奇设计分享**. The reference assembly uses a belt between 28-tooth and 72-tooth pulleys. The extension here is **BT-01**, a separate adjustable plate for checking that belt geometry by hand before assembly.

![Plan view of an adjustable plate with a fixed pivot and a sliding pin](layout.png)

## Does the specified belt fit the available travel?

The parts list specifies a 264 mm pitch length and a 3 mm tooth pitch, giving 88 teeth. With a fixed 8 mm pin and a sliding 5 mm pin, the fixture spans 51–56 mm between centers. The two pin features each have 0.2 mm diametral clearance.

| Center distance | Calculated pitch length |
|---:|---:|
| 51.000 mm | 260.783 mm |
| **52.759 mm** | **264.000 mm** |
| 56.000 mm | 269.978 mm |

Run `python belt.py` to solve for center distance by bisection. The model adds the two straight tangent lengths and the wrap arcs on both pitch circles. The nominal fit leaves about **1.76 mm inward** and **3.24 mm outward** travel.

## Design files

- [Parametric OpenSCAD model](fixture.scad) · edit the pin diameters, plate size and travel
- [DXF profile](fixture.dxf) · millimetres, top view
- [STL model](fixture.stl) · 124 × 86 × 6 mm, previewable on GitHub

This is an offline fit study. Belt tension, printed tolerances, load capacity and powered operation have not been validated. The tutorial assembly and its vendor parts are excluded.

[All engineering projects](https://github.com/2339608419/robotics-portfolio)

