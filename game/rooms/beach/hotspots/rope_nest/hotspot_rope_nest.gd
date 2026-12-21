@tool
extends PopochiuHotspot

# Verb bei einem einfachen Linksklick.
var suggested_command := NineVerbCommands.Commands.LOOK_AT


func on_look_at() -> void:
	if Globals.ente_satt and not Globals.schlinge_genommen:
		await C.player.say("A loop of sound rope. The rest is elegantly useless.")
	elif not Globals.ente_satt:
		await C.player.say("A duck has taken custody of the good rope.")
	else:
		await C.player.say("There's nothing unusual about it.")


func on_pick_up() -> void:
	await C.player.walk_to_clicked_blocking()
	if not Globals.ente_satt:
		await C.player.say("I prefer my fingers unpecked.")
	elif Globals.schlinge_genommen:
		await C.player.say("I'll leave it where it is.")
	else:
		Globals.schlinge_genommen = true
		await C.player.grab()
		await I.RopeLoop.add()
		await C.player.say("A rope loop. A simple solution almost never disappoints.")
		Globals.speichern()


func _on_click() -> void:
	E.command_fallback()


func _on_right_click() -> void:
	E.command_fallback()


func _on_item_used(_item: PopochiuInventoryItem) -> void:
	await Globals.passt_nicht()
