extends Panel

#AI assisted code
# Node helper class for the BST
class BSTNode:
	var value: int
	var left: BSTNode = null
	var right: BSTNode = null

	func _init(val: int):
		value = val

# Color definitions
const COLOR_LEFT = Color(0.2, 0.4, 0.9)   # Blue when traversing left
const COLOR_RIGHT = Color(0.9, 0.2, 0.2)  # Red when traversing right
const COLOR_DEFAULT = Color(0.2, 0.2, 0.2) # Neutral dark gray

# How long the panel stays on a color at each step (in seconds)
const HOLD_DURATION: float = 10.0

var root: BSTNode = null

func _ready() -> void:
	# Set an initial default background color
	_set_panel_color(COLOR_DEFAULT)

	# 1. Build the tree with numbers 0 to 9 (shuffled for a balanced structure)
	var numbers = [5, 2, 8, 0, 3, 7, 9, 1, 4, 6]
	for num in numbers:
		insert(num)

	# 2. Start the asynchronous visual traversal
	print("Starting visual In-Order Traversal...")
	await animate_in_order(root, "START")
	print("Traversal finished!")
	_set_panel_color(COLOR_DEFAULT)

# --- BST Insertion logic ---
func insert(val: int) -> void:
	if root == null:
		root = BSTNode.new(val)
	else:
		_insert_recursive(root, val)

func _insert_recursive(current: BSTNode, val: int) -> void:
	if val < current.value:
		if current.left == null:
			current.left = BSTNode.new(val)
		else:
			_insert_recursive(current.left, val)
	elif val > current.value:
		if current.right == null:
			current.right = BSTNode.new(val)
		else:
			_insert_recursive(current.right, val)

# --- Asynchronous In-Order Traversal with Color Flash ---
func animate_in_order(node: BSTNode, direction: String) -> void:
	if node == null:
		return

	# Set color based on the direction taken to reach this branch/node
	if direction == "LEFT":
		print("Going LEFT -> Node ", node.value, " (Turning Blue)")
		_set_panel_color(COLOR_LEFT)
		await get_tree().create_timer(HOLD_DURATION).timeout
	elif direction == "RIGHT":
		print("Going RIGHT -> Node ", node.value, " (Turning Red)")
		_set_panel_color(COLOR_RIGHT)
		await get_tree().create_timer(HOLD_DURATION).timeout

	# 1. Recurse Left
	await animate_in_order(node.left, "LEFT")

	# 2. Visit Current Node
	print("--> Visiting Node Value: ", node.value)

	# 3. Recurse Right
	await animate_in_order(node.right, "RIGHT")

# --- UI Color Helper ---
func _set_panel_color(color: Color) -> void:
	var stylebox := StyleBoxFlat.new()
	stylebox.bg_color = color
	add_theme_stylebox_override("panel", stylebox)
