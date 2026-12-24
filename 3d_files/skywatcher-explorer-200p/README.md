# Sky-Watcher Explorer 200P: motor focuser mount (rev 4)

![Assembly](../../docs/images/sw_explorer_200p_mount.png)

The large gear grips the outside of a focus knob. The bracket fixes under the block that carries the knob shaft, using that block's own four screw positions. No drilling, and the knobs stay on.

**Status: checked in CAD, not yet printed or fitted to a telescope.**

> **Measure the knob before printing the full plate.** Sky-Watcher does not publish the size. 40 mm is an estimate taken from a similar focuser, so expect to rebuild the plate with your own figure.

## Measure first

| Measurement | Design value | Notes |
|---|---|---|
| Knob diameter | 40 mm (estimate) | Any size from about 20 to 46 mm works; rebuild as below |
| Knob length available to grip | 18 mm or more | Less than about 12 mm needs a shorter hub (`hub_h`) |
| Knob centre to the face with the four screws | 11 to 25 mm | |
| Gap between knob centre and the main tube | 36 mm or more | The gear needs 31 mm, the clamp ring's lug about 36 mm |
| Four screws: thread, length, spacing | M3 reported by other builders | Any spacing up to 21 mm across the block and about 34 mm along it |

This is for the 2" Crayford focuser. Older blue-tube models can have a different focuser.

## Which knob to use

Look at the knob end-on, with the four-screw face of the block pointing down. The bracket's leg sits on the **right** and must be on the side **away from the main tube**. One of the two knobs satisfies this. If you need the other one, rebuild with `-D mirrored=true`.

## Print

Open `../bambu-3mf/sw_explorer_200p_all_parts.3mf`. All parts are on one plate, already the right way up.

- PETG, 0.2 mm layers, 4 walls, 30% infill, no supports, **gears** preset for the whole plate.
- The layout is 249 x 248 mm and fits the H2S. Re-arrange it on a 256 mm printer.
- Print `template` on its own first. It is a thin card with the outline of the gear, clamp ring and motor plate. Slide it over the knob and turn the knob to check the fit and the clearance to the tube. The small hole checks the motor shaft.

| Part | Qty |
|---|---|
| Template | 1 |
| Bracket | 1 |
| Clamp bars | 2 |
| Motor plate | 1 |
| Knob gear, 48 teeth, and clamp ring | 1 each |
| Motor pinion, 12 teeth | 2 (one spare) |
| Electronics box and lid | 1 each |
| Strap sections | 6 |

## Screws

| Use | Screw |
|---|---|
| Bracket to focuser | 4, same thread as the block's screws, 11 mm longer |
| Motor plate to bracket | 4 x M4x20, 4 nyloc nuts, 4 washers |
| Motor to plate | 2 x M4x10, 2 nuts |
| Clamp ring | 1 x M3x16, 1 nut |
| Straps | 5 x M3x8, 5 nuts |
| Box lid | 4 x M3x10, straight into the plastic |

Check the longer screws reach no deeper into the focuser than the originals, or they may press on the shaft or drawtube.

## Assemble

1. Remove any camera or eyepiece and support the drawtube. These four screws may also hold the shaft in place, so it can drop when they come out.
2. Hold the bracket flat against the block, leg outwards. Lay the two bars across the window and pass two long screws through each. The tension and lock screws stay reachable between the bars.
3. Slide the bracket along until its leg is just inside the knob, then tighten the four screws evenly. Check the focuser still moves smoothly.
4. Bolt the motor into its recess with the wires towards the open edge. Press the pinion on to the shaft, open end first.
5. Slide the knob gear on, teeth side first, with the clamp ring over the fingers. Leave the ring loose.
6. Bolt the motor plate to the leg. Slide it until the teeth mesh with slight play, then tighten.
7. Line up the two gears and tighten the clamp ring. Lower the motor plate out of mesh and turn the knob a full turn by hand to check nothing touches the tube, then re-mesh.
8. Join the straps end to end round the tube to hold the box, within reach of the 25 cm motor lead.

## Use

- Release the lock screw before driving the motor.
- A Crayford drives by friction. If the motor turns but the drawtube slips, tighten the tension screw slightly.
- The 4:1 gearing gives about 16,300 steps per knob turn. If the shaft is 4 mm, as other builders report, that is about 0.8 microns per step and the firmware's range covers about 25 mm of travel.
- Set zero with the drawtube fully in. The firmware cannot sense the end stops.

Wiring: [docs/wiring.md](../../docs/wiring.md).

## Change a dimension

`./build_plate.py -D knob_d=41.5` rebuilds everything. Requirements are listed in the script. Shared parts are in `../common/`.

## Why rev 3 was replaced

- It needed an 8 mm knob shaft; other builders report about 4 mm.
- It relied on tapping holes in the focuser or on cable ties.
- It ignored the motor shaft's 8 mm offset and drew one flat instead of two.
- The gear spacing could only be changed by reprinting the plate.
- The driver board did not fit in the electronics box.

Rev 3 is kept in `archive-rev3/`.

Sources: [four-screw fixing and 4 mm shaft](https://onstep.groups.io/g/main/topic/74373543), [M3 bolts on a 200P bracket](https://www.thingiverse.com/thing:1422459), [40 mm knob on a similar focuser](https://astronomyconnect.com/items/gso-2-crayford-focuser-for-refractors-dual-speed-with-966mm-telescope-adapter)
