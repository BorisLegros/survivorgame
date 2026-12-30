class_name PlayerInventory
extends Resource 

signal max_size_changed(current, old)
signal item_added(item)

@export var MAX_SIZE: int = 9

var _inventory: Dictionary[StringName, StackItem] = {}



var current_max_size: int = MAX_SIZE:
	set(new_):
		max_size_changed.emit(new_, current_max_size)
		current_max_size = new_
		
var current_size: int:
	get(): return _inventory.size()





func get_item_by_count(index: int)->StackItem:
	if index >= 0 && index > current_size:
		return null
	
	return _inventory.values()[index]

func can_add_item(item: StackItem)->bool:
	return true if _inventory.has(item.id) else _inventory.size() < current_max_size

func add_item(item: StackItem):
	if _inventory.has(item.id):
		_inventory[item.id].stack += item.stack
	else:
		var ee = item.duplicate()
		var dd = item.duplicate(true)
		_inventory[item.id] = item.duplicate()
	
	item_added.emit(item)
