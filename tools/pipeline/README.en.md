# Data pipeline

[Español](README.md)

Builds `data/mapa/` from the source data. The output is already in the repo: you only need to run it to change the
resolution, the projection or the Cliopatria version.

## Requirements

- Python 3.11 or newer, with `numpy` and `Pillow` (with WebP support). Nothing else: the shapefiles and the GeoJSON
  are read with custom code.
- `curl` (for Wikidata).
- About 3 GB of free memory. Step 2 takes ~25 minutes on a desktop CPU.

## Steps

```bash
cd tools/pipeline
python3 p0_descargar.py      # downloads Cliopatria to cache/ (46 MB compressed)
python3 p1_base.py           # land, relief, coastlines, rivers and color → terreno.webp, relieve.png
python3 p2_politico.py       # units, borders and political history       → unidades.bin, politico.json, politico.bin
python3 p2b_colores.py       # entity colors                              → politico.json
python3 p3_wikidata.py       # Spanish Wikipedia titles                   → wikidata_es.json
python3 p4_paises.py         # present-day country of each unit           → ../../data/demografia/unidades_pais.bin
python3 vista_previa.py -1350 /tmp/egipto.png 3600 1100 5600 2300   # check a year without opening Godot
```

Step 0 downloads a pinned Cliopatria version (0.2.1): another one changes the borders and the names that
`nombres_es.json` and `correcciones.json` revise. `p2_politico.py --salida <folder>` writes to another folder instead
of `data/mapa/`, to compare before replacing.

Step 2 renumbers the units every time it runs: afterwards you have to check that `data/mapa/nombres_es.json` still
covers every entity (the keys are the Cliopatria names, so they don't depend on the units).

You also have to rerun step 4, which assigns each unit to its present-day country for the per-country series
(`tools/demografia/series.py`).

## Own entities

Before 1200 BC Cliopatria has few entities, at the scale of centuries (Sumer as a single block, nothing in Syria, the
Levant or Anatolia before the Hittites). `data/mapa/entidades_propias.json`, reviewed by hand, adds the missing ones:
step 2 adds them to the Cliopatria records and, where they overlap, the own entity wins; the label of the Cliopatria
entity goes on what is left. Between two own entities in the same year the smaller one wins, so a vassal inside a
hegemony shows as itself.

One entry per entity:

- `nombre`: in English. If it is the name of a Cliopatria entity ("Babylonia", "Hittites"), its stages are added to
  that entity; if it is new, it needs its Spanish name in `nombres_es.json`.
- `wikipedia` (title of the English article) and `wikidata`.
- `etapas`, not overlapping: `desde` and `hasta` (inclusive); `etapa` and `etapa_en`, which period it is; `capital`
  and `sitios` (`[name, lon, lat]`), the points that support the outline, which must fall inside; `poligonos`,
  `[lon, lat]` rings, not closed; `fuente` (the atlas, map or paper the outline comes from) and `url` if there is one;
  `nota` and `nota_en`, how certain the outline is and what is doubtful.

The outline is the area the entity controlled with evidence (the city and its territory, the sites that depended on
it according to the texts, the reach of a conquest); where control is doubtful it falls short and the note says so.
The map has pixels of about 5 km and merges pieces smaller than about 600 km²: an outline smaller than ~1000 km² may
not show.

When a Cliopatria record is wrong at the root (for example, an outline that is not that entity's), adding stages on
top is not enough: it goes in the `descartados` list, with `nombre`, `desde` and `hasta` exactly as in Cliopatria and
the reason in `por_que` and `por_que_en`, and step 2 does not use it. If a discarded entry matches no record, step 2
stops. What it no longer covers is replaced with own stages. Cliopatria's errors are reported to it.

`python3 entidades_propias.py` validates it (it runs in CI): years in order and within range, non-overlapping
stages, simple polygons, capital and sites inside the outline, links, source and note in both languages, and the
Spanish name. With `--resumen` it lists the entities with their stages and area. After changing it, steps 2, 2b and 4
have to be redone. The entity card in the app shows its stages with their source and note.

## Formats

- `unidades.bin`: zlib-compressed raw RG8 image, 8192 × 4016; unit = R + 256 × G (0 = water).
- `politico.json`: projection, list of entities (`n` name, `c` color, `a`–`b` years, `w` Wikipedia, `d` Wikidata,
  `s` Seshat, `m` member of, `f` own stages: `[desde, hasta, etapa, fuente, url, nota, etapa_en, nota_en]`), labels (`desde, hasta, entidad, cx, cy, ángulo, largo, a, b, c, grosor`) and the index
  of `politico.bin`.
- `politico.bin`: zlib-compressed little-endian arrays (center and size of each unit, year/unit/before/after events
  and full ownership snapshots).
- `relieve.png`: R shading (128 = flat), G signed distance to the coast (128 = coastline, 4 values per pixel,
  positive on water), B rivers, A distance out to sea. The G channel comes from the Natural Earth polygons, with
  sub-pixel precision and a minimum width of 1.5 px for narrow land (`costa.py`, which `p1_base.py` uses);
  `python3 costa.py` rewrites it alone, without redoing the rest (one minute).

Godot doesn't import anything from `data/mapa/` (it has a `.gdignore`): the app reads it directly at startup.
