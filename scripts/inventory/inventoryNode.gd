class_name InventoryNode
extends CanvasGroup

@export var btn_size: Vector2 = Vector2(75, 75)
@export var length: int = 10


var _inventory: PlayerInventory

@onready var _grid_container := $inventoryGrid

func setup(inventory: PlayerInventory)-> void:
	_inventory = inventory
	inventory.item_added.connect(_on_item_added)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_grid_container.columns = length
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _notification(what: int) -> void:
	match what:
		NOTIFICATION_PAUSED:
			# Reçu lorsque le jeu reprend
			print("shop closed")
			clear_grid()

		NOTIFICATION_UNPAUSED:
			# recu lorsque le jeu se met en pause
			refresh_grid()
			

func clear_grid(): 
	for n in _grid_container.get_children():
		_grid_container.remove_child(n)
		n.queue_free()

func refresh_grid() -> void:
	var current_size = _inventory.current_size
	var max_size = _inventory.current_max_size
	
	clear_grid()
	
	for i in current_size:
		init_button(_inventory.get_item_by_count(i)) 

	for i in range(max_size - current_size): 
		init_button(StackItem.new())
		

func init_button(item: StackItem)->Button:
	var rtn := Button.new()
	
	rtn.text = "%s\n(x%s)" % [item.label, item.stack] if item.stack > 1 else item.label
	rtn.custom_minimum_size = btn_size
	#rtn.pressed.connect(func(): _on_shop_item_pressed(item))
	_grid_container.add_child(rtn)
	
	return rtn

func _on_item_added(_item: StackItem):
	refresh_grid()
