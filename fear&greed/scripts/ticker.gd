extends PanelContainer
class_name Ticker

@export var increment_count = 0
@export var original_value = 500.0
@export var growth_rate = 0.075
var stock_value = original_value:
	set(value):
		stock_value = max(0,value)
		if stock_value <= 0:
			value_crashed.emit()
			
@export var max_flux = 0.06
@export var min_flux = 0.04
@export var stock_name: String = "Agriculture"
@onready var price_label: Label = $PriceLabel
@onready var button: Button = $Button
var crashed: bool = false
var manipulated: bool = false

signal ticker_selected(ticker_node: Ticker)
signal value_crashed

func _ready() -> void:
	value_crashed.connect(_on_value_crashed)
	stock_value = original_value
	price_label.text = stock_name + ": " + str(int(stock_value))
	button.pressed.connect(_on_button_pressed)

func _on_timer_timeout() -> void:
	if(crashed == true):
		return
		
	var temp = stock_value
	var flux = randf_range(min_flux,max_flux)
	var signage = randi_range(-1,1)
	stock_value = int(stock_value + (original_value*flux*signage))

	if stock_value > temp:
		increment_count +=1
	elif stock_value < temp:
		increment_count -=1
	
	
	if increment_count == 2:
		price_label.modulate = Color.GREEN
		increment_count = 0
	elif increment_count == -2:
		price_label.modulate = Color.RED
		increment_count = 0 
		
	price_label.text = stock_name + ": " + str(stock_value)
	
func select() -> void:
	modulate = Color(1.2, 1.2, 1.2)
	
func deselect() -> void:
	# Reset the visual highlight back to normal
	modulate = Color(1, 1, 1)

func _on_button_pressed() -> void:
	ticker_selected.emit(self)
func change_text(text) -> void:
	price_label.text = text

func _on_value_crashed() -> void:
	crashed = true
	price_label.text = stock_name + ": CRASHED"
	price_label.modulate = Color.RED
