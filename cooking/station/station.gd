extends Item
class_name Station

@export var function: Cooking.Function
@export var _item: Item

func _ready() -> void:
	super._ready()

func _process(_delta: float) -> void:
	pass

func _item_pos() -> Vector3:
	return global_position + Vector3(0, 1, 0)
	
func _item_changed(_v: Item) -> void:
	pass
	
func put(v: Item) -> bool:
	if _put(v):
		_item_changed(v)
		return true
	return false
		
# 取出食材
func take() -> Item:
	var v = _item
	_item = null
	_item_changed(null)
	return v
	
func operate() -> bool:
	return false

# 放入、合并食材
func _put(v: Item) -> bool:
	if v == null:
		return false
	if _item == null:
		_item = v
		Util.reparent(_item, self)
		_item.global_position = _item_pos()
		return true
	elif _item is Cookware:
		return _item.put(v)
	else:
		return false

func _to_string() -> String:
	return "Station(f=%s, item=%s)" % [Cooking.f_name(function), _item]
