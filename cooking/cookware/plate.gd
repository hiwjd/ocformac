extends Cookware
class_name Plate

func put(v: Item) -> bool:
	if _item == null:
		_item = v
		Util.reparent(_item, self)
		_item.global_position = _item_pos()
		return true
	else:
		return false
		
# 取出食材
func take() -> Item:
	var v = _item
	_item = null
	return v
