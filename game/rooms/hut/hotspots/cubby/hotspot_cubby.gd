@tool
extends PopochiuHotspot

# Verb bei einem einfachen Linksklick.
var suggested_command := NineVerbCommands.Commands.LOOK_AT


func on_look_at() -> void:
	if Globals.ebbe and not Globals.schein_genommen:
		await C.player.say("A folded permit slid into the lower slot.")
	elif not Globals.ebbe:
		await C.player.say("The low-water dispatch has a little mechanical lock.")
	else:
		await C.player.say("There's nothing unusual about it.")


func on_pick_up() -> void:
	await C.player.walk_to_clicked_blocking()
	if not Globals.ebbe:
		await C.player.say("The low-water slot is shut.")
	elif Globals.schein_genommen:
		await C.player.say("I'll leave it where it is.")
	else:
		Globals.schein_genommen = true
		await C.player.grab()
		await I.ChannelPermit.add()
		await C.player.say("One channel permit, issued by the sea and filed by a clock.")
		Globals.speichern()


func on_open() -> void:
	await on_look_at()


func _on_click() -> void:
	E.command_fallback()


func _on_right_click() -> void:
	E.command_fallback()


func _on_item_used(_item: PopochiuInventoryItem) -> void:
	await Globals.passt_nicht()
