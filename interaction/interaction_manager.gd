extends RefCounted
class_name InteractionManager

var handlers: Array[InteractionHandler] = []

func _init():
	_register_all_handlers()
	# 按优先级排序
	handlers.sort_custom(_compare_priority)

func _register_all_handlers():
	handlers.append(CookwareToPlateHandler.new())
	handlers.append(PlateToCookwareHandler.new())
	handlers.append(PutItemHandler.new())
	handlers.append(TakeItemHandler.new())
	handlers.append(DropItemHandler.new())
	handlers.append(MergeIngredientHandler.new())

func _compare_priority(a, b) -> bool:
	return a.get_priority() > b.get_priority()

# 处理交互，返回是否成功处理
func handle_pick_put_interaction(player: Player) -> bool:
	var hold_item = player.current_hold_item
	var focus_item = player.current_focus_item
	
	# 遍历所有处理器，找到第一个能处理的
	for handler in handlers:
		if handler.can_handle(player, hold_item, focus_item):
			print("使用处理器: ", handler.get_script().get_global_name())
			return handler.handle_interaction(player, hold_item, focus_item)
	
	print("没有找到合适的交互处理器")
	return false
