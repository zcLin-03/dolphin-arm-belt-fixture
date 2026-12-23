# Dolphin robotic arm

The rotating base positions the arm around a vertical axis. A servo drives the main link, while two slender rods connect the shoulder mechanism to the elbow. At the wrist, meshing gears close the gripper fingers together.

![SOLIDWORKS 2024 showing the Dolphin arm from the rotating base to the gripper](https://raw.githubusercontent.com/zcLin-03/dolphin-arm-belt-fixture/2e362befa82a5cb79a25f4180776ec534c4cca28/assembly.png)

| Side view · arm geometry | Top view · gripper and base |
|:---:|:---:|
| <img src="https://raw.githubusercontent.com/zcLin-03/dolphin-arm-belt-fixture/2e362befa82a5cb79a25f4180776ec534c4cca28/side.png" width="600" alt="Arm and gripper in profile"> | <img src="https://raw.githubusercontent.com/zcLin-03/dolphin-arm-belt-fixture/2e362befa82a5cb79a25f4180776ec534c4cca28/linkage.png" width="600" alt="Gripper fingers and arm aligned above the circular base"> |

*Screenshots from SOLIDWORKS 2024. The side view shows the linkage from the shoulder to the elbow. The top view shows the gripper opening and its alignment with the base.*

[**Download the SOLIDWORKS assembly**](https://github.com/zcLin-03/dolphin-arm-belt-fixture/releases/download/cad-v1.0/dolphin-arm-solidworks.zip) · [Release notes](https://github.com/zcLin-03/dolphin-arm-belt-fixture/releases/tag/cad-v1.0) · 7 assemblies and 50 parts

Extract the whole archive and open `DolphinArm/海豚机械臂装配体.SLDASM`. Keep the files together. SOLIDWORKS 2024 prompted for a rebuild when opening this assembly. eDrawings flagged potentially newer references. Check the mates before making changes.

## BT-01 adjustable belt fixture

The belt drive uses 28-tooth and 72-tooth pulleys. BT-01 is a separate bench fixture for checking the pulley spacing before installation. Sliding one pin along the slot lets you test how much adjustment remains at the nominal belt length.

![Plan view of an adjustable plate with a fixed pivot and a sliding pin](layout.png)

## Does the specified belt fit the available travel?

The parts list specifies a 264 mm pitch length and a 3 mm tooth pitch, giving 88 teeth. With a fixed 8 mm pin and a sliding 5 mm pin, the fixture spans 51–56 mm between centers. The two pin features each have 0.2 mm diametral clearance.

| Center distance | Calculated pitch length |
|---:|---:|
| 51.000 mm | 260.783 mm |
| **52.759 mm** | **264.000 mm** |
| 56.000 mm | 269.978 mm |

Run `python belt.py` to solve for center distance by bisection. The model adds the two straight tangent lengths and the wrap arcs on both pitch circles. The nominal fit leaves about **1.76 mm inward** and **3.24 mm outward** travel.

## Fixture files

- [Parametric OpenSCAD model](fixture.scad) · edit the pin diameters, plate size and travel
- [DXF profile](fixture.dxf) · millimetres, top view
- [STL model](fixture.stl) · 124 × 86 × 6 mm, previewable on GitHub

This is an offline fit study. Belt tension, printed tolerances, load capacity and powered operation have not been validated.

[All engineering projects](https://github.com/zcLin-03/robotics-portfolio)

