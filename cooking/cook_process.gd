extends Resource
class_name CookProcess

# 操作需要的时间，秒
@export var time: float
# 操作
@export var function: Cooking.Function
# 完成本步骤后的样子
@export var scene: PackedScene

static func empty() -> CookProcess:
	var cp: CookProcess = CookProcess.new()
	cp.time = 0
	cp.function = Cooking.Function.NONE
	cp.scene = null
	return cp

func _to_string():
	return "Process(time=%d, f=%s)" % [time, Cooking.f_name(function)]
