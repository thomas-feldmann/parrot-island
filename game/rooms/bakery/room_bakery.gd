@tool
extends PopochiuRoom

const Data := preload('room_bakery_state.gd')

var state: Data = load("res://game/rooms/bakery/room_bakery.tres")


func _on_room_entered() -> void:
	C.player.position = Vector2(290, 780)
	C.player.face_right()


func _on_room_transition_finished() -> void:
	Globals.speichern()
