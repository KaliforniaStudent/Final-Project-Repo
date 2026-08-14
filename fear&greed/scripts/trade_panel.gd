extends HBoxContainer

@onready var buy: Button = $Buy
@onready var sell: Button = $Sell
@onready var increase: Button = $Increase
@onready var decrease: Button = $Decrease

@onready var market: VBoxContainer = $"../Market"
var selected_stock_name: String = ""
var trade_quantity: int = 5 #We'll figure this out later, just hardcoding this

#AI Assisted Code
func _ready() -> void:
	market.active_stock_changed.connect(_on_market_stock_changed)
	buy.pressed.connect(_on_buy_pressed)
	sell.pressed.connect(_on_sell_pressed)
	increase.pressed.connect(_on_increase_pressed)
	decrease.pressed.connect(_on_decrease_pressed)
	buy.disabled = true
	sell.disabled = true
	

func _on_market_stock_changed(stock_name: String) -> void:
	selected_stock_name = stock_name
	var has_selection = (stock_name != "")
	buy.disabled = !has_selection
	sell.disabled = !has_selection
	
@onready var heat: ProgressBar = $"../GameManager/Heat"

func _on_buy_pressed() -> void:
	if selected_stock_name != "":
		$"../GameManager".record_trade(ContractData.Type.BUY, selected_stock_name, trade_quantity)

func _on_sell_pressed() -> void:
	if selected_stock_name != "":
		$"../GameManager".record_trade(ContractData.Type.SELL, selected_stock_name, trade_quantity)
		
func _on_increase_pressed() -> void:
	heat.value = heat.value + 10 + (heat.value * 0.15)
	market.manipulate_price(selected_stock_name,true)
	
func _on_decrease_pressed() -> void:
	heat.value = heat.value + 10
	heat.decay_rate *= 0.5
	market.manipulate_price(selected_stock_name,false)
	
