class_name StatItem
extends ShopItem

@export var target: String
@export var value: int

func _init(label_: String = "", cost_: int = 0, target_: String = "", value_: int = 0): 
	label = label_
	cost = cost_
	target = target_
	value = value_
