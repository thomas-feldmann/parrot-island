extends Node
## Spielstand der Geschichte und gemeinsame Hilfen. Popochiu speichert die Variablen hier automatisch.

const SPEICHERPLATZ := 1
const POLLY_FARBE := Color("b8ffa0")
const KEEPER_FARBE := Color("c8e8ff")

# ---- Kapitel 1: Die falsche Flut ----
var intro_gesehen := false
var boot_offen := false
var ente_satt := false
var schlinge_genommen := false
var glocke_gelaeutet := false
var uhr_repariert := false
var ebbe := false
var schein_genommen := false
var schein_abgegeben := false
# ---- Laternenkai ----
var auftrag_gesehen := false
var karte_gesehen := false
var dock_bestaetigt := false
# ---- Die Papageieninsel: Polly ist einsam und möchte zu anderen Papageien ----
var globus_gesehen := false
var legende_gehoert := false


func speichern() -> void:
	Einstellungen.stilles_speichern = true
	E.save_game(SPEICHERPLATZ, tr("Lantern Quay") if schein_abgegeben else tr("The False Tide"))


## Lässt jemanden sprechen, der keine eigene Figur im Raum hat. [param ort] liegt im Raum.
func stimme(text: String, farbe: Color, ort: Vector2) -> void:
	var figur := C.player
	var alte_farbe := figur.text_color
	figur.text_color = farbe
	figur.talk_animation = "idle"
	figur.dialog_pos_override = ort - figur.position
	await figur.say(text)
	figur.text_color = alte_farbe
	figur.talk_animation = "talk"
	figur.dialog_pos_override = Vector2.INF


func polly_sagt(text: String) -> void:
	await stimme(text, POLLY_FARBE, C.player.position + Vector2(40, -250))


func keeper_ruft(text: String) -> void:
	await stimme(text, KEEPER_FARBE, Vector2(1500, 250))


func passt_nicht() -> void:
	I.active = null
	await C.player.say("No, that doesn't seem to fit.")


## Pollys Hinweis zum aktuellen Rätsel.
func hinweis() -> String:
	if dock_bestaetigt: return "Dock Three at dawn. And then Parrot Island!"
	if auftrag_gesehen and karte_gesehen: return "We've got the towline order and the marked chart. Tell the keeper what we found."
	if auftrag_gesehen: return "Try the chart shop. See where the towline order was sent."
	if karte_gesehen: return "Try the chandlery. Its towline order might tell us whose ship went there."
	if schein_abgegeben: return "Look at the rope spool in the chandlery and the chart table in the chart shop."
	if schein_genommen: return "Permit! Show it to the keeper at the desk."
	if ebbe: return "Low tide! Look in the dispatch cubby."
	if uhr_repariert: return "Pull the clock's hand down to low tide."
	if glocke_gelaeutet: return "The clock has a pin-shaped hole. Try the brass pin."
	if schlinge_genommen: return "Extend the bell rope with that loop."
	if ente_satt: return "The duck left. Search the rope nest."
	if boot_offen: return "The duck looks hungry. So do I."
	return "Check the dinghy. You do pack biscuits, don't you?"
