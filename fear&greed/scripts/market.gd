extends VBoxContainer
#This code was assisted with the help of AI.
var current_selected_ticker = null
signal active_stock_changed(stock_name: String)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for child in self.get_children():
		if child is Ticker:
			child.ticker_selected.connect(_on_ticker_selected)

func _on_ticker_selected(new_ticker: Ticker) -> void:
	if current_selected_ticker == new_ticker:
		current_selected_ticker.deselect()
		current_selected_ticker = null
		active_stock_changed.emit("")
		return

	if current_selected_ticker != null:
		current_selected_ticker.deselect()

	current_selected_ticker = new_ticker
	current_selected_ticker.select()
	
	active_stock_changed.emit(current_selected_ticker.stock_name)
	print("Current selected stock is now: ", current_selected_ticker.stock_name)

#Getters
func get_price(stock_name: String) -> int:
	match stock_name:
		"Agriculture":
			return self.agriculture_getter()
		"Technology":
			return self.technology_getter()
		"Energy":
			return self.energy_getter()
		"Currency":
			return self.currency_getter()
		"Mining":
			return self.mining_getter()
	return 0
	
func manipulate_price(stock_name: String, increase: bool) -> void:
	if increase == true:
		match stock_name:
			"Agriculture":
				$Agri.stock_value *= 1.2
			"Technology":
				$Tech.stock_value*= 1.2
			"Energy":
				$Enrg.stock_value*= 1.2
			"Currency":
				$Crncy.stock_value*= 1.2
			"Mining":
				$Ming.stock_value*= 1.2
#$Agri.change_text(scuffed_change)
#$Tech
#$Enrg
#$Crncy
#$Ming
	if increase == false:
		match stock_name:
			"Agriculture":
				$Agri.stock_value *= 0.9
			"Technology":
				$Tech.stock_value*= 0.9
			"Energy":
				$Enrg.stock_value*= 0.9
			"Currency":
				$Crncy.stock_value*= 0.9
			"Mining":
				$Ming.stock_value*= 0.9

func agriculture_getter() -> int:
	return $Agri.stock_value
func technology_getter() -> int:
	return $Tech.stock_value
func energy_getter() -> int:
	return $Enrg.stock_value
func currency_getter() -> int:
	return $Crncy.stock_value
func mining_getter() -> int:
	return $Ming.stock_value
