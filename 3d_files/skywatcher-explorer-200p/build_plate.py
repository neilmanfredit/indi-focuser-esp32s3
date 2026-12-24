#!/usr/bin/env python3
"""Export every Explorer 200P part, check it, and lay out one print plate.

Needs OpenSCAD on the PATH and: pip install trimesh manifold3d numpy networkx lxml scipy
Writes stl/<part>.stl and ../bambu-3mf/sw_explorer_200p_all_parts.3mf
Extra arguments go to OpenSCAD, e.g.  ./build_plate.py -D knob_d=41.5
"""
import sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "common"))
from plate_builder import build

PLATE = {
    "strap": [(0, 18 * i) for i in range(6)],
    "ebox": [(154, 0)], "ebox_lid": [(171, 74)],
    "bracket": [(0, 110)], "template": [(73, 110)],
    "clamp_ring": [(0, 184)], "pinion": [(73, 212), (94, 212)],      # one spare
    "clamp_bar": [(116, 212), (116, 225)],
    "knob_gear": [(171, 149)], "motor_plate": [(171, 213)],
}
ASM = ["bracket", "bars", "plate", "gear", "pinion", "ring", "motor", "knob"]

build(HERE, "sw_explorer_200p_motor_mount.scad", "sw_explorer_200p_all_parts.3mf", PLATE, ASM)
