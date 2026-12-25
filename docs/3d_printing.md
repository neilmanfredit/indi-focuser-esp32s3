# 3D Printing Guide

## Why PETG

All mounts are designed for **PETG**. Do not use PLA for any part that will be left attached to a telescope outdoors.

| Property | PLA | PETG |
|----------|-----|------|
| Heat resistance | ~60°C — warps in summer sun on a dark OTA | ~80°C |
| Cold brittleness | Brittle below ~5°C | Flexible to −20°C |
| UV resistance | Degrades in 6–12 months outdoors | Adequate |
| Layer adhesion | Good | Excellent — critical for gear teeth |
| Moisture | Weakens over time | Largely resistant |

ASA is preferable if you have it dialled in on your printer. ABS is not recommended — poor layer adhesion and warping risk.

## Print settings

| Parameter | Value |
|-----------|-------|
| Layer height | 0.2 mm |
| Perimeters / walls | 4 |
| Top/bottom layers | 5 |
| Infill | 30% structural parts; 45% gears |
| Infill pattern | Gyroid or grid |
| Nozzle temp | 235–245°C (PETG) |
| Bed temp | 70–80°C |
| Bed surface | Textured PEI |
| Fan cooling | 30–50% (reducing cooling improves PETG layer bonding) |
| First layer speed | 20 mm/s |
| Wall speed | 25–30 mm/s for gears; 40–50 mm/s elsewhere |
| Supports | None — all parts are support-free in stated orientation |

**Dry your filament before printing gears.** Wet PETG strings between teeth and produces weak, rough gear faces. Dry at 65°C for 4–6 hours in a filament dryer or oven.

## Bambu Labs H2S specific

- AMS: PETG in slot 1, single-material print
- Plate: textured PEI
- Seam: rear (hidden on gear face)
- Enable "Slow down for overhangs" — helps gear tooth tops
- Wall generator: Classic mode for gears (more predictable seam placement)

## Parts and assembly

Each mount has one 3MF file in `3d_files/bambu-3mf/` with every part laid out the right way up. No supports or heat-set inserts are needed. Measurements, screws and assembly steps are in each mount's README:

- [RVO Horizon 60 ED](../3d_files/rvo-horizon-60ed/README.md)
- [Celestron NexStar 8SE](../3d_files/celestron-nexstar-8se/README.md)
- [Sky-Watcher Explorer 200P](../3d_files/skywatcher-explorer-200p/README.md)

Print the fit gauge or template first and check it on the telescope before printing the full plate.
