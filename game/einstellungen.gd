extends Node
## Sprache, Vollbild und Logbuch. Eigener Autoload, damit Spielstände davon unberührt bleiben.

const DATEI := "user://parrot-island.cfg"

var _logbuch: CanvasLayer
## Unterdrückt die Meldung beim automatischen Speichern.
var stilles_speichern := false


func _ready() -> void:
	# Esc gehört dem Spielmenü; Popochius Vorspann-Sprung liegt auf F8.
	InputMap.action_erase_events("popochiu-skip")
	var vorspann_taste := InputEventKey.new()
	vorspann_taste.keycode = KEY_F8
	InputMap.action_add_event("popochiu-skip", vorspann_taste)
	var datei := ConfigFile.new()
	datei.load(DATEI)
	var musik := AudioStreamPlayer.new()
	musik.stream = preload("res://ton/tide.ogg")
	musik.volume_db = -8.0
	add_child(musik)
	musik.play()
	setze_sprache(datei.get_value("spiel", "sprache", "de" if OS.get_locale_language() == "de" else "en"), false)


func _input(event: InputEvent) -> void:
	if not event is InputEventKey or not event.pressed or event.echo or event.keycode != KEY_ESCAPE:
		return
	if _logbuch:
		logbuch_umschalten()
		get_viewport().set_input_as_handled()
		return
	if not is_instance_valid(R.current) or R.current.script_name == "Title" or not is_instance_valid(E.gui):
		return
	if E.gui.popups_stack.is_empty():
		var einstellungen: PopochiuPopup = E.gui.settings_popup
		if not einstellungen.visibility_changed.is_connected(_galgen_ebene):
			einstellungen.visibility_changed.connect(_galgen_ebene)
		einstellungen.open()
	else:
		E.gui.popups_stack.back().close()
	_galgen_ebene()
	get_viewport().set_input_as_handled()


func _galgen_ebene() -> void:
	var galgen: CanvasLayer = get_tree().get_first_node_in_group("galgen_intro") as CanvasLayer
	if galgen and is_instance_valid(E.gui):
		galgen.layer = 100 if E.gui.popups_stack.is_empty() else 5


func _unhandled_key_input(event: InputEvent) -> void:
	if not event.is_pressed() or event.is_echo():
		return
	if event.keycode == KEY_F11:
		var voll := DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED if voll else DisplayServer.WINDOW_MODE_FULLSCREEN)
	elif event.keycode == KEY_J and (_logbuch or Globals.schein_abgegeben):
		logbuch_umschalten()


func setze_sprache(sprache: String, speichern := true) -> void:
	TranslationServer.set_locale(sprache)
	E.current_locale = sprache
	if speichern:
		var datei := ConfigFile.new()
		datei.set_value("spiel", "sprache", sprache)
		datei.save(DATEI)


func logbuch_umschalten() -> void:
	if _logbuch:
		_logbuch.queue_free()
		_logbuch = null
		return
	var zeilen := PackedStringArray()
	if Globals.auftrag_gesehen:
		zeilen.append("[color=#f7c56f]%s[/color]\n%s" % [tr("Towline order"), tr("My ship's name. A seal with three drops.")])
	if Globals.karte_gesehen:
		zeilen.append("[color=#f7c56f]%s[/color]\n%s" % [tr("Marked chart"), tr("Three drops mark a dry dock.")])
	if Globals.dock_bestaetigt:
		zeilen.append("[color=#f7c56f]%s[/color]\n%s" % [tr("Dock Three"), tr("The yard opens at dawn.")])
	if Globals.legende_gehoert:
		zeilen.append("[color=#f7c56f]%s[/color]\n%s" % [tr("Parrot Island"), tr("An island full of parrots, missing from every chart. Polly longs to go there.")])
	if zeilen.is_empty():
		zeilen.append(tr("I should look for my ship at Lantern Quay."))
	_logbuch = CanvasLayer.new()
	_logbuch.layer = 50
	var flaeche := Panel.new()
	var stil := StyleBoxFlat.new()
	stil.bg_color = Color("0b1123f2")
	stil.border_color = Color("f7c56f")
	stil.set_border_width_all(4)
	flaeche.add_theme_stylebox_override("panel", stil)
	flaeche.position = Vector2(360, 90)
	flaeche.size = Vector2(1200, 800)
	var text := RichTextLabel.new()
	text.bbcode_enabled = true
	text.add_theme_font_size_override("normal_font_size", 30)
	text.position = Vector2(50, 28)
	text.size = Vector2(1100, 750)
	text.text = "[center][font_size=48]%s[/font_size]\n\n%s\n\n[color=#8a94b8]J[/color][/center]" % [tr("The ship's trail"), "\n\n".join(zeilen)]
	flaeche.add_child(text)
	_logbuch.add_child(flaeche)
	add_child(_logbuch)
