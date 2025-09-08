extends Item
class_name Cookware
# 盘子、锅

var _item: Item

# 放入、合并食材
func put(v: Item) -> bool:
	if _item == null:
		_item = v
		_item.get_parent().remove_child(_item)
		add_child(_item)
		_item.global_position = _item_pos()
		return true
	else:
		return false
		
# 取出食材
func take() -> Item:
	var v = _item
	_item = null
	return v
	
func item_can_process(function: Cooking.Function) -> bool:
	if _item.data is RecipeItem:
		var np: CookProcess = _item.data.next_process()
		return np.function == Cooking.Function.STOVE
	return false
	
func item_process_time() -> float:
	if _item.data is RecipeItem:
		var np: CookProcess = _item.data.next_process()
		return np.time
	return -1.0
	
func process_complete() -> void:
	var item_data := _item.data
	if item_data is RecipeItem:
		var np: CookProcess = item_data.next_process()
		item_data.move_to_next_process()
		print("  _item.data: ", item_data)
		_item.queue_free()
		_item = null
		_item = item_data.refresh_visual()
		add_child(_item)
		_item.global_position = _item_pos()

func _item_pos() -> Vector3:
	return global_position + Vector3(0, 0.4, 0)
