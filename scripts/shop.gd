class_name Shop
extends CanvasGroup


var _stats: PlayerStats
var _items: Array[ShopItem] 
var _rng = RandomNumberGenerator.new()

var selectedItems: Array[int]

@onready var _pdv_card: Button = %pdvCard
@onready var _itemContainer := $itemContainer
#@onready var _rate_card: Button = %rateCard
#@onready var _speed_card: Button = %speedCard

func setup(stats: PlayerStats)-> void:
	_stats = stats
		
	_items.append(ShopItem.new("+1 PDV", 2, "current_max_health", 1))
	_items.append(ShopItem.new("+1% TIRE", 1, "fire_rate", 1))
	_items.append(ShopItem.new("+1 VITESSE", 1, "speed", 1))

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _notification(what: int) -> void:
	match what:
		NOTIFICATION_PAUSED:
			# Reçu lorsque le jeu reprend
			print("shop closed")
			for n in _itemContainer.get_children():
				_itemContainer.remove_child(n)

		NOTIFICATION_UNPAUSED:
			# recu lorsque le jeu se met en pause
			refreshShop()
			


func _on_pdv_card_pressed() -> void:
	print("clic pdv")
	if _stats.spend_coin(2):
		_stats.current_max_health += 1


func _on_rate_card_pressed() -> void:
	print("clic rate")
	if _stats.spend_coin(1):
		_stats.fire_rate += 1


func _on_speed_card_pressed() -> void:
	print("clic speed")
	if _stats.spend_coin(1):
		_stats.speed += 1

func refreshShop() -> void:
	var btn: Button
	var item: ShopItem
	var item_rng: int
	selectedItems.clear()
	
	print("how many : " + str(_stats.item_in_shop))
	for i in range(_stats.item_in_shop):
		print("i : " + str(i))
		while true:
			item_rng = _rng.randf_range(0, _stats.item_in_shop)
			
			if selectedItems.count(item_rng) == 0:
				break;
				
		selectedItems.append(item_rng)
		item = _items[item_rng]
		btn = Button.new()
		btn.text = item.label
		btn.pressed.connect(func(): _on_shop_item_pressed(item))
		_itemContainer.add_child(btn)
			
	
func _on_shop_item_pressed(item: ShopItem):
	if _stats.spend_coin(item.cost):
		_stats[item.target] += item.bonus
