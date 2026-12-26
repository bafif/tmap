# La enciclopedia

[English](../en/encyclopedia.md)

La enciclopedia es lo que TellMAP pone sobre el mapa: los textos, las personas, los hechos, los lugares y la historia de
cada región. Se completa por temas, empezando por lo que más se consulta, y cada dato dice de dónde salió.

## Qué hay hoy

Los estados y sus fronteras vienen de Cliopatria y, donde no llega, de 242 entidades propias. Cada uno trae su artículo
de Wikipedia, que la app muestra resumido en tu idioma, o en el otro si no hay artículo, y guarda por 30 días.

Encima van los paquetes: un archivo JSON por tema en `data/enciclopedia/paquetes/`, más `familias.json`, que ordena las
religiones, las culturas y los idiomas. Sus regiones cubren el 99,6 % de la tierra firme. Todas tienen población
estimada desde el 10 000 a. C., propia o contada dentro de otra región, y casi todas tienen también eras, religión,
cultura e idioma. El recuento completo está en [la cobertura](cobertura.md), que se genera sola.

| Tema | Años | Paquetes |
|---|---|---|
| Una muestra de once regiones, de Mesopotamia a los Andes | 1760 a. C. a 1830 | `mundo` |
| El antiguo Egipto, el piloto, con eras hasta la época moderna | 3300 a. C. a 1820 | `egipto` |
| La Edad del Bronce en todo el mundo, de las ciudades de Sumer a Micenas, el Indo y China | Desde 3400 a. C. hasta que termina en cada región | catorce: diez terminados en `-en-el-bronce` y `sumer-y-acad`, `mesopotamia-del-segundo-milenio`, `egipto-arcaico-y-reino-antiguo` y `egipto-reino-medio-y-nuevo` |
| La Edad del Hierro en Oriente Próximo, hasta la caída de Babilonia | 1200 a 539 a. C. | `asiria-y-babilonia-…`, `el-levante-…` y `anatolia-egipto-e-iran-en-la-edad-del-hierro` |
| Los celtas, de su origen a lo que se escribió sobre ellos | 5500 a. C. a hoy | nueve: `celtas-…`, `galos-y-galia`, `religion-celta` y `mundo-celta` |
| La Europa medieval, con énfasis en la historia de la filosofía | 410 a 1500 | `edad-media` |
| Tierra Santa: las escrituras, la expansión del islam, las cruzadas vistas desde todos los lados y los documentos modernos | 520 a. C. a hoy | `tierra-santa` |
| Los pueblos originarios de América y su colonización | Del poblamiento a las independencias | catorce, de `poblamiento-de-america-y-artico` a `chile-colonial-y-araucania` |
| La Argentina hasta 1912, con sus pueblos originarios y su historiografía | 740 a 1912 | siete, de `rio-de-la-plata-colonial` a `argentina-1862-1912` |
| La época contemporánea: economía, ideas políticas, ciencia, cultura libre, guerras, letras y la Argentina | 1770 a hoy | siete, como `ideas-politicas` y `guerras-y-orden-mundial` |
| Las 46 regiones que completan el mundo | De la primera era conocida a hoy | `regiones-del-mundo` |

En la pestaña «Datos» se suman las series del país actual de cada punto (población, esperanza de vida, economía,
educación) desde 1800, y la población de cada región, que `tools/enciclopedia/poblacion.py` arma con Our World in Data.
Donde hay una estimación de especialistas, vale esa.

Todo está en español y en inglés. La versión inglesa es una traducción automática, guardada [en una capa
aparte](../../data/enciclopedia/ESQUEMA.md#traducciones) por paquete; lo que todavía no está traducido se ve en español.

## Cuatro niveles de ficha

| Nivel | Qué es | Dónde está |
|---|---|---|
| 0 | Nombre, años y territorio de un estado | Todo el mundo |
| 1 | El resumen de Wikipedia, en vivo | Todo lo que tiene artículo |
| 2 | Ficha curada: eras, fuentes, personas, hechos, población, religión, cultura e idioma | Los temas de la tabla |
| 3 | Ficha extendida: la historia completa por secciones, con cada párrafo citado y revisada por una persona | El editor y el validador la aceptan; la primera está en [la hoja de ruta](../../ROADMAP.md) |

## Cómo se completa

Hay dos caminos, según se cargue un tema entero o una ficha suelta. En los dos, `python3 tools/enciclopedia/validar.py`
controla el resultado y las [reglas editoriales](#reglas-editoriales) son las mismas.

### Un tema entero

1. Se escribe en el [formato compacto](../../tools/enciclopedia/compacto/FORMATO.md), un texto con una línea o un bloque
   por ficha.
2. `tools/enciclopedia/compacto/construir.py` lo convierte en un paquete y lo compara con Wikipedia y Wikidata: títulos,
   identificadores, coordenadas, fechas y enlaces de lectura. Se corrige hasta que el informe quede limpio.
3. `validar.py` revisa el paquete contra [el esquema](../../data/enciclopedia/ESQUEMA.md) y `cobertura.py` rehace el
   informe de cobertura.
4. `tools/traduccion/enciclopedia.py` saca lo que falta traducir y aplica la traducción.
5. Más adelante se vuelve sobre el tema para completar lo que le falta adentro: el presidente o la batalla que no está.
   [Los huecos de lo investigado](huecos.md) explica cómo se buscan.

### Una ficha, desde lo que se consulta

1. **La app anota qué falta.** Cada vez que alguien abre algo sin ficha, queda en `user://pendientes.json` con los años
   consultados y cuántas veces. No sale de la computadora. Los más consultados se ven en Ajustes → Enciclopedia. (En
   Linux, `user://` es `~/.local/share/godot/app_userdata/TellMAP/` en la versión instalada y
   `~/.local/share/TellMAP-codigo/` desde el código.)
2. **Un programa arma el borrador.** `python3 tools/enciclopedia/borradores.py` toma lo más consultado (`-n 3` por
   defecto; `--cola` para una lista copiada, `--wikidata Q12560` para una entidad puntual) y junta la capital, las
   personas y los hechos fechados de Wikidata, el artículo de Wikipedia por secciones y los años de Cliopatria. Lo deja
   en `data/enciclopedia/paquetes/borradores/`, marcado «sin revisar».
3. **Se escribe la historia larga, si va a tenerla.** Cada párrafo dice con `[n]` de qué fuente sale.
   `validar.py --borradores` rechaza una sección sin cita y una cita que no está en las referencias.
4. **Una persona lo revisa.** En el editor, «Borradores» muestra cada elemento junto a sus fuentes. Al marcar «Revisé
   cada dato y cada sección contra sus fuentes» y aprobarlo, pasa a un paquete con la fecha y la nota de la revisión.
   Sin eso, una ficha extendida no pasa el validador.

## El editor

Se abre desde Ajustes → «Abrir el editor de la enciclopedia», o con «Editar esta ficha» en cualquier fuente, persona,
hecho, lugar o región.

- **Formularios** con los campos del esquema: los años se escriben «-1274» o «1274 a. C.», y las eras y los enlaces de
  lectura son filas que se agregan y se quitan.
- **Coordenadas con un clic**: «Elegir en el mapa» toma el próximo clic; «Ver» lleva el mapa hasta ahí.
- **Validación al guardar**: un error frena el guardado y un aviso, como una fuente sin lugar de escritura, solo se
  muestra.
- **El mismo archivo**: guarda en el paquete de cada elemento sin tocar el resto, y el mapa se actualiza solo.

Desde el código fuente, escribe en los archivos del proyecto. En una versión instalada guarda copias en
`user://enciclopedia/` (en Windows, `%APPDATA%\Godot\app_userdata\TellMAP\enciclopedia\`), que se ven en lugar de las
que trae la app; para sumar esos cambios al proyecto, se mandan esos archivos. Las cifras de Our World in Data no se
editan: las escribe `poblacion.py`, que se vuelve a correr cuando cambian las estimaciones de especialistas.

## Reglas editoriales

Valen para todo lo que entra, se escriba como se escriba.

- **Nada inventado.** Una fecha incierta se marca `aprox` y baja la `confianza`. Un dato sin fuente no se carga.
- **Lo incierto se ve distinto.** Una fecha aproximada lleva «c.». De alguien sin años conocidos se da el tramo más
  estrecho que permiten las fuentes; lo que cuenta solo la tradición, o solo textos posteriores, lo dice. Una ciudad
  cuyo sitio no se identificó va en su ubicación estimada, con un radio que abarca las propuestas serias.
- **Fuentes primarias primero**, en ediciones de dominio público o de acceso abierto cuando existen.
- **Documentos antes que interpretaciones.** En lo disputado se dice primero qué muestran los documentos y después, con
  nombre, quién lo interpreta cómo y cuál es la crítica principal. Sin adjetivos de opinión, sin propaganda de ningún
  lado y sin tomar una historia oficial como verdad. Un fallo judicial dice el tribunal, la fecha, qué resolvió, las
  penas y si está firme; si la persona condenada lo denuncia como persecución, se dice.
- **Dos coordenadas por texto**: dónde y cuándo se escribió, y de qué lugar y época trata.
- **Estimaciones con su autor y su rango.** Las cifras de los autores antiguos son testimonios, no estimaciones.
- **Las capas, siempre completas.** En cada región investigada, todos los años tienen era, religión, cultura e idioma.
  Donde no hay registro, la entrada dice eso mismo; cómo, en [los huecos](huecos.md#las-capas-siempre-completas).
- **Más de una tradición.** Las eras de cada región usan su propia periodización; la europea aparece solo como
  referencia global.
- **Una sola cronología por región** en las fechas antiguas que se discuten, para que los reyes y los hechos de un país
  no se contradigan. Egipto sigue a Shaw (2000); Mesopotamia, la cronología media, y Asiria, la lista de epónimos; el
  siglo XIII hitita, a Bryce; Israel y Judá, a Thiele, anclado en las sincronías asirias. Donde no hay textos, las
  fechas son de radiocarbono calibrado.
- **Licencias claras.** Lo que se deriva de Wikipedia hereda CC BY-SA 4.0 y se atribuye.
