class_name Equipo
extends RefCounted
## Qué computadora es, para proponer una calidad gráfica la primera vez (ver Bienvenida), y si el mapa va lento con la
## elegida (ver AvisoFluidez). Se lee solo cuando la persona lo pide y no sale de la app ni se guarda.

## Menos cuadros por segundo que estos, mientras el mapa se mueve, cuentan como lento.
const CUADROS_LENTO := 24.0
## Cuánto movimiento se junta antes de decidirlo: un tirón suelto (abrir una ficha, cargar una foto) no alcanza.
const SEGUNDOS_DE_MUESTRA := 4.0
const ORDEN := ["baja", "media", "alta", "ultra"]


static func leer() -> Dictionary:
	var memoria: Dictionary = OS.get_memory_info()
	return {
		"placa": RenderingServer.get_video_adapter_name(),
		"tipo": RenderingServer.get_video_adapter_type(),
		"procesador": OS.get_processor_name(),
		"nucleos": OS.get_processor_count(),
		"memoria_gb": maxf(float(memoria.get("physical", -1)), 0.0) / 1073741824.0,
		"pantalla": DisplayServer.screen_get_size(),
	}


## La calidad para ese equipo. «Ultra» no se propone nunca: anima el agua y no deja descansar a la placa.
static func recomendar(e: Dictionary) -> String:
	var poca_memoria: bool = e["memoria_gb"] > 0.0 and e["memoria_gb"] < 5.5
	match int(e["tipo"]):
		RenderingDevice.DEVICE_TYPE_CPU:
			return "baja"
		RenderingDevice.DEVICE_TYPE_DISCRETE_GPU:
			return "media" if poca_memoria else "alta"
	if str(e["placa"]).begins_with("Apple M"):
		return "alta"
	return "baja" if poca_memoria else "media"


static func menor(calidad: String) -> String:
	return ORDEN[maxi(ORDEN.find(calidad) - 1, 0)]


## Junta los cuadros que se dibujan mientras el mapa se mueve; quieta, la app no redibuja y no hay nada que medir.
class Fluidez:
	var _tiempo := 0.0
	var _cuadros := 0

	## Devuelve true una vez, cuando la muestra está completa y dio lento; después empieza otra.
	func anotar(delta: float) -> bool:
		if delta > 0.5:
			return false
		_tiempo += delta
		_cuadros += 1
		if _tiempo < SEGUNDOS_DE_MUESTRA:
			return false
		var lento := _cuadros / _tiempo < CUADROS_LENTO
		_tiempo = 0.0
		_cuadros = 0
		return lento
