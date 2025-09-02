extends RefCounted
class_name Cooking

enum Function {
	NONE,
	WASH,
	TRASH,
	CUT,
	STOVE,
	FRYER,
	OVEN,
	REFRIGETOR,
}

static func f_name(f: Function) -> String:
	match f:
		Function.NONE: return "NONE"
		Function.WASH: return "WASH"
		Function.TRASH: return "TRASH"
		Function.CUT: return "CUT"
		Function.STOVE: return "STOVE"
		Function.FRYER: return "FRYER"
		Function.OVEN: return "OVEN"
		Function.REFRIGETOR: return "REFRIGETOR"
		_: return "-"
