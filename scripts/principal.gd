extends Node
## Punto de entrada: muestra la pantalla de carga, carga datos y arma el mapa y la interfaz.
##
## Para sacar capturas sin intervención (README, pruebas visuales):
##   godot --path . -- --captura=ruta.png [--anio=-1350] [--lon=31 --lat=27.5 --zoom=1.6] [--seleccionar]
##   [--sel_lon=32.6 --sel_lat=25.7] [--pestana=2] [--ficha=fuente:id] [--ajustes] [--bienvenida] [--aviso_graficos] [--tema=marmol] [--modo=religion]
##   [--editar=region:polonia --desplazar=1200] (abre el elemento en el editor de la enciclopedia y baja el formulario;
##   con --ficha, --desplazar baja el panel)
##   (más cómodo con tools/captura.sh, que además funciona sin monitor)
##   Con --comprobar_dibujo sale con 1 si la captura quedó casi lisa: el motor arrancó pero no dibujó (ver MotorGrafico).
##
## Para comprobar que un ejecutable exportado trae todos sus datos: TellMAP --headless -- --verificar
## (carga el mapa y la enciclopedia, lo informa y sale con 0, o con 1 si falta algo).
##
## La prueba automática completa: godot --headless --path . -- --prueba (o tools/godot/tmap.py prueba). Con
## --parte=fichas, --parte=editor o --parte=interfaz corre solo ese tramo; los tres juntos son la prueba completa. Solo
## la rueda, la línea de tiempo y la pantalla táctil, en un minuto: godot --headless --path . -- --prueba_entrada.
##
## --idioma=es o --idioma=en fija el idioma sin guardarlo (ver Idioma). Para la prueba de las traducciones de la
## enciclopedia (tools/traduccion/probar.py): --traducciones=<carpeta> lee la capa de traducción de otra carpeta y
## --volcar=<archivo.json> guarda la enciclopedia como quedó cargada y sale.

const PARTES_PRUEBA := ["fichas", "editor", "interfaz"]

var vista: VistaMapa
var interfaz: Interfaz
var _carga: CanvasLayer
var _carga_texto: Label
var _carga_barra: ProgressBar


func _ready() -> void:
	MotorGrafico.al_abrir()
	# En el registro (godot.log), para que un «se ve mal» ya traiga con qué se dibuja.
	print("TellMAP %s · gráficos: %s" % [ProjectSettings.get_setting("application/config/version", ""), MotorGrafico.en_uso()])
	TemaUI.cargar_fuentes()
	_mostrar_carga()
	Estado.carga_progreso.connect(_al_progreso)
	var args := _argumentos()
	if args.has("anio"):
		Estado.anio = int(args["anio"])
	if args.has("tema"):
		Estado.ajustes["tema"] = args["tema"]
	if args.has("calidad"):
		Estado.ajustes["calidad"] = args["calidad"]
	if args.has("modo"):
		Estado.modo = args["modo"]
	await get_tree().process_frame
	var ok := await DatosMapa.cargar()
	if not ok:
		_carga_texto.text = tr("No se pudo cargar el mapa: %s") % DatosMapa.error
		push_error(DatosMapa.error)
		if args.has("verificar"):
			get_tree().quit(1)
		return
	_al_progreso(tr("Abriendo la biblioteca…"), 0.95)
	await get_tree().process_frame
	if args.has("traducciones"):
		Enciclopedia.dir_traducciones = str(args["traducciones"]).trim_suffix("/") + "/"
	Enciclopedia.cargar()
	if args.has("volcar"):
		_volcar_enciclopedia(str(args["volcar"]))
		return
	vista = VistaMapa.new()
	add_child(vista)
	interfaz = Interfaz.new(vista)
	add_child(interfaz)
	Estado.cargado = true
	Estado.carga_terminada.emit()
	var t := create_tween()
	t.tween_property(_carga.get_child(0), "modulate:a", 0.0, 0.5)
	t.finished.connect(_carga.queue_free)
	if args.has("verificar"):
		# Las traducciones de la interfaz van dentro del ejecutable, como los datos.
		var idiomas := ["es"] + Array(TranslationServer.get_loaded_locales())
		var bien := DatosMapa.n_unidades > 0 and DatosMapa.entidades.size() > 0 and not Enciclopedia.regiones.is_empty() \
			and not Enciclopedia.familias.is_empty() and idiomas.has("en")
		print("TellMAP %s: %d unidades, %d entidades, %d regiones, %d fuentes, %d familias; idiomas %s, en uso %s; datos %s" % [
			"bien" if bien else "FALTAN DATOS", DatosMapa.n_unidades, DatosMapa.entidades.size(),
			Enciclopedia.regiones.size(), Enciclopedia.fuentes.size(), Enciclopedia.familias.size(),
			", ".join(idiomas), Idioma.actual,
			"%d (%s)" % [Datos.version, "actualizados: " + ", ".join(Datos.grupos.keys()) if not Datos.grupos.is_empty()
				else "los de adentro"]])
		get_tree().quit(0 if bien else 1)
	elif args.has("prueba"):
		_prueba_automatica(str(args.get("parte", "")))
	elif args.has("prueba_entrada"):
		# Solo la parte de la rueda, la línea de tiempo y la pantalla táctil (la prueba completa tarda minutos).
		get_window().mode = Window.MODE_WINDOWED
		get_window().size = Vector2i(1600, 900)
		await get_tree().process_frame
		await get_tree().process_frame
		await _prueba_entrada()
		print("[prueba] entrada TERMINADA")
		get_tree().quit()
	elif args.has("captura"):
		_captura_automatica(args)
	elif not args.has("puente"):
		if not Estado.ajustes.get("bienvenida_vista", false):
			interfaz.mostrar_bienvenida()
		if MotorGrafico.a_confirmar() != "":
			interfaz.confirmar_graficos()


## Guarda en un JSON la enciclopedia tal como quedó cargada (con la capa de traducción aplicada) y sale.
func _volcar_enciclopedia(ruta: String) -> void:
	var out := {"idioma": Idioma.actual, "traducidos": Enciclopedia.traducidos, "familias": Enciclopedia.familias.values()}
	for sec in Enciclopedia.SECCIONES:
		out[sec] = (Enciclopedia.get(sec) as Dictionary).values()
	var f := FileAccess.open(ruta, FileAccess.WRITE)
	f.store_string(Edicion.a_json(out))
	f.close()
	print("Enciclopedia volcada en %s (%s, %d textos traducidos)" % [ruta, Idioma.actual, Enciclopedia.traducidos])
	get_tree().quit(0)


func _mostrar_carga() -> void:
	_carga = CanvasLayer.new()
	_carga.layer = 100
	add_child(_carga)
	var raiz := ColorRect.new()
	raiz.color = Color(0.074, 0.082, 0.094)
	raiz.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	raiz.theme = TemaUI.crear(Estado.ajustes.get("tema", "marmol"))
	_carga.add_child(raiz)
	var centro := CenterContainer.new()
	centro.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	raiz.add_child(centro)
	var caja := VBoxContainer.new()
	caja.add_theme_constant_override("separation", 10)
	caja.custom_minimum_size = Vector2(420, 0)
	centro.add_child(caja)
	var t := Label.new()
	t.text = "TELLMAP"
	t.theme_type_variation = "TituloGrande"
	t.add_theme_font_size_override("font_size", 54)
	t.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	caja.add_child(t)
	var s := Label.new()
	s.text = tr("atlas de la historia y sus fuentes")
	s.theme_type_variation = "Suave"
	s.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	caja.add_child(s)
	_carga_barra = ProgressBar.new()
	_carga_barra.custom_minimum_size = Vector2(0, 6)
	_carga_barra.max_value = 1.0
	_carga_barra.show_percentage = false
	caja.add_child(_carga_barra)
	_carga_texto = Label.new()
	_carga_texto.theme_type_variation = "Suave"
	_carga_texto.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	caja.add_child(_carga_texto)


func _al_progreso(texto: String, fraccion: float) -> void:
	if is_instance_valid(_carga_texto):
		_carga_texto.text = texto
		_carga_barra.value = fraccion


func _argumentos() -> Dictionary:
	var out := {}
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--"):
			var partes := a.substr(2).split("=", true, 1)
			out[partes[0]] = partes[1] if partes.size() > 1 else "1"
	return out


## Modo sin intervención: lleva el mapa a un punto, espera a que todo se dibuje y guarda una captura.
func _captura_automatica(args: Dictionary) -> void:
	var p := Proyeccion.a_px(float(args.get("lon", 30.0)), float(args.get("lat", 35.0)))
	vista.volar_a(p, float(args.get("zoom", 0.8)))
	await get_tree().create_timer(1.4).timeout
	if args.has("seleccionar"):
		var ps := p
		if args.has("sel_lon"):
			ps = Proyeccion.a_px(float(args["sel_lon"]), float(args["sel_lat"]))
		var u := DatosMapa.unidad_en(ps)
		if u > 0:
			Estado.seleccionar_lugar(u, ps)
	if args.has("pestana"):
		interfaz.panel._ir_a_pestana(int(args["pestana"]))
	if args.has("ficha"):
		var partes: PackedStringArray = str(args["ficha"]).split(":")
		Estado.pedir_ficha(partes[0], partes[1])
		if args.has("desplazar") and not args.has("editar"):
			# --desplazar=600 baja también el panel de la ficha, para ver lo que queda abajo.
			await get_tree().process_frame
			await get_tree().process_frame
			interfaz.panel._scroll.scroll_vertical = int(args["desplazar"])
	if args.has("ajustes"):
		interfaz.ajustes.abrir()
	if args.has("editar"):
		# --editar=region:polonia abre ese elemento en el editor; --desplazar=1200 baja el formulario esos píxeles.
		var partes_e: PackedStringArray = str(args["editar"]).split(":")
		interfaz.editor.abrir(partes_e[0], partes_e[1] if partes_e.size() > 1 else "")
		if args.has("desplazar"):
			await get_tree().process_frame
			await get_tree().process_frame
			interfaz.editor._desliza.scroll_vertical = int(args["desplazar"])
	if args.has("bienvenida"):
		# --bienvenida=equipo o --bienvenida=calidad muestran la elección de la calidad gráfica de la primera vez.
		Estado.ajustes["calidad_elegida"] = not args["bienvenida"] in ["equipo", "calidad"]
		Estado.ajustes["bienvenida_vista"] = Estado.ajustes["calidad_elegida"]
		interfaz.mostrar_bienvenida()
		if args["bienvenida"] == "calidad":
			for c in interfaz.raiz.get_children():
				if c is Bienvenida:
					c._mostrar_calidad(Equipo.leer())
	if args.has("aviso_graficos"):
		interfaz.confirmar_graficos()
	await get_tree().create_timer(float(args.get("espera", 2.5))).timeout
	await RenderingServer.frame_post_draw
	if args.has("diagnostico"):
		print("gráficos: ", MotorGrafico.en_uso())
		print("ventana=", get_window().size, " visible=", get_viewport().get_visible_rect().size)
		for c in interfaz.raiz.get_children():
			print("  ", c.name, " ", c.get_class(), " rect=", (c as Control).get_rect(), " min=", (c as Control).get_combined_minimum_size(), " visible=", c.visible)
	var img := get_viewport().get_texture().get_image()
	img.save_png(str(args["captura"]))
	print("Captura guardada: ", args["captura"])
	if args.has("comprobar_dibujo"):
		var medida := MotorGrafico.medir_dibujo(img)
		var vacio := MotorGrafico.dibujo_vacio(medida)
		print("Dibujo %s: %d colores, el más común en el %d %% de la imagen" % ["VACÍO (el motor no dibujó)" if vacio
			else "bien", medida["colores"], roundi(float(medida["dominante"]) * 100.0)])
		get_tree().quit(1 if vacio else 0)
		return
	get_tree().quit()


## Recorre la app sin intervención para detectar errores: saltos de año, modos, selección, todas las fichas,
## búsquedas, ajustes y cambio de tema. Uso: godot --headless --path . -- --prueba
func _prueba_automatica(parte := "") -> void:
	var t0 := Time.get_ticks_msec()
	if parte != "" and not parte in PARTES_PRUEBA:
		push_error("[prueba] no existe la parte «%s»: son %s" % [parte, ", ".join(PARTES_PRUEBA)])
		get_tree().quit(1)
		return
	var paso := func(texto: String) -> void:
		print("[prueba] %s (%d ms)" % [texto, Time.get_ticks_msec() - t0])
	if parte in ["", "fichas"]:
		await _prueba_fichas(paso)
	if parte in ["", "editor"]:
		paso.call(await PruebaEditor.new().correr(interfaz))
	if parte in ["", "interfaz"]:
		await _prueba_interfaz(paso)
	Estado.seleccionar_lugar(0, Vector2.ZERO)
	await get_tree().create_timer(0.5).timeout
	print("[prueba] TERMINADA sin cortes")
	get_tree().quit()


## Abre la ficha de cada elemento de la enciclopedia y la de cada religión, cultura e idioma.
func _prueba_fichas(paso: Callable) -> void:
	for tipo in ["fuente", "persona", "hecho", "lugar", "region"]:
		var tabla: Dictionary = {"fuente": Enciclopedia.fuentes, "persona": Enciclopedia.personas, "hecho": Enciclopedia.hechos,
			"lugar": Enciclopedia.lugares, "region": Enciclopedia.regiones}[tipo]
		var abiertas := 0
		for id in tabla.keys():
			Estado.pedir_ficha(tipo, id)
			abiertas += 1
			# Los controles de la ficha anterior se liberan recién al terminar el cuadro: sin esta espera, miles de fichas
			# seguidas se acumulan en memoria (con 16.700 elementos sumaba más de 100 MB por segundo).
			if abiertas % 20 == 0:
				await get_tree().process_frame
		await get_tree().process_frame
	paso.call("todas las fichas")
	# Religiones, culturas e idiomas: cada ficha pasa el mapa a su modo y lo resalta.
	for clave in Enciclopedia.familias.keys():
		Estado.pedir_ficha("familia", clave)
		var modo: String = Enciclopedia.MODO_DE_CAPA[clave.get_slice(":", 0)]
		if Estado.modo != modo or Estado.resaltado() != clave:
			push_error("[prueba] la ficha de %s no dejó el mapa en modo %s resaltándola (modo %s, resaltada «%s»)" % [
				clave, modo, Estado.modo, Estado.resaltado()])
		await get_tree().process_frame
	paso.call("%d fichas de familias" % Enciclopedia.familias.size())


func _prueba_interfaz(paso: Callable) -> void:
	for anio in [-3400, -1350, -1, 1, 117, 476, 1492, 1810, 2024, -2500, 800]:
		Estado.fijar_anio(anio)
		await get_tree().process_frame
	paso.call("saltos de año")
	var t := Time.get_ticks_msec()
	for anio in range(-500, 500, 7):
		Estado.fijar_anio(anio)
	paso.call("143 pasos de año seguidos en %d ms" % (Time.get_ticks_msec() - t))
	for modo in ["terreno", "religion", "cultura", "idioma", "politico"]:
		Estado.fijar_modo(modo)
		await get_tree().process_frame
	paso.call("modos de mapa")
	Estado.fijar_anio(-1350)
	# París, Dublín y Kiev: regiones con eras sin comienzo o sin final («desde» o «hasta»: null).
	for ll in [Vector2(31.2, 30.0), Vector2(32.6, 25.7), Vector2(12.5, 41.9), Vector2(-58.4, -34.6), Vector2(116.4, 39.9), Vector2(0, -20),
			Vector2(2.35, 48.85), Vector2(-6.26, 53.35), Vector2(30.5, 50.45)]:
		var px := Proyeccion.a_px(ll.x, ll.y)
		Estado.seleccionar_lugar(DatosMapa.unidad_en(px), px)
		for i in 5:
			interfaz.panel._ir_a_pestana(i)
			await get_tree().process_frame
	paso.call("selección y pestañas")
	# Leyenda tocable y clic en el mapa según el modo.
	# 1500: Egipto tiene entradas abiertas («hasta»: null, hasta hoy).
	for combinacion in [[-1350, "religion"], [-1350, "cultura"], [-1350, "idioma"], [1500, "religion"], [1500, "cultura"], [1500, "idioma"]]:
		Estado.fijar_anio(combinacion[0])
		var modo: String = combinacion[1]
		Estado.fijar_modo(modo)
		await get_tree().process_frame
		var filas: Array = interfaz.leyenda._leyenda.get_children().filter(func(c): return c.has_meta("familia") and not c.is_queued_for_deletion())
		if filas.is_empty():
			push_error("[prueba] la leyenda del modo %s quedó sin entradas en %d" % [modo, Estado.anio])
		for fila in filas:
			fila.mouse_entered.emit()
			if Estado.resaltado() == "":
				push_error("[prueba] pasar el mouse por «%s» en la leyenda no resaltó nada" % fila.text)
			fila.mouse_exited.emit()
		if not filas.is_empty():
			filas[0].pressed.emit()
			await get_tree().process_frame
		var px := Proyeccion.a_px(31.2, 30.0)
		Estado.seleccionar_lugar(DatosMapa.unidad_en(px), px)
		await get_tree().process_frame
		if interfaz.panel._pestana != 4:
			push_error("[prueba] en modo %s el clic no abrió la pestaña Datos" % modo)
	Estado.fijar_modo("politico")
	paso.call("leyenda y clic según el modo")
	# Línea de tiempo: el clic en la marca de un hecho y en la de una fuente abre su ficha.
	var pista: PistaTiempo = interfaz.linea.pista
	for tipo in ["hecho", "fuente"]:
		var el: Dictionary = (Enciclopedia.hechos if tipo == "hecho" else Enciclopedia.fuentes).values()[0]
		Estado.fijar_anio(int(el["_desde"]))
		await get_tree().process_frame
		var y := pista.size.y - 4.0 - (20.0 if tipo == "hecho" else 6.0)
		var pos := Vector2(pista._x(int(el["_desde"])), y)
		if pista._get_tooltip(pos) == pista.tooltip_text:
			push_error("[prueba] la marca de %s «%s» no muestra su nombre" % [tipo, el["id"]])
		var clic := InputEventMouseButton.new()
		clic.button_index = MOUSE_BUTTON_LEFT
		clic.pressed = true
		clic.position = pos
		pista._gui_input(clic)
		if interfaz.panel._ficha.get("tipo", "") != tipo:
			push_error("[prueba] el clic en la marca de %s «%s» no abrió su ficha" % [tipo, el["id"]])
	paso.call("marcas de la línea de tiempo")
	# Ficha de entidad: la de Egipto en 1350 a. C., y el gráfico de población de Egipto con su ayuda.
	Estado.fijar_anio(-1350)
	Estado.fijar_modo("religion")
	var px_egipto := Proyeccion.a_px(31.2, 30.0)
	var ent := DatosMapa.dueno(DatosMapa.unidad_en(px_egipto))
	var t_ent := Time.get_ticks_msec()
	Estado.pedir_ficha("entidad", ent)
	await get_tree().process_frame
	if Estado.modo != "politico" or Estado.resaltado() != "entidad:%d" % ent:
		push_error("[prueba] la ficha de la entidad %d no pasó al mapa político resaltándola" % ent)
	if DatosMapa.territorio_de_entidad(ent).is_empty():
		push_error("[prueba] la entidad %d no tiene territorio a lo largo del tiempo" % ent)
	paso.call("ficha de entidad (%s, %d ms)" % [DatosMapa.nombre_entidad(ent), Time.get_ticks_msec() - t_ent])
	var serie_pob := Enciclopedia.estimaciones("egipto")
	if serie_pob.size() >= 2:
		var grafico := GraficoSerie.new()
		grafico.serie = serie_pob
		grafico.size = Vector2(400, 120)
		add_child(grafico)
		await get_tree().process_frame
		if not grafico._get_tooltip(grafico._puntos[0]["p"]).contains(tr("Fuente: %s").get_slice("%", 0)):
			push_error("[prueba] el gráfico de población no muestra la fuente de cada estimación")
		grafico.queue_free()
	paso.call("gráfico de población")
	# Marcadores agrupados: de lejos se juntan, ninguno se pierde, y de cerca se separan.
	Estado.fijar_anio(-1350)
	Estado.fijar_modo("politico")
	var capa: CapaMarcadores = interfaz.vista.capa_marcadores
	for z in [0.6, 1.5, 4.0]:
		var total := 0
		var juntos := 0
		for g in capa.agrupar(z):
			total += g["miembros"].size()
			juntos += int(capa._junto(g, z))
		if total != capa._visibles.size():
			push_error("[prueba] al agrupar con zoom %s se perdieron marcadores (%d de %d)" % [z, total, capa._visibles.size()])
		print("[prueba]   marcadores con zoom %s: %d grupos juntos" % [z, juntos])
	paso.call("marcadores agrupados")
	# El clic en un grupo abre su lista en el panel; desde una ficha de la lista, volver regresa a ella.
	var grupo_lista := {}
	for g in capa.agrupar(0.6):
		if capa._junto(g, 0.6):
			grupo_lista = g
			break
	if grupo_lista.is_empty():
		push_error("[prueba] en %d, con zoom 0.6, no hay ningún grupo de marcadores para abrir su lista" % Estado.anio)
	else:
		var miembros: Array = grupo_lista["miembros"].map(func(v): return {"tipo": v["tipo"], "id": v["id"]})
		Estado.pedir_ficha("grupo", {"px": grupo_lista["px"], "zoom": 3.4, "miembros": miembros})
		await get_tree().process_frame
		var filas: Array = interfaz.panel._contenido.get_children().filter(func(c): return c is Button and c.theme_type_variation == "BotonPlano")
		if filas.size() != miembros.size():
			push_error("[prueba] la lista del grupo muestra %d filas para %d marcadores" % [filas.size(), miembros.size()])
		else:
			(filas[0] as Button).pressed.emit()
			await get_tree().process_frame
			if interfaz.panel._ficha.get("tipo", "") == "grupo":
				push_error("[prueba] una fila de la lista del grupo no abrió su ficha")
			interfaz.panel.volver()
			await get_tree().process_frame
			if interfaz.panel._ficha.get("tipo", "") != "grupo":
				push_error("[prueba] volver desde una ficha de la lista no regresó a la lista")
	paso.call("lista de un grupo de marcadores")
	# Atajos de teclado, con eventos de verdad.
	var tecla := func(codigo: Key) -> void:
		var ev := InputEventKey.new()
		ev.keycode = codigo
		ev.pressed = true
		get_viewport().push_input(ev)
		await get_tree().process_frame
	for i in 5:
		await tecla.call(KEY_1 + i)
		if Estado.modo != Estado.MODOS.keys()[i]:
			push_error("[prueba] la tecla %d no puso el modo %s" % [i + 1, Estado.MODOS.keys()[i]])
	await tecla.call(KEY_1)
	var z0: float = interfaz.vista._zoom_objetivo
	await tecla.call(KEY_EQUAL)
	if interfaz.vista._zoom_objetivo <= z0:
		push_error("[prueba] la tecla + no acercó el mapa")
	var px_atajo := Proyeccion.a_px(31.2, 30.0)
	Estado.seleccionar_lugar(DatosMapa.unidad_en(px_atajo), px_atajo)
	await get_tree().process_frame
	var pestana0: int = interfaz.panel._pestana
	await tecla.call(KEY_BRACKETRIGHT)
	if interfaz.panel._pestana != (pestana0 + 1) % PanelInfo.PESTANAS.size():
		push_error("[prueba] la tecla ] no pasó a la pestaña siguiente")
	Estado.pedir_ficha("region", "egipto")
	await tecla.call(KEY_BACKSPACE)
	if not interfaz.panel._ficha.is_empty():
		push_error("[prueba] Retroceso no volvió de la ficha al lugar")
	Estado.seleccionar_lugar(0, Vector2.ZERO)
	# Sin mouse: Tab enfoca la barra de modos y avanza; un clic suelta el foco y la barra espaciadora reproduce.
	get_viewport().gui_release_focus()
	await tecla.call(KEY_TAB)
	var primero := get_viewport().gui_get_focus_owner()
	if not primero is Button:
		push_error("[prueba] Tab sin foco no enfocó la barra de modos")
	await tecla.call(KEY_TAB)
	if get_viewport().gui_get_focus_owner() == primero:
		push_error("[prueba] Tab no pasó al control siguiente")
	var clic_foco := InputEventMouseButton.new()
	clic_foco.button_index = MOUSE_BUTTON_LEFT
	clic_foco.pressed = true
	clic_foco.position = (primero as Control).get_global_rect().get_center()
	get_viewport().push_input(clic_foco)
	await get_tree().process_frame
	clic_foco = clic_foco.duplicate()
	clic_foco.pressed = false
	get_viewport().push_input(clic_foco)
	await get_tree().process_frame
	await get_tree().process_frame
	if get_viewport().gui_get_focus_owner() is BaseButton:
		push_error("[prueba] después de un clic, un botón se quedó con el foco")
	await tecla.call(KEY_SPACE)
	if not interfaz.linea._reproduciendo:
		push_error("[prueba] la barra espaciadora no empezó a reproducir")
	else:
		interfaz.linea.alternar_reproduccion()
	paso.call("atajos de teclado")
	# Clic real en cada botón visible de la interfaz, en varios escenarios: falla si alguno da error o no hace nada.
	# Sin pantalla (--headless) la ventana mide 64×64 y casi todo quedaría afuera: se le da el tamaño del proyecto.
	if get_viewport().get_visible_rect().size.x < 800:
		get_window().mode = Window.MODE_WINDOWED
		get_window().size = Vector2i(1600, 900)
		await get_tree().process_frame
		await get_tree().process_frame
	print("[prueba] ventana para el recorrido: %s" % get_viewport().get_visible_rect().size)
	await _prueba_globo()
	paso.call("globo del mapa")
	await _prueba_entrada()
	paso.call("rueda sobre las ventanas, línea de tiempo y pantalla táctil")
	var informe: Dictionary = await Recorrido.new(interfaz).correr()
	for s in informe["sin_efecto"]:
		push_error("[prueba] el clic no hizo nada: %s" % s)
	paso.call("recorrido de la interfaz: %d controles tocados en %d escenarios (%d omitidos, %d perdidos), %d sin efecto" % [
		informe["tocados"], informe["escenarios"], informe["omitidos"], informe["perdidos"], informe["sin_efecto"].size()])
	for texto in ["egip", "roma", "herod", "himno", "buenos", "zz", "islam", "lenguas"]:
		interfaz.barra._buscar(texto)
	paso.call("búsquedas")
	for i in DatosMapa.entidades.size():
		DatosMapa.historia_de_unidad(i % DatosMapa.n_unidades + 1)
		if i > 300:
			break
	paso.call("historias de unidades")
	# Los 33 estados que Cliopatria trae dos veces («X» y «(X)») quedan unificados en uno.
	if DatosMapa.unificada.size() < 30:
		push_error("[prueba] se unificaron solo %d entidades duplicadas" % DatosMapa.unificada.size())
	for j in DatosMapa.unificada:
		if DatosMapa.ev_despues.has(j) or DatosMapa.ev_antes.has(j) or not DatosMapa.buscar_entidades(DatosMapa.nombre_entidad(j), 50).all(func(i): return i != j):
			push_error("[prueba] la entidad duplicada %s sigue apareciendo" % DatosMapa.entidades[j]["n"])
	paso.call("%d entidades duplicadas unificadas" % DatosMapa.unificada.size())
	interfaz.ajustes.abrir()
	await get_tree().process_frame
	for cal in ["baja", "media", "ultra", "alta"]:
		Estado.fijar_ajuste("calidad", cal)
	for tema in ["pergamino", "laton", "marmol"]:
		Estado.fijar_ajuste("tema", tema)
		interfaz._cambiar_tema()
		await get_tree().process_frame
	interfaz.ajustes.cerrar()
	paso.call("ajustes y temas")
	_prueba_equipo()
	for puerta in Bienvenida.PUERTAS:
		if DatosMapa.unidad_en(Proyeccion.a_px(puerta[3], puerta[4])) <= 0:
			push_error("[prueba] «%s», de la bienvenida, no cae en ningún lugar del mapa" % puerta[0])


## La calidad que se propone a cada clase de equipo, y cuándo el mapa cuenta como lento.
func _prueba_equipo() -> void:
	for c in [["NVIDIA GeForce RTX 3060", RenderingDevice.DEVICE_TYPE_DISCRETE_GPU, 16.0, "alta"],
			["Intel(R) UHD Graphics 620", RenderingDevice.DEVICE_TYPE_INTEGRATED_GPU, 8.0, "media"],
			["Intel(R) HD Graphics 4000", RenderingDevice.DEVICE_TYPE_INTEGRATED_GPU, 4.0, "baja"],
			["Apple M2", RenderingDevice.DEVICE_TYPE_INTEGRATED_GPU, 8.0, "alta"],
			["llvmpipe", RenderingDevice.DEVICE_TYPE_CPU, 32.0, "baja"],
			["", RenderingDevice.DEVICE_TYPE_OTHER, 0.0, "media"]]:
		var dio := Equipo.recomendar({"placa": c[0], "tipo": c[1], "memoria_gb": c[2]})
		if dio != c[3]:
			push_error("[prueba] a «%s» le propone calidad %s y no %s" % [c[0], dio, c[3]])
	for c in [[60.0, false], [15.0, true]]:
		var f := Equipo.Fluidez.new()
		var lento := false
		for i in int(c[0] * 5.0):
			lento = f.anotar(1.0 / c[0]) or lento
		if lento != c[1]:
			push_error("[prueba] a %d cuadros por segundo, lento da %s" % [c[0], lento])



## Entrada con eventos de verdad: la rueda sobre una ventana no acerca el mapa (antes, al llegar al tope del panel, el
## evento pasaba al mapa); la línea de tiempo se corre al arrastrarla o con Mayús + rueda sin cambiar la escala, un clic
## elige el año y arrastrar la línea del año lo mueve; con el dedo, dos dedos acercan el mapa sin hacer clic y el panel
## se corre aunque el toque empiece en un botón, sin apretarlo. Los toques se mandan como los manda Godot: primero el
## mouse que emula con el primer dedo y después el toque.
func _prueba_entrada() -> void:
	var vista := interfaz.vista
	var mover := func(pos: Vector2) -> void:
		var m := InputEventMouseMotion.new()
		m.position = pos
		m.global_position = pos
		get_viewport().push_input(m)
		await get_tree().process_frame
	var rueda := func(pos: Vector2, abajo: bool, mayus: bool) -> void:
		for apretado in [true, false]:
			var b := InputEventMouseButton.new()
			b.button_index = MOUSE_BUTTON_WHEEL_DOWN if abajo else MOUSE_BUTTON_WHEEL_UP
			b.pressed = apretado
			b.shift_pressed = mayus
			b.factor = 1.0
			b.position = pos
			b.global_position = pos
			get_viewport().push_input(b)
		await get_tree().process_frame
	var boton := func(pos: Vector2, apretado: bool, emulado: bool) -> void:
		var b := InputEventMouseButton.new()
		b.button_index = MOUSE_BUTTON_LEFT
		b.pressed = apretado
		b.button_mask = MOUSE_BUTTON_MASK_LEFT if apretado else 0
		b.position = pos
		b.global_position = pos
		if emulado:
			b.device = InputEvent.DEVICE_ID_EMULATION
		get_viewport().push_input(b)
	var arrastre := func(desde: Vector2, hasta: Vector2, emulado: bool) -> void:
		var m := InputEventMouseMotion.new()
		m.position = hasta
		m.global_position = hasta
		m.relative = hasta - desde
		m.button_mask = MOUSE_BUTTON_MASK_LEFT
		if emulado:
			m.device = InputEvent.DEVICE_ID_EMULATION
		get_viewport().push_input(m)
	var dedo := func(indice: int, pos: Vector2, apretado: bool) -> void:
		if indice == 0:
			boton.call(pos, apretado, true)
		var t := InputEventScreenTouch.new()
		t.index = indice
		t.position = pos
		t.pressed = apretado
		get_viewport().push_input(t)
		await get_tree().process_frame
	var mover_dedo := func(indice: int, desde: Vector2, hasta: Vector2) -> void:
		if indice == 0:
			arrastre.call(desde, hasta, true)
		var d := InputEventScreenDrag.new()
		d.index = indice
		d.position = hasta
		d.relative = hasta - desde
		get_viewport().push_input(d)
		await get_tree().process_frame

	# Rueda sobre el panel, hasta el tope y más allá: el mapa no se acerca. Sobre el mapa, sí.
	Estado.seleccionar_lugar(0, Vector2.ZERO)
	Estado.pedir_ficha("region", "egipto")
	# El panel entra con una animación: hasta que termina, queda en parte fuera de la ventana.
	await get_tree().create_timer(0.8).timeout
	var en_panel := interfaz.panel.get_global_rect().get_center()
	if not get_viewport().get_visible_rect().has_point(en_panel):
		push_error("[prueba] el panel no terminó de entrar a la ventana (%s)" % en_panel)
	await mover.call(en_panel)
	var z0: float = vista._zoom_objetivo
	for i in 30:
		await rueda.call(en_panel, true, false)
	for i in 30:
		await rueda.call(en_panel, false, false)
	if not is_equal_approx(vista._zoom_objetivo, z0):
		push_error("[prueba] la rueda sobre el panel cambió el zoom del mapa (%s → %s)" % [z0, vista._zoom_objetivo])
	var en_mapa := Vector2(560, 330)
	await mover.call(en_mapa)
	if get_viewport().gui_get_hovered_control() != null:
		push_error("[prueba] el punto %s no está sobre el mapa: %s" % [en_mapa, get_viewport().gui_get_hovered_control()])
	await rueda.call(en_mapa, false, false)
	if vista._zoom_objetivo <= z0:
		push_error("[prueba] la rueda sobre el mapa no lo acercó")
	vista._zoom_objetivo = z0

	# Las teclas del mapa lo mueven, salvo mientras se escribe en un campo de texto.
	# Antes, que termine el acercamiento de la rueda, que también corre la cámara.
	await get_tree().create_timer(1.0).timeout
	for escribiendo in [true, false]:
		var campo := LineEdit.new()
		interfaz.add_child(campo)
		if escribiendo:
			campo.grab_focus()
		else:
			get_viewport().gui_release_focus()
		await get_tree().process_frame
		var antes := vista.camara.position
		Input.action_press("mapa_derecha")
		for i in 3:
			await get_tree().process_frame
		Input.action_release("mapa_derecha")
		if (vista.camara.position != antes) == escribiendo:
			push_error("[prueba] %s" % ("escribir en un campo de texto movió el mapa" if escribiendo
				else "las teclas del mapa no lo movieron"))
		vista.camara.position = antes
		campo.queue_free()
		await get_tree().process_frame

	# Línea de tiempo: arrastrar corre el tramo sin cambiar la escala ni el año; un clic elige el año; Mayús + rueda
	# corre; arrastrar la línea del año lo mueve; la rueda sola acerca.
	var pista := interfaz.linea.pista
	Estado.fijar_anio(100)
	pista.vista_desde = PistaTiempo.lineal(-1500)
	pista.vista_hasta = PistaTiempo.lineal(1500)
	await get_tree().process_frame
	var r := pista.get_global_rect()
	var y := r.position.y + 6.0
	var x_anio := r.position.x + pista._x(Estado.anio)
	var p := Vector2(x_anio - 250.0, y)
	var tramo := pista.vista_hasta - pista.vista_desde
	var desde0 := pista.vista_desde
	boton.call(p, true, false)
	arrastre.call(p, p + Vector2(60, 0), false)
	arrastre.call(p + Vector2(60, 0), p + Vector2(140, 0), false)
	boton.call(p + Vector2(140, 0), false, false)
	await get_tree().process_frame
	if not is_equal_approx(pista.vista_hasta - pista.vista_desde, tramo) or is_equal_approx(pista.vista_desde, desde0) \
			or Estado.anio != 100:
		push_error("[prueba] arrastrar la línea de tiempo no la corrió sin cambiar la escala ni el año (tramo %s → %s, año %d)" % [
			tramo, pista.vista_hasta - pista.vista_desde, Estado.anio])
	var q := Vector2(r.position.x + r.size.x * 0.25, y)
	var esperado := pista._anio_en(q.x - r.position.x)
	boton.call(q, true, false)
	boton.call(q, false, false)
	await get_tree().process_frame
	if Estado.anio != esperado:
		push_error("[prueba] un clic en la línea de tiempo no eligió el año %d (quedó %d)" % [esperado, Estado.anio])
	desde0 = pista.vista_desde
	await mover.call(q)
	await rueda.call(q, true, true)
	if not is_equal_approx(pista.vista_hasta - pista.vista_desde, tramo) or not pista.vista_desde > desde0:
		push_error("[prueba] Mayús + rueda no corrió la línea de tiempo hacia adelante sin cambiar la escala")
	var linea_anio := Vector2(r.position.x + pista._x(Estado.anio), y)
	var anio0 := Estado.anio
	boton.call(linea_anio, true, false)
	arrastre.call(linea_anio, linea_anio + Vector2(40, 0), false)
	boton.call(linea_anio + Vector2(40, 0), false, false)
	await get_tree().process_frame
	if Estado.anio <= anio0:
		push_error("[prueba] arrastrar la línea del año no lo movió (%d)" % Estado.anio)
	await rueda.call(q, false, false)
	if pista.vista_hasta - pista.vista_desde >= tramo:
		push_error("[prueba] la rueda sobre la línea de tiempo no acercó el período")
	# Con el acercamiento al máximo, seguir acercando no corre la pista.
	for i in 40:
		pista._acercar(0.8, pista.size.x * 0.75)
	desde0 = pista.vista_desde
	pista._acercar(0.8, pista.size.x * 0.75)
	if not is_equal_approx(pista.vista_desde, desde0):
		push_error("[prueba] acercar la línea de tiempo al máximo la corrió (%s → %s)" % [desde0, pista.vista_desde])
	# Las marcas bajo el mouse salen de una tabla ordenada: tienen que ser las mismas que mirando todas.
	pista.vista_desde = PistaTiempo.lineal(-1500)
	pista.vista_hasta = PistaTiempo.lineal(1500)
	for k in 12:
		var px := pista.size.x * k / 11.0
		var todas := 0
		for h in Enciclopedia.hechos.values():
			if absf(pista._x(int(h["_desde"])) - px) <= PistaTiempo.RADIO_MARCA:
				todas += 1
		var halladas := pista.marcas_en(Vector2(px, pista.size.y - 24.0)).size()
		if absi(halladas - todas) > 0:
			push_error("[prueba] la línea de tiempo halló %d hechos en x = %d y hay %d" % [halladas, px, todas])

	# Pantalla táctil: dos dedos que se separan acercan el mapa y no hacen clic.
	Estado.seleccionar_lugar(0, Vector2.ZERO)
	await get_tree().process_frame
	var z1 := vista.camara.zoom.x
	var a := en_mapa - Vector2(40, 0)
	var b := en_mapa + Vector2(40, 0)
	await dedo.call(0, a, true)
	await dedo.call(1, b, true)
	for i in 4:
		await mover_dedo.call(1, b + Vector2(30 * i, 0), b + Vector2(30 * (i + 1), 0))
	await dedo.call(0, a, false)
	await dedo.call(1, b + Vector2(120, 0), false)
	if vista.camara.zoom.x < z1 * 1.8:
		push_error("[prueba] dos dedos no acercaron el mapa (zoom %s → %s)" % [z1, vista.camara.zoom.x])
	if Estado.unidad_seleccionada != 0:
		push_error("[prueba] dos dedos sobre el mapa eligieron un lugar")
	vista._zoom_objetivo = z1
	vista.camara.zoom = Vector2(z1, z1)

	# Con el dedo, el panel se corre aunque el toque empiece sobre un botón, y el botón no se aprieta. Las fuentes de
	# El Cairo son una lista larga de tarjetas con botones.
	var cairo := Proyeccion.a_px(31.2, 30.0)
	Estado.fijar_anio(1200)
	Estado.seleccionar_lugar(DatosMapa.unidad_en(cairo), cairo)
	await get_tree().create_timer(0.8).timeout
	interfaz.panel._ir_a_pestana(PanelInfo.PESTANAS.find("Fuentes"))
	await get_tree().create_timer(0.3).timeout
	var sc: ScrollContainer = interfaz.panel._scroll
	sc.scroll_vertical = 0
	var contenido := sc.get_child(0) as Control
	print("[prueba]   panel para el dedo: %d px de contenido en %d px" % [contenido.size.y, sc.size.y])
	if contenido.size.y <= sc.size.y + 100:
		push_error("[prueba] las fuentes de El Cairo no alcanzan para correr el panel con el dedo")
	var sobre_boton := Vector2.ZERO
	for n in sc.find_children("*", "BaseButton", true, false):
		var c := n as Control
		if c.is_visible_in_tree() and sc.get_global_rect().encloses(c.get_global_rect()):
			sobre_boton = c.get_global_rect().get_center()
			break
	if sobre_boton == Vector2.ZERO:
		push_error("[prueba] la ficha de Egipto no tiene un botón a la vista para probar el arrastre con el dedo")
	else:
		var ficha0: Dictionary = interfaz.panel._ficha.duplicate()
		var pestana0: int = interfaz.panel._pestana
		await dedo.call(0, sobre_boton, true)
		for i in 8:
			await mover_dedo.call(0, sobre_boton - Vector2(0, 25 * i), sobre_boton - Vector2(0, 25 * (i + 1)))
		await dedo.call(0, sobre_boton - Vector2(0, 200), false)
		await get_tree().process_frame
		if sc.scroll_vertical < 100:
			push_error("[prueba] arrastrar con el dedo no corrió el panel (scroll %d)" % sc.scroll_vertical)
		if interfaz.panel._ficha != ficha0 or interfaz.panel._pestana != pestana0:
			push_error("[prueba] arrastrar con el dedo apretó el botón donde empezó el toque")
	# Vuelve al mouse: un movimiento de verdad.
	await mover.call(en_mapa)
	Estado.seleccionar_lugar(0, Vector2.ZERO)
	await get_tree().process_frame


## El globo sigue al mouse solo sobre el mapa. Si el mouse pasa al panel lateral, se apaga (antes quedaba clavado
## encima del texto) y no vuelve a aparecer al cambiar de año mientras el mouse sigue ahí.
func _prueba_globo() -> void:
	Estado.fijar_modo("politico")
	Estado.fijar_anio(-1350)
	var egipto := Proyeccion.a_px(31.2, 30.0)
	Estado.seleccionar_lugar(DatosMapa.unidad_en(egipto), egipto)
	vista.volar_a(egipto, 2.0)
	for i in 240:
		if not (vista._vuelo and vista._vuelo.is_running()) and not (interfaz.panel._tween and interfaz.panel._tween.is_running()):
			break
		await get_tree().process_frame
	var sobre_mapa := vista.mundo_a_pantalla(egipto)
	# El panel termina arriba de la línea de tiempo: antes, al abrirse, a veces quedaba más largo que la ventana.
	if interfaz.panel.get_global_rect().end.y > get_viewport().get_visible_rect().size.y:
		push_error("[prueba] el panel quedó más largo que la ventana: %s" % interfaz.panel.get_global_rect())
	# Por las dudas, la parte visible del panel.
	var visible_panel := interfaz.panel.get_global_rect().intersection(get_viewport().get_visible_rect())
	var sobre_panel := Vector2(visible_panel.get_center().x, visible_panel.position.y + minf(120.0, visible_panel.size.y * 0.5))
	if interfaz.panel.get_global_rect().has_point(sobre_mapa):
		push_error("[prueba] globo: Egipto quedó debajo del panel (%s); no se puede probar" % sobre_mapa)
		return
	var mover := func(pos: Vector2) -> void:
		var m := InputEventMouseMotion.new()
		m.position = pos
		m.global_position = pos
		get_viewport().push_input(m)
		await get_tree().process_frame
		await get_tree().process_frame
	await mover.call(sobre_mapa)
	if not interfaz.globo.visible:
		push_error("[prueba] globo: no apareció con el mouse sobre Egipto")
	await mover.call(sobre_panel)
	if interfaz.globo.visible:
		push_error("[prueba] globo: quedó visible con el mouse sobre el panel")
	Estado.fijar_anio(-1300)
	await get_tree().process_frame
	if interfaz.globo.visible:
		push_error("[prueba] globo: reapareció sobre el panel al cambiar de año")
	await mover.call(sobre_mapa)
	if not interfaz.globo.visible:
		push_error("[prueba] globo: no volvió a aparecer al pasar del panel al mapa")
	elif interfaz.globo.get_global_rect().intersects(interfaz.panel.get_global_rect()):
		push_error("[prueba] globo: tapa el panel con el mouse sobre el mapa")
	Estado.seleccionar_lugar(0, Vector2.ZERO)
