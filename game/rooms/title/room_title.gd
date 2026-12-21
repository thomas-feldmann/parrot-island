@tool
extends PopochiuRoom

const Data := preload('room_title_state.gd')

var state: Data = load("res://game/rooms/title/room_title.tres")


func _on_room_entered() -> void:
	pass


func _on_room_transition_finished() -> void:
	pass


func _ready() -> void:
	super()
	if not Engine.is_editor_hint():
		_baue_menue()


func _baue_menue() -> void:
	for kind in get_children():
		if kind is CanvasLayer:
			kind.queue_free()
	var ebene := CanvasLayer.new()
	add_child(ebene)
	var oben := ColorRect.new()
	oben.color = Color("0b1123")
	oben.size = Vector2(1920, 270)
	ebene.add_child(oben)
	var unten := ColorRect.new()
	unten.color = Color("0b1123")
	unten.position = Vector2(0, 900)
	unten.size = Vector2(1920, 300)
	ebene.add_child(unten)
	_text(ebene, "BARBARA ROSSA", 24, 34, Color("f7c56f"))
	_text(ebene, "The Secret of Parrot Island", 70, 96, Color("f5ead0"))
	_text(ebene, "The False Tide", 198, 42, Color("f7c56f"))
	var reihe := HBoxContainer.new()
	reihe.position = Vector2(0, 985)
	reihe.size = Vector2(1920, 110)
	reihe.alignment = BoxContainer.ALIGNMENT_CENTER
	reihe.add_theme_constant_override("separation", 40)
	ebene.add_child(reihe)
	if E.has_save():
		_knopf(reihe, "Continue", _fortsetzen)
	_knopf(reihe, "New Game", _neu)
	_knopf(reihe, "English" if TranslationServer.get_locale().begins_with("de") else "Deutsch", _sprache)
	_knopf(reihe, "Quit", func(): get_tree().quit())


func _text(ebene: Node, inhalt: String, y: float, groesse: int, farbe: Color) -> void:
	var l := Label.new()
	l.text = inhalt
	l.position = Vector2(0, y)
	l.size = Vector2(1920, 60)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.add_theme_font_override("font", preload("res://schriften/instrument-serif.ttf"))
	l.add_theme_font_size_override("font_size", groesse)
	l.add_theme_color_override("font_color", farbe)
	ebene.add_child(l)


func _knopf(reihe: Node, inhalt: String, aktion: Callable) -> void:
	var b := Button.new()
	b.name = inhalt.replace(" ", "")
	b.text = inhalt
	b.custom_minimum_size = Vector2(330, 100)
	b.add_theme_font_size_override("font_size", 40)
	b.pressed.connect(aktion)
	reihe.add_child(b)


func _neu() -> void:
	R.goto_room("Beach")


func _fortsetzen() -> void:
	E.load_game(Globals.SPEICHERPLATZ)


func _sprache() -> void:
	Einstellungen.setze_sprache("en" if TranslationServer.get_locale().begins_with("de") else "de")
	_baue_menue()
