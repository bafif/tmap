<div align="center">

<img src="docs/logo/tellmap-icono.svg" width="96" alt="">

# TellMAP

**An atlas of history and its sources on an interactive map of space and time.**<br>
[Español](README.md) · [Site](https://bafif.github.io/tmap/) · [Install](#install) · [How to use it](#how-to-use-it)

</div>

You pick a year and a place, and TellMAP shows you who ruled there, who lived there, what was going on and what was
written. Borders shift with the timeline, from 3400 BC to today, and every text appears on the map where and when it was
written, with a link to read it. It's a free app for Linux, Windows and macOS, in English and Spanish.

A *tell* is the mound left by centuries of cities built one on top of another. It's the same here: you pick a place and
dig down through its layers.

<p align="center"><img src="docs/assets/portada.png" width="100%" alt="TellMAP in 1350 BC: Egypt selected, with the
side panel listing the sources written there at that time, such as the Amarna letters and the Great Hymn to the
Aten"></p>

## Why TellMAP

- **Borders with a backbone.** They come from
  [Cliopatria](https://github.com/Seshat-Global-History-Databank/cliopatria), from the Seshat Global History Databank:
  13,400 records reviewed by historians. Where it doesn't reach, as with the cities of Sumer or the Greek poleis, there
  are 242 outlines of the project's own that say which work they come from and how certain they are.
- **Every text in two places.** A source sits where and when it was written, and also in the place and period it's
  about. In Egypt in 1350 BC you find the *Great Hymn to the Aten*, written at Amarna at that very moment; Herodotus,
  who described Egypt nine centuries later, and the Egyptologists who studied it in the 20th century.
- **Sources first.** Every entry tells primary sources from studies, says how certain its date is and links to the full
  text on Wikisource, Perseus, Project Gutenberg or the Internet Archive when it's in the public domain.
- **Nothing made up.** Population figures are published estimates, with their author and range; the ones given by
  ancient authors are shown apart, as testimony. What isn't known is said to be unknown.
- **An encyclopedia you can check.** It's text files, one per topic, that anyone can read and that are edited with forms
  inside the app. A program compares each entry with Wikipedia and Wikidata and checks its dates, its links and its
  references. The long histories of each region are published only with every paragraph cited and after a person has
  reviewed them.
- **No accounts, no telemetry.** It runs on your computer. It goes online to ask Wikipedia and Pleiades for the summary
  of the entry you open, and to check GitHub for updates, which can be turned off in Settings.

## Install

On Linux and Windows, download the zip for your system from the [latest
release](https://github.com/bafif/tmap/releases/latest), unzip it and open the app: there's nothing to install.

| System | File |
|---|---|
| Linux | `TellMAP-<version>-linux-x86_64.zip` |
| Windows | `TellMAP-<version>-windows-x86_64.zip` |

On macOS, paste this into Terminal: it picks the Intel or Apple Silicon build by itself, puts it in Applications and
opens it right away ([why this way](docs/en/install.md#macos)).

```bash
curl -fsSL https://raw.githubusercontent.com/bafif/tmap/main/tools/instalar-macos.sh | bash
```

After that, when it opens and every hour, the app tells you if there's a new version and downloads nothing until you say
yes.

To run it from the source you need [Godot 4.7](https://godotengine.org/download):

```bash
git clone --depth 1 https://github.com/bafif/tmap.git
godot --path tmap
```

## How to use it

1. **Move the timeline** at the bottom: a click picks the year, dragging scrolls through it and the space bar lets time
   run.
2. **Click a place.** Its entry opens on the right, with the tabs "Summary", "History", "Sources", "People and events"
   and "Data".
3. **Open "Sources"**: what was written there and then, and what was written later about that place and time, with the
   link to read it.
4. **Change the mode** with the buttons at the top or the keys 1 to 5: political, terrain, religion, culture and
   language.

F1 opens the help with every shortcut. On a touchscreen, one finger moves the map and two zoom in or out.

## Status

- **Released version:** 0.3.7.
- **Linux:** tested with Vulkan and with OpenGL; the automatic test runs on every change.
- **macOS:** tested on an Intel Mac. On every release, the Terminal command is also tested on two of GitHub's Macs, an
  Intel one and an Apple Silicon one, and on the latter it's checked that it draws; it still needs using on a real Apple
  Silicon Mac.
- **Windows:** it passes the full test on Linux, under wine; it still needs using on a real Windows machine.
- **Touchscreens:** the automatic test covers the gestures; they still need trying on a real screen.
  There is no version for Android or iPad.
- **The encyclopedia:** some 16,600 entries on the Bronze and Iron Ages, the Celts, medieval Europe, the Holy Land, the
  Indigenous peoples of the Americas and their colonization, Argentina and the contemporary era, plus regions with their
  estimated population over almost all the land. The Bronze and Iron Ages of the whole world reach the app with the next
  version; what's covered and what's missing is in [the coverage report](docs/en/coverage.md).
- **What's next:** that version, 0.3.7, and wrapping up 0.3 with tests on more computers. After that, people from
  Wikidata and population grids, animated migrations and routes, a 3D view and a browser version. The details are in
  [the roadmap](ROADMAP.en.md).

## More documentation

To use it:

- [Install](docs/en/install.md): each system, the macOS installer, what to do if it looks wrong and running it from the
  source.
- [Updates](docs/en/updates.md): what updates itself and how it's published.
- [Versions](docs/en/versions.md) and [roadmap](ROADMAP.en.md): what each one brought and what's coming.

About what it shows:

- [The encyclopedia](docs/en/encyclopedia.md): what's in it, how it gets filled in, the editor and the editorial rules.
- [Coverage](docs/en/coverage.md): which regions, periods and data are covered, counted from the data.
- [Data and licenses](docs/en/data.md): where each piece of data comes from, how it's processed and its license.

To work on it:

- [How to work on TellMAP](docs/en/contributing.md): conventions, tests and [the bridge](tools/godot/README.en.md) to
  drive the app from the terminal.
- [How it works](docs/en/how-it-works.md): the map technique and where everything is.
- [Entry schema](data/enciclopedia/ESQUEMA.en.md) and [what's left to load](docs/en/encyclopedia-todo.md) in the
  encyclopedia.
- [Data pipeline](tools/pipeline/README.en.md): how the map and the borders are generated.
- [Storage and downloads](docs/en/storage.md): how much each thing weighs and how it will grow.

## Author

Made by **Bautista D. Fiori** ([LinkedIn](https://www.linkedin.com/in/b-d-fiori/) · [GitHub](https://github.com/bafif)).
If you want to use it for teaching, add sources from your field or help with the code, get in touch.

## License

The code is [AGPL-3.0-or-later](LICENSE): you may use, modify and share it; if you offer a modified version over a
network, you must offer its source code too. The project's own encyclopedia is CC BY-SA 4.0, and the rest of the data
keeps its own licenses ([Data and licenses](docs/en/data.md)): Cliopatria (CC BY 4.0), Natural Earth and NASA (public
domain), Wikipedia (CC BY-SA 4.0), Our World in Data (CC BY 4.0), Pleiades (CC BY 3.0) and the Cinzel and EB Garamond
typefaces (SIL Open Font License).
