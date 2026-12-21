@tool
extends PopochiuHotspot

# Verb bei einem einfachen Linksklick.
var suggested_command := NineVerbCommands.Commands.LOOK_AT


func on_look_at() -> void:
	await C.player.say("The rope broke above my head. Even the bell has standards.")


func on_pull() -> void:
	await on_look_at()


func _on_click() -> void:
	E.command_fallback()


func _on_right_click() -> void:
	E.command_fallback()


func _on_item_used(item: PopochiuInventoryItem) -> void:
	if item != I.RopeLoop:
		await Globals.passt_nicht()
		return
	I.active = null
	await C.player.walk_to_clicked_blocking()
	await C.player.grab()
	await I.RopeLoop.remove()
	Globals.glocke_gelaeutet = true
	await Globals.keeper_ruft("Three tugs? One will do. Come in before the tide changes again.")
	Globals.speichern()
