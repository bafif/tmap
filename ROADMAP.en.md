# TellMAP roadmap

[Español](ROADMAP.md)

This is what comes next in TellMAP, in order. First, a small release, 0.3.7, with everything added to the encyclopedia
since November. Then 0.3 gets wrapped up, the complete desktop app: tested on ordinary computers and with at least one
region that has its long history, written from the sources. Only then come data by the thousands, movement and the 3D
view, which build on that.

What has already shipped is in [the versions](docs/en/versions.md). What's left to add to the encyclopedia, topic by
topic, is in [its own list](docs/en/encyclopedia-todo.md).

## The next release (0.3.7)

It brings every copy the Bronze and Iron Ages of the whole world, the project's own borders, and the religion, culture
and language layers in every year. The rest is about making the app nicer to use and easier to publish.

- [ ] Publish the data with the test in three parts. The encyclopedia has grown so much that it's better tested in
      stages, and that way new data reaches the installed copies on its own, without waiting for a release.
- [ ] A single majority per region and year. Where two majority religions, cultures or languages coexist, the region is
      split into subregions or the one that weighs more is chosen, and `validar.py` requires it from then on.
- [ ] Ask before dropping a half-edited entry. The editor's close button already asks; changing the language or the
      theme, closing the window and restarting to update should ask too.
- [ ] Always start. If the data brought by an update can't be read, the app goes back to the data it carries inside.
- [ ] Settings within reach on small screens. With an enlarged interface, the top bar shrinks so the button is always in
      sight.
- [ ] Sources and studies told apart by shape on the map as well, as they already are on the timeline.
- [ ] Export each release from its tag, and only once its tests have passed.
- [ ] Small touches. Esc closes the welcome screen and F1 doesn't open it twice, the last year viewed is saved on exit,
      the wheel doesn't scroll the timeline once it's zoomed in all the way, and the macOS installer keeps the previous
      app until the new one is ready.
- [ ] Clearer wording in the app. An article that doesn't exist no longer looks like a connection problem, the "Data"
      tab talks about the place and not about the map unit, the help lives in the app and not in a repository file, and
      requests to Wikipedia carry the version that makes them.
- [ ] Full credits inside the app: the license of each dataset with its link, Cliopatria's adaptation notice and Godot's
      license.

## Wrapping up 0.3

- [ ] Test it on more machines. It's tested on Linux and on an Intel Mac. Still to go: a real Windows machine (it passes
      the full test under wine), a Mac with Apple Silicon and one with a Radeon card, a laptop with integrated
      graphics and a touchscreen.
      `tools/probar-macos.sh` tests any Mac and leaves a report.
- [ ] The first extended entry. It's the full history of a region, by sections, with every paragraph cited and reviewed
      by a person. The format, the validator and the editor are ready.
- [ ] The Mac, on a par with the rest. Today the data updates itself there but the app doesn't: changing the executable
      invalidates the signature, so the whole `.app` has to be downloaded and swapped in one go. The `.dmg` also still
      has to be opened on a Mac; in the meantime, the Terminal installer doesn't depend on it.

## The encyclopedia

It keeps growing by topic, and each new topic reaches the installed copies as a data update.

- [ ] The contemporary era outside Europe, the United States and Argentina: Latin America in the 20th century, China
      after Mao, independent India, Africa after decolonization and Southeast Asia.
- [ ] More population estimates by specialists. Almost all of the current ones are for Europe and the Near East;
      everywhere else there's the per-country series. The candidates are in the to-do list.
- [ ] Where each layer comes from. The eras, religions, cultures and languages added first, most of them in Europe,
      don't yet say which entry or work they rest on. `validar.py` counts how many are left.
- [ ] The project's own outlines, against an atlas. They were drawn from the known sites and the works each one cites;
      the next step is to compare them with TAVO and with each region's atlases.
- [ ] Each country's religion today, with the Pew Research Center data for 2010 and 2020, in the "Current country"
      block.
- [ ] More texts to read. Look for legal editions of the sources without a link, and ask the Wayback Machine for a copy
      of the ones not archived yet.

## Open data at scale (0.4)

The 27,000 ancient places from Pleiades are already in. What follows multiplies the amount of data, so it goes along
with the work to keep the app opening fast; the design is in [Storage and downloads](docs/en/storage.md).

- [ ] People from Wikidata, with place and date of birth and death.
- [ ] Population by area, with the HYDE grids: how many people lived inside each region and not just in each country,
      with a margin of error, and a density mode on the map. The grids are downloaded by hand, because Utrecht
      University's server doesn't accept programs.
- [ ] States that depended on another one. Cliopatria records only 26 dependencies, so it takes a list of our own with
      its sources.
- [ ] Read the packages and the Pleiades places in the background, while the loading screen is showing.
- [ ] Download in parts what isn't needed from the start, with a cap on disk space.
- [ ] A permanent copy of each data release on the Internet Archive and Zenodo.
- [ ] Lighten what travels with the app: go field by field over what is packaged, what is used and what is better read
      later.

## Further ahead

- [ ] Movement (0.5). Migrations, trade routes, campaigns and religions as they spread, as arrows and particles on the
      map. Pleiades' ancient rivers and roads would come in here, drawn as lines.
- [ ] 3D view (0.6), with relief, water and clouds, and the same information as the flat map. It has to look good with
      OpenGL too, which is what Macs use.
- [ ] Open to everyone (1.0). A browser version, a guide so other people can add packages, and a review of the data by
      specialists in each period.
