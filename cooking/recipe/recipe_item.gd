extends Resource
class_name RecipeItem

# 原材料
@export var ingredients: Ingredients
# 当前已完成的加工步骤
@export var current_function: Cooking.Function
# 加工步骤
@export var process_sequence: Array[CookProcess]

func is_same(other: RecipeItem) -> bool:
	if other == null:
		return false
	return ingredients.name == other.ingredients.name
	
func is_completed() -> bool:
	var expect_function = Cooking.Function.NONE
	if process_sequence.size() > 0:
		expect_function = process_sequence[process_sequence.size() - 1].function
	return expect_function == current_function

func produce_item() -> Item:
	var item: Item = _get_packed_scene().instantiate()
	item.data = self.duplicate(true)
	return item
	
func refresh_visual() -> Item:
	var item: Item = _get_packed_scene().instantiate()
	item.data = self
	return item

func _get_packed_scene() -> PackedScene:
	var p: CookProcess = current_process()
	if p.scene == null:
		return ingredients.scene
	return p.scene

func next_process() -> CookProcess:
	var n: int = process_sequence.size()
	if current_function == Cooking.Function.NONE:
		if n > 0:
			return process_sequence[0]
		else:
			return CookProcess.empty()
	for i in range(n):
		if process_sequence[i].function == current_function && i < n-1:
			return process_sequence[i+1]
	return CookProcess.empty()
	
func move_to_next_process() -> bool:
	var process: CookProcess = next_process()
	if process.function == Cooking.Function.NONE:
		return false
	current_function = process.function
	return true
	
func current_process() -> CookProcess:
	var n: int = process_sequence.size()
	for i in range(n):
		if process_sequence[i].function == current_function:
			return process_sequence[i]
	return CookProcess.empty()

func _to_string():
	return "RecipeItem(i=%s, cf=%s, ps=%s)" % [ingredients, Cooking.f_name(current_function), process_sequence]
