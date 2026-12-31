extends HBoxContainer

@export var num_decimal: int = 0

var _label: String:
	set(new): 
		_label = new
		$label.text = _label
		
var _value: float:
	set(new):
		_value = new
		$value.text = String.num(_value, num_decimal)
		
var _max: float:
	set(new):
		_max = new
		$max.text = _separator + String.num(_max, num_decimal)

var _separator: String:
	set(new):
		_separator = new
		$max.text = _separator + String.num(_max, num_decimal)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func initiate_only_value(label: String, value: float)-> void: 
	$label.set_process(true)
	$value.set_process(true)
	$max.set_process(false)
	
	_label = label
	_value = value
	
func initiate_with_max(label: String, value: float, max: float, separator: String = "/") -> void:
	$label.set_process(true)
	$value.set_process(true)
	$max.set_process(true)
	
	_label = label
	_value = value
	_max = max
	_separator = separator
	 
func initiate_only_max(max: float, separator: String = "/") -> void:
	$label.set_process(false)
	$value.set_process(false)
	$max.set_process(true)
	
	_max = max
	_separator = separator

func on_value_changed(value_: float, old_: float) -> void:
	_value = value_

func on_max_changed(value_: float, old_: float) -> void:
	_max = value_
