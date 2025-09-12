extends Station
class_name PlateStation

var plate_scene = preload("uid://yl6i3e28bc6m")

func _ready() -> void:
	super._ready()

func _process(delta: float) -> void:
	pass

func _item_changed(_v: Item) -> void:
	if _v == null:
		var plate = plate_scene.instantiate()
		put(plate)
