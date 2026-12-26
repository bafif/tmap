# The encyclopedia

[Español](../es/enciclopedia.md)

The encyclopedia is what TellMAP puts on the map: the texts, the people, the events, the places and the history of each
region. It's filled in topic by topic, starting with what gets looked up most, and every fact says where it came from.

## What's there today

States and their borders come from Cliopatria and, where it doesn't reach, from 242 entities of the project's own. Each
one has its Wikipedia article, which the app shows as a summary in your language, or in the other one if there's no
article, and keeps for 30 days.

On top of that come the packages: one JSON file per topic in `data/enciclopedia/paquetes/`, plus `familias.json`, which
sorts religions, cultures and languages. Their regions cover 99.6 % of dry land. All of them have an estimated
population from 10,000 BC on, their own or counted inside another region, and nearly all have eras, religion, culture
and language as well. The full count is in [the coverage report](coverage.md), which is generated on its own.

| Topic | Years | Packages |
|---|---|---|
| A sample of eleven regions, from Mesopotamia to the Andes | 1760 BC to 1830 | `mundo` |
| Ancient Egypt, the pilot, with eras up to modern times | 3300 BC to 1820 | `egipto` |
| The Bronze Age around the world, from the cities of Sumer to Mycenae, the Indus and China | From 3400 BC until it ends in each region | fourteen: ten ending in `-en-el-bronce`, plus `sumer-y-acad`, `mesopotamia-del-segundo-milenio`, `egipto-arcaico-y-reino-antiguo` and `egipto-reino-medio-y-nuevo` |
| The Iron Age in the Near East, down to the fall of Babylon | 1200 to 539 BC | `asiria-y-babilonia-…`, `el-levante-…` and `anatolia-egipto-e-iran-en-la-edad-del-hierro` |
| The Celts, from their origins to what was written about them | 5500 BC to today | nine: `celtas-…`, `galos-y-galia`, `religion-celta` and `mundo-celta` |
| Medieval Europe, with an emphasis on the history of philosophy | 410 to 1500 | `edad-media` |
| The Holy Land: the scriptures, the expansion of Islam, the crusades seen from every side and the modern documents | 520 BC to today | `tierra-santa` |
| The Indigenous peoples of the Americas and their colonization | From the first settlement to independence | fourteen, from `poblamiento-de-america-y-artico` to `chile-colonial-y-araucania` |
| Argentina up to 1912, with its Indigenous peoples and its historiography | 740 to 1912 | seven, from `rio-de-la-plata-colonial` to `argentina-1862-1912` |
| Contemporary times: economics, political ideas, science, free culture, wars, letters and Argentina | 1770 to today | seven, such as `ideas-politicas` and `guerras-y-orden-mundial` |
| The 46 regions that complete the world | From the first known era to today | `regiones-del-mundo` |

The "Data" tab adds the series of the present-day country at each point (population, life expectancy, economy,
education) from 1800 on, and the population of each region, which `tools/enciclopedia/poblacion.py` builds from Our
World in Data. Where a specialist estimate exists, that one counts.

Everything is in Spanish and English. The English version is a machine translation, kept [in a separate
layer](../../data/enciclopedia/ESQUEMA.en.md#translations) per package; whatever isn't translated yet shows in Spanish.

## Four entry levels

| Level | What it is | Where it is |
|---|---|---|
| 0 | A state's name, years and territory | The whole world |
| 1 | The Wikipedia summary, live | Everything that has an article |
| 2 | Curated entry: eras, sources, people, events, population, religion, culture and language | The topics in the table |
| 3 | Extended entry: the full history by sections, with every paragraph cited and reviewed by a person | The editor and the validator accept it; the first one is on [the roadmap](../../ROADMAP.en.md) |

## How it's filled in

There are two paths, depending on whether a whole topic or a single entry is being added. In both,
`python3 tools/enciclopedia/validar.py` checks the result and the [editorial rules](#editorial-rules) are the same.

### A whole topic

1. It's written in the [compact format](../../tools/enciclopedia/compacto/FORMATO.en.md), plain text with one line or
   one block per entry.
2. `tools/enciclopedia/compacto/construir.py` turns it into a package and compares it with Wikipedia and Wikidata:
   titles, identifiers, coordinates, dates and reading links. It's corrected until the report comes out clean.
3. `validar.py` checks the package against [the schema](../../data/enciclopedia/ESQUEMA.en.md) and `cobertura.py`
   rebuilds the coverage report.
4. `tools/traduccion/enciclopedia.py` extracts what's left to translate and applies the translation.
5. Later on, the topic is revisited to complete what it's missing inside: the president or the battle that isn't there.
   [Gaps in what's been researched](gaps.md) explains how they're found.

### One entry, from what gets looked up

1. **The app notes what's missing.** Every time someone opens something without an entry, it's recorded in
   `user://pendientes.json` with the years looked up and how many times. It never leaves the computer. The most
   looked-up ones are listed in Settings → Encyclopedia. (On Linux, `user://` is
   `~/.local/share/godot/app_userdata/TellMAP/` in the installed version and `~/.local/share/TellMAP-codigo/` from
   source.)
2. **A program builds the draft.** `python3 tools/enciclopedia/borradores.py` takes the most looked-up items (`-n 3` by
   default; `--cola` for a copied list, `--wikidata Q12560` for one specific entity) and gathers the capital, the people
   and the dated events from Wikidata, the Wikipedia article by sections and the years from Cliopatria. It leaves it in
   `data/enciclopedia/paquetes/borradores/`, marked "sin revisar" (unreviewed).
3. **The long history is written, if it's going to have one.** Every paragraph says with `[n]` which source it comes
   from. `validar.py --borradores` rejects a section without a citation and a citation that isn't in the references.
4. **A person reviews it.** In the editor, "Drafts" shows each item next to its sources. Once "I checked every fact and
   every section against its sources" is ticked and it's approved, it moves to a package with the date and the note of
   the review. Without that, an extended entry doesn't pass the validator.

## The editor

It opens from Settings → "Open the encyclopedia editor", or with "Edit this entry" on any source, person, event, place
or region.

- **Forms** with the fields of the schema: years are written "-1274" or "1274 BC", and eras and reading links are rows
  you add and remove.
- **Coordinates with one click**: "Pick on the map" takes the next click; "Show" moves the map there.
- **Validation on save**: an error stops the save, and a warning, such as a source without a place of writing, is only
  shown.
- **The same file**: it saves into each item's package without touching the rest, and the map updates on its own.

From source, it writes to the project's files. In an installed version it saves copies in `user://enciclopedia/` (on
Windows, `%APPDATA%\Godot\app_userdata\TellMAP\enciclopedia\`), which are shown instead of the ones the app ships with;
to add those changes to the project, send those files. Our World in Data figures aren't edited: `poblacion.py` writes
them, and it's run again when the specialist estimates change.

## Editorial rules

They apply to everything that goes in, however it's written.

- **Nothing made up.** An uncertain date is marked `aprox` and lowers the `confianza`. A fact without a source isn't
  loaded.
- **What's uncertain looks different.** An approximate date carries "c.". For someone whose years are unknown, the
  narrowest span the sources allow is given; what only tradition tells, or only later texts, says so. A city whose site
  hasn't been identified goes at its estimated location, with a radius that covers the serious proposals.
- **Primary sources first**, in public domain or open access editions when they exist.
- **Documents before interpretations.** On disputed matters, what the documents show comes first and then, by name, who
  interprets it how and what the main criticism is. No adjectives of opinion, no propaganda from any side, and no
  official history taken as truth. A court ruling states the court, the date, what it decided, the sentences and whether
  it's final; if the convicted person calls it persecution, it says so.
- **Two coordinates per text**: where and when it was written, and which place and period it's about.
- **Estimates with their author and their range.** The figures given by ancient authors are testimony, not estimates.
- **The layers, always complete.** In every region that's been researched, every year has an era, a religion, a culture
  and a language. Where there's no record, the entry says just that; how, in [the gaps](gaps.md#layers-always-complete).
- **More than one tradition.** Each region's eras use its own periodization; the European one appears only as a global
  reference.
- **A single chronology per region** for ancient dates that are in dispute, so that a country's kings and events don't
  contradict each other. Egypt follows Shaw (2000); Mesopotamia, the middle chronology, and Assyria, the eponym list;
  the Hittite 13th century, Bryce; Israel and Judah, Thiele, anchored in the Assyrian synchronisms. Where there are no
  texts, the dates come from calibrated radiocarbon.
- **Clear licenses.** Whatever derives from Wikipedia inherits CC BY-SA 4.0 and is attributed.
