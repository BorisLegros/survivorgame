class_name HudPlayer
extends CanvasGroup

var _stats : PlayerStats

@onready var _pdv_bar = %pdvLayout
@onready var _coin_bar = %coinLayout


func setup(stats: PlayerStats)-> void:
	_stats = stats
	
	# HUD settings
	_stats.health_changed.connect(_pdv_bar.on_value_changed)
	_stats.max_health_changed.connect(_pdv_bar.on_max_changed) 
	_pdv_bar.initiate_with_max("Pdv : ", _stats.current_health, _stats.current_max_health)
	
	_stats.coin_changed.connect(_coin_bar.on_value_changed)
	_stats.lvl_changed.connect(func(new_, xp_for_next): _coin_bar.on_max_changed(xp_for_next, new_))
	_coin_bar.initiate_with_max("Or : ", _stats.current_coin, _stats.get_next_level_total_xp_amount())
