class_name ContractData extends Resource

enum Type { BUY, SELL}

@export var contract_type: Type
@export var stock_name: String
@export var target_amount: int
@export var current_amount: int = 0

func is_completed() -> bool:
	return current_amount >= target_amount
