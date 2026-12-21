@tool
extends "res://addons/popochiu/engine/interfaces/i_inventory.gd"

# classes ----
const PIIShipBiscuit := preload("res://game/inventory_items/ship_biscuit/inventory_item_ship_biscuit.gd")
const PIIBrassPin := preload("res://game/inventory_items/brass_pin/inventory_item_brass_pin.gd")
const PIIRopeLoop := preload("res://game/inventory_items/rope_loop/inventory_item_rope_loop.gd")
const PIIChannelPermit := preload("res://game/inventory_items/channel_permit/inventory_item_channel_permit.gd")
# ---- classes

# nodes ----
var ShipBiscuit: PIIShipBiscuit : get = get_ShipBiscuit
var BrassPin: PIIBrassPin : get = get_BrassPin
var RopeLoop: PIIRopeLoop : get = get_RopeLoop
var ChannelPermit: PIIChannelPermit : get = get_ChannelPermit
# ---- nodes

# functions ----
func get_ShipBiscuit() -> PIIShipBiscuit: return get_item_instance("ShipBiscuit")
func get_BrassPin() -> PIIBrassPin: return get_item_instance("BrassPin")
func get_RopeLoop() -> PIIRopeLoop: return get_item_instance("RopeLoop")
func get_ChannelPermit() -> PIIChannelPermit: return get_item_instance("ChannelPermit")
# ---- functions

