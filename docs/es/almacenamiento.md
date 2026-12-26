# Almacenamiento y descargas

[English](../en/storage.md)

Hoy todo viaja con la app: el mapa, la enciclopedia y las series por país se bajan en un solo archivo y se leen del
disco. Lo que sigue es el diseño para cuando eso deje de alcanzar, porque se sumen personas de Wikidata o grillas de
población. Todavía no está construido.

## Cuánto pesa

TellMAP no guarda los textos. Guarda la ficha de cada obra, con título, autor, fechas, lugar y un resumen propio, y
enlaza a donde leerla. El resumen de Wikipedia lo pide cuando alguien abre la ficha. Por eso lo que hay que distribuir
se mide en decenas o cientos de MB, no en terabytes.

| Qué | Hoy | Cuando se complete |
|---|---|---|
| Mapa: terreno, relieve, unidades y fronteras | 28 MB | 25 a 60 MB |
| Enciclopedia: unas 16 600 fichas | 19 MB, más 15 MB de la traducción al inglés | 15 a 150 MB |
| Series por país | 1 MB | 2 a 5 MB |
| Lugares de Pleiades | 1,5 MB, unos 27 000 lugares | 2 MB |
| Personas de Wikidata, con fecha y lugar | — | 60 a 600 MB, según sean uno o diez millones |
| Grillas de población de HYDE | — | 30 MB a medio grado, 1 GB a 5 minutos de arco |
| Textos para leer sin conexión | — | Lo que elija cada persona, de a uno |

Los escaneos de libros, los volcados completos de Wikipedia y las grillas de alta resolución de todos los años quedan en
su sitio de origen, enlazados.

## Las tres capas

1. **El núcleo, dentro de la app**, hasta unos 150 MB: el mapa, la enciclopedia, las series por país y un índice de todo
   lo demás, para que la búsqueda y los marcadores funcionen sin conexión.
2. **Las teselas, a pedido.** Lo masivo se va a cortar por época y por macrorregión, en archivos comprimidos de 50 a 500
   KB que se bajan la primera vez que hacen falta. Las macrorregiones serán unas doce, como Europa o el Cercano Oriente,
   y las épocas, más finas donde hay más datos: milenios antes de 1000 a. C., siglos hasta 1500, tramos de 25 años hasta
   1900 y décadas desde ahí. Los paquetes seguirán siendo la forma de escribir la enciclopedia; las teselas las arma la
   publicación.
3. **Lo de afuera, en vivo**: los resúmenes de Wikipedia y los enlaces de lectura, de a uno y cuando alguien toca algo.

## Dónde se aloja

El lugar principal son las versiones de GitHub, que ya usa el actualizador. Son gratis en un repositorio público,
aceptan archivos de hasta 2 GB y no limitan el total ni el tráfico. [Internet Archive](https://archive.org) y
[Zenodo](https://zenodo.org), también gratuitos, van a tener una copia permanente de cada versión de datos, y Zenodo le
da además un DOI para poder citarla. El manifiesto llevará las dos direcciones de cada archivo, y si GitHub no responde,
la app probará la copia.

Google Drive no sirve para esto: corta las descargas de los archivos muy pedidos, muestra un aviso antes de bajar los
grandes y depende de una cuenta personal.

## Cuando se cae lo de afuera

- **Los enlaces de lectura** tienen su copia en la Wayback Machine, en `data/enciclopedia/archivo.json`, y la app la
  ofrece con el botón «Copia». `tools/enciclopedia/enlaces.py` busca la de los enlaces nuevos, con `--guardar` pide que
  archiven los que no tienen y con `--comprobar` lista los originales caídos. Se corre a mano antes de cada versión.
- **Wikipedia:** si no responde, la ficha propia sigue estando, y el resumen queda guardado desde la primera vez.
- **Los datos de origen** (Our World in Data, Cliopatria, Natural Earth) nunca se consultan en vivo: se arman una vez,
  como permiten sus licencias, y viajan con la app.

## Las reglas para bajar

Lo que traba una computadora no es el tamaño total sino bajar o procesar mucho de golpe, por ejemplo mientras alguien
arrastra la línea de tiempo. Las descargas a pedido van a seguir estas reglas:

1. Mover el año no baja nada. Una descarga sale de un gesto explícito: elegir un lugar, abrir una ficha o pedir «Bajar
   esta época».
2. Lo que se está mirando se puede adelantar recién cuando el año queda quieto, con la prioridad más baja.
3. Un solo administrador, con una cola por prioridad y dos pedidos a la vez como mucho. Cancela lo que ya no hace falta,
   reintenta con espera creciente y respeta el límite de cada servidor.
4. Leer y preparar una tesela va en un hilo aparte, y el resultado entra al mapa de a partes chicas.
5. La carpeta de descargas tiene un tope, de 500 MB de entrada, y borra lo menos usado. Ajustes muestra cuánto ocupa y
   permite vaciarla.
6. Lo leído ocupa como mucho 64 MB de memoria.
7. Cada archivo se comprueba con su sha256, como ya hace el actualizador.
8. Si algo no baja, el panel lo dice y ofrece reintentar; el resto de la app sigue igual.

## En qué orden

| Paso | Cuándo | Qué |
|---|---|---|
| 0 | Hecho | Las series por país se leen recién al abrir la pestaña «Datos», y la app anota al arrancar cuánto pesa la enciclopedia y cuánto tarda en abrir |
| 1 | Es lo próximo: la enciclopedia ya pasó los 10 MB | Leer los paquetes en un hilo aparte, mientras se ve la pantalla de carga, con un índice compacto en memoria |
| 2 | Con las personas de Wikidata, o al pasar los 50 MB | Las teselas, el administrador de descargas, el tope de disco y su lugar en Ajustes |
| 3 | Con las grillas de HYDE | Las teselas de las grillas y las copias en Internet Archive y Zenodo |
| 4 | Antes de la 1.0 | Los textos para leer sin conexión |
