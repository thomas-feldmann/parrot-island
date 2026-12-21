@tool
extends PopochiuHotspot

# Verb bei einem einfachen Linksklick.
var suggested_command := NineVerbCommands.Commands.LOOK_AT


func on_look_at() -> void:
	if Globals.legende_gehoert:
		await E.queue([
			C.player.queue_say("A tiny parrot in the middle of nowhere. That must be Parrot Island."),
			Globals.polly_sagt.bind("Nowhere looks lovely."),
		])
		return
	if Globals.globus_gesehen:
		await C.player.say("The scratched parrot is still the only thing out there.")
		return
	Globals.globus_gesehen = true
	await E.queue([
		C.player.queue_say("Someone has scratched a tiny parrot into the empty sea. No name, no bearings."),
		Globals.polly_sagt.bind("A parrot? Out there?"),
		C.player.queue_say("It could just be a scratch, Polly."),
		Globals.polly_sagt.bind("Scratches don't have beaks."),
	])


func _on_click() -> void:
	E.command_fallback()


func _on_right_click() -> void:
	E.command_fallback()


func _on_item_used(_item: PopochiuInventoryItem) -> void:
	await Globals.passt_nicht()
