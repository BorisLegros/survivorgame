class_name Shop
extends CanvasGroup


var _stats : PlayerStats

#@onready var _pdv_card: Button = %pdvCard
#@onready var _rate_card: Button = %rateCard
#@onready var _speed_card: Button = %speedCard


func setup(stats: PlayerStats)-> void:
	_stats = stats

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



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
