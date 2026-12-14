# Progreso de TellMAP

[English](PROGRESO.en.md)

Lo que falta, por bloque y en orden de prioridad, y los hitos de cada versión con la decisión que tomaron y por qué.
Cada tarea pendiente tiene su issue en GitHub, que crea `tools/github/organizar.py`. La visión por versiones está en
[la hoja de ruta del plan](docs/es/plan.md#hoja-de-ruta).

## Por hacer

### Mapa, rendimiento y distribución (0.2)

- [ ] **Probar en otros equipos.** Está probado en Linux, con Vulkan y con OpenGL, y en una Mac con Intel. Falta un
      Windows de verdad (el `.exe` pasa `--verificar` y la prueba completa con wine), una Mac con Apple Silicon (en la
      integración continua, `verificar-macos` saca una captura y comprueba que no salga lisa, pero nadie la miró en
      una de verdad), una Mac con Radeon, una notebook con gráficos integrados y una pantalla táctil (una notebook o
      una tablet con Windows o Linux: para Android o iPad no hay versión). Antes de cada versión, en una Mac con Intel,
      `tools/probar-macos.sh` (los runners de GitHub no tienen esa GPU); el mismo guion sirve para probarla en una Mac
      con Apple Silicon.
- [ ] **Que la app de macOS también se actualice sola.** En macOS solo se actualizan los datos; con una versión nueva
      de la app, el aviso lleva a la página de descarga. Cambiar el ejecutable de adentro de `TellMAP.app` invalida su
      firma: hay que bajar el `.app` entero (un zip), reemplazarlo de una vez y reabrir.
- [ ] **Firmar y notarizar la versión de macOS** con una cuenta de Apple Developer (99 USD por año), para que se
      abra con doble clic sin pasar por Privacidad y seguridad.
- [ ] **Ver andar el `.dmg` de macOS.** `verificar-macos` arma con `hdiutil` un `.dmg` con `TellMAP.app` y un acceso a
      Aplicaciones, después de comprobar la app, y lo suma a la versión (si ese paso falla, la versión queda con el
      zip). Falta abrirlo en una Mac (`tools/probar-macos.sh` lo monta, lo compara con el zip y abre la app desde ahí);
      el README ofrece el instalador por Terminal, que no depende del `.dmg`. Instalar en Aplicaciones evita la *App
      Translocation* (macOS corre las apps en cuarentena desde una copia de solo lectura), que importa para que la app
      de macOS se actualice sola. Un `.pkg` no hace falta: la app no instala nada fuera del paquete y, sin notarizar,
      Gatekeeper lo frena igual.

### Enciclopedia progresiva (0.3)

- [ ] **Primeras fichas extendidas.** El formato, el validador y la revisión en el editor están; falta redactarlas
      sobre borradores reales y revisarlas en el editor.

### Contenido de la enciclopedia

Lo cubierto y lo que falta, región por región, está en [el informe de cobertura](docs/es/cobertura.md).

- [ ] **Rellenar los huecos de lo investigado** ([el procedimiento](docs/es/huecos.md)). `tools/enciclopedia/huecos.py
      informe --red --prioridad baja` lista lo que falta. Todos los paquetes tienen su alcance fijado, la prioridad alta y
      media con red se rellenó y se revisó dos veces, los hechos tienen sus fuentes y no quedan tramos vacíos ni fuentes
      sin lugar sin decidir. Falta lo que destapa cada ronda, porque completar una serie, una guerra o la obra de un autor
      la vuelve tema: hay que volver a correr la detección con red y rellenar lo que aparezca. Falta también la prioridad
      baja: unas 840 fuentes sin enlace de lectura, casi todas obras modernas con derechos vigentes que hay que revisar
      una por una por si tienen una edición legal de acceso abierto (OpenAlex sin clave revisa unas cincuenta por día y,
      de las cien revisadas, solo devolvió reseñas), y unas 45 en sitios que rechazan programas (fallos y censos
      argentinos, Gallica, HathiTrust, eScholarship, Science). De la Edad del Bronce y del Hierro quedan 58 fuentes que se
      buscaron cuando ORACC no respondía y la búsqueda de CDLI fallaba, y la detección de candidatos con red falla con las
      fechas antiguas de esos paquetes. El detector de sucesiones toma el artículo de Wikipedia de una fuente (que suele
      ser el de su tema: la cultura, el imperio) como si la fuente fuera ese tema, y abre eslabones que no faltan; tiene
      que dejar de contar las fuentes. Se rellena por rondas hasta que el informe de cada paquete no muestre nada más que
      lo decidido.
- [ ] **Lo que falta de la Edad del Bronce.** Culturas y sitios que la detección con red marca y no tienen ficha
      (Véraza, Elp, Věteřov, Noua, Glasinac, Milavce, Deverel-Rimbury, Brnjica, los nuragas de Cerdeña, el período de
      Amarna como conjunto y la necrópolis tebana), las culturas que salieron por falta de fuente (Lola, Begazy-Dandybai,
      Chust, Glazkovo, Ymyyakhtakh, Samus) y los sitios menores del Indo y de Irán.
- [ ] **La época contemporánea fuera de Europa, los Estados Unidos y la Argentina.** Faltan la historia política del
      siglo XX de Brasil, México, Chile y el resto de América Latina, China después de Mao, la India independiente,
      África después de la descolonización y el sudeste asiático, con sus fuentes propias.
- [ ] **Más enlaces de lectura para lo contemporáneo.** 302 de las 629 fuentes contemporáneas no tienen enlace:
      muchas tienen derechos vigentes (los textos de Perón entran en dominio público en 2045) y varios sitios (PNAS, la
      Royal Society, el IPCC, la Biblioteca Kennedy, mises.org, oll.libertyfund.org) le responden 403 al verificador
      aunque abren en un navegador. Habría que aceptar los DOI y los sitios oficiales que rechazan programas,
      comprobándolos a mano, y buscar las sentencias de las causas contra el kirchnerismo en una copia oficial que
      responda.
- [ ] **Causas judiciales en curso.** Los hechos dicen el estado a noviembre de 2026: el juicio oral de Cuadernos sin
      sentencia, y sin confirmar si empezaron los de Hotesur-Los Sauces y el Memorándum con Irán. Hay que revisarlos
      cada tanto y actualizar sus hechos.
- [ ] **Lo que quedó afuera de los temas contemporáneos**: Saint-Simon, Fourier, Owen, Bebel, Zetkin, Kollontai,
      Lumumba, Amílcar Cabral, Deng Xiaoping, Gödel, Wiener, Russell (solo como autor), Pessoa, Brecht, Calvino, Eco,
      Onetti, Carlos Fuentes y Clarice Lispector (Galeano ya tiene ficha). Hawái no tiene región (Pearl Harbor queda
      fuera de todas). En las guerras y el orden mundial faltan la Orden Nerón y el decreto Nacht und Nebel, la paz de
      Riga y los tratados de Londres y Bucarest de 1913, los acuerdos de Évian y la salida de Francia del mando de la
      OTAN, los ataques de 2025 y la guerra de 2026 contra Irán como fichas propias; un tema del
      terrorismo en Europa (Niza, Charlie Hebdo, Bataclán, Crocus); Sájarov y los disidentes soviéticos; la
      filtración de Frances Haugen y Facebook en PRISM; y Urartu, la Asiria media y los mahajanapadas como temas.
- [ ] **Lo que quedó afuera de los temas americanos.** La historia de los Estados Unidos del siglo XIX (la política
      antes de la guerra civil, su literatura, Texas en 1835-1836) y la de México después de 1821; Ecuador como tema
      propio (Olmedo, y Flores y Rocafuerte después de 1830) y las repúblicas de la Nueva Granada y Venezuela después de
      1830; la compra de la Luisiana (1803) y la disolución de la Gran Colombia como hechos propios; Filipinas en la Nueva
      España (Legazpi, Salcedo); las guerras yaquis de 1825 a 1929; el terremoto de Lima de 1687, la rebelión de
      Antequera en el Paraguay, el ataque de L'Hermite al Callao (1624) y las exploraciones del Pacífico sur del siglo
      XVI; la cultura Chorrera; y la expedición de Franklin con los testimonios inuit. Fuera de América, Qibya (1953) y
      el caso Lavon en Tierra Santa, y la crisis de Suez y la guerra civil rusa como hechos propios en las guerras.
- [ ] **Pueblos originarios de América: lo que quedó por confirmar.** Las cifras que los revisores no pudieron cotejar
      con el texto quedaron atribuidas y con confianza media: los torturados y muertos del auto de fe de Maní (unas
      4500 y 158, según Clendinnen), las «más de cuarenta mil» personas de un día del sitio de Tenochtitlan en la
      tercera carta de Cortés, los cráneos del Huey Tzompantli (las cifras del INAH y las de Wikipedia difieren), el
      medio millón de indios sacados de Nicaragua (Radell), las cifras de Cook y Dobyns para el Perú de 1520, el
      47-67 % del carbono de Koch y otros (2019), los muertos de la viruela de 1733 en Groenlandia, la población
      powhatan y los muertos coloniales de la guerra del rey Felipe, de Mabila y de Awa'uq. Por confirmar también: la
      ley de 1570 dada en Évora, los votos finales de Pedro Claver (1622), el Colegio del Príncipe (1619 o 1620), la
      llegada de Antonio Ricardo a Lima (1580 o 1581), la tasa de Santillán (1558 o 1559), el Juzgado General de
      Indios (1585 o 1591-1592) y si Vivar atribuye a Inés Suárez la muerte de los rehenes de 1541. Lewy (2004) no se
      pudo leer (Commentary responde 403). Sin enlace legal, aunque son de dominio público: Staden, Carvajal, Acuña,
      Antonil, Nóbrega, Sandoval, Mariño de Lobera, Góngora Marmolejo, los autos de Otermín y el proceso de Acoma.
      Los 280 enlaces de estos paquetes todavía no tienen copia archivada. En el mapa, El Tajín cae en
      Aridoamérica y La Venta, Izapa y Chiapa de Corzo en el área maya, porque los polígonos son aproximados; el
      monumento a Colón sigue en su sitio viejo de Buenos Aires. El inglés es traducción automática: conviene
      revisarlo.
- [ ] **Estimaciones curadas fuera de Europa y el Cercano Oriente.** Las series por país de HYDE cubren todo, pero
      la parte de la población mundial que tiene además una estimación de especialistas para su región (Russell,
      Urlanis, Butzer, DellaPergola, los censos Han) va de un tercio en el año 1 a casi nada antes de Cristo y después
      de 1600. Candidatos: McEvedy y Jones (1978) para todo el mundo, Durand para China e India, Scheidel para el
      Imperio romano, Livi-Bacci para América. Sin estimación curada siguen también Bohemia, los Balcanes, Valaquia y
      Moldavia, el Báltico y Sicilia (Russell y Urlanis las dan agrupadas).
- [ ] **Población por polígono.** Las series son de países enteros: una región más chica que sus países (la Rus,
      Mesoamérica, los Andes) recibe la población de los países completos, y las regiones que están dentro de otra
      (Siberia, el Tíbet, el sur de la India, la Patagonia…) no tienen serie propia. Con las grillas de HYDE se podría
      sumar la población dentro de cada polígono (ver 0.4).
- [ ] **Tierra que queda sin región** (0,4 %): el extremo de Chukotka al este del meridiano 180, Svalbard, Hawái, las
      Azores y otras islas alejadas, y franjas costeras que los polígonos curados no alcanzan. El detalle por país
      está en el informe de cobertura.
- [ ] **Fuentes medievales sin lugar de escritura.** 18 fuentes (Beowulf, la Edda poética, el Cantar de Roldán, el
      Cuzarí…) no aparecen en el mapa porque su lugar es desconocido; cargar el que proponga la bibliografía, con
      `aprox` y confianza baja, o dejarlas así.
- [ ] **Más enlaces de lectura.** En lo medieval faltan traducciones en español y textos de sitios como el Medieval
      Sourcebook de Fordham o el Corpus Thomisticum.
- [ ] **La Argentina hasta 1912: lo que quedó pendiente.** Sin enlace legal: las leyes de tierras de 1882-1885, el
      Sistema económico y rentístico de Alberdi, Fronteras y territorios federales de Barros y buena parte de la
      historiografía con derechos vigentes. Sin ficha por falta de datos verificables: los hospitales coloniales de
      Santiago del Estero y Mendoza, la violencia unitaria de 1829 (Rauch) y la de Quiroga después de La Ciudadela, los
      diputados rioplatenses en Cádiz, las obras de Eduardo Wilde, Miron Burgin como persona y el libro de Di Meglio
      sobre la Mazorca. Por confirmar en el texto: la cifra de Lynch (unas 2000 muertes entre 1829 y 1852), las bajas
      de Obligado según cada parte, la frase «Quiera el pueblo votar» del manifiesto de 1912, las cartas de Mitre y de
      Sarmiento sobre el Chacho y el año del Instituto Rosas (1938 o 1941). Varias obras académicas todavía no dicen su
      crítica principal con autor. Cuatro fuentes siguen sin lugar de escritura (el Requerimiento, el Demócrates alter,
      la carta de Luis Ramírez y el diario de Luis de la Cruz). El inglés de estos paquetes es traducción automática:
      conviene revisarlo.
- [ ] **Tierra Santa: lo que quedó afuera.** El Sinaí va con Egipto. Líbano, Siria, Transjordania, Arabia, el Magreb y
      Chipre tienen solo la serie por país de HYDE, Gapminder y la ONU, sin estimación curada. Armenia tiene capas
      hasta 1920: después, la parte turca la pinta Anatolia y la república de Armenia queda sin capas. 24 fuentes sin
      lugar de escritura (el Nuevo Testamento, la Crónica de Miguel el Sirio, las fatuas de Bin Laden…). Los rollos
      digitalizados del Museo de Israel (dss.collections.imj.org.il) no responden y no tienen enlace. Los videos con
      que grupos yihadistas reivindican atentados no se enlazan, a propósito: los hechos dicen quién los reivindicó y
      cómo, con su artículo de Wikipedia.
- [ ] **Los celtas: lo que quedó afuera.** Sin enlace porque los sitios no le responden al verificador: LacusCurtius
      (casi todos los autores antiguos tienen enlace de Perseus, The Latin Library o Wikisource, pero no todos),
      Hesperia (las inscripciones celtibéricas y lusitanas), RIIG (el calendario de Coligny), la Biblioteca Virtual
      Cervantes (El cerco de Numancia) y legislation.gov.uk (las leyes galesas de 1535, 1993 y 2005). Sin copia
      abierta verificada: Lebor Gabála, Sanas Cormaic, los escolios de Berna, el Senchas Már, la Cáin Adomnáin, las
      leyes de Hywel, el Libro de Leinster y las glosas de Würzburgo. Sin ficha por falta de fuente comprobada: los
      celtas de Silesia, las inscripciones nóricas, Panóias, Uley, Hayling Island, Corent, Monte Bibele, las
      estimaciones modernas de población prerromana por autor (Beloch, McEvedy y Jones, Millett) y la cifra de muertos
      de la matanza de Galba. 18 fuentes sin lugar de escritura (el Mabinogi, el Libro de Taliesin, el Senchas Már…).
      Capas: el islam figura mayoritario en Anatolia y Galacia desde 1071 aunque la conversión fue gradual; pintar el
      galó de la Alta Bretaña pide una subregión propia; Egipto, el Levante y el Magreb tienen tramos con dos entradas
      mayoritarias a la vez. El inglés de estos paquetes es traducción automática.
- [ ] **Personas y fuentes en el centro de su ciudad.** En Buenos Aires siguen en un mismo punto unas 250 personas y
      240 fuentes (y cientos en Londres, París y Roma), además de unos 430 hechos sin un sitio único. Donde se sepa con
      seguridad, las personas podrían ir a su institución (una universidad, un diario) y las fuentes al lugar donde se
      escribieron; mientras tanto, la lista del grupo las muestra.

- [ ] **Contornos de las entidades propias contra un atlas.** Los de `data/mapa/entidades_propias.json` salen de
      los sitios atestiguados y de las obras citadas, sin el mapa de cada atlas a la vista: varios tienen pocos
      vértices y las citas de libros van sin página. Cotejarlos con TAVO, Wilkinson o el atlas de cada región, y
      sumar las etapas que faltan (Alepo entre Mursili I y Mitani, Siquem antes de Amarna, Dilmún temprano). En la
      Edad del Hierro, los contornos de Parsua y Ellipi son conjeturales, y el fin de Urartu, que Cliopatria lleva
      hasta 551 a. C., no es seguro (la conquista meda se pone entre c. 610 y 585). Después de la caída de Asiria, la
      etapa propia del Imperio neoasirio pasa entera a Babilonia en 611-601 a. C., sin la parte que tomaron los medos
      ni el dominio egipcio de Siria y el Levante de 609-605. De 1200 a. C. a 500 d. C. fuera de Oriente Próximo, los
      contornos se trazaron por valles y costas sin atlas a la vista y varias fechas de fin son convencionales (los
      mahajanapadas, las *civitates* belgas, los masilios); faltan Awsan (sin ubicación firme de su capital),
      Pataliputra entre 0 y 319, Mégara, Mesene, Eubea, Caere y los etruscos después de 500 a. C., Macedonia en
      292-278, Judea en 167-145, Omán, Kinda y Bahréin después de 331 a. C. El paso 2 funde los pedazos de menos de
      unos 600 km² con un vecino, y por eso algunas capitales propias caen en otra entidad o sin dueño: Veyes con Roma,
      Útica con Cartago, Kawa, Passarón de los molosos, la de los alóbroges y la de la Liga latina; hay que alinear esos
      contornos con los vecinos o agrandarlos. Los errores de Cliopatria que se corrigen acá se le reportan.
- [ ] **Respaldo de las capas de todas las regiones.** Las eras y capas que se escribieron para Asia, Oriente
      Próximo, África, Oceanía y América tienen en `tools/enciclopedia/respaldos/capas.json` los artículos, fichas y
      obras que las sostienen; las de Europa y las más viejas de todas las regiones todavía no: `validar.py` dice
      cuántas faltan. De las de África, Oceanía y América, 139 no tienen fuente en lo investigado (continuaciones de
      otra entrada, lenguas coloniales, colonos y «sin registro» sin base): hay que investigarlas en una ronda de
      huecos.

### Almacenamiento y descargas

El plan, con umbrales y dónde se aloja cada cosa, está en [Almacenamiento y descargas](docs/es/almacenamiento.md).
Cada paso se hace cuando se cruza su umbral, no antes.

- [ ] **Leer los paquetes en un hilo aparte** cuando la enciclopedia pase los 10 MB o tarde más de 1 s en abrir (la
      app lo dice al arrancar: «Enciclopedia: N elementos… en X ms»), con un índice compacto en memoria. Ya pasó los
      10 MB (14,2 MB, 12 881 elementos de 47 paquetes), aunque en un equipo sin otra carga abre en unos 650 ms.
- [ ] **Teselas por época y macrorregión, administrador de descargas y caché con tope** (autoload `Descargas`: cola
      con prioridades, dos pedidos a la vez, nada mientras se mueve la línea de tiempo, lectura en
      `WorkerThreadPool`, caché de 500 MB con «Vaciar caché» en Ajustes). Hace falta con la 0.4 o al pasar los 50 MB.
- [ ] **Espejos permanentes** de cada versión de datos en Internet Archive y Zenodo, con las dos direcciones en el
      manifiesto del actualizador.
- [ ] **Los enlaces de lectura que quedaron sin copia.** Algunos enlaces (de Gutenberg, penelope.uchicago.edu,
      eur-lex…) no tienen copia en la Wayback Machine; `validar.py` dice cuántos. `python3
      tools/enciclopedia/enlaces.py --guardar` le pide que los archive, de a uno cada 15 s, y la Wayback Machine frena
      los pedidos después de unos pocos. La API de disponibilidad a veces no devuelve una copia que existe: volver a
      correrla encuentra más. Falta correr `--comprobar`, que lista los originales caídos.
- [ ] **Religión por país hoy** (Pew Research Center, 2010 y 2020) como serie más del bloque «País actual», y con eso
      las capas de religión de las regiones del mundo en la época actual.
- [ ] **Revisar qué guarda y qué carga la app.** Recorrer toda la app y sus datos en busca de lo que no tiene sentido
      que esté ahí: campos y archivos que la app carga pero no usa, datos que viajan en `data/` (y se empaquetan y
      descargan) sin que la app los lea, y datos guardados en un objeto donde se vuelven ineficientes (repetidos en
      cada elemento, leídos enteros para usar una parte, recalculados en cada año) y que estarían mejor en otro lado:
      un índice aparte, una carpeta fuera de `data/` o un archivo que se lee recién cuando hace falta.

### Datos abiertos a escala (0.4)

- [ ] **Pleiades: lo que falta.** Una parte de los lugares de la enciclopedia está unida a uno de Pleiades; el resto
      no tiene el identificador en Wikidata o es moderno. Cuando se suman lugares antiguos, hay que volver a correr
      `tools/pleiades/enlazar.py` (`validar.py` avisa si la unión nombra un lugar que ya no existe, pero no si falta
      uno nuevo). Los datos se leen en el hilo principal la primera vez que hacen falta (unos 150 a 270 ms al
      acercarse al mapa o al buscar por primera vez): pasarlos a un hilo con los paquetes, cuando se haga ese paso.
      Las descripciones de Pleiades están en inglés. Quedan afuera los 8800 lugares sin ubicación, los 1400 sin fechas
      y los que no son un punto (ríos, montes, islas, regiones, pueblos, rutas): los ríos y las rutas podrían ir como
      líneas en la 0.5.
- [ ] **Personas de Wikidata.** Con lugar y fecha de nacimiento y muerte.
- [ ] **Grillas de población de HYDE.** La serie por país de HYDE ya está (vía Our World in Data). Falta la grilla de
      5 minutos de arco, con sus escenarios bajo y alto, para sumar la población dentro de cada polígono, dar rangos
      de incertidumbre y poblar un modo de densidad en el mapa. El servidor de la Universidad de Utrecht
      (geo.public.data.uu.nl) pide resolver una verificación anti-bots y el depósito de HYDE 3.2 en DANS no responde:
      hay que bajarla a mano desde un navegador y dejarla en `raw_data/`.
- [ ] **Vasallaje.** Las relaciones de vasallaje y dependencia de Cliopatria.

### Movimiento (0.5)

- [ ] **Movimiento en el mapa.** Migraciones, rutas comerciales, campañas militares y difusión de religiones como
      flechas animadas y partículas.

### Vista 3D (0.6)

- [ ] **Vista 3D.** Relieve real, agua con shader propio, nubes y efectos, con la misma información del mapa 2D. Se
      elige en Ajustes. En Mac se dibuja con Compatibility (OpenGL), que no tiene varios efectos de Forward+
      (iluminación global SDFGI y VoxelGI, niebla volumétrica, reflejos SSR): la vista tiene que verse bien sin ellos,
      o las Mac que puedan eligen «Avanzado» en **Motor de dibujo**.

### Versión 1.0

- [ ] **Versiones descargables y web.** Las descargables ya están; falta la versión para el navegador.
- [ ] **Guía para sumar paquetes.** Para que otras personas sumen paquetes de la enciclopedia.
- [ ] **Revisión por especialistas.** De los datos, por área y época.

## Hecho

### La enciclopedia

Los paquetes nuevos llegan a las copias instaladas como actualización de datos, sin esperar una versión de la app. Qué
trae cada uno está en [la enciclopedia](docs/es/enciclopedia.md#qué-hay-hoy).

- **Los pueblos originarios de América y su colonización**: catorce paquetes, del poblamiento del continente a la
  independencia de cada zona (y al menos hasta fines del siglo XVIII donde siguió la colonia), sin leyenda negra ni
  leyenda rosa. Lo disputado dice primero lo que muestran los documentos y la arqueología y después quién lo
  interpreta cómo; las tesis generales («España trajo la
  civilización», «fue un genocidio») van con sus autores y su crítica. Donde hay registro están la guerra, el
  sacrificio y la esclavitud entre pueblos indígenas, la obra civilizatoria de cada potencia (con si sus leyes se
  cumplían) y sus abusos documentados; los mitos que los documentos desmienten tienen ficha que lo dice.
  Norteamérica se divide en sus diez áreas culturales, se suman el área maya y la Amazonía brasileña, y todas las
  regiones americanas tienen capas de cultura, idioma y religión. Las fichas americanas que ya estaban siguen el
  mismo criterio (Mesoamérica se define también por el sacrificio, las eras de los virreinatos cuentan la caída
  demográfica y el Grito de Dolores, que se dio en nombre de Fernando VII).
- **Fronteras propias donde Cliopatria no llega**: antes del 1200 a. C. el mapa político suma 84 entidades revisadas
  a mano, en 159 etapas con su contorno, su fuente y qué tan seguro es (las ciudades-estado de Sumer, Ur III, la
  Babilonia de Hammurabi, Elam y sus reinos, Ebla, Mari, Yamhad, Qatna, Ugarit, las ciudades de Canaán, los reinos
  de la época de los karum, Arzawa, Alashiya, Kerma, Dilmún, los palacios de Creta, Pilos, Erlitou y Liangzhu,
  entre otras). Donde se pisan con Cliopatria gana la propia, y el contorno se queda corto donde el control es
  dudoso; la ficha de la entidad muestra cada etapa con su fuente y su nota.
- **Fronteras propias de 1200 a. C. a 500 d. C. fuera de Oriente Próximo**: donde Cliopatria deja vacía una zona con
  fichas en la enciclopedia, el mapa suma 103 entidades nuevas y 168 etapas (con las que completan entidades que
  ya estaban): Bizancio y Calcedonia, a las dos orillas del Bósforo, que Cliopatria deja sin dueño en todos los años
  (la capa propia les da quien gobernaba cada orilla, hasta hoy), las polis griegas de la época clásica con su territorio, Siracusa, Tarento, Veyes, la Roma de los reyes y la República
  temprana en el Lacio; Cartago y los fenicios de Occidente, Masalia, Tartesos, los pueblos íberos y celtíberos, las
  *civitates* de la Galia de César y los reinos britanos con moneda; Kush con Kawa y Kerma, Dʿmt, Saba antes de 800,
  los mineos, Qatabán y Lihyán; los janapadas del período védico y los mahajanapadas que faltaban, el comienzo de los
  gupta, Shu y Qin; los olmecas, Teotihuacan, Cuicuilco, El Mirador, Kaminaljuyú, Chavín y los mochicas. Una cultura
  arqueológica sin Estado documentado (Nazca, Pucará, Paracas) no se dibuja como reino.
- **La Edad del Bronce en Egipto y Mesopotamia**: cuatro paquetes, del comienzo de la línea de tiempo (3400 a. C.) al
  fin del Reino Nuevo y de los casitas, con cada rey atestiguado de cada dinastía (los menores, con la lista de su
  dinastía como respaldo), sus funcionarios, campañas, archivos y sitios. Egipto sigue la cronología de Shaw (2000) y
  Mesopotamia la cronología media; lo que solo cuentan las listas reales o la épica va como tradición, dicho así.
  Las regiones del tramo (Egipto, Nubia, Mesopotamia, el Levante, Siria, Anatolia, el Egeo, Chipre, Arabia, el
  Cáucaso e Irán) tienen eras y capas de religión, cultura e idioma desde 3400 a. C.: hurritas, amorreos y casitas,
  el eblaíta, el hitita, el luvita y el hático, la religión elamita (y no la irania, que llega recién hacia 1000 a.
  C.), la Creta minoica y las Cícladas, Dilmún, Kura-Araxes, cada una desde que hay registro.
- **La Edad del Bronce en Anatolia, el Levante y el Egeo**: tres paquetes, del 3400 a. C. a las destrucciones de
  c. 1200: los reinos hititas con toda su serie de reyes, Mitani y el Cáucaso; Ebla, Ugarit, las ciudades cananeas,
  Chipre y el Golfo; las Cícladas, la Creta minoica y la Grecia micénica. El siglo XIII hitita sigue la cronología de
  Bryce, coherente con Muwatalli II hasta 1272; la épica y lo bíblico van como tradición.
- **La Edad del Bronce en Europa, la estepa, Irán y el Indo**: tres paquetes de arqueología, del 3400 a. C. al paso a
  la Edad del Hierro: el megalitismo tardío, el campaniforme, El Argar, los nuragas y las terramaras; Únětice, el
  Bronce nórdico, el Tollense, Yamna, Sintashta y Andronovo; Elam con sus series de reyes, Jiroft, Bactria-Margiana y
  la civilización del Indo hasta la India védica temprana. Las fechas son de radiocarbono calibrado, y las lenguas y
  migraciones se cuentan con lo que muestra el ADN antiguo y, atribuido, quién lo interpreta cómo.
- **Asia oriental, Oceanía, África y América del 3400 al 1200 a. C.**: cuatro paquetes, casi todos de arqueología:
  Liangzhu, Longshan, Taosi, Shimao, Erlitou con Xia como tradición aparte, Erligang y Shang en Anyang con sus reyes
  (los de las inscripciones oraculares distinguidos de los que solo da el Shiji), Sanxingdui, Jōmon, Mumun y las
  piedras de ciervo; Ban Chiang con la disputa de sus fechas, la salida austronesia desde Taiwán y Lapita; Nubia del
  Grupo A a Kerma, Punt, el Sahara que se seca, Tichitt, Kintampo y la expansión bantú como hipótesis; Caral-Supe,
  Valdivia, los centros en U, San Lorenzo, Paso de la Amada, Poverty Point y el Ártico paleoesquimal. Las fechas son
  de radiocarbono calibrado y lo disputado va con quién sostiene qué.
- **Oriente Próximo, Egipto y Nubia en la Edad del Hierro (1200-539 a. C.)**: tres paquetes, del colapso de c. 1200 a
  la toma de Babilonia por Ciro (Egipto, hasta la conquista persa de 525): Asiria y Babilonia rey por rey, con la
  biblioteca de Asurbanipal y las fuentes que salen de ella; los filisteos, Israel y Judá, Fenicia y los reinos
  arameos, con lo que muestran las inscripciones y la arqueología separado del relato bíblico; los neohititas, Urartu,
  Frigia, Lidia, el Egipto libio, kushita y saíta, Kush de Napata, Elam, los medos y los persas, y Saba y los oasis de
  Arabia. Asiria sigue la lista de epónimos, Egipto a Shaw (2000) e Israel y Judá a Thiele, con las sincronías asirias
  como anclas; las once regiones del tramo tienen sus eras y capas de religión, cultura e idioma hasta 539.
- **Eras y capas de todo el mundo hasta el 1200 a. C.**: cada región tiene, año por año, quién la ocupaba, sus
  creencias, su cultura y su idioma, con las fases arqueológicas con nombre donde no hay Estado. Lo que no tiene textos
  se dice así (creencias conocidas solo por tumbas y santuarios, lenguas sin documentar con su hipótesis en la nota), y
  las tierras todavía deshabitadas solo llevan una era que lo dice. Las fichas que ya existían del tramo se alinearon
  con la cronología de los temas nuevos.
- **África, Oceanía y América, con capas en todos los años**: las regiones de África y Oceanía tienen religión, cultura
  e idioma de 3400 a. C. a hoy (Nok, Ghana, Malí, Aksum, la expansión bantú, la islamización, Lapita y el poblamiento
  del Pacífico, la colonia y las independencias), y las tierras todavía sin gente llevan «Sin población humana». En
  América, las entradas de miles de años antes de la conquista se parten en sus culturas y horizontes, con los
  Estados y las culturas regionales como importantes donde no ocupaban toda la región.
- **Europa, con capas en todos los años**: las regiones de Europa tienen era, religión, cultura e idioma en cada año
  de 3400 a. C. a hoy (el norte ruso y el Volga-Urales en el Hierro y la Edad Media, Rus, Polonia, el Báltico y
  Finlandia en la Edad del Hierro), con las minorías y los cambios que faltaban: judíos y la Shoá, islam,
  protestantes, viejos creyentes, los sin religión de los censos, lenguas regionales y de la inmigración, alemanes del
  Volga, calmucos, sami y romaníes. Cada entrada tiene una fuente que trata esa región en esos años; donde ninguna
  dice qué pesaba más, el tramo queda sin mayoritaria y la nota lo explica.
- **Asia, con capas en todos los años**: las regiones de Asia tienen era, religión, cultura e idioma en cada año de
  3400 a. C. a hoy: el Cáucaso, Asia central, Xinjiang, el Tíbet, Mongolia, Manchuria, Siberia, Corea, Japón, Taiwán,
  el sur y el noreste de la India, Sri Lanka, el Sudeste asiático e Insulindia, con los cambios de mayoría (la
  islamización, la sinización del sur, la llegada de los rusos) fechados por la bibliografía y explicados en la nota
  cuando fueron graduales, y las minorías con peso (maniqueos, nestorianos, budistas, ainu, han de Manchuria). Las
  eras gruesas se partieron en sus dinastías y en Oriente Próximo se taparon los años sin mayoritaria después de
  539 a. C.
- **Lo incierto se ve distinto**: de quien no tiene años conocidos se da el tramo más estrecho que permiten las
  fuentes («en algún punto entre 2200 y 2150 a. C.»), sin repartir años entre los reyes de una lista; lo que conoce
  solo la tradición lo dice, y un hecho que cuentan solo textos posteriores va como de fuente débil. Cada caso lleva un
  sello en la ficha que explica qué se sabe, va en cursiva en las listas y tiene el filete punteado en el mapa, como un
  límite dudoso: así ninguna persona del tramo queda fuera del tiempo sin decir por qué, y lo dudoso no se confunde
  con lo atestiguado. Lo mismo en el espacio: una ciudad cuyo sitio no se identificó (Ekallatum, Andarig, Kurda,
  Kazallu, Rapiqum) va en su ubicación estimada, con el nombre seguido de «(?)» como en los atlas históricos, un
  círculo punteado del radio de incertidumbre y los sitios propuestos, cada uno con quién lo propuso.
- **Sin huecos en lo investigado**: cada paquete tiene un alcance fijo (sus regiones, sus años, sus ejes y qué tan
  conocido es lo que incluye) y `tools/enciclopedia/huecos.py` lista lo que falta adentro, con Wikidata como pista y no
  como verdad; cada lote pasa por quien escribe, quien revisa sin haberlo escrito y quien corrige, porque la revisión
  encuentra resultados invertidos, datos falsos de Wikidata y omisiones de un lado. Así están los presidentes,
  vicepresidentes y gobernadores argentinos que faltaban, la guerra del Paraguay combate por combate, el virreinato y
  las independencias, Rosas y su época, los califas, cruzadas y conflictos de Tierra Santa con la versión de cada parte,
  los papas, emperadores y cruzadas medievales, las guerras y dirigentes del siglo XX, obras de Marx, Engels, Lenin y
  Ayn Rand, y las capas de todas las regiones investigadas hasta hoy, con sus minorías, mayorías solo donde una cifra
  las sostiene y sin anacronismos viejos. También las obras centrales de los autores de las letras y el pensamiento del
  siglo XX, las encíclicas y los textos de Lenin y la Comintern, los dirigentes de la Guerra Fría y de la Europa de
  hoy, y los siglos que cada tema tenía vacíos (la Asiria media, la India védica, la China Tang y Song, la Grecia
  arcaica, el Líbano de los maronitas y los drusos), con un hecho o un documento propio en cada uno o la decisión de
  que lo cubre otro tema. Los paquetes de América tienen su alcance fijado y ya entraron la Norteamérica colonial (la
  guerra franco-india, los hitos de la independencia de los Estados Unidos, las guerras con los pueblos indígenas y el
  traslado de los indios), la independencia de México y la República Federal de Centroamérica, los próceres de la
  Nueva Granada y Venezuela hasta la Gran Colombia, los virreyes del Perú, los gobernadores y toquis de Chile, los
  Incas de la tradición de los cronistas, los reyes de Portugal por lo que significaron para el Brasil, la revolución
  haitiana con las matanzas de cada lado y los exploradores del Ártico. Después entraron los virreyes de Nueva España
  que faltaban, los presidentes del Congreso Continental, los monarcas de Navarra y los califas y jefes de gabinete que
  completaban sus series. Los paquetes de la Edad del Bronce y del Hierro también tienen su alcance fijado, y cada
  persona lleva el ítem de Wikidata que es suyo y no el de la lista, la dinastía o el reino en que aparece, porque con
  ese otro la detección de series la daba por faltante.
- **Cada hecho, con su fuente**: todos los hechos citan al menos una fuente que los documenta: una que tmap ya tenía
  cuando de verdad trata ese hecho (no solo porque cae en la misma región y época) o, si no, el documento mismo, el
  testimonio de quien lo vivió o el estudio de referencia. Un hecho que ninguna fuente verificable sostiene no entra.
  Todos los lugares tienen fundación: la documentada o, si no la hay, una estimada desde la ocupación más antigua del
  sitio, marcada como aproximada.
- **Enlaces de lectura legales**: unas 520 fuentes más tienen un enlace al texto en Wikisource, el Proyecto Gutenberg,
  Internet Archive o un sitio oficial, comprobado y marcado como de dominio público o de acceso abierto; las obras con
  derechos vigentes quedan sin enlace, con el motivo, y nunca se enlaza una copia que no sea legal.
- **Los hechos, en el sitio donde pasaron**: 209 hechos que estaban en el centro de su ciudad van al lugar preciso,
  con las coordenadas de su artículo en Wikipedia: el Fuerte o la Casa Rosada para virreyes y presidentes, el Congreso
  de su época para las leyes, el tribunal para los juicios, el campo para las batallas. Lo que no tiene un sitio único
  (una elección, una epidemia, una guerra) sigue en la ciudad.
- **Los celtas, de sus raíces preindoeuropeas a su fin**: nueve paquetes, con capas de cultura, idioma y religión
  desde el Neolítico en las doce regiones donde vivieron celtas o sus antecesores. Casi todo lo que se sabe de ellos
  viene de griegos y romanos que fueron sus enemigos, de la arqueología y de textos escritos por monjes siglos
  después: cada ficha dice de qué fuente sale lo que afirma, y las cifras antiguas van como testimonio con su crítica.
- **La Argentina de los pueblos originarios a la ley Sáenz Peña**: siete paquetes, con todos los virreyes y
  presidentes. En lo disputado, cada ficha dice primero lo que muestran los documentos y después quién lo interpreta
  cómo, sin adherir a la historia liberal mitrista ni a ningún revisionismo; cada obra historiográfica lleva su tesis
  y su crítica principal.
- **La época contemporánea, en siete paquetes temáticos** (pensamiento económico, ideas políticas, la Argentina desde
  1880, ciencia y tecnología, cultura libre, guerras y orden mundial, letras y pensamiento del siglo XX). Los temas
  disputados dicen quién sostiene qué y su crítica principal; los fallos, el tribunal, qué resolvió y si está firme.
- **El mundo entero en regiones, con su población**: 46 regiones armadas con las fronteras de los países de Natural
  Earth completan el mapa (88 regiones sobre el 99,6 % de la tierra firme). Cada frontera compartida se simplifica una
  sola vez para los dos lados, así las regiones no se superponen. La población de cada región desde el 10 000 a. C.
  suma la serie por país de Our World in Data, y las estimaciones curadas de especialistas mandan sobre ella.
- **Tierra Santa, de la Antigüedad a hoy**: escrituras, la primera expansión islámica, las cruzadas desde todos los
  lados, el sionismo y el nacionalismo árabe, y los documentos modernos.
- **La Europa medieval, con énfasis en la filosofía**: de Agustín y Boecio al humanismo, con al-Ándalus, la filosofía
  judía y Bizancio.
- **Verificado contra Wikipedia y Wikidata**: desde la Europa medieval, cada paquete resuelve sus artículos en
  Wikipedia, toma de Wikidata los ids, las coordenadas y los títulos en español, y cruza las fechas de vida; donde
  Wikidata contradice a Wikipedia queda la fecha mejor respaldada. Solo entran enlaces de lectura que responden.
- **Familias de religiones, culturas e idiomas** (`familias.json`), con jerarquía y color fijo, para que la misma
  religión tenga siempre el mismo color y la leyenda agrupe por familia.

### 0.3.6 (17 de noviembre de 2026)

- **macOS se instala a la primera**: un comando en la Terminal (`tools/instalar-macos.sh`) elige la versión para Intel
  o para Apple Silicon, la deja en Aplicaciones y la abre sin cuarentena, sin pasar por Privacidad y seguridad. El
  zip universal se reemplaza por uno para cada procesador, de la mitad de tamaño.
- **El logo**: la rosa de los vientos, que reemplaza el ícono de Godot en la app y en el sitio.
- **La prueba del editor no acumula formularios**: espera un cuadro cada 50 elementos, porque lo que se saca de la
  escena se libera recién al terminar el cuadro y con la enciclopedia entera una sola sección pasaba los 3,8 GB.

- **Nada en el mapa antes de tiempo**: una persona cuyo `activo` tiene `desde` y `hasta` aparece en su lugar de
  actividad solo esos años; antes, donde nació, y después, donde murió. Los hechos aparecen en su año, y «Ver en el
  mapa» y el buscador llevan a un año y un punto donde se ve. Así el mapa no muestra a nadie donde todavía no estaba.
- **Actualizaciones a la vista**: el cartel que las ofrece va encima de todo, la consulta se repite cada hora mientras
  la app está abierta, y si la de al abrir falla, un aviso lo dice; cada resultado queda en el registro. Desde el
  código, `user://` es otra carpeta, para que las pruebas no cambien los ajustes del TellMAP instalado.
- **27 279 lugares antiguos de [Pleiades](https://pleiades.stoa.org)** (0.4), cada uno mientras está atestiguado y
  con su ficha. Se leen recién al acercarse al mapa o al buscar, y se dibujan como un MultiMesh filtrado por año en
  un shader, en una sola llamada de dibujo.
- **Pleiades unido a la enciclopedia** por el identificador de Pleiades en Wikidata (P1584), si el punto queda a
  menos de 25 km. La unión va en `data/pleiades/enciclopedia.json` y no en los paquetes, que se editan a mano o con el
  editor.
- **Copias archivadas de los enlaces de lectura**: cada enlace tiene al lado un botón «Copia» que lleva a la Wayback
  Machine. Las copias van en `data/enciclopedia/archivo.json` y no en cada `leer`, para que `enlaces.py` no reescriba
  los paquetes.
- **Los lugares modernos tienen fecha**: bibliotecas, universidades, laboratorios, instituciones y sitios históricos
  llevan `fundacion` (el validador y el editor lo exigen), porque sin ella aparecían en todas las épocas.
- **Los pedidos a Wikipedia van en cola**: cuatro a la vez, primero el de la ficha que se mira y sin los de fichas ya
  cerradas, porque muchos pedidos juntos agotaban la cola de DNS de Godot.
- **La rueda, la línea de tiempo y las pantallas táctiles**: la rueda sobre una ventana ya no mueve el mapa; la línea
  de tiempo se recorre arrastrando sin cambiar la escala; con el dedo se mueve, se acerca y se tocan lugares, con más
  margen que el mouse. La prueba automática manda los eventos táctiles como los manda Godot.
- **Un `.dmg` para macOS** en cada versión (uno para Intel y otro para Apple Silicon), además del zip.
- **La lista de un grupo de marcadores**: el clic en un grupo abre en el panel la lista de sus hechos, personas y
  fuentes, cada uno con su ficha, y un botón para acercar el mapa hasta separarlos; volver desde una ficha regresa a
  la lista.

### 0.3.5 (11 de noviembre de 2026)

- **En español y en inglés.** La app elige según el idioma del equipo y se cambia en Ajustes. La enciclopedia se
  traduce en una capa aparte por paquete, con el hash del texto español, para que los paquetes sigan siendo uno solo
  y una traducción vieja se detecte sola. La página del proyecto, los documentos y las plantillas de GitHub también
  van en los dos idiomas, y la integración continua falla si falta un texto o un documento par.
- **Costas nítidas de cerca**: la distancia a la costa sale de los polígonos de Natural Earth y no de la máscara de
  píxeles, que de cerca daba escalones. La tierra más angosta que 1,5 px se engruesa hasta ese ancho, para que istmos
  e islas chicas no desaparezcan; el agua angosta no se ensancha.
- **El editor cubre la región entera**: religiones, culturas, idiomas y población, con la misma validación que
  `validar.py`. Las cifras de Our World in Data no se muestran ni se tocan: las escribe `poblacion.py`.
- **Aviso cuando lo editado tapa una versión nueva de un paquete**: la copia editada guarda su base, y si llega otra
  versión del paquete se ofrece pasarle lo nuevo (una mezcla de tres vías por elemento) o descartar los cambios, para
  que una copia vieja no tape en silencio lo que trae una actualización.
- Arreglado: las versiones exportadas salían con la tipografía genérica de Godot.

### 0.3.4 (10 de noviembre de 2026)

- **macOS dibuja con Compatibility (OpenGL).** En una Mac con Intel, Forward+ sobre MoltenVK no dibujaba el mapa, y
  la app es 2D y no usa nada propio de Forward+. Sigue siendo un solo `.app` universal: el problema depende de la GPU,
  no de la CPU.
- **Motor de dibujo en Ajustes** (Automático, Compatible u Avanzado), guardado en `user://motor.cfg` para no tocar el
  paquete firmado de macOS. Si nadie confirma en 20 s que se ve bien, vuelve solo al anterior.
- **`verificar-macos` comprueba que dibuja**: abre la app en una Mac de GitHub y, si la captura sale casi lisa, saca
  el zip de la versión.
- **«País actual» en la pestaña «Datos»**: desde 1800, las series de Our World in Data del país de hoy que contiene el
  punto (población, esperanza de vida, PIB per cápita, escolaridad…). Se leen al abrir la pestaña, no al arrancar.
- **[Plan de almacenamiento y descargas](docs/es/almacenamiento.md)**: versiones de GitHub como lugar principal,
  Internet Archive y Zenodo como espejos, y nada que se baje mientras se mueve la línea de tiempo.

### 0.3.3 (10 de noviembre de 2026)

- **La app pregunta antes de actualizarse** («Actualizar» o «Ahora no»), para que nada se baje sin permiso.
  «Buscar ahora», en Ajustes, instala sin preguntar, porque ya es un pedido.
- Los dos workflows que publican el manifiesto comparten un grupo de `concurrency`, para que uno no pise al otro.

### 0.3.2 (10 de noviembre de 2026)

- **Versión para macOS**: un `TellMAP.app` universal, con firma ad hoc y sin notarizar, exportado desde Linux y
  comprobado en una Mac de GitHub antes de quedar en la versión. En macOS se actualizan solos los datos, no la app,
  porque cambiar el ejecutable invalida la firma.
- **Nada «desde siempre»**: las religiones, culturas e idiomas de una región exigen `desde`, con la fecha desde la que
  hay registro, porque un `null` pintaba el mapa desde 3400 a. C.
- Arreglados el globo del mapa que quedaba encima del panel y el panel que a veces quedaba más largo que la ventana;
  la prueba automática comprueba los dos.

### 0.3.1 (10 de noviembre de 2026)

- **[Actualizaciones automáticas](docs/es/actualizaciones.md)**: una versión nueva de la app se baja, se verifica con
  sha256 y reemplaza al ejecutable. Si solo cambiaron los datos, se baja nada más lo que cambió, sin reinstalar.
- **Los datos se publican solos**: cada push a `main` que toca `data/` publica una versión de datos si la prueba
  completa pasa con el código de la última app publicada; si no pasa, esos datos esperan a la próxima versión.
- **Informe de cobertura** que se genera a partir de los datos y que `validar.py` avisa cuando quedó viejo.
- **El validador rechaza polígonos con vértices repetidos o lados que se cruzan**, que con la regla par-impar dejan
  afuera pedazos de la región.

### 0.3.0 (7 de noviembre de 2026)

Trae lo planeado para la 0.2, que no tuvo versión propia, y la enciclopedia progresiva.

- **Editor de la enciclopedia dentro de la app**, con formularios, coordenadas con un clic en el mapa y validación
  al guardar. Escribe el mismo JSON (un paquete leído y vuelto a escribir sale idéntico), para que el diff muestre
  solo lo cambiado; en la versión exportada guarda copias en la carpeta del usuario.
- **Cola de consultas sin ficha**, que queda en la computadora, y **borradores desde Wikipedia y Wikidata** para lo
  más consultado (`borradores.py`).
- **Fichas extendidas con citas obligatorias**: el validador rechaza las secciones sin cita y las citas a fuentes que
  no están en las referencias, y ninguna pasa sin revisión humana.
- **Datos dudosos revisados**: la población de Egipto según Butzer, los censos Han y los enlaces equivocados de
  Cliopatria, que se corrigen en `data/mapa/correcciones.json` con su porqué. Los 33 estados que Cliopatria trae dos
  veces se unifican al cargar.
- **Todo lo que se ve se puede tocar**: fichas de religión, cultura, idioma y entidad política, leyenda, pestaña
  Datos y línea de tiempo.
- **Regiones con el contorno real de cada época**: en los modos de capa, dentro del polígono se pinta pleno lo que
  ese año pertenece a una entidad de Cliopatria y rayado el resto. Cliopatria y no Natural Earth, porque las fronteras
  modernas no dicen nada de la época.
- **Fronteras nítidas de cerca**, **marcadores agrupados**, **atajos de teclado**, **todo usable sin mouse** y un
  tema de **alto contraste**.
- **Recorrido de toda la interfaz**: la prueba automática hace clic de verdad en cada control y falla si alguno da
  error o no hace nada.
- **Ejecutables de un solo archivo** para Linux y Windows, con los datos adentro, que `version.yml` exporta y publica.

### 0.1.0 (6 de noviembre de 2026)

- Mapa 2D con proyección de Miller, relieve, ríos y costas, y fronteras de 3400 a. C. a 2024 desde Cliopatria: 58 076
  unidades y un millón de cambios de dueño, en unos 3 ms por año.
- Nombres curvos que siguen la forma del territorio, línea de tiempo con eras, hechos y fuentes, y panel lateral con
  cinco pestañas.
- Resúmenes de Wikipedia en vivo y enciclopedia inicial: el piloto del antiguo Egipto y una muestra de once regiones.
- Tres temas visuales y cuatro niveles de calidad gráfica.
- Prueba automática, capturas sin monitor, registros de cada corrida y [el puente](tools/godot/README.md) para
  manejar la app y el editor desde la terminal.
- Página del proyecto en GitHub Pages e integración continua en cada push.
