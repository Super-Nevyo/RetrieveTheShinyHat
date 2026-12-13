extends Item
class_name Condom

func Enter(Player: PlayerController):
	Player.blocks_enemy_dmg = true
	Player.player_anim.material = Player.condom_foil

func Exit(Player: PlayerController):
	Player.blocks_enemy_dmg = false
	Player.player_anim.material = null

func Pickup() -> Item:
	return self
