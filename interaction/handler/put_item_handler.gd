extends InteractionHandler
class_name PutItemHandler
# 处理基本的放置物品交互

func can_handle(_player: Player, hold_item: Item, focus_item: Item) -> bool:
	# 手持物品且目标是操作台或煎锅
	return hold_item != null and (focus_item is Station or focus_item is Cookware)

func handle_interaction(player: Player, hold_item: Item, focus_item: Item) -> bool:
	if focus_item is Station:
		if focus_item.put(hold_item):
			player.current_hold_item = null
			print("放到操作台")
			return true
	elif focus_item is Cookware:
		if focus_item.put(hold_item):
			player.current_hold_item = null
			print("放到煎锅")
			return true
	return false

func get_priority() -> int:
	return 5  # 中等优先级
