@tool
extends TileMapLayer

func _ready() -> void:
	if not Engine.is_editor_hint() and material is ShaderMaterial:
		material = material.duplicate()
	changed.connect(update_shader_bounds, CONNECT_DEFERRED)
	update_shader_bounds()

 
func update_shader_bounds() -> void:
	var shader_material := material as ShaderMaterial
	if shader_material == null or tile_set == null:
		return
	var bounds := get_used_rect()
	if bounds.size == Vector2i.ZERO:
		return
	var tile_size := Vector2(tile_set.tile_size)
	var local_origin := map_to_local(bounds.position) - tile_size / 2.0
	var local_size := Vector2(bounds.size) * tile_size
	var world_origin := to_global(local_origin)
	var world_end := to_global(local_origin + local_size)
	var world_size := world_end - world_origin
	shader_material.set_shader_parameter("area_origin", world_origin)
	shader_material.set_shader_parameter("area_size", world_size)
