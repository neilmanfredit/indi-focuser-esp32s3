#!/usr/bin/env python3
"""Export every RVO Horizon 60 ED part, check it, and lay out one print plate.

Needs OpenSCAD on the PATH and: pip install trimesh manifold3d numpy networkx lxml scipy
Writes stl/<part>.stl and ../bambu-3mf/rvo_horizon_60ed_all_parts.3mf
Extra arguments go to OpenSCAD, e.g.  ./build_plate.py -D knob_d=27.4
"""
import itertools, os, subprocess, sys, tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import numpy as np
import trimesh

HERE = Path(__file__).resolve().parent
SCAD = HERE / "rvo_horizon_60ed_motor_mount.scad"
OUT = HERE.parent / "bambu-3mf" / "rvo_horizon_60ed_all_parts.3mf"
BED = 256
# part -> lower-left corners on the plate
PLATE = {
    "strap": [(0, 18 * i) for i in range(6)],
    "ebox": [(154, 0)], "ebox_lid": [(154, 76)],
    "bracket": [(0, 110)], "knob_gear": [(66, 110)],
    "pinion": [(132, 110), (132, 131)],          # second one is a spare
    "motor_plate": [(132, 153)], "clamp_ring": [(0, 194)], "fit_gauge": [(66, 176)],
}
ASM = ["bracket", "plate", "gear", "pinion", "ring", "motor", "knob"]

def render(job):
    part, path = job
    r = subprocess.run(["openscad", *sys.argv[1:], "-D", f'part="{part}"', "-o", str(path), str(SCAD)],
                       capture_output=True, text=True)
    if r.returncode or "WARNING" in r.stderr:
        sys.exit(f"{part}: {r.stderr}")
    return trimesh.load(path)

def overlap(a, b):
    return trimesh.boolean.intersection([a, b], engine="manifold").volume

def main():
    (HERE / "stl").mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory() as tmp, ThreadPoolExecutor(max(1, min(4, os.cpu_count() or 1))) as ex:
        jobs = [(p, HERE / "stl" / f"{p}.stl") for p in PLATE] + [(f"asm_{p}", Path(tmp) / f"{p}.stl") for p in ASM]
        m = dict(zip([j[0] for j in jobs], ex.map(render, jobs)))
    for p in PLATE:
        assert m[p].is_watertight and m[p].body_count == 1 and abs(m[p].bounds[0][2]) < 1e-3, p
    for a, b in itertools.combinations(ASM, 2):
        assert overlap(m[f"asm_{a}"], m[f"asm_{b}"]) < 0.01, f"{a} hits {b}"

    scene, boxes = trimesh.Scene(), []
    for p, spots in PLATE.items():
        for i, (x, y) in enumerate(spots):
            c = m[p].copy()
            c.apply_translation([x - c.bounds[0][0], y - c.bounds[0][1], 0])
            boxes.append((f"{p}_{i+1}", c))
    for (na, a), (nb, b) in itertools.combinations(boxes, 2):
        gap = np.maximum(a.bounds[0][:2] - b.bounds[1][:2], b.bounds[0][:2] - a.bounds[1][:2]).max()
        assert gap >= 1.9, f"{na} and {nb} only {gap:.1f} mm apart"
    size = np.max([c.bounds[1] for _, c in boxes], axis=0)
    assert max(size[:2]) <= BED - 4, size
    for n, c in boxes:
        c.apply_translation([(BED - size[0]) / 2, (BED - size[1]) / 2, 0])
        scene.add_geometry(c, node_name=n, geom_name=n)
    OUT.write_bytes(scene.export(file_type="3mf"))
    vol = sum(c.volume for _, c in boxes) / 1000
    print(f"OK: {len(boxes)} pieces, plate {size.round(1)} mm, {vol:.0f} cm3 (max {vol*1.27:.0f} g PETG if solid)")

if __name__ == "__main__":
    main()
