@tool
extends PopochiuRoom

const Data := preload('room_map_shop_state.gd')

var state: Data = load("res://game/rooms/map_shop/room_map_shop.tres")


func _on_room_entered() -> void:
	C.player.position = Vector2(270, 775)
	C.player.face_right()


func _on_room_transition_finished() -> void:
	Globals.speichern()
