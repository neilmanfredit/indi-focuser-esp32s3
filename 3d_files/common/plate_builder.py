"""Export, check and lay out a mount on one print plate. Used by build_plate.py."""
import itertools, os, subprocess, sys, tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import numpy as np
import trimesh

BED = 256
def render(job):
    scad, part, path = job
    r = subprocess.run(["openscad", *sys.argv[1:], "-D", f'part="{part}"', "-o", str(path), str(scad)],
                       capture_output=True, text=True)
    if r.returncode or "WARNING" in r.stderr:
        sys.exit(f"{part}: {r.stderr}")
    return trimesh.load(path)

def overlap(a, b):
    return trimesh.boolean.intersection([a, b], engine="manifold").volume

def build(here, scad, out, PLATE, ASM):
    """PLATE: part -> lower-left corners on the plate. ASM: asm_ parts to collide."""
    HERE, SCAD, OUT = Path(here), Path(here) / scad, Path(here).parent / "bambu-3mf" / out
    (HERE / "stl").mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory() as tmp, ThreadPoolExecutor(max(1, min(4, os.cpu_count() or 1))) as ex:
        jobs = [(SCAD, p, HERE / "stl" / f"{p}.stl") for p in PLATE] + [(SCAD, f"asm_{p}", Path(tmp) / f"{p}.stl") for p in ASM]
        m = dict(zip([j[1] for j in jobs], ex.map(render, jobs)))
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
