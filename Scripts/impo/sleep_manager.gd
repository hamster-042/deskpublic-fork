extends Node

@onready var tiredness: float = 40
@onready var sleeping:= false

var maxtired := 100.0
var mintired := 0.0
#@onready var trust: float = gbData.data.save.trust
var likelihood := 0
var petId: String = ""
var pet

func loadFromSave(id: String) -> void:
	petId = id
	pet = gbData.data["saw"][petId]
	tiredness = pet.get("tired", tiredness)
	sleeping = pet.get("sleeping", sleeping)

func Sleep():
	sleeping = true
	pet.sleeping = sleeping
	gbData.savetodisk("user://SAVE.json", gbData.data)

func Wake():
	sleeping = false
	pet.sleeping = sleeping
	gbData.savetodisk("user://SAVE.json", gbData.data)

func sleepCheck():
		if gbData.settings.get("sleepEnabled", true):
			#await get_tree().create_timer(5).timeout
			# print(str(tiredness) + " tiredness")
			tiredness = snappedf(tiredness, 0.01)
			tiredness = clamp(tiredness, mintired, maxtired)
			pet.tired = tiredness

			if sleeping:
				tiredness += 0.15
			gbData.savetodisk("user://SAVE.json", gbData.data)
			pass
			return tiredness
		else:
			return mintired
