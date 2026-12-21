extends Node
var n := 0
# Output folder for screenshots: environment variable PARROT_TEST_OUT, otherwise user://test/
var ZIEL := OS.get_environment("PARROT_TEST_OUT").path_join("") if OS.get_environment("PARROT_TEST_OUT") != "" else ProjectSettings.globalize_path("user://test/")
func _ready() -> void:
	DirAccess.make_dir_recursive_absolute(ZIEL)
	_los.call_deferred()
func warte(s: float) -> void: await get_tree().create_timer(s).timeout
func bild(t: String) -> void:
	await RenderingServer.frame_post_draw
	n += 1
	get_viewport().get_texture().get_image().save_png(ZIEL + "b_%02d_%s.png" % [n, t])
func klick(p: Vector2, knopf := MOUSE_BUTTON_LEFT) -> void:
	var q := get_viewport().get_final_transform() * p
	var m := InputEventMouseMotion.new(); m.position = q; m.global_position = q
	Input.warp_mouse(q)
	Input.parse_input_event(m)
	await warte(0.25)
	for d in [true, false]:
		var e := InputEventMouseButton.new(); e.button_index = knopf; e.pressed = d; e.position = q; e.global_position = q
		Input.parse_input_event(e)
		await warte(0.06)
func ruhe(max_s := 45.0) -> void:
	var still := 0.0; var t := 0.0
	while still < 0.7 and t < max_s:
		await warte(0.1); t += 0.1
		still = still + 0.1 if E.in_room and not G.is_blocked and not C.player.is_talking and not C.player.is_moving else 0.0
	if t >= max_s: print("PRÜF Zeitüberschreitung in ", R.current.script_name)
func tue(ziel: String, verb: int, ding: PopochiuInventoryItem = null) -> void:
	var z: PopochiuClickable = R.current.find_child(ziel, true, false)
	if ding:
		I.active = ding
		E.current_command = NineVerbCommands.Commands.USE
		print("PRÜF benutze ", ding.script_name, " mit ", ziel)
	else: E.current_command = verb
	E.clicked = z; z.last_click_button = MOUSE_BUTTON_LEFT
	if ding: await z.on_item_used(ding)
	else: await z.handle_command(MOUSE_BUTTON_LEFT)
	await ruhe()
func raum(name: String) -> void:
	var t := 0.0
	while (R.current.script_name != name or not E.in_room) and t < 15: await warte(0.1); t += 0.1
	await ruhe()
	print("PRÜF Raum ", R.current.script_name, " soll ", name)
func _los() -> void:
	await warte(2.0)
	Engine.time_scale = 2.5
	E.settings.auto_continue_text = true
	E.text_speed = 0.01
	Einstellungen.setze_sprache(OS.get_environment("PARROT_TEST_LANG") if OS.get_environment("PARROT_TEST_LANG") != "" else "de", false)
	R.current._baue_menue()
	await warte(0.3)
	await bild("titel")
	var b: Button = R.current.find_child("NewGame", true, false)
	for k in R.current.get_children():
		if k is CanvasLayer: b = k.find_child("NewGame", true, false) if k.find_child("NewGame", true, false) else b
	print("PRÜF Knopf ", b)
	await klick(b.global_position + b.size / 2) if b else R.goto_room("Beach")
	await warte(4.0); await bild("intro")
	# Play through the gallows prologue by pressing its Continue button on every card.
	var galgen_karten := 0
	for versuch in 200:
		var galgen := get_tree().get_first_node_in_group("galgen_intro")
		if galgen == null and galgen_karten > 0: break
		if galgen and is_instance_valid(galgen._knopf) and galgen._knopf.is_visible_in_tree():
			if galgen_karten == 0: await bild("galgen")
			galgen._knopf.pressed.emit(); galgen_karten += 1
		await warte(0.3)
	print("PRÜF Galgenkarten ", galgen_karten)
	await warte(6.0); await bild("polly")
	await raum("Beach")
	await klick(Vector2(300, 700)); await warte(0.4); await bild("boot_klick"); await ruhe()
	print("PRÜF Boot offen ", Globals.boot_offen, " Zwieback ", I.is_item_in_inventory("ShipBiscuit"))
	await bild("inventar")
	await klick(Vector2(1020, 300), MOUSE_BUTTON_RIGHT); await warte(0.8); await bild("glocke_ansehen"); await ruhe()
	var C9 := NineVerbCommands.Commands
	await klick(Vector2(1138, 997)); await warte(0.3); print("PRÜF aktiv ", I.active)
	await warte(0.3); await klick(Vector2(1262, 650)); await warte(0.4); await bild("zwieback_ente"); await warte(1.0); await ruhe()
	print("PRÜF Ente satt ", Globals.ente_satt)
	await tue("RopeNest", C9.PICK_UP)
	await tue("TideBell", 0, I.RopeLoop); print("PRÜF Glocke ", Globals.glocke_gelaeutet)
	await bild("strand_spaeter")
	# Verb im Feld anklicken, dann die Hütte
	await klick(Vector2(145, 978)); await klick(Vector2(1640, 340)); await raum("Hut"); await bild("huette")
	await tue("TideClock", 0, I.BrassPin)
	await tue("TideClock", C9.PULL)
	await tue("Cubby", C9.PICK_UP); print("PRÜF Schein ", I.is_item_in_inventory("ChannelPermit"))
	tue("Desk", 0, I.ChannelPermit); await warte(3.5); await bild("waerter"); await raum("Quay"); await bild("kai")
	for x in [["ChandleryDoor", "Chandlery", "RopeSpool"], ["MapShopDoor", "MapShop", "ChartTable"], ["BakeryDoor", "Bakery", "BrickOven"], ["LanternDoor", "LanternShop", "GlassGlobes"]]:
		tue(x[0], C9.OPEN); await raum(x[1])
		tue(x[2], C9.LOOK_AT); await warte(0.8); await bild(x[1]); await ruhe()
		if x[1] == "MapShop": tue("Globe", C9.LOOK_AT); await warte(0.8); await bild("globus"); await ruhe()
		tue("Exit", C9.OPEN); await raum("Quay")
	Einstellungen.logbuch_umschalten(); await warte(0.2); await bild("logbuch"); Einstellungen.logbuch_umschalten()
	tue("HutPath", C9.OPEN); await raum("Hut")
	tue("Desk", C9.TALK_TO)
	for i in 8:
		await warte(1.6); await bild("legende")
		if i == 2: await klick(Vector2(960, 1100)); print("PRÜF gesperrt ", G.is_blocked)
	for i in 400:
		if Globals.legende_gehoert: break
		await warte(0.1)
	await ruhe(); print("PRÜF Legende ", Globals.legende_gehoert, " Globus ", Globals.globus_gesehen)
	Einstellungen.logbuch_umschalten(); await warte(0.2); await bild("logbuch_ende"); Einstellungen.logbuch_umschalten()
	print("PRÜF Dock ", Globals.dock_bestaetigt, " Spielstand ", E.has_save())
	E.load_game(1); await warte(3); print("PRÜF geladen ", R.current.script_name, " ", Globals.dock_bestaetigt, " ", I.is_item_in_inventory("ChannelPermit"))
	await bild("geladen")
	print("PRÜF ENDE"); get_tree().quit()
