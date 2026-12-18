extends EnemyState
class_name StateMachineState

@export var state_machine : EnemyStateMachine
@export var current_state_ID : String = "currentstate"

func update(enemy : Enemy, info : Dictionary):
	state_machine.update(enemy,info)

func start(enemy : Enemy, info : Dictionary):
	return 

func exit(enemy : Enemy, info : Dictionary):
	state_machine.States[info[current_state_ID]].exit(enemy,info)
	info[current_state_ID] = enums.enemy_states.NULL
