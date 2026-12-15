extends Area2D
class_name EndGameTrigger

@onready var timeline: AnimationPlayer = $EndingAnimation
@onready var cinematic_player: AnimatedSprite2D = $"../CinematicPlayer"
@export var boss: BrainBoss
@onready var progress = get_tree().get_first_node_in_group("room_persistance") as RoomPersistances

func _ready() -> void:
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)

func _on_body_entered (body: Node2D) -> void:
	if body is PlayerController and !progress.bosses_eaten.has(boss.boss_id):
		progress.bosses_eaten[boss.boss_id] = true
		cinematic_player.show()
		timeline.play("EndingAnimation")
		await timeline.animation_finished
		boss.hide()
