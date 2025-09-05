extends Station
class_name Refrigerator

@export var recipe_item: RecipeItem

func take() -> Item:
	if _item != null:
		return super.take()
	var item = recipe_item.produce_item()
	get_tree().current_scene.add_child(item)
	return item

func _to_string() -> String:
	return "Refrigerator(recipe_item=%s)" % [recipe_item]
