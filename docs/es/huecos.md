# Los huecos de lo investigado

[English](../en/gaps.md)

Si un tema tiene a diez de los doce presidentes de su período, le faltan dos. Si tiene la mitad de las batallas de una
guerra, las otras igual de conocidas también van. Esta página explica cómo se encuentran esos huecos y cómo se
completan.

## Qué es un hueco

Un hueco es algo que cae **adentro** de lo que un tema ya cubre, es **al menos tan notable** como lo que tiene, y falta.
Lo que cae afuera es una ampliación, y va a [lo pendiente de la enciclopedia](pendientes-enciclopedia.md).

Lo que cubre cada paquete, su **alcance**, está en [`alcances.json`](../../tools/enciclopedia/huecos/alcances.json):

- `desde` y `hasta`, los años;
- `regiones`, y `nucleo`, las regiones donde pasa el tema y no solo se asoma: los candidatos se buscan ahí;
- `hechos` y `ocupaciones`, los tipos de hecho y los roles de persona que el tema trata. En los temas de ideas, que no
  son de un lugar, `ocupaciones` va vacío;
- `profundidad`, qué tan conocido es lo menos conocido que incluye, medido en cuántas Wikipedias tiene artículo.

El alcance se fija una sola vez, con `huecos.py alcances --fijar`, y se corrige a mano contra la descripción del
paquete. No se recalcula solo: si cada ronda bajara la vara, la búsqueda no terminaría nunca. Profundizar un tema es una
decisión, y se hace cambiando ese archivo.

## Las capas, siempre completas

Cada región investigada tiene cuatro capas: la **era** (qué estado, dinastía o período rige), la **religión**, la
**cultura** y el **idioma**. Todos los años que algún tema investigó ahí llevan una entrada en las cuatro, propia o de
una región que la contiene, porque un año sin capa es un agujero en el mapa.

Por eso un hueco de `capas` se cierra siempre con una entrada, nunca con `decidir`. Cuando no hay registro de qué había,
la entrada dice eso mismo, con una `nota` sobre la evidencia:

- **Sin textos:** la familia que nombra lo que se sabe sin afirmar más («Lenguas preindoeuropeas desconocidas»), la
  cultura arqueológica («Campaniforme») y las prácticas rituales prehistóricas. Lo que dicen la etnohistoria o la
  arqueología alcanza para nombrar una cultura sin escritura, como los taínos antes de 1492.
- **Sin población humana**, como Islandia antes de los nórdicos: una entrada que lo diga, en las cuatro capas.
- **Una región que taparía a otra**, como Armenia después de 1920 sobre el oriente de Turquía: se parte en subregiones o
  se corrige el polígono, y la capa se llena ahí.

Una familia que no existe se suma en `familias-nuevas.json` del lote. La demografía no es una de estas capas: lleva solo
estimaciones publicadas.

## Los detectores

`python3 tools/enciclopedia/huecos.py` los corre; sin argumentos muestra la ayuda. Tres trabajan sin red:

| Detector | Qué encuentra |
|---|---|
| `capas` | Años investigados en que una región no tiene era, religión, cultura o idioma |
| `tramos` | Tramos sin hechos ni fuentes del tema, entre otros que sí tienen |
| `referencias` | Autores y obras sin enlazar entre sí (se arreglan solos), hechos sin fuentes o sin coordenadas, fuentes sin enlace o sin lugar de escritura |

Los demás consultan Wikidata, a través de [QLever](https://qlever.dev), y Wikipedia. Se activan con `--red`:

| Detector | Qué encuentra |
|---|---|
| `series` | Titulares de un cargo entre el primero y el último que la enciclopedia tiene |
| `sucesiones` | Eslabones que faltan en una cadena de hechos u obras |
| `partes` | Partes de un conjunto que el tema tiene a medias, como las batallas de una guerra |
| `obras` | Obras de autores que ya tienen ficha |
| `candidatos` | Hechos y personas del tema, ubicados en sus regiones y sus años |

La primera corrida con red puede tardar media hora, porque QLever frena los pedidos seguidos. Las siguientes salen de
`tools/enciclopedia/huecos/cache/`; para consultar de nuevo, se borra esa carpeta.

`informe` muestra las prioridades alta y media, y `--prioridad baja` muestra todo. Cada hueco tiene una **clave**
estable (`serie:Q12969145:Q254041`). Al completarlo desaparece solo. Si no se va a completar, se anota en
[`decisiones.json`](../../tools/enciclopedia/huecos/decisiones.json) con su motivo:

    python3 tools/enciclopedia/huecos.py decidir <clave> descartado "no es del tema: …"
    python3 tools/enciclopedia/huecos.py decidir <clave> sin-datos "ninguna fuente da la fecha"
    python3 tools/enciclopedia/huecos.py decidir --archivo decisiones.json   # [{"clave", "decision", "motivo"}]

Una decisión vale también para las claves que empiezan con ella: `serie:Q123` descarta la serie entera y
`candidato:<paquete>:personas`, todos los candidatos de personas de un paquete.

## Una ronda

Cada ronda toma uno o varios paquetes enteros, para que el tema quede cerrado.

1. **Detectar.** `huecos.py lotes <carpeta> --red --paquete P` escribe un `.md` y un `.json` por paquete, agrupados y
   con la clave de cada grupo.
2. **Arreglar lo mecánico** con `huecos.py arreglar --escribir`.
3. **Triar.** Antes de escribir se descarta en bloque lo que no es del tema. Un descarte es una línea; una ficha mal
   elegida hay que escribirla, revisarla y traducirla.
4. **Escribir**, en el [formato
   compacto](../../tools/enciclopedia/compacto/FORMATO.md#rellenar-huecos-de-un-paquete-que-ya-existe) y en una carpeta
   fuera del repo, un tema `huecos-<paquete>` por paquete. Un lote de más de 60 huecos se parte. Cada uno termina en una
   ficha nueva, en un cambio a otra (`parches.json`) o en una decisión (`decisiones.json`), y se construye con
   `construir.py <carpeta> --tema huecos-<paquete>` hasta que el informe quede limpio.
5. **Revisar.** Lo hace alguien que no lo escribió, contra la lista y contra las fuentes: errores de hecho, sesgo,
   huecos mal cerrados y enlaces de lectura que no llevan al texto que dicen.
6. **Aplicar** con `huecos.py aplicar <carpeta>/huecos-<paquete> <paquete> --escribir` y
   `huecos.py decidir --archivo …`, y correr `validar.py` y `cobertura.py`. Si dos lotes crearon el mismo id, no se
   escribe nada: el segundo usa el del primero.
7. **Volver a detectar.** Lo atacado tiene que haber desaparecido. Lo que aparezca nuevo es la ronda siguiente.

Se sigue hasta que en los paquetes elegidos no quede ningún hueco, de ninguna prioridad, salvo los decididos con su
motivo. Una ronda que no cierra nada señala un problema, por ejemplo un alcance demasiado ancho, y se mira antes de
seguir.

Al terminar se traduce lo nuevo con `tools/traduccion/enciclopedia.py`, se unen los lugares antiguos con Pleiades
(`tools/pleiades/enlazar.py`), se busca la copia de los enlaces (`tools/enciclopedia/enlaces.py`) y se corren [las
pruebas](contribuir.md#probar-y-ver-los-cambios). Lo hecho va a [las versiones](versiones.md); lo que quedó `sin-datos`
y vale la pena volver a buscar, a [lo pendiente](pendientes-enciclopedia.md).

## Criterio

Valen las [reglas editoriales](enciclopedia.md#reglas-editoriales) de siempre. Al completar huecos pesan, además:

- **Wikidata propone, no decide.** Un candidato es una pista, porque Wikidata también se equivoca. Cada dato se confirma
  con el artículo completo en los dos idiomas (`consultar.py texto <título>` y `texto <título> es`): la introducción a
  veces contradice al cuerpo. Si no coinciden, manda la fuente primaria o la bibliografía especializada, no la versión
  que más se repite.
- **Lo ya cargado también se corrige.** Si aparece un error en una ficha vieja, va un parche.
- **El orden de las capas importa.** Sin una entrada mayoritaria, el mapa pinta la primera vigente, y una región chica
  con capas tapa a la que la contiene. Antes de sumar una entrada se mira qué va a pintar.
- **El mismo molde.** Un hueco se completa como sus vecinos: si el paquete tiene un hecho por presidencia, la que falta
  lleva el suyo.
- **Lo que aparece de más no se pierde.** Si cae dentro del alcance, entra; si cae afuera, se anota en
  [lo pendiente](pendientes-enciclopedia.md).
