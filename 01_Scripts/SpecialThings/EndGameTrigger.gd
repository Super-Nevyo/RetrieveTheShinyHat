extends Area2D
class_name EndGameTrigger

@onready var timeline: AnimationPlayer = $EndingAnimation
@onready var cinematic_player: AnimatedSprite2D = $"../CinematicPlayer"
@onready var explosion: GPUParticles2D = $"../BrainExplosion"
@export var boss: BrainBoss
@onready var progress = get_tree().get_first_node_in_group("room_persistance") as RoomPersistances

func _ready() -> void:
	if progress != null and progress.bosses_eaten.has(boss.boss_id):
		boss.hide()
	else:
		$"../PulsatingSFX".play()
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)

func _on_body_entered (body: Node2D) -> void:
	if body is PlayerController and !progress.bosses_eaten.has(boss.boss_id):
		progress.bosses_eaten[boss.boss_id] = true
		cinematic_player.show()
		$"../EatSFX".play()
		timeline.play("EndingAnimation")
		progress.win_condition(timeline.current_animation_length + explosion.lifetime)
		await timeline.animation_finished
		
		$"../EatSFX".stop()
		$"../PulsatingSFX".stop()
		cinematic_player.hide()
		boss.brain_anim.hide()
		if boss.explosion_text:
			explosion.process_material.set_shader_parameter("sprite", boss.explosion_text)
		explosion.restart()
		$"../ExplosionSFX".play()
		await explosion.finished
		boss.hide()
