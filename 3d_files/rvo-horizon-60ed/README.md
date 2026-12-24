# RVO Horizon 60 ED: motor focuser mount (rev 4)

![Assembly](../../docs/images/rvo_horizon_60ed_mount.png)

The large gear grips the outside of the coarse focus knob. The motor hangs below the focuser on an adjustable bracket. Nothing on the telescope is dismantled.

**Status: checked in CAD, not yet printed or fitted to a telescope.** The focuser drawing is not published, so do the measurements below first.

## Measure first

| Measurement | Design value | If yours differs |
|---|---|---|
| Diameter the gear grips (coarse knob) | 27.6 mm | Rebuild with your figure (see below) |
| Length of knob available to grip | 18 mm or more | Less than about 12 mm needs a shorter hub (`hub_h`) |
| Knob centre down to the underside of the focuser | 11 to 25 mm | Outside this range the bracket needs changing |
| Flat area under the focuser | up to 62 x 80 mm | Check nothing fouls the bracket |

27.6 mm was recorded in July as the "coarse hollow shaft". That is far too large for a focuser shaft, so rev 4 treats it as the knob. Please confirm. If the knob is tapered or heavily knurled, measure the widest point.

## Print

Open `../bambu-3mf/rvo_horizon_60ed_all_parts.3mf`. All parts are on one plate, already the right way up.

- PETG, 0.2 mm layers, 4 walls, 30% infill, no supports. Use the **gears** preset for the whole plate, as its slower walls suit the teeth.
- The layout is 249 x 237 mm. It fits the H2S. On a 256 mm printer with a reserved front corner, re-arrange it.
- Print `fit_gauge` on its own first (right-click the others, *Set Unprintable*). The ring should slide on to the knob and the tab hole should press on to the motor shaft.

| Part | Qty |
|---|---|
| Fit gauge | 1 |
| Bracket | 1 |
| Motor plate | 1 |
| Knob gear, 48 teeth | 1 |
| Clamp ring for the knob gear | 1 |
| Motor pinion, 12 teeth | 2 (one spare) |
| Electronics box and lid | 1 each |
| Strap halves | 6 (4 for the bracket, 2 for the box) |

## Screws

| Use | Screw |
|---|---|
| Motor to plate | 2 x M4x10, 2 nuts |
| Plate to bracket | 4 x M4x20, 4 nyloc nuts, 4 washers |
| Clamp ring | 1 x M3x16, 1 nut |
| Straps | 6 x M3x8, 6 nuts |
| Box lid | 4 x M3x10, straight into the plastic |
| Bracket to focuser, if it has threaded holes | To suit the holes |

No heat-set inserts are needed.

## Assemble

1. Put the motor in the recess on the motor plate, wires towards the open edge. Fit the two M4 screws from the gear side.
2. Press the pinion on to the shaft, open end first. If it is loose, use a small drop of superglue.
3. Fix the bracket under the focuser, legs down and towards the knob being driven. Use the focuser's own threaded holes through the long slots if they line up. Otherwise use the straps: feed each half up through a slot from below until the T end stops, then overlap the two halves over the top and join with two M3 screws. Keep straps clear of the moving drawtube.
4. Slide the knob gear on to the coarse knob, teeth side first, with the clamp ring over the fingers. Leave the ring loose. The plain knob, without the fine-focus knob, is the easier side.
5. Bolt the motor plate to the legs, loosely. Slide it up until the teeth mesh, back it off until there is just perceptible play, then tighten.
6. Line the gear up with the pinion and tighten the clamp ring.
7. Turn the knob by hand through one full turn **before connecting power**, with the motor plate lowered out of mesh. Check nothing rubs. Then re-mesh.

Release the focuser lock screw before driving the motor.

## Electronics

Wiring is in [docs/wiring.md](../../docs/wiring.md). The Arduino and ULN2003 board sit in corner cradles; hold them with double-sided foam tape. The motor plugs into the ULN2003 board, so the motor itself normally needs no soldering. The motor lead is short (about 25 cm), so strap the box close by, on a tube ring for example.

## Movement

The 4:1 gearing gives about 16,300 steps per turn of the coarse knob. The firmware stops at 32,767, which is about two turns. Set zero with the drawtube fully in. The firmware cannot sense the end stops, so stay near the drawtube's middle on first tests.

## Change a dimension

```bash
sudo apt install openscad        # Arch: sudo pacman -S openscad
pip install trimesh manifold3d numpy networkx lxml scipy
./build_plate.py -D knob_d=27.4  # rebuilds every STL and the plate
```

Parts shared with the NexStar mount are in `../common/`, so keep that folder alongside this one. The script stops if parts collide, are not watertight, or do not fit the plate. If the gauge is tight or loose on the motor shaft, change `shaft_fit` the same way.

## Why rev 3 was replaced

- It allowed 30 mm of focuser height; a 2" focuser is larger than that.
- The closed clamp could not be fitted over the knob, and its 20 mm opening was smaller than the 27.6 mm it had to pass.
- The motor shaft was drawn in line with the fixing holes. On a 28BYJ-48 it is 8 mm off centre.
- The pinion bore had one flat; the motor shaft has two.
- The ULN2003 board did not fit in the electronics box.

Rev 3 is kept in `archive-rev3/`.
