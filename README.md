# Walking pad

A single-page web app that controls a Bluetooth walking pad and logs every walk.
It talks to the pad directly from the browser over Web Bluetooth, using the
standard Fitness Machine Service (FTMS). There is no server and no account:
the log stays in the browser you use.

Built for an AJ-Sports Walking Pad 370C, which contains a FitShow `FS-BT-C1`
Bluetooth module and advertises as `FS-xxxxxx`. Other treadmills that expose
FTMS (service `0x1826`) with a control point should work too.

## Use it

Open the page in a browser with Web Bluetooth:

- **Android:** Chrome. Use the menu > *Add to Home screen* to install it.
- **Windows / macOS / Linux:** Edge or Chrome.
- **iPhone:** Safari has no Web Bluetooth; the Bluefy browser does.

Then press **Connect** and pick the pad. Add `?demo` to the address to try the
app with a simulated pad and sample data.

- Start, pause, stop, change speed in 0.1 km/h steps, speed presets.
- Walks are logged automatically while the page is connected, also when the pad
  is driven with its own remote.
- Weekly totals, distance per day, a table of walks, CSV export, JSON backup and
  restore (restore merges, so it also moves walks between devices).

Only one device can be connected to the pad at a time. On a phone the page has
to stay open and on screen during the walk; it keeps the screen awake itself.

## One log on all devices (optional sync)

By default each browser keeps its own log. With sync turned on, the app keeps
the log as `walks.json` in a private GitHub repository of yours and merges it on
every device:

1. Create a private repository, for example `walking-pad-log`.
2. Create a fine-grained personal access token with access to only that
   repository and the repository permission *Contents: Read and write*.
3. In the app, choose **Set up sync** and enter `owner/repository` and the token.
   Do this once per device.

The token is stored only in that browser. The app refuses a public repository.
Deleting a walk on one device removes it on the others at their next sync.

## Run it locally on Windows

`Start walking pad.cmd` serves `docs/` on `http://localhost:8765/` (this
computer only) and opens it in Edge or Chrome.

## How it works

Everything is in `docs/index.html`.

| FTMS characteristic | Use |
|---|---|
| `0x2ACD` Treadmill Data (notify) | speed, distance, energy, elapsed time, steps |
| `0x2AD9` Control Point (write, indicate) | request control, start, stop/pause, set target speed |
| `0x2ADA` Machine Status (notify) | started, stopped, paused, target speed changed |
| `0x2AD4` Supported Speed Range (read) | minimum, maximum and step of the speed |

The pad does not report incline, so the incline level is a manual tag on each walk.
