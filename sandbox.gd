extends Node3D

@onready var order_manager: OrderManager = $OrderManager
@onready var order_produce_timer: Timer = $OrderProduceTimer
@onready var serving_station: ServingStation = $ServingStation

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	order_produce_timer.timeout.connect(_on_order_produce_timeout)
	serving_station.served.connect(_on_served)
	
	order_manager.new_order()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_order_produce_timeout() -> void:
	order_manager.new_order()

func _on_served(item: Item) -> void:
	var r1 := load("res://cooking/recipe/bun_ri.tres").duplicate(true)
	var r2 := load("res://cooking/recipe/tomato_ri.tres").duplicate(true)
	r2.current_function = Cooking.Function.STOVE

	order_manager.try_complete_order([r1, r2])
	#if item.data is RecipeItem:
		#order_manager.try_complete_order([item.data])
	#elif item is Cookware:
		#if item._item is RecipeItem:
			#order_manager.try_complete_order([item._item])
