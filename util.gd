extends RefCounted
class_name Util

static func reparent(node: Node, new_parent: Node) -> void:
	if node.get_parent():
		node.get_parent().remove_child(node)
	new_parent.add_child(node)
