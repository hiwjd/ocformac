extends Sprite3D
class_name CookProgressBar

signal completed()

@onready var timer: Timer = $Timer
@onready var progress_bar: ProgressBar = $SubViewport/ProgressBar

var time_left: float:
	get():
		return timer.time_left

func in_progress() -> bool:
	return timer.time_left > 0
	
func start(time: float) -> void:
	timer.paused = false
	timer.start(time)
	visible = true
	
func reset() -> void:
	progress_bar.value = 0
	visible = false
	
func pause() -> void:
	timer.paused = true
	
func unpause() -> void:
	timer.paused = false
	
func is_pause() -> bool:
	return timer.paused and timer.time_left > 0
	
func is_stopped() -> bool:
	return timer.is_stopped()

func _ready() -> void:
	visible = false
	timer.one_shot = true
	timer.autostart = false
	timer.timeout.connect(_on_timer_timeout)

func _process(_delta: float) -> void:
	var r: float = timer.time_left / timer.wait_time
	if !timer.is_stopped():
		progress_bar.value = 1-r

func _on_timer_timeout() -> void:
	completed.emit()
