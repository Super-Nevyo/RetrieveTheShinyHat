extends MetaActivated

@onready var liquid_transform : Node2D = $LiquidTransform
@onready var bottom_level : float = liquid_transform.position.y
@export var partly_filled_liquid_level : float = 250
@export var room_level = 1
var move_to : float = 0
@export var move_speed : float = 100
@export var jump_distance : float = 5
# SCREEN SHAKE
@export var shake_start_strength : float = 5
@export var shake_start_time : float = 1
@export var shake_continue_strength : float = 2
@export var shake_continue_time : float = 2

func _physics_process(delta: float) -> void:
	if !concluded:
		PuzzleSignalTransmiter.shake_screen.emit(shake_continue_strength,shake_continue_time)
		liquid_transform.position.y += delta * move_speed * (1 if liquid_transform.position.y < move_to else -1)
		if abs(liquid_transform.position.y - move_to) < jump_distance:
			concluded = true
			$SFXFill.stop()
			$SFXDrain.stop()

func activate_puzzle(id: RoomPersistances.meta_puzzles, new:int) -> void:
	super.activate_puzzle(id, new)
	move_to = where_to_move()
	PuzzleSignalTransmiter.shake_screen.emit(shake_start_strength,shake_start_time)
	
	if id == puzzle_type:
		$SFXFill.stop()
		$SFXDrain.stop()
		
		if move_to < liquid_transform.position.y:
			$SFXFill.play()
		elif move_to > liquid_transform.position.y:
			$SFXDrain.play()

func set_puzzle(new:int) -> void:
	super.set_puzzle(new)
	move_to = where_to_move()
	liquid_transform.position.y = move_to
	concluded = true


func where_to_move() -> float:
	if activation_amount == room_level: return partly_filled_liquid_level
	elif activation_amount < room_level: return bottom_level
	else: return 0
