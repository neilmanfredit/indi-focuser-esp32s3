#!/usr/bin/env python3
"""Export every NexStar 8SE part, check it, and lay out one print plate.

Needs OpenSCAD on the PATH and: pip install trimesh manifold3d numpy networkx lxml scipy
Writes stl/<part>.stl and ../bambu-3mf/nexstar_8se_all_parts.3mf
Extra arguments go to OpenSCAD, e.g.  ./build_plate.py -D knob_d=13.0
"""
import sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "common"))
from plate_builder import build

PLATE = {
    "strap": [(0, 18 * i) for i in range(6)],
    "ebox": [(154, 0)], "ebox_lid": [(154, 74)],
    "base": [(0, 110)], "template": [(82, 167)],
    "clamp_ring": [(82, 110)], "pinion": [(126, 110), (126, 131)],   # one spare
    "knob_gear": [(164, 149)], "motor_plate": [(164, 213)],
    "fit_gauge": [(82, 143)], "riser_2": [(0, 197)], "riser_4": [(41, 197)],
}
ASM = ["base", "plate", "gear", "pinion", "ring", "motor", "knob", "screws"]

build(HERE, "nexstar_8se_motor_mount.scad", "nexstar_8se_all_parts.3mf", PLATE, ASM)
