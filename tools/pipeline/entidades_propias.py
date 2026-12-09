"""Entidades políticas propias: las que Cliopatria no tiene o tiene como un solo bloque.

`data/mapa/entidades_propias.json` se revisa a mano, como `correcciones.json`: una entrada por entidad, con sus etapas
(años, contorno, fuente y nota). `p2_politico.py` las suma a los registros de Cliopatria y, donde se pisan, gana la
propia; entre dos propias que se pisan en el mismo año gana la más chica (un vasallo dentro de una hegemonía). Un
registro de Cliopatria que está mal de raíz va en «descartados», con el motivo, y el paso 2 no lo usa.

    python3 entidades_propias.py           # valida el archivo (también corre en el CI)
    python3 entidades_propias.py --resumen # además lista las entidades con sus etapas

El formato está en `tools/pipeline/README.md`.
"""

from __future__ import annotations

import json
import math
import re
import sys
from pathlib import Path

RAIZ = Path(__file__).resolve().parents[2]
ARCHIVO = RAIZ / "data" / "mapa" / "entidades_propias.json"
NOMBRES_ES = RAIZ / "data" / "mapa" / "nombres_es.json"
AÑO_MIN, AÑO_MAX = -3400, 2024
RADIO_TIERRA_KM = 6371.0

CLAVES_ENTIDAD = {"nombre", "wikipedia", "wikidata", "etapas"}
CLAVES_DESCARTADO = {"nombre", "desde", "hasta", "por_que", "por_que_en"}
CLAVES_ETAPA = {"desde", "hasta", "etapa", "etapa_en", "capital", "sitios", "poligonos", "fuente", "url", "nota", "nota_en"}


def cargar(ruta: Path = ARCHIVO) -> dict:
    if not ruta.exists():
        return {"entidades": []}
    with open(ruta, encoding="utf-8") as f:
        return json.load(f)


# ---------------------------------------------------------------------------------------------------------------
# Geometría en lon/lat (contornos chicos: alcanza con el plano, salvo el área)


def dentro(punto, anillo) -> bool:
    """Par-impar: ¿el punto [lon, lat] cae dentro del anillo?"""
    x, y = punto
    adentro = False
    n = len(anillo)
    for i in range(n):
        x1, y1 = anillo[i]
        x2, y2 = anillo[(i + 1) % n]
        if (y1 > y) != (y2 > y) and x < x1 + (y - y1) * (x2 - x1) / (y2 - y1):
            adentro = not adentro
    return adentro


def _cruzan(a, b, c, d) -> bool:
    def orient(p, q, r):
        v = (q[0] - p[0]) * (r[1] - p[1]) - (q[1] - p[1]) * (r[0] - p[0])
        return (v > 1e-12) - (v < -1e-12)

    o1, o2, o3, o4 = orient(a, b, c), orient(a, b, d), orient(c, d, a), orient(c, d, b)
    return o1 != o2 and o3 != o4 and 0 not in (o1, o2, o3, o4)


def autointerseccion(anillo):
    """Primer par de lados que se cruzan (índices), o None si el anillo es simple."""
    n = len(anillo)
    lados = [(anillo[i], anillo[(i + 1) % n]) for i in range(n)]
    for i in range(n):
        for j in range(i + 2, n):
            if i == 0 and j == n - 1:
                continue
            if _cruzan(*lados[i], *lados[j]):
                return i, j
    return None


def area_km2(anillo) -> float:
    """Área de un anillo lon/lat sobre la esfera (fórmula de Chamberlain y Duquette)."""
    s = 0.0
    n = len(anillo)
    for i in range(n):
        lon1, lat1 = anillo[i]
        lon2, lat2 = anillo[(i + 1) % n]
        s += math.radians(lon2 - lon1) * (2 + math.sin(math.radians(lat1)) + math.sin(math.radians(lat2)))
    return abs(s) * RADIO_TIERRA_KM**2 / 2


def anillo_abierto(anillo):
    """El anillo sin el último punto si repite el primero."""
    a = [list(map(float, p)) for p in anillo]
    if len(a) > 1 and a[0] == a[-1]:
        a = a[:-1]
    return a


# ---------------------------------------------------------------------------------------------------------------
# Validación


def _es_punto(p) -> bool:
    return (
        isinstance(p, list)
        and len(p) == 2
        and all(isinstance(v, (int, float)) and not isinstance(v, bool) for v in p)
        and -180 <= p[0] <= 180
        and -90 <= p[1] <= 90
    )


def validar(datos: dict, nombres_es: dict | None = None, ingles: bool = True):
    """Devuelve (errores, avisos), listas de textos. Con `ingles`, exige `etapa_en` y `nota_en`."""
    errores, avisos = [], []
    ents = datos.get("entidades")
    if not isinstance(ents, list):
        return ["falta la lista «entidades»"], avisos
    vistos = set()
    for k, ent in enumerate(ents):
        nombre = ent.get("nombre") if isinstance(ent, dict) else None
        donde = f"«{nombre}»" if nombre else f"entidad {k}"
        if not isinstance(ent, dict) or not isinstance(nombre, str) or not nombre.strip():
            errores.append(f"{donde}: sin nombre")
            continue
        if nombre in vistos:
            errores.append(f"{donde}: repetida (una sola entrada por entidad, con varias etapas)")
        vistos.add(nombre)
        for clave in set(ent) - CLAVES_ENTIDAD:
            errores.append(f"{donde}: clave desconocida «{clave}»")
        if not isinstance(ent.get("wikipedia"), str) or not ent["wikipedia"].strip():
            errores.append(f"{donde}: sin «wikipedia» (título del artículo en inglés)")
        elif ent["wikipedia"].startswith("http"):
            errores.append(f"{donde}: «wikipedia» es el título, no la URL")
        wd = ent.get("wikidata", "")
        if wd == "":
            avisos.append(f"{donde}: sin Wikidata")
        elif not isinstance(wd, str) or not re.fullmatch(r"Q\d+", wd):
            errores.append(f"{donde}: «wikidata» tiene que ser un id como Q12345")
        if nombres_es is not None and nombre not in nombres_es:
            errores.append(f"{donde}: falta su nombre en español en nombres_es.json")
        etapas = ent.get("etapas")
        if not isinstance(etapas, list) or not etapas:
            errores.append(f"{donde}: sin etapas")
            continue
        tramos = []
        for j, et in enumerate(etapas):
            de = f"{donde}, etapa {j + 1}"
            if not isinstance(et, dict):
                errores.append(f"{de}: no es un objeto")
                continue
            for clave in set(et) - CLAVES_ETAPA:
                errores.append(f"{de}: clave desconocida «{clave}»")
            a, b = et.get("desde"), et.get("hasta")
            if not (isinstance(a, int) and isinstance(b, int)) or isinstance(a, bool) or isinstance(b, bool):
                errores.append(f"{de}: «desde» y «hasta» tienen que ser años enteros")
            elif not AÑO_MIN <= a <= b <= AÑO_MAX:
                errores.append(f"{de}: años fuera de orden o del rango {AÑO_MIN}..{AÑO_MAX} ({a}..{b})")
            else:
                tramos.append((a, b, j + 1))
            for clave in ("fuente", "nota"):
                if not isinstance(et.get(clave), str) or len(et[clave].strip()) < 10:
                    errores.append(f"{de}: sin «{clave}»")
            if "url" in et and not (isinstance(et["url"], str) and et["url"].startswith("https://")):
                errores.append(f"{de}: «url» tiene que ser un enlace https")
            if "etapa" in et and (not isinstance(et["etapa"], str) or not et["etapa"].strip()):
                errores.append(f"{de}: «etapa» vacía")
            if ingles:
                if not isinstance(et.get("nota_en"), str) or len(et["nota_en"].strip()) < 10:
                    errores.append(f"{de}: sin «nota_en» (la nota en inglés)")
                if "etapa" in et and (not isinstance(et.get("etapa_en"), str) or not et["etapa_en"].strip()):
                    errores.append(f"{de}: sin «etapa_en» (la etapa en inglés)")
            polis = et.get("poligonos")
            anillos = []
            if not isinstance(polis, list) or not polis:
                errores.append(f"{de}: sin «poligonos» (lista de anillos [[lon, lat], …])")
            else:
                for m, anillo in enumerate(polis):
                    dp = f"{de}, polígono {m + 1}"
                    if not isinstance(anillo, list) or not all(_es_punto(p) for p in anillo):
                        errores.append(f"{dp}: tiene que ser una lista de puntos [lon, lat] válidos")
                        continue
                    a_ = anillo_abierto(anillo)
                    if len({tuple(p) for p in a_}) < 4:
                        errores.append(f"{dp}: menos de cuatro vértices distintos (un contorno, no un triángulo)")
                        continue
                    cruce = autointerseccion(a_)
                    if cruce:
                        errores.append(f"{dp}: los lados {cruce[0] + 1} y {cruce[1] + 1} se cruzan")
                        continue
                    if max(p[0] for p in a_) - min(p[0] for p in a_) > 180:
                        errores.append(f"{dp}: cruza el antimeridiano (partilo en dos)")
                    anillos.append(a_)
            puntos = []
            if "capital" in et:
                if not _es_punto(et["capital"]):
                    errores.append(f"{de}: «capital» tiene que ser [lon, lat]")
                else:
                    puntos.append(("la capital", et["capital"]))
            else:
                errores.append(f"{de}: sin «capital» [lon, lat]")
            for s in et.get("sitios", []):
                if (
                    not isinstance(s, list)
                    or len(s) != 3
                    or not isinstance(s[0], str)
                    or not _es_punto(s[1:])
                ):
                    errores.append(f"{de}: cada sitio es [nombre, lon, lat] ({s!r})")
                else:
                    puntos.append((s[0], s[1:]))
            if anillos:
                for nombre_p, p in puntos:
                    if not any(dentro(p, an) for an in anillos):
                        errores.append(f"{de}: {nombre_p} {p} queda fuera del contorno")
        tramos.sort()
        for (a1, b1, j1), (a2, b2, j2) in zip(tramos, tramos[1:]):
            if a2 <= b1:
                errores.append(f"{donde}: las etapas {j1} y {j2} se superponen ({a1}..{b1} y {a2}..{b2})")
    for k, d in enumerate(datos.get("descartados", [])):
        de = f"descartado {k}"
        if not isinstance(d, dict) or set(d) != CLAVES_DESCARTADO:
            errores.append(f"{de}: lleva exactamente {sorted(CLAVES_DESCARTADO)}")
            continue
        de = f"descartado «{d['nombre']}» {d['desde']}..{d['hasta']}"
        if not isinstance(d["nombre"], str) or not d["nombre"].strip():
            errores.append(f"{de}: sin nombre")
        if not all(isinstance(d[c], int) for c in ("desde", "hasta")) or d["desde"] > d["hasta"]:
            errores.append(f"{de}: años enteros, «desde» antes que «hasta»")
        if ingles and not all(isinstance(d[c], str) and d[c].strip() for c in ("por_que", "por_que_en")):
            errores.append(f"{de}: falta «por_que» o «por_que_en»")
    return errores, avisos


def descartados(datos: dict) -> set[tuple[str, int, int]]:
    """Registros de Cliopatria que el paso 2 no usa: (nombre, desde, hasta)."""
    return {(d["nombre"], d["desde"], d["hasta"]) for d in datos.get("descartados", [])}


# ---------------------------------------------------------------------------------------------------------------
# Registros para p2_politico.py


def registros(datos: dict, anillo_a_px) -> list[dict]:
    """Un registro por etapa, con la misma forma que los de Cliopatria más los datos de la etapa."""
    out = []
    for ent in datos.get("entidades", []):
        for et in ent["etapas"]:
            anillos = [anillo_abierto(a) for a in et["poligonos"]]
            out.append(
                {
                    "nombre": ent["nombre"],
                    "desde": et["desde"],
                    "hasta": et["hasta"],
                    "wikipedia": ent["wikipedia"],
                    "wikidata": ent.get("wikidata", ""),
                    "seshat": "",
                    "miembro_de": "",
                    "area": sum(area_km2(a) for a in anillos),
                    "polis": [[anillo_a_px(a)] for a in anillos],
                    "propia": True,
                    "etapa": et.get("etapa", ""),
                    "etapa_en": et.get("etapa_en", ""),
                    "fuente": et["fuente"],
                    "url": et.get("url", ""),
                    "nota": et["nota"],
                    "nota_en": et.get("nota_en", ""),
                }
            )
    return out


def main():
    datos = cargar()
    nombres_es = json.loads(NOMBRES_ES.read_text(encoding="utf-8")) if NOMBRES_ES.exists() else {}
    errores, avisos = validar(datos, nombres_es)
    for a in avisos:
        print("aviso:", a)
    for e in errores:
        print("ERROR:", e)
    ents = datos.get("entidades", [])
    if "--resumen" in sys.argv:
        for ent in ents:
            print(ent.get("nombre"))
            for et in ent.get("etapas", []):
                area = sum(area_km2(anillo_abierto(a)) for a in et.get("poligonos", []))
                print(f"  {et.get('desde')}..{et.get('hasta')}  {round(area):>8} km²  {et.get('etapa', '')}")
    n_etapas = sum(len(e.get("etapas", [])) for e in ents if isinstance(e, dict))
    print(f"Entidades propias: {len(ents)}, etapas: {n_etapas}, errores: {len(errores)}, avisos: {len(avisos)}")
    sys.exit(1 if errores else 0)


if __name__ == "__main__":
    main()
