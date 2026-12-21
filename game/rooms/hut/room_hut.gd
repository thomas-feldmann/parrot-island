@tool
extends PopochiuRoom

const Data := preload('room_hut_state.gd')

var state: Data = load("res://game/rooms/hut/room_hut.tres")


func _on_room_entered() -> void:
	if C.player.last_room == "Quay":
		C.player.position = Vector2(1605, 845)
		C.player.face_left()
	else:
		C.player.position = Vector2(264, 845)
		C.player.face_right()


func _on_room_transition_finished() -> void:
	Globals.speichern()
