@tool
extends PopochiuHotspot

# Verb bei einem einfachen Linksklick.
var suggested_command := NineVerbCommands.Commands.OPEN


func on_look_at() -> void:
	await C.player.say("I can go through here.")


func on_open() -> void:
	await C.player.walk_to_clicked_blocking()
	R.goto_room("LanternShop")


func _on_click() -> void:
	E.command_fallback()


func _on_right_click() -> void:
	E.command_fallback()


func _on_item_used(_item: PopochiuInventoryItem) -> void:
	await Globals.passt_nicht()
