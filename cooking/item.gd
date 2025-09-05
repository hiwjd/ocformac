extends Node3D
class_name Item
# 场景中大部分对象都基于Item

@onready var area_3d: Area3D = $Area3D

var player: Player = null:
	set(v):
		player = v
		_player_changed(v)

# 数据，比如定义食材的
var data: Resource

func _ready() -> void:
	area_3d.body_entered.connect(_body_entered)
	area_3d.body_exited.connect(_body_exited)
	
func _player_changed(player: Player) -> void:
	pass

# 当其他对象堆叠到这个Item时的位置
func _item_pos() -> Vector3:
	return Vector3.ZERO

func _body_entered(other: Node3D) -> void:
	#print("%s body_entered: %s" % [self, other])
	if other is Player:
		player = other
		other.current_focus_item = self

func _body_exited(other: Node3D) -> void:
	#print("%s body_exited: %s" % [self, other])
	if other is Player:
		player = null
		other.current_focus_item = null
