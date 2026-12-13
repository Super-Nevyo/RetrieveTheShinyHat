extends Area2D

@export var data: CollectibleData
@export var healing_amount: float = 10
@onready var collection = get_tree().get_first_node_in_group("room_persistance") as RoomPersistances

func _ready() -> void:
	if collection != null and collection.healing_found.has(data.collectible_id):
		queue_free()
		return
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and collection != null:
		var player := body as PlayerController
		if collection.healing_found.has(data.collectible_id):
			return
		collection.healing_found[data.collectible_id] = true
		
		if player.currentHP < player.MaxHP:
			player.get_node("PlayerAnimations").play("Player_Heal")
			
		player.currentHP = minf(player.currentHP + healing_amount, player.MaxHP)
		player.HealthChanged.emit(player.currentHP, player.MaxHP)
		hide()
		$SFX.play()
		await $SFX.finished
		queue_free()
