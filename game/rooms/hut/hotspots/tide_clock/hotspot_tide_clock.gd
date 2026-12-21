@tool
extends PopochiuHotspot

# Verb bei einem einfachen Linksklick.
var suggested_command := NineVerbCommands.Commands.LOOK_AT


func on_look_at() -> void:
	if Globals.uhr_repariert:
		await C.player.say("The pin holds. I can move the hand to low tide now.")
	else:
		await C.player.say("The tide clock is missing a short brass pin.")


func on_pull() -> void:
	if not Globals.uhr_repariert:
		await on_look_at()
		return
	await C.player.walk_to_clicked_blocking()
	await C.player.grab()
	Globals.ebbe = true
	await C.player.say("The hand clicks to low tide. Something moves in the cubby.")
	Globals.speichern()


func on_push() -> void:
	await on_pull()


func _on_click() -> void:
	E.command_fallback()


func _on_right_click() -> void:
	E.command_fallback()


func _on_item_used(item: PopochiuInventoryItem) -> void:
	if item != I.BrassPin:
		await Globals.passt_nicht()
		return
	I.active = null
	await C.player.walk_to_clicked_blocking()
	await C.player.grab()
	await I.BrassPin.remove()
	Globals.uhr_repariert = true
	await C.player.say("It fits. Now I can pull the hand round to low tide.")
	Globals.speichern()
