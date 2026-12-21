extends CanvasLayer
## Spielbarer Auftakt vor dem Strand. Die Wahl ist der Auslöser der Flucht.

var _tafel: Label
var _knopf: Button
var _bild: TextureRect
var _blitz: ColorRect
var _sprung_laeuft := false


func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_F8 and not _sprung_laeuft and E.gui.popups_stack.is_empty():
		_sprung_laeuft = true
		_vorspann_ueberspringen()
		get_viewport().set_input_as_handled()


func _vorspann_ueberspringen() -> void:
	for schritt in 6:
		if not is_instance_valid(_knopf):
			break
		_knopf.pressed.emit()
		await get_tree().process_frame


func spielen() -> void:
	layer = 100
	add_to_group("galgen_intro")
	var schirm := Control.new()
	schirm.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	schirm.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(schirm)

	var grund := ColorRect.new()
	grund.color = Color("101a25")
	grund.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	schirm.add_child(grund)

	_bild = TextureRect.new()
	_bild.texture = preload("res://bilder/galgen-hafen.png")
	_bild.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_bild.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	_bild.size = Vector2(1920, 1080)
	schirm.add_child(_bild)
	_blitz = ColorRect.new()
	_blitz.color = Color("ffd18a", 0.0)
	_blitz.size = Vector2(1920, 900)
	_blitz.mouse_filter = Control.MOUSE_FILTER_IGNORE
	schirm.add_child(_blitz)
	var textfeld := ColorRect.new()
	textfeld.color = Color("101a25", 0.96)
	textfeld.position = Vector2(0, 900)
	textfeld.size = Vector2(1920, 300)
	schirm.add_child(textfeld)

	var titel := Label.new()
	titel.text = tr("The gallows at dawn")
	titel.position = Vector2(200, 904)
	titel.size = Vector2(1520, 48)
	titel.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	titel.add_theme_font_override("font", preload("res://schriften/instrument-serif.ttf"))
	titel.add_theme_font_size_override("font_size", 38)
	titel.add_theme_color_override("font_color", Color("f5dbab"))
	schirm.add_child(titel)

	_tafel = Label.new()
	_tafel.position = Vector2(240, 954)
	_tafel.size = Vector2(1440, 120)
	_tafel.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_tafel.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_tafel.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_tafel.add_theme_font_size_override("font_size", 34)
	_tafel.add_theme_color_override("font_color", Color("f5ead0"))
	schirm.add_child(_tafel)

	_knopf = Button.new()
	_knopf.position = Vector2(700, 1090)
	_knopf.size = Vector2(520, 80)
	_knopf.add_theme_font_size_override("font_size", 32)
	schirm.add_child(_knopf)

	await _karte("At dawn, the harbor master puts a noose around the pirate's neck. Below the gallows lies her confiscated ship.")
	await _karte("The trapdoor is ready. Polly sits on the ship's loaded signal cannon. The harbor master's voice is all she needs to imitate.")
	_knopf.text = tr("Polly, give the order!")
	_tafel.text = tr("The harbor master raises his hand. One more breath before the trapdoor opens.")
	await _knopf.pressed
	_blitz.color = Color("ffd18a", 0.45)
	await _karte("Polly cries, 'Fire the dawn gun!' The harbor guard obeys. The cannonball smashes the gallows post.")
	_blitz.color = Color("ffd18a", 0.0)
	await _karte("The beam falls seaward. The noose goes slack; the pirate plunges into her own dinghy. The tide carries her to Duck Island's beach.")
	await _karte("Her ship is taken to Dock Three. Polly follows the dinghy ashore. Getting the ship back is their first job.")


func _karte(text: String) -> void:
	_tafel.text = tr(text)
	_knopf.text = tr("Continue")
	await _knopf.pressed
