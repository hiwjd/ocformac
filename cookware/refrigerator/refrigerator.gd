extends Cookware
class_name Refrigerator

@export var recipe_item: RecipeItem

func take_item() -> Resource:
	if item_on_table != null:
		return super.take_item()
	return recipe_item

func _to_string() -> String:
	return "Refrigerator(recipe_item=%s)" % [recipe_item]
