# Bambu Studio Print Guide

Complete slicing instructions for all motor mount parts.
Printer: Bambu Lab H2S (also works on X1C, P1S, A1).
Filament: PETG — mandatory for outdoor use.

---

## Before you start

### 1. Export STL files from OpenSCAD

The files in `3d_files/` are `.scad` source files. You need to export STL before slicing.

1. Install [OpenSCAD](https://openscad.org/downloads.html) (free)
2. Open your telescope's `.scad` file
3. To export parts individually, comment out all parts except the one you want:

```openscad
// Example — export only the drive gear:
drive_gear();

// Comment out everything else:
// motor_bracket();
// motor_pinion();
// electronics_box();
// electronics_lid();
```

4. Press **F6** to render (10–30 seconds for gears)
5. **File → Export → Export as STL**
6. Repeat for each part

### 2. Dry your filament

PETG must be dry before printing gears. Wet filament strings between teeth and produces weak, rough tooth surfaces.

Dry at **65°C for 4–6 hours** in a filament dryer or low-temperature oven before printing any gear parts.

### 3. Import presets (optional)

Three JSON preset files are included in `print-guide/process-presets/`:

| File | Use for |
|------|---------|
| `indi-focuser-PETG-filament.json` | Filament settings |
| `indi-focuser-PETG-structural.json` | Clamp body, brackets, electronics box |
| `indi-focuser-PETG-gears.json` | All gears and the friction sleeve |

To import in Bambu Studio:
**Settings → Filament / Process → Import** → select the JSON file.

If you prefer to set manually, all values are listed in the tables below.

---

## Slicer settings

### Filament (PETG)

| Parameter | Value |
|-----------|-------|
| Nozzle temp | 240°C |
| Bed temp | 70°C |
| Plate type | Textured PEI (not smooth — PETG sticks too aggressively) |
| Fan speed | 40–60% |
| Retraction | 0.8 mm at 35 mm/s |

### Structural parts

Applies to: clamp body, clamp lid, side bracket, electronics box, electronics lid, rear cell plate, friction sleeve hub.

| Parameter | Value |
|-----------|-------|
| Layer height | 0.20 mm |
| First layer height | 0.20 mm |
| Wall loops | 4 |
| Top/bottom layers | 5 |
| Infill density | 30% |
| Infill pattern | Gyroid |
| Outer wall speed | 60 mm/s |
| Inner wall speed | 80 mm/s |
| Infill speed | 150 mm/s |
| First layer speed | 30 mm/s |
| Support | **None** |
| Seam position | Rear |
| Brim | None |

### Gears

Applies to: focuser knob gear, motor pinion, drive gear.

| Parameter | Value |
|-----------|-------|
| Layer height | 0.20 mm |
| First layer height | 0.20 mm |
| Wall loops | 4 |
| Top/bottom layers | 5 |
| Infill density | **45%** |
| Infill pattern | Gyroid |
| Outer wall speed | **40 mm/s** — slower for tooth accuracy |
| Inner wall speed | 60 mm/s |
| Infill speed | 120 mm/s |
| First layer speed | 25 mm/s |
| Support | **None** |
| Seam position | Rear |
| Brim | None |

---

## Part orientations

Correct orientation is critical — wrong orientation produces weak layer lines across stress points.

### RVO Horizon 60 ED

All parts are on one ready-oriented plate, printed with the **gears** preset. Parts, screws and assembly: [RVO README](../rvo-horizon-60ed/README.md).

### Celestron NexStar 8SE

All parts are on one ready-oriented plate, printed with the **gears** preset. Parts, screws and assembly: [NexStar README](../celestron-nexstar-8se/README.md).

### SkyWatcher Explorer 200P

All parts are on one ready-oriented plate, printed with the **gears** preset. Parts, screws and assembly: [Explorer 200P README](../skywatcher-explorer-200p/README.md).

---

## Plate layout suggestions

Each mount has one 3MF file in `3d_files/bambu-3mf/` with every part laid out on a single plate of about 249 x 249 mm. Use the gears preset for the whole plate.

---

## Post-print checks

Test the fit gauge or template on the telescope before printing the full plate.

- **Gears:** the motor plate slides to set the mesh. Aim for slight play, with no binding through a full turn.
- **Knob bore:** should slide on by hand. If tight or loose, change `knob_d` and rebuild.
- **Motor pinion:** should press on firmly. If not, change `shaft_fit` and rebuild.
- **Inserts:** none of the mounts need heat-set inserts.

---

## Troubleshooting

| Problem | Cause | Fix |
|---------|-------|-----|
| Gear teeth have strings between them | Wet filament | Dry filament, reprint |
| Gear bore too tight | Printer over-extruding slightly | Calibrate e-steps or reduce bore dia by 0.1 mm in SCAD |
| First layer not sticking | Dirty PEI plate | Clean with IPA, re-level |
| PETG stringing on overhangs | Fan too low | Increase fan to 70% for overhangs only |
| Electronics box walls thin/weak | Infill too low | Use 4 walls minimum — already in preset |
| Layer delamination on bracket | Fan too high, poor bonding | Reduce fan to 40%, increase temp to 245°C |

---

## H2S-specific tips

- **AMS**: Load PETG in one slot, single-material print — no colour changes needed
- **Lidar calibration**: The H2S scans before printing; PETG on textured PEI reads reliably
- **First layer**: If first layer looks rough, wipe the plate with IPA and re-run first layer calibration
- **Plate adhesion**: If parts lift at corners (rare with PETG on textured PEI), add a 3 mm brim to structural parts only — not gears
- **AMS humidity**: Keep PETG in the AMS with desiccant. If the AMS humidity indicator turns pink, dry the filament before printing gears
