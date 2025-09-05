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

func _item_pos() -> Vector3:
	return global_position + Vector3(0, 0.4, 0)
