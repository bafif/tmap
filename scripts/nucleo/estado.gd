extends Node
## Estado global de la aplicación: el año, el modo de mapa, lo seleccionado y los ajustes.
## Todo lo demás escucha sus señales en vez de hablarse entre sí.

signal anio_cambiado(anio: int)
signal modo_cambiado(modo: String)
## Se seleccionó un lugar del mapa (unidad > 0) o se limpió la selección (unidad = 0).
signal lugar_seleccionado(unidad: int, px: Vector2)
## Se pidió abrir la ficha de un elemento de la enciclopedia: tipo = fuente, persona, hecho, lugar, region, entidad.
signal ficha_pedida(tipo: String, id: Variant)
## Se pidió mover la cámara a un punto del mapa (en píxeles) con un zoom dado (0 = mantener).
signal enfoque_pedido(px: Vector2, zoom: float)
## Cambió lo que el mapa resalta: una familia de religión, cultura o idioma («capa:id»), una entidad política
## («entidad:índice») o nada ("").
signal resaltado_cambiado(clave: String)
## Se pidió abrir el editor de la enciclopedia en un elemento (tipo y id vacíos: en la lista de fuentes).
signal editor_pedido(tipo: String, id: String)
signal ajustes_cambiados
## Cambió el idioma de la app (Idioma.cambiar): la interfaz se vuelve a armar y la enciclopedia ya se releyó.
signal idioma_cambiado
signal carga_progreso(texto: String, fraccion: float)
signal carga_terminada

const ANIO_MIN := -3400
const ANIO_MAX := 2024
const RUTA_AJUSTES := "user://ajustes.cfg"

## Modos de mapa: id → [nombre visible, descripción] (en español: se traducen con tr() al mostrarlos).
const MODOS := {
	"politico": ["Político", "Entidades políticas y sus fronteras (Cliopatria)"],
	"terreno": ["Terreno", "Relieve, ríos y costas, sin colores políticos"],
	"religion": ["Religión", "Religión mayoritaria (solo regiones con datos)"],
	"cultura": ["Cultura", "Cultura mayoritaria (solo regiones con datos)"],
	"idioma": ["Idioma", "Idioma mayoritario (solo regiones con datos)"],
}

## Preajustes de calidad gráfica.
const CALIDADES := {
	"baja": {"resolucion": 0.5, "relieve": false, "muestras_borde": 4, "brillo_borde": false, "papel": false, "agua_animada": false, "olas": false, "nombres_curvos": false},
	"media": {"resolucion": 1.0, "relieve": true, "muestras_borde": 8, "brillo_borde": false, "papel": true, "agua_animada": false, "olas": true, "nombres_curvos": true},
	"alta": {"resolucion": 1.0, "relieve": true, "muestras_borde": 8, "brillo_borde": true, "papel": true, "agua_animada": false, "olas": true, "nombres_curvos": true},
	"ultra": {"resolucion": 1.0, "relieve": true, "muestras_borde": 12, "brillo_borde": true, "papel": true, "agua_animada": true, "olas": true, "nombres_curvos": true},
}

var anio: int = -1350
var modo: String = "politico"
var unidad_seleccionada: int = 0
var cargado := false
## Lo resaltado por la ficha abierta y por el mouse sobre la leyenda (lo de la leyenda manda mientras dura).
var _resaltado_ficha := ""
var _resaltado_leyenda := ""
## Mientras corre el recorrido de la interfaz (scripts/nucleo/recorrido.gd), los enlaces no abren el navegador:
## solo se anotan en ultima_url.
var sin_navegador := false
## Sin animaciones de panel ni de cámara (el recorrido las apaga para ir rápido).
var sin_animaciones := false
var ultima_url := ""
## Mientras corre el recorrido, el editor de la enciclopedia no escribe ni borra archivos (ver Edicion).
var sin_escribir := false
## Si es válido, el próximo clic en el mapa no selecciona: le pasa las coordenadas (Vector2 lon, lat) a este Callable.
## Lo usa el editor para poner coordenadas con un clic.
var captura_punto := Callable()

var ajustes := {
	"vista": "2d",
	"calidad": "alta",
	"tema": "marmol",
	"escala_ui": 1.0,
	## "es" o "en"; vacío hasta que se elige uno: mientras tanto, el del equipo (ver Idioma).
	"idioma": "",
	## Qué Wikipedia se consulta primero: "es" o "en"; vacío, la del idioma de la app.
	"idioma_wiki": "",
	"mostrar_fuentes": true,
	"mostrar_personas": true,
	"mostrar_hechos": true,
	"mostrar_ciudades": true,
	"mostrar_pleiades": true,
	"mostrar_nombres": true,
	"bienvenida_vista": false,
	## Si ya se eligió la calidad en la bienvenida, leyendo el equipo o a mano.
	"calidad_elegida": false,
	## Ofrecer una calidad más baja cuando el mapa se mueve lento (ver AvisoFluidez).
	"avisar_lento": true,
	## Buscar y bajar actualizaciones al abrir y cada hora (solo la versión exportada: ver Actualizador).
	"actualizar_solo": true,
	## Después de elegir otro motor de dibujo, el que andaba antes, hasta que se confirme el nuevo (ver MotorGrafico).
	"graficos_a_confirmar": "",
}


func _ready() -> void:
	cargar_ajustes()
	Idioma.aplicar()


func fijar_anio(nuevo: int) -> void:
	nuevo = clampi(nuevo, ANIO_MIN, ANIO_MAX)
	nuevo = Fechas.normalizar(nuevo, anio)
	if nuevo == anio:
		return
	anio = nuevo
	anio_cambiado.emit(anio)


func fijar_modo(nuevo: String) -> void:
	if nuevo == modo or not MODOS.has(nuevo):
		return
	modo = nuevo
	modo_cambiado.emit(modo)


func seleccionar_lugar(unidad: int, px: Vector2) -> void:
	unidad_seleccionada = unidad
	lugar_seleccionado.emit(unidad, px)


func pedir_ficha(tipo: String, id: Variant) -> void:
	ficha_pedida.emit(tipo, id)


## origen: "ficha" (mientras la ficha está abierta) o "leyenda" (mientras el mouse está encima).
func resaltar(clave: String, origen := "ficha") -> void:
	var antes := resaltado()
	if origen == "leyenda":
		_resaltado_leyenda = clave
	else:
		_resaltado_ficha = clave
	if resaltado() != antes:
		resaltado_cambiado.emit(resaltado())


func resaltado() -> String:
	return _resaltado_leyenda if _resaltado_leyenda != "" else _resaltado_ficha


## Abre un enlace en el navegador (todos los enlaces de la app pasan por acá).
func abrir_url(url: String) -> void:
	ultima_url = url
	if not sin_navegador:
		OS.shell_open(url)


func enfocar(px: Vector2, zoom: float = 0.0) -> void:
	enfoque_pedido.emit(px, zoom)


## Qué Wikipedia se consulta primero: la elegida en Ajustes o, si no se eligió, la del idioma de la app.
func idioma_wiki() -> String:
	var w := str(ajustes.get("idioma_wiki", ""))
	return w if w in ["es", "en"] else Idioma.actual


func calidad() -> Dictionary:
	return CALIDADES.get(ajustes["calidad"], CALIDADES["alta"])


func fijar_ajuste(clave: String, valor: Variant) -> void:
	ajustes[clave] = valor
	guardar_ajustes()
	ajustes_cambiados.emit()


func cargar_ajustes() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(RUTA_AJUSTES) != OK:
		return
	for clave in ajustes.keys():
		ajustes[clave] = cfg.get_value("ajustes", clave, ajustes[clave])
	anio = int(cfg.get_value("sesion", "anio", anio))


func guardar_ajustes() -> void:
	var cfg := ConfigFile.new()
	for clave in ajustes.keys():
		cfg.set_value("ajustes", clave, ajustes[clave])
	cfg.set_value("sesion", "anio", anio)
	cfg.save(RUTA_AJUSTES)
