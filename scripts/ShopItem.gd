class_name ShopItem
#extends BaseClass

var label: String
var cost: int
var target: String
var bonus: int

func _init(label_: String, cost_: int, target_: String, bonus_: int): 
	label = label_
	cost = cost_
	target = target_
	bonus = bonus_
