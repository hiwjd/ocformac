extends InteractionHandler
class_name TakeItemHandler
# 处理拿取物品交互

func can_handle(_player: Player, hold_item: Item, focus_item: Item) -> bool:
	# 没有手持物品且目标可以拿取
	return hold_item == null and focus_item != null

func handle_interaction(player: Player, _hold_item: Item, focus_item: Item) -> bool:
	var taken_item: Item = null
	
	if focus_item is Station:
		print("从桌上拿起来")
		taken_item = focus_item.take()
	elif focus_item is Item:
		print("拿起东西")
		taken_item = focus_item
	
	if taken_item != null:
		# 将物品从原父节点移除并添加到玩家
		taken_item.get_parent().remove_child(taken_item)
		player.add_child(taken_item)
		taken_item.global_position = player.global_position + Vector3(0, 2.6, 0)
		
		# 处理物理体
		var rigid_body = taken_item.find_child("RigidBody3D", true)
		if rigid_body is RigidBody3D:
			rigid_body.freeze_mode = RigidBody3D.FREEZE_MODE_KINEMATIC
			rigid_body.freeze = true
			print("物理体已冻结")
		
		player.current_hold_item = taken_item
		return true
	
	return false

func get_priority() -> int:
	return 5  # 中等优先级
