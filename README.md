# Jais

A minimalist Garmin watch face where the time is only decoration.

The time moves something on the screen (a dot along an arc, a few lit bits, a highlighted cell), but it isn't meant to be read. What you read are your stats: battery, Body Battery, steps. A black background, greys, and one accent colour you pick. The name comes from "noir de jais", jet black.

The full concept is in [docs/design.md](docs/design.md).

## Status

Early work in progress. It only targets the Forerunner 265 for now, and the face is a placeholder dot that goes round once a day. The plan is three styles (a sun arc, a binary clock and a hex grid), with configurable complications.

## Build

You need the [Connect IQ SDK](https://developer.garmin.com/connect-iq/sdk/) (I use 9.3.1) with the Forerunner 265 device, and a developer key. The easiest setup is VS Code with the Monkey C extension, which can also generate the key and run the face in the simulator.

From the command line:

```sh
monkeyc -f monkey.jungle -o bin/face.prg -y /path/to/developer_key.der -d fr265 -l 3 -w
```

To install it on the watch, plug it in over USB and copy `bin/face.prg` into `GARMIN/APPS`. On a Mac, you'll need something like [OpenMTP](https://openmtp.ganeshrvel.com/) to see the watch's storage.

## License

[MIT](LICENSE)
