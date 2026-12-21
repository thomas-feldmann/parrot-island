@tool
extends "res://addons/popochiu/engine/interfaces/i_character.gd"

# classes ----
const PCBarbara := preload("res://game/characters/barbara/character_barbara.gd")
const PCKeeper := preload("res://game/characters/keeper/character_keeper.gd")
# ---- classes

# nodes ----
var Barbara: PCBarbara : get = get_Barbara
var Keeper: PCKeeper : get = get_Keeper
# ---- nodes

# functions ----
func get_Barbara() -> PCBarbara: return get_runtime_character("Barbara")
func get_Keeper() -> PCKeeper: return get_runtime_character("Keeper")
# ---- functions

