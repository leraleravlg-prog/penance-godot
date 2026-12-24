extends Node

var index := 0
signal room_changed(i: int, from_left: bool)

func goto(i: int, from_left: bool) -> void:
	index = clampi(i, 0, 2)
	room_changed.emit(index, from_left)
