extends EnemyState
class_name ChaseState

@export var target_ref : String = "player"
@export var nav_agent_ref : String = "navagent"
@export var timer_ref : String = "timer"
@export var distance_to_attack : float = 100
@export var state_ref : String = "currentstate"
@export var attack_state : enums.enemy_states = enums.enemy_states.ATTACK
@export var unreachable_state : enums.enemy_states = enums.enemy_states.RETURN
@export var layer_to_remove : int = 1
@export var movement_stats : EnemyMovmentStats
@export var damping : float = 5
@export var min_timer_time : float = 0.5
@export var timer_rate_of_change : float = 0.002


func update(enemy : Enemy, info : Dictionary):
	var dir = enemy.to_local(info[nav_agent_ref].get_next_path_position())
	dir = dir.normalized()
	enemy.linear_velocity += dir * (movement_stats.move_speed - enemy.linear_velocity.length()) * movement_stats.accel_ratio
	var temp_distance = info[nav_agent_ref].get_path_length()
	if temp_distance != 0:
		if info[nav_agent_ref].is_navigation_finished():
			if !info[nav_agent_ref].is_target_reachable():
				info[state_ref] = unreachable_state
				return
		#info[timer_ref].wait_time = temp_distance * timer_rate_of_change + min_timer_time
		if temp_distance < distance_to_attack:
			info[state_ref] = attack_state
	return

func start(enemy : Enemy, info : Dictionary):
	if !info.has(target_ref):
		enemy.get_tree()
		info[target_ref] = enemy.get_node("/root/Gameplay/PlayerCharacter")
		print(info[target_ref])
	#remove collision with the floor
	enemy.collision_mask -= layer_to_remove
	enemy.linear_damp = damping
	#create navigation agent
	info[nav_agent_ref] = NavigationAgent2D.new()
	#create timer
	info[timer_ref] = Timer.new()
	info[timer_ref].wait_time = 0.2
	info[timer_ref].autostart = true
	#attach correct script
	info[nav_agent_ref].add_child(info[timer_ref])
	info[nav_agent_ref].set_script(load("res://01_Scripts/Enemys/guard_nav_agent.gd"))
	info[nav_agent_ref].create(info[target_ref],enemy,info[timer_ref])
	info[nav_agent_ref].debug_enabled = true
	
	#attach timer to nav and nav to enemy
	enemy.add_child(info[nav_agent_ref])
	info[nav_agent_ref].makepath()
	return 

func exit(enemy : Enemy, info : Dictionary):
	#return collision with the floor
	enemy.collision_mask += layer_to_remove
	enemy.linear_damp = 0
	#destroy nav
	info[nav_agent_ref].queue_free()
	enemy.linear_velocity = Vector2.ZERO
	return 
