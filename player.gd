class_name Player
extends CharacterBody3D

const SPEED = 5.0
const JUMP_VELOCITY = 4.5

@export var turn_speed: float = 10.0

# 当前聚集的对象
var current_focus_item: Node3D:
	set(v):
		if v != null and current_focus_item != null and current_focus_item is Cookware:
			return
		print("Player current_focus_item = ", v)
		current_focus_item = v

var _current_hold_item_node: Node
# 可能是食材、厨具
var current_hold_item: Resource:
	set(v):
		print("Player current_hold_item = ", v)
		current_hold_item = v
		if v == null:
			if _current_hold_item_node != null:
				_current_hold_item_node.queue_free()
		elif v is RecipeItem:
			_current_hold_item_node = v.renderTo(self, 2.4)
			if _current_hold_item_node is ItemVisual:
				_current_hold_item_node.data = v

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("pick_put"):
		if current_hold_item:
			print("放下")
			if current_focus_item is Cookware:
				print("放到桌子上")
				current_focus_item.item_on_table = current_hold_item
				current_hold_item = null
			elif current_hold_item is RecipeItem:
				print("放到地上")
				var forward = -transform.basis.z.normalized()
				var n = current_hold_item.renderTo(get_tree().current_scene, 0.5, false, global_position + forward * 3.0)
				if n is ItemVisual:
					n.data = current_hold_item
				current_hold_item = null
		elif current_focus_item:
			print("看着某个东西")
			if current_focus_item is Cookware:
				print("从桌上拿起来")
				var item = current_focus_item.take_item()
				if item != null:
					current_hold_item = item
			elif current_focus_item is ItemVisual:
				print("拿起东西")
				current_hold_item = current_focus_item.data
				current_focus_item.queue_free()

func merge(a: Kitchenware, b: Kitchenware) -> bool:
	print("merge: [%s, %s]" % [a, b])
	signal_bus.merged.emit(b, a)
	return true
	
func hold(item: Kitchenware) -> void:
	print("pick: %s" % [item])
	
func put() -> void:
	print("put")

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("left", "right", "forward", "backward")
	#var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	var direction := Vector3(input_dir.x, 0, input_dir.y).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
		
		# 计算目标角度
		var target_rotation = atan2(direction.x, direction.z) + PI
		# 平滑插值当前 rotation.y 到目标角度
		rotation.y = lerp_angle(rotation.y, target_rotation, turn_speed * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
