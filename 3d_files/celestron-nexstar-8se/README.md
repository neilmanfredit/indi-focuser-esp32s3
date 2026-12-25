# Celestron NexStar 8SE: motor focuser mount (rev 4)

![Assembly](../../docs/images/nexstar_8se_mount.png)

The large gear grips the outside of the brass focus knob and the motor sits beside it. The base fixes with the three cover-plate screws. Celestron's own cover plate stays in place, because it holds the focuser bearing central.

**Status: checked in CAD, not yet printed or fitted to a telescope.** Measure first.

> **Do not loosen the screw in the centre of the focus knob.** Celestron warns that this can release the primary mirror inside the tube and damage the optics.

## Measure first

Pull the rubber cover off the focus knob, then check:

| Measurement | Design value | Where it came from |
|---|---|---|
| Brass knob diameter | 13.1 mm | Earlier design; an owner reports 0.515" (13.1 mm) |
| Circle through the 3 cover screws | 31.5 mm (slots accept 27 to 37) | Scaled from Celestron's 94155-A guide, so approximate |
| Knob length above the cover plate | 26 mm for full grip, about 20 mm minimum | Not published |
| Height of the telescope's raised centre above the cover plate | 0 to 6 mm using the packing discs | Not published |
| Cover screw thread and length | Not known | Take one to match |

The raised centre starts about 20 mm from the knob. The base sits above it on the packing discs (`riser_2`, `riser_4`, or both). Each millimetre of packing uses a millimetre of knob length.

## Print

Open `../bambu-3mf/nexstar_8se_all_parts.3mf`. All parts are on one plate, already the right way up.

- PETG, 0.2 mm layers, 4 walls, 30% infill, no supports, **gears** preset for the whole plate.
- The layout is 249 x 249 mm and fits the H2S. Re-arrange it on a 256 mm printer.
- Print `fit_gauge` and `template` first. The gauge checks the knob and motor shaft. The template is a 1.2 mm copy of the base, to check the screws line up and nothing fouls.

| Part | Qty |
|---|---|
| Fit gauge, template | 1 each |
| Base | 1 |
| Packing discs, 2 mm and 4 mm | 1 each |
| Motor plate | 1 |
| Knob gear, 48 teeth, and clamp ring | 1 each |
| Motor pinion, 12 teeth | 2 (one spare) |
| Electronics box and lid | 1 each |
| Strap sections | 6 |

## Screws

| Use | Screw |
|---|---|
| Base to telescope | 3, same thread as the cover screws, 4 mm longer plus any packing. Heads no taller than 3 mm |
| Motor plate to base | 4 x M4x20, 4 plain nuts, 4 washers |
| Motor to plate | 2 x M4x10, 2 nuts |
| Clamp ring | 1 x M3x16, 1 nut |
| Straps | 5 x M3x8, 5 nuts |
| Box lid | 4 x M3x10, straight into the plastic |

Do not use longer cover screws than needed. Compare against an original so they reach no deeper into the telescope.

## Assemble

1. Stand the tube with the front facing down, so the focuser does not sag. Pull off the rubber knob cover.
2. Push the four M4 nuts into the recesses under the base.
3. Remove the three cover screws but leave the cover plate where it is. Add any packing, then the base, then the longer screws, loosely. The motor can point in six directions; choose one clear of the raised centre, camera and mount.
4. Centre the brass knob in the cover plate. Tighten the three screws a little at a time in turn. They should stop sideways movement but **not** make the knob stiff. Turn the knob a couple of turns each way to check.
5. Bolt the motor into its recess with the wires towards the open edge. Press the pinion on to the shaft, open end first.
6. Slide the knob gear on, teeth side first, with the clamp ring over the fingers. Leave the ring loose.
7. Bolt the motor plate to the base with M4x20 screws. The screws break through a thin printed skin above the nuts. Slide the plate until the teeth mesh with slight play, then tighten.
8. Line up the two gears and tighten the clamp ring.
9. Join the straps end to end round the tube to hold the box, within reach of the 25 cm motor lead. Keep them clear of the mount's dovetail clamp.

Before slewing, move the mount by hand through its full range. The motor stands about 39 mm off the cover plate and must clear the fork arm and base.

## Use

- The 4:1 gearing gives about 16,300 steps per knob turn. One turn moves the mirror about 0.75 mm, so a step moves the focus point by roughly 0.2 microns.
- The firmware covers 0 to 32,767, about two knob turns. That suits fine focusing, not the full mirror range. To set up: loosen the clamp ring, focus by hand, turn one full turn anticlockwise, tighten the ring and set zero. Best focus is then near 16,300. If the motor drives away from focus, reverse it and set zero again.
- To focus by hand, loosen the clamp ring first.
- Finish each focus move anticlockwise, which pushes the mirror uphill and reduces mirror shift.

Electronics and wiring are the same as the other mounts: [docs/wiring.md](../../docs/wiring.md).

## Change a dimension

`./build_plate.py -D knob_d=13.0` rebuilds everything. Requirements are listed in the script. Parts shared with the other mounts are in `../common/`.

## Why rev 3 was replaced

- It put the cover screws on a 52 mm circle; Celestron's drawing scales to about 31.5 mm.
- It replaced the cover plate that keeps the focuser bearing central.
- It ignored the motor shaft's 8 mm offset and drew one flat instead of two.
- The motor was held only by two screws pressing on its casing.
- The driver board did not fit in the electronics box.

Rev 3 is kept in `archive-rev3/`.

Sources: [Celestron 94155-A setup guide](https://celestron-site-support-files.s3.us-east-1.amazonaws.com/support_files/94155-A_Focus%20Motor_Setup%20Guide_5_Languages_2021.pdf), [knob diameter](https://cloudynights.com/topic/554542-8se-focus-knob), [mirror movement per turn](https://cloudynights.com/topic/688288-mirror-movement-per-focus-knob-turn-question)
