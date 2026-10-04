extends HBoxContainer

var _label: String:
	set(new): 
		_label = new
		$label.text = _label
		
var _value: float:
	set(new):
		_value = new
		$value.text = _value
		
var _max: float:
	set(new):
		_max = new
		$max.text = _separator + String.num(_max, 1)

var _separator: String:
	set(new):
		_separator = new
		$max.text = _separator + String.num(_max, 1)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func initiate(label: String, value: float, max: float, separator: String = "/") -> void:
	_label = label
	_value = value
	_max = max
	_separator = separator
	 
