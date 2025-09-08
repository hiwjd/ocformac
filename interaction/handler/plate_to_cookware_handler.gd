extends InteractionHandler
class_name PlateToCookwareHandler
# 处理从盘子到煎锅的交互

func can_handle(_player: Player, hold_item: Item, focus_item: Item) -> bool:
	# 检查是否手持盘子且盘子里有食材，目标是放了煎锅的操作台
	if hold_item is Plate and hold_item._item != null:
		if focus_item is Station and focus_item._item is Cookware:
			return true
	return false

func handle_interaction(_player: Player, hold_item: Item, focus_item: Item) -> bool:
	var plate = hold_item as Plate
	var station = focus_item as Station
	var cookware = station._item as Cookware
	
	# 从盘子中取出食材
	var food_item = plate.take()
	if food_item == null:
		return false
	
	# 将食材放到煎锅上
	if cookware.put(food_item):
		print("成功将食材从盘子转移到煎锅上")
		return true
	else:
		# 如果放不下，重新放回盘子
		plate.put(food_item)
		print("煎锅已满，无法放置食材")
		return false

func get_priority() -> int:
	return 9  # 高优先级，但比煎锅到盘子稍低
