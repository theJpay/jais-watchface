<img src="resources/drawables/launcher_icon.svg" width="96" alt="Jais logo: a grey ring with an accent dot on black">

# Jais

A minimalist Garmin watch face where the time is only decoration.

The time moves a sun round a ring, but it isn't meant to be read. What you read are your stats: Body Battery, battery, steps. A black background, greys, and one accent colour you pick. The name comes from "noir de jais", jet black.

The full concept is in [docs/design.md](docs/design.md).

## Status

Work in progress, not on the Connect IQ Store yet. It only targets the Forerunner 265 for now.

What the face shows:

- A ring for the 24 hours, midnight at the bottom and noon at the top. The lighter part is daylight, from sunrise to sunset, with a tick at each end.
- The sun moves along the ring with the time, leaving an accent trail since sunrise. At night it becomes a hollow ring.
- Three stats in the middle: Body Battery, battery (with a bolt while charging) and steps. Battery and steps use Garmin's units, so from 10,000 steps the count shows in thousands with one decimal, like "18.2K". A missing value shows "--".
- An Accent setting with 9 colours, in the watch face's settings on your phone.

The first release has the sun arc only. A binary clock and a hex grid style, and configurable stats, may come later.

## Build

You need the [Connect IQ SDK](https://developer.garmin.com/connect-iq/sdk/) (I use 9.3.1) with the Forerunner 265 device, and a developer key. The easiest setup is VS Code with the Monkey C extension, which can also generate the key and run the face in the simulator.

From the command line:

```sh
monkeyc -f monkey.jungle -o bin/face.prg -y /path/to/developer_key.der -d fr265 -l 3 -w
```

To install it on the watch, plug it in over USB and copy `bin/face.prg` into `GARMIN/APPS`. On a Mac, you'll need something like [OpenMTP](https://openmtp.ganeshrvel.com/) to see the watch's storage.

## License

[MIT](LICENSE)
