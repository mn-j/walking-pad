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
- **Race**: during a walk the app says how far ahead or behind you are against
  an earlier walk (see below).
- **Place cards**: when you reach a place on your route, a photo and a few
  lines about it from Wikipedia (see below).
- **Floating window**: the speed and the buttons in a small window that stays
  on top of your other windows (see below).
- A reminder to lubricate the belt after a number of hours of walking, which
  you set in **Settings**.
- The app opens without an internet connection once you have opened it online
  (see below).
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

**Calendar file.** A plan with session days has **Download calendar file**: the
sessions that are left as events at the time of day you pick, each with a
reminder 30 minutes ahead. Open the file on your phone or computer to import it
into your calendar; a web page cannot remind you when it is closed, and a
calendar can. The file is a snapshot. When the plan moves (a missed session, a
repeated week), download it again: the events keep their identity, so a
calendar that supports it updates them instead of adding them twice.

Your level, test results, plan, workouts, virtual route and journeys are synced
and backed up with the log.

## Race

During a walk a line under the numbers says how you stand against an earlier
walk at the same time into the walk: *120 m ahead of your walk of 2 Dec*. The
same line is under the footage in the immersive view and in the floating
window, and when the walk is saved the app says how the race ended.

- **Which walk.** By default your fastest walk of 10 minutes or more.
  **Settings** changes that to your last walk, or to nothing. A walk in the log
  has **Race against this walk**, which pins that one. In a guided session you
  race your fastest go at the same session, if there is one.
- **How it is compared.** The earlier walk's speed curve gives the distance it
  had covered after each second of walking; time the belt stood still is left
  out on both sides. The curve is saved as a sketch (a point every 15 seconds
  or at a change of speed), so the gap can be some metres off during the walk.
  The walk's total time and distance are exact.
- When you walk longer than the earlier walk lasted, the line says how far you
  are past its end.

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

**City walks** are routes too. Each is one long walking tour, filmed at walking
pace, so the footage plays at about normal speed when you walk 4 km/h:

| City walk | Length | Places |
|---|---|---|
| Tokyo: Asakusa, Akihabara, Shibuya, Harajuku, Shinjuku, Ginza | 14.2 km | 14 |
| Rome: Spanish Steps to the Colosseum | 15.4 km | 12 |
| Central Park, New York: the ten-mile loop | 16.1 km | 14 |
| London: the Tower, West End, Westminster, the parks, Camden, the City | 18.9 km | 19 |
| Amsterdam: the old centre from Centraal station and back | 21.6 km | 13 |
| Paris: Rue Mouffetard to the Eiffel Tower | 22.6 km | 15 |

The makers of these videos give no distance, except for Central Park. For the
others the length is my estimate: the video's running time at 4 km/h. The
places are chapters of the video, at the kilometre that goes with their time in
it. The Tokyo and London tours jump between districts, so they are a string of
walks more than one line on the map.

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
walks, about how many active calories that burns, and all directions. The calories
use your weight and the incline setting shown under the route, which is the same
setting as on the Walk view. Up to 6 km/h they hardly depend on the speed; jogging
burns more.

**Walk it** with **Start journey** or **Navigate**. The navigation view fills the
screen: the map tilted and seen from behind you, turning with you, with your
arrow moving along the route at the speed of the belt. On top is the next turn
and how far it is; below it the time and distance left, the time of arrival, and
the belt's −, +, Start and Stop. Guided-session cues and the stepping-off warning
show there too. The buttons on the map are for spoken directions (60 metres ahead
and at the turn), north on top, and the whole route. If you move the map
yourself, **Re-centre** brings it back to you.

**Street photos** show next to the map (above it on an upright screen): real photos
taken close to your place, looking the way you walk, that change as you go. In a
360° photo, drag to look around. Where a stretch has no photos the map fills the
screen. The camera button turns them off and on. They come from
[Panoramax](https://panoramax.fr/), an open collection that people and cities add
to. It is free and needs no account, but it does not cover every street. The Journey
view tells how much of your route has photos. Measured in December 2026 on one route
per city: Lyon 100%, Amsterdam 93%, Paris 86%, Delft 56%, London 1%.

**Mapillary** can fill the gaps. It has street photos from all over the world and is
free, but it needs a free account and a token: press **Add Mapillary** in the Journey
view and follow the steps. The app checks the token before it saves it. The token
stays in that browser, not in the sync or the backup. Mapillary photos show only
where Panoramax has none.

- Your place on the journey is kept, so you can spread it over many walks.
  Everything you walk after you started the journey counts, also with the
  navigation closed. It counts for a virtual route at the same time.
- There is one journey at a time. Finished ones are listed with the milestones and
  in the Journey view, where you can walk them again or walk back.
- The directions are in English. The arrival time assumes the speed you walk at
  now, or your usual pace while the belt stands still or runs slowly.

The services behind it are free. Only Mapillary, which you can leave out, needs an
account. The first three work with
[OpenStreetMap](https://www.openstreetmap.org/copyright) data:

| Service | Gets | Limits |
|---|---|---|
| [Photon](https://photon.komoot.io/) by komoot: search and addresses | what you type, the points you tap, and roughly where the map is | for occasional use, no guarantees |
| [Valhalla](https://valhalla.openstreetmap.de/) server of FOSSGIS: walking routes | the places of the journey | 100 km per journey, fair use |
| [OpenFreeMap](https://openfreemap.org/): the map | which part of the map you look at | none |
| [Panoramax](https://panoramax.fr/) and the servers of its members: street photos | which areas (about 750 m wide) your route goes through, and which photos you see | meant for occasional use; on a large screen roughly 200 MB per km where 360° photos are sharp, much less on a phone |
| [Mapillary](https://www.mapillary.com/) (Meta), only with your token: street photos in the gaps | which areas (about 1.5 km wide) your route goes through, and which photos you see | far above what one person uses |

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
| Tokyo | HP Walking Tours, 3.5 hours | walking |
| Rome | Prowalk Tours, 3.8 hours | walking |
| Central Park | Prowalk Tours, 3.8 hours | walking |
| London | HP Walking Tours, 4.7 hours | walking |
| Amsterdam | Prowalk Tours, 5.4 hours | walking |
| Paris | Prowalk Tours, 5.6 hours | walking |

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
and their lengths in seconds. `ROUTES` has the places: kilometre, name and
Wikipedia article.

## Place cards

When your kilometres reach a place on your route, the app shows a card with a
photo and the first two sentences of the place's article on the English
Wikipedia. On the Walk view the card stays until you close it; in the immersive
view it sits under the footage for a minute and a half. The list of places on
the route card has **About** for every place with an article.

- The app asks Wikipedia for the article when you reach the place, so Wikipedia
  sees that request. Answers are kept in the browser for two months, which also
  makes them work without a connection the second time.
- **Settings** turns the cards off, and can have the lines read aloud.
- I matched every place to its article by hand and checked that each one
  exists. A few have none and get no card: Inveroran, Swolgen, Strabeek, the
  end of the Central Park loop, and the *Halfway* and kilometre marks.
  Wikipedia can change or move an article; a card that fails is skipped.

## Floating window

**Floating window** (under the controls, in Chrome and Edge on a computer)
opens a small window that stays on top of everything else: the speed, time,
distance and calories, +, −, Start, Pause and Stop, the part of a guided
session you are in, the race, and the stepping-off warning. The arrow keys and
Esc work in it. The page itself has to stay open; it may be behind other
windows or minimised. Phones and other browsers do not have this kind of
window, and the button is hidden there.

## Belt care

A walking pad's belt needs silicone oil now and then. The app adds up the hours
you walk and, after the number you set in **Settings**, shows *Time to
lubricate the belt* on the Walk view until you press **Done**. The count starts
at the first walk in the log, or at the day you last pressed Done. The default
of 30 hours is a common figure for small pads and not from this pad's manual,
which I could not find online: put in what your manual says.

## Without internet

After one visit with a connection the browser keeps a copy of the app, so it
opens, connects to the pad and logs walks without internet. Online it always
loads the newest version first. What does need a connection: the footage of the
immersive view, new place cards, and sync, which catches up when you are back
online.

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
sync, and so do your details and settings (weight, incline settings, weekly
goal, race, place cards, belt care) and your training plan. The plan is kept as a whole: the device that saved it last wins.

## Run it locally on Windows

`Start walking pad.cmd` serves `docs/` on `http://localhost:8765/` (this
computer only) and opens it in Edge or Chrome.

## How it works

Everything is in `docs/index.html`, except two things. `docs/sw.js` is the few lines
that keep the copy for use without internet. `docs/maplibre-gl.js` and `.css` are an
unchanged copy of the map library [MapLibre GL JS](https://maplibre.org/) 5.24.2
(BSD licence, in `docs/maplibre-gl.LICENSE.txt`), without the source map line; they
are loaded when a map is shown for the first time.

| FTMS characteristic | Use |
|---|---|
| `0x2ACD` Treadmill Data (notify) | speed, distance, energy, elapsed time, steps |
| `0x2AD9` Control Point (write, indicate) | request control, start, stop/pause, set target speed |
| `0x2ADA` Machine Status (notify) | started, stopped, paused, target speed changed |
| `0x2AD4` Supported Speed Range (read) | minimum, maximum and step of the speed |
