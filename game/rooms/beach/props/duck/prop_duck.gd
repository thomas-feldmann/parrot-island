@tool
extends PopochiuProp

# Verb bei einem einfachen Linksklick.
var suggested_command := NineVerbCommands.Commands.TALK_TO


func on_look_at() -> void:
	await C.player.say("It watches my pockets with the focus of a customs officer.")


func on_talk_to() -> void:
	await Globals.stimme("Quack.", Color.WHITE, global_position)


func on_pick_up() -> void:
	await C.player.say("I prefer my fingers unpecked.")


func _on_item_used(item: PopochiuInventoryItem) -> void:
	if item != I.ShipBiscuit:
		await Globals.passt_nicht()
		return
	I.active = null
	await C.player.walk_to_clicked_blocking()
	await C.player.grab()
	await I.ShipBiscuit.remove()
	Globals.ente_satt = true
	disable_clickable()
	var weg := create_tween()
	weg.tween_property(self, "position", Vector2(1270, 520), 1.6)
	weg.parallel().tween_property(self, "scale", Vector2(0.6, 0.6), 1.6)
	await weg.finished
	await C.player.say("It took the biscuit and left. My first successful negotiation.")
	Globals.speichern()


func _on_click() -> void:
	E.command_fallback()


func _on_right_click() -> void:
	E.command_fallback()
