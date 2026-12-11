extends Node

enum BodyAreaMusic
{
	stomach,
	stomach_boss,
	heart,
	lungs,
	background,
	penis,
	penis_boss,
	tumor,
	tumor_boss
}

enum AmbienceMusic
{
	boss_penis,
	cave,
	garbage,
	green_village,
	green_town,
	penis,
	prison,
	acid,
	wet_cave,
	wet_normal
}

var current_area: BodyAreaMusic = BodyAreaMusic.stomach #what area of the world the player is at
var current_ambience: AmbienceMusic = AmbienceMusic.wet_normal
var music_volume: int
var sfx_volume: int
