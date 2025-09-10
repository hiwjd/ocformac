extends RefCounted
class_name RecipeManager

var _recipes: Array[Recipe] = []

func _init(_recipes: Array[Recipe]):
	self._recipes = _recipes
	
func is_recipe_complete(items: Array[RecipeItem]) -> bool:
	for recipe in _recipes:
		if is_items_complete(items, recipe):
			return true
	return false
	
static func is_items_complete(items: Array[RecipeItem], recipe: Recipe) -> bool:
	if recipe.items.size() != items.size():
		return false
		
	var check_result := true	
	for item_in_recipe in recipe.items:
		var finded: RecipeItem = _find_same_item(items, item_in_recipe)
		if finded == null || !finded.is_completed():
			check_result = false
			break
	if check_result:
			return true
	return false

static func _find_same_item(items: Array[RecipeItem], item: RecipeItem) -> RecipeItem:
	for ri in items:
		if item.is_same(ri):
			return ri
	return null
