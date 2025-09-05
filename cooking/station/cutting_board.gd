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
	
func _player_changed(player: Player) -> void:
	if player == null:
		cook_progress_bar.pause()
	
func _on_completed() -> void:
	print("操作到时")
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
		#var iot = item_on_table
		#item_on_table = null
		#item_on_table = iot
		#todo 渲染成新的样子

func operate() -> bool:
	if _item == null:
		return false
		
	if _item.data is RecipeItem:
		var np: CookProcess = _item.data.next_process()
		if np.function == Cooking.Function.CUT:
			if cook_progress_bar.is_pause():
				print("重启计时器: ", cook_progress_bar.time_left)
				cook_progress_bar.unpause()
				return true
			if cook_progress_bar.is_stopped():
				print("开始计时器: ", np.time)
				cook_progress_bar.start(np.time)
				return true
	return false
