extends Item
class_name Translator

func Enter(Player: PlayerController):
	PuzzleSignalTransmiter.speaking.connect(Translate)
	Player.get_node("HeadAnchor/Translator").show()
	pass

func Exit(Player: PlayerController):
	PuzzleSignalTransmiter.speaking.disconnect(Translate)
	Player.get_node("HeadAnchor/Translator").hide()
	pass

func Translate(node : Control):
	node.visible = true
