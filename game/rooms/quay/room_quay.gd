@tool
extends PopochiuRoom

const Data := preload('room_quay_state.gd')

var state: Data = load("res://game/rooms/quay/room_quay.tres")


func _on_room_entered() -> void:
	var tueren := {
		"Chandlery": "ChandleryDoor", "MapShop": "MapShopDoor",
		"Bakery": "BakeryDoor", "LanternShop": "LanternDoor",
	}
	if tueren.has(C.player.last_room):
		C.player.position = R.get_hotspot(tueren[C.player.last_room]).walk_to_point + Vector2(0, 18)
	else:
		C.player.position = Vector2(123, 813)
		C.player.face_right()


func _on_room_transition_finished() -> void:
	Globals.speichern()
