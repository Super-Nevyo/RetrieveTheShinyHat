extends EnemyState
class_name EnemyCompareChangeState

@export var state_ref : String = "currentstate"
@export var compare_to_ref : String = "compareto"
@export var compare : Dictionary[Variant,enums.enemy_states]

func update(enemy : Enemy, info : Dictionary):
	if compare.has(info[compare_to_ref]):
		info[state_ref] = compare[info[compare_to_ref]]

func start(enemy : Enemy, info : Dictionary):
	if !info.has(compare_to_ref):
		info[compare_to_ref] = null
	return

func exit(enemy : Enemy, info : Dictionary):
	return 
