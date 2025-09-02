extends ItemVisual

@onready var area_3d: Area3D = $Area3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	area_3d.body_entered.connect(_on_body_entered)
	area_3d.body_exited.connect(_on_body_exited)

func _on_body_entered(other: Node3D) -> void:
	print("%s body_enter: %s" % [self, other])
	if other is Player:
		other.current_focus_item = self
	
func _on_body_exited(other: Node3D) -> void:
	print("%s body_exited: %s" % [self, other])
	if other is Player:
		other.current_focus_item = null
