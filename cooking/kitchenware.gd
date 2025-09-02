extends Resource
class_name Kitchenware

@export var name: String
@export var function: Cooking.Function
@export var icon: Texture2D

var table_id: int
var ingredients: Ingredients

func put_on_table(table: Cookware) -> void:
	table_id = table.id

func _to_string() -> String:
	return "Kitchenware(name=%s, function=%s, icon=%s, table_id=%d)" % [name, function, icon.resource_path, table_id]
