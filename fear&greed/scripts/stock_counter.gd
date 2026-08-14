extends VBoxContainer
@onready var GameManager: Node = $"../GameManager"

@onready var agriculture_stocks: Label = $"Agriculture Stocks"
@onready var technology_stocks: Label = $"Technology Stocks"
@onready var energy_stocks: Label = $"Energy Stocks"
@onready var currency_stocks: Label = $"Currency Stocks"
@onready var mining_stocks: Label = $"Mining Stocks"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Money.text = "Funds: " +str(GameManager.money)
	agriculture_stocks.text = "Owned Agricultural Stocks: " + str(GameManager.owned_stocks["Agriculture"])
	technology_stocks.text = "Owned Technology Stocks: " + str(GameManager.owned_stocks["Technology"])
	energy_stocks.text = "Owned Energy Stocks: " + str(GameManager.owned_stocks["Energy"])
	currency_stocks.text = "Owned Currency Stocks: " + str(GameManager.owned_stocks["Currency"])
	mining_stocks.text = "Owned Mining Stocks: " + str(GameManager.owned_stocks["Mining"])
	
