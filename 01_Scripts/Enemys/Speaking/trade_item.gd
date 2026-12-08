extends EnemyState
class_name EnemyTradeState

@export var item_given := "res://TestPickup.tscn"
@export var item_ref : String = "myitem"
@export var item_cost : Item #leave empty if there is no cost
@export var state_reference : String = "currentstate"
@export var success_state : enums.enemy_states
@export var fail_state : enums.enemy_states
@export var global_position : Vector2

func update(enemy : Enemy, info : Dictionary):
	if !info[item_ref].visible:
		print(info[item_ref].remember_item_dropped)
		if info[item_ref].remember_item_dropped == item_cost:
			info[state_reference] = success_state
		else:
			info[state_reference] = fail_state

func start(enemy : Enemy, info : Dictionary):
	#create the item
	info[item_ref] = load(item_given).instantiate()
	enemy.get_parent().add_child(info[item_ref])
	info[item_ref].position = global_position

func exit(enemy : Enemy, info : Dictionary):
	info[item_ref].queue_free()
	info.erase(item_ref)
