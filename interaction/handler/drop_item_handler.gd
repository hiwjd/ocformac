extends InteractionHandler
class_name DropItemHandler
# 处理丢弃物品到地面的交互

func can_handle(_player: Player, hold_item: Item, focus_item: Item) -> bool:
	# 手持物品且没有聚焦任何可交互对象
	return hold_item != null and focus_item == null

func handle_interaction(player: Player, hold_item: Item, _focus_item: Item) -> bool:
	# 将物品丢到地面
	player.remove_child(hold_item)
	player.get_tree().current_scene.add_child(hold_item)
	
	var forward = -player.transform.basis.z.normalized()
	hold_item.global_position = player.global_position + forward * 3.0
	
	player.current_hold_item = null
	print("物品丢到地面")
	return true

func get_priority() -> int:
	return 1  # 最低优先级
