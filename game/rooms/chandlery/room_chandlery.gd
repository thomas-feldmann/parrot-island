@tool
extends PopochiuRoom

const Data := preload('room_chandlery_state.gd')

var state: Data = load("res://game/rooms/chandlery/room_chandlery.tres")


func _on_room_entered() -> void:
	C.player.position = Vector2(270, 775)
	C.player.face_right()


func _on_room_transition_finished() -> void:
	Globals.speichern()
