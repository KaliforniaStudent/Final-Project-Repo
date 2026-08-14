#AI assisted code
class_name BinarySearchTree
extends RefCounted

# Node helper class
class BSTNode:
	var value
	var left: BSTNode = null
	var right: BSTNode = null

	func _init(val):
		value = val

var root: BSTNode = null

# Insert a new value into the tree
func insert(val) -> void:
	if root == null:
		root = BSTNode.new(val)
	else:
		_insert_recursive(root, val)

func _insert_recursive(current: BSTNode, val) -> void:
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
	# Equal values are ignored in this implementation to avoid duplicates.

# Search for a value in the tree (Returns true/false)
func search(val) -> bool:
	return _search_recursive(root, val)

func _search_recursive(current: BSTNode, val) -> bool:
	if current == null:
		return false
	if current.value == val:
		return true
	elif val < current.value:
		return _search_recursive(current.left, val)
	else:
		return _search_recursive(current.right, val)

# In-Order Traversal (returns an Array sorted from smallest to largest)
func get_in_order() -> Array:
	var result = []
	_in_order_recursive(root, result)
	return result

func _in_order_recursive(current: BSTNode, result: Array) -> void:
	if current != null:
		_in_order_recursive(current.left, result)
		result.append(current.value)
		_in_order_recursive(current.right, result)
