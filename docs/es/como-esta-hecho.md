# Cómo está hecho

[English](../en/how-it-works.md)

TellMAP es un mapa del mundo con una línea de tiempo de 3400 a. C. a hoy. Cada lugar abre su historia: quién lo gobernó,
quién vivió ahí, qué pasó y, sobre todo, qué se escribió. Esta página cuenta cómo está construido y por qué, para quien
quiera entenderlo o tocar el código. Para eso último, la guía es [cómo trabajar en TellMAP](contribuir.md).

## Por qué Godot

La app está hecha con Godot 4, un motor de juegos libre y liviano, con buenos gráficos en dos y en tres dimensiones, que
exporta a escritorio y también al navegador. Se evaluaron otros dos caminos. Una página web tiene más herramientas de
mapas y se comparte con un enlace, pero lograr el aspecto de un juego de estrategia, con relieve, agua y nombres curvos,
cuesta mucho más. Unity y Unreal traen licencias comerciales y son más pesados de lo que hace falta.

El trabajo grande no está en el motor sino en los datos, y esos se preparan antes, con Python.

## La técnica del mapa

Es la de los juegos de gran estrategia, llevada a 5400 años:

1. **Unidades.** El mundo se divide en unas 58 000 unidades, como las provincias de esos juegos. No son una grilla:
   salen de cortar celdas orgánicas por las fronteras reales, así que adentro de cada una la historia política es la
   misma. Una textura guarda, para cada píxel, el número de su unidad.
2. **La historia como cambios.** De cada unidad se sabe en qué año cambió de dueño y a quién pasó: son alrededor de un
   millón de cambios. Mover la línea de tiempo los aplica hacia adelante o hacia atrás. Para un salto largo se parte de
   una de las 43 fotos completas del mundo que están guardadas.
3. **Una tabla chica por año.** El estado de un año es una textura de 256 píxeles de ancho, con un valor por unidad.
   Cambiar de año actualiza esa tabla y no redibuja ningún polígono.
4. **El shader** (`shaders/mapa.gdshader`) cruza las unidades con la tabla y con una paleta, y dibuja lo demás: el
   terreno, el sombreado del relieve, los ríos, las costas, las líneas de carta náutica en el agua, el color político
   que se atenúa al acercarse, la selección y el grano de papel.
5. **Nombres curvos.** De cada territorio se calculan el eje y la curvatura, y la app escribe su nombre letra por letra
   sobre esa curva.

La proyección es la cilíndrica de Miller, entre 83° N y 57° S. Se parece a los mapas que todos conocemos sin agrandar
tanto las tierras del norte como Mercator. La fórmula está en `tools/pipeline/comun.py` y en
`scripts/nucleo/proyeccion.gd`; si se cambia, se vuelven a generar los datos.

De dónde sale cada dato y qué se le hace está en [Datos y licencias](datos.md).

## Dónde está cada cosa

```
scripts/
  principal.gd          entrada: pantalla de carga, arma el mapa y la interfaz, capturas automáticas
  nucleo/               estado global, datos del mapa, enciclopedia, Wikipedia, idioma, fechas, actualizador
  mapa/                 la vista con su cámara y las capas de nombres, marcadores y lugares de Pleiades
  interfaz/             barra de arriba, línea de tiempo, panel lateral, leyenda, ajustes, ayuda, editor y temas
shaders/                mapa, viñeta y puntos de Pleiades
traducciones/           los textos de la interfaz en inglés
addons/tellmap_puente/  el puente para manejar la app y el editor desde la terminal
data/mapa/              lo que genera el pipeline, más los nombres, las correcciones y los contornos revisados a mano
data/enciclopedia/      los paquetes, su esquema, su traducción y las copias de los enlaces de lectura
data/demografia/        series por país de Our World in Data y país actual de cada unidad
data/pleiades/          lugares antiguos de Pleiades y su unión con los de la enciclopedia
tools/pipeline/         base física, unidades y fronteras, Wikidata y láminas
tools/enciclopedia/     validación, cobertura, huecos, población, borradores y formato compacto
tools/demografia/       descarga de las series por país
tools/pleiades/         descarga de los lugares antiguos y su unión con la enciclopedia
tools/traduccion/       textos de la interfaz, enciclopedia y pares de documentos
tools/actualizacion/    publicación y prueba de las actualizaciones
tools/godot/            el puente, del lado de la terminal, y la prueba automática
tools/github/           hoja de ruta a issues
raw_data/               fuentes originales (GEBCO, Natural Earth, Blue Marble)
legado/                 el primer intento, con QGIS, como referencia
```

La interfaz se arma por código y no en escenas del editor. Así cada tema visual es solo una paleta en
`scripts/interfaz/tema.gd`, se cambia en vivo y agregar otro es copiar uno.

## Calidad y rendimiento

Ajustes ofrece cuatro calidades: baja, media, alta y ultra. Cambian la resolución de las texturas, el relieve, el
detalle de las fronteras, las olas y el agua animada. En calidad alta el mapa ocupa unos 320 MB de memoria de video, y
en baja, unos 110 MB.

En disco el mapa pesa unos 28 MB, y más de la mitad es el relieve. En Linux y en Windows dibuja con Vulkan (Forward+) y
en macOS, con OpenGL (Compatibility); el motor se puede cambiar en Ajustes. Cómo va a crecer todo esto sin volverse
pesado está en [Almacenamiento y descargas](almacenamiento.md).

La vista en 3D está en [la hoja de ruta](../../ROADMAP.md). La idea es usar una malla con el relieve real, que ya está
en el pipeline, y proyectarle encima la misma textura política del mapa plano, con agua, nubes y partículas propias.

## Mirar el mapa sin abrir la app

`tools/captura.sh` saca una captura sin monitor, útil para revisar cómo se ve algo o para el README:

```bash
tools/captura.sh salida.png --anio=-1350 --lon=31 --lat=27.6 --zoom=1.2 --seleccionar --pestana=2
```

Y `python3 tools/pipeline/lamina.py ANIO x0 y0 x1 y1 salida.png` dibuja una lámina de cualquier año sin usar Godot, como
[el mundo en 117 d. C.](../assets/mundo_117.png).
