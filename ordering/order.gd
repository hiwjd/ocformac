extends MarginContainer
class_name Order

@onready var title: Label = %Title
@onready var detail: Label = %Detail
@onready var timer: Timer = $Timer
@onready var progress_bar: ProgressBar = $ProgressBar
	
var _recipe: Recipe
var _time: float

var recipe: Recipe:
	get():
		return _recipe

func setup(_recipe: Recipe, _time: float) -> void:
	self._recipe = _recipe
	self._time = _time

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	title.text = _recipe.name
	detail.text = _get_detail()
	timer.timeout.connect(_on_timer_timeout)
	timer.start(_time)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	progress_bar.value = 1 - timer.time_left / _time

func _on_timer_timeout() -> void:
	print("order timeout")
	queue_free()
	
func _get_detail() -> String:
	var s := ""
	for item in _recipe.items:
		if s.is_empty():
			s += item.ingredients.name
		else:
			s += " + " + item.ingredients.name
	return s
