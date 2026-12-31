# TellMAP's versions

[Español](../es/versiones.md)

What each version brought and why it was decided that way. What comes next is in [the roadmap](../../ROADMAP.en.md).

The encyclopedia moves on its own: new topics arrive as data updates, without waiting for an app release. That's why
they're listed here with the first version that shows them. What each topic covers is in [the
encyclopedia](encyclopedia.md#whats-there-today).

## Since 0.3.7

Every change that passes the tests is released by itself, with the next number.

- The first time, the app offers to read the computer's specs and sets the graphics quality that suits it; it can also be
  chosen by hand. What it reads stays there.
- If the map moves slowly, it offers to lower the quality one step. It asks only once.
- The welcome screen opens on four moments with plenty to read: Egypt in 1350 BC, Rome in 44 BC, Tenochtitlan in 1519
  and Buenos Aires in 1810. Esc closes it.
- With the timeline zoomed in all the way, zooming further no longer shifts it, and moving the mouse over it costs less.
- Somalia, Djibouti and the Ogaden are a region of their own within the Horn of Africa, because their religious history
  is a different one: the map painted them with Ethiopian Christianity. In the Maghreb, Arabic becomes the majority
  language around 1400, with the date marked as an estimate.
- After downloading a new map, population data stays with the map on screen until the app restarts.

## 0.3.7 (December 27, 2026)

- The Bronze and Iron Ages of the rest of the world: Europe, the steppe, Iran and the Indus, East Asia, Oceania, Africa
  and the Americas, and the Near East down to the fall of Babylon in 539 BC.
- The project's own borders where Cliopatria doesn't reach, from the cities of Sumer to the Greek poleis and the early
  Maya kingdoms. There are 242 entities, and each entry shows its stages with their source and how certain the outline
  is. Where control is doubtful, the outline stops short. An archaeological culture with no documented state, like Nazca
  or Paracas, isn't drawn as a kingdom.
- Eras, religion, culture and language in every region, from 3400 BC to today. Where nobody knows what was there, the
  entry says so; uninhabited lands carry "No human population".
- What's uncertain looks different. Someone with no known years carries the narrowest span the sources allow, and a city
  whose site hasn't been identified goes at its estimated location, with a dotted circle and the proposed sites.
- On the timeline, studies carry a dashed tick, so it doesn't depend on color. The hatching of areas with no political
  entity stands out a little more.
- Wikipedia pictures are recognized even when their address carries parameters, and typing in the search box leaves the
  map still.
- The editor and the updater write alongside, check, and only then replace. On Windows, if the replacement can't be
  made, the previous version stays.

## 0.3.6 (November 17, 2026)

- macOS installs with a Terminal command, which picks the Intel or Apple Silicon build and opens it on the first try.
  There's a `.dmg` and a zip per processor, half the size of the universal one.
- The 27,279 ancient places from [Pleiades](https://pleiades.stoa.org), each one while it's attested. They're read only
  when zooming into the map or searching, and they're joined with the encyclopedia's through their Wikidata identifier.
- Nothing shows up on the map before its time: people are where they worked only in those years, events appear in their
  own year and every place has a founding date.
- Clicking a group of markers opens the list of what's inside.
- Every reading link has a "Copy" button next to it that leads to the Wayback Machine.
- The update banner sits above everything and the check repeats every hour. The timeline is scrolled by dragging, and
  the map also works with a finger.
- The logo: the compass rose.

In the encyclopedia, the Celts and the Indigenous peoples of the Americas with their colonization. Later, as data
updates, came the Bronze Age of Egypt, Mesopotamia, Anatolia, the Levant and the Aegean, and a source for every event.

## 0.3.5 (November 11, 2026)

- TellMAP speaks Spanish and English: it picks the computer's language and it can be changed in Settings. The
  encyclopedia's translation goes in a separate layer per package, with the fingerprint of the Spanish text, so an
  outdated translation is detected on its own.
- Coastlines are sharp up close, because the distance comes from Natural Earth's polygons and not from the pixels.
- The editor covers the whole region: religions, cultures, languages and population.
- If a new version arrives of a package you edited, the app offers to merge the changes or discard yours.
- Argentina up to 1912, in seven topics of the encyclopedia.

## 0.3.4 (November 10, 2026)

- macOS draws with OpenGL, because the renderer used on the other systems didn't show the map on an Intel Mac.
- The rendering engine can be chosen in Settings. If nobody confirms within 20 seconds that it looks right, it goes back
  to the previous one.
- The "Current country" block in the "Data" tab brings the Our World in Data series since 1800.
- The contemporary era, in seven topics of the encyclopedia.

## 0.3.3 (November 10, 2026)

- The app asks before updating, so nothing is downloaded without permission.

## 0.3.2 (November 10, 2026)

- First version for macOS, ad hoc signed and not notarized. There the data updates itself and the app doesn't, because
  changing the executable invalidates the signature.
- A region's religions, cultures and languages carry the date from which there's a record.

## 0.3.1 (November 10, 2026)

- [Automatic updates](updates.md): the new version is downloaded, verified and replaces the executable. If only the data
  changed, only what changed is downloaded.
- Medieval Europe, the Holy Land and the regions that complete the whole world, with their estimated population.
- The [coverage report](coverage.md), which is generated from the data.

## 0.3.0 (November 7, 2026)

It also brings what was planned for 0.2, which had no release of its own.

- An encyclopedia editor inside the app, with forms, coordinates with a click on the map and validation on save.
- A queue of what gets looked up and has no entry yet, which stays on the computer, and drafts built from Wikipedia and
  Wikidata for what's looked up most.
- The format of extended entries: every section cites its sources and none passes the validator without a person's
  review.
- Everything you see can be clicked: religions, cultures, languages, entities, the legend, the data and the timeline.
- In layer modes, what belonged to a state that year is painted solid and the rest hatched. The limits come from
  Cliopatria and not from Natural Earth, because today's borders say nothing about the era.
- Keyboard shortcuts, full use without a mouse, a high contrast theme and single-file executables for Linux and Windows.

## 0.1.0 (November 6, 2026)

- The 2D map, with relief, rivers, names that follow the shape of the territory and borders from 3400 BC to 2024.
- The timeline, the side panel with five tabs and live Wikipedia summaries.
- The pilot encyclopedia, with ancient Egypt and a sample of eleven regions.
- Three visual themes and four quality levels.
