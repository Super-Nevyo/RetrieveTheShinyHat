extends EnemyState
class_name StateSplitter

@export var states : Array[EnemyState]

func update(enemy : Enemy, info : Dictionary):
	for state in states:
		state.update(enemy,info)

func start(enemy : Enemy, info : Dictionary):
	for state in states:
		state.start(enemy,info)

func exit(enemy : Enemy, info : Dictionary):
	for state in states:
		state.exit(enemy,info)
