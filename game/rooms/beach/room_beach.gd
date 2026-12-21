@tool
extends PopochiuRoom

const Data := preload('room_beach_state.gd')

var state: Data = load("res://game/rooms/beach/room_beach.tres")


func _on_room_entered() -> void:
	var ente := R.get_prop("Duck")
	if Globals.ente_satt:
		ente.position = Vector2(1270, 520)
		ente.scale = Vector2(0.6, 0.6)
		ente.disable_clickable()
	if C.player.last_room == "Hut":
		C.player.position = Vector2(1608, 630)
		C.player.face_left()
	else:
		C.player.position = Vector2(711, 835)
		C.player.face_right()


func _on_room_transition_finished() -> void:
	if Globals.intro_gesehen:
		Globals.speichern()
		return
	Globals.intro_gesehen = true
	var galgen := preload("res://game/rooms/beach/galgen_intro.gd").new()
	add_child(galgen)
	await galgen.spielen()
	galgen.queue_free()
	await E.cutscene([
		C.player.queue_say("I made land. The gallows is taking a more leisurely approach."),
		Globals.polly_sagt.bind("Captain ashore! Hangman still at sea!"),
		Globals.polly_sagt.bind("Ducks. Nothing but ducks. Not one parrot on the whole beach."),
		C.player.queue_say("You've got me, Polly."),
		Globals.polly_sagt.bind("You don't even have feathers."),
		C.player.queue_say("A watch hut. Maybe its keeper knows which channel leads inland."),
	])
	await Globals.polly_sagt("Welcome ashore. Try the dinghy.")
	Globals.speichern()
