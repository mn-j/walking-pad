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
- Calories for every walk from your body weight, the belt speed, the incline and
  the time (see below). The app asks for your weight on the first visit;
  **Settings** changes it later, together with the incline of the pad's three
  feet settings and a weekly goal in minutes.
- **Walk** view: today, this week against the goal, the current streak, minutes
  per day and the latest walks; the plan session that is due, and where you are
  on your virtual route.
- **Train** view: a goal plan that works up to a distance in a time on the
  weekdays you pick, workouts you build yourself, a 12-minute test of your
  level with a chart of the results, and a calorie target; all of them run as
  guided sessions in which the app sets the belt speed (see below).
- The belt stops by itself when the pad counts no steps for a while, in case
  you stepped off (see below).
- **Dashboard** view: totals for 4 weeks, 12 weeks, 12 months or all time,
  compared with the period before; a trend chart for time, distance, kcal, steps
  or speed; when you walk by weekday and by time of day; your bests; a calendar
  of the last 12 months; milestones; a virtual route; all walks.
- **Journey** view: pick the exact places to walk between and follow the walking
  route on a full-screen navigation map that moves as fast as the belt (see below).
- **Immersive view**: real footage of the route on the full screen, played as
  fast as you walk (see below).
- Tap a walk for its speed curve, to correct its incline setting or weight, or
  to delete it.
- CSV export, JSON backup and restore (restore merges, so it also moves walks
  between devices).

Only one device can be connected to the pad at a time. On a phone the page has
to stay open and on screen during the walk; it keeps the screen awake itself.

## Calories

The app uses the ACSM metabolic equations. Walking costs `0.1 + 1.8 x grade` ml
of oxygen per kg of body weight for every metre, running `0.2 + 0.9 x grade`
(the app blends from one to the other between 6 and 8 km/h), and a litre of
oxygen stands for 5 kcal. That gives the **active** kcal: what the walk cost on
top of resting. **Total** kcal add resting, 3.5 ml of oxygen per kg per minute.
Each walk stores both, next to the number the pad reports itself, with the
weight and incline they were worked out from.

The pad does not report its incline, so the app cannot see it. Pick the feet
setting you use (low, middle or high) under the controls; it defaults to the
highest one.

## Train

A **guided session** is a list of parts, each with a speed and a length. You
press **Start session**; from then on the app sets the belt speed for every
part, says each change 10 seconds ahead (spoken cues and beeps, which you can
turn off) and stops the belt at the end. The + and − buttons, the remote and
Stop keep working at any time, and you can skip a part or end the guidance.
The walk is logged as usual, with the name of the session.

**Goal plan.** Enter a distance, the time you want to do it in, the weekdays
you train on (2 to 5), and your level: the speed you can hold for 12 minutes.
The app recommends a number of weeks, which you can raise or lower, and builds
a plan:

- Every session is planned for one of your session days: the first one after
  the last session you did. The plan and the Walk view say when the next one is
  due (*Today*, *Tomorrow*, *Wed*) and flag one you missed (*Missed Wed*). A
  missed session stays next and the ones behind it move along, and a session
  you do early does not pull the next one forward. You can change the days of a
  running plan.

- Your level is turned into the pace you can hold over the goal distance with
  Riegel's formula (time grows with distance to the power 1.06).
- The recommended length assumes you get about 1.25% faster per week. That is a
  cautious rule of thumb, not a promise; with fewer weeks the app tells you how
  much faster per week that asks for.
- Three sessions a week is the default (guidelines advise 3 to 5 cardio days):
  intervals above goal-distance pace, a steady walk or run a little below it,
  and a long easy one. With 4 or 5 sessions the extra ones are easy.
- Every fourth week starts with the 12-minute test instead of intervals, and
  the paces of the remaining weeks run from the new level to the goal.
- After each session you say whether it was too easy, about right or too hard.
  A week that was mostly too hard is repeated; after a week that was all too
  easy the plan skips one ahead. A session you end before the halfway point
  stays on the plan. You can also add or remove a week yourself.
- The last week ends with the goal attempt: the distance at goal pace, timed.
  If it falls short, the plan adds two weeks and another attempt.

The pad limits what a goal can be: at its top speed of 8.0 km/h, 5 km takes
37:30. The app tells you when a goal is faster than the belt.

**12-minute test.** After a 3-minute warm-up you set the speed yourself and
cover as much distance as you can in 12 minutes (the protocol of the Cooper
test). The distance gives your level. At the pad's top speed the test cannot
tell how much fitter you are; the result says so. From the second test on, a
chart shows your level over time, with a dashed line at the level your goal
asks for.

**Calorie target.** Enter the active kcal you want to burn and the time you
have. The app works out the speed that does it on your incline setting, with a
2-minute cool-down inside that time, and runs it as a guided session that ends
when the calories are burned. If the target cannot be reached in that time, it
says what can.

**My workouts.** Build your own guided session: an optional warm-up, one or
more parts that are done a number of times, and an optional cool-down. Each part
has a name, a speed and a length in minutes or km. A part can also name an
incline setting. The feet can only be changed with the belt stopped, so where a
part names another setting than the one before it, the belt stops, the app
tells you which setting to use, and the session goes on when you press
**Continue session**. Each incline then gets its own walk in the log, which
keeps the calories right.

Your level, test results, plan, workouts, virtual route and journeys are synced
and backed up with the log.

## Year calendar and milestones

The **Dashboard** has a calendar of the last 12 months: one square per day, a
column per week, in a stronger colour for more minutes (1, 20, 40 and 60 minutes
are the steps). Hover or tap a square for the day's numbers.

**Milestones** are round numbers you have passed, with the walk that got you
there: kilometres, hours, walks and days in a row, plus finished routes and a
reached goal. Under them is the next one of each kind and how far along you are.

## Virtual routes

Pick a long route on the Dashboard and your logged kilometres move along it.
You choose the date from which walks count, so earlier walks can count too. The
card shows the route as a line with its places, the next place and how far it
is, and when you get to the end at the pace of your last 4 weeks. During a walk
the app says so when you reach a place.

| Route | Length | Footage |
|---|---|---|
| Dune trail, Kijkduin to Kwintsheul, Netherlands | 10 km | all of it |
| Dam tot Damloop, Amsterdam to Zaandam | 16.1 km | all of it |
| Marathon, on the course of the Rotterdam Marathon | 42.2 km | all of it |
| Hadrian's Wall Path, England | 135 km | all of it |
| West Highland Way, Scotland | 154 km | all of it |
| St Oswald's Way, England | 156 km | all of it |
| Vierdaagse of Nijmegen, 4 days of 40 km | 160 km | none |
| Elfstedentocht, Friesland | 199 km | none |
| Pieterpad, Netherlands | 506 km | none |
| Camino Francés, France and Spain | 780 km | 546 km |
| Your own distance | any | none |

*Footage* is what the immersive view can show of the route itself (see below).

The distances to the places are rounded to whole kilometres, from the routes'
own stage tables where they publish them (Pieterpad, West Highland Way,
Hadrian's Wall Path). Other sources differ by a few kilometres; the Camino in
particular is quoted between about 765 and 800 km.

## Journeys

A journey is a walk between places you choose yourself, along real streets.

**Plan it** in the **Journey** view. For each place, type an address, a name or
coordinates (`52.01170, 4.35920`), use your location, or tap the map. Drag a pin
to put it on the exact spot. Up to 8 places can be on one journey. The app shows
the walking route, its length, how long it takes at the pace of your last 10
walks, and all directions.

**Walk it** with **Start journey** or **Navigate**. The navigation view fills the
screen: the map tilted and seen from behind you, turning with you, with your
arrow moving along the route at the speed of the belt. On top is the next turn
and how far it is; below it the time and distance left, the time of arrival, and
the belt's −, +, Start and Stop. Guided-session cues and the stepping-off warning
show there too. The buttons on the map are for spoken directions (60 metres ahead
and at the turn), north on top, and the whole route. If you move the map
yourself, **Re-centre** brings it back to you.

- Your place on the journey is kept, so you can spread it over many walks.
  Everything you walk after you started the journey counts, also with the
  navigation closed. It counts for a virtual route at the same time.
- There is one journey at a time. Finished ones are listed with the milestones and
  in the Journey view, where you can walk them again or walk back.
- The directions are in English. The arrival time assumes the speed you walk at
  now, or your usual pace while the belt stands still or runs slowly.

### Street View next to the map

With a Google API key of your own, the navigation view shows Google Street View
beside the map (above it on an upright screen): the picture nearest to your place,
looking the way you walk. It changes about every 6 to 10 metres. Drag it to look
around; **Re-centre** looks ahead again. The button with the figure turns it on and
off.

To set it up, press that button or **Set up** in the Journey view:

1. In the [Google Maps console](https://console.cloud.google.com/google/maps-apis/),
   make a project with billing on and turn on the *Maps JavaScript API*.
2. Make an API key, restricted to that API and to the address of this page.
3. Paste it in the app. It is stored only in that browser, not in the sync or backup.

- **Terms.** Google's general terms do not allow Street View on the same screen as
  a map that is not Google's. Its
  [terms for the European Economic Area](https://cloud.google.com/terms/maps-platform/eea)
  do not have that rule, so the app asks you to confirm that your Google billing
  address is there.
- **Cost.** Google
  [charges for each panorama object](https://developers.google.com/maps/billing-and-pricing/sku-details/maps)
  a page makes, not for moving it. The app makes one per page load, when you use
  Street View. The first 5,000 a month are free, then it is $14 per 1,000 (price
  list of December 2026). A Google *Maps Demo Key* does not list Street View among
  its features.
- **Coverage.** Many footpaths have no pictures. Then the nearest one within
  30 metres is shown, which can be on a street next to yours, or a message.
- **Privacy.** While it is on, Google gets your place on the route.

### Where the routes and the map come from

The services behind the map are free, need no account, and work with
[OpenStreetMap](https://www.openstreetmap.org/copyright) data:

| Service | Gets | Limits |
|---|---|---|
| [Photon](https://photon.komoot.io/) by komoot: search and addresses | what you type, the points you tap, and roughly where the map is | for occasional use, no guarantees |
| [Valhalla](https://valhalla.openstreetmap.de/) server of FOSSGIS: walking routes | the places of the journey | 100 km per journey, fair use |
| [OpenFreeMap](https://openfreemap.org/): the map | which part of the map you look at | none |

The route and its directions are stored with your journey, so a service that does
not answer only stops you from planning a new one. Without the map pictures the
navigation view shows the route on an empty background.

## Immersive view

**Immersive view** (on the Walk view and on the route card) fills the screen
with real footage: videos that people filmed from their own eyes while they
walked or ran the route. It is made for a screen in front of the pad. The video
plays as fast as the belt runs, stands still when the belt stops, and is at the
place on the route where your kilometres are, so the next walk goes on where
this one ended. A strip under the picture has your place on the route, speed,
time, distance and calories, with +, −, Start and Stop, the guided-session cues
and the stepping-off warning. Nothing is laid over the picture.

The videos are on YouTube and are played from there with YouTube's own player,
so the view needs an internet connection, and YouTube may show advertising.
The makers:

| Route | Videos by | Filmed |
|---|---|---|
| West Highland Way | Scottish Walks & Beyond, 25 videos, 29 hours | walking |
| Camino Francés | Virtual Pilgrim, 23 of its 33 stages, 124 hours | walking |
| Hadrian's Wall Path | Run with Dr. Howey, 13 videos, 13 hours | running |
| St Oswald's Way | Run with Dr. Howey, 16 videos, 14 hours | running |
| Marathon | Virtual Runner's High, Rotterdam Marathon 2026 | running, in the race |
| Dam tot Damloop | Dutch Nature Running, the 2025 race | running, in the race |
| Dune trail | Virtual Runner's High | running |

- **How fast it plays.** The app knows how many kilometres each video covers
  and how long it lasts, and sets the playing speed to yours. YouTube plays
  between 0.25 and 2 times normal speed, in steps of 0.05, so the app moves
  between the two steps around your speed to stay at the right place. Footage
  that was filmed walking looks natural at walking speeds. Footage that was
  filmed running (about 11 to 13 km/h) plays slowed down, at about 0.4 times
  for a walk of 5 km/h, which is less smooth; under about 3 km/h it runs at
  the slowest speed and waits now and then.
- **Where a video is on the route.** Within a stage of a route the videos share
  the kilometres by their length, so between two places the picture can be a
  few hundred metres off. It is right again at the next place.
- **Routes without footage.** I found no footage that follows the Pieterpad,
  the Vierdaagse or the Elfstedentocht, and the Camino videos miss ten stages
  (Belorado to Burgos, Terradillos to Calzadilla de los Hermanillos, Astorga to
  Rabanal, and O Cebreiro to Pedrouzo). There, and without a route, the view
  shows **scenery**: the footage of one of the routes above, which you pick in
  the strip. Scenery goes on where you left it and starts again at its end.
  Your kilometres keep counting for your own route.
- **Sound** is off until you press **Sound**. Where the browser does not let a
  video start with sound, the app turns it off again and says so.
- A video that YouTube does not play (removed, or not allowed outside
  youtube.com) is skipped. After three in a row the view says so and offers
  **Try again**; the walk is logged as usual.

Leave the view with the × or by leaving full screen. To add or replace footage,
edit `FILMS` in `docs/index.html`: per route the stages, each with its videos
and their lengths in seconds.

## Stepping off

While the belt moves, the app watches the pad's step counter. When it stands
still for 12 seconds (you can change that in **Settings**), the app warns with
beeps and a message, and stops the belt 8 seconds later unless the steps come
back or you press **I am still walking**. In the first 20 seconds after the
belt starts there is no warning, so you have time to step on.

This depends on the pad counting real footsteps. The app only starts watching
once it has seen the pad's step count rise, and a pad that derives its steps
from the belt speed will never trigger it. If the pad misses your steps and you
press **I am still walking**, the next warning waits twice as long; after a
second false alarm the watch is off for the rest of that walk. It can be
switched off in **Settings**. Add `?demo` to the address and use *Step off the
belt* to see it work.

## MyFitnessPal

MyFitnessPal has no public API, so a web page cannot write to your diary. Each
walk shows the two numbers its exercise diary asks for, minutes and active kcal,
with a link to the diary and a tick box to keep track of what you entered. On
Android, MyFitnessPal does import cardio exercise that another app wrote to
Health Connect, but only a native Android app can write there.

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
Deleting or correcting a walk on one device reaches the others at their next
sync, and so do your details (weight, incline settings, weekly goal) and your
training plan. The plan is kept as a whole: the device that saved it last wins.

## Run it locally on Windows

`Start walking pad.cmd` serves `docs/` on `http://localhost:8765/` (this
computer only) and opens it in Edge or Chrome.

## How it works

Everything is in `docs/index.html`, except the map library: `docs/maplibre-gl.js`
and `.css` are an unchanged copy of [MapLibre GL JS](https://maplibre.org/) 5.24.2
(BSD licence, in `docs/maplibre-gl.LICENSE.txt`), without the source map line.
They are loaded when a map is shown for the first time.

| FTMS characteristic | Use |
|---|---|
| `0x2ACD` Treadmill Data (notify) | speed, distance, energy, elapsed time, steps |
| `0x2AD9` Control Point (write, indicate) | request control, start, stop/pause, set target speed |
| `0x2ADA` Machine Status (notify) | started, stopped, paused, target speed changed |
| `0x2AD4` Supported Speed Range (read) | minimum, maximum and step of the speed |
