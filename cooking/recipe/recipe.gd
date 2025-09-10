extends Resource
class_name Recipe

# 食谱名称
@export var name: String
# 原材料和加工步骤
@export var items: Array[RecipeItem] = []
# 原材料准备后所需的操作
@export var function: Cooking.Function

func _to_string():
	return "Recipe(name=%s, items=%s, function=%s)" % [name, items, function]
