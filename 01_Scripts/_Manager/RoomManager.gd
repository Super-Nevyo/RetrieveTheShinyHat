extends Node2D

@export var starting_room: MapRoom

@export var room_container: Node2D

@export var world_map: WorldMap
@export var player: CharacterBody2D

var is_transitioning: bool = false

#rooms
var current_room: Node2D
var current_room_id: String

@export var activated_puzzles: RoomPersistances

func _ready() -> void:
	GlobalAudio.current_area = starting_room.music_area
	GlobalAudio.current_ambience = starting_room.ambience
	load_room(starting_room.room_scene, starting_room.room_id)
func load_room(room_scene: PackedScene, room_id: String) -> void:
	
	if room_scene == null:
		return
	
	if is_instance_valid(current_room):
		for child in current_room.find_children("*", "", true, false): 
			if child is PuzzleActivator or child is MetaActivator:
				if child.puzzle_id == "":
					continue #activated_puzzles.remember_active(child.puzzle_id, current_room_id, child.switch_flipped) #calls dictionary
				if child is Valve:
					activated_puzzles.remember_valve(current_room_id, child.puzzle_id, child.turns)
				else:
					activated_puzzles.remember_active(child.puzzle_id, current_room_id, child.switch_flipped)
		current_room.queue_free() #room gets removed
	
	current_room_id = room_id
	current_room = room_scene.instantiate()
	
	for child in current_room.get_children(): #needed to get children nodes and look for them
		if child is RoomTransition: #if the node uses the room transition script the connect the signal
			child.transition_started.connect(_on_transition_started) #connects listener
	room_container.add_child.call_deferred(current_room) #ask room container to add the room to a child
	await current_room.ready
	
	for child in current_room.find_children("*", "", true, false):
		if child is PuzzleActivator or child is MetaActivator:
			if child.puzzle_id == "":
				continue
					
			if child is Valve:
				var turns = activated_puzzles.get_valve_turns(current_room_id, child.puzzle_id)
				for _turns in range(turns):
					child.ActivatePuzzle()
				
			elif activated_puzzles.activepuzzles.get(current_room_id, {}).has(child.puzzle_id):
				var remembered_state = activated_puzzles.puzzle_state(child.puzzle_id, current_room_id)
				if child.switch_flipped != remembered_state:
					child.ActivatePuzzle()
		
	for child in current_room.find_children("*", "", true, false): #asterisk to match all node names, " not filter by type
		if child is MetaActivated:
			child.set_puzzle(activated_puzzles.meta_puzzle_values[child.puzzle_type])
func _on_transition_started(transition_id: String) -> void: #Signals the world map to find the connection to an exit
	
	if is_transitioning:
		return
	
	var connection = world_map.find_connection(transition_id)
	if connection == null:
		print_debug("Add connection here!" + transition_id)
		return

	var _new_destination: MapRoom
	var _destination_exit_id: String
	
	is_transitioning = true
	
	#if the player uses a connection, the system knows what exit to spawn the player.
	# End to end connection (what room and what exit in that room, not amount of exits)
	
	if transition_id == connection.exit_a_id:
		_new_destination = connection.room_b
		_destination_exit_id = connection.exit_b_id
	else:
		_new_destination = connection.room_a
		_destination_exit_id = connection.exit_a_id
	
	GlobalAudio.current_area = _new_destination.music_area
	GlobalAudio.current_ambience = _new_destination.ambience
	await load_room(_new_destination.room_scene, _new_destination.room_id)

	var room_metadata = current_room.get_node("MapMetadata") as MapMetadata
	var room_exit = room_metadata.find_exit(_destination_exit_id)
	var arrival_point = room_exit.get_arrival_point() #need the marker2d global position later
	var room_scene = get_tree()
	
	player.global_position = arrival_point.global_position
	
	await room_scene.physics_frame
	is_transitioning = false
