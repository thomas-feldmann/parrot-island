@tool
extends PopochiuRoom

const Data := preload('room_lantern_shop_state.gd')

var state: Data = load("res://game/rooms/lantern_shop/room_lantern_shop.tres")


func _on_room_entered() -> void:
	C.player.position = Vector2(300, 790)
	C.player.face_right()


func _on_room_transition_finished() -> void:
	Globals.speichern()
