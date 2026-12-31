class_name ShopNode
extends CanvasGroup


var _stats: PlayerStats
var _inventory: PlayerInventory
var _items: Array[ShopItem] 

var selectedItems: Array[int]

@onready var _itemContainer := $itemContainer

func setup(stats: PlayerStats, inventory: PlayerInventory)-> void:
	_stats = stats
	_inventory = inventory
		
	# Liste des items disponibles
	_items.append(StatItem.new("+1 PDV", 2, "current_max_health", 1))
	_items.append(StatItem.new("+1% TIRE", 1, "fire_rate", 1))
	_items.append(StatItem.new("+1 VITESSE", 1, "speed", 1))
	_items.append(StatItem.new("+1 RANGE", 1, "current_pickup_range", 1))
	
	_items.append(StackItem.new("Lanceur", 10, 1, "gun_in"))
	_items.append(StackItem.new("Canon", 15, 1, "gun_out"))
	_items.append(StackItem.new("Rail", 20, 4, "rail"))
	_items.append(StackItem.new("Mod Gros", 30, 1, "mod_gros"))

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
				n.queue_free()

		NOTIFICATION_UNPAUSED:
			# recu lorsque le jeu se met en pause
			refreshShop()
			




func refreshShop() -> void:
	var btn: Button
	var item: ShopItem
	
	# select randomly items in pool
	selectedItems.clear()
	selectedItems.assign(range(_items.size()))
	selectedItems.shuffle()
	selectedItems.resize(mini(selectedItems.size(), _stats.item_in_shop))
	
	
	for i in selectedItems:
				
		item = _items[i]
		btn = Button.new()
		btn.text = "%s (x%s)\n(%s)" % [item.label, item.stack, item.cost] if item is StackItem else "%s\n(%s)" % [item.label, item.cost]
		btn.pressed.connect(_on_shop_item_pressed.bind(item))
		_itemContainer.add_child(btn)


func _on_shop_item_pressed(item: ShopItem)->bool:
	if item is StatItem:
		return buy_stat_item(item)
	if item is StackItem:
		return buy_stack_item(item)
		
	assert(false, "Type d'offre non géré : %s" % item)
	return false

func buy_stat_item(item: StatItem)->bool:
	if not _stats.spend_coin(item.cost):
		return false
		
	_stats.improve_stat(item.target, item.value)
	return true
	
func buy_stack_item(item: StackItem)->bool:
	if not _inventory.can_add_item(item):
		return false
	if not _stats.spend_coin(item.cost):
		return false
		
	_inventory.add_item(item)
	return true
