extends RefCounted
class_name InteractionHandler
# 静态交互处理器基类

# 检查是否可以处理这种交互
func can_handle(_player: Player, _hold_item: Item, _focus_item: Item) -> bool:
	return false

# 执行交互
func handle_interaction(_player: Player, _hold_item: Item, _focus_item: Item) -> bool:
	return false

# 获取交互优先级（数字越大优先级越高）
func get_priority() -> int:
	return 0
