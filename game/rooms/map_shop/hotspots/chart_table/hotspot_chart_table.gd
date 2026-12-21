@tool
extends PopochiuHotspot

# Verb bei einem einfachen Linksklick.
var suggested_command := NineVerbCommands.Commands.LOOK_AT


func on_look_at() -> void:
	Globals.karte_gesehen = true
	await C.player.say("A route runs from the quay to an unnumbered dry dock. Three drops mark the end.")
	Globals.speichern()


func _on_click() -> void:
	E.command_fallback()


func _on_right_click() -> void:
	E.command_fallback()


func _on_item_used(_item: PopochiuInventoryItem) -> void:
	await Globals.passt_nicht()
