extends NavigationAgent2D
class_name GuardNavAgent

var player : Node2D
var enemy : Enemy

func create(_player : Node2D, _enemy : Enemy, _timer : Timer) -> void:
	enemy = _enemy
	player = _player
	_timer.timeout.connect(timer_timeout)

func makepath() -> void:
	target_position = player.global_position

func timer_timeout():
	print("timeout")
	makepath()
