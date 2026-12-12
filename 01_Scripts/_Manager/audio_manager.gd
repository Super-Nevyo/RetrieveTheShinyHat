extends Node

@export var bg_music_player: AudioStreamPlayer
@export var ambience_audio:AudioStreamPlayer

@export var bg_music:Dictionary[GlobalAudio.BodyAreaMusic, StringName] = {}
@export var ambience: Dictionary[GlobalAudio.AmbienceMusic, StringName] = {}

var current_area: int = -1
var current_ambience_area: int = -1

#const bg_music = {
	##GlobalAudio.BodyAreaMusic.stomach: "stomach_music",
	##GlobalAudio.BodyAreaMusic.stomach_boss: "boss_music",
	##GlobalAudio.BodyAreaMusic.penis: "stomach_music",
	##GlobalAudio.BodyAreaMusic.penis_boss: "boss_music"
	#}
	
func _ready() -> void:
	var target_volume = bg_music_player.volume_db
	bg_music_player.volume_db = -60
	var fade = create_tween()
	fade.tween_property(bg_music_player, "volume_db", target_volume, 1.2)

func _process(_delta: float) -> void:
	if current_area != GlobalAudio.current_area:
		current_area = GlobalAudio.current_area
		bg_music_player["parameters/switch_to_clip"] = bg_music[current_area]
	
	if current_ambience_area != GlobalAudio.current_ambience:
		current_ambience_area = GlobalAudio.current_ambience
		ambience_audio["parameters/switch_to_clip"] = ambience[current_ambience_area]
