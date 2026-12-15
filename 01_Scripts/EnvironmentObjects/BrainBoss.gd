extends Node2D
class_name BrainBoss

@onready var brain_anim: AnimatedSprite2D = $AnimatedSprite2D
const Area = GlobalAudio.BodyAreaMusic
@export var boss_id: String
@export var explosion_text: Texture2D

func _ready() -> void:
	match GlobalAudio.current_area:
		
		Area.penis_boss:
			brain_anim.play("PenisBoss")
		Area.stomach_boss:
			brain_anim.play("StomachBoss")
		Area.tumor_boss:
			brain_anim.play("TumorBoss")
	
#func ending_animation() -> void:
	#brain_anim.play("Idle")
	#change to something else later for destroying the brain/exploding etc
