# Las versiones de TellMAP

[English](../en/versions.md)

Qué trajo cada versión y por qué se decidió así. Lo que viene está en [la hoja de ruta](../../ROADMAP.md).

La enciclopedia va por su cuenta: los temas nuevos llegan como actualización de datos, sin esperar una versión de la
app. Por eso acá se cuentan con la primera versión que los muestra. Qué cubre cada tema está en [la
enciclopedia](enciclopedia.md#qué-hay-hoy).

## Desde la 0.3.7

Cada cambio que pasa las pruebas se publica solo, con el número que sigue.

- La primera vez, la app ofrece leer qué computadora es y pone la calidad gráfica que le va; también se puede elegir a
  mano. Lo que lee no sale de ahí.
- Si el mapa se mueve lento, ofrece bajar la calidad un escalón. Lo pregunta una sola vez.
- La bienvenida abre por cuatro momentos con mucho para leer: Egipto en 1350 a. C., Roma en 44 a. C., Tenochtitlan en
  1519 y Buenos Aires en 1810. Se cierra con Esc.
- Con la línea de tiempo acercada al máximo, seguir acercando ya no la corre, y pasar el mouse por encima cuesta menos.
- Somalia, Yibuti y el Ogaden son una región propia dentro del Cuerno de África, porque su historia religiosa es otra: el
  mapa los pintaba con el cristianismo etíope. En el Magreb, el árabe pasa a ser la lengua de la mayoría hacia 1400, con
  la fecha marcada como estimada.
- Después de bajar un mapa nuevo, los datos de población siguen con el mapa que se está viendo hasta reiniciar.

## 0.3.7 (27 de diciembre de 2026)

- La Edad del Bronce y la del Hierro del resto del mundo: Europa, la estepa, Irán y el Indo, Asia oriental, Oceanía,
  África y América, y Oriente Próximo hasta la caída de Babilonia en 539 a. C.
- Fronteras propias donde Cliopatria no llega, de las ciudades de Sumer a las polis griegas y los reinos mayas
  tempranos. Son 242 entidades, y la ficha de cada una muestra sus etapas con la fuente y qué tan seguro es el contorno.
  Donde el control es dudoso, el contorno se queda corto. Una cultura arqueológica sin Estado documentado, como Nazca o
  Paracas, no se dibuja como reino.
- Eras, religión, cultura e idioma en todas las regiones, desde 3400 a. C. hasta hoy. Donde nadie sabe qué había, la
  entrada lo dice; las tierras deshabitadas llevan «Sin población humana».
- Lo incierto se ve distinto. Quien no tiene años conocidos lleva el tramo más estrecho que permiten las fuentes, y una
  ciudad cuyo sitio no se identificó va en su ubicación estimada, con un círculo punteado y los sitios propuestos.
- En la línea de tiempo, los estudios van con raya cortada, para no depender del color. El rayado de las zonas sin
  entidad política se nota un poco más.
- Las fotos de Wikipedia se reconocen también cuando la dirección trae parámetros, y escribir en el buscador deja quieto
  el mapa.
- El editor y el actualizador escriben al lado, comprueban y recién después reemplazan. En Windows, si el reemplazo no
  se puede hacer, queda la versión anterior.

## 0.3.6 (17 de noviembre de 2026)

- macOS se instala con un comando en la Terminal, que elige la versión para Intel o para Apple Silicon y la abre a la
  primera. Hay un `.dmg` y un zip por procesador, de la mitad de tamaño que el universal.
- Los 27 279 lugares antiguos de [Pleiades](https://pleiades.stoa.org), cada uno mientras está atestiguado. Se leen
  recién al acercarse al mapa o al buscar, y se unen con los de la enciclopedia por su identificador en Wikidata.
- Nada aparece en el mapa antes de tiempo: una persona está donde trabajó solo en esos años, los hechos salen en su año
  y todos los lugares tienen fecha de fundación.
- Un clic en un grupo de marcadores abre la lista de lo que tiene adentro.
- Cada enlace de lectura tiene al lado un botón «Copia» que lleva a la Wayback Machine.
- El cartel de actualización va encima de todo y la consulta se repite cada hora. La línea de tiempo se recorre
  arrastrando, y el mapa se usa también con el dedo.
- El logo: la rosa de los vientos.

En la enciclopedia, los celtas y los pueblos originarios de América con su colonización. Como actualización de datos
llegaron después la Edad del Bronce de Egipto, Mesopotamia, Anatolia, el Levante y el Egeo, y una fuente para cada
hecho.

## 0.3.5 (11 de noviembre de 2026)

- TellMAP habla español e inglés: elige según el idioma del equipo y se cambia en Ajustes. La traducción de la
  enciclopedia va en una capa aparte por paquete, con la huella del texto en español, así una traducción vieja se
  detecta sola.
- Las costas se ven nítidas de cerca, porque la distancia sale de los polígonos de Natural Earth y no de los píxeles.
- El editor cubre la región entera: religiones, culturas, idiomas y población.
- Si llega una versión nueva de un paquete que editaste, la app te ofrece mezclar los cambios o descartar los tuyos.
- La Argentina hasta 1912, en siete temas de la enciclopedia.

## 0.3.4 (10 de noviembre de 2026)

- macOS dibuja con OpenGL, porque el motor de los otros sistemas no mostraba el mapa en una Mac con Intel.
- El motor de dibujo se elige en Ajustes. Si nadie confirma en 20 segundos que se ve bien, vuelve solo al anterior.
- El bloque «País actual» de la pestaña «Datos» trae las series de Our World in Data desde 1800.
- La época contemporánea, en siete temas de la enciclopedia.

## 0.3.3 (10 de noviembre de 2026)

- La app pregunta antes de actualizarse, para que nada se baje sin permiso.

## 0.3.2 (10 de noviembre de 2026)

- Primera versión para macOS, con firma ad hoc y sin notarizar. Ahí se actualizan solos los datos y no la app, porque
  cambiar el ejecutable invalida la firma.
- Las religiones, culturas e idiomas de una región llevan la fecha desde la que hay registro.

## 0.3.1 (10 de noviembre de 2026)

- [Actualizaciones automáticas](actualizaciones.md): la versión nueva se baja, se verifica y reemplaza al ejecutable. Si
  solo cambiaron los datos, se baja nada más lo que cambió.
- La Europa medieval, Tierra Santa y las regiones que completan el mundo entero, con su población estimada.
- El [informe de cobertura](cobertura.md), que se genera a partir de los datos.

## 0.3.0 (7 de noviembre de 2026)

Trae también lo planeado para la 0.2, que no tuvo versión propia.

- Un editor de la enciclopedia dentro de la app, con formularios, coordenadas con un clic en el mapa y validación al
  guardar.
- Una cola con lo que se consulta y todavía no tiene ficha, que queda en la computadora, y borradores armados desde
  Wikipedia y Wikidata para lo más consultado.
- El formato de las fichas extendidas: cada sección cita sus fuentes y ninguna pasa el validador sin la revisión de una
  persona.
- Todo lo que se ve se puede tocar: religiones, culturas, idiomas, entidades, la leyenda, los datos y la línea de
  tiempo.
- En los modos de capa se pinta pleno lo que ese año pertenecía a un estado y rayado el resto. Los límites salen de
  Cliopatria y no de Natural Earth, porque las fronteras de hoy no dicen nada de la época.
- Atajos de teclado, uso completo sin mouse, un tema de alto contraste y ejecutables de un solo archivo para Linux y
  Windows.

## 0.1.0 (6 de noviembre de 2026)

- El mapa en dos dimensiones, con relieve, ríos, nombres que siguen la forma del territorio y las fronteras de 3400 a.
  C. a 2024.
- La línea de tiempo, el panel lateral con cinco pestañas y los resúmenes de Wikipedia en vivo.
- La enciclopedia piloto, con el antiguo Egipto y una muestra de once regiones.
- Tres temas visuales y cuatro niveles de calidad.
