class_name StackItem
extends ShopItem 

@export var id: StringName
@export var stack: int

func _init(label_: String = "", cost_: int = 0, how_many_: int = 0, id_: String = "empty"): 
	label = label_
	cost = cost_
	stack = how_many_
	id = StringName(id_)

#func on_buy(: PlayerStats)->void:
