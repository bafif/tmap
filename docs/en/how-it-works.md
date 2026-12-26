# How it works

[Español](../es/como-esta-hecho.md)

TellMAP is a world map with a timeline from 3400 BC to today. Every place opens up its history: who ruled it, who lived
there, what happened and, above all, what was written. This page tells how it's built and why, for anyone who wants to
understand it or work on the code. For the latter, the guide is [how to work on TellMAP](contributing.md).

## Why Godot

The app is made with Godot 4, a free and lightweight game engine with good graphics in two and three dimensions that
exports to desktop and to the browser as well. Two other paths were evaluated. A web page has more mapping tools and can
be shared with a link, but achieving the look of a strategy game, with relief, water and curved names, takes much more
work. Unity and Unreal come with commercial licenses and are heavier than needed.

The big job isn't in the engine but in the data, and that's prepared beforehand, with Python.

## The map technique

It's the one used by grand strategy games, taken to 5,400 years:

1. **Units.** The world is divided into some 58,000 units, like the provinces in those games. They aren't a grid: they
   come from cutting organic cells along the real borders, so within each one the political history is the same. A
   texture stores, for each pixel, the number of its unit.
2. **History as changes.** For each unit, it's known in which year it changed owner and who it passed to: about a
   million changes in all. Moving the timeline applies them forward or backward. For a long jump, it starts from one of
   the 43 full snapshots of the world that are stored.
3. **A small table per year.** The state of a year is a texture 256 pixels wide, with one value per unit. Changing the
   year updates that table and doesn't redraw any polygon.
4. **The shader** (`shaders/mapa.gdshader`) crosses the units with the table and with a palette, and draws the rest: the
   terrain, the relief shading, the rivers, the coasts, the nautical chart lines on the water, the political color that
   fades as you zoom in, the selection and the paper grain.
5. **Curved names.** The axis and curvature of each territory are computed, and the app writes its name letter by letter
   along that curve.

The projection is Miller cylindrical, between 83° N and 57° S. It looks like the maps everyone knows without enlarging
northern lands as much as Mercator. The formula is in `tools/pipeline/comun.py` and in `scripts/nucleo/proyeccion.gd`;
if it changes, the data is generated again.

Where each piece of data comes from and what's done to it is in [Data and licenses](data.md).

## Where everything is

```
scripts/
  principal.gd          entry point: loading screen, sets up the map and the interface, automatic screenshots
  nucleo/               global state, map data, encyclopedia, Wikipedia, language, dates, updater
  mapa/                 the view with its camera and the layers of names, markers and Pleiades places
  interfaz/             top bar, timeline, side panel, legend, settings, help, editor and themes
shaders/                map, vignette and Pleiades dots
traducciones/           the interface texts in English
addons/tellmap_puente/  the bridge for driving the app and the editor from the terminal
data/mapa/              what the pipeline generates, plus the names, corrections and outlines reviewed by hand
data/enciclopedia/      the packages, their schema, their translation and the copies of the reading links
data/demografia/        Our World in Data series by country and present-day country of each unit
data/pleiades/          Pleiades ancient places and their join with the encyclopedia's
tools/pipeline/         physical base, units and borders, Wikidata and plates
tools/enciclopedia/     validation, coverage, gaps, population, drafts and compact format
tools/demografia/       download of the series by country
tools/pleiades/         download of the ancient places and their join with the encyclopedia
tools/traduccion/       interface texts, encyclopedia and document pairs
tools/actualizacion/    publishing and testing of updates
tools/godot/            the bridge, on the terminal side, and the automated test
tools/github/           roadmap to issues
raw_data/               original sources (GEBCO, Natural Earth, Blue Marble)
legado/                 the first attempt, with QGIS, as a reference
```

The interface is built in code and not in editor scenes. That way each visual theme is just a palette in
`scripts/interfaz/tema.gd`, it can be switched live, and adding another is a matter of copying one.

## Quality and performance

Settings offers four qualities: low, medium, high and ultra. They change texture resolution, relief, border detail,
waves and animated water. At high quality the map takes about 320 MB of video memory, and at low, about 110 MB.

On disk the map weighs about 28 MB, more than half of it relief. On Linux and Windows it draws with Vulkan (Forward+)
and on macOS with OpenGL (Compatibility); the renderer can be changed in Settings. How all this will grow without
becoming heavy is in [Storage and downloads](storage.md).

The 3D view is on [the roadmap](../../ROADMAP.en.md). The idea is to use a mesh with the real relief, which is already
in the pipeline, and project the flat map's same political texture on top, with its own water, clouds and particles.

## Seeing the map without opening the app

`tools/captura.sh` takes a screenshot without a monitor, useful for checking how something looks or for the README:

```bash
tools/captura.sh salida.png --anio=-1350 --lon=31 --lat=27.6 --zoom=1.2 --seleccionar --pestana=2
```

And `python3 tools/pipeline/lamina.py ANIO x0 y0 x1 y1 salida.png` draws a plate of any year without using Godot, like
[the world in AD 117](../assets/mundo_117.png).
