extends Station
class_name Stove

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
	pass
	#if _player == null:
		#cook_progress_bar.pause()
		
func operate() -> bool:
	if _item == null:
		return false
		
	if _item is Cookware:
		if _item.item_can_process(Cooking.Function.STOVE):
			if cook_progress_bar.is_pause():
				cook_progress_bar.unpause()
				return true
			if cook_progress_bar.is_stopped():
				var time: float = _item.item_process_time()
				cook_progress_bar.start(time)
				return true
	return false

func _on_completed() -> void:
	if _item is Cookware:
		_item.process_complete()
