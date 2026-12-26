# Gaps in what has been researched

[Español](../es/huecos.md)

If a topic has ten of the twelve presidents of its period, two are missing. If it has half the battles of a war, the
others that are just as well known belong too. This page explains how those gaps are found and how they're filled.

## What a gap is

A gap is something that falls **inside** what a topic already covers, is **at least as notable** as what it has, and is
missing. What falls outside is an expansion, and it goes to [what's left in the encyclopedia](encyclopedia-todo.md).

What each package covers, its **scope**, is in [`alcances.json`](../../tools/enciclopedia/huecos/alcances.json):

- `desde` and `hasta`, the years;
- `regiones`, and `nucleo`, the regions where the topic actually happens rather than just appearing: candidates are
  searched there;
- `hechos` and `ocupaciones`, the event types and person roles the topic covers. In topics about ideas, which don't
  belong to one place, `ocupaciones` is left empty;
- `profundidad`, how well known the least known thing it includes is, measured in how many Wikipedias have an article on
  it.

The scope is set once, with `huecos.py alcances --fijar`, and corrected by hand against the package description. It's
never recomputed on its own: if every round lowered the bar, the search would never end. Going deeper into a topic is a
decision, and it's made by changing that file.

## Layers, always complete

Every researched region has four layers: the **era** (which state, dynasty or period rules), the **religion**, the
**culture** and the **language**. Every year that some topic researched there has an entry in all four, its own or one
from a region containing it, because a year without a layer is a hole in the map.

That's why a `capas` gap is always closed with an entry, never with `decidir`. When there's no record of what was there,
the entry says just that, with a `nota` on the evidence:

- **No texts:** the family that names what is known without claiming more ("Unknown pre-Indo-European languages"), the
  archaeological culture ("Bell Beaker") and prehistoric ritual practices. What ethnohistory or archaeology says is
  enough to name a culture without writing, like the Taíno before 1492.
- **No human population**, like Iceland before the Norse: an entry that says so, in all four layers.
- **A region that would cover another**, like Armenia after 1920 over eastern Turkey: it's split into subregions or the
  polygon is corrected, and the layer is filled there.

A family that doesn't exist yet is added in the batch's `familias-nuevas.json`. Demography isn't one of these layers: it
carries only published estimates.

## The detectors

`python3 tools/enciclopedia/huecos.py` runs them; with no arguments it shows its help. Three work offline:

| Detector | What it finds |
|---|---|
| `capas` | Researched years in which a region has no era, religion, culture or language |
| `tramos` | Stretches with no events or sources on the topic, between others that have them |
| `referencias` | Authors and works not linked to each other (these fix themselves), events without sources or coordinates, sources without a link or a place of writing |

The others query Wikidata, through [QLever](https://qlever.dev), and Wikipedia. They're turned on with `--red`:

| Detector | What it finds |
|---|---|
| `series` | Holders of an office between the first and the last the encyclopedia has |
| `sucesiones` | Missing links in a chain of events or works |
| `partes` | Parts of a set the topic has only halfway, like the battles of a war |
| `obras` | Works by authors who already have an entry |
| `candidatos` | Events and people on the topic, located in its regions and its years |

The first online run can take half an hour, because QLever slows down back-to-back requests. The next ones come from
`tools/enciclopedia/huecos/cache/`; to query again, delete that folder.

`informe` shows the high and medium priorities, and `--prioridad baja` shows everything. Every gap has a stable **key**
(`serie:Q12969145:Q254041`). Once filled, it disappears on its own. If it isn't going to be filled, it's recorded in
[`decisiones.json`](../../tools/enciclopedia/huecos/decisiones.json) with its reason:

    python3 tools/enciclopedia/huecos.py decidir <key> descartado "not on topic: …"
    python3 tools/enciclopedia/huecos.py decidir <key> sin-datos "no source gives the date"
    python3 tools/enciclopedia/huecos.py decidir --archivo decisiones.json   # [{"clave", "decision", "motivo"}]

A decision also applies to the keys that start with it: `serie:Q123` discards the whole series and
`candidato:<package>:personas`, every person candidate in a package.

## A round

Each round takes one or more whole packages, so that the topic ends up closed.

1. **Detect.** `huecos.py lotes <folder> --red --paquete P` writes one `.md` and one `.json` per package, grouped and
   with the key of each group.
2. **Fix the mechanical part** with `huecos.py arreglar --escribir`.
3. **Triage.** Before writing, whatever is off topic is discarded in bulk. A discard is one line; a badly chosen entry
   has to be written, reviewed and translated.
4. **Write**, in the [compact
   format](../../tools/enciclopedia/compacto/FORMATO.en.md#filling-gaps-in-an-existing-package) and in a folder outside
   the repo, one `huecos-<package>` topic per package. A batch of more than 60 gaps is split. Each one ends in a new
   entry, in a change to another (`parches.json`) or in a decision (`decisiones.json`), and it's built with
   `construir.py <folder> --tema huecos-<package>` until the report comes out clean.
5. **Review.** Someone who didn't write it checks it against the list and against the sources: factual errors, bias,
   badly closed gaps and reading links that don't lead to the text they claim.
6. **Apply** with `huecos.py aplicar <folder>/huecos-<package> <package> --escribir` and
   `huecos.py decidir --archivo …`, and run `validar.py` and `cobertura.py`. If two batches created the same id, nothing
   is written: the second one uses the first one's.
7. **Detect again.** What was tackled has to be gone. Whatever shows up new is the next round.

It goes on until the chosen packages have no gap left, of any priority, except the ones decided with a reason. A round
that closes nothing points to a problem, such as a scope that's too wide, and it's looked into before going on.

At the end, what's new is translated with `tools/traduccion/enciclopedia.py`, ancient places are joined with Pleiades
(`tools/pleiades/enlazar.py`), copies of the links are looked up (`tools/enciclopedia/enlaces.py`) and [the
tests](contributing.md#testing-and-seeing-your-changes) are run. What was done goes to [the versions](versions.md); what
ended up `sin-datos` and is worth looking for again, to [what's left](encyclopedia-todo.md).

## Criteria

The usual [editorial rules](encyclopedia.md#editorial-rules) apply. When filling gaps, these matter as well:

- **Wikidata suggests, it doesn't decide.** A candidate is a lead, because Wikidata makes mistakes too. Every fact is
  confirmed with the full article in both languages (`consultar.py texto <title>` and `texto <title> es`): the
  introduction sometimes contradicts the body. If they disagree, the primary source or the specialist literature wins,
  not the version repeated most.
- **What's already loaded gets corrected too.** If an old entry turns out to have an error, it gets a patch.
- **The order of the layers matters.** Without a majority entry, the map paints the first one in force, and a small
  region with layers covers the one that contains it. Before adding an entry, check what it's going to paint.
- **The same mold.** A gap is filled like its neighbors: if the package has one event per presidency, the missing one
  gets its own.
- **Extra finds aren't lost.** If they fall inside the scope, they go in; if they fall outside, they're noted in
  [what's left](encyclopedia-todo.md).
