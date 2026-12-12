extends NavigationAgent2D
class_name GuardNavAgent

var player : Node2D
var enemy : Enemy
var out_of_reach := true

func create(_player : Node2D, _enemy : Enemy, _timer : Timer) -> void:
	enemy = _enemy
	player = _player
	_timer.timeout.connect(timer_timeout)
	radius = 20
	target_desired_distance = 10

func makepath() -> void:
	target_position = player.global_position
	

func timer_timeout():
	makepath()


func reach_check():
	out_of_reach != is_target_reachable()
