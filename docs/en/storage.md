# Storage and downloads

[Español](../es/almacenamiento.md)

Today everything travels with the app: the map, the encyclopedia and the series by country are downloaded in a single
file and read from disk. What follows is the design for when that's no longer enough, because people from Wikidata or
population grids are added. It isn't built yet.

## How much it weighs

TellMAP doesn't store the texts. It stores each work's entry, with title, author, dates, place and a summary of its own,
and links to where to read it. The Wikipedia summary is requested when someone opens the entry. That's why what has to
be distributed is measured in tens or hundreds of MB, not terabytes.

| What | Today | When complete |
|---|---|---|
| Map: terrain, relief, units and borders | 28 MB | 25 to 60 MB |
| Encyclopedia: some 16,600 entries | 19 MB, plus 15 MB of the English translation | 15 to 150 MB |
| Series by country | 1 MB | 2 to 5 MB |
| Pleiades places | 1.5 MB, some 27,000 places | 2 MB |
| People from Wikidata, with date and place | — | 60 to 600 MB, depending on whether they're one or ten million |
| HYDE population grids | — | 30 MB at half a degree, 1 GB at 5 arc minutes |
| Texts for offline reading | — | Whatever each person chooses, one at a time |

Book scans, full Wikipedia dumps and high-resolution grids for every year stay at their original site, linked.

## The three layers

1. **The core, inside the app**, up to about 150 MB: the map, the encyclopedia, the series by country and an index of
   everything else, so that search and markers work offline.
2. **The tiles, on demand.** The bulky part will be cut by period and by macro-region, into compressed files of 50 to
   500 KB that are downloaded the first time they're needed. There will be about twelve macro-regions, such as Europe or
   the Near East, and the periods will be finer where there's more data: millennia before 1000 BC, centuries up to 1500,
   25-year stretches up to 1900 and decades from there on. The packages will still be the way to write the encyclopedia;
   the tiles are built when publishing.
3. **What's outside, live**: the Wikipedia summaries and the reading links, one at a time and when someone taps
   something.

## Where it's hosted

The main place is GitHub releases, which the updater already uses. They're free in a public repository, accept files of
up to 2 GB and don't limit the total or the traffic. [Internet Archive](https://archive.org) and
[Zenodo](https://zenodo.org), also free, will hold a permanent copy of each data release, and Zenodo gives it a DOI so
it can be cited as well. The manifest will carry both addresses for each file, and if GitHub doesn't answer, the app
will try the copy.

Google Drive doesn't work for this: it cuts off downloads of files in high demand, shows a warning before downloading
large ones and depends on a personal account.

## When something outside goes down

- **Reading links** have their copy in the Wayback Machine, in `data/enciclopedia/archivo.json`, and the app offers it
  with the "Copy" button. `tools/enciclopedia/enlaces.py` looks up the copy of new links, with `--guardar` it asks for
  the ones without one to be archived, and with `--comprobar` it lists the originals that are down. It's run by hand
  before each release.
- **Wikipedia:** if it doesn't answer, the project's own entry is still there, and the summary is kept from the first
  time on.
- **The source data** (Our World in Data, Cliopatria, Natural Earth) is never queried live: it's built once, as its
  licenses allow, and travels with the app.

## The rules for downloading

What bogs a computer down isn't the total size but downloading or processing a lot at once, for example while someone
drags the timeline. On-demand downloads will follow these rules:

1. Moving the year doesn't download anything. A download comes from an explicit gesture: choosing a place, opening an
   entry or asking for "Download this period".
2. What's being looked at can be fetched ahead only once the year holds still, at the lowest priority.
3. A single manager, with a priority queue and two requests at a time at most. It cancels what's no longer needed,
   retries with growing waits and respects each server's limit.
4. Reading and preparing a tile happens in a separate thread, and the result enters the map in small parts.
5. The downloads folder has a cap, 500 MB to start with, and deletes what's least used. Settings shows how much it takes
   up and lets you empty it.
6. What's been read takes up 64 MB of memory at most.
7. Every file is checked against its sha256, as the updater already does.
8. If something doesn't download, the panel says so and offers to retry; the rest of the app carries on.

## In what order

| Step | When | What |
|---|---|---|
| 0 | Done | The series by country are read only when the "Data" tab is opened, and on startup the app logs how much the encyclopedia weighs and how long it takes to open |
| 1 | It's next: the encyclopedia has passed 10 MB | Reading the packages in a separate thread, while the loading screen shows, with a compact index in memory |
| 2 | With people from Wikidata, or past 50 MB | The tiles, the download manager, the disk cap and its place in Settings |
| 3 | With the HYDE grids | The grid tiles and the copies on Internet Archive and Zenodo |
| 4 | Before 1.0 | Texts for offline reading |
