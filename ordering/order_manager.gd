extends CanvasLayer
class_name OrderManager

@export var recipes: Array[Recipe] = []
@export var max_queue: int
@export var wait_time_range: Vector2

@onready var h_box_container: HBoxContainer = $Control/HBoxContainer

var order_scene = preload("uid://b5016ebgftjnu")

func find_complete_order(items: Array[RecipeItem]) -> Order:
	for order in h_box_container.get_children():
		if order is Order:
			var recipe: Recipe = order.recipe
			if RecipeManager.is_items_complete(items, recipe):
				return order
	return null
	
func try_complete_order(items: Array[RecipeItem]) -> bool:
	var order: Order = find_complete_order(items)
	if order == null:
		return false
	order.queue_free()
	return true
	
func try_complete_order_v2(item: Item) -> bool:
	var items: Array[RecipeItem] = _extract_recipe_items(item)
	return try_complete_order(items)
	
func _extract_recipe_items(item: Item) -> Array[RecipeItem]:
	if item is Plate:
		var item_on_plate: Item = item.take()
		if item_on_plate != null && item_on_plate.data is MixedRecipeItem:
			return item_on_plate.data.items
	return [] as Array[RecipeItem]

func new_order() -> void:
	if h_box_container.get_child_count() >= max_queue:
		return
	var recipe: Recipe = _get_random_recipe()
	var time: int = _get_random_time()
	var order: Order = order_scene.instantiate()
	order.setup(recipe, time)
	
	h_box_container.add_child(order)
	
func _get_random_recipe() -> Recipe:
	var i: int = randi_range(0, recipes.size() - 1)
	return recipes[i]

func _get_random_time() -> int:
	return randi_range(wait_time_range.x, wait_time_range.y)
