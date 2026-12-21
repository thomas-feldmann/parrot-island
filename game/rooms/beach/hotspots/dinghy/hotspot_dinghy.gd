@tool
extends PopochiuHotspot

# Verb bei einem einfachen Linksklick.
var suggested_command := NineVerbCommands.Commands.OPEN


func on_look_at() -> void:
	await C.player.say("That's my dinghy. It looked larger while I was sinking.")


func on_open() -> void:
	await C.player.walk_to_clicked_blocking()
	if Globals.boot_offen:
		await C.player.say("Nothing left that I'd admit to owning.")
		return
	Globals.boot_offen = true
	await C.player.grab()
	await I.ShipBiscuit.add()
	await I.BrassPin.add()
	await C.player.say("One ship biscuit and a brass pin. Cargo secured.")
	Globals.speichern()


func on_pick_up() -> void:
	await on_open()


func _on_click() -> void:
	E.command_fallback()


func _on_right_click() -> void:
	E.command_fallback()


func _on_item_used(_item: PopochiuInventoryItem) -> void:
	await Globals.passt_nicht()
