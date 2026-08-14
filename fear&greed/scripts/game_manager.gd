extends Node
const STOCK_POOL = ["Agriculture","Technology","Energy","Currency", "Mining"]
enum Game_State {NORMAL, PURSUED, BUSTED}
var current_state = Game_State.NORMAL

var money: int = 1000 #currently unused
var owned_stocks: Dictionary = {
	"Agriculture": 0,
	"Technology": 0,
	"Energy": 0,
	"Currency": 0,
	"Mining": 0
}
var contract_queue: Array[ContractData] = []
var active_contract: ContractData = null
var num_completed_contracts: int = 0

signal contract_updated(contract: ContractData)
signal contract_completed(contract: ContractData)
@onready var heat: ProgressBar = $Heat
var caught_times = 0
func _ready() -> void:
	$GameStateLabel.text = "Safe"
	
	generate_day_contracts()

func _process(delta: float) -> void:
	if(heat.value>0):
		if randf_range(0,100) < heat.value:
			current_state = Game_State.PURSUED
			$GameStateLabel.text = "Pursued"
			caught_times +=1
		if caught_times ==2:
			$GameStateLabel.text = "Busted"
			
		
		
func generate_day_contracts():
	contract_queue.clear()
	for i in range(3):
		var new_contract = ContractData.new()
		new_contract.contract_type = randi()%2
		new_contract.stock_name = STOCK_POOL[randi()%STOCK_POOL.size()]
		new_contract.target_amount = randi_range(5, 20)
		
		contract_queue.append(new_contract)
		print(contract_queue)
	
	advance_queue()

@onready var contract_placeholder: Label = $PanelContainer/ContractPlaceholder
func advance_queue() -> void:
	if contract_queue.size() > 0:
		active_contract = contract_queue.pop_front()
		contract_updated.emit(active_contract)
		print("New Active Contract: ", active_contract.stock_name, " Target: ", active_contract.target_amount)
		print(active_contract.contract_type)
		var contractThingy: String = ""
		match active_contract.contract_type:
			0:
				contractThingy = "Buy Contract"
			1: 
				contractThingy = "Sell Contract"
		contract_placeholder.text = contractThingy + ", " + active_contract.stock_name + ", " + str(active_contract.target_amount)
	else:
		active_contract = null
		contract_updated.emit(null)
		print("All Contracts Completed. Wait For Day To End.")
@onready var market: VBoxContainer = $"../Market"

func manipulate_market(stock: String, amount: int) -> void:
	pass

#The following was written with the assistance of AI.
func record_trade(type: ContractData.Type, stock: String, amount: int) -> void:
	if type == ContractData.Type.BUY:
		if money < ($"../Market".get_price(stock) * amount):
			print("Not enough money")
			return
		owned_stocks[stock] += amount
		money -= $"../Market".get_price(stock) * amount
		print(money)
	if type == ContractData.Type.SELL:
		if owned_stocks[stock] < amount:
			print("Not enough shares to sell!")
			return
		owned_stocks[stock] -= amount
		money += $"../Market".get_price(stock) * amount

	print("Inventory Updated: ", stock, " = ", owned_stocks[stock])

	if active_contract == null:
		return 
	if active_contract.contract_type== type and active_contract.stock_name == stock:
		active_contract.current_amount +=amount
		contract_updated.emit(active_contract)
		
		if active_contract.is_completed():
			num_completed_contracts +=1
			contract_completed.emit(active_contract)
			advance_queue()

# Call this from your "End Day" button
func can_end_day() -> bool:
	return num_completed_contracts >= 3

func _on_global_timer_timeout() -> void:
	pass # Replace with function body.
