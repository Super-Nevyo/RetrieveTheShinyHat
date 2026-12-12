extends "res://01_Scripts/Puzzle/PuzzleActivator.gd"

var ElementsOnPlate: int = 0


func _on_area_2d_body_entered(body: Node2D) -> void:
	ElementsOnPlate += 1
	if ElementsOnPlate == 1:
		ActivatePuzzle()
		$PlateAnimation.play("plate_press")
		$PlayerSfx.play()



func _on_area_2d_body_exited(_body: Node2D) -> void:
	ElementsOnPlate -= 1
	if ElementsOnPlate == 0:
		ActivatePuzzle()
		if $PlayerSfx.is_inside_tree():
			$PlateAnimation.play_backwards("plate_press")
			$PlayerSfx.play()
