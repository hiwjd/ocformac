extends InteractionHandler
class_name MergeIngredientHandler

func can_handle(_player: Player, _hold_item: Item, _focus_item: Item) -> bool:
	if _hold_item == null:
		return false
		
	if _focus_item is Station:
		var station_item = _focus_item._item
		if station_item == null:
			return false
			
		# 手持食材，目标是烹饪器具或食材
		if _hold_item is Ingredient && (station_item is Cookware || station_item is Ingredient):
			return true
		
		# 手持烹饪器具且其中有食材，目标是食材或烹饪器具(含食材)
		if _hold_item is Cookware && _hold_item._item != null:
			if station_item is Ingredient:
				return true
			# 目标也是烹饪器具且含有食材
			if station_item is Cookware && station_item._item != null:
				return true
			
	return false

# 执行交互
func handle_interaction(_player: Player, _hold_item: Item, _focus_item: Item) -> bool:
	if _focus_item is Station:
		var station_item = _focus_item._item
		
		# 手持食材，目标是烹饪器具
		if _hold_item is Ingredient && station_item is Cookware:
			return _merge_ingredient_to_cookware(_player, _hold_item, station_item)
		
		# 手持食材，目标是食材 - 创建新的烹饪器具来承载合并结果
		elif _hold_item is Ingredient && station_item is Ingredient:
			return _merge_ingredients_create_cookware(_player, _hold_item, station_item, _focus_item)
		
		# 手持烹饪器具(含食材)，目标是食材
		elif _hold_item is Cookware && _hold_item._item != null && station_item is Ingredient:
			return _merge_cookware_with_ingredient(_player, _hold_item, station_item, _focus_item)
		
		# 手持烹饪器具(含食材)，目标是烹饪器具(含食材)
		elif _hold_item is Cookware && _hold_item._item != null && station_item is Cookware && station_item._item != null:
			return _merge_cookware_to_cookware(_player, _hold_item, station_item)
	
	return false

# 将手持食材合并到烹饪器具中
func _merge_ingredient_to_cookware(_player: Player, ingredient: Ingredient, cookware: Cookware) -> bool:
	if cookware._item == null:
		# 烹饪器具为空，直接放入
		if cookware.put(ingredient):
			_player.current_hold_item = null
			print("食材放入烹饪器具")
			return true
	else:
		# 烹饪器具已有食材，尝试合并
		var merged_item = _try_merge_items(ingredient, cookware._item)
		if merged_item != null:
			# 移除原有食材
			cookware.take().queue_free()
			# 放入合并后的食材
			if cookware.put(merged_item):
				_player.current_hold_item.queue_free()
				_player.current_hold_item = null
				print("食材合并成功")
				return true
	return false

# 两个食材合并，创建新的烹饪器具承载
func _merge_ingredients_create_cookware(_player: Player, held_ingredient: Ingredient, station_ingredient: Ingredient, station: Station) -> bool:
	var merged_item = _try_merge_items(held_ingredient, station_ingredient)
	if merged_item != null:
		# 创建新盘子
		var plate_scene = load("res://cooking/cookware/plate.tscn")
		var new_plate = plate_scene.instantiate()
		
		# 移除站台上的食材
		station.take().queue_free()
		
		# 将合并后的食材放入盘子
		new_plate.put(merged_item)
		
		# 将盘子放到站台上
		if station.put(new_plate):
			_player.current_hold_item = null
			print("食材合并并放入新盘子")
			return true
		else:
			new_plate.queue_free()
	return false

# 手持烹饪器具(含食材)与站台食材合并
func _merge_cookware_with_ingredient(_player: Player, cookware: Cookware, station_ingredient: Ingredient, station: Station) -> bool:
	if cookware._item != null:
		var merged_item = _try_merge_items(cookware._item, station_ingredient)
		if merged_item != null:
			# 移除站台上的食材
			station.take().queue_free()
			
			# 移除烹饪器具中的原食材
			cookware.take().queue_free()
			
			# 将合并后的食材放入烹饪器具
			cookware.put(merged_item)
			print("烹饪器具中的食材与站台食材合并")
			return true
	return false

# 尝试合并两个食材
func _try_merge_items(item1: Item, item2: Item) -> Item:
	# 如果都是单纯的食材，创建混合食材
	if item1.data is RecipeItem && item2.data is RecipeItem:
		var recipe_item1 = item1.data as RecipeItem
		var recipe_item2 = item2.data as RecipeItem
		
		# todo
		# 处理recipe_item1或者recipe_item2本身就是MixedRecipeItem的情况
		
		# 创建合并后的 RecipeItem
		var merged_recipe_item = MixedRecipeItem.new()
		merged_recipe_item.items = [recipe_item1, recipe_item2] as Array[RecipeItem]
		merged_recipe_item.ingredients = _create_mixed_ingredients(recipe_item1.ingredients, recipe_item2.ingredients)
		merged_recipe_item.current_function = Cooking.Function.NONE
		#var empty_process_sequence: Array[CookProcess] = []
		merged_recipe_item.process_sequence = [] as Array[CookProcess]
		
		return merged_recipe_item.refresh_visual()
	return null

# 手持烹饪器具(含食材)与站台烹饪器具(含食材)合并
func _merge_cookware_to_cookware(_player: Player, hold_cookware: Cookware, station_cookware: Cookware) -> bool:
	if hold_cookware._item != null && station_cookware._item != null:
		var merged_item = _try_merge_items(hold_cookware._item, station_cookware._item)
		if merged_item != null:
			# 移除两个烹饪器具中的原食材
			hold_cookware.take().queue_free()
			station_cookware.take().queue_free()
			
			# 将合并后的食材放入站台的烹饪器具
			station_cookware.put(merged_item)
			print("两个烹饪器具中的食材合并成功")
			return true
	return false

# 创建混合食材（简化实现）
func _create_mixed_ingredients(ing1: Ingredients, ing2: Ingredients) -> Ingredients:
	# 这里简化处理，实际应该根据具体食材类型进行合并
	var mixed = Ingredients.new()
	mixed.name = ing1.name + "+" + ing2.name
	mixed.scene = ing1.scene  # 使用第一个食材的视觉表现
	return mixed

# 获取交互优先级（数字越大优先级越高）
func get_priority() -> int:
	return 12
