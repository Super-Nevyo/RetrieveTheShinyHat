extends EnemyState
class_name RepReceiver

@export var rep_ref : String = "currentreputation"

func update(enemy : Enemy, info : Dictionary):
	if !info.has(rep_ref):
		info[rep_ref] = -2
		enemy.get_parent().get_node("ReputationManager").rep_changed_to.connect(func(new:int): 
			
			print("rep receved")
			info[rep_ref] = new)

func start(enemy : Enemy, info : Dictionary):
	if !info.has(rep_ref):
		enemy.get_parent().get_node("ReputationManager").rep_changed_to.connect(func(new:int): 
			print("rep receved")
			info[rep_ref] = new)

func exit(enemy : Enemy, info : Dictionary):
	return 
