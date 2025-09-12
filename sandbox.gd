extends Node3D

@onready var order_manager: OrderManager = $OrderManager
@onready var order_produce_timer: Timer = $OrderProduceTimer
@onready var serving_station: ServingStation = $ServingStation

func _ready() -> void:
	order_produce_timer.timeout.connect(_on_order_produce_timeout)
	serving_station.served.connect(_on_served)
	
	order_manager.new_order()

func _on_order_produce_timeout() -> void:
	order_manager.new_order()

func _on_served(item: Item) -> void:
	if order_manager.try_complete_order_v2(item):
		item.queue_free()
		print("加分")
	else:
		print("上错菜减分")
