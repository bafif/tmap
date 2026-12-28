<div align="center">

<img src="docs/logo/tellmap-icono.svg" width="96" alt="">

# TellMAP

**Atlas de la historia y sus fuentes en un mapa interactivo del espacio y el tiempo.**<br>
[English](README.en.md) · [Sitio](https://bafif.github.io/tmap/) · [Instalar](#instalar) · [Cómo se usa](#cómo-se-usa)

</div>

Elegís un año y un lugar, y TellMAP te muestra quién gobernaba ahí, quién vivía, qué estaba pasando y qué se escribió.
Las fronteras se corren con la línea de tiempo, de 3400 a. C. a hoy, y cada texto aparece en el mapa donde y cuando se
escribió, con el enlace para leerlo. Es una app libre para Linux, Windows y macOS, en español y en inglés.

Un *tell* es la colina que dejan siglos de ciudades levantadas una sobre otra. Acá es igual: elegís un lugar y bajás por
sus capas.

<p align="center"><img src="docs/assets/portada.png" width="100%" alt="TellMAP en 1350 a. C.: Egipto seleccionado,
con el panel lateral que lista las fuentes escritas ahí en esa época, como las Cartas de Amarna y el Gran Himno a
Atón"></p>

## Por qué TellMAP

- **Fronteras con respaldo.** Salen de [Cliopatria](https://github.com/Seshat-Global-History-Databank/cliopatria), del
  Seshat Global History Databank: 13 400 registros revisados por historiadores. Donde no llega, como en las ciudades de
  Sumer o las polis griegas, hay 242 contornos propios que dicen de qué obra salen y qué tan seguros son.
- **Cada texto, en dos lugares.** Una fuente se ubica donde y cuando se escribió, y también en el lugar y la época de
  los que trata. En el Egipto de 1350 a. C. aparecen el *Gran Himno a Atón*, escrito en Amarna en ese momento; Heródoto,
  que describió Egipto novecientos años después, y los egiptólogos que lo estudiaron en el siglo XX.
- **Fuentes primero.** Cada ficha distingue las fuentes primarias de los estudios, dice qué tan segura es su fecha y
  lleva al texto completo en Wikisource, Perseus, el Proyecto Gutenberg o Internet Archive cuando está en dominio
  público.
- **Nada inventado.** Las cifras de población son estimaciones publicadas, con su autor y su rango; las que dan los
  autores antiguos se muestran aparte, como testimonio. Lo que no se sabe, se dice.
- **Una enciclopedia que se puede revisar.** Son archivos de texto, uno por tema, que cualquiera puede leer y que se
  editan con formularios dentro de la app. Un programa contrasta cada ficha con Wikipedia y Wikidata y controla sus
  fechas, sus enlaces y sus referencias. Las historias largas de cada región se publican solo con cada párrafo citado y
  después de que las revisa una persona.
- **Sin cuentas ni telemetría.** Corre en tu computadora. Sale a internet para pedirles a Wikipedia y a Pleiades el
  resumen de la ficha que abrís, y para buscar actualizaciones en GitHub, que se apagan en Ajustes.

## Instalar

En Linux y Windows, bajá el zip de tu sistema desde la [última versión](https://github.com/bafif/tmap/releases/latest),
descomprimilo y abrí la app: no hace falta instalar nada.

| Sistema | Archivo |
|---|---|
| Linux | `TellMAP-<versión>-linux-x86_64.zip` |
| Windows | `TellMAP-<versión>-windows-x86_64.zip` |

En macOS se pega esto en la Terminal: elige sola la versión para Intel o para Apple Silicon, la pone en Aplicaciones y
la abre a la primera ([por qué así](docs/es/instalar.md#macos)).

```bash
curl -fsSL https://raw.githubusercontent.com/bafif/tmap/main/tools/instalar-macos.sh | bash
```

Después, al abrir y cada hora, la app avisa si hay una versión nueva y no baja nada hasta que le digas que sí.

Para correrla desde el código hace falta [Godot 4.7](https://godotengine.org/download):

```bash
git clone --depth 1 https://github.com/bafif/tmap.git
godot --path tmap
```

## Cómo se usa

1. **Mové la línea de tiempo**, abajo: un clic elige el año, arrastrar la recorre y la barra espaciadora deja correr el
   tiempo.
2. **Hacé clic en un lugar.** Se abre su ficha a la derecha, con las pestañas «Resumen», «Historia», «Fuentes», «Gente y
   hechos» y «Datos».
3. **Abrí «Fuentes»**: lo escrito ahí y entonces, y lo escrito después sobre ese lugar y esa época, con el enlace para
   leerlo.
4. **Cambiá de modo** con los botones de arriba o las teclas 1 a 5: político, terreno, religión, cultura e idioma.

F1 abre la ayuda con todos los atajos. Con una pantalla táctil, un dedo mueve el mapa y dos acercan o alejan.

## Estado

- **Versión publicada:** la 0.3.7.
- **Linux:** probada con Vulkan y con OpenGL; la prueba automática corre con cada cambio.
- **macOS:** probada en una Mac con Intel. En cada versión, el comando de la Terminal se prueba además en dos Mac de
  GitHub, una con Intel y otra con Apple Silicon, y en esta última se comprueba que dibuje; falta usarla en una Apple
  Silicon de verdad.
- **Windows:** pasa la prueba completa en Linux, con wine; falta usarla en un Windows de verdad.
- **Pantallas táctiles:** la prueba automática cubre los gestos; falta probarlas en una pantalla de verdad. No hay versión
  para Android ni para iPad.
- **La enciclopedia:** unas 16 600 fichas sobre la Edad del Bronce y la del Hierro, los celtas, la Europa medieval,
  Tierra Santa, los pueblos originarios de América y su colonización, la Argentina y la época contemporánea, y regiones
  con su población estimada sobre casi toda la tierra firme. El Bronce y el Hierro del mundo entero llegan a la app con
  la próxima versión; lo cubierto y lo que falta está en [la cobertura](docs/es/cobertura.md).
- **Lo que sigue:** esa versión, la 0.3.7, y cerrar la 0.3 con pruebas en más computadoras. Después, personas de
  Wikidata y grillas de población, migraciones y rutas animadas, una vista 3D y una versión para el navegador. El
  detalle está en [la hoja de ruta](ROADMAP.md).

## Más documentación

Para usarla:

- [Instalar](docs/es/instalar.md): cada sistema, el instalador de macOS, qué hacer si se ve mal y cómo correrla desde el
  código.
- [Actualizaciones](docs/es/actualizaciones.md): qué se actualiza solo y cómo se publica.
- [Versiones](docs/es/versiones.md) y [hoja de ruta](ROADMAP.md): lo que trajo cada una y lo que viene.

Sobre lo que muestra:

- [La enciclopedia](docs/es/enciclopedia.md): qué trae, cómo se completa, el editor y las reglas editoriales.
- [Cobertura](docs/es/cobertura.md): qué regiones, épocas y datos están cubiertos, contados desde los datos.
- [Datos y licencias](docs/es/datos.md): de dónde sale cada dato, cómo se procesa y bajo qué licencia.

Para trabajar en ella:

- [Cómo trabajar en TellMAP](docs/es/contribuir.md): convenciones, pruebas y [el puente](tools/godot/README.md) para
  manejar la app desde la terminal.
- [Cómo está hecho](docs/es/como-esta-hecho.md): la técnica del mapa y dónde está cada cosa.
- [Esquema de fichas](data/enciclopedia/ESQUEMA.md) y [lo que falta cargar](docs/es/pendientes-enciclopedia.md) en la
  enciclopedia.
- [Pipeline de datos](tools/pipeline/README.md): cómo se generan el mapa y las fronteras.
- [Almacenamiento y descargas](docs/es/almacenamiento.md): cuánto pesa cada cosa y cómo va a crecer.

## Autor

Lo hace **Bautista D. Fiori** ([LinkedIn](https://www.linkedin.com/in/b-d-fiori/) · [GitHub](https://github.com/bafif)).
Si querés usarlo para enseñar, sumar fuentes de tu especialidad o ayudar con el código, escribime.

## Licencia

El código es [AGPL-3.0-or-later](LICENSE): podés usarlo, modificarlo y compartirlo; si ofrecés una versión modificada
por red, tenés que ofrecer también su código. La enciclopedia propia es CC BY-SA 4.0, y los demás datos conservan sus
licencias ([Datos y licencias](docs/es/datos.md)): Cliopatria (CC BY 4.0), Natural Earth y NASA (dominio público),
Wikipedia (CC BY-SA 4.0), Our World in Data (CC BY 4.0), Pleiades (CC BY 3.0) y las tipografías Cinzel y EB Garamond
(SIL Open Font License).
