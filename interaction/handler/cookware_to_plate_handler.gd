extends InteractionHandler
class_name CookwareToPlateHandler
# 处理从煎锅到盘子的交互

func can_handle(_player: Player, hold_item: Item, focus_item: Item) -> bool:
	# 检查是否手持煎锅且煎锅里有食材，目标是放了盘子的操作台
	if hold_item is Cookware and hold_item._item != null:
		if focus_item is Station and focus_item._item is Plate:
			return true
	return false

func handle_interaction(_player: Player, hold_item: Item, focus_item: Item) -> bool:
	var cookware = hold_item as Cookware
	var station = focus_item as Station
	var plate = station._item as Plate
	
	# 从煎锅中取出食材
	var food_item = cookware.take()
	if food_item == null:
		return false
	
	# 将食材放到盘子上
	if plate.put(food_item):
		print("成功将食材从煎锅转移到盘子上")
		return true
	else:
		# 如果放不下，重新放回煎锅
		cookware.put(food_item)
		print("盘子已满，无法放置食材")
		return false

func get_priority() -> int:
	return 10  # 高优先级
