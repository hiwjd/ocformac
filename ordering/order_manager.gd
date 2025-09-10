extends CanvasLayer
class_name OrderManager

@export var recipes: Array[Recipe] = []
@export var max_queue: int
@export var wait_time_range: Vector2

@onready var h_box_container: HBoxContainer = $Control/HBoxContainer

var order_scene = preload("uid://b5016ebgftjnu")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func find_complete_order(items: Array[RecipeItem]) -> Order:
	for order in h_box_container.get_children():
		if order is Order:
			var recipe: Recipe = order.recipe
			if RecipeManager.is_items_complete(items, recipe):
				return order
	return null
	
func try_complete_order(items: Array[RecipeItem]) -> void:
	var order: Order = find_complete_order(items)
	if order == null:
		return
	order.queue_free()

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
