extends Control

func _ready() -> void:
	for button in $VContainer.get_children():
		if button is BaseButton:
			button.mouse_entered.connect($HoverSFX.play)


func _on_start_button_pressed() -> void:
	if $ButtonsSFX.playing:
		return
	$ButtonsSFX.play()
	await $ButtonsSFX.finished
	get_tree().change_scene_to_file("res://05_Scenes/_DemoScenes/Gameplay.tscn")


func _on_quit_button_pressed() -> void:
	if $ButtonsSFX.playing:
		return
	$ButtonsSFX.play()
	await $ButtonsSFX.finished
	get_tree().quit()


#func _on_credits_pressed() -> void:
	#if $ButtonsSFX.playing:
		#return
	#$ButtonsSFX.play()
	#await $ButtonsSFX.finished
	#pass
