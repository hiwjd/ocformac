extends Resource
class_name Ingredients

@export var name: String
@export var icon: Texture2D
@export var scene: PackedScene

func _to_string():
	return "Ingredients(name=%s, icon=%s)" % [name, icon.resource_path]
