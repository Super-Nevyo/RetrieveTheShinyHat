extends MetaActivated

signal rep_changed_to(int)

#only for testing, delete later
func _ready() -> void:
	set_puzzle(2)

func activate_puzzle(id: RoomPersistances.meta_puzzles, new:int) -> void:
	super.activate_puzzle(id,new)
	if id == puzzle_type:
		rep_changed_to.emit(new)
		concluded = true

func set_puzzle(new:int) -> void:
	super.set_puzzle(new)
	await get_tree().create_timer(1).timeout
	print("here")
	rep_changed_to.emit(new)
