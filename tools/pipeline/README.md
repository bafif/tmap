# Pipeline de datos

[English](README.en.md)

Genera `data/mapa/` a partir de los datos originales. Los resultados ya están en el repo: solo hace falta correrlo para
cambiar la resolución, la proyección o la versión de Cliopatria.

## Requisitos

- Python 3.11 o más nuevo, con `numpy` y `Pillow` (con soporte WebP). Nada más: los shapefiles y el GeoJSON se leen
  con código propio.
- `curl` (para Wikidata).
- Unos 3 GB de memoria libre. El paso 2 tarda ~25 minutos en una CPU de escritorio.

## Pasos

```bash
cd tools/pipeline
python3 p0_descargar.py      # baja Cliopatria a cache/ (46 MB comprimido)
python3 p1_base.py           # tierra, relieve, costas, ríos y color   → terreno.webp, relieve.png
python3 p2_politico.py       # unidades, fronteras e historia política → unidades.bin, politico.json, politico.bin
python3 p2b_colores.py       # colores de las entidades               → politico.json
python3 p3_wikidata.py       # títulos de Wikipedia en español        → wikidata_es.json
python3 p4_paises.py         # país actual de cada unidad             → ../../data/demografia/unidades_pais.bin
python3 vista_previa.py -1350 /tmp/egipto.png 3600 1100 5600 2300   # revisar un año sin abrir Godot
```

El paso 0 baja una versión fija de Cliopatria (la 0.2.1): con otra cambian las fronteras y los nombres que revisan
`nombres_es.json` y `correcciones.json`. `p2_politico.py --salida <carpeta>` escribe en otra carpeta en vez de
`data/mapa/`, para comparar antes de reemplazar.

El paso 2 cambia los números de las unidades cada vez que se corre: después hay que revisar que
`data/mapa/nombres_es.json` siga cubriendo todas las entidades (las claves son los nombres de Cliopatria, así que no
dependen de las unidades).

También hay que volver a correr el paso 4, que asigna cada unidad a su país actual para las series por país
(`tools/demografia/series.py`).

## Entidades propias

Antes del 1200 a. C. Cliopatria tiene pocas entidades y a escala de siglos (Sumer como un solo bloque, nada en Siria,
el Levante ni Anatolia antes de los hititas). `data/mapa/entidades_propias.json`, revisado a mano, suma las que
faltan: el paso 2 las agrega a los registros de Cliopatria y, donde se pisan, gana la propia; la etiqueta de la
entidad de Cliopatria va sobre lo que le queda. Entre dos propias del mismo año gana la más chica, para que un
vasallo dentro de una hegemonía se vea como él mismo.

Una entrada por entidad:

- `nombre`: en inglés. Si es el de una entidad de Cliopatria («Babylonia», «Hittites»), sus etapas se suman a esa
  entidad; si es nuevo, necesita su español en `nombres_es.json`.
- `wikipedia` (título del artículo en inglés) y `wikidata`.
- `etapas`, sin superponerse: `desde` y `hasta` (incluido); `etapa` y `etapa_en`, qué momento es; `capital` y
  `sitios` (`[nombre, lon, lat]`), los puntos que sostienen el contorno, que tienen que caer adentro; `poligonos`,
  anillos `[lon, lat]` sin cerrar; `fuente` (el atlas, mapa o artículo del que sale el contorno) y `url` si la hay;
  `nota` y `nota_en`, qué tan seguro es el contorno y qué es dudoso.

El contorno es el área que la entidad controlaba con respaldo (la ciudad y su territorio, los sitios que dependían de
ella según los textos, el alcance de una conquista); donde el control es dudoso se queda corto y la nota lo dice. El
mapa tiene píxeles de unos 5 km y funde los pedazos de menos de unos 600 km²: un contorno más chico que ~1000 km²
puede no verse.

Cuando un registro de Cliopatria está mal de raíz (por ejemplo, un contorno que no es el de esa entidad), sumarle
etapas encima no alcanza: va en la lista `descartados`, con `nombre`, `desde` y `hasta` tal como están en Cliopatria
y el motivo en `por_que` y `por_que_en`, y el paso 2 no lo usa. Si un descartado no coincide con ningún registro, el
paso 2 se detiene. Lo que deja de cubrir se reemplaza con etapas propias. Los errores de Cliopatria se le reportan.

`python3 entidades_propias.py` lo valida (corre en el CI): años en orden y dentro del rango, etapas sin superponerse,
polígonos simples, capital y sitios dentro del contorno, enlaces, fuente y nota en los dos idiomas, y el nombre en
español. Con `--resumen` lista las entidades con sus etapas y su área. Después de cambiarlo hay que rehacer los pasos
2, 2b y 4. La ficha de la entidad en la app muestra sus etapas con la fuente y la nota.

## Formatos

- `unidades.bin`: zlib de una imagen cruda RG8 de 8192 × 4016; unidad = R + 256 × G (0 = agua).
- `politico.json`: proyección, lista de entidades (`n` nombre, `c` color, `a`–`b` años, `w` Wikipedia, `d` Wikidata,
  `s` Seshat, `m` miembro de, `f` etapas propias: `[desde, hasta, etapa, fuente, url, nota, etapa_en, nota_en]`),
  etiquetas (`desde, hasta, entidad, cx, cy, ángulo, largo, a, b, c, grosor`) y el índice
  de `politico.bin`.
- `politico.bin`: zlib de arrays little-endian (centro y tamaño de cada unidad, eventos año/unidad/antes/después y
  fotos completas de dueños).
- `relieve.png`: R sombreado (128 = llano), G distancia con signo a la costa (128 = costa, 4 valores por píxel,
  positiva en el agua), B ríos, A distancia mar adentro. El canal G sale de los polígonos de Natural Earth, con
  precisión por debajo del píxel y un ancho mínimo de 1,5 px para la tierra angosta (`costa.py`, que `p1_base.py`
  usa); `python3 costa.py` lo reescribe solo, sin rehacer el resto (un minuto).

Godot no importa nada de `data/mapa/` (tiene `.gdignore`): la app lo lee directo al arrancar.
