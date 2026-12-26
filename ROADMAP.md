# Hoja de ruta de TellMAP

[English](ROADMAP.en.md)

Esto es lo que viene en TellMAP, en orden. Primero, una versión chica, la 0.3.7, con todo lo que se cargó en la
enciclopedia desde noviembre. Después se cierra la 0.3, la app de escritorio completa: probada en computadoras comunes y
con al menos una región que tenga su historia larga, escrita desde las fuentes. Recién entonces siguen los datos de a
miles, el movimiento y la vista en 3D, que se apoyan en eso.

Lo que ya salió está en [las versiones](docs/es/versiones.md). Lo que falta cargar en la enciclopedia, tema por tema,
está en [su propia lista](docs/es/pendientes-enciclopedia.md).

## La próxima versión (0.3.7)

Lleva a todas las copias la Edad del Bronce y la del Hierro del mundo entero, las fronteras propias y las capas de
religión, cultura e idioma en todos los años. El resto son mejoras de uso y de publicación.

- [ ] Publicar los datos con la prueba en tres partes. La enciclopedia creció tanto que conviene probarla por tramos, y
      así los datos nuevos llegan solos a las copias instaladas sin esperar una versión.
- [ ] Una sola mayoría por región y por año. Donde conviven dos religiones, culturas o idiomas mayoritarios, la región
      se parte en subregiones o se elige cuál pesa más, y `validar.py` lo exige de ahí en adelante.
- [ ] Preguntar antes de descartar una ficha a medio editar. La cruz del editor ya pregunta; falta que también lo hagan
      el cambio de idioma o de tema, el cierre de la ventana y el reinicio para actualizar.
- [ ] Arrancar siempre. Si los datos que bajó la actualización no se pueden leer, la app vuelve a los que trae adentro.
- [ ] Ajustes a mano en pantallas chicas. Con la interfaz agrandada, la barra de arriba se achica para que el botón
      quede siempre a la vista.
- [ ] Fuentes y estudios que se distingan por la forma también en el mapa, como ya pasa en la línea de tiempo.
- [ ] Exportar cada versión desde su etiqueta, y solo cuando sus pruebas terminaron bien.
- [ ] Detalles de uso. Que Esc cierre la bienvenida y F1 no la repita, que el último año visto se guarde al cerrar, que
      la rueda no corra la línea de tiempo cuando el acercamiento llegó al máximo y que el instalador de macOS deje la
      app anterior hasta tener lista la nueva.
- [ ] Textos más claros en la app. Que un artículo que no existe no parezca un problema de conexión, que «Datos» hable
      del lugar y no de la unidad del mapa, que la ayuda esté en la propia app y no en un archivo del repositorio, y que
      las consultas a Wikipedia lleven la versión que las hace.
- [ ] Créditos completos dentro de la app: la licencia de cada dato con su enlace, el aviso de adaptación de Cliopatria
      y la licencia de Godot.

## Cerrar la 0.3

- [ ] Probarla en más equipos. Está probada en Linux y en una Mac con Intel. Falta un Windows de verdad (con wine pasa
      la prueba completa), una Mac con Apple Silicon y otra con placa Radeon, una notebook con gráficos
      integrados y una pantalla táctil.
      `tools/probar-macos.sh` prueba cualquier Mac y deja un informe.
- [ ] La primera ficha extendida. Es la historia completa de una región, por secciones, con cada párrafo citado y
      revisada por una persona. El formato, el validador y el editor ya están.
- [ ] La Mac, a la par de los demás. Hoy ahí se actualizan solos los datos, pero la app no: cambiar el ejecutable
      invalida la firma, así que hay que bajar el `.app` entero y reemplazarlo de una vez. Falta también abrir el `.dmg`
      en una Mac; mientras tanto, el instalador por la Terminal no depende de él.

## La enciclopedia

La carga sigue por temas, y cada tema nuevo llega a las copias instaladas como actualización de datos.

- [ ] La época contemporánea fuera de Europa, los Estados Unidos y la Argentina: América Latina en el siglo XX, China
      después de Mao, la India independiente, África después de la descolonización y el sudeste asiático.
- [ ] Más estimaciones de población hechas por especialistas. Las que hay son casi todas de Europa y el Cercano Oriente;
      para el resto queda la serie por país. Los candidatos están en la lista de pendientes.
- [ ] De dónde sale cada capa. Las eras, religiones, culturas e idiomas que se cargaron primero, sobre todo las de
      Europa, todavía no dicen en qué ficha u obra se apoyan. `validar.py` cuenta cuántas faltan.
- [ ] Los contornos propios, contra un atlas. Se trazaron desde los sitios conocidos y las obras que cita cada uno; el
      paso siguiente es cotejarlos con TAVO y con los atlas de cada región.
- [ ] La religión de cada país hoy, con los datos del Pew Research Center de 2010 y 2020, en el bloque «País actual».
- [ ] Más textos para leer. Buscar ediciones legales de las fuentes que no tienen enlace y pedirle a la Wayback Machine
      una copia de las que faltan archivar.

## Datos abiertos a escala (0.4)

Los 27 000 lugares antiguos de Pleiades ya están. Lo que sigue multiplica la cantidad de datos, así que va junto con el
trabajo para que la app siga abriendo rápido; el diseño está en [Almacenamiento y descargas](docs/es/almacenamiento.md).

- [ ] Personas de Wikidata, con lugar y fecha de nacimiento y de muerte.
- [ ] Población por zonas, con las grillas de HYDE: cuánta gente vivía dentro de cada región y no solo en cada país, con
      su margen de error, y un modo de densidad en el mapa. Las grillas se bajan a mano, porque el servidor de la
      Universidad de Utrecht no acepta programas.
- [ ] Estados que dependían de otro. Cliopatria anota solo 26 dependencias, así que hace falta una lista propia con sus
      fuentes.
- [ ] Leer los paquetes y los lugares de Pleiades en segundo plano, mientras se ve la pantalla de carga.
- [ ] Bajar por partes lo que no haga falta desde el principio, con un tope de espacio en disco.
- [ ] Una copia permanente de cada versión de datos en Internet Archive y en Zenodo.
- [ ] Aligerar lo que viaja con la app: revisar campo por campo qué se empaqueta, qué se usa y qué conviene leer más
      tarde.

## Más adelante

- [ ] Movimiento (0.5). Migraciones, rutas comerciales, campañas y religiones que se extienden, como flechas y
      partículas sobre el mapa. Los ríos y los caminos antiguos de Pleiades entrarían acá, dibujados como líneas.
- [ ] Vista 3D (0.6), con relieve, agua y nubes, y la misma información del mapa plano. Tiene que verse bien también con
      OpenGL, que es lo que usan las Mac.
- [ ] Abrirla a todos (1.0). Una versión para el navegador, una guía para que otras personas sumen paquetes y la
      revisión de los datos por especialistas de cada época.
