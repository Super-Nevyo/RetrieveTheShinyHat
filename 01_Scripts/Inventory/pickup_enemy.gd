extends PickupItem
class_name PickupItemEnemy

var remember_item_dropped : Item

func _enter_tree() -> void:
	PuzzleSignalTransmiter.item_swap.connect(swap)

func _exit_tree() -> void:
	PuzzleSignalTransmiter.item_swap.disconnect(swap)

func swap(item_picked : Item,item_dropped : Item):
	if item_picked == itemInfo:
		remember_item_dropped = item_dropped
