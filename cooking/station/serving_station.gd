extends Station
class_name ServingStation

signal served(item: Item)

func _ready() -> void:
	super._ready()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func put(v: Item) -> bool:
	var r := super.put(v)
	if r:
		print("serving food")
		served.emit(v)
	return r
