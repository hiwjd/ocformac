class_name Player
extends CharacterBody3D

const SPEED = 5.0
const JUMP_VELOCITY = 4.5

@export var turn_speed: float = 10.0

# 交互管理器
var interaction_manager = InteractionManager.new()

var current_focus_item: Item:
	set(v):
		if v is Cookware and current_focus_item is Station:
			return
		print("Player current_focus_item = ", v)
		current_focus_item = v
var current_hold_item: Item:
	set(v):
		current_hold_item = v

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("pick_put"):
		# 使用交互管理器处理拿取/放置逻辑
		interaction_manager.handle_pick_put_interaction(self)
		
	if Input.is_action_just_pressed("operate"):
		if current_focus_item is Station:
			print("操作")
			var operate_result: bool = current_focus_item.operate()
			print("操作结果: ", operate_result)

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
