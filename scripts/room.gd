extends Node2D

signal door_left
signal door_right

const TILE := 16
const MAPS := [
	[
		"####################",
		"#..................#",
		"#..................#",
		"#.......####.......#",
		"#..................#",
		"#..................#",
		"#..................#",
		"#..................#",
		"#..................#",
		"#..................#",
		"#..................#",
		"####################",
	],
	[
		"####################",
		"#..................#",
		"#..................#",
		"#...####...####....#",
		"#..................#",
		"#..................#",
		"#.........#####....#",
		"#..................#",
		"#..................#",
		"#..................#",
		"#..................#",
		"####################",
	],
	[
		"####################",
		"#..................#",
		"#......####........#",
		"#..................#",
		"#..................#",
		"#...###............#",
		"#..................#",
		"#..................#",
		"#............####..#",
		"#..................#",
		"#..................#",
		"####################",
	],
]

var index := 0

func _ready() -> void:
	var map: Array = MAPS[index % MAPS.size()]
	var solid := StaticBody2D.new()
	solid.collision_layer = 2
	solid.collision_mask = 0
	add_child(solid)
	for y in map.size():
		var row: String = map[y]
		for x in row.length():
			var ch := row[x]
			if ch == "#":
				var rs := RectangleShape2D.new()
				rs.size = Vector2(TILE, TILE)
				var cs := CollisionShape2D.new()
				cs.shape = rs
				cs.position = Vector2(x * TILE + TILE * 0.5, y * TILE + TILE * 0.5)
				solid.add_child(cs)
				var quad := Polygon2D.new()
				quad.polygon = PackedVector2Array([
					Vector2(-8, -8), Vector2(8, -8), Vector2(8, 8), Vector2(-8, 8)
				])
				quad.position = cs.position
				quad.color = Color(0.14, 0.13, 0.15)
				add_child(quad)
			elif ch == "A":
				_make_door(x, y, true)
			elif ch == "B":
				_make_door(x, y, false)
	_make_edge_doors()

func _make_edge_doors() -> void:
	_make_door(0, 10, true)
	_make_door(19, 10, false)

func _make_door(tx: int, ty: int, left: bool) -> void:
	var area := Area2D.new()
	area.collision_layer = 4
	area.collision_mask = 1
	var rs := RectangleShape2D.new()
	rs.size = Vector2(10, 44)
	var cs := CollisionShape2D.new()
	cs.shape = rs
	area.add_child(cs)
	area.position = Vector2(tx * TILE + TILE * 0.5, ty * TILE)
	add_child(area)
	area.body_entered.connect(func(_b: Node): _fire(left))

func _fire(left: bool) -> void:
	if left:
		door_left.emit()
	else:
		door_right.emit()
