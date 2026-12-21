@tool
extends "res://addons/popochiu/engine/interfaces/i_room.gd"

# classes ----
const PRTitle := preload("res://game/rooms/title/room_title.gd")
const PRBeach := preload("res://game/rooms/beach/room_beach.gd")
const PRHut := preload("res://game/rooms/hut/room_hut.gd")
const PRQuay := preload("res://game/rooms/quay/room_quay.gd")
const PRChandlery := preload("res://game/rooms/chandlery/room_chandlery.gd")
const PRMapShop := preload("res://game/rooms/map_shop/room_map_shop.gd")
const PRBakery := preload("res://game/rooms/bakery/room_bakery.gd")
const PRLanternShop := preload("res://game/rooms/lantern_shop/room_lantern_shop.gd")
# ---- classes

# nodes ----
var Title: PRTitle : get = get_Title
var Beach: PRBeach : get = get_Beach
var Hut: PRHut : get = get_Hut
var Quay: PRQuay : get = get_Quay
var Chandlery: PRChandlery : get = get_Chandlery
var MapShop: PRMapShop : get = get_MapShop
var Bakery: PRBakery : get = get_Bakery
var LanternShop: PRLanternShop : get = get_LanternShop
# ---- nodes

# functions ----
func get_Title() -> PRTitle: return get_runtime_room("Title")
func get_Beach() -> PRBeach: return get_runtime_room("Beach")
func get_Hut() -> PRHut: return get_runtime_room("Hut")
func get_Quay() -> PRQuay: return get_runtime_room("Quay")
func get_Chandlery() -> PRChandlery: return get_runtime_room("Chandlery")
func get_MapShop() -> PRMapShop: return get_runtime_room("MapShop")
func get_Bakery() -> PRBakery: return get_runtime_room("Bakery")
func get_LanternShop() -> PRLanternShop: return get_runtime_room("LanternShop")
# ---- functions

