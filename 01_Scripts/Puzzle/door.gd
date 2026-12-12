extends puzzle_activated

@onready var DoorStartPosition:Vector2 = Door.position
@export var DoorMovePosition:Vector2 = Vector2(0,50)
@export var move_speed: float = 5

@export var Door: Node2D
var has_reached_position: bool = false 
var step : float = 0

@export var disappear_active = false

@export var stops_at_player := false
@export var player_crush_check_size := Vector2(50,25)
@export var ray_start_offsets : Array[Vector2]
var crush_raycast : Array[RayCast2D]

func _ready() -> void:
	if stops_at_player:
		crush_raycast.resize(ray_start_offsets.size())
		for i in ray_start_offsets.size():
			crush_raycast[i] = RayCast2D.new()
			crush_raycast[i].exclude_parent = true
			Door.add_child(crush_raycast[i])
			crush_raycast[i].position = ray_start_offsets[i]
func activate_puzzle(id: int, Amount: float):
	if id == signal_id:
		ActivationAmount += Amount
		has_reached_position = false

func _physics_process(delta: float) -> void:
	if disappear_active:
		var is_active: bool = ActivationAmount >= 1
		Door.visible = not is_active
		Door.get_node("CollisionShape2D").set_deferred("disabled", is_active)
		

	if !has_reached_position:
		if stops_at_player:
			for ray in crush_raycast:
				ray.target_position = (1 if ActivationAmount >= 1 else -1) * DoorMovePosition.normalized() * player_crush_check_size
				ray.collision_mask = 2
				ray.force_raycast_update()
				if ray.is_colliding():
					ray.collision_mask = 1
					ray.force_raycast_update()
					if ray.is_colliding():
						return
			pass
		step = clamp(step + (1 if ActivationAmount >= 1 else -1) * move_speed * delta,0,1)
		Door.position = lerp(DoorStartPosition, DoorMovePosition, step)
		if abs(((DoorMovePosition if ActivationAmount >= 1 else DoorStartPosition) - Door.position).length())<0.1:
			has_reached_position = true
		if ActivationAmount >= 1:
			step = clamp(step + move_speed * delta,0,1)
			#Door.position = Vector2(lerp(Door.position.x, DoorMovePosition.x, abs(DoorMovePosition.x - DoorStartPosition.x) * move_speed),lerp(Door.position.y, DoorMovePosition.y, abs(DoorStartPosition.y - DoorMovePosition.y) * move_speed))
			Door.position = lerp(DoorStartPosition, DoorMovePosition, step)
			if abs((DoorMovePosition - Door.position).length())<0.1:
				has_reached_position = true
			if has_reached_position:
				$StaticBody2D/SFX.stop()
			elif not $StaticBody2D/SFX.playing:
				$StaticBody2D/SFX.play()
		else:
			step = clamp(step - move_speed * delta,0,1)
			#Door.position = Vector2(smoothstep(Door.position.x, DoorStartPosition.x, abs(DoorStartPosition.x - DoorMovePosition.x) * move_speed),smoothstep(Door.position.y, DoorStartPosition.y, abs(DoorStartPosition.y - DoorMovePosition.y) * move_speed))
			Door.position = lerp(DoorStartPosition, DoorMovePosition, step)
			if abs((DoorStartPosition - Door.position).length())<0.1:
				has_reached_position = true
