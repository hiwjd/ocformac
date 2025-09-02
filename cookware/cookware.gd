extends StaticBody3D
class_name Cookware

@export var function: Cooking.Function

@onready var area_3d: Area3D = $Area3D

var _item_on_table_node: Node
var item_on_table: Resource = null:
	set(v):
		item_on_table = v
		if v == null:
			if _item_on_table_node != null:
				_item_on_table_node.queue_free()
		elif v is RecipeItem:
			_item_on_table_node = v.renderTo(self, 1.0)
			if _item_on_table_node is ItemVisual:
				_item_on_table_node.data = v

func _ready() -> void:
	area_3d.body_entered.connect(_body_entered)
	area_3d.body_exited.connect(_body_exited)
	_ready2()
	
func _ready2() -> void:
	pass
	
func take_item() -> Resource:
	var item = item_on_table
	item_on_table = null
	return item

func _to_string() -> String:
	return "Table(function=%s)" % [Cooking.f_name(function)]

func _body_entered(other: Node3D) -> void:
	print("%s body_entered: %s" % [self, other])
	if other is Player:
		other.current_focus_item = self

func _body_exited(other: Node3D) -> void:
	print("%s body_exited: %s" % [self, other])
	if other is Player:
		other.current_focus_item = null
