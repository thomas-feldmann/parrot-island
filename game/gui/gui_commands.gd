extends NineVerbCommands
## Links führt das vorgeschlagene Verb aus, rechts sieht sich Barbara den Gegenstand an.


func walk_to() -> void:
	I.active = null
	var ziel := E.clicked
	if not ziel or ziel.get("suggested_command") == null:
		C.player.walk_to_clicked()
		return
	if ziel.last_click_button == MOUSE_BUTTON_RIGHT:
		E.current_command = Commands.LOOK_AT
	else:
		E.current_command = ziel.suggested_command
	ziel.handle_command(MOUSE_BUTTON_LEFT)


func open() -> void:
	await C.player.say("That won't move.")


func close() -> void:
	await open()


func push() -> void:
	await open()


func pull() -> void:
	await open()


func pick_up() -> void:
	await C.player.say("I'll leave it where it is.")


func look_at() -> void:
	if I.clicked and not E.clicked:
		await C.player.say(I.clicked.description)
	else:
		await C.player.say("There's nothing unusual about it.")


func talk_to() -> void:
	await C.player.say("I can hear the tide thinking, at least.")


func use_item_on(item: PopochiuInventoryItem, target: Node) -> void:
	await target.on_item_used(item)


func give_item_to(item: PopochiuInventoryItem, target: Node) -> void:
	await target.on_item_used(item)


func _give_or_use(callback: Callable) -> void:
	if not I.active and not I.clicked:
		await C.player.say("There's nothing unusual about it.")
		return
	await super(callback)
