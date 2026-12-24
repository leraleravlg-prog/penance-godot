extends Node

const MAX_HP := 5

var essence := 0
var hp := MAX_HP
var flags := {}
var spawn_room := 0

func reset() -> void:
	essence = 0
	hp = MAX_HP
	flags.clear()
	spawn_room = 0

func has(flag: String) -> bool:
	return flags.get(flag, false)

func set_flag(flag: String) -> void:
	flags[flag] = true

func hurt(n: int) -> void:
	hp = maxi(hp - n, 0)

func heal(n: int) -> void:
	hp = mini(hp + n, MAX_HP)

func save() -> void:
	var f := FileAccess.open("user://save.json", FileAccess.WRITE)
	if f == null:
		return
	f.store_string(JSON.stringify({"essence": essence, "room": spawn_room, "flags": flags}))
	f.close()
