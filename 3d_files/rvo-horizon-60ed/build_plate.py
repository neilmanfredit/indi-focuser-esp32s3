#!/usr/bin/env python3
"""Export every RVO Horizon 60 ED part, check it, and lay out one print plate.

Needs OpenSCAD on the PATH and: pip install trimesh manifold3d numpy networkx lxml scipy
Writes stl/<part>.stl and ../bambu-3mf/rvo_horizon_60ed_all_parts.3mf
Extra arguments go to OpenSCAD, e.g.  ./build_plate.py -D knob_d=27.4
"""
import sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "common"))
from plate_builder import build

PLATE = {
    "strap": [(0, 18 * i) for i in range(6)],
    "ebox": [(154, 0)], "ebox_lid": [(154, 76)],
    "bracket": [(0, 110)], "knob_gear": [(66, 110)],
    "pinion": [(132, 110), (132, 131)],          # second one is a spare
    "motor_plate": [(132, 153)], "clamp_ring": [(0, 194)], "fit_gauge": [(66, 176)],
}
ASM = ["bracket", "plate", "gear", "pinion", "ring", "motor", "knob"]

build(HERE, "rvo_horizon_60ed_motor_mount.scad", "rvo_horizon_60ed_all_parts.3mf", PLATE, ASM)
