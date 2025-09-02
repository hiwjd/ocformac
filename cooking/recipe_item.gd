extends Resource
class_name RecipeItem

# 原材料
@export var ingredients: Ingredients
# 当前已完成的加工步骤
@export var current_function: Cooking.Function
# 加工步骤
@export var process_sequence: Array[CookProcess]
	
func renderTo(parent: Node3D, height: float = 1.0, freeze: bool = true, pos: Vector3 = Vector3.ZERO) -> Node:
	var s = ingredients.scene.instantiate()
	parent.add_child(s)
	if pos != Vector3.ZERO:
		s.global_position = pos
	else:
		s.global_position = parent.global_position + Vector3(0, height+0.1, 0)
	if freeze and s is RigidBody3D:
		s.freeze_mode = RigidBody3D.FREEZE_MODE_KINEMATIC
		s.freeze = true
	return s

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

func _to_string():
	return "RecipeItem(ingredients=%s, process_sequence=%s)" % [ingredients, process_sequence]
