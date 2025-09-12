extends Station
class_name CuttingBoard

@onready var cook_progress_bar: CookProgressBar = $CookProgressBar

func take() -> Item:
	if cook_progress_bar.in_progress():
		# 操作进行中时不能拿走
		return null
	return super.take()

func _ready() -> void:
	super._ready()
	cook_progress_bar.completed.connect(_on_completed)
		
func _item_changed(item: Item) -> void:
	if item == null:
		# 重置进度条
		cook_progress_bar.reset()
	
func _player_changed(_player: Player) -> void:
	if _player == null:
		cook_progress_bar.pause()
	
func _on_completed() -> void:
	var item_data := _item.data
	if item_data is RecipeItem:
		item_data.move_to_next_process()
		_item.queue_free()
		_item = null
		_item = item_data.refresh_visual()
		add_child(_item)
		_item.global_position = _item_pos()

func operate() -> bool:
	if _item == null:
		return false
		
	if _item.data is RecipeItem:
		var np: CookProcess = _item.data.next_process()
		if np.function == Cooking.Function.CUT:
			if cook_progress_bar.is_pause():
				cook_progress_bar.unpause()
				return true
			if cook_progress_bar.is_stopped():
				cook_progress_bar.start(np.time)
				return true
	return false
