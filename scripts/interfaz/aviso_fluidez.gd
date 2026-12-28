class_name AvisoFluidez
extends PanelContainer
## Aviso arriba al centro cuando el mapa se mueve lento: ofrece bajar un escalón la calidad gráfica. Sale una vez por
## sesión, y nunca más si la persona dice que lo deje así.


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_CENTER_TOP)
	grow_horizontal = Control.GROW_DIRECTION_BOTH
	# Debajo de los avisos de actualización y de copias, que pueden estar a la vez.
	position.y = 210
	mouse_filter = Control.MOUSE_FILTER_STOP
	var menor := Equipo.menor(Estado.ajustes["calidad"])
	var fila := HBoxContainer.new()
	fila.add_theme_constant_override("separation", 10)
	add_child(fila)
	var l := Label.new()
	l.text = tr("El mapa va lento en esta computadora. ¿Bajo la calidad gráfica a «%s»?") % tr(DialogoAjustes.NOMBRES_CALIDAD[menor])
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l.custom_minimum_size = Vector2(380, 0)
	l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	fila.add_child(l)
	var bajar := Button.new()
	bajar.text = tr("Bajarla")
	fila.add_child(bajar)
	var dejar := Button.new()
	dejar.text = tr("Dejarla así")
	dejar.tooltip_text = tr("No se vuelve a preguntar. La calidad se cambia en Ajustes")
	dejar.pressed.connect(func():
		Estado.fijar_ajuste("avisar_lento", false)
		queue_free())
	fila.add_child(dejar)
	bajar.pressed.connect(func():
		var antes: float = Estado.calidad()["resolucion"]
		Estado.fijar_ajuste("calidad", menor)
		if Estado.calidad()["resolucion"] == antes:
			queue_free()
			return
		bajar.queue_free()
		dejar.queue_free()
		l.text = tr("Listo. Al volver a abrir TellMAP, también las texturas van a ser más livianas.")
		get_tree().create_timer(10.0).timeout.connect(func():
			if is_instance_valid(self):
				queue_free()))
