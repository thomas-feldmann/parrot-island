@tool
extends PopochiuHotspot

# Verb bei einem einfachen Linksklick.
var suggested_command := NineVerbCommands.Commands.TALK_TO


func on_look_at() -> void:
	if Globals.schein_abgegeben:
		await C.player.say("The keeper knows the quay. I should tell him what I found.")
	else:
		await on_talk_to()


func on_talk_to() -> void:
	if not Globals.schein_abgegeben:
		await C.Keeper.say("The channel opens at low tide. Show me its permit and I'll show you the way.")
	elif not (Globals.auftrag_gesehen and Globals.karte_gesehen):
		await C.Keeper.say("The towline order tells us which ship moved. The chart tells us where. Have a look at both.")
	else:
		Globals.dock_bestaetigt = true
		await C.Keeper.say("Three drops means Dock Three. That's where they took your ship. The yard opens at dawn.")
		if not Globals.legende_gehoert:
			await _legende()
		Globals.speichern()


## Der Strandwart erzählt von der Papageieninsel, Pollys großem Ziel.
func _legende() -> void:
	var szene: Array = [
		C.Keeper.queue_say("That's the first parrot I've seen here in thirty years."),
		Globals.polly_sagt.bind("Here? So there are others somewhere else?"),
		C.Keeper.queue_say("Sailors tell of Parrot Island. So many parrots in the trees that you can't see the leaves. No chart shows it."),
		C.Keeper.queue_say("No captain has ever found it. The old hands say only a parrot can."),
		Globals.polly_sagt.bind("Captain? I would like to go there. Very much."),
		C.player.queue_say("First we get our ship back, Polly. Then we look for your island."),
	]
	if Globals.globus_gesehen:
		szene.insert(3, C.player.queue_say("Someone scratched a tiny parrot into the globe at the map shop."))
	# queue() sperrt die Bedienung, bis das Gespräch zu Ende ist.
	await E.queue(szene)
	Globals.legende_gehoert = true


func _on_click() -> void:
	E.command_fallback()


func _on_right_click() -> void:
	E.command_fallback()


func _on_item_used(item: PopochiuInventoryItem) -> void:
	if item != I.ChannelPermit:
		await Globals.passt_nicht()
		return
	I.active = null
	await C.player.walk_to_clicked_blocking()
	if Globals.schein_abgegeben:
		await on_talk_to()
		return
	await C.player.grab()
	Globals.schein_abgegeben = true
	await C.Keeper.say("Keep the buoy on your right and follow the fireflies. Welcome to Duck Island.")
	await Globals.polly_sagt("Look at the rope spool in the chandlery and the chart table in the chart shop.")
	R.goto_room("Quay")
