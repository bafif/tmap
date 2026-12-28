class_name Bienvenida
extends Control
## Primera pantalla. La primera vez empieza por la calidad gráfica, que se elige leyendo el equipo o a mano; después,
## qué es TellMAP, cómo se usa y cuatro momentos por donde empezar. Con F1 se abre directo en lo segundo, como ayuda.
## Arriba, el idioma, por si el que se eligió solo no es el que se lee. Los textos de las constantes se traducen con tr() al mostrarlos.

const TEXTO := """TellMAP es una biblioteca ordenada en el espacio y el tiempo. Elegí un lugar, mové la línea de tiempo y mirá cómo cambian las fronteras y cómo aparecen los textos que se escribieron ahí, y los que otros escribieron después sobre ese lugar.

[b]Cómo se usa[/b]
• [b]Rueda[/b] del mouse para acercar; [b]arrastrar[/b] para moverse; WASD o flechas también mueven.
• [b]Click[/b] en un lugar abre su ficha a la derecha: historia, fuentes, gente, datos.
• Un [b]círculo con número[/b] junta las marcas que se pisan: un click muestra la lista de lo que junta.
• En la [b]línea de tiempo[/b] de abajo, un click elige el año y arrastrar la recorre (arrastrando la línea del año, se lo mueve); la rueda acerca un período y Mayús + rueda la corre. Barra espaciadora: reproducir.
• Con [b]pantalla táctil[/b]: un dedo mueve el mapa y toca lugares y marcas, dos dedos acercan o alejan, un doble toque acerca y las ventanas se corren con el dedo. Si los botones quedan chicos, se agrandan en Ajustes → Tamaño.
• Los [color=#c9a04a]libros dorados[/color] son fuentes primarias; los [color=#7b9cc2]azules[/color], estudios posteriores.

[b]Estado[/b]: en desarrollo. Las fronteras cubren el mundo entero de 3400 a. C. a 2024; la enciclopedia ya abarca varias regiones y épocas, y se sigue completando."""

## Atajos de teclado (los maneja Interfaz._unhandled_key_input; esta es la lista que se muestra).
const ATAJOS := [
	["Tab y Mayús+Tab", "recorrer los botones (Enter o espacio los aprieta)"],
	["1 a 5", "modos: político, terreno, religión, cultura, idioma"],
	["Barra espaciadora", "reproducir o pausar"],
	["Re Pág / Av Pág (o . y ,)", "10 años adelante o atrás; con Mayús, 1 año"],
	["G", "ir a un año (escribirlo y Enter)"],
	["/ o Ctrl+F", "buscar"],
	["WASD o flechas", "mover el mapa"],
	["+ y -", "acercar y alejar"],
	["[ y ]", "pestaña anterior y siguiente del panel"],
	["Retroceso", "volver de una ficha al lugar"],
	["Esc", "cerrar el panel o los ajustes"],
	["F1 o ?", "esta ayuda"],
]

## Por dónde empezar: cuatro momentos de regiones distintas y con mucho para leer. [título, qué pasa, año, longitud y
## latitud del lugar que se elige, acercamiento].
const PUERTAS := [
	["Egipto, 1350 a. C.", "Akenatón cambia los dioses del imperio", -1350, 32.65, 25.7, 1.6],
	["Roma, 44 a. C.", "César, dictador; en marzo lo matan", -44, 12.6, 41.95, 1.6],
	["Tenochtitlan, 1519", "Cortés llega a la capital de los mexicas", 1519, -99.1, 19.6, 2.0],
	["Buenos Aires, 1810", "Mayo: la Primera Junta reemplaza al virrey", 1810, -58.5, -34.65, 1.8],
]

signal cerrada

var _caja: VBoxContainer


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_STOP
	var fondo := ColorRect.new()
	fondo.color = Color(0, 0, 0, 0.5)
	fondo.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(fondo)
	var centro := CenterContainer.new()
	centro.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(centro)
	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(680, 0)
	centro.add_child(panel)
	_caja = VBoxContainer.new()
	_caja.add_theme_constant_override("separation", 12)
	panel.add_child(_caja)
	panel.add_child(Marco.new())
	if Estado.ajustes["bienvenida_vista"] or Estado.ajustes["calidad_elegida"]:
		_mostrar_entrada()
	else:
		_mostrar_equipo()


func _unhandled_key_input(ev: InputEvent) -> void:
	if ev.is_action_pressed("ui_cancel"):
		get_viewport().set_input_as_handled()
		_cerrar()


func _vaciar() -> void:
	for c in _caja.get_children():
		_caja.remove_child(c)
		c.queue_free()


func _texto(texto: String, variacion := "", centrado := false) -> Label:
	var l := Label.new()
	l.text = texto
	l.theme_type_variation = variacion
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	if centrado:
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_caja.add_child(l)
	return l


func _boton(texto: String, al_apretar: Callable, donde: Control) -> Button:
	var b := Button.new()
	b.text = texto
	b.pressed.connect(al_apretar)
	donde.add_child(b)
	return b


func _fila() -> HBoxContainer:
	var f := HBoxContainer.new()
	f.alignment = BoxContainer.ALIGNMENT_CENTER
	f.add_theme_constant_override("separation", 14)
	_caja.add_child(f)
	return f


func _encabezado() -> void:
	_vaciar()
	_texto(tr("Bienvenido a TellMAP"), "TituloGrande", true)
	_texto(tr("Atlas de la historia y sus fuentes en un mapa interactivo del espacio y el tiempo"), "Suave", true)
	var idiomas := _fila()
	idiomas.add_theme_constant_override("separation", 6)
	for codigo: String in Idioma.NOMBRES:
		var b := _boton(Idioma.NOMBRES[codigo], func(): Idioma.cambiar(codigo), idiomas)
		b.theme_type_variation = "BotonPlano"
		b.toggle_mode = true
		b.button_pressed = codigo == Idioma.actual
		b.disabled = codigo == Idioma.actual
	_caja.add_child(HSeparator.new())


# ---------------------------------------------------------------------------------------------------------------
# La calidad gráfica, la primera vez


func _mostrar_equipo() -> void:
	_encabezado()
	_texto(tr("Para que el mapa se mueva bien, TellMAP puede leer qué computadora tenés y elegir la calidad gráfica. Lo que lee no sale de acá."))
	var fila := _fila()
	_boton(tr("Leer mi computadora y ajustar"), func(): _mostrar_calidad(Equipo.leer()), fila)
	_boton(tr("Elegir yo"), func(): _mostrar_calidad({}), fila)


## Con el equipo leído, lo muestra y aplica la calidad que le va; vacío, solo deja elegir.
func _mostrar_calidad(equipo: Dictionary) -> void:
	_encabezado()
	if not equipo.is_empty():
		Estado.fijar_ajuste("calidad", Equipo.recomendar(equipo))
		var lineas: Array = [tr("Placa de video: %s") % equipo["placa"],
			tr("Procesador: %s (%d núcleos)") % [equipo["procesador"], equipo["nucleos"]]]
		if equipo["memoria_gb"] > 0.0:
			lineas.append(tr("Memoria: %d GB") % roundi(equipo["memoria_gb"]))
		lineas.append(tr("Pantalla: %d × %d") % [equipo["pantalla"].x, equipo["pantalla"].y])
		_texto("\n".join(lineas))
		_texto(tr("Para este equipo va la calidad «%s», y ya quedó puesta. Si querés otra, elegila acá o después en Ajustes.") %
			tr(DialogoAjustes.NOMBRES_CALIDAD[Estado.ajustes["calidad"]]))
	else:
		_texto(tr("¿Con qué calidad gráfica empezamos? Se cambia cuando quieras en Ajustes."))
	var descripcion := Label.new()
	var fila := _fila()
	var grupo := ButtonGroup.new()
	for id: String in Equipo.ORDEN:
		var b := _boton(tr(DialogoAjustes.NOMBRES_CALIDAD[id]), func():
			Estado.fijar_ajuste("calidad", id)
			descripcion.text = tr(DialogoAjustes.DESCRIPCION_CALIDAD[id]), fila)
		b.toggle_mode = true
		b.button_group = grupo
		b.button_pressed = Estado.ajustes["calidad"] == id
		b.custom_minimum_size = Vector2(110, 0)
	descripcion.text = tr(DialogoAjustes.DESCRIPCION_CALIDAD[Estado.ajustes["calidad"]])
	descripcion.theme_type_variation = "Suave"
	descripcion.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	descripcion.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_caja.add_child(descripcion)
	_boton(tr("Seguir"), func():
		Estado.fijar_ajuste("calidad_elegida", true)
		_mostrar_entrada(), _fila())


# ---------------------------------------------------------------------------------------------------------------
# Qué es, cómo se usa y por dónde empezar


func _mostrar_entrada() -> void:
	_encabezado()
	_texto(tr("¿Por dónde empezamos?"), "", true)
	var puertas := GridContainer.new()
	puertas.columns = 2
	puertas.add_theme_constant_override("h_separation", 12)
	puertas.add_theme_constant_override("v_separation", 12)
	_caja.add_child(puertas)
	for p in PUERTAS:
		var b := _boton("%s\n%s" % [tr(p[0]), tr(p[1])], func(): _entrar(p), puertas)
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		b.custom_minimum_size = Vector2(0, 64)
	_boton(tr("Explorar libremente"), _cerrar, _fila())
	# El texto va en un scroll: con los atajos no entra entero en una ventana baja y los botones quedarían afuera.
	var scroll := ScrollContainer.new()
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	scroll.custom_minimum_size = Vector2(0, clampf(get_viewport_rect().size.y - 510.0, 120.0, 420.0))
	_caja.add_child(scroll)
	var textos := VBoxContainer.new()
	textos.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	textos.add_theme_constant_override("separation", 12)
	scroll.add_child(textos)
	var atajos: Array = [tr("[b]Teclado[/b] (todo se puede usar sin mouse; en Ajustes también hay un tema de alto contraste y la escala de la interfaz)")]
	for a in ATAJOS:
		atajos.append("• [b]%s[/b]: %s" % [tr(a[0]), tr(a[1])])
	for texto: String in [tr(TEXTO), "\n".join(atajos)]:
		var r := RichTextLabel.new()
		r.bbcode_enabled = true
		r.fit_content = true
		r.scroll_active = false
		r.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		r.text = texto
		textos.add_child(r)


func _entrar(puerta: Array) -> void:
	_cerrar()
	Estado.fijar_modo("politico")
	Estado.fijar_anio(puerta[2])
	var p := Proyeccion.a_px(puerta[3], puerta[4])
	Estado.enfocar(p, puerta[5])
	var u := DatosMapa.unidad_en(p)
	if u > 0:
		Estado.seleccionar_lugar(u, p)


func _cerrar() -> void:
	Estado.fijar_ajuste("bienvenida_vista", true)
	cerrada.emit()
	queue_free()
