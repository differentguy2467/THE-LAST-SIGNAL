extends Node

var return_to_house: bool = false
var entering_house: bool = false
var return_to_tower: bool = false
var entering_tower:bool = false
var return_to_castle: bool = false
var entering_castle: bool = false
var inventory: Dictionary = {}
var equipped_item: String = ""

signal inventory_changed

func add_item(item_id: String, amount: int = 1):
	inventory[item_id] = inventory.get(item_id, 0) + amount
	inventory_changed.emit()
	
func has_item(item_id: String) -> bool:
	return inventory.get(item_id, 0) > 0
	
func remove_item(item_id: String, amount: int = 1):
	if amount <= 0:
		return
		
	if not has_item(item_id):
		return
		
	inventory[item_id] -= amount
	
	if inventory[item_id] <= 0:
		inventory.erase(item_id)
		
	inventory_changed.emit()
	
