extends Area2D

@export var damage_layer : int = 1
@export var damage : float = 10
@export var enemy_dmg: bool = false
@export var over_time: bool = false

func _physics_process(delta: float) -> void:
	for body in self.get_overlapping_bodies():
		if body is PlayerController and enemy_dmg and body.blocks_enemy_dmg:
			continue
		if body.has_method("take_damage"):
			body.take_damage(damage_layer, damage * (delta if over_time else 1))
