extends Station
class_name ServingStation

signal served(item: Item)

func _ready() -> void:
	super._ready()

func put(v: Item) -> bool:
	var r := super.put(v)
	if r:
		served.emit(v)
	return r
